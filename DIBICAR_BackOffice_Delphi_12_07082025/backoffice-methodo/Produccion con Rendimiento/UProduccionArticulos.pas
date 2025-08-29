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
    Label1: TLabel;
    BitBtn1: TBitBtn;
    Q2: TQuery;
    BtImprime: TBitBtn;
    procedure NuevoClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure txtBuscarChange(Sender: TObject);
    procedure txtBuscarExit(Sender: TObject);
    procedure txtBuscarKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn1Click(Sender: TObject);
    procedure GDblClick(Sender: TObject);
    procedure BtImprimeClick(Sender: TObject);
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

implementation

uses Unit1, UEditarProduccion, Main, uClaveEditarDocumento, DmBD,
  UFrmRendimiento, UFrmAccion, UFrmRptRendimiento;

{$R *.DFM}
//*****************************************************************************//
procedure TfrmMProduccionArticulos.NuevoClick(Sender: TObject);
begin
  Application.CreateForm(TFrmProduccionArticulos, FrmProduccionArticulos);
  FrmProduccionArticulos.ShowModal;
  FrmProduccionArticulos.Destroy;
end;
//*****************************************************************************//
procedure TfrmMProduccionArticulos.FormActivate(Sender: TObject);
var
  sql:string;
  id_mov:string;
begin

  sql:='select P.id_mov, DP.id_articulo, A.nombre, DP.cantidad, D.cantidad_ajustar as "RENDIMIENTO", '
        +'CU.id_unid_inventario, U.nombre, DP.id_receta, R.nombre as Nombre_Receta '
        +'from produccion P, '
        +'detalle_produccion DP, '
        +'articulo A, '
        +'conversion_unid CU, '
        +'unidad U, '
        +'receta R '
        +'left join rendimiento D on DP.id_articulo = D.id_articulo and P.id_produccion = D.id_produccion '
        +'where P.id_produccion = DP.id_produccion and DP.movimiento = 1 and DP.id_articulo = A.id_articulo '
        +'and DP.id_articulo = CU.id_articulo and CU.id_unid_inventario = U.id_unidad and DP.id_receta = R.id_receta '
        +'order by P.id_produccion desc ';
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

  if (PuedeEditarDocumento(mainform.login)= False) then
  begin
    PUEDE_EDITAR:=false;
    Application.CreateForm(TfrmClaveEditarDocumento,frmClaveEditarDocumento);
    frmClaveEditarDocumento.ShowModal;
    frmClaveEditarDocumento.Destroy;
  end;

  if PUEDE_EDITAR=true then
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
               +'ri.unidad '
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
               +'sri.unidad '
      +'FROM '
               +'articulo a '
      +'LEFT OUTER JOIN subreceta_ingrediente sri ON (a.id_articulo = sri.id_articulo) '
      +'INNER JOIN subreceta ON (sri.ID_SUBRECETA = subreceta.ID_SUBRECETA), '
      +'receta_ingrediente ri '
      +'WHERE '
               +'(ri.id_receta = "'+Trim(G.Cells[7,G.Row])+'") AND '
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
     sql:='select P.id_mov, DP.id_articulo, A.nombre, DP.cantidad, D.cantidad_ajustar as "RENDIMIENTO", '
          +'CU.id_unid_inventario, U.nombre, DP.id_receta, R.nombre as Nombre_Receta '
          +'from produccion P, detalle_produccion DP, articulo A, conversion_unid CU, unidad U, receta R '
          +'left join rendimiento D on DP.id_articulo = D.id_articulo and P.id_produccion = D.id_produccion '
          +'where P.id_produccion = DP.id_produccion and DP.movimiento = 1 and DP.id_articulo = A.id_articulo '
          +'and DP.id_articulo = CU.id_articulo and CU.id_unid_inventario = U.id_unidad and DP.id_receta = R.id_receta '
          +'order by P.id_produccion desc'
  else
     sql:='select P.id_mov, DP.id_articulo, A.nombre, DP.cantidad, D.cantidad_ajustar as "RENDIMIENTO", '
          +'CU.id_unid_inventario, U.nombre, DP.id_receta, R.nombre as Nombre_Receta '
          +'from produccion P, detalle_produccion DP, articulo A, conversion_unid CU, unidad U, receta R '
          +'left join rendimiento D on DP.id_articulo = D.id_articulo and P.id_produccion = D.id_produccion '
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
     sql:='select P.id_mov, DP.id_articulo, A.nombre, DP.cantidad, D.cantidad_ajustar as "RENDIMIENTO", '
          +'CU.id_unid_inventario, U.nombre, DP.id_receta, R.nombre as Nombre_Receta '
          +'from produccion P, detalle_produccion DP, articulo A, conversion_unid CU, unidad U, receta R '
          +'left join rendimiento D on DP.id_articulo = D.id_articulo and P.id_produccion = D.id_produccion '
          +'where P.id_produccion = DP.id_produccion and DP.movimiento = 1 and DP.id_articulo = A.id_articulo '
          +'and DP.id_articulo = CU.id_articulo and CU.id_unid_inventario = U.id_unidad and DP.id_receta = R.id_receta '
          +'order by P.id_produccion desc'
  else
     sql:='select P.id_mov, DP.id_articulo, A.nombre, DP.cantidad, D.cantidad_ajustar as "RENDIMIENTO", '
          +'CU.id_unid_inventario, U.nombre, DP.id_receta, R.nombre as Nombre_Receta '
          +'from produccion P, detalle_produccion DP, articulo A, conversion_unid CU, unidad U, receta R '
          +'left join rendimiento D on DP.id_articulo = D.id_articulo and P.id_produccion = D.id_produccion '
          +'where P.id_produccion = DP.id_produccion and DP.movimiento = 1 and DP.id_articulo = A.id_articulo '
          +'and DP.id_articulo = CU.id_articulo and CU.id_unid_inventario = U.id_unidad and DP.id_receta = R.id_receta '
          +'and A.nombre like "'+txtBuscar.text+'%" '
          +'order by P.id_produccion desc';


  PQuery(Q1,sql,'o','Consultando articulos');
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
  LlenaGrid(G, Q1, [50,50,200,70,70,-1,70,60,200],[]);
  G.Cells[0,0]:='ID_MOV';
  G.Cells[1,0]:='ID_ART.';
  G.Cells[2,0]:='NOMBRE ARTICULO';
  G.Cells[3,0]:='CANT.PROD.';
  G.Cells[4,0]:='RENDIMIENTO';
  G.Cells[5,0]:='ID_UNIDAD';
  G.Cells[6,0]:='UNIDAD';
  G.Cells[7,0]:='ID_REC.';
  G.Cells[8,0]:='NOMBRE RECETA';
end;
//***************************************************************************//
procedure TfrmMProduccionArticulos.BitBtn1Click(Sender: TObject);
var
    s:string;
    fila:TStringList;
    i:integer;
begin

    s:='select o.nombre, o.id_operador from operador o, perfil_privilegio pp '
       +'where o.id_perfil=pp.id_perfil and upper(o.login)=upper("'+mainform.login
       +'") and pp.id_privilegio=162'; //PERFIL DE RENDIMIENTO
    Q2.Close;
    Q2.SQL.Clear;
    Q2.SQL.Add(s);
    Q2.Open;

    if Q2.FieldByName('id_operador').AsString = '' then begin
         ShowMessage('Usted no tiene privilegios para realizar esta acción');
         Exit;
    end;


    if Trim(G.Cells[0,G.Row]) <> '' then begin
          Application.CreateForm(TFrmRendimiento, FrmRendimiento);
          FrmRendimiento.IdOperador.Text:=Q2.FieldByName('id_operador').AsString;

          s:='select P.id_produccion, P.id_bodega, P.fecha, B.nombre '
              +'from produccion P, bodega B '
              +'where P.id_mov='+G.Cells[0,G.Row]+' and P.id_bodega=B.id_bodega';
          Q2.Close;
          Q2.SQL.Clear;
          Q2.SQL.Add(s);
          Q2.Open;

          FrmRendimiento.IdMov.Text:=G.Cells[0,G.Row];
          FrmRendimiento.Fecha.Text:=Q2.FieldByName('fecha').AsString;
          FrmRendimiento.BodegaOrigen.Text:=Q2.FieldByName('nombre').AsString;
          FrmRendimiento.IdBodega.Text:=Q2.FieldByName('id_bodega').AsString;
          FrmRendimiento.IdProduccion.Text:=Q2.FieldByName('id_produccion').AsString;
          s:='select dp.id_articulo,dp.cantidad, a.nombre, d.cantidad_ajustar '
             +'from detalle_produccion dp, articulo a '
             +'left join rendimiento d on dp.id_articulo = d.id_articulo '
             +' where dp.id_produccion='+Q2.FieldByName('id_produccion').AsString
             +' and dp.movimiento=1 and dp.id_articulo=a.id_articulo';
          Q1.Close;
          Q1.SQL.Clear;
          Q1.SQL.Add(s);
          Q1.Open;
          i:=1;
          While not Q1.Eof do begin
               if Q1.Fieldbyname('cantidad_ajustar').AsString = '' then begin
                   fila := TStringList.Create;
                   with fila do begin
                        Add(Q1.Fieldbyname('id_articulo').asstring);
                        Add(Q1.Fieldbyname('nombre').asstring);
                        Add(Format('%12.2f',[Q1.Fieldbyname('cantidad').asFloat]));
                        Add(Format('%12.2f',[Q1.Fieldbyname('cantidad').asFloat]))
                   end;
                   FrmRendimiento.Grid.Rows[i]:=fila;
                   FrmRendimiento.Grid.RowCount:=FrmRendimiento.Grid.RowCount+1;
                   fila.free;
                   i:=i+1;
               end;
               Q1.Next;
          end;
          FrmRendimiento.ShowModal;
    end;
end;

procedure TfrmMProduccionArticulos.GDblClick(Sender: TObject);
begin
    Application.CreateForm(TFrmAccion, FrmAccion);
    FrmAccion.ShowModal;

end;

procedure TfrmMProduccionArticulos.BtImprimeClick(Sender: TObject);
Var
   s:string;
begin
    ShortDateformat:='dd-mm-yyyy';

    if Trim(G.Cells[0,G.Row]) <> '' then begin
          s:='select P.id_produccion, P.id_bodega, P.fecha, B.nombre '
              +'from produccion P, bodega B '
              +'where P.id_mov='+G.Cells[0,G.Row]+' and P.id_bodega=B.id_bodega';
          Q2.Close;
          Q2.SQL.Clear;
          Q2.SQL.Add(s);
          Q2.Open;

          s:='select DP.id_produccion, DP.id_articulo,DP.cantidad, P.id_mov, P.id_bodega,'
              +'P.fecha, B.nombre as "BODEGA", A.nombre as "ARTICULO", CU.id_unid_compra, U.abrev '
              +'From detalle_produccion DP, produccion P, bodega B, articulo A, conversion_unid CU, unidad U  '
              +'where P.id_produccion = '+Q2.FieldByName('id_produccion').AsString
              +' and P.id_produccion = DP.id_produccion '
              +' and DP.movimiento = 1 and DP.id_articulo = A.id_articulo '
              +' and P.id_bodega = B.id_bodega and DP.id_articulo = CU.id_articulo '
              +' and CU.id_unid_compra=U.id_unidad';
          Application.CreateForm(TFrmRptRendimiento,FrmRptRendimiento);
          FrmRptRendimiento.Query1.Close;
          FrmRptRendimiento.Query1.SQL.Clear;
          FrmRptRendimiento.Query1.SQL.Add(s);
          FrmRptRendimiento.Query1.Open;
          FrmRptRendimiento.Fecha.Caption:=DateToStr(Date);
          FrmRptRendimiento.NumeroProduccion.Caption:=FrmRptRendimiento.Query1.FieldByName('id_mov').AsString;
          FrmRptRendimiento.FechaProd.Caption:='Fecha Producción: '+DateToStr(FrmRptRendimiento.Query1.FieldByName('fecha').AsDateTime);
          FrmRptRendimiento.RptRendimiento.Preview;
    end
    else begin
        ShowMessage('No existen producciones para imprimir la hoja de rendimiento');
        Exit;
    end;
end;

end.
