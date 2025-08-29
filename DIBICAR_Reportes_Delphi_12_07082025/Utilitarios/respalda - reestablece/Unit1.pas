unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, backup;

type
  TForm1 = class(TForm)
    Button1: TButton;
    Button2: TButton;
    OpenDialog1: TOpenDialog;
    Button3: TButton;
    OpenDialog2: TOpenDialog;
    BackupFile1: TBackupFile;
    ListBox1: TListBox;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure BackupFile1Error(Sender: TObject; const Error: Integer;
      ErrString: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.DFM}

procedure TForm1.Button1Click(Sender: TObject);
begin
OpenDialog2.Execute;
ListBox1.Items:=OpenDialog2.Files;
BackupFile1.Backup(OpenDialog2.Files,'c:\respaldo\hola.bck');
ShowMessage('Proceso Exitoso');
end;

procedure TForm1.Button2Click(Sender: TObject);
var
path:string;
begin
OpenDialog1.Execute;
ListBox1.Items:=OpenDialog1.Files;
path:=InputBox('Ingrese Path Destino', '', 'c:\respaldo\');
BackupFile1.Restore(ListBox1.Items.Strings[0],path);
ShowMessage('Proceso Finalizado');
end;

procedure TForm1.Button3Click(Sender: TObject);
begin
Close;
end;

procedure TForm1.BackupFile1Error(Sender: TObject; const Error: Integer;
  ErrString: String);
begin
ShowMessage('Hubo un ERROR!!!!');
end;

end.
