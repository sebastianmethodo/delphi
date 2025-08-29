unit UProduccionArticulos;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Buttons, ExtCtrls, StdCtrls, Grids, Aligrid,Shared, Db, DBTables,ufrmutilitarios;

type
  TfrmMProduccionArticulos = class(TForm)
    Panel1: TPanel;
    Editar: TBitBtn;
    Nuevo: TBitBtn;
    Borrar: TBitBtn;
    BtnSalir: TBitBtn;
    GroupBox1: TGroupBox;
    G: TStringAlignGrid;
    Q1: TQuery;
    txtBuscar: TEdit;
    QStockRecetas: TQuery;
    procedure NuevoClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure txtBuscarChange(Sender: TObject);
    procedure txtBuscarExit(Sender: TObject);
    procedure txtBuscarKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BtnSalirClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure LlenaGrid(grilla:TStringAlignGrid; Query:TQuery;  medidas:array of integer; cols_derecha: array of integer);
    procedure ValoresGrilla;
    procedure ConsultaSQL;
  end;

var
  frmMProduccionArticulos: TfrmMProduccionArticulos;
  CierraVentana:Boolean;

implementation

uses Unit1, UEditarProduccion, Main, uClaveEditarDocumento, DmBD;

{$R *.DFM}
//*****************************************************************************//
procedure TfrmMProduccionArticulos.NuevoClick(Sender: TObject);
begin
  Application.CreateForm(TFrmProduccionArticulos, FrmProduccionArticulos);
  FrmProduccionArticulos.Txt_EstadoProd.Text:='NUEVA';
  FrmProduccionArticulos.ShowModal;
  FrmProduccionArticulos.Destroy;
end;
//*****************************************************************************//
procedure TfrmMProduccionArticulos.FormActivate(Sender: TObject);
var
  sql:string;
  id_mov:string;
begin
  CierraVentana:=False;
  
  sql:='select P.id_mov, DP.id_articulo, A.nombre, DP.rendimiento, DP.cantidad, CU.id_unid_inventario,'
      +' U.nombre, DP.id_receta, R.nombre as Nombre_Receta, P.fecha, if (P.estado = 0, "Pendiente", '
      +' "Cerrada") as estado_prod, P.id_produccion '
      +' from produccion P,'
      +' detalle_produccion DP,'
      +' articulo A,'
      +' conversion_unid CU,'
      +' unidad U,'
      +' receta R'
      +' where P.id_produccion = DP.id_produccion and DP.movimiento = 1 and DP.id_articulo = A.id_articulo'
      +' and DP.id_articulo = CU.id_articulo and CU.id_unid_inventario = U.id_unidad and DP.id_receta = R.id_receta'
      +' order by P.id_produccion desc';
  PQuery(Q1,sql,'o','Consultando articulos');
  ValoresGrilla;

end;
//******************************************************************************************************//
procedure TfrmMProduccionArticulos.LlenaGrid(grilla:TStringAlignGrid; Query:TQuery;  medidas:array of integer; cols_derecha: array of integer);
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
  for i:=0 to high(medidas) do begin
    grilla.ColWidths[i]:=medidas[i];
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
//***************************************************************************//
procedure TfrmMProduccionArticulos.EditarClick(Sender: TObject);
begin

  //Exit; //No se podra editar, ya que con el rendimiento, se ajusta la receta a un total correcto


  if (PuedeEditarDocumento(mainform.login)= False) then
  begin
    PUEDE_EDITAR:=false;
    Application.CreateForm(TfrmClaveEditarDocumento,frmClaveEditarDocumento);
    frmClaveEditarDocumento.ShowModal;
    frmClaveEditarDocumento.Destroy;
  end;

  if PUEDE_EDITAR then begin
      if G.Cells[1,G.Row] = '' then begin
         Showmessage('No hay Producción de Artículos para CONFIRMAR');
         exit;
      end;

      if G.Cells[10,G.Row] = 'Cerrada' then begin
         Showmessage('Sólo se pueden CONFIRMAR las producciones PENDIENTES.');
         exit;
      end;

      Application.CreateForm(TFrmProduccionArticulos, FrmProduccionArticulos);
      FrmProduccionArticulos.Txt_EstadoProd.Text:='CONFIRMAR';
      FrmProduccionArticulos.Txt_IdProduccion.Text:=G.Cells[11,G.Row];
      FrmProduccionArticulos.ShowModal;
      FrmProduccionArticulos.Destroy;
  end;

  {if PUEDE_EDITAR=true then
  begin
    Application.CreateForm(TFrmEditarProduccion, FrmEditarProduccion);
    //COLOCAR DATOS DE LA GRILLA EN EL FORM
    if G.Cells[0,G.Row] = '' then begin
       Showmessage('No hay Producción de Artículos que EDitar');
       exit;
    end;

    FrmEditarProduccion.txt0.Text:=G.Cells[0,G.Row];
    FrmEditarProduccion.txt1.Text:=G.Cells[1,G.Row];
    FrmEditarProduccion.txt2.Text:=G.Cells[2,G.Row];
    FrmEditarProduccion.txtCantidad.Text:=G.Cells[3,G.Row];  //VALOR QUE ES MODIFICABLE
    FrmEditarProduccion.txtIDUnidad.Text:=G.Cells[5,G.Row];
    FrmEditarProduccion.lblUnidad.Caption:=G.Cells[6,G.Row];
    FrmEditarProduccion.txt4.Text:=G.Cells[7,G.Row];
    FrmEditarProduccion.txt5.Text:=G.Cells[8,G.Row];

    //MOSTRAR LA RECETA
    //*****************
    ConsultaSQL;
    LlenaGrid(frmEditarProduccion.GA, QStockRecetas, [50,50,180,70,50],[]);
    frmEditarProduccion.GA.Cells[0,0]:='Tipo';
    frmEditarProduccion.GA.Cells[1,0]:='Id';
    frmEditarProduccion.GA.Cells[2,0]:='Nombre';
    frmEditarProduccion.GA.Cells[3,0]:='Cantidad';
    frmEditarProduccion.GA.Cells[4,0]:='Unidad';
    //*****************

    FrmEditarProduccion.ShowModal;
    FrmEditarProduccion.Destroy;
  end;
  }
end;
//***************************************************************************//
procedure TfrmMProduccionArticulos.ConsultaSQL;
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
               +'ri.id_receta="'+Trim(G.Cells[7,G.Row])+'" '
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
               +'(ri.id_receta = "'+Trim(G.Cells[6,G.Row])+'") AND '
               +'(ri.id_subreceta = sri.id_subreceta) ';

  PQuery(QStockRecetas,sql,'o','Consulta recetas y subrecetas');
end;
//****************************************************************************//
procedure TfrmMProduccionArticulos.txtBuscarChange(Sender: TObject);
Var
  sql:string;
begin
  //Q1.Filtered:=true;
  //Q1.Filter:='nombrearticulo='+#39+txtBuscar.text+'*'+#39;

  if trim(txtBuscar.text) = '' then
     sql:=' select P.id_mov, DP.id_articulo, A.nombre, DP.rendimiento, DP.cantidad, CU.id_unid_inventario, '
          +'U.nombre, DP.id_receta, R.nombre as Nombre_Receta, P.fecha, if (P.estado = 0, "Pendiente",'
          +'"Cerrada") as estado_prod, P.id_produccion '
          +'from produccion P, detalle_produccion DP, articulo A, conversion_unid CU, unidad U, receta R '
          +'where P.id_produccion = DP.id_produccion and DP.movimiento = 1 and DP.id_articulo = A.id_articulo '
          +'and DP.id_articulo = CU.id_articulo and CU.id_unid_inventario = U.id_unidad and DP.id_receta = R.id_receta '
          +'order by P.id_produccion desc'
  else
     sql:=' select P.id_mov, DP.id_articulo, A.nombre, DP.rendimiento, DP.cantidad, CU.id_unid_inventario, '
          +'U.nombre, DP.id_receta, R.nombre as Nombre_Receta, P.fecha, if (P.estado = 0, "Pendiente",'
          +'"Cerrada") as estado_prod, P.id_produccion '
          +'from produccion P, detalle_produccion DP, articulo A, conversion_unid CU, unidad U, receta R '
          +'where P.id_produccion = DP.id_produccion and DP.movimiento = 1 and DP.id_articulo = A.id_articulo '
          +'and DP.id_articulo = CU.id_articulo and CU.id_unid_inventario = U.id_unidad and DP.id_receta = R.id_receta '
          +'and A.nombre like "'+txtBuscar.text+'%" '
          +'order by P.id_produccion desc';


  PQuery(Q1,sql,'o','Consultando articulos');
  ValoresGrilla;
end;
//***************************************************************************//
procedure TfrmMProduccionArticulos.txtBuscarExit(Sender: TObject);
Var
   sql:string;
begin
  if trim(txtBuscar.text) = '' then
     sql:=' select P.id_mov, DP.id_articulo, A.nombre, DP.rendimiento, DP.cantidad, CU.id_unid_inventario,'
          +'U.nombre, DP.id_receta, R.nombre as Nombre_Receta, P.fecha, if (P.estado = 0, "Pendiente", '
          +'"Cerrada") as estado_prod, P.id_produccion '
          +'from produccion P, detalle_produccion DP, articulo A, conversion_unid CU, unidad U, receta R '
          +'where P.id_produccion = DP.id_produccion and DP.movimiento = 1 and DP.id_articulo = A.id_articulo '
          +'and DP.id_articulo = CU.id_articulo and CU.id_unid_inventario = U.id_unidad and DP.id_receta = R.id_receta '
          +'order by P.id_produccion desc'
  else
     sql:=' select P.id_mov, DP.id_articulo, A.nombre, DP.rendimiento, DP.cantidad, CU.id_unid_inventario,'
          +'U.nombre, DP.id_receta, R.nombre as Nombre_Receta, P.fecha, if (P.estado = 0, "Pendiente", '
          +'"Cerrada") as estado_prod, P.id_produccion '
          +'from produccion P, detalle_produccion DP, articulo A, conversion_unid CU, unidad U, receta R '
          +'where P.id_produccion = DP.id_produccion and DP.movimiento = 1 and DP.id_articulo = A.id_articulo '
          +'and DP.id_articulo = CU.id_articulo and CU.id_unid_inventario = U.id_unidad and DP.id_receta = R.id_receta '
          +'and A.nombre like "'+txtBuscar.text+'%" '
          +'order by P.id_produccion desc';


  PQuery(Q1,sql,'o','Consultando articulos');
  if Q1.RecordCount <> 0 then
      ValoresGrilla;
end;
//***************************************************************************//
procedure TfrmMProduccionArticulos.txtBuscarKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
     G.SetFocus;

  ValoresGrilla;   
end;
//***************************************************************************//
procedure TfrmMProduccionArticulos.ValoresGrilla;
begin
  LlenaGrid(G, Q1, [-1,50,200,100,-1,-1,60,-1,170,80,80,-1],[]);
  G.Cells[0,0]:='ID_MOV';
  G.Cells[1,0]:='ID_ART.';
  G.Cells[2,0]:='NOMBRE ARTICULO';
  G.Cells[3,0]:='CANT.PRODUC';
  G.Cells[4,0]:='CANT.REND.';
  G.Cells[5,0]:='ID_UNIDAD';
  G.Cells[6,0]:='UNIDAD';
  G.Cells[7,0]:='ID_REC.';
  G.Cells[8,0]:='NOMBRE RECETA';
  G.Cells[9,0]:='FECHA';
  G.Cells[10,0]:='ESTADO';
  G.Cells[11,0]:='ID_PRODUCCION';
end;
//***************************************************************************//
procedure TfrmMProduccionArticulos.BtnSalirClick(Sender: TObject);
var
    s:string;
begin
     s:='update sesiones_abiertas set campo13="0"';
     PQuery(ModuloBD.QCierraFn,s,'e','');

     s:='update conecciones set subestado2=0 where upper(nombre_pc) = "'+UpperCase(PC_NAME)+'"';
     PQuery(ModuloBD.QCierraFn,s,'e','');
          
  	 CierraVentana:=True;
end;

procedure TfrmMProduccionArticulos.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
     if (CanClose) and not(CierraVentana) then begin
         Application.Title:='METHODO S.A';
         ShowMessage('Favor, cierre la ventana de Producción de forma correcta.'+chr(13)
                      +'                               ¡¡Muchas Gracias!!');
         CanClose:=False;
     end;
end;

end.
