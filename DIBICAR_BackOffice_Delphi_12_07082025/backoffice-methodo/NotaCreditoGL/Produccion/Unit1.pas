unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Grids, Aligrid, SndKey32, Db, DBTables, shared, ExtCtrls, Menus,
  DBCtrls, ufrmutilitarios, ComCtrls;

type
  TfrmProduccionArticulos = class(TForm)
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
    G: TStringAlignGrid;
    memo1: TMemo;
    chkActivarCodigoBarra: TCheckBox;
    grpCodigoBarra: TGroupBox;
    lblCodigo: TLabel;
    txtCodigo: TEdit;
    btnEnter: TBitBtn;
    chkIngresarCantidad: TCheckBox;
    QBarra: TQuery;
    Txt_IDMOV: TEdit;
    chk_estadoprod: TCheckBox;
    Txt_EstadoProd: TEdit;
    Txt_IdProduccion: TEdit;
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
    procedure chkActivarCodigoBarraClick(Sender: TObject);
    procedure chkIngresarCantidadClick(Sender: TObject);
    procedure btnEnterClick(Sender: TObject);
    procedure txtCodigoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    Procedure RecalculaArtGenerico(Id_Art_Hijo:string; Id_Art_Padre:string);      

  private
    { Private declarations }
  public
    { Public declarations }
    procedure LlenaGrid(grilla:TStringAlignGrid; Query:TQuery;  medidas:array of integer; cols_derecha: array of integer);
    procedure VerSiHayStock;
    procedure ConsultaSQL;
    procedure ConsultaSQLConCantidad(cantidad:string);    
    Function EsNumeroReal(cadena:string):boolean;
    Procedure AgregaAStockBodegaXbodega(articulo:string;cantidad:real;bod:string);  // usar cantidad en unidades de inventario
  end;

var
  frmProduccionArticulos: TfrmProduccionArticulos;
  parche:boolean; //parche tecla tab para la grilla
  ucosto,invxcompra,conv_compra:real;

implementation

uses UFrmESubRecetas, Unit2, Main, DmBD, UProduccionArticulos;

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
  s:string;
  j:integer;
begin
  if Txt_EstadoProd.Text = 'NUEVA' then begin
      chk_estadoprod.Checked:=True;
      btnagregar.Enabled:=True;
      btneliminar.Enabled:=True;
  end
  else begin
      chk_estadoprod.Checked:=False;
      btnagregar.Enabled:=False;
      btneliminar.Enabled:=False;
      btnprocesar.Enabled:=True;
  end;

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
  G.ColWidths[12]:=70;  //Produccion Total
  G.ColWidths[13]:=90;  //% Rendimiento
  G.ColWidths[14]:=25;  //VER

  //LLENAR GRILLA DE ARTICULOS
  LlenaGrid(GArticulos, QArticulos,[50,200,-1,-1,200,-1],[]);
  GArticulos.Cells[0,0]:='ID';
  GArticulos.Cells[1,0]:='Nombre Artículo';

  if Txt_EstadoProd.Text <> 'NUEVA' then begin
      s:='select p.id_bodega, b.nombre as nom_bodega, dp.id_articulo, dp.cantidad, '
           +'dp.id_receta, dp.rendimiento, dp.porcentaje_rendimiento, a.nombre as nom_articulo,'
           +'cu.id_unid_inventario, u.nombre as nom_unidad, r.nombre as nom_receta '
           +'from produccion p, detalle_produccion dp, articulo a, conversion_unid cu, unidad u, receta r, bodega b '
           +'where dp.id_produccion = '+Txt_IdProduccion.Text+' and dp.movimiento=1 and dp.id_articulo = a.id_articulo '
           +'and dp.id_articulo = cu.id_articulo and cu.id_unid_inventario = u.id_unidad and dp.id_receta = r.id_receta '
           +'and p.id_produccion = dp.id_produccion and p.id_bodega = b.id_bodega';
      PQuery(Q1,s,'o','');

      j:=1;
      while not Q1.Eof do begin
          G.Cells[1,j]:=Q1.FieldByName('id_articulo').AsString;
          G.Cells[2,j]:=Q1.FieldByName('nom_articulo').AsString;
          G.Cells[3,j]:=Q1.FieldByName('nom_bodega').AsString;
          G.Cells[4,j]:=Q1.FieldByName('id_bodega').AsString;
          G.Cells[5,j]:=Q1.FieldByName('nom_bodega').AsString;
          G.Cells[6,j]:=Q1.FieldByName('id_bodega').AsString;
          G.Cells[7,j]:=Q1.FieldByName('cantidad').AsString;
          G.Cells[8,j]:=Q1.FieldByName('nom_unidad').AsString;
          G.Cells[9,j]:=Q1.FieldByName('id_unid_inventario').AsString;
          G.Cells[10,j]:=Q1.FieldByName('nom_receta').AsString;
          G.Cells[11,j]:=Q1.FieldByName('id_receta').AsString;
          G.Cells[12,j]:=Q1.FieldByName('rendimiento').AsString;
          G.Cells[13,j]:=Q1.FieldByName('porcentaje_rendimiento').AsString;
          G.Cells[14,j]:='Ver';

          G.RowCount:=G.RowCount+1;
          j:=j+1;

          cbxbodegas.KeyValue:=Q1.FieldByName('id_bodega').AsInteger;
          Q1.Next;
      end;

      G.RowCount:=G.RowCount-1;
      G.Col:=12;
      G.SetFocus;
  end;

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
  for i:=1 to 11 do
    if G.Cells[i,G.RowCount-1]='' then
       Exit;

  //COMPROBAR SI LA CANTIDAD DE LA FILA ANTERIOR ES VALIDA, (POR SI NO TABULÓ)
  //VerSiHayStock;
  if G.Cells[7,G.Row]='' then
     Exit;

  G.RowCount:=G.RowCount+1;
  //AGREGAR TITULO A COLUMNA VER
  G.Cells[14,G.Row+1]:='Ver';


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

  LlenaGrid(GArticulos, QArticulos, [50,200,-1,-1,200,-1,-1],[]);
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
  G.Cells[12,G.Row]:='';//GArticulos.Cells[6,GArticulos.Row]; //% RENDIMIENTO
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
    G.Cells[14,G.Row]:='Ver';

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

    //Parche, para cuando se este utilizando codigo de barra
    if chkActivarCodigoBarra.Checked then
        if G.Col > 7 then begin
             G.Col:=7;
             txtCodigo.SetFocus;
        end;

    //********************************************//
    //COLUMNA CANTIDAD (VER SI HAY STOCK)//
    //********************************************//
    if (G.Col=7) then
    begin
      if (G.Cells[7,G.Row]<>'') and (StrToFloat(G.Cells[7,G.Row]) <> 0) then begin
         VerSiHayStock;
         if not(chkActivarCodigoBarra.Checked) then
             Exit;
      end
      else
      begin
        Application.MessageBox('¡Ingrese CANTIDAD válida!','Error', MB_ICONERROR);
        G.Cells[7,G.Row]:='';
        Exit;
      end;
    end;

    if (G.Col = 12) then begin
        if (G.Cells[12,G.Row]<>'') and (StrToFloat(G.Cells[12,G.Row]) <> 0) then begin

            G.Cells[13,G.Row]:=Format('%12.2f',[(StrToFloat(G.Cells[12,G.Row]) * 100) / StrToFloat(G.Cells[7,G.Row])]);
        end
        else begin
          Application.MessageBox('¡Ingrese CANTIDAD válida!','Error', MB_ICONERROR);
          G.Cells[12,G.Row]:='';
          Exit;
        end;
    end;

    //Agregar Fila Nueva:
    for i:=1 to 14 do
      if G.Cells[i,G.RowCount-1]='' then
           Exit;

    if G.Cells[7,G.Row]='' then
           Exit;

    if Txt_EstadoProd.Text <> 'NUEVA' then
        Exit;

    G.RowCount:=G.RowCount+1;
    G.Cells[14,G.Row+1]:='Ver';

    //COLOCAR BODEGA EN GRILLA
    G.Cells[5,G.Row+1]:=cbxBodegas.Text;
    G.Cells[6,G.Row+1]:=cbxBodegas.KeyValue;

    //PARCHE BODEGA INGRESO
    G.Cells[3,G.Row+1]:=cbxBodegas.Text;     //NOMBRE BODEGA
    G.Cells[4,G.Row+1]:=cbxBodegas.KeyValue; //ID_BODEGA

    G.Col:=1;
    G.Row:=G.RowCount-1;
    G.SetFocus;
    
    if chkActivarCodigoBarra.Checked then
         txtCodigo.SetFocus;

  end;
end;
//****************************************************************************//
procedure TfrmProduccionArticulos.GKeyPress(Sender: TObject; var Key: Char);
begin
  if (G.Col=1) or (G.Col=7) or (G.col=12) then    //id_articulo  y cantidad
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
  if G.Col<>14 then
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
  FrmVerReceta.Lbl_receta.Caption:='Para producir '+Trim(G.Cells[7,G.Row])
                +' '+Trim(G.Cells[8,G.Row])+' de '+Trim(G.Cells[2,G.Row])+' se necesita la siguiente receta:';
  FrmVerReceta.NomBodega.Caption:=CbxBodegas.Text;
  FrmVerReceta.TxtCantidad.Text:=Trim(G.Cells[7,G.Row]);
  FrmVerReceta.NomElaborado.Caption:=Trim(G.Cells[2,G.Row]);
  FrmVerReceta.CantidadElab.Caption:=Trim(G.Cells[7,G.Row])+' '+Trim(G.Cells[8,G.Row]);

  //PROCEDIMIENTO QUE CONSULTA RECETAS Y SUBRECETAS
  ConsultaSQLConCantidad(G.Cells[7,G.Row]);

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
  CantidadQueFalta,Porcionamiento:Real;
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
    if trim(frmVerReceta.G.Cells[5,i]) <> '' then
        Porcionamiento:=StrToFloat(frmVerReceta.G.Cells[5,i])
    else
        Porcionamiento:=1;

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
    (StrToFloat(frmVerReceta.G.Cells[3,i]) / Porcionamiento)*StrToFloat(G.Cells[7,G.Row]) then
    begin
      //CALCULO DE CANTIDAD QUE FALTA PARA PRODUCIR
      CantidadQueFalta:=(StrToFloat(frmVerReceta.G.Cells[3,i]) / Porcionamiento)*StrToFloat(G.Cells[7,G.Row])-
      (QConversion.FieldByname('CALC').AsFloat);
      //MENSAJE ERROR (NO HAY STOCK DE ARTICULOS)

      memo1.Lines.Add('No alcanza el ingrediente '+Trim(frmVerReceta.G.Cells[2,i])+' para producir '+ G.Cells[2,G.Row]);
      memo1.Lines.Add('Faltan : '+Format('%12.2f',[cantidadquefalta])+' '+frmVerReceta.G.Cells[4,i]);
      memo1.Lines.Add('');
      memo1.Visible:=true;
    end
    else
      lblMensaje.Visible:=False;
      btnProcesar.Enabled:=True;
  end;

  G.Col:=12;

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
               +'ri.unidad, '
               +'"   " as porciones '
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
               +'sri.unidad, '
               +'ROUND(subreceta.porciones,2) '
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

procedure TfrmProduccionArticulos.ConsultaSQLConCantidad(cantidad:string);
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
               +'(ri.cantidad * '+cantidad+') as cantidad, '
               +'ri.unidad, '
               +'"   " as porciones '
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
               +'((sri.cantidad * ri.cantidad) * '+cantidad+') as cantidad, '
               +'sri.unidad, '
               +'ROUND(subreceta.porciones,2) '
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


Procedure TfrmProduccionArticulos.RecalculaArtGenerico(Id_Art_Hijo:string; Id_Art_Padre:string);
var
    s,Cant_a_Transferir,id_bodega_Tmp,squery,Costo_ArtAnt:string;
    Costo_Art,Saldo_Art,Saldo_en_bodegas,Stock_ArtAnt:string;
    PUnitCompra,en_stock,Nombre_Bodega,Id_Bodega_Compra:string;
    Id_MovArtGenerico:integer;
begin
//----
       //Creando el ID_MOV en MovArt
       //------------------------------------------------
       ShortDateFormat:='YYYY-MM-DD';
       s:='insert into movart (tipo,fecha,descripcion) values ('
         +'29,'  //Transformación de Articulo Generico
         +'"'+DateToStr(date)+'",'
         +'"Traspaso de A.Hijo Mov.Produc#'+Txt_IDMOV.Text+'A.Padre '+Id_Art_Padre+'")';
       Pquery(Modulobd.qvacia,s,'e','Generando Movimiento en MovArt');

       s:='select last_insert_id() as ultimo';
       Pquery(Modulobd.qvacia,s,'o','Generando Movimiento en MovArt');
       Id_MovArtGenerico:=Modulobd.qvacia.fieldbyname('ultimo').asinteger;
       //------------------------------------------------


        s:='select id_bodega, cantidad from stock_bodega where id_articulo = '+Id_Art_Hijo+' and cantidad > 0';
        PQuery(ModuloBD.qVacia,s,'o','buscando bodegas donde este el art. hijo');
        while not ModuloBD.qVacia.Eof do begin
            Cant_a_Transferir:=ModuloBD.qVacia.FieldbyName('cantidad').asstring;
            id_bodega_Tmp:=ModuloBD.qVacia.FieldbyName('id_bodega').asstring;

            //Nombre Bodega Tmp
            s:='select nombre from bodega where id_bodega = '+id_bodega_Tmp;
            PQuery(ModuloBD.qvacia3,s,'o','Nombre Bodega');
            Nombre_Bodega:=ModuloBD.qvacia3.FieldbyName('nombre').asstring;

            //Calculos Art.Hijo
            //Costo_Articulo
            squery:='select max(id_mov) as maximo from detmovart where id_articulo="'+Id_Art_Hijo+'"';
            PQuery(ModuloBD.qvacia3,squery,'o','Edición Artículo:seleccionando max secuencia');
            If trim(ModuloBD.qvacia3.FieldByName('maximo').asstring) <> '' then begin
                  squery:='select CostoUnit from detmovart where id_mov="'+ trim(ModuloBD.qvacia3.FieldByName('maximo').asstring) +'" and id_articulo = "'+Id_Art_Hijo+'"';
                  PQuery(ModuloBD.qvacia3,squery,'o','Edición Artículo:seleccionando max secuencia');
                  if (ModuloBD.qvacia3.fieldbyname('CostoUnit').asFloat<>0) then
                      Costo_Art:=ModuloBD.qvacia3.fieldbyname('CostoUnit').asstring
                  else
                      Costo_Art:='0';
            end
            else begin
                 Costo_Art:='0';
            end;
            //Saldo_actual en bodega
            Saldo_Art:='0';
            squery:='select cantidad as saldo from  Stock_bodega where id_articulo= '+Id_Art_Hijo
                   +' and id_bodega='+id_bodega_Tmp;
            PQuery(ModuloBD.qvacia3,squery,'o','Edición Artículo:seleccionando max secuencia');
            if not (ModuloBD.qvacia3.eof ) then
                  Saldo_Art:=ModuloBD.qvacia3.fieldbyname('saldo').asstring
            else
                  Saldo_Art:='0';

            //Saldo total en bodegas
            squery:='select sum(cantidad) as saldo from  Stock_bodega where id_articulo= '+Id_Art_Hijo;
            PQuery(ModuloBD.qvacia3,squery,'o','Edición Artículo:seleccionando max secuencia');
            if not (ModuloBD.qvacia3.eof ) then
               Saldo_en_bodegas:=ModuloBD.qvacia3.fieldbyname('saldo').asstring
            else
               Saldo_en_bodegas:='0';

            //variables para DetMovArt
            Stock_ArtAnt:=Saldo_Art;
            Saldo_Art:=FloatToStr((StrToFloat(Saldo_Art) - StrToFloat(Cant_a_Transferir)));
            Costo_ArtAnt:=Costo_Art;
            PUnitCompra:=Costo_Art;
            en_stock:=FloatToStr(StrToFloat(Saldo_en_bodegas) - StrToFloat(Stock_ArtAnt));

            //Inserto en DetMovArt - Art.Hijo (-)
            squery:='insert into detMovArt (id_mov,id_tipo,nmov,id_articulo,PrecioUnit,cant,'
                   +'enstock,id_bodega,id_bodOrigen,id_bodDestino,mov,saldo,debe,haber,total,'
                   +'CostoUnitAnt,StockAnt,costoUnit,id_centroINgreso,borigen,bdestino)'
                   +' values ('
                   +intToStr(Id_MovArtGenerico)+','
                   +'29,' //Transformación de Articulo Generico
                   +intToStr(Id_MovArtGenerico)+','
                   +Id_Art_Hijo+','
                   +Punitcompra+','
                   +Cant_a_Transferir+','
                   +en_stock+','      //enstock
                   +id_bodega_Tmp+','
                   +id_bodega_Tmp+','
                   +id_bodega_Tmp+','
                   +'-1,'
                   +Saldo_Art+','
                   +'0,'                          //DEBE
                   +Cant_a_Transferir+',' //HABER
                   +Format('%12.2f',[StrToFloat(Saldo_Art) * StrToFloat(Costo_Art)])+','
                   +Format('%12.2f',[StrToFloat(Costo_ArtAnt)])+','
                   +Format('%12.2f',[StrToFloat(Stock_ArtAnt)])+','
                   +Format('%12.2f',[StrToFloat(Costo_Art)])+',1,"TRANSF.ART.GENERICO","'
                   +Nombre_Bodega+'")';
            PQuery(MODULOBD.Qvacia3,squery,'e','Transferencia: bodega Origen');
            //Fin DetMovArt

            //Actualizamos Stock en Stock_bodega del Art.Hijo
            s:='update stock_bodega set cantidad = '+Saldo_Art+' where id_articulo = '+Id_Art_Hijo
              +' and id_bodega = '+id_bodega_Tmp;
            PQuery(ModuloBD.qvacia3,s,'e','updateando los stock bodega del articulo hijo');

            //-------------------------------------------------------------------------------

            //Calculos Art.Padre
            //updateo los stock bodega del Art.Padre
            s:='select id_bodega from articulo where id_articulo = '+Id_Art_Padre;
            PQuery(ModuloBD.qvacia3,s,'o','buscando bodega compra articulo padre');
            Id_Bodega_Compra:=ModuloBD.qvacia3.FieldbyName('id_bodega').asstring;//Bodega compra Art.Padre

            //Nombre Bodega Compra
            s:='select nombre from bodega where id_bodega = '+Id_Bodega_Compra;
            PQuery(ModuloBD.qvacia3,s,'o','Nombre Bodega');
            Nombre_Bodega:=ModuloBD.qvacia3.FieldbyName('nombre').asstring;

            //Costo_Articulo
            squery:='select max(id_mov) as maximo from detmovart where id_articulo="'+Id_Art_Padre+'"';
            PQuery(ModuloBD.qvacia3,squery,'o','Edición Artículo:seleccionando max secuencia');
            If trim(ModuloBD.qvacia3.FieldByName('maximo').asstring) <> '' then begin
                  squery:='select CostoUnit from detmovart where id_mov="'+ trim(ModuloBD.qvacia3.FieldByName('maximo').asstring) +'" and id_articulo = "'+Id_Art_Padre+'"';
                  PQuery(ModuloBD.qvacia3,squery,'o','Edición Artículo:seleccionando max secuencia');
                  if (ModuloBD.qvacia3.fieldbyname('CostoUnit').asFloat<>0) then
                      Costo_Art:=ModuloBD.qvacia3.fieldbyname('CostoUnit').asstring
                  else
                      Costo_Art:='0';
            end
            else begin
                 Costo_Art:='0';
            end;
            //Saldo_actual en bodega
            Saldo_Art:='0';
            squery:='select cantidad as saldo from  Stock_bodega where id_articulo= '+Id_Art_Padre
                   +' and id_bodega='+Id_Bodega_Compra;
            PQuery(ModuloBD.qvacia3,squery,'o','Edición Artículo:seleccionando max secuencia');
            if not (ModuloBD.qvacia3.eof ) then
                  Saldo_Art:=ModuloBD.qvacia3.fieldbyname('saldo').asstring
            else
                  Saldo_Art:='0';

            //Saldo total en bodegas
            squery:='select sum(cantidad) as saldo from  Stock_bodega where id_articulo= '+Id_Art_Padre;
            PQuery(ModuloBD.qvacia3,squery,'o','Edición Artículo:seleccionando max secuencia');
            if not (ModuloBD.qvacia3.eof ) then
               Saldo_en_bodegas:=ModuloBD.qvacia3.fieldbyname('saldo').asstring
            else
               Saldo_en_bodegas:='0';

            //variables para DetMovArt
            Stock_ArtAnt:=Saldo_Art;
            Saldo_Art:=FloatToStr((StrToFloat(Saldo_Art) + StrToFloat(Cant_a_Transferir)));
            Costo_ArtAnt:=Costo_Art;
            PUnitCompra:=Costo_Art;
            en_stock:=FloatToStr(StrToFloat(Saldo_en_bodegas) + StrToFloat(Cant_a_Transferir));

            //Inserto en DetMovArt - Art.Padre (+)
            squery:='insert into detMovArt (id_mov,id_tipo,nmov,id_articulo,PrecioUnit,cant,'
                   +'enstock,id_bodega,id_bodOrigen,id_bodDestino,mov,saldo,debe,haber,total,'
                   +'CostoUnitAnt,StockAnt,costoUnit,id_centroINgreso,borigen,bdestino)'
                   +' values ('
                   +intToStr(Id_MovArtGenerico)+','
                   +'29,' //Transformación de Articulo Generico
                   +intToStr(Id_MovArtGenerico)+','
                   +Id_Art_Padre+','
                   +Punitcompra+','
                   +Cant_a_Transferir+','
                   +en_stock+','      //enstock
                   +Id_Bodega_Compra+','
                   +Id_Bodega_Compra+','
                   +Id_Bodega_Compra+','
                   +'1,'
                   +Saldo_Art+','
                   +Cant_a_Transferir+','  //DEBE
                   +'0,'                   //HABER
                   +Format('%12.2f',[StrToFloat(Saldo_Art) * StrToFloat(Costo_Art)])+','
                   +Format('%12.2f',[StrToFloat(Costo_ArtAnt)])+','
                   +Format('%12.2f',[StrToFloat(Stock_ArtAnt)])+','
                   +Format('%12.2f',[StrToFloat(Costo_Art)])+',1,"TRANSF.ART.GENERICO","'
                   +Nombre_Bodega+'")';
            PQuery(MODULOBD.Qvacia3,squery,'e','Transferencia: bodega Origen');
            //Fin DetMovArt

            //Actualizamos los Stock en Art.Padre
            s:='update stock_bodega set cantidad=cantidad + '+Cant_a_Transferir
              +' where id_articulo = '+Id_Art_Padre+' and id_bodega = '+Id_Bodega_Compra;
            PQuery(ModuloBD.qvacia3,s,'e','actualizando bodega compra Art.Padre');

            ModuloBD.qVacia.Next;
        end;

//----
end;

procedure TfrmProduccionArticulos.btnProcesarClick(Sender: TObject);
var
  i:integer;
  j:integer;
  sql,s,Id_Receta:string;
  CantidadQueFalta:Real;
  maximo:integer;
  descr,id_bodega,aux5,aux6, articulos_producidos, id_operador:string;
  BodegaMerma:String;
  aux2,aux3:real;

  id_articulo,id_mov,Id_Produccion:integer;
  conversion:real;
  cantidad:real;
  precio, costo_receta,costo_anterior:real;
  cantUsuario,cpp_produccion,CantRealProduccion:real;
  id_articuloProduccion,fila:integer;
  sqlOK:boolean;
  id_turno:integer;
  rendimiento,Porcionamiento: real;
  IdArtPadre:string;
begin

  sqlOK:=true;  //alejandra commit
  PQuery(Q1,'begin','e','transac produccion');

  //ELIMINAR LA ULTIMA FILA SI ES QUE ESTA VACIA
  G.Row:=G.RowCount-1;
  if G.Cells[1,G.Row]='' then
      G.RowCount:=G.RowCount-1;

  //COMPROBAR QUE TODAS LAS CELDAS DE LA GRILLA TENGAN INFORMACION
  for j:=1 to G.RowCount-1 do
      for i:=1 to 12 do  begin
          if (i=7) then
              if (strtofloat(G.Cells[7,j])=0) then begin
                  ShowMessage('La cantidad debe ser mayor que cero');
                  exit;
              end;
          if G.Cells[i,j]='' then
              if Trim(G.Cells[1,j])<>'' then begin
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

  id_bodega:=IntToStr(cbxBodegas.keyValue);  //ID_BODEGA DONDE SE REALIZA LA PRODUCCION

  //Obtengo la ID_BODEGA de merma
  s:='select id_bodega from bodega where merma = 1';
  Pquery(Modulobd.qvacia,s,'o','Buscando bodega de mermas');
  if Not Modulobd.qVacia.Eof then
       BodegaMerma:=Modulobd.qVacia.FieldByName('id_bodega').AsString
  else
       BodegaMerma:='0';

  if chk_estadoprod.Checked then begin
      if Txt_EstadoProd.Text = 'NUEVA' then begin
            //Grabamos en tabla PRODUCCION.----
            if FnExistenProducciones > 0 then begin
                 NuevoId:=False;
                 s:='insert into produccion (id_bodega,fecha,estado) values ('
                        +id_bodega+','
                        +'"'+DateToStr(date)+'",0)';
            end
            else begin
                   NuevoId:=True;
                   s:='insert into produccion (id_produccion,id_bodega,fecha,estado) values ('
                          +IntToStr(FnIdProduccion)+','
                          +id_bodega+','
                          +'"'+DateToStr(date)+'",0)';
            end;

            if (sqlOK) then
                sqlOK:=Pquery(Modulobd.qvacia,s,'e','Grabando en Produccion')
            else begin
                   PQuery(Q1,'rollback','e','Grabando en Produccion');
                   frmProduccionArticulos.Close;
                   showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                   exit;
            end;

            if NuevoId then
                Id_Produccion:=FnIdProduccion
            else begin
                    s:='select last_insert_id() as ultimo';
                    Pquery(Modulobd.qvacia,s,'o','Grabando en Produccion');
                    Id_Produccion:=Modulobd.qvacia.fieldbyname('ultimo').asinteger;
            end;

            for j:=1 to G.RowCount-1 do begin//GRILLA PRINCIPAL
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

                  for i:=1 to frmVerReceta.G.RowCount-1 do begin //GRILLA DETALLE
                        //PORCIONAMIENTO EN SUBRECETAS
                        if trim(frmVerReceta.G.Cells[5,i]) <> '' then
                              Porcionamiento:=StrToFloat(frmVerReceta.G.Cells[5,i])
                        else
                              Porcionamiento:=1;

                        //REALIZA CALCULO DE CONVERSION
                        sql:=' SELECT recetaxinv, invxcompra FROM conversion_unid WHERE id_articulo="'+Trim(frmVerReceta.G.Cells[1,i])+'"';
                        PQuery(QConversion,sql,'o','Consulta Conversion');

                        //VARIABLES A USAR
                        conversion:=QConversion.FieldByName('recetaxinv').AsFloat;
                        conv_compra:=QConversion.FieldByName('invxcompra').AsFloat;
                        id_articulo:=StrToInt(frmVerReceta.G.Cells[1,i]);
                        cantidad:=StrToFloat(frmVerReceta.G.Cells[3,i]) / Porcionamiento; //cantidad que se ocupa en la receta
                        aux6:=cbxBodegas.text;

                        If conversion=0 then
                             conversion:=1;

                        //Grabo en Detalle_produccion
                        s:='insert into detalle_produccion (id_produccion,id_articulo,cantidad,'
                                +'id_receta,movimiento,id_articuloproducido) values ('
                                +IntToStr(Id_Produccion)+','
                                +IntToStr(id_articulo)+','
                                +Format('%12.3f',[(cantUsuario * cantidad) / conversion])+','
                                +Id_Receta+','
                                +'-1,'
                                +IntToStr(id_articuloproduccion)+')';
                        if (sqlOK) then
                               sqlOK:=PQuery(Q,s,'e','Ingresando Detalle_Produccion')
                        else begin
                               PQuery(Q1,'rollback','e','Ingresando Detalle_Produccion');
                               frmProduccionArticulos.close;
                               showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                               exit;
                        end;
                        //Fin Detalle_produccion.---
                  end;  // end del detalle

                  articulos_producidos := articulos_producidos + trim(G.cells[1,j])+ ', ';
                  id_articulo:=StrToInt(G.cells[1,j]);
                  cantUsuario:=StrToFloat(G.Cells[7,j]);
                  CantRealProduccion:=StrToFloat(G.Cells[12,j]);

                  sql:='SELECT conversion_unid.RECETAXINV as CALC FROM conversion_unid '
                         +'WHERE (conversion_unid.ID_ARTICULO="'+IntToStr(id_articulo)+'")';
                  PQuery(QConversion,sql,'o','Consulta Conversion');

                  //VARIABLES A USAR
                  conversion:=QConversion.FieldByName('CALC').AsFloat;
                  cantidad:=StrToFloat(G.Cells[7,j]);

                  //Grabo en Detalle_produccion : Articulo Producido
                  s:='insert into detalle_produccion (id_produccion,id_articulo,cantidad,'
                        +'id_receta,movimiento,rendimiento,porcentaje_rendimiento) values ('
                        +IntToStr(Id_Produccion)+','
                        +IntToStr(id_articulo)+','
                        +Format('%12.3f',[cantUsuario])+','
                        +Id_Receta+','
                        +'1,'+Format('%12.3f',[CantRealProduccion])+','
                        +G.Cells[13,j]+')';
                  if (sqlOK) then
                        sqlOK:=PQuery(Q,s,'e','Ingresando Detalle_Produccion')
                  else begin
                         PQuery(Q1,'rollback','e','Ingresando Detalle_Produccion');
                         frmProduccionArticulos.close;
                         showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                         exit;
                  end;
                  //Fin Detalle_produccion.---
            end;
      end;
  end
  else begin
        if Txt_EstadoProd.Text = 'NUEVA' then begin
              //*********************
              // 1 GRABAR EN MOVART
              ShortDateFormat:='YYYY-MM-DD';
              s:='insert into movart (tipo,fecha,descripcion,borigen,bdestino) values ('
                    +IntToStr(TMA_PRODUCCION)+','
                    +'"'+DateToStr(date)+'",'
                    +'"PRODUCCION ARTICULOS ELABORADOS",'
                    +'"'+cbxBodegas.Text+'",'
                    +'"'+cbxBodegas.Text+'")';
              if (sqlOK) then
                    sqlOK:=Pquery(Modulobd.qvacia,s,'e','Generando Movimiento en MovArt')
              else begin
                 PQuery(Q1,'rollback','e','');
                 frmProduccionArticulos.Close;
                 showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                 exit;
              end;

              s:='select last_insert_id() as ultimo';
              Pquery(Modulobd.qvacia,s,'o','Generando Movimiento en MovArt');
              Id_Mov:=Modulobd.qvacia.fieldbyname('ultimo').asinteger;
              Txt_IDMOV.Text:=IntToStr(Id_Mov);
              //------------------------------------------------

              //Grabamos en tabla PRODUCCION.----
              if FnExistenProducciones > 0 then begin
                     NuevoId:=False;
                     s:='insert into produccion (id_mov,id_bodega,fecha,estado) values ('
                          +Txt_IDMOV.Text+','
                          +id_bodega+','
                          +'"'+DateToStr(date)+'",1)';
              end
              else begin
                     NuevoId:=True;
                     s:='insert into produccion (id_produccion,id_mov,id_bodega,fecha,estado) values ('
                            +IntToStr(FnIdProduccion)+','
                            +Txt_IDMOV.Text+','
                            +id_bodega+','
                            +'"'+DateToStr(date)+'",1)';
              end;

              if (sqlOK) then
                    sqlOK:=Pquery(Modulobd.qvacia,s,'e','Grabando en Produccion')
              else begin
                   PQuery(Q1,'rollback','e','Grabando en Produccion');
                   frmProduccionArticulos.Close;
                   showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                   exit;
              end;

              if NuevoId then
                  Id_Produccion:=FnIdProduccion
              else begin
                    s:='select last_insert_id() as ultimo';
                    Pquery(Modulobd.qvacia,s,'o','Grabando en Produccion');
                    Id_Produccion:=Modulobd.qvacia.fieldbyname('ultimo').asinteger;
              end;

              for j:=1 to G.RowCount-1 do begin //GRILLA PRINCIPAL
                    //PROCEDIMIENTO QUE CONSULTA RECETAS Y SUBRECETAS DE LA FILA J
                    G.Row:=j;
                    ConsultaSQL;
                    LlenaGrid(frmVerReceta.G, QStockRecetas, [80,60,150,60,60],[]);
                    cantUsuario:=StrToFloat(G.Cells[7,j]);
                    CantRealProduccion:=StrToFloat(G.Cells[12,j]);
                    id_articuloProduccion:=StrToInt(G.Cells[1,j]);

                    //ID_RECETA
                    sql:='SELECT id_receta FROM articulo WHERE id_articulo='+IntToStr(id_articuloproduccion);
                    PQuery(Q,sql,'o','Consulta ultimo precio');
                    Id_Receta:=Q.FieldByName('id_receta').AsString;
                    costo_receta := 0;

                    for i:=1 to frmVerReceta.G.RowCount-1 do begin   //GRILLA DETALLE
                          //PORCIONAMIENTO EN SUBRECETAS
                          if trim(frmVerReceta.G.Cells[5,i]) <> '' then
                                Porcionamiento:=StrToFloat(frmVerReceta.G.Cells[5,i])
                          else
                                Porcionamiento:=1;

                          //REALIZA CALCULO DE CONVERSION
                          sql:=' SELECT recetaxinv, invxcompra FROM conversion_unid '
                                  +' WHERE id_articulo="'+Trim(frmVerReceta.G.Cells[1,i])+'"';
                          PQuery(QConversion,sql,'o','Consulta Conversion');

                          //VARIABLES A USAR
                          conversion:=QConversion.FieldByName('recetaxinv').AsFloat;
                          conv_compra:=QConversion.FieldByName('invxcompra').AsFloat;
                          id_articulo:=StrToInt(frmVerReceta.G.Cells[1,i]);
                          cantidad:=StrToFloat(frmVerReceta.G.Cells[3,i]) / Porcionamiento; //cantidad que se ocupa en la receta

                          //ULTIMO PRECIO
                          sql:='SELECT ultprecio,precio FROM articulo WHERE id_articulo="'+IntToStr(id_articulo)+'"';
                          PQuery(Q,sql,'o','Consulta ultimo precio');
                          precio:=Q.FieldByName('ultprecio').AsFLoat; //ultimo precio de compra del articulo
                          ucosto:=Q.FieldByName('precio').AsFLoat; //cpp del articulo

                          // rebaje inventario articulos de las recetas ---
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

                          If conversion=0 then
                              conversion:=1;

                          //Grabo en Detalle_produccion
                          s:='insert into detalle_produccion (id_produccion,id_articulo,cantidad,'
                                +'id_receta,movimiento,id_articuloproducido,costo,saldo,stock) values ('
                                +IntToStr(Id_Produccion)+','
                                +IntToStr(id_articulo)+','
                                +Format('%12.3f',[(CantRealProduccion * cantidad) / conversion])+','
                                +Id_Receta+','
                                +'-1,'
                                +IntToStr(id_articuloproduccion)+','
                                +Format('%12.5f',[ucosto])+','
                                +Format('%12.5f',[aux2 - ((CantRealProduccion * cantidad) / conversion)])+','
                                +Format('%12.5f',[aux3 - ((CantRealProduccion * cantidad) / conversion)])+')';

                          if (sqlOK) then
                                sqlOK:=PQuery(Q,s,'e','Ingresando Detalle_Produccion')
                          else begin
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
                                + '"'+ Format('%12.5f',[precio/conv_compra])+ '",'
                                + '"'+ Format('%12.5f',[(CantRealProduccion * cantidad) / conversion])+ '",'
                                + '"'+ Format('%12.5f',[aux3 - ((CantRealProduccion * cantidad) / conversion)])+ '",'
                                + id_bodega + ','
                                + id_bodega + ','
                                + '-1,'
                                + '"'+ Format('%12.5f',[aux2 - ((CantRealProduccion * cantidad) / conversion)])+ '",'
                                + '0,'                                                             //debe
                                + '"'+ Format('%12.5f',[(CantRealProduccion*cantidad) / conversion])+ '",'  //haber
                                + '"'+ Format('%12.5f',[((CantRealProduccion*cantidad) / conversion) * ucosto])+'",'
                                + '"'+ Format('%12.5f',[precio/conv_compra])+'",'
                                + '"'+ Format('%12.5f',[aux3])+'",' //stock_anterior
                                + '"'+ id_bodega +'",'
                                + '"'+ Format('%12.5f',[ucosto])+ '",'
                                + '"'+ aux5 + '",'
                                + '"REBJ.PRODUCCION",'
                                + '"'+ cbxBodegas.text +'",'
                                + '"'+IntToStr(id_ArticuloProduccion)+'")';
                          if (sqlOK) then
                               sqlOK:=PQuery(Q,s,'e','Ingresando Detalle_Produccion')
                          else begin
                                 PQuery(Q1,'rollback','e','Ingresando Detalle_Produccion');
                                 frmProduccionArticulos.close;
                                 showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                                 exit;
                          end;
                          AgregaAStockBodegaXbodega(IntToStr(id_articulo),((CantRealProduccion*cantidad)/conversion)*-1, id_bodega);
                    end;// end del detalle

                    // ----AUMENTO DE stock de ariculo de produccion ---------
                    articulos_producidos := articulos_producidos + trim(G.cells[1,j])+ ', ';
                    id_articulo:=StrToInt(G.cells[1,j]);
                    cantUsuario:=StrToFloat(G.Cells[7,j]);
                    CantRealProduccion:=StrToFloat(G.Cells[12,j]);

                    sql:='SELECT conversion_unid.RECETAXINV as CALC FROM conversion_unid '
                           +'WHERE conversion_unid.ID_ARTICULO="'+IntToStr(id_articulo)+'")';
                    PQuery(QConversion,sql,'o','Consulta Conversion');

                    //VARIABLES A USAR
                    conversion:=QConversion.FieldByName('CALC').AsFloat;
                    cantidad:=StrToFloat(G.Cells[12,j]); //Cantidad real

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
                          costo_receta := QConversion.FieldByName('costo').AsFloat;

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

                    If conversion=0 then
                         conversion:=1;

                    sql:='select invxcompra from conversion_unid where id_articulo="'+IntToStr(id_articulo)+'"';
                    PQuery(ModuloBd.qVacia2,sql,'o','Consulta conversion');
                    invxcompra:=ModuloBd.Qvacia2.FieldByName('invxcompra').AsFloat;
                    precio:=precio/invxcompra;
                    costo_receta:=costo_receta / invxcompra;  //El costo actualizado de la UNIDAD DE INVENTARIO

                    if MANTIENE_PRECIO_CPP then //Mantiene el costo de la receta, en caso que el stock sea negativo
                        if aux3 <= 0 then  //si el stock ke trae es NEGATIVO, se mantiene el costo de la receta como CPP
                            cpp_produccion:=costo_receta
                        else
                            cpp_produccion:=((costo_anterior * aux3) + (costo_receta * CantRealProduccion)) / (aux3 + CantRealProduccion)
                    else
                        if (aux3 + cantUsuario) = 0 then  //evita division por cero. 02/06/09
                            cpp_produccion:=costo_receta
                        else
                            cpp_produccion:=((costo_anterior * aux3) + (costo_receta * CantRealProduccion)) / (aux3 + CantRealProduccion);

                    //Actualizo cpp_produccion en precio
                    sql:='UPDATE articulo set precio ="'+Format('%12.2f',[cpp_produccion])+'" WHERE id_articulo="'+IntToStr(id_articulo)+'"';
                    PQuery(Q,sql,'e','Consulta ultimo precio');

                    //Grabo en Detalle_produccion : Articulo Producido
                    s:='insert into detalle_produccion (id_produccion,id_articulo,cantidad,'
                            +'id_receta,movimiento,rendimiento,porcentaje_rendimiento,costo,saldo,stock) values ('
                            +IntToStr(Id_Produccion)+','
                            +IntToStr(id_articulo)+','
                            +Format('%12.3f',[cantUsuario])+','
                            +Id_Receta+','
                            +'1,'+Format('%12.3f',[CantRealProduccion])+','
                            +G.Cells[13,j]+','
                            +Format('%12.5f',[cpp_produccion])+','
                            +Format('%12.5f',[aux2 + CantRealProduccion])+','
                            +Format('%12.5f',[aux3 + CantRealProduccion])+')';
                    if (sqlOK) then
                        sqlOK:=PQuery(Q,s,'e','Ingresando Detalle_Produccion')
                    else begin
                           PQuery(Q1,'rollback','e','Ingresando Detalle_Produccion');
                           frmProduccionArticulos.close;
                           showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                           exit;
                    end;
                    //Fin Detalle_produccion.---

                    s:='insert into detmovart'
                        + ' (ID_mov,id_tipo,nmov,ID_articulo,PrecioUnit,Cant,enStock,ID_bodOrigen,'
                        +'ID_bodDestino,Mov,saldo,debe,haber,Total,CostoUnitAnt,StockAnt,id_bodega,'
                        +'costounit,id_centroingreso,borigen,bdestino)'
                        + ' values ('
                        + '"'+ IntToStr(id_mov) + '",'
                        + IntToStr(TMA_PRODUCCION)+','  //tipo
                        + '"'+ IntToStr(id_mov) + '",'  //numero documento
                        + '"'+ IntToStr(id_articulo)+ '",'  // articulo
                        + '"'+ Format('%12.5f',[costo_receta])+ '",'
                        + '"'+ Format('%12.5f',[CantRealProduccion])+ '",'
                        + '"'+ Format('%12.5f',[aux3 + CantRealProduccion])+ '",'
                        + id_bodega + ','
                        + id_bodega + ','
                        + '1,'
                        + '"'+ Format('%12.5f',[aux2 + CantRealProduccion])+ '",'
                        + '"'+ Format('%12.5f',[CantRealProduccion])+ '",'  //debe
                        + '0,'                                       //haber
                        + '"'+ Format('%12.5f',[CantRealProduccion * costo_receta])+'",'
                        + '"'+ Format('%12.5f',[costo_anterior])+'",'
                        + '"'+ Format('%12.5f',[aux3])+'",' //stock_anterior
                        + '"'+ id_bodega +'",'
                        + '"'+ Format('%12.5f',[cpp_produccion])+ '",'
                        + '"'+ aux5 + '",'
                        + '"PRODUCCION",'
                        + '"'+ cbxBodegas.text +'")';
                    if (sqlOK) then
                        sqlOK:=PQuery(Q,s,'e','Ingresando ')
                    else begin
                         PQuery(Q1,'rollback','e','Ingresando');
                         frmProduccionArticulos.close;
                         showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                         exit;
                    end;

                    AgregaAStockBodegaXbodega(IntToStr(id_articulo),CantRealProduccion,id_bodega);

                    //Reviso si el articulo tiene un padre
                    s:='select id_artpadre from articulo where id_articulo = '+IntToStr(id_articulo);
                    PQuery(Q,s,'o','Buscando Art.Padre del Elaborado');
                    IdArtPadre:=Q.FieldByName('id_artpadre').AsString;
                    if IdArtPadre <> '' then
                        RecalculaArtGenerico(IntToStr(id_articulo),IdArtPadre);
              end;
        end
        else begin //CONFIRMAR LA PRODUCCION...
              //1º Generar ID_MOV
              ShortDateFormat:='YYYY-MM-DD';
              s:='insert into movart (tipo,fecha,descripcion,borigen,bdestino) values ('
                    +IntToStr(TMA_PRODUCCION)+','
                    +'"'+DateToStr(date)+'",'
                    +'"PRODUCCION ARTICULOS ELABORADOS",'
                    +'"'+cbxBodegas.Text+'",'
                    +'"'+cbxBodegas.Text+'")';
              if (sqlOK) then
                    sqlOK:=Pquery(Modulobd.qvacia,s,'e','Generando Movimiento en MovArt')
              else begin
                 PQuery(Q1,'rollback','e','');
                 frmProduccionArticulos.Close;
                 showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                 exit;
              end;

              s:='select last_insert_id() as ultimo';
              Pquery(Modulobd.qvacia,s,'o','Generando Movimiento en MovArt');
              Id_Mov:=Modulobd.qvacia.fieldbyname('ultimo').asinteger;
              Txt_IDMOV.Text:=IntToStr(Id_Mov);
              //------------------------------------------------

              id_bodega:=IntToStr(cbxBodegas.keyValue);  //ID_BODEGA DONDE SE REALIZA LA PRODUCCION

              //2º Actualizar la Produccion
              s:='update produccion set id_mov='+Txt_IDMOV.Text+',estado=1 where id_produccion = '+Txt_IdProduccion.Text;
              if (sqlOK) then
                    sqlOK:=Pquery(Modulobd.qvacia,s,'e','Grabando en Produccion')
              else begin
                     PQuery(Q1,'rollback','e','Grabando en Produccion');
                     frmProduccionArticulos.Close;
                     showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                     exit;
              end;

              //3º Generar Movimientos de Inventario: borramos el detalle produccion que existe y lo reemplazo por el nuevo
              s:='delete from detalle_produccion where id_produccion = '+Txt_IdProduccion.Text;
              if (sqlOK) then
                    sqlOK:=Pquery(Modulobd.qvacia,s,'e','Grabando en Produccion')
              else begin
                     PQuery(Q1,'rollback','e','Grabando en Produccion');
                     frmProduccionArticulos.Close;
                     showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                     exit;
              end;

              for j:=1 to G.RowCount-1 do begin //GRILLA PRINCIPAL
                    //PROCEDIMIENTO QUE CONSULTA RECETAS Y SUBRECETAS DE LA FILA J
                    G.Row:=j;
                    ConsultaSQL;
                    LlenaGrid(frmVerReceta.G, QStockRecetas, [80,60,150,60,60],[]);
                    cantUsuario:=StrToFloat(G.Cells[7,j]);
                    CantRealProduccion:=StrToFloat(G.Cells[12,j]);
                    id_articuloProduccion:=StrToInt(G.Cells[1,j]);

                    //ID_RECETA
                    sql:='SELECT id_receta FROM articulo WHERE id_articulo='+IntToStr(id_articuloproduccion);
                    PQuery(Q,sql,'o','Consulta ultimo precio');
                    Id_Receta:=Q.FieldByName('id_receta').AsString;
                    costo_receta := 0;

                    for i:=1 to frmVerReceta.G.RowCount-1 do begin   //GRILLA DETALLE
                          //PORCIONAMIENTO EN SUBRECETAS
                          if trim(frmVerReceta.G.Cells[5,i]) <> '' then
                                Porcionamiento:=StrToFloat(frmVerReceta.G.Cells[5,i])
                          else
                                Porcionamiento:=1;

                          //REALIZA CALCULO DE CONVERSION
                          sql:=' SELECT recetaxinv, invxcompra FROM conversion_unid '
                                  +' WHERE id_articulo="'+Trim(frmVerReceta.G.Cells[1,i])+'"';
                          PQuery(QConversion,sql,'o','Consulta Conversion');

                          //VARIABLES A USAR
                          conversion:=QConversion.FieldByName('recetaxinv').AsFloat;
                          conv_compra:=QConversion.FieldByName('invxcompra').AsFloat;
                          id_articulo:=StrToInt(frmVerReceta.G.Cells[1,i]);
                          cantidad:=StrToFloat(frmVerReceta.G.Cells[3,i]) / Porcionamiento; //cantidad que se ocupa en la receta

                          //ULTIMO PRECIO
                          sql:='SELECT ultprecio,precio FROM articulo WHERE id_articulo="'+IntToStr(id_articulo)+'"';
                          PQuery(Q,sql,'o','Consulta ultimo precio');
                          precio:=Q.FieldByName('ultprecio').AsFLoat; //ultimo precio de compra del articulo
                          ucosto:=Q.FieldByName('precio').AsFLoat; //cpp del articulo

                          // rebaje inventario articulos de las recetas ---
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

                          If conversion=0 then
                              conversion:=1;

                          //Grabo en Detalle_produccion
                          s:='insert into detalle_produccion (id_produccion,id_articulo,cantidad,'
                                +'id_receta,movimiento,id_articuloproducido,costo,saldo,stock) values ('
                                +Txt_IdProduccion.Text+','
                                +IntToStr(id_articulo)+','
                                +Format('%12.3f',[(CantRealProduccion * cantidad) / conversion])+','
                                +Id_Receta+','
                                +'-1,'
                                +IntToStr(id_articuloproduccion)+','
                                +Format('%12.5f',[ucosto])+','
                                +Format('%12.5f',[aux2 - ((CantRealProduccion * cantidad) / conversion)])+','
                                +Format('%12.5f',[aux3 - ((CantRealProduccion * cantidad) / conversion)])+')';

                          if (sqlOK) then
                                sqlOK:=PQuery(Q,s,'e','Ingresando Detalle_Produccion')
                          else begin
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
                                + '"'+ Format('%12.5f',[precio/conv_compra])+ '",'
                                + '"'+ Format('%12.5f',[(CantRealProduccion * cantidad) / conversion])+ '",'
                                + '"'+ Format('%12.5f',[aux3 - ((CantRealProduccion * cantidad) / conversion)])+ '",'
                                + id_bodega + ','
                                + id_bodega + ','
                                + '-1,'
                                + '"'+ Format('%12.5f',[aux2 - ((CantRealProduccion * cantidad) / conversion)])+ '",'
                                + '0,'                                                             //debe
                                + '"'+ Format('%12.5f',[(CantRealProduccion*cantidad) / conversion])+ '",'  //haber
                                + '"'+ Format('%12.5f',[((CantRealProduccion*cantidad) / conversion) * ucosto])+'",'
                                + '"'+ Format('%12.5f',[precio/conv_compra])+'",'
                                + '"'+ Format('%12.5f',[aux3])+'",' //stock_anterior
                                + '"'+ id_bodega +'",'
                                + '"'+ Format('%12.5f',[ucosto])+ '",'
                                + '"'+ aux5 + '",'
                                + '"REBJ.PRODUCCION",'
                                + '"'+ cbxBodegas.text +'",'
                                + '"'+IntToStr(id_ArticuloProduccion)+'")';
                          if (sqlOK) then
                               sqlOK:=PQuery(Q,s,'e','Ingresando Detalle_Produccion')
                          else begin
                                 PQuery(Q1,'rollback','e','Ingresando Detalle_Produccion');
                                 frmProduccionArticulos.close;
                                 showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                                 exit;
                          end;
                          AgregaAStockBodegaXbodega(IntToStr(id_articulo),((CantRealProduccion*cantidad)/conversion)*-1, id_bodega);
                    end;// end del detalle

                    // ----AUMENTO DE stock de ariculo de produccion ---------
                    articulos_producidos := articulos_producidos + trim(G.cells[1,j])+ ', ';
                    id_articulo:=StrToInt(G.cells[1,j]);
                    cantUsuario:=StrToFloat(G.Cells[7,j]);
                    CantRealProduccion:=StrToFloat(G.Cells[12,j]);

                    sql:='SELECT conversion_unid.RECETAXINV as CALC FROM conversion_unid '
                           +'WHERE conversion_unid.ID_ARTICULO="'+IntToStr(id_articulo)+'"';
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
                          costo_receta := QConversion.FieldByName('costo').AsFloat;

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

                    If conversion=0 then
                         conversion:=1;

                    sql:='select invxcompra from conversion_unid where id_articulo="'+IntToStr(id_articulo)+'"';
                    PQuery(ModuloBd.qVacia2,sql,'o','Consulta conversion');
                    invxcompra:=ModuloBd.Qvacia2.FieldByName('invxcompra').AsFloat;
                    precio:=precio/invxcompra;
                    costo_receta:=costo_receta / invxcompra;  //El costo actualizado de la UNIDAD DE INVENTARIO

                    if MANTIENE_PRECIO_CPP then //Mantiene el costo de la receta, en caso que el stock sea negativo
                        if aux3 <= 0 then  //si el stock ke trae es NEGATIVO, se mantiene el costo de la receta como CPP
                            cpp_produccion:=costo_receta
                        else
                            cpp_produccion:=((costo_anterior * aux3) + (costo_receta * CantRealProduccion)) / (aux3 + CantRealProduccion)
                    else
                        if (aux3 + cantUsuario) = 0 then  //evita division por cero. 02/06/09
                            cpp_produccion:=costo_receta
                        else
                            cpp_produccion:=((costo_anterior * aux3) + (costo_receta * CantRealProduccion)) / (aux3 + CantRealProduccion);

                    //Actualizo cpp_produccion en precio
                    sql:='UPDATE articulo set precio ="'+Format('%12.2f',[cpp_produccion])+'" WHERE id_articulo="'+IntToStr(id_articulo)+'"';
                    PQuery(Q,sql,'e','Consulta ultimo precio');

                    //Grabo en Detalle_produccion : Articulo Producido
                    s:='insert into detalle_produccion (id_produccion,id_articulo,cantidad,'
                            +'id_receta,movimiento,rendimiento,porcentaje_rendimiento,costo,saldo,stock) values ('
                            +Txt_IdProduccion.Text+','
                            +IntToStr(id_articulo)+','
                            +Format('%12.3f',[cantUsuario])+','
                            +Id_Receta+','
                            +'1,'+Format('%12.3f',[CantRealProduccion])+','
                            +G.Cells[13,j]+','
                            +Format('%12.5f',[cpp_produccion])+','
                            +Format('%12.5f',[aux2 + CantRealProduccion])+','
                            +Format('%12.5f',[aux3 + CantRealProduccion])+')';
                    if (sqlOK) then
                        sqlOK:=PQuery(Q,s,'e','Ingresando Detalle_Produccion')
                    else begin
                           PQuery(Q1,'rollback','e','Ingresando Detalle_Produccion');
                           frmProduccionArticulos.close;
                           showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                           exit;
                    end;
                    //Fin Detalle_produccion.---

                    s:='insert into detmovart'
                        + ' (ID_mov,id_tipo,nmov,ID_articulo,PrecioUnit,Cant,enStock,ID_bodOrigen,'
                        +'ID_bodDestino,Mov,saldo,debe,haber,Total,CostoUnitAnt,StockAnt,id_bodega,'
                        +'costounit,id_centroingreso,borigen,bdestino)'
                        + ' values ('
                        + '"'+ IntToStr(id_mov) + '",'
                        + IntToStr(TMA_PRODUCCION)+','  //tipo
                        + '"'+ IntToStr(id_mov) + '",'  //numero documento
                        + '"'+ IntToStr(id_articulo)+ '",'  // articulo
                        + '"'+ Format('%12.5f',[costo_receta])+ '",'
                        + '"'+ Format('%12.5f',[CantRealProduccion])+ '",'
                        + '"'+ Format('%12.5f',[aux3 + CantRealProduccion])+ '",'
                        + id_bodega + ','
                        + id_bodega + ','
                        + '1,'
                        + '"'+ Format('%12.5f',[aux2 + CantRealProduccion])+ '",'
                        + '"'+ Format('%12.5f',[CantRealProduccion])+ '",'  //debe
                        + '0,'                                       //haber
                        + '"'+ Format('%12.5f',[CantRealProduccion * costo_receta])+'",'
                        + '"'+ Format('%12.5f',[costo_anterior])+'",'
                        + '"'+ Format('%12.5f',[aux3])+'",' //stock_anterior
                        + '"'+ id_bodega +'",'
                        + '"'+ Format('%12.5f',[cpp_produccion])+ '",'
                        + '"'+ aux5 + '",'
                        + '"PRODUCCION",'
                        + '"'+ cbxBodegas.text +'")';
                    if (sqlOK) then
                        sqlOK:=PQuery(Q,s,'e','Ingresando ')
                    else begin
                         PQuery(Q1,'rollback','e','Ingresando');
                         frmProduccionArticulos.close;
                         showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                         exit;
                    end;

                    AgregaAStockBodegaXbodega(IntToStr(id_articulo),CantRealProduccion,id_bodega);

                    //Reviso si el articulo tiene un padre
                    s:='select id_artpadre from articulo where id_articulo = '+IntToStr(id_articulo);
                    PQuery(Q,s,'o','Buscando Art.Padre del Elaborado');
                    IdArtPadre:=Q.FieldByName('id_artpadre').AsString;
                    if IdArtPadre <> '' then
                        RecalculaArtGenerico(IntToStr(id_articulo),IdArtPadre);
              end;
        end;
  end;

  if (sqlOK) then                                                         //alejandra commit
    sqlOK:=Pquery(Modulobd.qvacia,'commit','e','ingresando produccion')
  else begin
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

  s:= ' INSERT INTO operador_transaccion (ID_OPERADOR,LOGIN,ID_TIPO_REGISTRO,N_REGISTRO,'
      + 'FECHA,OBSERVACION,HORA,turno) VALUES ('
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
  frmMProduccionArticulos.LlenaGrid(frmMProduccionArticulos.G, frmMProduccionArticulos.Q1,[-1,50,200,100,-1,-1,60,-1,170,80,80,-1],[]);

  frmMProduccionArticulos.G.Cells[0,0]:='ID_MOV';
  frmMProduccionArticulos.G.Cells[1,0]:='ID_ART.';
  frmMProduccionArticulos.G.Cells[2,0]:='NOMBRE ARTICULO';
  frmMProduccionArticulos.G.Cells[3,0]:='CANT.PRODUC';
  frmMProduccionArticulos.G.Cells[4,0]:='CANT.REND.';
  frmMProduccionArticulos.G.Cells[5,0]:='ID_UNIDAD';
  frmMProduccionArticulos.G.Cells[6,0]:='UNIDAD';
  frmMProduccionArticulos.G.Cells[7,0]:='ID_REC.';
  frmMProduccionArticulos.G.Cells[8,0]:='NOMBRE RECETA';
  frmMProduccionArticulos.G.Cells[9,0]:='FECHA';
  frmMProduccionArticulos.G.Cells[10,0]:='ESTADO';
  frmMProduccionArticulos.G.Cells[11,0]:='ID_PRODUCCION';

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

procedure TfrmProduccionArticulos.chkActivarCodigoBarraClick(
  Sender: TObject);
begin
  if chkActivarCodigoBarra.Checked=True then
  begin
    grpCodigoBarra.Enabled:=True;
    lblCodigo.Enabled:=True;
    txtCodigo.Enabled:=True;
    btnEnter.Enabled:=True;
    chkIngresarCantidad.Enabled:=True;
    txtCodigo.SetFocus;
  end
  else
  begin
    grpCodigoBarra.Enabled:=False;
    lblCodigo.Enabled:=False;
    txtCodigo.Enabled:=False;
    btnEnter.Enabled:=False;
    chkIngresarCantidad.Enabled:=False;
  end;
end;

procedure TfrmProduccionArticulos.chkIngresarCantidadClick(
  Sender: TObject);
begin
    txtCodigo.SetFocus;
end;

procedure TfrmProduccionArticulos.btnEnterClick(Sender: TObject);
var
  sql:string;
  cantidad,rendimiento:string;
  I,Code:integer;
  F:extended;
  NombreArticulo:string;
begin
  //BUSCAR EL CODIGO DE BARRA
  sql:='SELECT id_articulo, nombre FROM articulo '
      +'WHERE codigo_barra_uinventario="'+Trim(txtCodigo.Text)+'"';
  PQuery(QBarra,sql,'o','Consulta código de barra');
  if QBarra.Eof then begin
        Application.MessageBox('¡Código de barra no existe!','Error',MB_ICONERROR);
        cantidad:='';
        txtCodigo.Text:='';
        txtCodigo.SetFocus;
        Exit;
  end;

  //SI ES QUE HAY QUE INGRESAR CANTIDAD AL TIRO
  if chkIngresarCantidad.Checked=True then begin
      Code:=1;
      NombreArticulo:=QBarra.FieldByName('nombre').AsString;
      while Code<>0 do begin
          cantidad:= InputBox('BackOffice', NombreArticulo+' - Ingrese cantidad : ', '');
          Val(Trim(cantidad), F, Code);

          //BOTON ESCAPE
          if cantidad='' then begin
              Code:=0;
              txtCodigo.Text:='';
              txtCodigo.SetFocus;
              Exit;
          end;

          //VALIDAR CANTIDAD
          if Code <> 0 then
              MessageDlg('¡Ingrese una cantidad válida!',mtError, [mbOk], 0);
      end;

      code:=1;
      while Code<>0 do begin
          rendimiento:= InputBox('BackOffice', NombreArticulo+' - Ingrese % rendimiento : ', '');
          Val(Trim(cantidad), F, Code);

          //BOTON ESCAPE
          if rendimiento='' then begin
              Code:=0;
              txtCodigo.Text:='';
              txtCodigo.SetFocus;
              Exit;
          end;

          //VALIDAR CANTIDAD
          if Code <> 0 then
              MessageDlg('¡Ingrese un % de rendimiento valido!',mtError, [mbOk], 0);
      end;
  end;

  QArticulos.Filter:='';
  QArticulos.Filtered:=False;
  EPatron.Text:=QBarra.FieldByName('nombre').AsString;
  QArticulos.Active:=False;
  QArticulos.Active:=True;
  //grpArticulos.Visible:=True;
  //grpArticulos.BringToFront;
  GArticulos.OnDblClick(Sender);


  if cantidad<>'' then begin
    G.Cells[7,G.Row]:=Trim(Cantidad);
    G.Cells[12,G.Row]:=Trim(rendimiento);
  end
  else begin
    G.Cells[7,G.Row]:='1';
    G.Cells[12,G.Row]:='100';
  end;

  if G.Row = 1 then begin
      SendKeys('{TAB}', false);
      SendKeys('{TAB}', false);
      //SendKeys('{TAB}', false);
  end
  else
      SendKeys('{TAB}', false);

  G.SetFocus;
  txtCodigo.Text:='';


  
end;

procedure TfrmProduccionArticulos.txtCodigoKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Ord(Key)=13 then
    btnEnterClick(Sender);

end;

end.
