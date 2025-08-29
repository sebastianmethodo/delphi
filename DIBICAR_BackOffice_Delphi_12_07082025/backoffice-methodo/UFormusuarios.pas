unit UFormusuarios;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Db,  Data.Win.ADODB, shared;

type
  TFormusuarios = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Usu: TEdit;
    Pass: TEdit;
    Label3: TLabel;
    Aceptar: TButton;
    Salir: TButton;
    QLeeID_Operador: TIntegerField;
    QLeeNombre: TStringField;
    QLeeId_Perfil: TIntegerField;
    QLeeClave: TStringField;
    QLeeId_CentroIngreso: TIntegerField;
    QLeeId_sector: TIntegerField;
    QLeeHoraEntrada: TTimeField;
    QLeeHoraSalida: TTimeField;
    qSS_QLee: TADOQuery;
    procedure SalirClick(Sender: TObject);
    procedure PassExit(Sender: TObject);
    procedure AceptarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Formusuarios: TFormusuarios;

implementation

uses UFormCompra, DmBD;

{$R *.DFM}


procedure TFormusuarios.SalirClick(Sender: TObject);
begin
     formcompra.Salir.Text:='s';
     usu.Clear;
     pass.Clear;
     modalresult:=1;


end;

procedure TFormusuarios.PassExit(Sender: TObject);
begin
     qSS_qlee.sql.Clear;
     qSS_qlee.sql.Add('Select * from operador where clave='''
     + pass.Text +'''');
     qSS_qlee.open;
     if qSS_qlee.RecordCount = 0 then
     begin
          showmessage('Usuario no existe');
          Exit;
     end;
     Usu.Text:=qleeNombre.AsString;
end;

procedure TFormusuarios.AceptarClick(Sender: TObject);
begin
     if usu.Text ='' then
     begin
          showmessage('Usuario no existe');
          exit;
     end;
     qSS_qlee.sql.Clear;
     qSS_qlee.sql.Add('Select * from operador where clave='''
     + pass.Text +'''');
     qSS_qlee.open;
     if qSS_qlee.RecordCount = 0 then
     begin
          Exit;
     end;
     usu.Clear;
     pass.Clear;
     Modalresult:=1;
     qSS_QLee.close;
     ModuloBD.qSS_QInserta.close;

end;

end.
