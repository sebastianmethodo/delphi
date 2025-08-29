unit UfrmeRazonesajusteBodega;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UFrmMRazonesajustebodega, ComCtrls, StdCtrls, Mask, DBCtrls, Dmbd, shared,
  uFrmMPeriodoVenta, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TfrmeRazonesajusteBodega = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Salir: TcxButton;
    Grabar: TcxButton;
    txt_nombre: TEdit;
    txt_id: TEdit;
    chkactivo: TCheckBox;
    procedure GrabarClick(Sender: TObject);
    procedure SalirClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    function Text2BD(S: String): String;
    procedure txt_nombreExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    nuevo: boolean;
  end;

var
  frmeRazonesajusteBodega: TfrmeRazonesajusteBodega;

implementation

{$R *.DFM}

procedure TfrmeRazonesajusteBodega.GrabarClick(Sender: TObject);
var
  S, id: string;
  iactivo: integer;
begin

  if Trim(txt_nombre.Text) = '' then
  begin
    ShowMessage('Debe indicar el nombre de la Razon');
    txt_nombre.SetFocus;
    Exit;
  end;

  if chkactivo.Checked then
    iactivo := 1
  else
    iactivo := 0;

  If nuevo then
  begin
    S := 'SELECT id FROM Razones_ajuste_bodega WHERE nombre=''' +
      Trim(txt_nombre.Text) + '''';
    PQueryADO(ModuloBD.qSS, S, 'o', 'guardando razon ajuste bodega');
    If ModuloBD.qSS.FieldByName('id').AsString <> '' then
    begin
      ShowMessage('Ya existe Una Razon con el mismo nombre.');
      Exit;
    end;

    S := 'INSERT INTO Razones_ajuste_bodega (NOMBRE, Activo, SUBIDA_CLOUD) VALUES ('
      + '''' + Trim(txt_nombre.Text) + ''',' + inttostr(iactivo) + ',' + '0' + ')';
    PQueryADO(ModuloBD.qSS, S, 'e', 'guardando periodo venta');
  end
  else
  begin
    S := ' UPDATE Razones_aJuste_bodega Set ' + ' NOMBRE=''' +
      Trim(txt_nombre.Text) + ''',' + ' Activo='+inttostr(iactivo)+',SUBIDA_CLOUD=0 WHERE id=' +
      txt_id.Text;
    PQueryADO(ModuloBD.qSS, S, 'e', 'guardando razones');
  end;
  FrmMRazonesajustebodega.QryRebajesImpre.Close;
  FrmMRazonesajustebodega.QryRebajesImpre.open;
  Close;
end;

procedure TfrmeRazonesajusteBodega.SalirClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmeRazonesajusteBodega.FormActivate(Sender: TObject);
begin
  txt_nombre.SetFocus;
end;

function TfrmeRazonesajusteBodega.Text2BD(S: String): String;
var
  I, Largo: integer;
  M: Char;
  Palabra: String;
begin
  Palabra := '';
  I := 1;
  Largo := Length(S);
  while (I <= Largo) do
  begin
    M := S[I];
    if ((((Ord(M) >= 33) and (Ord(M) <= 41) and (Ord(M) <> 37)) or
      ((Ord(M) >= 58) and (Ord(M) <= 64))) or
      (((Ord(M) >= 91) and (Ord(M) <= 96)) or ((M = '¿') or (M = '¡'))) or
      (((Ord(M) >= 123) and (Ord(M) <= 163)) or ((Ord(M) >= 166) and
      (Ord(M) <= 208)))) or
      ((((Ord(M) >= 210) and (Ord(M) <= 240)) or ((Ord(M) >= 242) and
      (Ord(M) <= 254)))) then
    begin
      Palabra := M + Palabra;
      Delete(S, I, 1); // Borra del String S, la Posicion I un caracter
      Dec(Largo); // Disminuye el Tamaño(Cifra) del String S
    end
    else
      Inc(I);
  end;

  Text2BD := S;
end;

procedure TfrmeRazonesajusteBodega.txt_nombreExit(Sender: TObject);
begin
  txt_nombre.Text := Trim(Text2BD(txt_nombre.Text));
end;

end.
