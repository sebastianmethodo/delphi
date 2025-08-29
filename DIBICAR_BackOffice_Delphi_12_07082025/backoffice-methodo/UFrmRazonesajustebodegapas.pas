unit UFrmRazonesajustebodegapas;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, Db, shared;

type
  TFrmRazonesAjustebodega = class(TForm)
    Agregar: TButton;
    Cancelar: TButton;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    cbbodega: TDBLookupComboBox;
    Label4: TLabel;
    Label5: TLabel;
    DBEdit4: TDBEdit;
    Label6: TLabel;
    DBEdit5: TDBEdit;
    Label7: TLabel;
    DBEdit6: TDBEdit;
    procedure CancelarClick(Sender: TObject);
    procedure AgregarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    function Text2BD(S: String): String;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRazonesAjustebodega: TFrmRazonesAjustebodega;

implementation

uses UFrmRebajesImpre,DmBD;
{$R *.DFM}

procedure TFrmRazonesAjustebodega.CancelarClick(Sender: TObject);
begin
  FrmRebajesImpre.QryRebajesImpre.cancel;
  close;
end;

procedure TFrmRazonesAjustebodega.AgregarClick(Sender: TObject);
begin
  FrmRebajesImpre.QryRebajesImpre.Post;
  close;
end;

procedure TFrmRazonesAjustebodega.FormActivate(Sender: TObject);
begin

  DBEdit2.SetFocus;
end;

function TFrmRazonesAjustebodega.Text2BD(S: String): String;
var
  I, Largo: Integer;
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

end.
