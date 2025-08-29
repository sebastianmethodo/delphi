unit UFrmSelecPrivilegio;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, CheckLst, DBCtrls;

type
  TFrmSelecPrivilegio = class(TForm)
    Lista: TCheckListBox;
    BAcepta: TButton;
    BCancela: TButton;
    Gp: TGroupBox;
    Dato: TLabel;
    BAll: TButton;
    BUnAll: TButton;
    DBImage1: TDBImage;
    procedure BCancelaClick(Sender: TObject);
    procedure ListaClickCheck(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure BAllClick(Sender: TObject);
    procedure BUnAllClick(Sender: TObject);
    procedure BAceptaClick(Sender: TObject);
  private
    { Private declarations }
  public
    Contador: Integer;
    { Public declarations }
  end;

var
  FrmSelecPrivilegio: TFrmSelecPrivilegio;

implementation

uses UFrmEPerfil;

{$R *.DFM}

procedure TFrmSelecPrivilegio.BCancelaClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmSelecPrivilegio.ListaClickCheck(Sender: TObject);
begin
  if Lista.Checked[Lista.ItemIndex] then
  begin
    Inc(Contador);
    Dato.Caption := IntToStr(Contador) + ' de ' + IntToStr(FrmEPerfil.Con);
  end
  else
  begin
    Dec(Contador);
    Dato.Caption := IntToStr(Contador) + ' de ' + IntToStr(FrmEPerfil.Con);
  end
end;

procedure TFrmSelecPrivilegio.FormActivate(Sender: TObject);
begin
  Contador := FrmEPerfil.Con1;
end;

procedure TFrmSelecPrivilegio.BAllClick(Sender: TObject);
var
  i: Integer;
begin
  for i := 0 to Lista.Items.Count - 1 do
    Lista.Checked[i] := True;
  Contador := FrmEPerfil.Con;
  Dato.Caption := IntToStr(Contador) + ' de ' + IntToStr(FrmEPerfil.Con);
end;

procedure TFrmSelecPrivilegio.BUnAllClick(Sender: TObject);
var
  i: Integer;
begin
  for i := 0 to Lista.Items.Count - 1 do
    Lista.Checked[i] := False;
  Contador := 0;
  Dato.Caption := '0' + ' de ' + IntToStr(FrmEPerfil.Con);
end;

procedure TFrmSelecPrivilegio.BAceptaClick(Sender: TObject);
begin
  if FrmEPerfil.CH.Items.Strings[0] = 'PDV' then
  begin
    if Contador = 0 then
    begin
      FrmEPerfil.CH.State[FrmEPerfil.CH.ItemIndex] := cbUnChecked;
      FrmEPerfil.Con1 := Contador;
    end
    else if Contador < FrmEPerfil.Con then
    begin
      FrmEPerfil.CH.State[FrmEPerfil.CH.ItemIndex] := cbGrayed;
      FrmEPerfil.Con1 := Contador;
    end
    else if Contador = FrmEPerfil.Con then
    begin
      FrmEPerfil.CH.State[FrmEPerfil.CH.ItemIndex] := cbChecked;
      FrmEPerfil.Con1 := Contador;
    end
  end
  else
  // if (FrmEPerfil.Modulo.Rows[FrmEPerfil.Modulo.Row].Strings[0]='BackOffice') or (FrmEPerfil.Modulo.Rows[FrmEPerfil.Modulo.Row].Strings[0]='BackClientes') then
  begin
    if Contador = 0 then
    begin
      FrmEPerfil.CH.State[FrmEPerfil.CH.ItemIndex] := cbUnChecked;
      FrmEPerfil.Con1 := Contador;
    end
    else if Contador < FrmEPerfil.Con then
    begin
      FrmEPerfil.CH.State[FrmEPerfil.CH.ItemIndex] := cbGrayed;
      FrmEPerfil.Con1 := Contador;
    end
    else if Contador = FrmEPerfil.Con then
    begin
      FrmEPerfil.CH.State[FrmEPerfil.CH.ItemIndex] := cbChecked;
      FrmEPerfil.Con1 := Contador;
    end
  end;
  Close;
end;

end.
