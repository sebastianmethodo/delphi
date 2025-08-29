unit UFrmFiltroMixVtaTeorica;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DBCtrls, ComCtrls, ExtCtrls, DB, Vcl.OleServer,
  ExcelXP, Data.Win.ADODB, QuickRpt, Excel2000;

type
  TFrmFiltroMixVtaTeorica = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    chk_fecha: TCheckBox;
    Panel1: TPanel;
    chk_familia: TCheckBox;
    familia: TDBLookupComboBox;
    chk_subfamilia: TCheckBox;
    Panel2: TPanel;
    chk_producto: TCheckBox;
    producto: TDBLookupComboBox;
    GroupBox2: TGroupBox;
    rbHistoricos: TRadioButton;
    rbOnline: TRadioButton;
    Panel7: TPanel;
    chk_operador: TCheckBox;
    cbOperador: TDBLookupComboBox;
    ope_inactivos: TCheckBox;
    Button1: TButton;
    Button2: TButton;
    SourceFamilia: TDataSource;
    SourceProducto: TDataSource;
    DSope: TDataSource;
    StatusBar1: TStatusBar;
    Panel9: TPanel;
    chk_excel: TCheckBox;
    Excel2: TExcelApplication;
    SaveDialog1: TSaveDialog;
    QFamilia: TADOQuery;
    QProducto: TADOQuery;
    Qope: TADOQuery;
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure chk_familiaClick(Sender: TObject);
    procedure chk_productoClick(Sender: TObject);
    procedure chk_operadorClick(Sender: TObject);
    procedure ope_inactivosClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure rbOnlineClick(Sender: TObject);
    procedure rbHistoricosClick(Sender: TObject);
    procedure hastaExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroMixVtaTeorica: TFrmFiltroMixVtaTeorica;

implementation

uses shared,ufrmutilitarios,UFrmRptMixVtaTeorica, DmBD, UFrmFirma;

{$R *.dfm}

procedure TFrmFiltroMixVtaTeorica.Button2Click(Sender: TObject);
begin
    Close;
end;

procedure TFrmFiltroMixVtaTeorica.FormCreate(Sender: TObject);
begin
  Desde.DateTime:=Date;
  Hasta.DateTime:=Date;
end;

procedure TFrmFiltroMixVtaTeorica.hastaExit(Sender: TObject);
Var
   fecha1,fecha2:string;
   dia1,dia2:TDateTime;
begin
    FormatSettings.DateSeparator := '-';
   FormatSettings.ShortDateFormat:='yyyy-mm-dd';

   Fecha1:=DateToStr(desde.DateTime);
   Fecha2:=DateToStr(hasta.DateTime);
   dia1:=EncodeDate(strtoint(copy(Fecha1,1,4)),
                                    strtoint(copy(Fecha1,6,2)),
                                    strtoint(copy(Fecha1,9,2)));
   dia2:=EncodeDate(strtoint(copy(Fecha2,1,4)),
                                    strtoint(copy(Fecha2,6,2)),
                                    strtoint(copy(Fecha2,9,2)));

   if dia2<dia1 then begin
       Showmessage('La fecha ''hasta'' no puede ser menor que la fecha ''desde''');
       hasta.SetFocus;
   end;
end;

procedure TFrmFiltroMixVtaTeorica.chk_familiaClick(Sender: TObject);
begin
  if chk_familia.Checked then
      familia.Enabled:=True
  else
      familia.Enabled:=False;
      
end;

procedure TFrmFiltroMixVtaTeorica.chk_productoClick(Sender: TObject);
begin
  if chk_producto.Checked then
      producto.Enabled:=True
  else
      producto.Enabled:=False;
      
end;

procedure TFrmFiltroMixVtaTeorica.chk_operadorClick(Sender: TObject);
begin
    if chk_operador.Checked then
        cboperador.Enabled:=True
    else
        cboperador.Enabled:=False;
end;

procedure TFrmFiltroMixVtaTeorica.ope_inactivosClick(Sender: TObject);
begin
  If ope_inactivos.checked then begin
    Qope.SQL.clear;
    Qope.SQL.add('select id_operador,nombre from operador order by nombre');
    Qope.open;
  end else begin
    Qope.SQL.clear;
    Qope.SQL.add('select id_operador,nombre from operador where activo=1 order by nombre');
    Qope.open;
  end;
end;

procedure TFrmFiltroMixVtaTeorica.Button1Click(Sender: TObject);
var
  FiltroFamilia,FiltroProducto:string;
  FiltroOperador,s,FiltroSubFamilia:string;
  SeleccioneFiltros:Boolean;
  FiltroProductoUnico:string;
  FiltroOperadorUnico:string;
  Costo,TotalCostoSTR:string;
  FiltroFechas:string;
  FiltroCaption:string;

   {Variables para Exportacion}
    Hoja:_WorkSheet;
    color:OleVariant;
    NombreLocal,DireccionLocal,TelefonoLocal:string;
    Fila:integer;
    DestinoFile,NombreFamilia,Fechas:string;
    TotalVenta,TotalCosto:real;
    PorcentReceta,PorcentFamilia:real;
    PorcentMixVenta,PorcentCostoTotal:real;
    GeneroArchivo:Boolean;
   {-}
begin
    FiltroFamilia:='';
    FiltroProducto:='';
    FiltroOperador:='';
    FiltroSubFamilia:='';
    FiltroProductoUnico:='';
    FiltroFechas:='';
    FiltroCaption:='';

    FormatSettings.DateSeparator:='-';
    FormatSettings.ShortDateFormat:='yyyy-mm-dd';

    SeleccioneFiltros:=False;
    if chk_familia.Checked then begin
        FiltroFamilia:=' and f.id_familia='+IntToStr(familia.KeyValue);
        FiltroCaption:=FiltroCaption+' Familia: '+familia.Text;
        SeleccioneFiltros:=True;
    end;

    if chk_producto.Checked then begin
        FiltroProducto:=' and v.id_producto='+IntToStr(producto.KeyValue);
        FiltroProductoUnico:=' and id_producto='+IntToStr(producto.KeyValue);
        FiltroCaption:=FiltroCaption+' Producto: '+producto.Text;
        SeleccioneFiltros:=True;
    end;

    if chk_operador.Checked then begin
        FiltroOperador:=' and v.id_operador='+IntToStr(cbOperador.KeyValue);
        FiltroOperadorUnico:=' and id_operador='+IntToStr(cbOperador.KeyValue);
        FiltroCaption:=FiltroCaption+' Operador: '+producto.Text;
        SeleccioneFiltros:=True;
    end;

    if chk_fecha.Checked then begin
        FiltroFechas:=' and v.fecha>='''+DateTostr(Desde.DateTime)+''' and v.fecha<='''+DateToStr(Hasta.DateTime)+''' ';

        FormatSettings.ShortDateFormat:='dd-mm-yyyy';
        FrmRptMixVtaTeorica.fecha.Caption:='Desde: '+DateTostr(Desde.DateTime)+ ' Hasta: '+DateToStr(Hasta.DateTime);
        FormatSettings.ShortDateFormat:='yyyy-mm-dd';
    end;


    if NOT(SeleccioneFiltros) then
       FrmRptMixVtaTeorica.filtro.Caption:='TODOS LOS REGISTROS'
    else
       FrmRptMixVtaTeorica.filtro.Caption:=FiltroCaption;


    s:='DELETE FROM rptmixvtateorica';
    PQueryADO(ModuloBD.SS_Query2,s,'e','');
    if (rbOnline.Checked) then begin
        {
           se implementa el costo teorico, segun parametro USA_COSTO_TEORICO
           05/06/2020
           by A.N.
        }
        if USA_COSTO_TEORICO then begin
            s:='SELECT f.id_familia,f.descripcion familia, v.id_producto,p.descripcion producto, sum(cantidad) cantidad, '
                  +'PrecioUnit, sum(PrecioUnit*cantidad) Total, p.costo as ''costoporcion'', SUM(p.costo*cantidad) as TotalCosto, '
                  +'v.PrecioUnit, SUM(v.PrecioUnit*cantidad) as TotalVentaNeto '
                  +'FROM Familia f, Pedido v, Producto p '
                  +'WHERE v.id_producto=p.id_producto and p.id_familia=f.id_familia and v.id_producto=p.id_producto '
                  +FiltroFamilia
                  +FiltroProducto
                  +FiltroOperador
                  +' group by f.id_familia,f.descripcion,v.id_producto,p.descripcion,PrecioUnit,p.costo '
                  +'order by f.Descripcion,v.id_producto';
        end
        else begin
              s:='SELECT f.id_familia,f.descripcion familia, v.id_producto,p.descripcion producto, sum(cantidad) cantidad, '
                    +'PrecioUnit, sum(PrecioUnit*cantidad) Total, c.costoporcion, SUM(c.costoporcion*cantidad) as TotalCosto, v.PrecioUnit, '
                    +'SUM(v.PrecioUnit*cantidad) as TotalVentaNeto '
                    +'FROM Familia f, Pedido v, Producto p LEFT JOIN receta c ON p.id_receta=c.id_receta '
                    +'WHERE v.id_producto=p.id_producto and p.id_familia=f.id_familia and v.id_producto=p.id_producto '
                    +FiltroFamilia
                    +FiltroProducto
                    +FiltroOperador
                    +'group by f.id_familia,f.descripcion,v.id_producto,p.descripcion,PrecioUnit,c.costoporcion '
                    +'order by f.Descripcion,v.id_producto';
        end;
        PQueryADO(ModuloBD.SS_Query1,s,'o','');
        while Not(ModuloBD.SS_Query1.Eof) do begin
               if ModuloBD.SS_Query1.FieldByName('costoporcion').AsString = '' then
                  Costo:='0'
               else
                  Costo:=ModuloBD.SS_Query1.FieldByName('costoporcion').AsString;

               if ModuloBD.SS_Query1.FieldByName('TotalCosto').AsString = '' then
                  TotalCostoSTR:='0'
               else
                  TotalCostoSTR:=ModuloBD.SS_Query1.FieldByName('TotalCosto').AsString;

               s:='INSERT INTO rptmixvtateorica (id_familia,nombre_familia,id_producto,nombre_producto,'
                    +'cantidad,preciounit,total_venta,costo,total_costo, precioneto, total_venta_neta) VALUES ('
                    +ModuloBD.SS_Query1.FieldByName('id_familia').AsString+','
                    +''''+ModuloBD.SS_Query1.FieldByName('familia').AsString+''','
                    +ModuloBD.SS_Query1.FieldByName('id_producto').AsString+','
                    +''''+ModuloBD.SS_Query1.FieldByName('producto').AsString+''','
                    +ModuloBD.SS_Query1.FieldByName('cantidad').AsString+','
                    +ModuloBD.SS_Query1.FieldByName('preciounit').AsString+','
                    +ModuloBD.SS_Query1.FieldByName('Total').AsString+','
                    +Costo+','
                    +TotalCostoSTR+','
                    +ModuloBD.SS_Query1.FieldByName('preciounit').AsString+','
                    +ModuloBD.SS_Query1.FieldByName('TotalVentaNeto').AsString+')';
               PQueryADO(ModuloBD.SS_Query2,s,'e','');

               ModuloBD.SS_Query1.Next;
        end;
        s:='select id_familia,sum(total_venta) as TotalFamilia from rptmixvtateorica GROUP BY id_familia';
        PQueryADO(ModuloBD.SS_Query1,s,'o','');
        while Not(ModuloBD.SS_Query1.Eof) do begin
            s:='update rptmixvtateorica set total_familia='+ModuloBD.SS_Query1.FieldByName('TotalFamilia').AsString
                 +' where id_familia='+ModuloBD.SS_Query1.FieldByName('id_familia').AsString;
            PQueryADO(ModuloBD.SS_Query2,s,'e','');

            ModuloBD.SS_Query1.Next;
        end;

        FrmRptMixVtaTeorica.Query2.SQL.Clear;
        FrmRptMixVtaTeorica.Query2.sql.Add('Select sum(preciounit*cantidad) as total from pedido');

        {
           Calculo el Total del costo en general

           se implementa el costo teorico, segun parametro USA_COSTO_TEORICO
           05/06/2020
           by A.N.
        }
        if USA_COSTO_TEORICO then begin
            s:='select SUM(v.cantidad*p.costo) AS totalcosto from pedido v, producto p '
                +' where v.id_producto=p.id_producto';
        end
        else begin
                s:='select SUM(v.cantidad*r.costoporcion) AS totalcosto from pedido v, producto p LEFT JOIN receta r ON p.id_receta=r.id_receta '
                      +' where v.id_producto=p.id_producto';
        end;
        FrmRptMixVtaTeorica.Query3.SQL.Clear;
        FrmRptMixVtaTeorica.Query3.SQL.Add(s);
    end
    else begin
          {
             se implementa el costo teorico, segun parametro USA_COSTO_TEORICO
             05/06/2020
             by A.N.
          }
          if USA_COSTO_TEORICO then begin
             s:='SELECT f.id_familia,f.descripcion familia, v.id_producto,desc_prod producto, '
                  +'sum(cantidad) cantidad, PrecioUnit, sum(PrecioUnit*cantidad) Total, p.costo as ''costoporcion'', '
                  +'SUM(p.costo*cantidad) as TotalCosto, v.preciounitneto, '
                  +'SUM(v.preciounitneto*cantidad) as TotalVentaNeto '
                  +'FROM Familia f, ventahist v, producto p '
                  +'WHERE v.id_familia=f.id_Familia and v.id_producto=p.id_producto and v.pago_prepago <> 1 '
                  +FiltroFechas
                  +FiltroFamilia
                  +FiltroProducto
                  +FiltroOperador
                  +' group by f.id_familia,f.descripcion,v.id_producto,desc_prod,PrecioUnit,p.costo, v.preciounitneto '
                  +'order by f.id_familia,v.id_producto';
          end
          else begin
                s:='SELECT f.id_familia,f.descripcion familia, v.id_producto,desc_prod producto, '
                      +'sum(cantidad) cantidad, PrecioUnit, sum(PrecioUnit*cantidad) Total, c.costoporcion, '
                      +'SUM(c.costoporcion*cantidad) as TotalCosto, v.preciounitneto, '
                      +'SUM(v.preciounitneto*cantidad) as TotalVentaNeto '
                      +'FROM  Familia  f, ventahist v, producto p LEFT JOIN receta c ON p.id_receta=c.id_receta '
                      +'WHERE v.id_familia=f.id_Familia and v.id_producto=p.id_producto and v.pago_prepago <> 1 '
                      +FiltroFechas
                      +FiltroFamilia
                      +FiltroProducto
                      +FiltroOperador
                      +' group by f.id_familia,f.descripcion,v.id_producto,desc_prod,PrecioUnit,c.costoporcion,v.preciounitneto  '
                      +'order by f.id_familia,v.id_producto';
          end;
          PQueryADO(ModuloBD.SS_Query1,s,'o','');
          while Not(ModuloBD.SS_Query1.Eof) do begin
               if ModuloBD.SS_Query1.FieldByName('costoporcion').AsString = '' then
                  Costo:='0'
               else
                  Costo:=ModuloBD.SS_Query1.FieldByName('costoporcion').AsString;

               if ModuloBD.SS_Query1.FieldByName('TotalCosto').AsString = '' then
                  TotalCostoSTR:='0'
               else
                  TotalCostoSTR:=ModuloBD.SS_Query1.FieldByName('TotalCosto').AsString;


               s:='INSERT INTO rptmixvtateorica (id_familia,nombre_familia,id_producto,nombre_producto,'
                    +'cantidad,preciounit,total_venta,costo,total_costo,precioneto,total_venta_neta) VALUES ('
                    +ModuloBD.SS_Query1.FieldByName('id_familia').AsString+','
                    +''''+ModuloBD.SS_Query1.FieldByName('familia').AsString+''','
                    +ModuloBD.SS_Query1.FieldByName('id_producto').AsString+','
                    +''''+ModuloBD.SS_Query1.FieldByName('producto').AsString+''','
                    +ModuloBD.SS_Query1.FieldByName('cantidad').AsString+','
                    +ModuloBD.SS_Query1.FieldByName('preciounit').AsString+','
                    +ModuloBD.SS_Query1.FieldByName('Total').AsString+','
                    +Costo+','
                    +TotalCostoSTR+','
                    +ModuloBD.SS_Query1.FieldByName('preciounitneto').AsString+','
                    +ModuloBD.SS_Query1.FieldByName('TotalVentaNeto').AsString+')';
               PQueryADO(ModuloBD.SS_Query2,s,'e','');

               ModuloBD.SS_Query1.Next;
          end;

          s:='select id_familia,sum(total_venta) as TotalFamilia from rptmixvtateorica GROUP BY id_familia';
          PQueryADO(ModuloBD.SS_Query1,s,'o','');
          while Not(ModuloBD.SS_Query1.Eof) do begin
              s:='update rptmixvtateorica set total_familia='+ModuloBD.SS_Query1.FieldByName('TotalFamilia').AsString
                   +' where id_familia='+ModuloBD.SS_Query1.FieldByName('id_familia').AsString;
              PQueryADO(ModuloBD.SS_Query2,s,'e','');

              ModuloBD.SS_Query1.Next;
          end;

          FrmRptMixVtaTeorica.Query2.SQL.Clear;
          FrmRptMixVtaTeorica.Query2.SQL.Add('select sum(preciounit*cantidad) as total from ventahist where fecha>='''+DateTostr(Desde.DateTime)+''' and fecha<='''+DateToStr(Hasta.DateTime)+'''');
          {
            Calculo el Total del costo en general

            se implementa el costo teorico, segun parametro USA_COSTO_TEORICO
            05/06/2020
            by A.N.
          }
          if USA_COSTO_TEORICO then begin
              s:='select SUM(v.cantidad*p.costo) AS totalcosto from ventahist v, producto p '
                   +'where  v.id_producto=p.id_producto '
                   +'and v.fecha>='''+DateTostr(Desde.DateTime)+''' and v.fecha<='''+DateToStr(Hasta.DateTime)+'''';
          end
          else begin
                 s:='select SUM(v.cantidad*r.costoporcion) AS totalcosto from ventahist v, producto p LEFT JOIN receta r '
                      +'ON p.id_receta=r.id_receta '
                      +'where  v.id_producto=p.id_producto '
                      +'and v.fecha>='''+DateTostr(Desde.DateTime)+''' and v.fecha<='''+DateToStr(Hasta.DateTime)+'''';
          end;
          FrmRptMixVtaTeorica.Query3.SQL.Clear;
          FrmRptMixVtaTeorica.Query3.SQL.Add(s);
    end;


    FrmRptMixVtaTeorica.ADOTable1.Active:=True;
    FrmRptMixVtaTeorica.Query1.Open;
    FrmRptMixVtaTeorica.Query2.Open;
    FrmRptMixVtaTeorica.Query3.Open;

    if FrmRptMixVtaTeorica.Query1.Eof then
        ShowMessage('No Existen Datos para mostrar')
    else begin
          if chk_excel.Checked then begin
              s:='select nombre, direccion,telefono from conf_sistema';
              PQueryADO(ModuloBD.Q1,s,'o','seleccionando datos del local');
              NombreLocal:=ModuloBD.Q1.fieldbyname('nombre').asstring;
              DireccionLocal:=ModuloBD.Q1.fieldbyname('direccion').asstring;
              TelefonoLocal:=ModuloBD.Q1.fieldbyname('telefono').asstring;

              ModuloBD.Q1.Close;
              ModuloBD.Q1.SQL.Clear;
              ModuloBD.Q1.SQL.Add('select * from rptmixvtateorica');
              ModuloBD.Q1.Open;

              ModuloBD.SS_Query1.Close;
              ModuloBD.SS_Query1.SQL.Clear;
              ModuloBD.SS_Query1.SQL.Add(FrmRptMixVtaTeorica.Query2.SQL.Text);
              ModuloBD.SS_Query1.Open;
              TotalVenta:=ModuloBD.SS_Query1.FieldByName('Total').AsFloat;

              ModuloBD.SS_Query2.Close;
              ModuloBD.SS_Query2.SQL.Clear;
              ModuloBD.SS_Query2.SQL.Add(FrmRptMixVtaTeorica.query3.SQL.Text);
              ModuloBD.SS_Query2.Open;
              TotalCosto:=ModuloBD.SS_Query2.FieldByName('totalcosto').AsFloat;

              //Lo primero que hacemos antes de salir es guardarlo
              FormatSettings.ShortDateFormat:='yyyymmdd';
              SaveDialog1.FileName:='Venta_Mix_Teorica'+DatetoStr(Date)+'.xls';
              if SaveDialog1.Execute then begin
                DestinoFile:=SaveDialog1.FileName;
                GeneroArchivo:=True;
              end
              else
                 GeneroArchivo:=False;

              if GeneroArchivo then begin
                    FormatSettings.ShortDateFormat:='dd-mm-yyyy';
                    Fechas:=DatetoStr(Desde.DateTime)+' al '+DatetoStr(Hasta.DateTime);

                    // Abrimos excel
                    Excel2.Connect;

                    // Creamos un nuevo libro con tres hojas (predeterminado)
                    Excel2.Workbooks.Add( NULL, 0 );

                    {
                      Con esto oculto el archivo que se esta generando
                      01/04/2020
                      by A.N.
                    }
                    Excel2.Visible[0]:=False;

                    // Apuntamos a la primera hoja y le cambiamos el nombre
                    Hoja := Excel2.Worksheets.Item[1] as _WorkSheet;
                    Hoja.Name := 'Venta Mix Teorica';

                    //Generar el encabezado del archivo excel y determino propiedades gráficas
                    Hoja.Cells.Item[1, 1] := NombreLocal;
                    Hoja.Range['A1','B1'].MergeCells := True;
                    Hoja.Range['A1','B1'].Font.Bold := True;
                    Hoja.Range['A1','B1'].Font.Color := clBlack;
                    Hoja.Range['A1','B1'].Borders.Color := clBlack;
                    Hoja.Range['A1','B1'].Interior.Color := clMoneyGreen;//clLime;

                    Hoja.Cells.Item[2, 1] := 'Dirección: '+DireccionLocal;
                    Hoja.Range['A2','B2'].MergeCells := True;
                    Hoja.Range['A2','B2'].Font.Bold := True;
                    Hoja.Range['A2','B2'].Font.Color := clBlack;
                    Hoja.Range['A2','B2'].Borders.Color := clBlack;
                    Hoja.Range['A2','B2'].Interior.Color := clMoneyGreen;

                    Hoja.Cells.Item[3, 1] := 'Telefono: '+TelefonoLocal;
                    Hoja.Range['A3','B3'].MergeCells := True;
                    Hoja.Range['A3','B3'].Font.Bold := True;
                    Hoja.Range['A3','B3'].Font.Color := clBlack;
                    Hoja.Range['A3','B3'].Borders.Color := clBlack;
                    Hoja.Range['A3','B3'].Interior.Color := clMoneyGreen;

                    Hoja.Cells.Item[4, 1] := 'Fechas: '+Fechas;
                    Hoja.Range['A4','B4'].MergeCells := True;
                    Hoja.Range['A4','B4'].Font.Bold := True;
                    Hoja.Range['A4','B4'].Font.Color := clBlack;
                    Hoja.Range['A4','B4'].Borders.Color := clBlack;
                    Hoja.Range['A4','B4'].Interior.Color := clMoneyGreen;

                    //ENCABEZADOS DE LOS DATOS
                    Hoja.Cells.Item[6, 1] := 'Familia';
                    Hoja.Range['A6','A6'].Font.Bold := True;
                    Hoja.Range['A6','A6'].Font.Color := clBlack;
                    Hoja.Range['A6','A6'].Borders.Color := clBlack;
                    Hoja.Range['A6','A6'].Interior.Color := clMoneyGreen;
                    Hoja.Range['A6','A6'].HorizontalAlignment := xlCenter;

                    Hoja.Cells.Item[6, 2] := 'Código';
                    Hoja.Range['B6','B6'].Font.Bold := True;
                    Hoja.Range['B6','B6'].Font.Color := clBlack;
                    Hoja.Range['B6','B6'].Borders.Color := clBlack;
                    Hoja.Range['B6','B6'].Interior.Color := clMoneyGreen;
                    Hoja.Range['B6','B6'].HorizontalAlignment := xlCenter;
                    Hoja.Range['B6','B6'].WrapText := True;

                    Hoja.Cells.Item[6, 3] := 'Nombre Producto';
                    Hoja.Range['C6','C6'].Font.Bold := True;
                    Hoja.Range['C6','C6'].Font.Color := clBlack;
                    Hoja.Range['C6','C6'].Borders.Color := clBlack;
                    Hoja.Range['C6','C6'].Interior.Color := clMoneyGreen;
                    Hoja.Range['C6','C6'].HorizontalAlignment := xlCenter;

                    Hoja.Cells.Item[6, 4] := 'Unidades Vendidas';
                    Hoja.Range['D6','D6'].Font.Bold := True;
                    Hoja.Range['D6','D6'].Font.Color := clBlack;
                    Hoja.Range['D6','D6'].Borders.Color := clBlack;
                    Hoja.Range['D6','D6'].Interior.Color := clMoneyGreen;
                    Hoja.Range['D6','D6'].HorizontalAlignment := xlCenter;
                    Hoja.Range['D6','D6'].WrapText := True;

                    Hoja.Cells.Item[6, 5] := 'Costo';
                    Hoja.Range['E6','E6'].Font.Bold := True;
                    Hoja.Range['E6','E6'].Font.Color := clBlack;
                    Hoja.Range['E6','E6'].Borders.Color := clBlack;
                    Hoja.Range['E6','E6'].Interior.Color := clMoneyGreen;
                    Hoja.Range['E6','E6'].HorizontalAlignment := xlCenter;
                    Hoja.Range['E6','E6'].WrapText := True;

                    Hoja.Cells.Item[6, 6] := 'Precio Unitario Bruto';
                    Hoja.Range['F6','F6'].Font.Bold := True;
                    Hoja.Range['F6','F6'].Font.Color := clBlack;
                    Hoja.Range['F6','F6'].Borders.Color := clBlack;
                    Hoja.Range['F6','F6'].Interior.Color := clMoneyGreen;
                    Hoja.Range['F6','F6'].HorizontalAlignment := xlCenter;
                    Hoja.Range['F6','F6'].WrapText := True;

                    Hoja.Cells.Item[6, 7] := 'Precio Unitario Neto';
                    Hoja.Range['G6','G6'].Font.Bold := True;
                    Hoja.Range['G6','G6'].Font.Color := clBlack;
                    Hoja.Range['G6','G6'].Borders.Color := clBlack;
                    Hoja.Range['G6','G6'].Interior.Color := clMoneyGreen;
                    Hoja.Range['G6','G6'].HorizontalAlignment := xlCenter;
                    Hoja.Range['G6','G6'].WrapText := True;

                    Hoja.Cells.Item[6, 8] := 'Total Costo';
                    Hoja.Range['H6','H6'].Font.Bold := True;
                    Hoja.Range['H6','H6'].Font.Color := clBlack;
                    Hoja.Range['H6','H6'].Borders.Color := clBlack;
                    Hoja.Range['H6','H6'].Interior.Color := clMoneyGreen;
                    Hoja.Range['H6','H6'].HorizontalAlignment := xlCenter;

                    Hoja.Cells.Item[6, 9] := 'Total Venta Neta';
                    Hoja.Range['I6','I6'].Font.Bold := True;
                    Hoja.Range['I6','I6'].Font.Color := clBlack;
                    Hoja.Range['I6','I6'].Borders.Color := clBlack;
                    Hoja.Range['I6','I6'].Interior.Color := clMoneyGreen;
                    Hoja.Range['I6','I6'].HorizontalAlignment := xlCenter;
                    Hoja.Range['I6','I6'].WrapText := True;

                    Hoja.Cells.Item[6, 10] := 'Total Venta Bruta';
                    Hoja.Range['J6','J6'].Font.Bold := True;
                    Hoja.Range['J6','J6'].Font.Color := clBlack;
                    Hoja.Range['J6','J6'].Borders.Color := clBlack;
                    Hoja.Range['J6','J6'].Interior.Color := clMoneyGreen;
                    Hoja.Range['J6','J6'].HorizontalAlignment := xlCenter;
                    Hoja.Range['J6','J6'].WrapText := True;


                    Hoja.Cells.Item[6, 11] := '% Receta';
                    Hoja.Range['K6','K6'].Font.Bold := True;
                    Hoja.Range['K6','K6'].Font.Color := clBlack;
                    Hoja.Range['K6','K6'].Borders.Color := clBlack;
                    Hoja.Range['K6','K6'].Interior.Color := clMoneyGreen;
                    Hoja.Range['K6','K6'].HorizontalAlignment := xlCenter;
                    Hoja.Range['K6','K6'].WrapText := True;

                    Hoja.Cells.Item[6, 12] := '% Familia';
                    Hoja.Range['L6','L6'].Font.Bold := True;
                    Hoja.Range['L6','L6'].Font.Color := clBlack;
                    Hoja.Range['L6','L6'].Borders.Color := clBlack;
                    Hoja.Range['L6','L6'].Interior.Color := clMoneyGreen;
                    Hoja.Range['L6','L6'].HorizontalAlignment := xlCenter;
                    Hoja.Range['L6','L6'].WrapText := True;

                    Hoja.Cells.Item[6, 13] := '% Mix Venta';
                    Hoja.Range['M6','M6'].Font.Bold := True;
                    Hoja.Range['M6','M6'].Font.Color := clBlack;
                    Hoja.Range['M6','M6'].Borders.Color := clBlack;
                    Hoja.Range['M6','M6'].Interior.Color := clMoneyGreen;
                    Hoja.Range['M6','M6'].HorizontalAlignment := xlCenter;
                    Hoja.Range['M6','M6'].WrapText := True;

                    Hoja.Cells.Item[6, 14] := '% Costo Total';
                    Hoja.Range['N6','N6'].Font.Bold := True;
                    Hoja.Range['N6','N6'].Font.Color := clBlack;
                    Hoja.Range['N6','N6'].Borders.Color := clBlack;
                    Hoja.Range['N6','N6'].Interior.Color := clMoneyGreen;
                    Hoja.Range['N6','N6'].HorizontalAlignment := xlCenter;
                    Hoja.Range['N6','N6'].WrapText := True;

                    //Determinamos los anchos de columnas
                    Hoja.Range['A1','A1'].ColumnWidth:= 40; {1}
                    Hoja.Range['B1','B1'].ColumnWidth:= 10; {2}
                    Hoja.Range['C1','C1'].ColumnWidth:= 44; {3}
                    Hoja.Range['D1','D1'].ColumnWidth:= 9; {4}
                    Hoja.Range['E1','E1'].ColumnWidth:= 10; {5}
                    Hoja.Range['F1','F1'].ColumnWidth:= 12; {6}
                    Hoja.Range['G1','G1'].ColumnWidth:= 12; {7}
                    Hoja.Range['H1','H1'].ColumnWidth:= 12; {8}
                    Hoja.Range['I1','I1'].ColumnWidth:= 12; {9}
                    Hoja.Range['J1','J1'].ColumnWidth:= 12; {10}
                    Hoja.Range['K1','K1'].ColumnWidth:= 12; {11}
                    Hoja.Range['L1','L1'].ColumnWidth:= 12; {12}
                    Hoja.Range['M1','M1'].ColumnWidth:= 12; {13}
                    Hoja.Range['N1','N1'].ColumnWidth:= 12; {14}

                    Fila:=7;
                    while Not(ModuloBD.Q1.Eof) do begin
                       if (fila mod 2)=0 then
                          color:=clWhite
                       else
                          color:=clSilver;

                       if ModuloBD.Q1.FieldByName('total_venta').AsFloat = 0 then
                           PorcentReceta:=0
                       else
                           PorcentReceta:=(ModuloBD.Q1.FieldByName('total_costo').AsFloat*100)/(ModuloBD.Q1.FieldByName('Total_venta').AsFloat/1.19);

                       if ModuloBD.Q1.FieldByName('total_familia').AsFloat = 0 then
                           PorcentFamilia:=0
                       else
                           PorcentFamilia:=(ModuloBD.Q1.FieldByName('Total_venta').AsFloat/ModuloBD.Q1.FieldByName('total_familia').AsFloat)*100;

                       PorcentMixVenta:=(ModuloBD.Q1.FieldByName('Total_venta').AsFloat*100)/TotalVenta;
                       PorcentCostoTotal:=(ModuloBD.Q1.FieldByName('total_costo').AsFloat*100)/(TotalVenta/1.19);

                       Hoja.Cells.Item[fila, 1] := ModuloBD.Q1.FieldByName('nombre_familia').AsString;
                       Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 2] := ModuloBD.Q1.FieldByName('id_producto').AsString;
                       Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 3] := ModuloBD.Q1.FieldByName('nombre_producto').AsString;
                       Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 4] := ModuloBD.Q1.FieldByName('cantidad').AsString;
                       Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 5] := ModuloBD.Q1.FieldByName('costo').AsString;
                       Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 6] := ModuloBD.Q1.FieldByName('PrecioUnit').AsString;
                       Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 7] := ModuloBD.Q1.FieldByName('PrecioNeto').AsString;
                       Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 8] := ModuloBD.Q1.FieldByName('total_costo').AsString;
                       Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 9] := ModuloBD.Q1.FieldByName('Total_venta_neta').AsString;
                       Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 10] := ModuloBD.Q1.FieldByName('Total_venta').AsString;
                       Hoja.Range['J'+inttostr(fila),'J'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 11] := Format('%12.2f', [PorcentReceta]);
                       Hoja.Range['K'+inttostr(fila),'K'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 12] := Format('%12.2f', [PorcentFamilia]);
                       Hoja.Range['L'+inttostr(fila),'L'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 13] := Format('%12.2f', [PorcentMixVenta]);
                       Hoja.Range['M'+inttostr(fila),'M'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 14] := Format('%12.2f', [PorcentCostoTotal]);
                       Hoja.Range['N'+inttostr(fila),'N'+inttostr(fila)].Interior.Color := color;

                       ModuloBD.Q1.Next;
                       Fila:=Fila+1;
                    end;

                    Excel2.ActiveWorkbook.SaveAs( DestinoFile,
                                                  EmptyParam, EmptyParam, EmptyParam,
                                                  EmptyParam, EmptyParam, xlNoChange,
                                                  EmptyParam, EmptyParam, EmptyParam,
                                                  EmptyParam, 0);
                    Excel2.Quit;
                    Excel2.Disconnect;
              end;
          end;


       FrmRptMixVtaTeorica.QuickRep1.Preview;
       //qrc_mixvta.Preview;
    end;

    FrmRptMixVtaTeorica.Query1.Close;
    FrmRptMixVtaTeorica.Query2.Close;
    FrmRptMixVtaTeorica.Query3.Close;
end;

procedure TFrmFiltroMixVtaTeorica.rbOnlineClick(Sender: TObject);
begin
  if rbOnLine.Checked then
      chk_fecha.Checked:=False;
end;

procedure TFrmFiltroMixVtaTeorica.rbHistoricosClick(Sender: TObject);
begin
  if rbHistoricos.Checked then
      chk_fecha.Checked:=True;
end;

end.
