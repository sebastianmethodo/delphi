unit UFrmNuevoArtOC;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.Menus,
  Vcl.StdCtrls, cxButtons, Vcl.ComCtrls, cxTextEdit, cxLabel;

type
  TFrmNuevoArtOC = class(TForm)
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    txt_cantidad: TcxTextEdit;
    fecha_venc: TDateTimePicker;
    bt_aceptar: TcxButton;
    lbl_NombreArticulo: TcxLabel;
    procedure FormShow(Sender: TObject);
    procedure bt_aceptarClick(Sender: TObject);
    procedure txt_cantidadKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmNuevoArtOC: TFrmNuevoArtOC;

implementation

uses UFormArticulo1, DmBD, Shared;

{$R *.dfm}


procedure TFrmNuevoArtOC.bt_aceptarClick(Sender: TObject);
begin

   if txt_cantidad.Text = '' then begin

      ShowMessage('Debe ingresar la cantidad.');

      Exit;

   end;

   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';
   FormatSettings.DateSeparator   := '-';

   FormArticulo1.CantidadCompra := StrToFloat(txt_cantidad.Text);

   FormArticulo1.FechaVencimiento := DateToStr(fecha_venc.DateTime);

   Close;

end;

procedure TFrmNuevoArtOC.FormShow(Sender: TObject);
begin

   fecha_venc.Date := Date;

end;

procedure TFrmNuevoArtOC.txt_cantidadKeyPress(Sender: TObject; var Key: Char);
begin

   if   not(ord(Key) in [48 .. 57, 8, 46])
   then Key := chr(0);

end;

end.
