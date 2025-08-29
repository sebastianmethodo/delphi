unit UFrmVtaProductoMensual;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ExtCtrls, System.StrUtils,
  Vcl.DBCtrls, Vcl.OleServer, ExcelXP, Data.DB, Shared,
  Vcl.Buttons, Vcl.Grids, Data.Win.ADODB;

type
  TFrmVtaProductoMensual = class(TForm)
    Panel3: TPanel;
    Label5: TLabel;
    chk_fecha: TCheckBox;
    Panel1: TPanel;
    chkFamilia: TCheckBox;
    cbx_familia: TDBLookupComboBox;
    Panel2: TPanel;
    Label3: TLabel;
    chkProducto: TCheckBox;
    cbx_producto: TDBLookupComboBox;
    Label4: TLabel;
    Button2: TButton;
    Excel: TExcelApplication;
    Button1: TButton;
    DataSource2: TDataSource;
    DataSource3: TDataSource;
    Memo1: TMemo;
    SaveDialog1: TSaveDialog;
    Label1: TLabel;
    Desde: TDateTimePicker;
    Label2: TLabel;
    hasta: TDateTimePicker;
    StatusBar1: TStatusBar;
    Button3: TButton;
    panel_listaprod: TPanel;
    Lbl_listaprod: TLabel;
    stg_listaprod: TStringGrid;
    btn_elimina: TBitBtn;
    chk_selec_multiple: TCheckBox;
    ADOQuery1: TADOQuery;
    ADOQuery2: TADOQuery;
    procedure FormCreate(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure chkFamiliaClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure hastaExit(Sender: TObject);
    procedure chkProductoClick(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure chk_selec_multipleClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    Procedure LimpiaGrilla;
    procedure cbx_productoClick(Sender: TObject);
    procedure btn_eliminaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;


var
  FrmVtaProductoMensual: TFrmVtaProductoMensual;

implementation

uses DmBD;

{$R *.dfm}

Procedure TFrmVtaProductoMensual.LimpiaGrilla;
var
   i : integer;
begin
    for i:=1 to stg_listaprod.RowCount do
         stg_listaprod.Rows[i].Clear;
    stg_listaprod.RowCount:=2;
end;

procedure TFrmVtaProductoMensual.btn_eliminaClick(Sender: TObject);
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

procedure TFrmVtaProductoMensual.Button1Click(Sender: TObject);
Var
  FiltroFecha,FechaProceso:string;
  s:string;
  FiltroFamilia,FiltroProducto:string;
  ArregloFechas:Array of string;
  IdProductos:string;
  NombreProducto:string;

  {Variables Excel}
  Hoja:_WorkSheet;
  color:OleVariant;
  NombreLocal,DireccionLocal,TelefonoLocal:string;
  DestinoFile, Fechas:string;
  Fila,Columna:integer;
  i,j,IDX:integer;
  LETRAS1,LETRAS2:TCharArray;
  LetrasExcel:Array of string;
  RangoMaximo:string;
  TotalXFila:real;
  GeneroArchivo:Boolean;
begin
  {Ajustes de variables}
  LETRAS1:=['A','B','C','D','E','F','G','H','I','J','K','L','M','N','O','P','Q','R','S','T','U','V','W','X','Y','Z'];
  LETRAS2:=['A','B','C','D','E','F','G','H','I','J','K','L','M','N','O','P','Q','R','S','T','U','V','W','X','Y','Z'];

  SetLength(LetrasExcel, 700);
  IDX:=0;
  for i := 2 to High(LETRAS1) do begin
     LetrasExcel[IDX]:=LETRAS1[i];
     IDX:=IDX+1;
  end;

  for i := 0 to High(LETRAS1) do
    for j := 0 to High(LETRAS2) do begin
      LetrasExcel[IDX]:=LETRAS1[i]+LETRAS2[j];
      IDX:=IDX+1;
    end;
  {-}

  FormatSettings.DateSeparator := '-';
  FormatSettings.ShortDateFormat:='yyyy-mm-dd';

  if Not(chk_fecha.Checked) then begin
    ShowMessage('Debe seleccionar el rango de fechas que desea consultar!');
    Exit;
  end;

  //Lo primero que hacemos antes de salir es guardarlo
  FormatSettings.ShortDateFormat:='yyyymmdd';
  Fechas:=DatetoStr(Desde.DateTime)+'_'+DatetoStr(Hasta.DateTime);
  SaveDialog1.FileName:='VentaProductoMensual_'+Fechas+'.xls';
  if SaveDialog1.Execute then begin
    DestinoFile:=SaveDialog1.FileName;
    GeneroArchivo:=True;
  end
  else
     GeneroArchivo:=False;

  if GeneroArchivo then begin
        StatusBar1.SimpleText:='PROCESANDO........... ESPERE POR FAVOR.';
        s:='delete from rptvtaproductomensual';
        PQueryADO(ModuloBD.Q1,s,'e','');

        s:='delete from rptdetallevtamensual';
        PQueryADO(ModuloBD.Q1,s,'e','');

        FiltroFamilia:='';
        FiltroProducto:='';

        if chkfamilia.Checked then
           FiltroFamilia:=' and id_familia='+IntToStr(cbx_familia.KeyValue)+' ';

        if chkproducto.Checked then begin
           if chk_selec_multiple.Checked then begin
             IdProductos:='(0,';
             for i:=1 to stg_listaprod.RowCount-1 do
                if stg_listaprod.Rows[i].Strings[0] <> '' then
                   IdProductos:=IdProductos+stg_listaprod.Rows[i].Strings[1]+',';

                IdProductos:=copy(IdProductos,1,length(IdProductos)-1)+') ';

             FiltroProducto:=' and id_producto in '+IdProductos;
           end
           else
              FiltroProducto:=' and id_producto='+IntToStr(cbx_producto.KeyValue)+' ';
        end;

        FiltroFecha:=' fecha>='''+DateToStr(Desde.DateTime)+''' and fecha<='''+DateToStr(Hasta.DateTime)+''' ';

        s:='select distinct(fecha) as fecha from ventahist where '
              +FiltroFecha
              +FiltroFamilia
              +FiltroProducto
              +' Order by fecha';
        PQueryADO(ModuloBD.Q1,s,'o','');
        SetLength(ArregloFechas, ModuloBD.Q1.RecordCount);
        if ModuloBD.Q1.RecordCount = 0 then begin
           ShowMessage('No existen registros que mostrar');
           Exit;
        end;

        IDX:=0;
        while Not(ModuloBD.Q1.Eof) do begin
           ArregloFechas[IDX]:=ModuloBD.Q1.FieldByName('fecha').AsString;

           IDX:=IDX+1;
           ModuloBD.Q1.Next;
        end;

        {
          se debe modifiar esta seccion por productos borrados
          15/06/2022
        }
        s:='select distinct(id_producto) as codigo from ventahist where '
              +FiltroFecha
              +FiltroFamilia
              +FiltroProducto
              +' Order by id_producto';
        PQueryADO(ModuloBD.Q1,s,'o','');
        while Not(ModuloBD.Q1.Eof) do begin
          s:='select descripcion from producto where id_producto='+ModuloBD.Q1.FieldByName('codigo').AsString;
          PQueryADO(ModuloBD.Q2,s,'o','');
          if ModuloBD.Q2.FieldByName('descripcion').AsString = '' then begin
              s:='select top 1 desc_prod from ventahist where id_producto='+ModuloBD.Q1.FieldByName('codigo').AsString
                   +' and desc_prod is not null';
              PQueryADO(ModuloBD.Q2,s,'o','');
              if ModuloBD.Q2.FieldByName('desc_prod').AsString = '' then
                 NombreProducto:='PRODUCTO ELIMINADO'
              else
                 NombreProducto:=ModuloBD.Q2.FieldByName('desc_prod').AsString;
          end
          else
             NombreProducto:=ModuloBD.Q2.FieldByName('descripcion').AsString;

          {
            se cambia la insercion del nombre del producto, para cuando el producto sea eliminado
            15/06/2022
          }
          s:='Insert into rptvtaproductomensual (id_producto, nombre) values ('
                +ModuloBD.Q1.FieldByName('codigo').AsString+','
                +''''+NombreProducto+''')';
          PQueryADO(ModuloBD.Q2,s,'e','');

          for I := 0 to (IDX-1) do begin
             s:='insert into rptdetallevtamensual (id_producto, cantidad, fecha) values ('
                  +ModuloBD.Q1.FieldByName('codigo').AsString+',0,'
                  +''''+ArregloFechas[I]+''')';
             PQueryADO(ModuloBD.Q2,s,'e','');
          end;

          ModuloBD.Q1.Next;
        end;
        RangoMaximo:=LetrasExcel[IDX-1];


        s:='select sum(cantidad) as total, id_producto, fecha from ventahist '
             +'where '+FiltroFecha
             +FiltroFamilia
             +FiltroProducto
             +' GROUP by fecha, id_producto';
        PQueryADO(ModuloBD.Q1,s,'o','');
        while Not(ModuloBD.Q1.Eof) do begin
            s:='update rptdetallevtamensual set cantidad='
                  +ModuloBD.Q1.FieldByName('total').AsString
                  +' where id_producto='+ModuloBD.Q1.FieldByName('id_producto').AsString
                  +' and fecha='''+ModuloBD.Q1.FieldByName('fecha').AsString+'''';
            PQueryADO(ModuloBD.Q2,s,'e','');

            ModuloBD.Q1.Next;
        end;

       {Generamos la exportacion a excel}
       s:='select nombre, direccion,telefono from conf_sistema';
       PQueryADO(ModuloBD.Q1,s,'o','seleccionando datos del local');
       NombreLocal:=ModuloBD.Q1.fieldbyname('nombre').asstring;
       DireccionLocal:=ModuloBD.Q1.fieldbyname('direccion').asstring;
       TelefonoLocal:=ModuloBD.Q1.fieldbyname('telefono').asstring;

       FormatSettings.ShortDateFormat:='dd-mm-yyyy';
       Fechas:=DatetoStr(Desde.DateTime)+' al '+DatetoStr(Hasta.DateTime);

       // Abrimos excel
       Excel.Connect;

       // Creamos un nuevo libro con tres hojas (predeterminado)
       Excel.Workbooks.Add( NULL, 0 );

       {
          Con esto oculto el archivo que se esta generando
          01/04/2020
          by A.N.
       }
       Excel.Visible[0]:=False;

       // Apuntamos a la primera hoja y le cambiamos el nombre
       Hoja := Excel.Worksheets.Item[1] as _WorkSheet;
       Hoja.Name := 'Venta Mensual';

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

       //Determinamos los anchos de columnas
       Hoja.Range['A1','A1'].ColumnWidth:= 10;
       Hoja.Range['B1','B1'].ColumnWidth:= 40;

       Columna:=3;
       Fila:=6;
       Hoja.Cells.Item[Fila, 1] := 'Código';
       Hoja.Cells.Item[Fila, 2] := 'Nombre';
       for I := 0 to (Idx-1) do begin
          Hoja.Cells.Item[Fila, Columna] := ArregloFechas[I];
          Columna:=Columna+1;
       end;
       Hoja.Cells.Item[Fila, Columna] := 'TOTALES';


       s:='select id_producto, nombre from rptvtaproductomensual';
       PQueryADO(ModuloBD.Q1,s,'o','');
       Fila:=7;
       while Not(ModuloBD.Q1.Eof) do begin
          if (Fila mod 2)=0 then
             color:=clWhite
          else
             color:=clSilver;

          Hoja.Cells.Item[Fila, 1] := ModuloBD.Q1.FieldByName('id_producto').AsString;
          Hoja.Range['A'+inttostr(Fila),'A'+inttostr(Fila)].Interior.Color := color;
          Hoja.Cells.Item[Fila, 2] := ModuloBD.Q1.FieldByName('nombre').AsString;
          Hoja.Range['B'+inttostr(Fila),'B'+inttostr(Fila)].Interior.Color := color;

          Fila:=Fila+1;
          ModuloBD.Q1.Next;
       end;


       s:='select id_producto from rptvtaproductomensual';
       PQueryADO(ModuloBD.Q1,s,'o','');
       Fila:=7;
       while Not(ModuloBD.Q1.Eof) do begin
          if (Fila mod 2)=0 then
             color:=clWhite
          else
             color:=clSilver;

          s:='select id_producto,cantidad,fecha '
              +'from rptdetallevtamensual '
              +'where id_producto='+ModuloBD.Q1.FieldByName('id_producto').AsString
              +' order by fecha';
          PQueryADO(ModuloBD.Q2,s,'o','');
          Columna:=3;
          TotalXFila:=0;
          while Not(ModuloBD.Q2.Eof) do begin
              TotalXFila:=TotalXFila+ModuloBD.Q2.FieldByName('cantidad').AsFloat;

              Hoja.Cells.Item[Fila, Columna] := ModuloBD.Q2.FieldByName('cantidad').AsString;
              Hoja.Range['C'+inttostr(Fila),RangoMaximo+inttostr(Fila)].Interior.Color:=color;

              Columna:=Columna+1;
              ModuloBD.Q2.Next;
          end;
          Hoja.Cells.Item[Fila, Columna] := Format('%12.2f', [TotalXFila]);


          Fila:=Fila+1;
          ModuloBD.Q1.Next;
       end;

       Hoja.Cells.Item[Fila, 2] := 'TOTALES';
       s:='select sum(cantidad) as cuantos, fecha from rptdetallevtamensual group by fecha';
       PQueryADO(ModuloBD.Q1,s,'o','');
       Columna:=3;
       TotalXFila:=0;
       while Not(ModuloBD.Q1.Eof) do begin
           TotalXFila:=TotalXFila+ModuloBD.Q1.FieldByName('cuantos').AsFloat;
           Hoja.Cells.Item[Fila, Columna] := ModuloBD.Q1.FieldByName('cuantos').AsString;

           Columna:=Columna+1;
           ModuloBD.Q1.Next;
       end;
       Hoja.Cells.Item[Fila, Columna] := Format('%12.2f', [TotalXFila]);

       StatusBar1.SimpleText:='TERMINADO.';

        Excel.ActiveWorkbook.SaveAs( DestinoFile,
                                      EmptyParam, EmptyParam, EmptyParam,
                                      EmptyParam, EmptyParam, xlNoChange,
                                      EmptyParam, EmptyParam, EmptyParam,
                                      EmptyParam, EmptyParam, 0);

        Excel.Quit;
        Excel.Disconnect;
  end;
  memo1.Lines.Add('Terminado!');
end;

procedure TFrmVtaProductoMensual.Button2Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmVtaProductoMensual.Button3Click(Sender: TObject);
var
  i,j,IDX:integer;
  LETRAS1,LETRAS2:TCharArray;
  LetrasExcel:Array of string;
begin
  LETRAS1:=['A','B','C','D','E','F','G','H','I','J','K','L','M','N','P','Q','R','S','T','U','V','W','X','Y','Z'];
  LETRAS2:=['A','B','C','D','E','F','G','H','I','J','K','L','M','N','P','Q','R','S','T','U','V','W','X','Y','Z'];

  SetLength(LetrasExcel, 700);
  IDX:=0;
  for i := 0 to High(LETRAS1) do begin
     LetrasExcel[IDX]:=LETRAS1[i];
     IDX:=IDX+1;
  end;

  for i := 0 to High(LETRAS1) do
    for j := 0 to High(LETRAS2) do begin
      LetrasExcel[IDX]:=LETRAS1[i]+LETRAS2[j];
      IDX:=IDX+1;
    end;

  for i := 0 to 649 do
    memo1.Lines.Add('IDX:'+IntToStr(i)+' '+LetrasExcel[i]);
end;

procedure TFrmVtaProductoMensual.cbx_productoClick(Sender: TObject);
var
  Fila:TStringList;
  MaxFila:integer;
begin
  if chk_selec_multiple.Checked then begin
    MaxFila:=stg_listaprod.RowCount-1;
    Fila:=TStringList.Create;
    with Fila do begin
        Add(cbx_producto.Text);
        Add(IntToStr(cbx_producto.KeyValue));
    end;
    stg_listaprod.Rows[MaxFila]:=Fila;
    stg_listaprod.RowCount:=stg_listaprod.RowCount+1;
    Fila.Free;
  end;
end;

procedure TFrmVtaProductoMensual.chkFamiliaClick(Sender: TObject);
begin
  if chkFamilia.Checked then
     cbx_familia.Enabled:=True
  else
     cbx_familia.Enabled:=False;
end;

procedure TFrmVtaProductoMensual.chkProductoClick(Sender: TObject);
begin
  if chkProducto.Checked then
    cbx_Producto.Enabled:=True
  else
    cbx_Producto.Enabled:=False;
end;

procedure TFrmVtaProductoMensual.chk_selec_multipleClick(Sender: TObject);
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

procedure TFrmVtaProductoMensual.FormCreate(Sender: TObject);
begin
  Desde.DateTime:=Date;
  Hasta.DateTime:=Date;
end;

procedure TFrmVtaProductoMensual.FormShow(Sender: TObject);
begin
     stg_listaprod.Cells[0,0]:='Producto';
     stg_listaprod.Cells[1,0]:='ID';

     stg_listaprod.ColWidths[0]:=250;
     stg_listaprod.ColWidths[1]:=-1;

     LimpiaGrilla;
end;

procedure TFrmVtaProductoMensual.hastaExit(Sender: TObject);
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
       Showmessage('La fecha "hasta" no puede ser menor que la fecha "desde"');
       hasta.SetFocus;
   end;
end;

end.
