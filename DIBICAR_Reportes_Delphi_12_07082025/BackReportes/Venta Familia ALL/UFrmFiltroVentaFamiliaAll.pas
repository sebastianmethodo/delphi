unit UFrmFiltroVentaFamiliaAll;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, ComCtrls, DBCtrls, ExtCtrls, Shared,
  Vcl.OleServer, ExcelXP, Vcl.Grids, Vcl.Buttons;

type
  TFrmFiltroVtaFamiliaAll = class(TForm)
    Button1: TButton;
    Panel1: TPanel;
    chk_familia: TCheckBox;
    familia: TDBLookupComboBox;
    Panel2: TPanel;
    chk_producto: TCheckBox;
    producto: TDBLookupComboBox;
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    chk_fecha: TCheckBox;
    Button2: TButton;
    Panel4: TPanel;
    Label6: TLabel;
    chk_gral: TCheckBox;
    GroupBox2: TGroupBox;
    rdb_hist: TRadioButton;
    rdb_enlinea: TRadioButton;
    Panel5: TPanel;
    Label7: TLabel;
    chk_turno: TCheckBox;
    upd_turno: TUpDown;
    Txt_Turno: TEdit;
    Panel6: TPanel;
    Label8: TLabel;
    chk_CI: TCheckBox;
    QFamilia: TQuery;
    SourceFamilia: TDataSource;
    SourceProducto: TDataSource;
    QProducto: TQuery;
    Q1: TQuery;
    Q2: TQuery;
    cbx_CI: TDBLookupComboBox;
    DataSource1: TDataSource;
    Q_CI: TQuery;
    ProgressBar1: TProgressBar;
    Panel7: TPanel;
    Label9: TLabel;
    chk_op: TCheckBox;
    cbOperador: TDBLookupComboBox;
    ope_inactivos: TCheckBox;
    DSope: TDataSource;
    Qope: TQuery;
    Excel2: TExcelApplication;
    SaveDialog1: TSaveDialog;
    Panel9: TPanel;
    chk_excel: TCheckBox;
    Q3: TQuery;
    Query1: TQuery;
    chk_selec_multiple: TCheckBox;
    panel_listaprod: TPanel;
    Lbl_listaprod: TLabel;
    stg_listaprod: TStringGrid;
    btn_elimina: TBitBtn;
    chk_subfamilia: TCheckBox;
    Q4: TQuery;
    procedure Button2Click(Sender: TObject);
    procedure chk_familiaClick(Sender: TObject);
    procedure chk_productoClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure chk_CIClick(Sender: TObject);
    procedure chk_turnoClick(Sender: TObject);
    procedure rdb_enlineaClick(Sender: TObject);
    procedure chk_fechaClick(Sender: TObject);
    procedure chk_gralClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure ope_inactivosClick(Sender: TObject);
    procedure chk_opClick(Sender: TObject);
    procedure chk_selec_multipleClick(Sender: TObject);
    procedure productoClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure LimpiaGrilla;
    procedure btn_eliminaClick(Sender: TObject);
    procedure familiaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroVtaFamiliaAll: TFrmFiltroVtaFamiliaAll;

implementation

uses UFrmRptVentaFamiliaAll;

{$R *.dfm}


Procedure TFrmFiltroVtaFamiliaAll.LimpiaGrilla;
var
   i : integer;
begin
    for i:=1 to stg_listaprod.RowCount do
         stg_listaprod.Rows[i].Clear;
    stg_listaprod.RowCount:=2;
end;

procedure TFrmFiltroVtaFamiliaAll.Button2Click(Sender: TObject);
begin
    Close;
end;

procedure TFrmFiltroVtaFamiliaAll.chk_familiaClick(Sender: TObject);
begin
    if chk_familia.Checked then
       familia.Enabled:=True
    else
       familia.Enabled:=False;
end;

procedure TFrmFiltroVtaFamiliaAll.chk_productoClick(Sender: TObject);
begin
    if chk_producto.Checked then
        producto.Enabled:=True
    else
        producto.Enabled:=False;
end;

procedure TFrmFiltroVtaFamiliaAll.chk_selec_multipleClick(Sender: TObject);
begin
  if chk_selec_multiple.Checked then begin
     panel_listaprod.Enabled:=True;
     Lbl_ListaProd.Enabled:=True;
     stg_listaprod.Enabled:=True;
     btn_elimina.Enabled:=True;
  end
  else begin
     panel_listaprod.Enabled:=False;
     Lbl_ListaProd.Enabled:=False;
     stg_listaprod.Enabled:=False;
     btn_elimina.Enabled:=False;
  end;
end;

procedure TFrmFiltroVtaFamiliaAll.FormCreate(Sender: TObject);
begin
    Desde.DateTime:=StrToDate(DiaFiscalBD);
    Hasta.DateTime:=StrToDate(DiaFiscalBD);
end;

procedure TFrmFiltroVtaFamiliaAll.FormShow(Sender: TObject);
begin
     stg_listaprod.Cells[0,0]:='Producto';
     stg_listaprod.Cells[1,0]:='ID';

     stg_listaprod.ColWidths[0]:=250;
     stg_listaprod.ColWidths[1]:=-1;

     LimpiaGrilla;
end;

procedure TFrmFiltroVtaFamiliaAll.chk_CIClick(Sender: TObject);
begin
    if chk_CI.Checked then
        cbx_CI.Enabled:=True
    else
        cbx_CI.Enabled:=False;
end;

procedure TFrmFiltroVtaFamiliaAll.chk_turnoClick(Sender: TObject);
begin
    if rdb_enlinea.Checked then
        chk_turno.Checked:=False;


    if chk_turno.Checked then begin
        Txt_Turno.Enabled:=True;
        upd_turno.Enabled:=True;
    end
    else begin
        Txt_Turno.Enabled:=False;
        upd_turno.Enabled:=False;
    end;
end;

procedure TFrmFiltroVtaFamiliaAll.familiaClick(Sender: TObject);
var
   s:string;
begin
   s:='select id_familia from familia where fambase = '+IntToStr(familia.keyvalue);
   PQuery(Q4,s,'o','Buscando sub-familias');
   if not(Q4.Eof) then
      chk_subfamilia.visible:=true
   else begin
      chk_subfamilia.Checked:=false;
      chk_subfamilia.Visible:=false;
   end;
end;

procedure TFrmFiltroVtaFamiliaAll.rdb_enlineaClick(Sender: TObject);
begin
    if rdb_enlinea.Checked then begin
       chk_fecha.Checked:=False;
       chk_turno.Checked:=False;
    end;
end;

procedure TFrmFiltroVtaFamiliaAll.chk_fechaClick(Sender: TObject);
begin
   if rdb_enlinea.Checked then
       chk_fecha.Checked:=False;
end;

procedure TFrmFiltroVtaFamiliaAll.chk_gralClick(Sender: TObject);
begin
    if chk_gral.Checked then begin
        chk_fecha.Checked:=False;
        chk_familia.Checked:=False;
        chk_producto.Checked:=False;
        chk_CI.Checked:=False;
        chk_turno.Checked:=False;
        chk_op.Checked:=False;
    end;
end;

procedure TFrmFiltroVtaFamiliaAll.btn_eliminaClick(Sender: TObject);
var
  i:integer;
begin
   if stg_listaprod.RowCount > 2 then begin
     for i:=stg_listaprod.row to stg_listaprod.rowcount-2 do
        stg_listaprod.rows[i]:=stg_listaprod.rows[i+1];
     stg_listaprod.rowcount:=stg_listaprod.rowcount-1;
   end
   else
      stg_listaprod.Rows[stg_listaprod.Row].Clear;
end;

procedure TFrmFiltroVtaFamiliaAll.Button1Click(Sender: TObject);
Var
    s, s2:string;
    FiltroFecha,FiltroFamilia,FiltroProducto,FiltroCI,FiltroTurno:string;
    Orden,Tablas,Fecha:string;
    FiltroOpe:string;
    i:integer;
    IdProductos:string;
    DescripcionProducto:string;

   {Variables para Exportacion}
    Hoja:_WorkSheet;
    color:OleVariant;
    NombreLocal,DireccionLocal,TelefonoLocal:string;
    Fila:integer;
    DestinoFile,NombreFamilia,Fechas:string;
    TotalVenta:real;
    TotalVentaProducto:real;
    PorcenVtaTotal:real;
    TotalFinalTotVenta,TotalFinalPorcentVenta:real;
    GeneroArchivo:Boolean;
   {-}
begin
    FormatSettings.DateSeparator := '-';
    FormatSettings.ShortDateFormat:='yyyy-mm-dd';

    FiltroFecha:='';
    FiltroFamilia:='';
    FiltroProducto:='';
    FiltroCI:='';
    FiltroTurno:='';
    FiltroOpe:='';
    Orden:='';
    Tablas:='';

    ProgressBar1.Position:=0;

    Application.CreateForm(TFrmRptVtaFamiliaAll,FrmRptVtaFamiliaAll);    
    s:='DELETE FROM RptVtaFamiliaAll';
    PQuery(Q1,s,'e','');

    if chk_gral.Checked then begin
         Fecha:='TODOS LOS DATOS DISPONIBLES';
//         s:='SELECT f.id_familia, v.id_producto,sum(cantidad) cantidad, PrecioUnit, sum(PrecioUnit*cantidad) Total '
         s:='SELECT f.id_familia,f.descripcion as descripcion, v.id_producto,sum(cantidad) cantidad, PrecioUnit, sum(PrecioUnit*cantidad) Total '
              +'FROM  Familia  f , VentaHist v  WHERE (v.id_familia = f.id_Familia) '
              +'group by f.id_familia,f.descripcion,v.id_producto,v.desc_prod,v.PrecioUnit '
              +'order by f.id_familia,v.id_producto';
         PQuery(Q1,s,'o','');
         while not(Q1.Eof) do begin
//            s:='insert into RptVtaFamiliaAll (id_familia, id_producto, cantidad, preciounit, total ) '
              s:='insert into RptVtaFamiliaAll (id_familia,nombre_familia,id_producto, cantidad, preciounit, total ) '
                  +' values ('
                  +Q1.FieldByName('id_familia').AsString+','
                  +Q1.FieldByName('descripcion').AsString+','
                  +Q1.FieldByName('id_producto').AsString+','
                  +Q1.FieldByName('cantidad').AsString+','
                  +Q1.FieldByName('preciounit').AsString+','
                  +Q1.FieldByName('total').AsString+')';
              PQuery(Q2,s,'e','');

              ProgressBar1.StepIt;
              Q1.Next;
         end;

         s2:='select sum(preciounit*cantidad) as total from ventahist';
    end
    else begin
         if chk_fecha.Checked then
             FiltroFecha:=' and v.fecha>="'+DateToStr(desde.DateTime)+'" and v.fecha<="'+DateToStr(hasta.DateTime)+'" ';

         if chk_familia.Checked then
            if chk_subfamilia.Checked = true then
               FiltroFamilia:=' and f.fambase='+IntToStr(familia.keyvalue)+' '
            else
               FiltroFamilia:=' and f.id_familia='+IntToStr(familia.KeyValue)+' ';

         if chk_producto.Checked then begin
            if chk_selec_multiple.Checked then begin
                IdProductos:='(0,';
                for i:=1 to stg_listaprod.RowCount-1 do
                   if stg_listaprod.Rows[i].Strings[0] <> '' then
                       IdProductos:=IdProductos+stg_listaprod.Rows[i].Strings[1]+',';

                IdProductos:=copy(IdProductos,1,length(IdProductos)-1)+') ';

                FiltroProducto:=' and v.id_producto in '+IdProductos;
            end
            else
              FiltroProducto:=' and v.id_producto='+IntToStr(producto.KeyValue)+' ';
         end;

         if chk_CI.Checked then
             if rdb_hist.Checked then
                 FiltroCI:=' and v.centroingreso='+IntToStr(cbx_CI.KeyValue)+' '
             else
                 FiltroCI:=' and c.id_centroingreso='+IntToStr(cbx_CI.KeyValue)+' ';

        if chk_turno.Checked then
              FiltroTurno:=' and v.id_turno='+Txt_Turno.Text+' ';

         if chk_op.Checked then begin
             FiltroOpe:=' and v.id_operador='+IntToStr(cbOperador.KeyValue);
             FrmRptVtaFamiliaAll.QLb_Operador.Caption:='Operador: '+cbOperador.Text;
         end
         else
             FrmRptVtaFamiliaAll.QLb_Operador.Caption:='Operaddor: TODOS';

         if rdb_hist.Checked then begin
                 DescripcionProducto:=' (v.desc_prod) as nombreproducto ';
                 Fecha:='DESDE: '+DateToStr(desde.DateTime)+' / HASTA: '+DateToStr(hasta.DateTime);

                 s:='SELECT f.id_familia,f.descripcion, v.id_producto,v.desc_prod as nombreproducto, sum(cantidad) cantidad, PrecioUnit, sum(PrecioUnit*cantidad) Total '
                      +'FROM Familia  f , VentaHist v '
                      +' WHERE (v.id_familia = f.id_Familia) '
                      +FiltroFecha
                      +FiltroFamilia
                      +FiltroProducto
                      +FiltroCI
                      +FiltroTurno
                      +FiltroOpe
                      +' group by f.id_familia,f.descripcion,v.id_producto,v.desc_prod,v.PrecioUnit '
                      +' order by f.id_familia,v.id_producto';
         end
         else begin
                 Fecha:=DiaFiscalBD;

                 s:='SELECT f.id_familia,f.descripcion, v.id_producto, p.descripcion as nombreproducto, '
                      +'sum(cantidad) cantidad, PrecioUnit, sum(PrecioUnit*cantidad) Total '
                      +'FROM  Familia  f , Pedido v, producto p '
                      +'WHERE f.id_familia = p.id_Familia and v.id_producto=p.id_producto '
                      +FiltroFecha
                      +FiltroFamilia
                      +FiltroProducto
                      +FiltroCI
                      +FiltroTurno
                      +FiltroOpe
                      +' group by f.id_familia,f.descripcion,v.id_producto,p.descripcion,v.PrecioUnit '
                      +' order by f.id_familia,v.id_producto';
         end;

         PQuery(Q1,s,'o','');
         while not(Q1.Eof) do
          begin
              s:='insert into RptVtaFamiliaAll (id_familia,nombre_familia,nombre_producto,id_producto, cantidad, preciounit, total ) '
                  +' values ('
                  +Q1.FieldByName('id_familia').AsString+','
                  +'"'+Q1.FieldByName('descripcion').AsString+'",'
                  +'"'+Q1.FieldByName('nombreproducto').AsString+'",'
                  +Q1.FieldByName('id_producto').AsString+','
                  +Q1.FieldByName('cantidad').AsString+','
                  +Q1.FieldByName('preciounit').AsString+','
                  +Q1.FieldByName('total').AsString+')';
              PQuery(Q2,s,'e','');
              ProgressBar1.StepIt;
              Q1.Next;
         end;
///////////////    INSRETO LOS QUE NO TIENEN VENTA PARA EL PERIODO    //////////////
///



if (chk_gral.Checked=False) and (chk_producto.Checked=False) then
begin

if rdb_hist.Checked then
  begin
   s:='select p.id_producto as id_producto,p.DESCRIPCION as desc_prod,f.ID_FAMILIA as id_familia,'
   +'f.DESCRIPCION as descripcion,p.precio1 as preciounit from producto p, familia f  '
    +'where f.id_familia=p.ID_FAMILIA and not EXISTS (SELECT NULL FROM ventahist v '
    +'WHERE p.id_producto = v.id_producto '+FiltroFecha+')'+FiltroFamilia;
  end
 Else
  begin
   s:='select p.id_producto as id_producto,p.DESCRIPCION as desc_prod,f.ID_FAMILIA as id_familia,'
    +'f.DESCRIPCION as descripcion,p.precio1 as preciounit from producto p, familia f  '
    +'where f.id_familia=p.ID_FAMILIA and not EXISTS (SELECT NULL FROM pedido v '
    +'WHERE p.id_producto = v.id_producto '+FiltroFecha+')'+FiltroFamilia;
  end;
          PQuery(Q1,s,'o','');
         while not(Q1.Eof) do
          begin
        //            s:='insert into RptVtaFamiliaAll (id_familia, id_producto, cantidad, preciounit, total ) '
              s:='insert into RptVtaFamiliaAll (id_familia,nombre_familia,nombre_producto,id_producto, cantidad, preciounit, total ) '
                  +' values ('
                  +Q1.FieldByName('id_familia').AsString+','
                  +'"'+Q1.FieldByName('descripcion').AsString+'",'
                  +'"'+Q1.FieldByName('desc_prod').AsString+'",'
                  +Q1.FieldByName('id_producto').AsString+','
                  +'0,'
                  +Q1.FieldByName('preciounit').AsString+','
                  +'0)';
              PQuery(Q2,s,'e','');
              ProgressBar1.StepIt;
              Q1.Next;
         end;
End;

if chk_gral.Checked then
begin
     s:='select p.id_producto as id_producto,p.DESCRIPCION as desc_prod,f.ID_FAMILIA as id_familia,'
    +'f.DESCRIPCION as descripcion,p.precio1 as preciounit from producto p, familia f  '
    +'where f.id_familia=p.ID_FAMILIA and not EXISTS (SELECT NULL FROM ventahist v '
    +'WHERE p.id_producto = v.id_producto)';
          PQuery(Q1,s,'o','');
         while not(Q1.Eof) do
          begin
        //            s:='insert into RptVtaFamiliaAll (id_familia, id_producto, cantidad, preciounit, total ) '
              s:='insert into RptVtaFamiliaAll (id_familia,nombre_familia,nombre_producto,id_producto, cantidad, preciounit, total ) '
                  +' values ('
                  +Q1.FieldByName('id_familia').AsString+','
                  +'"'+Q1.FieldByName('descripcion').AsString+'",'
                  +'"'+Q1.FieldByName('desc_prod').AsString+'",'
                  +Q1.FieldByName('id_producto').AsString+','
                  +'0,'
                  +Q1.FieldByName('preciounit').AsString+','
                  +'0)';
              PQuery(Q2,s,'e','');
              ProgressBar1.StepIt;
              Q1.Next;
         end;
end;






         if rdb_hist.Checked then begin
             s2:='select sum(preciounit*cantidad) as total '
                  +'from ventahist v where v.fecha>="'+DateToStr(desde.DateTime)
                  +'" and v.fecha<="'+DateToStr(hasta.DateTime)+'"';
         end
         else begin
             s2:='select sum(preciounit*cantidad) as total '
                  +'from pedido';
         end;
    end;

////// PICAR AQUI ////////
///
///
{    s:='SELECT f.id_familia, f.descripcion as "nom_familia", p.id_producto, p.descripcion as "nom_producto" '
         +'from familia f, producto p '
         +'where f.id_familia=p.id_familia and f.activo=1';
    PQuery(Q1,s,'o','');
    while NOT(Q1.Eof) do begin
        s:='select id_producto from RptVtaFamiliaAll where id_producto='
            +Q1.FieldByName('id_producto').AsString;
        PQuery(Q2,s,'o','');
        if Q2.FieldByName('id_producto').AsString = '' then begin
            s:='INSERT INTO RptVtaFamiliaAll (id_familia,nombre_familia,'
                 +'id_producto,nombre_producto,cantidad,preciounit,total) VALUES ('
                 +Q1.FieldByName('id_familia').AsString+','
                 +'"'+Q1.FieldByName('nom_familia').AsString+'",'
                 +Q1.FieldByName('id_producto').AsString+','
                 +'"'+Q1.FieldByName('nom_producto').AsString+'",'
                 +'0,0,0)';
            PQuery(Q2,s,'e','');
        end
        else begin
              s:='UPDATE RptVtaFamiliaAll SET nombre_familia="'+Q1.FieldByName('nom_familia').AsString+'",'
                    +'nombre_producto="'+Q1.FieldByName('nom_producto').AsString+'" '
                    +' WHERE id_producto='+Q1.FieldByName('id_producto').AsString
                    +' and id_familia='+Q1.FieldByName('id_familia').AsString;
              PQuery(Q2,s,'e','');
        end;

        ProgressBar1.StepIt;
        Q1.Next;
    end;
             }


    FrmRptVtaFamiliaAll.fecha.Caption:=Fecha;

    FrmRptVtaFamiliaAll.Query2.Close;
    FrmRptVtaFamiliaAll.Query2.SQL.Clear;
    FrmRptVtaFamiliaAll.Query2.SQL.Add(s2);
    FrmRptVtaFamiliaAll.Query2.Open;

    FrmRptVtaFamiliaAll.Query1.Close;
    FrmRptVtaFamiliaAll.Query1.SQL.Clear;
    FrmRptVtaFamiliaAll.Query1.SQL.Add('select * from RptVtaFamiliaAll order by id_familia, id_producto');
    FrmRptVtaFamiliaAll.Query1.Open;

    if FrmRptVtaFamiliaAll.Query1.Eof then
        ShowMessage('No existen datos para mostrar')
    else begin
          if chk_excel.Checked then begin
              s:='select nombre, direccion,telefono from conf_sistema';
              PQuery(Q3,s,'o','seleccionando datos del local');
              NombreLocal:=Q3.fieldbyname('nombre').asstring;
              DireccionLocal:=Q3.fieldbyname('direccion').asstring;
              TelefonoLocal:=Q3.fieldbyname('telefono').asstring;

              Q3.Close;
              Q3.SQL.Clear;
              Q3.SQL.Add(FrmRptVtaFamiliaAll.query1.sql.text);
              Q3.Open;

              Query1.Close;
              Query1.SQL.Clear;
              Query1.SQL.Add(FrmRptVtaFamiliaAll.query2.SQL.Text);
              Query1.Open;
              TotalVenta:=Query1.FieldByName('Total').AsFloat;

              //Lo primero que hacemos antes de salir es guardarlo
              FormatSettings.ShortDateFormat:='yyyymmdd';
              Fechas:=DatetoStr(Desde.DateTime)+'_'+DatetoStr(Hasta.DateTime);
              SaveDialog1.FileName:='Venta_Familia_Todas'+Fechas+'.xls';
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
                    Hoja.Name := 'Venta Familia Todas';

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

                    Hoja.Cells.Item[4, 1] := 'Fecha: '+Fechas;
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

                    Hoja.Cells.Item[6, 5] := 'Precio Unitario';
                    Hoja.Range['E6','E6'].Font.Bold := True;
                    Hoja.Range['E6','E6'].Font.Color := clBlack;
                    Hoja.Range['E6','E6'].Borders.Color := clBlack;
                    Hoja.Range['E6','E6'].Interior.Color := clMoneyGreen;
                    Hoja.Range['E6','E6'].HorizontalAlignment := xlCenter;
                    Hoja.Range['E6','E6'].WrapText := True;

                    Hoja.Cells.Item[6, 6] := 'Total Venta';
                    Hoja.Range['F6','F6'].Font.Bold := True;
                    Hoja.Range['F6','F6'].Font.Color := clBlack;
                    Hoja.Range['F6','F6'].Borders.Color := clBlack;
                    Hoja.Range['F6','F6'].Interior.Color := clMoneyGreen;
                    Hoja.Range['F6','F6'].HorizontalAlignment := xlCenter;
                    Hoja.Range['F6','F6'].WrapText := True;

                    Hoja.Cells.Item[6, 7] := '% Venta Total';
                    Hoja.Range['G6','G6'].Font.Bold := True;
                    Hoja.Range['G6','G6'].Font.Color := clBlack;
                    Hoja.Range['G6','G6'].Borders.Color := clBlack;
                    Hoja.Range['G6','G6'].Interior.Color := clMoneyGreen;
                    Hoja.Range['G6','G6'].HorizontalAlignment := xlCenter;
                    Hoja.Range['G6','G6'].WrapText := True;

                    //Determinamos los anchos de columnas
                    Hoja.Range['A1','A1'].ColumnWidth:= 40; {1}
                    Hoja.Range['B1','B1'].ColumnWidth:= 10; {2}
                    Hoja.Range['C1','C1'].ColumnWidth:= 44; {3}
                    Hoja.Range['D1','D1'].ColumnWidth:= 12; {4}
                    Hoja.Range['E1','E1'].ColumnWidth:= 10; {5}
                    Hoja.Range['F1','F1'].ColumnWidth:= 12; {6}
                    Hoja.Range['G1','G1'].ColumnWidth:= 12; {7}

                    Fila:=7;
                    NombreFamilia:=Q3.FieldByName('nombre_familia').AsString;
                    TotalFinalTotVenta:=0;
                    TotalFinalPorcentVenta:=0;
                    while Not(Q3.Eof) do begin
                       if NombreFamilia <> Q3.FieldByName('nombre_familia').AsString then
                           NombreFamilia:=Q3.FieldByName('nombre_familia').AsString;

                       if (fila mod 2)=0 then
                          color:=clWhite
                       else
                          color:=clSilver;

                       TotalVentaProducto:=Q3.FieldByName('total').AsFloat;
                       PorcenVtaTotal:=TotalVentaProducto/TotalVenta*100;

                       TotalFinalTotVenta:=TotalFinalTotVenta+TotalVentaProducto;
                       TotalFinalPorcentVenta:=TotalFinalPorcentVenta+PorcenVtaTotal;

                       Hoja.Cells.Item[fila, 1] := NombreFamilia;
                       Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 2] := Q3.FieldByName('id_producto').AsString;
                       Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 3] := Q3.FieldByName('nombre_producto').AsString;
                       Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 4] := Q3.FieldByName('cantidad').AsString;
                       Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 5] := Q3.FieldByName('PrecioUnit').AsString;
                       Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 6] := Format('%12.2f', [TotalVentaProducto]);
                       Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 7] := Format('%12.2f', [PorcenVtaTotal])+'%';
                       Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

                       Q3.Next;
                       Fila:=Fila+1;
                    end;

                    Hoja.Cells.Item[fila, 1] := 'TOTALES';
                    Hoja.Cells.Item[fila, 6] := Format('%12.2f', [TotalFinalTotVenta]);
                    Hoja.Cells.Item[fila, 7] := Format('%12.2f', [TotalFinalPorcentVenta]);

                    Excel2.ActiveWorkbook.SaveAs( DestinoFile,
                                                  EmptyParam, EmptyParam, EmptyParam,
                                                  EmptyParam, EmptyParam, xlNoChange,
                                                  EmptyParam, EmptyParam, EmptyParam,
                                                  EmptyParam, EmptyParam, 0);

                    Excel2.Quit;
                    Excel2.Disconnect;
              end;
          end;
          FrmRptVtaFamiliaAll.QuickRep1.Preview;
    end;

    ProgressBar1.Position:=0;
end;

procedure TFrmFiltroVtaFamiliaAll.ope_inactivosClick(Sender: TObject);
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

procedure TFrmFiltroVtaFamiliaAll.productoClick(Sender: TObject);
var
  Fila:TStringList;
  MaxFila:integer;
  I: Integer;
begin
  if chk_selec_multiple.Checked then begin

   for I :=1 to stg_listaprod.RowCount -1 do
     begin
        if stg_listaprod.Cells[1,i]=IntToStr(producto.KeyValue) then
           exit;
     end;

    MaxFila:=stg_listaprod.RowCount-1;
    Fila:=TStringList.Create;
    with Fila do begin
        Add(producto.Text);
        Add(IntToStr(producto.KeyValue));
    end;
    stg_listaprod.Rows[MaxFila]:=Fila;
    stg_listaprod.RowCount:=stg_listaprod.RowCount+1;
    Fila.Free;
  end;
end;

procedure TFrmFiltroVtaFamiliaAll.chk_opClick(Sender: TObject);
begin
    if chk_op.Checked then
       cboperador.Enabled:=True
    else
       cboperador.Enabled:=False;
end;

end.
