unit UFrmMClase_Producto_Cfg;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Buttons, ExtCtrls, Menus, Grids,Sndkey32, Db,
   DBGrids, UFrmclase_producto_Cfg, UFrmBclase_producto_Cfg,
   AdvObj, BaseGrid, AdvGrid, Vcl.Imaging.pngimage, DmBD, Data.Win.ADODB, shared,
  AdvUtil, cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters,
  cxButtons;

type
  TFrmMClase_Producto_Cfg = class(TForm)
    MainMenu1: TMainMenu;
    Menu1: TMenuItem;
    Nuevo1: TMenuItem;
    Editar1: TMenuItem;
    Borrar1: TMenuItem;
    N1: TMenuItem;
    Salir1: TMenuItem;
    Panel1: TPanel;
    Editar: TcxButton;
    Nuevo: TcxButton;
    Borrar: TcxButton;
    DClaseProducto: TDataSource;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    EPatron: TEdit;
    Ayuda1: TMenuItem;
    BtnSalir: TcxButton;
    RadioButton2: TRadioButton;
    RadioButton1: TRadioButton;
    GClaseProducto: TAdvStringGrid;
    Image1: TImage;
    qSS_QClaseProducto: TADOQuery;
    tSSTClaseProducto: TADOTable;

    procedure BtnSalirClick(Sender: TObject);
    procedure EPatronKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure NuevoClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure EPatronExit(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure GClaseProductoDblClick(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure Image1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }

    procedure LlenaGrid(grilla:TAdvStringGrid; Query:TADOQuery;  medidas:array of integer; cols_derecha: array of integer);

  end;

var
  FrmMClase_Producto_Cfg: TFrmMClase_Producto_Cfg;

implementation

{$R *.DFM}
//****************************************************************************//
procedure TFrmMClase_Producto_Cfg.BtnSalirClick(Sender: TObject);
begin
  Close;
end;
//****************************************************************************//
procedure TFrmMClase_Producto_Cfg.EPatronKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
    if (Key = VK_RETURN) then
        GClaseProducto.SetFocus;
end;
//****************************************************************************//
procedure TFrmMClase_Producto_Cfg.NuevoClick(Sender: TObject);
var sql:string;
begin
  Application.CreateForm(TfrmClase_Producto_Cfg,frmClase_Producto_Cfg);

  sql:='select max(id_claseproducto) as maximo from clase_producto';
  PQueryADO(ModuloBD.qSS_QMaximo,sql,'o','Consultando maximo de clase_producto');
  FrmClase_Producto_Cfg.txtCodigo.Text:=IntToStr(ModuloBD.qSS_QMaximo.FieldByName('maximo').AsInteger+1);

  //FrmClase_Producto_Cfg.Caption:='Agregar Clase Producto Configuración';
  frmClase_Producto_Cfg.ShowModal;
  frmClase_Producto_Cfg.Destroy;
end;
//****************************************************************************//
procedure TFrmMClase_Producto_Cfg.BorrarClick(Sender: TObject);
begin
  Application.CreateForm(tfrmbClase_Producto_Cfg,frmbClase_Producto_Cfg);
  frmbclase_producto_Cfg.txtCodigo.Text:=GClaseProducto.Cells[0,GClaseProducto.Row];
  frmbclase_producto_Cfg.txtNombre.Text:=GClaseProducto.Cells[1,GClaseProducto.Row];
  frmbclase_producto_Cfg.txtDescripcion.Text:=GClaseProducto.Cells[2,GClaseProducto.Row];
  frmbclase_producto_Cfg.showmodal;
  frmbclase_producto_Cfg.Destroy;
end;
//****************************************************************************//
procedure TFrmMClase_Producto_Cfg.EPatronExit(Sender: TObject);
var
   s:string;
begin
  if EPatron.Text='' then
  begin
     qSS_QClaseProducto.Filter:='';
     qSS_QClaseProducto.Filtered:=False;
     qSS_QClaseProducto.Active:=False;
     qSS_QClaseProducto.Active:=True;
  end
  else
  begin
     qSS_QClaseProducto.Filter:='Nombre='+chr(39)+Trim(Epatron.Text)+'*'+chr(39);
     qSS_QClaseProducto.Filtered:=True;
     qSS_QClaseProducto.Active:=False;
     qSS_QClaseProducto.Active:=True;
    // s:=QClaseProducto.SQL.Text;
  end;

  LlenaGrid(GClaseProducto,qSS_QClaseProducto,[50,170,-1],[2,3]);
  GClaseProducto.Cells[0,0]:='ID';
  //QClaseProducto.Filtered:=True;
end;
//****************************************************************************//
procedure TFrmMClase_Producto_Cfg.RadioButton2Click(Sender: TObject);
var sql:string;
begin
  //ORDENADO POR NOMBRE
  sql:='SELECT '
              +'id_claseproducto,nombre,descripcion '
      +'FROM '
              +'clase_producto '
      +'ORDER BY '
              +'nombre ';
  PQueryADO(qSS_QClaseProducto,sql,'o','Consultando clase de producto');
  LlenaGrid(GClaseProducto,qSS_QClaseProducto,[50,170,-1],[2,3]);
  GClaseProducto.Cells[0,0]:='ID';
end;
//****************************************************************************//
procedure TFrmMClase_Producto_Cfg.RadioButton1Click(Sender: TObject);
var sql:string;
begin
  //ORDENADO POR ID_CLASEPRODUCTO
  sql:='SELECT '
              +'id_claseproducto,nombre,descripcion '
      +'FROM '
              +'clase_producto '
      +'ORDER BY '
              +'id_claseproducto ';
  PQueryADO(qSS_QClaseProducto,sql,'o','Consultando clase de producto');
  LlenaGrid(GClaseProducto,qSS_QClaseProducto,[50,170,-1],[2,3]);
  GClaseProducto.Cells[0,0]:='ID';
end;
//****************************************************************************//
procedure TFrmMClase_Producto_Cfg.FormActivate(Sender: TObject);
begin
  LlenaGrid(GClaseProducto,qSS_QClaseProducto,[50,215,-1],[2,3]);
  GClaseProducto.Cells[0,0]:='ID';
end;
//****************************************************************************//


procedure TfrmMClase_Producto_Cfg.LlenaGrid(grilla:TAdvStringGrid; Query:TADOQuery;  medidas:array of integer; cols_derecha: array of integer);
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
    grilla.CellProperties[i,0].FontName:='fsBolds';
//    grilla.CellFont[i,0].Style:=[fsBold];
  end;
  for i:=0 to high(medidas) do begin
    grilla.ColWidths[i]:=medidas[i];
  end;
  //----

  for i := 0 to Query.FieldCount - 1 do begin
    grilla.Cells[i,0]:=uppercase(copy(Query.Fields[i].FieldName,1,1))+lowercase(copy(Query.Fields[i].FieldName,2,length(Query.Fields[i].FieldName)));
    //grilla.AlignCol[i]:=alLeft;
  end;

  for i:=0 to high(cols_derecha) do begin

  end;

  agregar:=false;
  j:=1;
  While not Query.eof do begin
    for i:=0 to query.FieldCount-1 do begin
      grilla.Cells[i,j]:=query.Fields[i].asstring;

    end;
    query.Next;
    if agregar then
      grilla.RowCount:=grilla.RowCount+1;
    j:=j+1;
    agregar:=true;
  end;
end;
//***************************************************************************//
procedure TFrmMClase_Producto_Cfg.GClaseProductoDblClick(Sender: TObject);
var
s:string;
begin
  Application.CreateForm(TfrmClase_Producto_Cfg,frmClase_Producto_Cfg);
  //FrmClase_Producto_Cfg.Caption:='Editar Clase Producto Configuración';
  FrmClase_Producto_Cfg.txtNombre.Text:= GClaseProducto.Cells[1,GClaseProducto.Row];
  FrmClase_Producto_Cfg.txtDescripcion.Text:= GClaseProducto.Cells[2,GClaseProducto.Row];
  FrmClase_Producto_Cfg.txtCodigo.Text:=GClaseProducto.Cells[0,GClaseProducto.Row];

  s:='select monitor from clase_producto where id_claseproducto='+GClaseProducto.Cells[0,GClaseProducto.Row];
   ModuloBD.qSS_QAct.Close;
   ModuloBD.qSS_QAct.SQL.Clear;
   ModuloBD.qSS_QAct.SQL.Add(s);
   ModuloBD.qSS_QAct.Open;

 if ModuloBD.qSS_QAct.FieldByName('monitor').AsString='1' then
  FrmClase_Producto_Cfg.Check_Monitor.Checked:=True
 else
  FrmClase_Producto_Cfg.Check_Monitor.Checked:=False;


  FrmClase_Producto_Cfg.ShowModal;
  FrmClase_Producto_Cfg.Destroy;
end;
procedure TFrmMClase_Producto_Cfg.Image1Click(Sender: TObject);
var
s:String;
begin
  if MessageDlg('¿DESEA SINCRONIZAR LAS CLASE DE PRODUCTO ?',mtCustom, [mbYes, mbNo], 0) = mrNo then
        begin
          exit;
       end;
  s:='Update clase_producto set subida_cloud=0';
  ModuloBD.qSS_QAct.Close;
  ModuloBD.qSS_QAct.SQL.Clear;
  ModuloBD.qSS_QAct.SQL.Add(s);
  ModuloBD.qSS_QAct.ExecSQL;

  Application.Title:='Aviso';
  ShowMessage('Actualización finalizada');
end;

//***************************************************************************//
procedure TFrmMClase_Producto_Cfg.EditarClick(Sender: TObject);
begin
  GClaseProductoDblClick(Sender);
end;
//***************************************************************************//
end.
