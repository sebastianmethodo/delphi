unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Grids, Aligrid, SndKey32, Db, DBTables, shared, ExtCtrls, Menus,
  DBCtrls, ufrmutilitarios, ComCtrls;

type
  TfrmProduccionArticulos = class(TForm)
    G: TStringAlignGrid;
    Label1: TLabel;
    btnProcesar: TBitBtn;
    btnCerrar: TBitBtn;
    cbxBodegas: TDBLookupComboBox;
    QBodegas: TQuery;
    DBodegas: TDataSource;
    btnAgregar: TBitBtn;
    btnEliminar: TBitBtn;
    grpArticulos: TGroupBox;
    GArticulos: TStringAlignGrid;
    GroupBox1: TGroupBox;
    optCodigo: TRadioButton;
    optNombre: TRadioButton;
    GroupBox2: TGroupBox;
    EPatron: TEdit;
    QArticulos: TQuery;
    BtnSalir: TBitBtn;
    QStockRecetas: TQuery;
    QConversion: TQuery;
    Q: TQuery;
    Label2: TLabel;
    lblMensaje: TLabel;
    StatusBar1: TStatusBar;
    Q1: TQuery;
    Button1: TButton;
    procedure btnCerrarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    //procedure GSelectCell(Sender: TObject; ACol, ARow: Integer;
    //  var CanSelect: Boolean);
    procedure cbxBodegasClick(Sender: TObject);
    procedure btnAgregarClick(Sender: TObject);
    procedure optCodigoClick(Sender: TObject);
    procedure optNombreClick(Sender: TObject);
    procedure EPatronKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure EPatronExit(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
    procedure GArticulosDblClick(Sender: TObject);
    procedure GArticulosKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure GArticulosKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnEliminarClick(Sender: TObject);
    procedure GKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure GKeyPress(Sender: TObject; var Key: Char);
    procedure GClick(Sender: TObject);
    procedure btnProcesarClick(Sender: TObject);
    procedure GAfterEdit(Sender: TObject; col, row: Integer);
    procedure Button1Click(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
    procedure LlenaGrid(grilla:TStringAlignGrid; Query:TQuery;  medidas:array of integer; cols_derecha: array of integer);
    procedure VerSiHayStock;
    procedure ConsultaSQL;
    Function EsNumeroReal(cadena:string):boolean;
    Procedure AgregaAStockBodegaXbodega(articulo:string;cantidad:real;bod:string);  // usar cantidad en unidades de inventario
  end;

var
  frmProduccionArticulos: TfrmProduccionArticulos;
  parche:boolean; //parche tecla tab para la grilla

implementation

uses UFrmESubRecetas, Unit2, Main, DmBD, UProduccionArticulos,
  UFrmRptRendimiento;

{$R *.DFM}
//****************************************************************************//
procedure TfrmProduccionArticulos.btnCerrarClick(Sender: TObject);
begin
  Close;
end;
//****************************************************************************//
procedure TfrmProduccionArticulos.FormActivate(Sender: TObject);
var
  sql:string;

begin

  parche:=False; //parche tecla tab para la grilla

  //GRILLA PRINCIPAL
  G.ColWidths[0]:=-1;  //COLUMNA FIJA
  G.ColWidths[1]:=40; //ID_ARTICULO
  G.ColWidths[2]:=180; //NOMBRE ARTICULO
  G.ColWidths[3]:=-1;  //NOMBRE BODEGA INGRESO
  G.ColWidths[4]:=-1; //ID_BODEGA INGRESO
  G.ColWidths[5]:=-1;  //NOMBRE BODEGA REBAJE
  G.ColWidths[6]:=-1;  //ID_BODEGA REBAJE
  G.ColWidths[7]:=60;  //CANTIDAD
  G.ColWidths[8]:=60;  //UNIDAD
  G.ColWidths[9]:=-1;  //ID_UNIDAD
  G.ColWidths[10]:=120;  //NOMBRE RECETA
  G.ColWidths[11]:=-1;  //ID_RECETA
  G.ColWidths[12]:=25;  //VER

  //LLENAR GRILLA DE ARTICULOS
  LlenaGrid(GArticulos, QArticulos,[50,200,-1,-1,200,-1],[]);
  GArticulos.Cells[0,0]:='ID';
  GArticulos.Cells[1,0]:='Nombre Artículo';
end;
//****************************************************************************//
procedure TfrmProduccionArticulos.LlenaGrid(grilla:TStringAlignGrid; Query:TQuery;  medidas:array of integer; cols_derecha: array of integer);
var i, j: integer;
    agregar:boolean;
begin
  for i:= 0 to grilla.RowCount do begin
    grilla.Rows[i].Clear;
  end;
  grilla.RowCount:=2;
  grilla.ColCount:=Query.FieldCount;
  grilla.FixedRows:=1;
  grilla.Fixedcols:=0;

  //----
  for i:=0 to grilla.ColCount-1 do begin
    grilla.ColWidths[i]:=50;
    grilla.CellFont[i,0].Style:=[fsBold];
  end;
  //for i:=0 to high(medidas) do begin
  for i:=0 to grilla.ColCount-1 do begin
    try
      grilla.ColWidths[i]:=medidas[i];
    except
    end;  
  end;
  //----

  for i := 0 to Query.FieldCount - 1 do begin
    grilla.Cells[i,0]:=uppercase(copy(Query.Fields[i].FieldName,1,1))+lowercase(copy(Query.Fields[i].FieldName,2,length(Query.Fields[i].FieldName)));
    grilla.AlignCol[i]:=alLeft;
  end;

  for i:=0 to high(cols_derecha) do begin
    grilla.AlignCol[cols_derecha[i]]:=alRight;
    grilla.AlignCell[cols_derecha[i],0]:=alRight;
  end;

  agregar:=false;
  j:=1;
  While not Query.eof do begin
    for i:=0 to query.FieldCount-1 do begin
      grilla.Cells[i,j]:=query.Fields[i].asstring;
      grilla.CellFont[i,j].Style:=[];
    end;
    query.Next;
    if agregar then
      grilla.RowCount:=grilla.RowCount+1;
    j:=j+1;
    agregar:=true;
  end;

end;
//****************************************************************************//
procedure TfrmProduccionArticulos.FormCreate(Sender: TObject);
begin
//  G.DefaultRowHeight:=cbxBodegas.Height;
//  cbxBodegas.Visible:=false;
end;
//****************************************************************************//
{procedure TfrmProduccionArticulos.GSelectCell(Sender: TObject; ACol,
  ARow: Integer; var CanSelect: Boolean);
var
  i, n: integer;
begin
   //**********//
   //BODEGA
   if (Acol=3) or (Acol=5) then
   begin
     //POSICIONA CBXBODEGAS EN LA CELDA
     n:=0;
     for i:=1 to acol do
       n:=n+G.ColWidths[i]+1;
     cbxBodegas.Left:=G.Left+n-158; //+2;
     n:=0;
     for i:=1 to arow do
       n:=n+G.RowHeights[i]+1;
     cbxBodegas.Top:=G.top+n+2;
     cbxBodegas.Width:=G.ColWidths[acol];
     cbxBodegas.KeyValue:=-1; //MUESTRA EL COMBO VACIO AL IRSE A LA CELDA
     cbxBodegas.Visible:=True;
   end
   else
   begin
     cbxBodegas.Visible:=False;
     // Exit;
   end;

   case ACol of
        1: G.options:=[goEditing,goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine,goTabs]; //id_articulo
        2: G.options:=[goEditing,goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine,goTabs]; //nombre articulo
        7: G.options:=[goEditing,goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine,goTabs]; //cantidad
   else
        G.options:=[goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine,goTabs];
   end;

end;}
//****************************************************************************//
procedure TfrmProduccionArticulos.cbxBodegasClick(Sender: TObject);
var
  i:integer;
begin
  for i:=1 to G.RowCount do
  begin
    //COLOCAR BODEGA EN GRILLA
    G.Cells[5,i]:=cbxBodegas.Text;
    G.Cells[6,i]:=cbxBodegas.KeyValue;

//  G.Cells[G.Col,i]:=cbxBodegas.Text;       //NOMBRE BODEGA
//  G.Cells[G.Col+1,i]:=cbxBodegas.KeyValue; //ID_BODEGA

    //PARCHE BODEGA INGRESO
    G.Cells[3,i]:=cbxBodegas.Text;       //NOMBRE BODEGA
    G.Cells[4,i]:=cbxBodegas.KeyValue; //ID_BODEGA
  end;
end;
//****************************************************************************//
procedure TfrmProduccionArticulos.btnAgregarClick(Sender: TObject);
var
  i:integer;
begin
  //COMPROBAR QUE LA ULTIMA FILA ESTE COMPLETA PARA PODER AGREGAR
  for i:=1 to 12 do
    if G.Cells[i,G.RowCount-1]='' then
       Exit;
  //COMPROBAR SI LA CANTIDAD DE LA FILA ANTERIOR ES VALIDA, (POR SI NO TABULÓ)
  //VerSiHayStock;
  if G.Cells[7,G.Row]='' then
     Exit;

  G.RowCount:=G.RowCount+1;
  //AGREGAR TITULO A COLUMNA VER
  G.Cells[12,G.Row+1]:='Ver';


  //COLOCAR BODEGA EN GRILLA
  G.Cells[5,G.Row+1]:=cbxBodegas.Text;
  G.Cells[6,G.Row+1]:=cbxBodegas.KeyValue;

  //G.Cells[3,G.Row]:=cbxBodegas.Text;       //NOMBRE BODEGA
  //G.Cells[4,G.Row]:=cbxBodegas.KeyValue; //ID_BODEGA

  //PARCHE BODEGA INGRESO
  G.Cells[3,G.Row+1]:=cbxBodegas.Text;       //NOMBRE BODEGA
  G.Cells[4,G.Row+1]:=cbxBodegas.KeyValue; //ID_BODEGA


  G.Col:=0;
  G.Row:=G.RowCount-1;
  G.SetFocus;
end;
//****************************************************************************//
procedure TfrmProduccionArticulos.optCodigoClick(Sender: TObject);
var sql:string;
begin
  //ORDENADO POR CODIGO
  sql:='SELECT '
            +'articulo.ID_ARTICULO, '
            +'articulo.NOMBRE "nombrearticulo", '
            +'unidad.ID_UNIDAD, '
            +'unidad.NOMBRE, '
            +'receta.NOMBRE "Receta", '
            +'receta.ID_RECETA '
      +'FROM '
            +'articulo '
            +'INNER JOIN conversion_unid ON (articulo.ID_ARTICULO = conversion_unid.ID_ARTICULO) '
            +'INNER JOIN unidad ON (conversion_unid.ID_UNID_INVENTARIO = unidad.ID_UNIDAD) '
            +'INNER JOIN receta ON (receta.ID_RECETA = articulo.ID_RECETA) '
      +'WHERE '
            +'articulo.ACTIVO=1 AND '
            +'articulo.ID_RECETA<>0 '
      +'ORDER BY articulo.ID_ARTICULO';

  PQuery(QArticulos,sql,'o','Consultando articulos');
  //LLENAR GRILLA DE ARTICULOS
  LlenaGrid(GArticulos, QArticulos, [50,200,-1,-1,200,-1],[]);
  GArticulos.Cells[0,0]:='ID';
  GArticulos.Cells[1,0]:='Nombre Artículo';
end;
//****************************************************************************//
procedure TfrmProduccionArticulos.optNombreClick(Sender: TObject);
var
  sql:string;
begin
  //ORDENADO POR NOMBRE
  sql:='SELECT '
            +'articulo.ID_ARTICULO, '
            +'articulo.NOMBRE "nombrearticulo", '
            +'unidad.ID_UNIDAD, '
            +'unidad.NOMBRE ,'
            +'receta.NOMBRE "Receta", '
            +'receta.ID_RECETA '
      +'FROM '
            +'articulo '
            +'INNER JOIN conversion_unid ON (articulo.ID_ARTICULO = conversion_unid.ID_ARTICULO) '
            +'INNER JOIN unidad ON (conversion_unid.ID_UNID_INVENTARIO = unidad.ID_UNIDAD) '
            +'INNER JOIN receta ON (receta.ID_RECETA = articulo.ID_RECETA) '
      +'WHERE '
            +'articulo.ACTIVO=1 AND '
            +'articulo.ID_RECETA<>0 '
      +'ORDER BY articulo.NOMBRE';

  PQuery(QArticulos,sql,'o','Consultando articulos');
  //LLENAR GRILLA DE ARTICULOS
  LlenaGrid(GArticulos, QArticulos, [50,200,-1,-1,200,-1],[]);
  GArticulos.Cells[0,0]:='ID';
  GArticulos.Cells[1,0]:='Nombre Artículo';
end;
//****************************************************************************//
procedure TfrmProduccionArticulos.EPatronKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
        GArticulos.SetFocus;
end;
//****************************************************************************//
procedure TfrmProduccionArticulos.EPatronExit(Sender: TObject);
begin
  if EPatron.Text='' then
  begin
     QArticulos.Filter:='';
     QArticulos.Filtered:=False;
     QArticulos.Active:=False;
     QArticulos.Active:=True;
  end
  else
  begin
     QArticulos.Filter:='Nombrearticulo='+chr(39)+Trim(UpperCase(Epatron.Text))+'*'+chr(39);
     QArticulos.Filtered:=True;
     QArticulos.Active:=False;
     QArticulos.Active:=True;
  end;

  LlenaGrid(GArticulos, QArticulos, [50,200,-1,-1,200,-1],[]);
  GArticulos.Cells[0,0]:='ID';
  GArticulos.Cells[1,0]:='Nombre Artículo';
  //QClaseProducto.Filtered:=True;
end;
//****************************************************************************//
procedure TfrmProduccionArticulos.BtnSalirClick(Sender: TObject);
begin
  //ACTIVAR CONTROLES DE ATRAS
  G.Enabled:=True;
  btnAgregar.Enabled:=True;
  btnEliminar.Enabled:=True;
  btnProcesar.Enabled:=True;
  btnCerrar.Enabled:=True;
  G.Col:=3; //BODEGA INGRESO

  G.Col:=7;
  G.SetFocus;

  grpArticulos.Visible:=False;
end;
//****************************************************************************//
procedure TfrmProduccionArticulos.GArticulosDblClick(Sender: TObject);
var
  cont:integer;
  i:integer;
  filaActual:integer;
begin
  G.Cells[1,G.Row]:=GArticulos.Cells[0,GArticulos.Row]; //ID_ARTICULO
  G.Cells[2,G.Row]:=GArticulos.Cells[1,GArticulos.Row]; //NOMBRE ARTICULO
  G.Cells[8,G.Row]:=GArticulos.Cells[3,GArticulos.Row]; //NOMBRE UNIDAD
  G.Cells[9,G.Row]:=GArticulos.Cells[2,GArticulos.Row]; //ID_UNIDAD
  G.Cells[10,G.Row]:=GArticulos.Cells[4,GArticulos.Row]; //NOMBRE RECETA
  G.Cells[11,G.Row]:=GArticulos.Cells[5,GArticulos.Row]; //ID RECETA
  grpArticulos.Visible:=False;

  //VERIFICAR QUE NO SE HAYA AGREGADO EL PRODUCTO EN OTRA FILA
  cont:=0;
  filaActual:=G.Row;
  for i:=1 to G.RowCount-1 do
    if Trim(G.Cells[1,filaActual])=Trim(G.Cells[1,i]) then
      cont:=cont+1;
  if cont>1 then
  begin
    Application.MessageBox('¡Este producto ya ha sido agregado!','Error',MB_OK+MB_ICONWARNING);
    for i:=1 to 11 do
      G.Cells[i,filaActual]:='';
    G.Col:=1;
    G.Row:=filaActual;
    G.Enabled:=True;
    btnAgregar.Enabled:=True;
    btnEliminar.Enabled:=True;
    btnProcesar.Enabled:=True;
    btnCerrar.Enabled:=True;
    G.SetFocus;
    Exit;
  end;
  btnSalirClick(Sender);
end;
//****************************************************************************//
procedure TfrmProduccionArticulos.GArticulosKeyUp(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  G.Cells[1,G.Row]:=GArticulos.Cells[0,GArticulos.Row]; //ID_ARTICULO
  G.Cells[2,G.Row]:=GArticulos.Cells[1,GArticulos.Row]; //NOMBRE ARTICULO
  G.Cells[8,G.Row]:=GArticulos.Cells[3,GArticulos.Row]; //NOMBRE UNIDAD
  G.Cells[9,G.Row]:=GArticulos.Cells[2,GArticulos.Row]; //ID_UNIDAD
  G.Cells[10,G.Row]:=GArticulos.Cells[4,GArticulos.Row]; //NOMBRE RECETA
  G.Cells[11,G.Row]:=GArticulos.Cells[5,GArticulos.Row]; //ID RECETA
end;
//****************************************************************************//
procedure TfrmProduccionArticulos.GArticulosKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key=13 then
    GArticulosDblClick(Sender);
end;
//****************************************************************************//
procedure TfrmProduccionArticulos.btnEliminarClick(Sender: TObject);
var
  i:integer;
begin
  for i:= G.Row to G.RowCount -1 do
    G.Rows[i]:=G.Rows[i+1];

  if G.RowCount > 2 then
    G.RowCount:=G.RowCount-1
  else
    //AGREGAR TITULO A COLUMNA VER EN LA PRIMERA FILA
    G.Cells[12,G.Row]:='Ver';

  G.Col:=0;
  G.SetFocus;
end;
//****************************************************************************//
procedure TfrmProduccionArticulos.GKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
 i:integer;
begin
  //parche tecla tabulacion desde cbxbodegas
  if cbxBodegas.Text<>'' then
     cbxBodegasClick(Sender);

  if (G.RowCount=2) and (parche=false)then
  begin
    parche:=True;
    Exit;
  end;

  if (Key in [VK_TAB]) then
  begin

    G.Col:=G.Col-1;  //restar porque keyup se genera despues de soltar la tecla

    //********************************************//
    //FILTRAR COLUMNA ARTICULO Y NOMBRE ARTICULO)//
    //********************************************//
    if G.Col=1 then
    begin
      G.Col:=2;
      G.SetFocus;
      Exit;
    end;
    if (G.Col=1) or (G.Col=2) then
    begin
      //FILTRO POR NOMBRE DE ARTICULO
      if (G.Cells[2,G.Row]<>'') then
      begin
        QArticulos.Filter:='nombrearticulo='+chr(39)+Trim(UpperCase(G.Cells[2,G.Row]))+'*'+chr(39);
        QArticulos.Filtered:=True;
        epatron.text:=G.cells[2,g.row];
        //Exit;
      end
      else
      if (G.Cells[1,G.Row]='') or (G.Cells[2,G.Row]='') then
      begin
        QArticulos.Filter:='';
        QArticulos.Filtered:=False;
        EPatron.Text:='';
        QArticulos.Active:=False;
        QArticulos.Active:=True;
        grpArticulos.Visible:=True;
        grpArticulos.BringToFront; 
        //DESACTIVAR CONTROLES DE ATRAS
        G.Enabled:=False;
        btnAgregar.Enabled:=False;
        btnEliminar.Enabled:=False;
        btnProcesar.Enabled:=False;
        btnCerrar.Enabled:=False;
        GArticulos.SetFocus;
        Exit;
      end;


      QArticulos.Filtered:=True;
      QArticulos.Active:=False;
      QArticulos.Active:=True;
      grpArticulos.Visible:=True;
      grpArticulos.BringToFront; 
      GArticulos.SetFocus;
    end;



    //********************************************//
    //COLUMNA CANTIDAD (VER SI HAY STOCK)//
    //********************************************//
    if (G.Col=7) then
    begin
      if (G.Cells[7,G.Row]<>'') and (StrToInt(G.Cells[7,G.Row]) <> 0) then
         VerSiHayStock
      else
      begin
        Application.MessageBox('¡Ingrese CANTIDAD válida o mayor que cero!','Error', MB_ICONERROR);
        G.Cells[7,G.Row]:='';
        Exit;
      end;
    end;
  end;
end;
//****************************************************************************//
procedure TfrmProduccionArticulos.GKeyPress(Sender: TObject; var Key: Char);
begin
  if (G.Col=1) or (G.Col=7) then    //id_articulo  y cantidad
    if not(ord(key)in[48..57,8,46])then
      key:=chr(0);
end;
//****************************************************************************//
Function TfrmProduccionArticulos.EsNumeroReal(cadena:string):boolean;
var
  cont:integer;
  i:integer;
begin
  EsNumeroReal:=True;
  if cadena='' then
  begin
    EsNumeroReal:=True;
    Exit;
  end;
  if Trim(cadena)='.' then
    EsNumeroReal:=False;
  if Copy(Trim(cadena),1,1)='.' then
    EsNumeroReal:=False;
  if Copy(Trim(cadena),Length(cadena),1)='.' then
    EsNumeroReal:=False;
  cont:=0;
  for i:=1 to Length(cadena) do
    if Copy(cadena,i,1)='.' then
      cont:=cont+1;
  if cont>1 then
    EsNumeroReal:=False;
end;
//****************************************************************************//
procedure TfrmProduccionArticulos.GClick(Sender: TObject);
var
  i:integer;
  sql:string;
begin
  //SI CLICK SOBRE CELDA VER

  // if G.Cells[1,1]='' then
 //  begin
 //    g.cells[1,1]:='';
 //  end;

  // <> Ver
  if G.Col<>12 then
    Exit;

  Application.CreateForm(TfrmVerReceta, frmVerReceta);
  for i:=1 to 11 do
    if G.Cells[i,G.Row]='' then
    begin
      if G.Cells[i,0]<>'' then
      //ULTIMA LINEA ELIMINADA**********************************************
      //  ShowMessage('¡Complete el campo '+G.Cells[i,0]+'!');
      G.Col:=i;
      G.SetFocus;
      Exit;
    end;

  frmVerReceta.txtIDReceta.Text:=Trim(G.Cells[11,G.Row]);
  frmVerReceta.txtNombreReceta.Text:=Trim(G.Cells[10,G.Row]);

  //PROCEDIMIENTO QUE CONSULTA RECETAS Y SUBRECETAS
  ConsultaSQL;

  //SI NO EXISTEN RECETAS, SALIMOS
  if QStockRecetas.RecordCount=0 then
  begin
    Application.MessageBox('¡No existen recetas!','Error', MB_ICONERROR);
    Exit;
  end;

  LlenaGrid(frmVerReceta.G, QStockRecetas, [80,60,150,60,60],[]);
  frmVerReceta.ShowModal;
  frmVerReceta.Destroy;


end;
//****************************************************************************//
procedure TfrmProduccionArticulos.GAfterEdit(Sender: TObject; col,
  row: Integer);
begin
  if EsNumeroReal(G.Cells[7,G.Row])=False then
    G.Cells[7,G.Row]:='';
end;
//****************************************************************************//
procedure tfrmProduccionArticulos.VerSiHayStock;
var
  i:integer;
  sql, s:string;
  SePuedeProducir:Boolean;
  CantidadQueFalta:Real;
begin
  SePuedeProducir:=False;
  //VALIDAR DATOS
  for i:=1 to 11 do
    if G.Cells[i,G.Row]='' then
      begin
  //      ShowMessage('¡Falta '+G.Cells[i,0]+'!');
        Exit;
      end;

  //PROCEDIMIENTO QUE CONSULTA RECETAS Y SUBRECETAS
  ConsultaSQL;

  //SI NO EXISTEN RECETAS, SALIMOS
  if QStockRecetas.RecordCount=0 then
  begin
    Application.MessageBox('¡No existen recetas!','Error', MB_ICONERROR);
    Exit;
  end;

  //CARGAMOS EL FORMULARIO DEL DETALLE DE LA RECETA (VER RECETA)
  Application.CreateForm(TfrmVerReceta, frmVerReceta);
  LlenaGrid(frmVerReceta.G, QStockRecetas, [80,60,150,60,60],[]);

  //*****************************************//
  //   REVISAR EN BODEGA SI ES QUE HAY LOS   //
  //      SUFICIENTES INGREDIENTES PARA      //
  //  PRODUCIR (EL ITEM ACTUAL DE LA GRILLA) //
  //*****************************************//
  for i:=1 to frmVerReceta.G.RowCount-1 do
  begin
    //REALIZA CALCULO DE CONVERSION
    sql:='SELECT '
               +'(stock_bodega.CANTIDAD)*(conversion_unid.RECETAXINV) as CALC '
         +'FROM '
               +'stock_bodega '
         +'INNER JOIN conversion_unid ON (stock_bodega.ID_ARTICULO = conversion_unid.ID_ARTICULO) '
         +'WHERE '
               +'(stock_bodega.ID_BODEGA="'+Trim(G.Cells[6,G.Row])+'") AND '
               +'(stock_bodega.ID_ARTICULO="'+Trim(frmVerReceta.G.Cells[1,i])+'")';
    PQuery(QConversion,sql,'o','Consulta Conversion');
    if (QConversion.FieldByname('CALC').AsFloat) <
    (StrToFloat(frmVerReceta.G.Cells[3,i]))*StrToFloat(G.Cells[7,G.Row]) then
    begin
      //CALCULO DE CANTIDAD QUE FALTA PARA PRODUCIR
      CantidadQueFalta:=(StrToFloat(frmVerReceta.G.Cells[3,i]))*StrToFloat(G.Cells[7,G.Row])-
      (QConversion.FieldByname('CALC').AsFloat);
      //MENSAJE ERROR (NO HAY STOCK DE ARTICULOS)

      s:='No alcanza el ingrediente '+Trim(frmVerReceta.G.Cells[2,i])+ chr(13) +
      'para producir '+ G.Cells[2,G.Row]+chr(13) +Chr(13)+
      'Faltan : '+Format('%12.2f',[cantidadquefalta])+' '+frmVerReceta.G.Cells[4,frmVerReceta.G.Row]+chr(13);

      lblMensaje.Visible:=True;
      lblMensaje.Caption:=Trim(s);
      { ShowMessage('No alcanza el ingrediente '+Trim(frmVerReceta.G.Cells[2,i])+
      ' para producir artículos'+Chr(13)+'Bodega de Rebaje : '+G.Cells[5,G.Row]+chr(13)+
      'Faltan : '+floattostr(cantidadquefalta)+' '+frmVerReceta.G.Cells[4,frmVerReceta.G.Row]);     }

      {if Application.MessageBox(pchar(s),'Error',MB_YESNO) = idYES then
      begin
        G.Cells[7,G.Row]:='';
        btnProcesar.Enabled:=True;
        Exit;
      end
      else
      begin
        lblMensaje.Visible:=False;
        G.Cells[1,G.Row];
        G.SetFocus;
      end}
    end
    else
      lblMensaje.Visible:=False;
      btnProcesar.Enabled:=True;
  end;

  // --- boton AGREGAR LINEA -------------------

  for i:=1 to 12 do
    if G.Cells[i,G.RowCount-1]='' then
       Exit;
  //COMPROBAR SI LA CANTIDAD DE LA FILA ANTERIOR ES VALIDA, (POR SI NO TABULÓ)
  //VerSiHayStock;
  if G.Cells[7,G.Row]='' then
     Exit;

  G.RowCount:=G.RowCount+1;
  //AGREGAR TITULO A COLUMNA VER
  G.Cells[12,G.Row+1]:='Ver';


  //COLOCAR BODEGA EN GRILLA
  G.Cells[5,G.Row+1]:=cbxBodegas.Text;
  G.Cells[6,G.Row+1]:=cbxBodegas.KeyValue;

  //G.Cells[3,G.Row]:=cbxBodegas.Text;       //NOMBRE BODEGA
  //G.Cells[4,G.Row]:=cbxBodegas.KeyValue; //ID_BODEGA

  //PARCHE BODEGA INGRESO
  G.Cells[3,G.Row+1]:=cbxBodegas.Text;       //NOMBRE BODEGA
  G.Cells[4,G.Row+1]:=cbxBodegas.KeyValue; //ID_BODEGA


  G.Col:=1;
  G.Row:=G.RowCount-1;
  G.SetFocus;
  //---------------------------------------------------

  //HAY STOCK SUFICIENTE Y DESTRUIMOS frmVerReceta
  frmVerReceta.Destroy;
end;
//****************************************************************************//
procedure TfrmProduccionArticulos.ConsultaSQL;
var
  sql:string;
begin
  //***************************************************//
  //CONSULTA RECETA_INGREDIENTE Y SUBRECETA_INGREDIENTE//
  //***************************************************//
  sql:='SELECT '
               +'"I           " as Tipo, '
               +'a.id_articulo as ID, '
               +'a.nombre, '
               +'ri.cantidad, '
               +'ri.unidad '
      +'FROM '
               +'articulo a left join receta_ingrediente ri on a.id_articulo=ri.id_articulo '
      +'WHERE '
               +'ri.id_receta="'+Trim(G.Cells[11,G.Row])+'" '
               +'and ri.id_articulo is not null '
      +'UNION '
      +'SELECT '
               +'subreceta.NOMBRE, '
               +'a.id_articulo as ID, '
               +'a.nombre, '
               +'sri.cantidad * ri.cantidad, '
               +'sri.unidad '
      +'FROM '
               +'articulo a '
      +'LEFT OUTER JOIN subreceta_ingrediente sri ON (a.id_articulo = sri.id_articulo) '
      +'INNER JOIN subreceta ON (sri.ID_SUBRECETA = subreceta.ID_SUBRECETA), '
      +'receta_ingrediente ri '
      +'WHERE '
               +'(ri.id_receta = "'+Trim(G.Cells[11,G.Row])+'") AND '
               +'(ri.id_subreceta = sri.id_subreceta) ';

  PQuery(QStockRecetas,sql,'o','Consulta recetas y subrecetas');
end;
//****************************************************************************//
procedure TfrmProduccionArticulos.btnProcesarClick(Sender: TObject);
var
  i:integer;
  j:integer;
  sql,s,Id_Receta,IdSubRec:string;
  CantidadQueFalta:Real;
  maximo:integer;
  descr,id_bodega,aux5,aux6, articulos_producidos, id_operador:string;
  BodegaMerma:String;
  aux2,aux3:real;

  id_articulo,id_mov,Id_Produccion:integer;
  conversion,CostoSubReceta,CantSubRec:real;
  cantidad:real;
  precio, costo_receta,costo_anterior,CostoArtAnt:real;
  cantUsuario,cpp_produccion:real;
  id_articuloProduccion,fila:integer;
  ucosto,invxcompra, conv_compra:real;
  sqlOK:boolean;
  id_turno:integer;
begin

  sqlOK:=true;  //alejandra commit
  PQuery(Q1,'begin','e','transac produccion');

  //ELIMINAR LA ULTIMA FILA SI ES QUE ESTA VACIA
  G.Row:=G.RowCount-1;
  if G.Cells[1,G.Row]='' then
    G.RowCount:=G.RowCount-1;

  //COMPROBAR QUE TODAS LAS CELDAS DE LA GRILLA TENGAN INFORMACION
  for j:=1 to G.RowCount-1 do
    for i:=1 to 12 do
    // inicio Alejandra
      if (i=7)   then
        begin
          if (strtofloat(G.Cells[7,j])=0) then
            begin
                ShowMessage('La cantidad debe ser mayor que cero');
                exit;
            end;
        end;
    // fin Alejandra
      if G.Cells[i,j]='' then
      begin
        if Trim(G.Cells[1,j])<>'' then
        begin
          ShowMessage('¡Falta '+G.Cells[i,0]+' en la fila '+IntToStr(j)+'!');
          G.Row:=j;
          G.Col:=i;
          G.SetFocus;
          Exit;
        end;
      end;

  //SI NO EXISTEN RECETAS, SALIMOS
  ConsultaSQL;
  if QStockRecetas.RecordCount=0 then
  begin
    Application.MessageBox('¡No existen recetas!','Error', MB_ICONERROR);
    Exit;
  end;
  //CARGAMOS EL FORMULARIO DEL DETALLE DE LA RECETA (VER RECETA)
  Application.CreateForm(TfrmVerReceta, frmVerReceta);
  //******************************************//
  //   REVISAR EN BODEGA SI ES QUE HAY LOS    //
  //      SUFICIENTES INGREDIENTES PARA       //
  //  PRODUCIR (TODOS LOS ITEMS DE LA GRILLA) //
  //******************************************//
  for j:=1 to G.RowCount-1 do
  begin
    //PROCEDIMIENTO QUE CONSULTA RECETAS Y SUBRECETAS DE LA FILA J
    G.Row:=j;
    ConsultaSQL;
    LlenaGrid(frmVerReceta.G, QStockRecetas, [80,60,150,60,60],[]);

    for i:=1 to frmVerReceta.G.RowCount-1 do
    begin
      //REALIZA CALCULO DE CONVERSION
      sql:='SELECT '
                 +'(stock_bodega.CANTIDAD)*(conversion_unid.RECETAXINV) as CALC '
           +'FROM '
                 +'stock_bodega '
           +'INNER JOIN conversion_unid ON '
           +'(stock_bodega.ID_ARTICULO = conversion_unid.ID_ARTICULO) '
           +'WHERE '
                 +'(stock_bodega.ID_BODEGA="'+Trim(G.Cells[6,j])+'") AND '
                 +'(stock_bodega.ID_ARTICULO="'+Trim(frmVerReceta.G.Cells[1,i])+'")';
      PQuery(QConversion,sql,'o','Consulta Conversion');
      //NO SE PUEDE SEGUIR SI FALTAN ARTICULOS PARA FORMAR LA RECETA
      if (QConversion.FieldByname('CALC').AsFloat) <
      (StrToFloat(frmVerReceta.G.Cells[3,i]))*StrToFloat(G.Cells[7,j]) then
      begin
        //CALCULO DE CANTIDAD QUE FALTA PARA PRODUCIR
        CantidadQueFalta:=(StrToFloat(frmVerReceta.G.Cells[3,i]))*
        StrToFloat(G.Cells[7,j])-
        (QConversion.FieldByname('CALC').AsFloat);
        //MENSAJE ERROR (NO HAY STOCK DE ARTICULOS)
        //ShowMessage('¡No alcanza el ingrediente '+Trim(frmVerReceta.G.Cells[2,i])+
        //' para producir artículos!'+Chr(13)+'Bodega de Rebaje : '+G.Cells[5,j]+chr(13)+
        //'Faltan : '+floattostr(cantidadquefalta)+' '+frmVerReceta.G.Cells[4,frmVerReceta.G.Row]);
        //btnProcesar.Enabled:=False;
        //DESTRUIR FORMULARIO DETALLE RECETA;
        //frmVerReceta.Destroy;
        //Exit;
      end
      else
        //HAY STOCK DEL ARTICULO
        btnProcesar.Enabled:=True;
    end;
  end;
  //******************************************//
  //           PROCESO DE GRABACION           //
  //                                          //
  //                                          //
  //******************************************//

  //Validación para impedir doble entrada de un articulo en la grilla
  for i:=0 to G.RowCount - 1 do begin
        if Trim(G.Cells[0,i]) <> '' then
           for fila:=i+1 to G.RowCount - 1 do begin
              if Trim(G.Cells[0,fila]) <> '' then
                 if (StrToInt(G.Cells[0,i]) = StrToInt(G.Cells[0,fila])) then begin
                      ShowMessage('Se ha encontrado un error. Existe un articulo que tiene'+chr(13)
                                 +'DOBLE entrada en el detalle de la Guia ('+G.Cells[1,i]+')'+chr(13)
                                 +'Favor corriga el problema.');
                      Exit;
                 end;
           end;
  end;



  StatusBar1.SimpleText:='PROCESANDO LA PRODUCCION... ESPERE UNOS MINUTOS';
  btnProcesar.Enabled:=False;
  articulos_producidos:='';

  //Obtengo la ID_BODEGA de merma
  s:='select id_bodega from bodega where merma = 1';
  Pquery(Modulobd.qvacia,s,'o','Buscando bodega de mermas');
  if Not Modulobd.qVacia.Eof then
      BodegaMerma:=Modulobd.qVacia.FieldByName('id_bodega').AsString
  else
      BodegaMerma:='0';


  //*********************
  // 1 GRABAR EN MOVART

    //Nuevo estilo para obtener el ID_MOV. 23/12/2008
    //By Alex.
    ShortDateFormat:='YYYY-MM-DD';
    s:='insert into movart (tipo,fecha,descripcion,borigen,bdestino) values ('
      +IntToStr(TMA_PRODUCCION)+','
      +'"'+DateToStr(date)+'",'
      +'"PRODUCCION ARTICULOS ELABORADOS",'
      +'"'+cbxBodegas.Text+'",'
      +'"'+cbxBodegas.Text+'")';
    //Pquery(Modulobd.qvacia,s,'e','Generando Movimiento en MovArt');
    if (sqlOK) then                                                         //alejandra commit
        sqlOK:=Pquery(Modulobd.qvacia,s,'e','Generando Movimiento en MovArt')
    else
       begin
           PQuery(Q1,'rollback','e','transac factura');
           frmProduccionArticulos.Close;
           showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
           exit;
       end;

    s:='select last_insert_id() as ultimo';
    Pquery(Modulobd.qvacia,s,'o','Generando Movimiento en MovArt');
    Id_Mov:=Modulobd.qvacia.fieldbyname('ultimo').asinteger;
    //------------------------------------------------

    id_bodega:=IntToStr(cbxBodegas.keyValue);  //ID_BODEGA DONDE SE REALIZA LA PRODUCCION

    //Grabamos en tabla PRODUCCION.----
    s:='insert into produccion (id_mov,id_bodega,fecha) values ('
      +IntToStr(Id_Mov)+','
      +id_bodega+','
      +'"'+DateToStr(date)+'")';
    if (sqlOK) then                                                         //alejandra commit
        sqlOK:=Pquery(Modulobd.qvacia,s,'e','Grabando en Produccion')
    else
       begin
           PQuery(Q1,'rollback','e','Grabando en Produccion');
           frmProduccionArticulos.Close;
           showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
           exit;
       end;

    s:='select last_insert_id() as ultimo';
    Pquery(Modulobd.qvacia,s,'o','Grabando en Produccion');
    Id_Produccion:=Modulobd.qvacia.fieldbyname('ultimo').asinteger;
    //Fin tabla PRODUCCION.


  //**************************
  // 2 GRABAR EN DETMOVART

  for j:=1 to G.RowCount-1 do //GRILLA PRINCIPAL
  begin
    //PROCEDIMIENTO QUE CONSULTA RECETAS Y SUBRECETAS DE LA FILA J
    G.Row:=j;
    ConsultaSQL;
    LlenaGrid(frmVerReceta.G, QStockRecetas, [80,60,150,60,60],[]);
    cantUsuario:=StrToFloat(G.Cells[7,j]);
    id_articuloProduccion:=StrToInt(G.Cells[1,j]);

    //ID_RECETA
    sql:='SELECT id_receta FROM articulo WHERE id_articulo='+IntToStr(id_articuloproduccion);
    PQuery(Q,sql,'o','Consulta ultimo precio');
    Id_Receta:=Q.FieldByName('id_receta').AsString;

    costo_receta := 0;

    for i:=1 to frmVerReceta.G.RowCount-1 do    //GRILLA DETALLE
    begin
      //REALIZA CALCULO DE CONVERSION
      sql:=' SELECT recetaxinv, invxcompra '
          +' FROM conversion_unid '
          +' WHERE id_articulo="'+Trim(frmVerReceta.G.Cells[1,i])+'"';
      PQuery(QConversion,sql,'o','Consulta Conversion');
      //VARIABLES A USAR
      conversion:=QConversion.FieldByName('recetaxinv').AsFloat;
      conv_compra:=QConversion.FieldByName('invxcompra').AsFloat;

      id_articulo:=StrToInt(frmVerReceta.G.Cells[1,i]);
      cantidad:=StrToFloat(frmVerReceta.G.Cells[3,i]); //cantidad que se ocupa en la receta


      //ULTIMO PRECIO
      sql:='SELECT ultprecio,precio FROM articulo WHERE id_articulo="'+IntToStr(id_articulo)+'"';
      PQuery(Q,sql,'o','Consulta ultimo precio');

      //if USAR_ULTPRECIO then
      //   precio:=Q.FieldByName('ultprecio').AsFloat
      //else
      precio:=Q.FieldByName('ultprecio').AsFLoat; //ultimo precio de compra del articulo
      ucosto:=Q.FieldByName('precio').AsFLoat; //cpp del articulo

      CostoArtAnt:=FnCostoActualArt(id_articulo);

      // rebaje inventario articulos de las recetas ---
      //----------
      PQuery(Q,'select sum(cantidad) as lasuma from stock_bodega '
              +' WHERE id_articulo="'+IntToStr(id_articulo)+'" and id_bodega="'+id_bodega+'"','o','Ingresando');
      aux2:=Q.fieldbyname('lasuma').asfloat; //suma de lo que tengo en la bodega que seleccione

      PQuery(Q,'select sum(cantidad) as lasuma from stock_bodega '
             +' WHERE id_articulo="'+IntToStr(id_articulo)+'"'
             +' and id_bodega <> '+BodegaMerma,'o','Ingresando');
      aux3:=Q.fieldbyname('lasuma').asfloat; //suma de todas las bodegas

      PQuery(Q,'select id_centroingreso from cingreso_bodega '
             +' WHERE id_articulo="'+IntToStr(id_articulo)+'" and id_bodega="'+id_bodega+'"','o','Ingresando guia sin orden');


      if (Q.fieldbyname('id_centroingreso').asstring<>'') then
           aux5:=Q.fieldbyname('id_centroingreso').asstring
      else
           aux5:='1';

      aux6:=cbxBodegas.text;

      If conversion=0 then conversion:=1;

      //Grabo en Detalle_produccion
      s:='insert into detalle_produccion (id_produccion,id_articulo,cantidad,'
        +'id_receta,movimiento,id_articuloproducido) values ('
        +IntToStr(Id_Produccion)+','
        +IntToStr(id_articulo)+','
        +Format('%12.3f',[(cantUsuario * cantidad) / conversion])+','
        +Id_Receta+','
        +'-1,'
        +IntToStr(id_articuloproduccion)+')';
      //PQuery(Q,s,'e','Ingresando Detalle_Produccion');
        if (sqlOK) then                                                         //alejandra commit
           sqlOK:=PQuery(Q,s,'e','Ingresando Detalle_Produccion')
        else
           begin
             PQuery(Q1,'rollback','e','Ingresando Detalle_Produccion');
             frmProduccionArticulos.close;
             showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
             exit;
           end;
      //Fin Detalle_produccion.---

      //Insertamos en la tabla DetMovArt
      s:='insert into detmovart'
          + ' (ID_mov,id_tipo,nmov,ID_articulo,PrecioUnit,Cant,enStock,ID_bodOrigen,'
          + ' ID_bodDestino,Mov,saldo,debe,haber,Total,CostoUnitAnt,StockAnt,id_bodega,'
          +' costounit,id_centroingreso,borigen,bdestino,id_art_producido)'
          + ' values ('
          + '"'+ IntToStr(id_mov) + '",'
          + IntToStr(TMA_PRODUCCION)+ ','  //tipo
          + '"'+ IntToStr(id_mov) + '",'  //numero documento
          + '"'+ IntToStr(id_articulo)+ '",'  // articulo
          + '"'+ Format('%12.2f',[precio/conv_compra])+ '",'
          + '"'+ Format('%12.2f',[(cantUsuario * cantidad) / conversion])+ '",'
          + '"'+ Format('%12.2f',[aux3 - ((cantUsuario * cantidad) / conversion)])+ '",'
          + id_bodega + ','
          + id_bodega + ','
          + '-1,'
          + '"'+ Format('%12.2f',[aux2 - ((cantUsuario * cantidad) / conversion)])+ '",'
          + '0,'                                                             //debe
          + '"'+ Format('%12.2f',[(cantUsuario*cantidad) / conversion])+ '",'  //haber
          + '"'+ Format('%12.2f',[((cantUsuario*cantidad) / conversion) * ucosto])+'",'
          + '"'+ Format('%12.2f',[CostoArtAnt])+'",'
          + '"'+ Format('%12.2f',[aux3])+'",' //stock_anterior
          + '"'+ id_bodega +'",'
          + '"'+ Format('%12.2f',[ucosto])+ '",'
          + '"'+ aux5 + '",'
          + '"REBJ.PRODUCCION",'
          + '"'+ cbxBodegas.text +'",'
          + '"'+IntToStr(id_ArticuloProduccion)+'")';
      //PQuery(Q,s,'e','Ingresando produccion en DetMovArt');
        if (sqlOK) then                                                         //alejandra commit
           sqlOK:=PQuery(Q,s,'e','Ingresando Detalle_Produccion')
        else
           begin
             PQuery(Q1,'rollback','e','Ingresando Detalle_Produccion');
             frmProduccionArticulos.close;
             showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
             exit;
           end;

      AgregaAStockBodegaXbodega(IntToStr(id_articulo),((cantUsuario*cantidad)/conversion)*-1, id_bodega);

    end;  // end del detalle

    // ----AUMENTO DE stock de ariculo de produccion ---------

    articulos_producidos := articulos_producidos + trim(G.cells[1,j])+ ', ';
    id_articulo:=StrToInt(G.cells[1,j]);
    cantUsuario:=StrToFloat(G.Cells[7,j]);

    sql:='SELECT '
                 +'conversion_unid.RECETAXINV as CALC '
           +'FROM '
                 +'conversion_unid '
           +'WHERE '
                 +'(conversion_unid.ID_ARTICULO="'+IntToStr(id_articulo)+'")';
    PQuery(QConversion,sql,'o','Consulta Conversion');
    //VARIABLES A USAR
    conversion:=QConversion.FieldByName('CALC').AsFloat;
    cantidad:=StrToFloat(G.Cells[7,j]);

    //ULTIMO PRECIO
    sql:='SELECT precio, id_receta FROM articulo WHERE id_articulo="'+IntToStr(id_articulo)+'"';
    PQuery(Q,sql,'o','Consulta ultimo precio');

    ActualizarCostoReceta(Q.fieldbyname('id_receta').asstring);

    costo_anterior:=Q.FieldByName('precio').AsFLoat;

    sql:=' select sum(r.costo) as costo'
         +' from receta_ingrediente r, articulo a'
         +' where r.id_receta=a.id_receta'
         +' and a.id_articulo="'+IntToStr(id_articulo)+'"'
         +' and r.id_receta="'+Q.fieldbyname('id_receta').asstring+'"';

    PQuery(QConversion,sql,'o','Consulta Conversion');
    if (not QConversion.eof) and (trim(QConversion.FieldByName('costo').AsString)<>'') then
        costo_receta:=QConversion.FieldByName('costo').AsFloat;

    //Revisamos si tiene sub-receta
    s:='select id_subreceta,cantidad from receta_ingrediente where id_receta='+Q.fieldbyname('id_receta').asstring
        +' and id_subreceta is not null';
    Pquery(Modulobd.qvacia,s,'o','Busco SubRecetas');
    CostoSubReceta:=0;
    while not Modulobd.qvacia.Eof do begin
         CantSubRec:=Modulobd.qvacia.FieldByName('cantidad').AsFloat;
         IdSubRec:=Modulobd.qvacia.FieldByName('id_subreceta').AsString;

         s:='select sum(costo) as costosubreceta from subreceta_ingrediente where id_subreceta='+IdSubRec;
         PQuery(Q1,s,'o','Sumando Costo SubReceta');
         CostoSubReceta:=CostoSubReceta + (CantSubRec * Q1.FieldByName('costosubreceta').AsFloat);

         Modulobd.qvacia.Next;
    end;

    //COSTO TOTAL DEL ARTICULO ELABORADO
    costo_receta:=costo_receta + CostoSubReceta;

    //----------

    sql:='select ultprecio from articulo where id_articulo="'+IntToStr(id_articulo)+'"';
    PQuery(ModuloBd.QVacia,sql,'o','Consulta ultprecio');
    precio:=ModuloBD.Qvacia.FieldByname('ultprecio').Asfloat;

    sql:='UPDATE articulo set ultprecio ="'+Format('%12.2f',[costo_receta])+'" WHERE id_articulo="'+IntToStr(id_articulo)+'"';
    PQuery(Q,sql,'e','Consulta ultimo precio');

    PQuery(Q,'select sum(cantidad) as lasuma from stock_bodega '
            +' WHERE id_articulo="'+IntToStr(id_articulo)+'" and id_bodega="'+id_bodega+'"','o','Ingresando');
    aux2:=Q.fieldbyname('lasuma').asfloat;

    PQuery(Q,'select sum(cantidad) as lasuma from stock_bodega '
            +' WHERE id_articulo="'+IntToStr(id_articulo)+'"'
            +' and id_bodega <> '+BodegaMerma,'o','Ingresando');
    aux3:=Q.fieldbyname('lasuma').asfloat;

    PQuery(Q,'select id_centroingreso from cingreso_bodega '
           +' WHERE id_articulo="'+IntToStr(id_articulo)+'" and id_bodega="'+id_bodega+'"','o','Ingresando guia sin orden');

    if (Q.fieldbyname('id_centroingreso').asstring<>'') then
      aux5:=Q.fieldbyname('id_centroingreso').asstring
    else
      aux5:='1';

    aux6:=cbxBodegas.text;

    If conversion=0 then conversion:=1;


    sql:='select invxcompra from conversion_unid where id_articulo="'+IntToStr(id_articulo)+'"';
    PQuery(ModuloBd.qVacia2,sql,'o','Consulta conversion');
    invxcompra:=ModuloBd.Qvacia2.FieldByName('invxcompra').AsFloat;
    precio:=precio/invxcompra;

    //Grabo en Detalle_produccion : Articulo Producido
    s:='insert into detalle_produccion (id_produccion,id_articulo,cantidad,'
      +'id_receta,movimiento) values ('
      +IntToStr(Id_Produccion)+','
      +IntToStr(id_articulo)+','
      +Format('%12.3f',[cantUsuario])+','
      +Id_Receta+','
      +'1)';
    //PQuery(Q,s,'e','Ingresando Detalle_Produccion');
    if (sqlOK) then                                                         //alejandra commit
        sqlOK:=PQuery(Q,s,'e','Ingresando Detalle_Produccion')
    else
        begin
           PQuery(Q1,'rollback','e','Ingresando Detalle_Produccion');
           frmProduccionArticulos.close;
           showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
           exit;
        end;
    //Fin Detalle_produccion.---

    if MANTIENE_PRECIO_CPP then //Mantiene el costo de la receta, en caso que el stock sea negativo
          if aux3 <= 0 then  //si el stock ke trae es NEGATIVO, se mantiene el costo de la receta como CPP
              cpp_produccion:=costo_receta
          else
              cpp_produccion:=CalculaCPPElaborado(id_articulo,cantUsuario,costo_receta)
              //((costo_anterior * aux3) + (costo_receta * cantUsuario)) / (aux3 + cantUsuario) //linea originaL
    else
          if (aux3 + cantUsuario) = 0 then  //evita division por cero. 02/06/09
              cpp_produccion:=costo_receta
          else
              cpp_produccion:=CalculaCPPElaborado(id_articulo,cantUsuario,costo_receta);
              //((costo_anterior * aux3) + (costo_receta * cantUsuario)) / (aux3 + cantUsuario);


    //Actualizo cpp_produccion en precio
    sql:='UPDATE articulo set precio ="'+Format('%12.2f',[cpp_produccion])+'" WHERE id_articulo="'+IntToStr(id_articulo)+'"';
    PQuery(Q,sql,'e','Consulta ultimo precio');

    s:='insert into detmovart'
        + ' (ID_mov,id_tipo,nmov,ID_articulo,PrecioUnit,Cant,enStock,ID_bodOrigen,'
        +'ID_bodDestino,Mov,saldo,debe,haber,Total,CostoUnitAnt,StockAnt,id_bodega,'
        +'costounit,id_centroingreso,borigen,bdestino)'
        + ' values ('
        + '"'+ IntToStr(id_mov) + '",'
        + IntToStr(TMA_PRODUCCION)+','  //tipo
        + '"'+ IntToStr(id_mov) + '",'  //numero documento
        + '"'+ IntToStr(id_articulo)+ '",'  // articulo
        + '"'+ Format('%12.2f',[costo_receta])+ '",'
        + '"'+ Format('%12.2f',[cantUsuario])+ '",'
        + '"'+ Format('%12.2f',[aux3 + cantUsuario])+ '",'
        + id_bodega + ','
        + id_bodega + ','
        + '1,'
        + '"'+ Format('%12.2f',[aux2 + cantUsuario])+ '",'
        + '"'+ Format('%12.2f',[cantUsuario])+ '",'  //debe
        + '0,'                                       //haber
        + '"'+ Format('%12.2f',[(aux2 + cantUsuario) * cpp_produccion])+'",'
        + '"'+ Format('%12.2f',[costo_anterior])+'",'
        + '"'+ Format('%12.2f',[aux3])+'",' //stock_anterior
        + '"'+ id_bodega +'",'
        + '"'+ Format('%12.2f',[cpp_produccion])+ '",'
        + '"'+ aux5 + '",'
        + '"PRODUCCION",'
        + '"'+ cbxBodegas.text +'")';
    //PQuery(Q,s,'e','Ingresando Detalle Produccion en DetMovArt');
    if (sqlOK) then
        sqlOK:=PQuery(Q,s,'e','Ingresando ')
    else
        begin
           PQuery(Q1,'rollback','e','Ingresando');
           frmProduccionArticulos.close;
           showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
           exit;
        end;

    AgregaAStockBodegaXbodega(IntToStr(id_articulo),cantUsuario,id_bodega);

      //-----------------------------------------------
  end;

  if (sqlOK) then                                                         //alejandra commit
    sqlOK:=Pquery(Modulobd.qvacia,'commit','e','ingresando produccion')
    else
       begin
           PQuery(Q1,'rollback','e','transac factura');
           frmProduccionArticulos.close;
           showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
           exit;
       end;

  //DESTRUIMOS frmVerReceta
  frmVerReceta.Destroy;


  // --- operador transaccion ----
  s:='select * from operador where login =' + #39 + mainform.login + #39;
  PQuery(ModuloBD.qvacia,s,'o','Ingresando transferencia');
  id_operador:=ModuloBD.qvacia.fieldbyname('id_operador').asstring;
  id_turno:=FnSelectTurno;

  s:= ' INSERT INTO operador_transaccion (ID_OPERADOR,LOGIN,ID_TIPO_REGISTRO,N_REGISTRO,FECHA,OBSERVACION,HORA,turno) VALUES ('
        + id_operador + ','
        + '"' + mainform.login + '",'
        + IntToStr(TMA_PRODUCCION)+ ','
        + '"'+ IntToStr(id_mov) + '",'
        + '"'+ FechaBD(date)+ '",'
        + '"Realizó Producción de articulos ' + articulos_producidos+ '  //  bodega:' + cbxBodegas.text +'",'
        + '"'+ TimeToStr(time)+ '",'
        +IntToStr(id_turno)+')';
  PQuery(ModuloBD.qvacia,s,'e','Ingresando transferencia');

  StatusBar1.SimpleText:='PRODUCCION PROCESADA';
  frmMProduccionArticulos.Q1.Active:=False;
  frmMProduccionArticulos.Q1.Active:=True;
  frmMProduccionArticulos.LlenaGrid(frmMProduccionArticulos.G, frmMProduccionArticulos.Q1, [50,50,200,70,70,-1,70,60,200],[]);
  FrmMProduccionArticulos.G.Cells[0,0]:='ID_MOV';
  FrmMProduccionArticulos.G.Cells[1,0]:='ID_ART.';
  FrmMProduccionArticulos.G.Cells[2,0]:='NOMBRE ARTICULO';
  FrmMProduccionArticulos.G.Cells[3,0]:='CANT.PROD.';
  FrmMProduccionArticulos.G.Cells[4,0]:='RENDIMIENTO';
  FrmMProduccionArticulos.G.Cells[5,0]:='ID_UNIDAD';
  FrmMProduccionArticulos.G.Cells[6,0]:='UNIDAD';
  FrmMProduccionArticulos.G.Cells[7,0]:='ID_REC.';
  FrmMProduccionArticulos.G.Cells[8,0]:='NOMBRE RECETA';


  //levanto la hoja de rendimientos
  ShortDateformat:='dd-mm-yyyy';
    
  s:='select DP.id_produccion, DP.id_articulo,DP.cantidad, P.id_mov, P.id_bodega,'
      +'P.fecha, B.nombre as "BODEGA", A.nombre as "ARTICULO", CU.id_unid_compra, U.abrev '
      +'From detalle_produccion DP, produccion P, bodega B, articulo A, conversion_unid CU, unidad U  '
      +'where P.id_produccion = '+IntToStr(Id_Produccion)+' and P.id_produccion = DP.id_produccion '
      +'and DP.movimiento = 1 and DP.id_articulo = A.id_articulo '
      +'and P.id_bodega = B.id_bodega and DP.id_articulo = CU.id_articulo '
      +'and CU.id_unid_compra=U.id_unidad';
   Application.CreateForm(TFrmRptRendimiento,FrmRptRendimiento);
   FrmRptRendimiento.Query1.Close;
   FrmRptRendimiento.Query1.SQL.Clear;
   FrmRptRendimiento.Query1.SQL.Add(s);
   FrmRptRendimiento.Query1.Open;
   FrmRptRendimiento.Fecha.Caption:=DateToStr(Date);
   FrmRptRendimiento.NumeroProduccion.Caption:=FrmRptRendimiento.Query1.FieldByName('id_mov').AsString;
   FrmRptRendimiento.FechaProd.Caption:='Fecha Producción: '+DateToStr(FrmRptRendimiento.Query1.FieldByName('fecha').AsDateTime);   
   FrmRptRendimiento.RptRendimiento.Preview;

  frmProduccionArticulos.close;

end;

Procedure TfrmProduccionArticulos.AgregaAStockBodegaXbodega(articulo:string;cantidad:real;bod:string);  // usar cantidad en unidades de inventario
var bodega,nombre,unidad:string;
begin
  PQuery(ModuloBD.qvacia,'SELECT id_bodega,nombre FROM articulo WHERE id_articulo="'+articulo+ '"','o','Agregando al Stock (shared)');
  bodega:=bod;
  nombre:=ModuloBD.qvacia.fieldbyname('nombre').asstring;

  PQuery(ModuloBD.qvacia,' SELECT nombre FROM unidad u,conversion_unid c '
                       + ' WHERE c.ID_UNID_INVENTARIO = u.id_unidad AND c.id_articulo ="'+articulo+'"','o','Agregando al Stock (shared)');
  If ModuloBD.qvacia.eof then
    unidad:='Sin Unidad'
  else
    unidad:=ModuloBD.qvacia.fieldbyname('nombre').asString;


  PQuery(ModuloBD.qvacia,'SELECT * FROM stock_bodega WHERE id_articulo="'+articulo+ '" AND id_bodega="'+bodega+'"','o','Agregando al Stock (shared)');
  If ModuloBD.qvacia.eof then
    PQuery(ModuloBD.qvacia,'INSERT INTO stock_bodega (ID_BODEGA,ID_ARTICULO,CANTIDAD,UNID,NOMBRE) VALUES ('
                 + '"'+bodega+'",'
                 + '"'+articulo+'",'
                 + '"'+Format('%12.2f',[cantidad])+'",'
                 + '"'+unidad+'",'
                 + '"'+nombre+'")','e','Agregando al Stock (shared)')
  else
    PQuery(ModuloBD.qvacia,'UPDATE stock_bodega SET cantidad = cantidad + "'+ Format('%12.2f',[cantidad]) + '" '
                        + ' WHERE id_articulo="'+articulo+ '" AND id_bodega="'+bodega+'"','e','Agregando al Stock (shared)')


end;

procedure TfrmProduccionArticulos.Button1Click(Sender: TObject);
var
   s:string;
begin

  ShortDateformat:='dd-mm-yyyy';
    
  s:='select DP.id_produccion, DP.id_articulo,DP.cantidad, P.id_mov, P.id_bodega,'
      +'P.fecha, B.nombre as "BODEGA", A.nombre as "ARTICULO", CU.id_unid_compra, U.abrev '
      +'From detalle_produccion DP, produccion P, bodega B, articulo A, conversion_unid CU, unidad U  '
      +'where P.id_produccion = 2400 and P.id_produccion = DP.id_produccion '
      +'and DP.movimiento = 1 and DP.id_articulo = A.id_articulo '
      +'and P.id_bodega = B.id_bodega and DP.id_articulo = CU.id_articulo '
      +'and CU.id_unid_compra=U.id_unidad';
   Application.CreateForm(TFrmRptRendimiento,FrmRptRendimiento);
   FrmRptRendimiento.Query1.Close;
   FrmRptRendimiento.Query1.SQL.Clear;
   FrmRptRendimiento.Query1.SQL.Add(s);
   FrmRptRendimiento.Query1.Open;
   FrmRptRendimiento.Fecha.Caption:=DateToStr(Date);
   FrmRptRendimiento.RptRendimiento.Preview;
end;

end.
