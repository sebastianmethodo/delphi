unit UFrmEditCentroIngreso;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, shared, Db, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TfrmEditCentroIngreso = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Codigo: TEdit;
    Nombre: TEdit;
    Button1: TcxButton;
    Button2: TcxButton;
    Label3: TLabel;
    Caja_asociada: TComboBox;
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmEditCentroIngreso: TfrmEditCentroIngreso;

implementation

uses UFrmMCentroIngreso, DmBD;

{$R *.DFM}

procedure TfrmEditCentroIngreso.Button2Click(Sender: TObject);
begin
  close;
end;

procedure TfrmEditCentroIngreso.Button1Click(Sender: TObject);
var s:string;
begin
  if trim(nombre.Text) = '' then begin
      ShowMessage('Debe indicar el nombre del centro de ingreso');
      Nombre.SetFocus;
      Exit;
  end;

  s:='update centro_ingreso set nombre = '''+ nombre.Text +''',subida_cloud=0,'
        +'caja_asociada = '''+Trim(caja_asociada.Text)+''' where id_centroingreso='+ codigo.Text;
  PQueryADO(ModuloBD.qSS_qAdd,s,'e','Update de C Ingreso.');

  FrmMCentroIngreso.qSS_Q_CentrosIngreso.Close;
  FrmMCentroIngreso.qSS_Q_CentrosIngreso.Open;

  close;
end;

procedure TfrmEditCentroIngreso.FormCreate(Sender: TObject);
begin
  ModuloBD.qSS_Q3.Close;
  ModuloBD.qSS_Q3.SQL.Clear;
  ModuloBD.qSS_Q3.SQL.Add('select id_tipodocto,SUBSTRING(DOCUMENTO,8,50) as NOMBRE from tipo_docto where upper(documento) LIKE ''BOLETA%'' order by nombre');
  ModuloBD.qSS_Q3.Open;
  caja_asociada.Clear;
  While not ModuloBD.qSS_Q3.Eof do begin
      caja_asociada.Items.Add(ModuloBD.qSS_Q3.FieldByName('nombre').AsString);
      ModuloBD.qSS_Q3.Next;
  end;
end;

end.
