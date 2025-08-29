unit UFrmePeriodoVenta;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Mask, DBCtrls, Dmbd, shared, uFrmMPeriodoVenta,
  cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus,
  cxButtons;

type
  TfrmePeriodoVenta = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Salir: TcxButton;
    Grabar: TcxButton;
    hinicio: TDateTimePicker;
    hfin: TDateTimePicker;
    txt_nombre: TEdit;
    txt_id: TEdit;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    ckLun: TCheckBox;
    ckMar: TCheckBox;
    ckMie: TCheckBox;
    ckJue: TCheckBox;
    ckSab: TCheckBox;
    ckVie: TCheckBox;
    ckDom: TCheckBox;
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
  frmePeriodoVenta: TfrmePeriodoVenta;

implementation

{$R *.DFM}

procedure TfrmePeriodoVenta.GrabarClick(Sender: TObject);
var
  S, id: string;
  lun, mar, mie, jue, vie, sab, dom: integer;
begin

   if Trim(txt_nombre.Text) = '' then begin

      ShowMessage('Debe indicar el nombre del periodo de venta');
      txt_nombre.SetFocus;
      Exit;

   end;

   if   ckLun.Checked
   then lun := 1
   else lun := 0;

   if   ckMar.Checked
   then mar := 1
   else mar := 0;

   if   ckMie.Checked
   then mie := 1
   else mie := 0;

   if   ckJue.Checked
   then jue := 1
   else jue := 0;

   if   ckVie.Checked
   then vie := 1
   else vie := 0;

   if   ckSab.Checked
   then sab := 1
   else sab := 0;

   if   ckDom.Checked
   then dom := 1
   else dom := 0;

   if nuevo then begin

      S := 'SELECT id_pv FROM periodo_venta WHERE nombre=''' + Trim(txt_nombre.Text) + '''';
      PQueryADO(ModuloBD.qSS, S, 'o', 'guardando periodo venta');

      if ModuloBD.qSS.FieldByName('id_pv').AsString <> '' then begin

         ShowMessage('Ya existe un período con el mismo nombre.');
         Exit;

      end;

      S := 'INSERT INTO periodo_venta (NOMBRE, Horainicio, Horafin,lun, mar, mie, jue,vie, sab, dom) VALUES ('
         + '''' + Trim(txt_nombre.Text) + ''','
         + '''' + TimeTostr(hinicio.time) + ''','
         + QuotedStr(TimeTostr(hfin.time)) + ','
         + IntToStr(lun) + ','
         + IntToStr(mar) + ','
         + IntToStr(mie) + ','
         + IntToStr(jue) + ','
         + IntToStr(vie) + ','
         + IntToStr(sab) + ','
         + IntToStr(dom) + ')';
      PQueryADO(ModuloBD.qSS, S, 'e', 'guardando periodo venta');

   end
   else begin

      S := 'UPDATE periodo_venta Set NOMBRE=''' + Trim(txt_nombre.Text) + ''','
         + 'Horainicio=''' + TimeTostr(hinicio.time) + ''','
         + 'Horafin=''' + TimeTostr(hfin.time) + ''','
         + 'lun=' + IntToStr(lun) + ','
         + 'mar=' + IntToStr(mar) + ','
         + 'mie=' + IntToStr(mie) + ','
         + 'jue=' + IntToStr(jue) + ','
         + 'vie=' + IntToStr(vie) + ','
         + 'sab=' + IntToStr(sab) + ','
         + 'dom=' + IntToStr(dom) + ','
         + 'subida_cloud=0 '
         + ' WHERE id_pv=' + txt_id.Text;
      PQueryADO(ModuloBD.qSS, S, 'e', 'guardando periodo venta');

   end;

   FrmMPeriodoVenta.qSS_Q1.Close;
   FrmMPeriodoVenta.qSS_Q1.open;

   Close;

end;

procedure TfrmePeriodoVenta.SalirClick(Sender: TObject);
begin

  Close;

end;

procedure TfrmePeriodoVenta.FormActivate(Sender: TObject);
begin

  txt_nombre.SetFocus;

end;

function TfrmePeriodoVenta.Text2BD(S: String): String;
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

procedure TfrmePeriodoVenta.txt_nombreExit(Sender: TObject);
begin
  txt_nombre.Text := Trim(Text2BD(txt_nombre.Text));
end;

end.
