unit UFrmBolElectronica;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls,   DmBD,  ExtCtrls, shared, DB, psBarcode;

type
  TFrmBolElectronica = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Memo1: TMemo;
    Image1: TImage;
    Txt_RutEmpresa: TEdit;
    Txt_DVEmpresa: TEdit;
    Txt_TipoDocto: TEdit;
    Txt_Folio: TEdit;
    Txt_Fecha: TEdit;
    Txt_Total: TEdit;
    Txt_NombreEmpresa: TEdit;
    Txt_RutCliente: TEdit;
    Txt_DVCliente: TEdit;
    Txt_NombreCliente: TEdit;
    Txt_IdMesa: TEdit;
    Txt_GeneraTxt: TEdit;
    Txt_NotaCredito: TEdit;
    codigo: TpsBarcode;
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure DrawImage(Canvas: TCanvas; DestRect: TRect; ABitmap: TBitmap);
    procedure PrintImage(Image: TImage; ZoomPercent: Integer);
  private
    { Private declarations }
  public
    { Public declarations }

  end;

var
  FrmBolElectronica: TFrmBolElectronica;

implementation


uses printers;

{$R *.dfm}

procedure TFrmBolElectronica.DrawImage(Canvas: TCanvas; DestRect: TRect; ABitmap: TBitmap);
var
  Header, Bits: Pointer;
  HeaderSize: DWORD;
  BitsSize: DWORD;
begin
  GetDIBSizes(ABitmap.Handle, HeaderSize, BitsSize);
  Header := AllocMem(HeaderSize);
  Bits := AllocMem(BitsSize);
  try
    GetDIB(ABitmap.Handle, ABitmap.Palette, Header^, Bits^);
    StretchDIBits(Canvas.Handle, DestRect.Left, DestRect.Top,
      DestRect.Right, DestRect.Bottom,
      0, 0, ABitmap.Width, ABitmap.Height, Bits, TBitmapInfo(Header^),
      DIB_RGB_COLORS, SRCCOPY);
  finally
    FreeMem(Header, HeaderSize);
    FreeMem(Bits, BitsSize);
  end;
end;

procedure TFrmBolElectronica.PrintImage(Image: TImage; ZoomPercent: Integer);
  // if ZoomPercent=100, Image will be printed across the whole page
var 
  relHeight, relWidth: integer;
begin
  Screen.Cursor := crHourglass;
  Printer.BeginDoc;
  with Image.Picture.Bitmap do 
  begin
    if ((Width / Height) = (Printer.PageWidth / Printer.PageHeight)) then
    begin
      // Stretch Bitmap to width of PrinterPage
      relWidth := Printer.PageWidth;
      relHeight := MulDiv(Height, Printer.PageWidth, Width);
    end 
    else
    begin
      // Stretch Bitmap to height of PrinterPage
      relWidth  := MulDiv(Width, Printer.PageHeight, Height);
      relHeight := Printer.PageHeight;
    end;
    relWidth := Round(relWidth * ZoomPercent / 100);
    relHeight := Round(relHeight * ZoomPercent / 100);
    DrawImage(Printer.Canvas, Rect(0, 0, relWidth, relHeight), Image.Picture.Bitmap);
  end;
  Printer.EndDoc;
  Screen.cursor := crDefault;
end;


procedure TFrmBolElectronica.Button2Click(Sender: TObject);
begin

    Application.Terminate;
end;

procedure TFrmBolElectronica.Button1Click(Sender: TObject);
var
//    obj:IDteControlDll1;
    pStrTed, pTmstp, pCodigo, pMensaje:widestring;
    pFolio:integer;
    ScaleX, ScaleY: Integer;
    RR:TRect;
    arch:textfile;
    NombreArchivo,s:string;
begin
    pStrTed:='';
    pTmstp:='';
    pCodigo:='';
    pMensaje:='';

    Try
     Except
        on E:Exception do begin
            memo1.Lines.Add('NO SE LOGRO CONECTAR CON LA DLL, MENSAJE DE ERROR:');
            memo1.Lines.Add(E.Message);
        end;
    end;

    memo1.Lines.Add(pTmstp);
    memo1.Lines.Add(pStrTed);
    memo1.Lines.Add(pCodigo);
    memo1.Lines.Add(pMensaje);

    if Txt_GeneraTxt.Text = '' then begin
        NombreArchivo:=NombreDoctoElectronico(Txt_RutEmpresa.Text,Txt_TipoDocto.Text,Txt_Folio.Text)+'.ted';
        NombreArchivo:=CARPETA_DOCTO_ELECTRONICO+NombreArchivo;
        AssignFile(arch,NombreArchivo);
           {$i-}
        append(arch);
           {$i+}

        if IOResult<>0 then
            Rewrite(arch);

        Writeln(arch,pStrTed);
        CloseFile(arch);

        Txt_GeneraTxt.Text:='GENERADO';
    end;

    codigo.Barcode:=pStrTed;

    pStrTed:=StringReplace(pStrTed,'"','´',[rfReplaceAll]);
    if Txt_NotaCredito.Text = '' then begin
        s:='update docto_cliente set ted='''+pStrTed+''' where id_mesa='+Txt_IdMesa.Text;
        ModuloBD.qSS_qTed.Close;
        ModuloBD.qSS_qTed.SQL.Clear;
        ModuloBD.qSS_qTed.SQL.Add(s);
        ModuloBD.qSS_qTed.ExecSQL;
    end
    else begin
          s:='update nota_credito_docto_electronico set ted='''+pStrTed+''' where id_mesa='+Txt_IdMesa.Text;
          ModuloBD.qSS_qTed.Close;
          ModuloBD.qSS_qTed.SQL.Clear;
          ModuloBD.qSS_qTed.SQL.Add(s);
          ModuloBD.qSS_qTed.ExecSQL;
    end;



    ScaleX := 1;//GetDeviceCaps(Handle, logPixelsX) div PixelsPerInch;
    ScaleY := 1;//GetDeviceCaps(Handle, logPixelsY) div PixelsPerInch;

    RR := Rect(0, 0, Image1.picture.Width * scaleX, Image1.Picture.Height * ScaleY);
    RR.Top:=MARGEN_TOP;
    RR.Bottom:=RR.Bottom + MARGEN_TOP;

    Printer.Canvas.StretchDraw(RR, Image1.Picture.Graphic);

end;

end.
