unit UFrmFiltroOp;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls, DBCtrls, Calendar,
  Mask, ComCtrls,UFrmRptOp;

type
  TFrmFiltroOperador = class(TForm)
    Button1: TButton;
    Panel1: TPanel;
    Panel2: TPanel;
    Button2: TButton;
    perfiles: TTable;
    DataSource1: TDataSource;
    DataSource2: TDataSource;
    perfil: TDBLookupComboBox;
    Label3: TLabel;
    Label4: TLabel;
    Panel4: TPanel;
    Label6: TLabel;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    CheckBox4: TCheckBox;
    perfilesID_Perfil: TIntegerField;
    perfilesNombre: TStringField;
    perfilesDescripcion: TStringField;
    GroupBox1: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    operador: TDBLookupComboBox;
    Hola: TButton;
    operadores: TQuery;
    operadoresid_operador: TIntegerField;
    operadoresnombre: TStringField;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure checkbox1Click(Sender: TObject);
    procedure checkbox2Click(Sender: TObject);
    procedure checkbox4Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure CheckBox4MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox2MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox3MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure HolaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroOperador: TFrmFiltroOperador;
  d:integer;
implementation

uses UFrmAyuda;

{$R *.DFM}



procedure TFrmFiltroOperador.Button1Click(Sender: TObject);
var
orden,check1,check2: string;
begin
Application.CreateForm(TFrmRptOperador,FrmRptOperador);
check1:='';
check2:='';
orden:='';
if radiobutton1.Checked=true then
            orden:=' order by o.id_operador';
if radiobutton2.Checked=true then
            orden:=' order by o.nombre';
if (checkbox1.checked=true) then
       check1:='id_perfil='+inttostr(perfilesid_perfil.value);
if (checkbox2.checked=true) then
       check2:='id_operador='+inttostr(operadoresid_operador.value);
if (checkbox4.checked=false) then
       begin
         if (not(check1='') and not(check2=''))then
         check2:=' and '+check2;
         FrmRptOperador.Query1.filter:=check1+check2;
         FrmRptOperador.Query1.Filtered:=true;
       end;
FrmRptOperador.query1.sql.Clear;
FrmRptOperador.Query1.SQL.Add('select * '+
'from operador o,perfil p, centro_ingreso c '+
'where p.id_perfil=o.id_perfil and '+
'c.id_centroingreso=o.id_centroingreso'+orden);
FrmRptOperador.Table1.Open;
       frmrptoperador.query1.open;
       if frmrptoperador.query1.EOF then
          showmessage('No hay Datos Disponibles!!!') else
          FrmRptoperador.quickrep1.preview;
       frmrptoperador.Table1.close;
end;


 procedure TFrmFiltroOperador.Button2Click(Sender: TObject);
begin
ModalResult:=1;
end;

procedure TFrmFiltroOperador.checkbox1Click(Sender: TObject);
begin
if d=0 then begin
if checkbox1.checked=true then
   perfil.Enabled:=true else perfil.Enabled:=false;
checkbox4.checked:=false;
end;
end;

procedure TFrmFiltroOperador.checkbox2Click(Sender: TObject);
begin
if d=0 then begin
if checkbox2.checked=true then
   operador.Enabled:=true else operador.Enabled:=false;
checkbox4.checked:=false;
end;
end;

procedure TFrmFiltroOperador.checkbox4Click(Sender: TObject);
begin
if d=4 then begin
perfil.Enabled:=false;
operador.Enabled:=false;
checkbox1.checked:=false;
checkbox2.checked:=false;
end;
end;

procedure TFrmFiltroOperador.FormActivate(Sender: TObject);
begin
d:=4;
perfiles.open;
operadores.open;
end;

procedure TFrmFiltroOperador.CheckBox4MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=4;
end;

procedure TFrmFiltroOperador.CheckBox1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroOperador.CheckBox2MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroOperador.CheckBox3MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;



procedure TFrmFiltroOperador.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
perfiles.close;
operadores.close;
end;


procedure TFrmFiltroOperador.HolaClick(Sender: TObject);
begin
//Application.HelpJump('reporte_operadores');
  Application.CreateForm(TFrmAyuda,FrmAyuda);
  FrmAyuda.ShowModal;
  FrmAyuda.Destroy;
end;

end.
