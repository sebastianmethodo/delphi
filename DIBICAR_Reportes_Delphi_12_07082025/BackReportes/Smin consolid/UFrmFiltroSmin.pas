unit UFrmFiltroSmin;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db, UFrmRptSmin, ExtCtrls, DBCtrls, Calendar,
  Mask, ComCtrls,shared, Data.Win.ADODB, QuickRpt;

type
  TFrmFiltroSmin = class(TForm)
    Button1: TButton;
    Panel1: TPanel;
    Button2: TButton;
    Label3: TLabel;
    Panel4: TPanel;
    Label6: TLabel;
    chkarticulo: TCheckBox;
    CheckBox4: TCheckBox;
    Panel2: TPanel;
    CheckBox2: TCheckBox;
    grupoart: TDBLookupComboBox;
    DataSource2: TDataSource;
    Label1: TLabel;
    GroupBox1: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    Hola: TButton;
    cbarticulo: TDBLookupComboBox;
    Dart: TDataSource;
    Panel3: TPanel;
    chk_activos: TCheckBox;
    Garticulo: TADOTable;
    Qart: TADOQuery;
    GarticuloID_GRUPO: TIntegerField;
    GarticuloNOMBRE: TWideStringField;
    Qartid_articulo: TAutoIncField;
    Qartnombre: TWideStringField;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure chkarticuloClick(Sender: TObject);
    procedure checkbox4Click(Sender: TObject);
    procedure CheckBox2Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure CheckBox4MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox2MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure chkarticuloMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure HolaClick(Sender: TObject);
    procedure chk_activosClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroSmin: TFrmFiltroSmin;
  d:integer;
implementation

uses DmBD,UFrmFirma;


{$R *.DFM}

procedure TFrmFiltroSmin.Button1Click(Sender: TObject);
var
s,flart,florder,check1,check2,filtroActivo: string;
begin
check1:='';
{ TODO : StockMin.- modificar subselect }
check2:='';
flart:='';
if (chkarticulo.checked=true) then begin//articulo PARTICULAR
   if cbarticulo.text = '' then begin
       ShowMessage('Debe seleccionar el nombre del artículo');
       Exit;
   end;
    s:='select id_articulo from articulo where nombre='''+ cbarticulo.text+'''';
    PQueryADO(ModuloBD.qSS3,s,'o','TomaInventario:seleccionando el articulo');
    flart:=' and a.id_articulo='+ModuloBD.qSS3.fieldbyname('id_articulo').asstring;
end;
if (checkbox2.checked=true) then begin
   if grupoart.Text = '' then begin
       ShowMessage('Debe seleccionar el nombre del artículo');
       Exit;
   end;
   check1:=' and id_grupo='+inttostr(garticuloid_grupo.value);
end;
if radiobutton1.Checked=true then
  begin
  florder:=' order by a.id_articulo';
  end;
if radiobutton2.Checked=true then
  begin
  florder:=' order by a.nombre';
  end;


  If chk_activos.Checked then
    filtroActivo:=''
  else
    filtroActivo:=' and a.activo=1 ';

  //LIMPIO LA TABLA DEL REPORTE
  s:='delete from RPTSTOCKMINIMO';
  ModuloBD.Q2.Close;
  ModuloBD.Q2.SQL.Clear;
  ModuloBD.Q2.SQL.Add(s);
  ModuloBD.Q2.ExecSQL;

  s:='select a.id_articulo,a.nombre,a.smin,a.smax,sum(s.cantidad) as ''cant_total'' ,a.descripcion,a.id_grupo'
     +' from stock_bodega s, articulo a, bodega b'
     +' where a.id_articulo=s.id_articulo and b.merma <> 1 and s.id_bodega=b.id_bodega '
     + flart +' '
     + check1+' '
     + filtroActivo
     +' group by a.id_articulo,a.id_grupo,a.nombre,a.smin,a.smax,a.descripcion '
     + florder;
  ModuloBD.Q1.Close;
  ModuloBD.Q1.SQL.Clear;
  ModuloBD.Q1.SQL.Add(s);
  ModuloBD.Q1.Open;
  while not ModuloBD.Q1.Eof do begin
       s:='INSERT INTO rptstockminimo (id_articulo, nombre, smin, smax, cantidad, '
           +'descripcion, id_grupo) values ('
           +ModuloBD.Q1.FieldByName('id_articulo').AsString+','
           +''''+ModuloBD.Q1.FieldByName('nombre').AsString+''','
           +ModuloBD.Q1.FieldByName('smin').AsString+','
           +ModuloBD.Q1.FieldByName('smax').AsString+','
           +ModuloBD.Q1.FieldByName('cant_total').AsString+','
           +''''+ModuloBD.Q1.FieldByName('descripcion').AsString+''','
           +ModuloBD.Q1.FieldByName('id_grupo').AsString+')';
       ModuloBD.Q2.Close;
       ModuloBD.Q2.SQL.Clear;
       ModuloBD.Q2.SQL.Add(s);
       ModuloBD.Q2.ExecSQL;

       ModuloBD.Q1.Next;
  end;

  FrmRptStockMin.ADOQuery1.SQL.Clear;
  FrmRptStockMin.ADOQuery1.SQL.Add('select * from rptstockminimo where cantidad < smin');
  FrmRptStockMin.ADOQuery1.Open;
  FrmRptStockMin.ADOTable1.Open;

  if FrmRptStockMin.ADOQuery1.eof then
      showmessage('No hay Datos Disponibles!!!')
  else

//      qrc_ProdBajoSt.Preview;

     FrmRptStockmin.quickrep1.preview;

  FrmRptStockMin.ADOQuery1.close;
  FrmRptStockMin.ADOTable1.close;
end;

 procedure TFrmFiltroSmin.Button2Click(Sender: TObject);
begin
close;
end;

procedure TFrmFiltroSmin.chkarticuloClick(Sender: TObject);
begin
if d=0 then begin
if chkarticulo.checked=true then
   cbarticulo.Enabled:=true else cbarticulo.Enabled:=false;
checkbox4.checked:=false;
end;
end;

procedure TFrmFiltroSmin.checkbox4Click(Sender: TObject);
begin
if d=4 then begin
cbarticulo.Enabled:=false;
grupoart.enabled:=false;
chkarticulo.checked:=false;
checkbox2.checked:=false;
end;
end;



procedure TFrmFiltroSmin.CheckBox2Click(Sender: TObject);
begin
if d=0 then begin
if checkbox2.checked=true then
   grupoart.Enabled:=true else grupoart.Enabled:=false;
checkbox4.checked:=false;
end;
end;

procedure TFrmFiltroSmin.FormActivate(Sender: TObject);
begin
d:=4;
Garticulo.open;

end;

procedure TFrmFiltroSmin.CheckBox4MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=4;
end;

procedure TFrmFiltroSmin.CheckBox2MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroSmin.chkarticuloMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroSmin.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
Garticulo.close;
end;


procedure TFrmFiltroSmin.HolaClick(Sender: TObject);
begin
Application.HelpJump('stock');
end;

procedure TFrmFiltroSmin.chk_activosClick(Sender: TObject);
begin
  if chk_activos.Checked then begin
    Qart.Close;
    Qart.sql.clear;
    Qart.sql.add('select id_articulo,nombre from articulo order by nombre');
    Qart.Open;
  end else begin
    Qart.Close;
    Qart.sql.clear;
    Qart.sql.add('select id_articulo,nombre from articulo where activo=1 order by nombre');
    Qart.Open;
  end;
end;

end.
