unit UFrmAcepta;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, pCore2D, pBarcode2D, pPDF417Custom, pPDF417, StdCtrls, ExtCtrls,
  IdBaseComponent, IdComponent, IdTCPConnection, IdTCPClient,
  IdSSLOpenSSL, IdHTTP, Printers, shared;

type
  TFrmAcepta = class(TForm)
    Image1: TImage;
    Memo1: TMemo;
    Txt_IdMesa: TEdit;
    btn_imprime: TButton;
    codigo: TBarcode2D_PDF417;
    btn_separar: TButton;
    Txt_TipoDocto: TEdit;
    Txt_Folio: TEdit;
    Txt_Vuelta: TEdit;
    Txt_RutPrinter: TEdit;
    Txt_GuiaSDX: TEdit;
    procedure btn_separarClick(Sender: TObject);
    procedure btn_imprimeClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmAcepta: TFrmAcepta;

implementation

{$R *.dfm}

uses UFrmTransferencias, uFacturaGuias;

procedure TFrmAcepta.btn_separarClick(Sender: TObject);
var
  SLista:TStringList;
  i:integer;
  TED_ACEPTA:string;
  arch:textfile;
  NombreArchivo:string;
  TipoTED:string;
begin
    SLista := TStringList.Create;
    SLista.Delimiter := '|';
    SLista.DelimitedText := Memo1.Text;

    memo1.Lines.Add('');
    TED_ACEPTA:='';
    for i:=0 to SLista.Count-1 do begin
       memo1.Lines.Add('Linea '+IntToStr(i)+': '+Slista[i]);
       if i>=7 then
         TED_ACEPTA:=TED_ACEPTA +' '+ Slista[i];
    end;

    memo1.Lines.Add('');
    memo1.Lines.Add('');
    memo1.Lines.Add(Trim(TED_ACEPTA));

    if Txt_TipoDocto.Text = 'FACTURA' then
       TipoTED:='33'
    else
       if Txt_TipoDocto.Text = 'GUIA' then
          TipoTED:='52'
       else
          if Txt_TipoDocto.Text = 'BOLETA' then
             TipoTED:='39'
          else
              TipoTED:='61';

    NombreArchivo:=NombreDoctoElectronico(Txt_RutPrinter.Text,TipoTED,Txt_Folio.Text)+'.ted';
    NombreArchivo:=CARPETA_DOCTO_ELECTRONICO+NombreArchivo;
    AssignFile(arch,NombreArchivo);
      {$i-}
    append(arch);
      {$i+}
    if IOResult<>0 then
      Rewrite(arch);

    Writeln(arch,Trim(TED_ACEPTA));
    CloseFile(arch);

    codigo.Barcode:=Trim(TED_ACEPTA);

    if TipoTED = '52' then
        FrmTransferencias.ImprimeDoctoElectronico(Txt_IdMesa.Text,Txt_TipoDocto.Text,StrToInt(Txt_Folio.Text),StrToInt(Txt_Vuelta.Text));

    if TipoTED = '33' then
        FrmFacturaGuias.ImprimeDoctoElectronico(Txt_IdMesa.Text,Txt_TipoDocto.Text,Txt_GuiaSDX.Text,StrToInt(Txt_Vuelta.Text),StrToInt(Txt_Folio.Text));


end;

procedure TFrmAcepta.btn_imprimeClick(Sender: TObject);
var
    ScaleX, ScaleY: Integer;
    RR:TRect;
begin
    ScaleX := 1;//GetDeviceCaps(Handle, logPixelsX) div PixelsPerInch;
    ScaleY := 1;//GetDeviceCaps(Handle, logPixelsY) div PixelsPerInch;

    RR := Rect(0, 0, Image1.picture.Width * scaleX, Image1.Picture.Height * ScaleY);
    RR.Top:=MARGEN_TOP;
    RR.Bottom:=RR.Bottom + MARGEN_TOP;

    Printer.Canvas.StretchDraw(RR, Image1.Picture.Graphic);
end;

end.
