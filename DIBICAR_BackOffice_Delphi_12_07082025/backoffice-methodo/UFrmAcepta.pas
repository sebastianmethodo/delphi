unit UFrmAcepta;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls,
  IdBaseComponent, IdComponent, IdTCPConnection, IdTCPClient, DecGral,
  IdSSLOpenSSL, IdHTTP, Printers, shared, Data.DB, System.StrUtils,
  psBarcode;

type
  TFrmAcepta = class(TForm)
    Image1: TImage;
    Memo1: TMemo;
    Txt_IdMesa: TEdit;
    btn_imprime: TButton;
    btn_separar: TButton;
    Txt_TipoDocto: TEdit;
    Txt_Folio: TEdit;
    Txt_Vuelta: TEdit;
    Txt_RutPrinter: TEdit;
    Txt_GuiaSDX: TEdit;
    Txt_FolioAutomatico: TEdit;
    Txt_Respuesta: TEdit;
    Validar: TButton;
    codigo: TpsBarcode;
    procedure btn_separarClick(Sender: TObject);
    procedure btn_imprimeClick(Sender: TObject);
    procedure ValidarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmAcepta: TFrmAcepta;

implementation

{$R *.dfm}
Uses
UFrmTransferencias, DmBD;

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

       if i=0 then
         Txt_Respuesta.Text:=Slista[i];

       if i=3 then
         Txt_FolioAutomatico.Text:=Slista[i];

       if i>=7 then
         TED_ACEPTA:=TED_ACEPTA +' '+ Slista[i];
    end;

    if Txt_Respuesta.Text <> 'OK' then begin
          ShowMessage('ERROR: Se ha producido un error con el FOLIO proporciado por ACEPTA.'+CHR(13)
                     +'Comuniquese con Mesa de Ayuda de Methodo, e informe que se debe revisar el'+CHR(13)
                     +'archivo LogACEPTA.TXT, para mayor información.'+CHR(13)
                     +'Disculpe las molestias');

          Exit;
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


    if USA_FOLIADOR_AUTOMATICO then begin
        NombreArchivo:=NombreDoctoElectronico(Txt_RutPrinter.Text,TipoTED,Txt_FolioAutomatico.Text)+'.ted';
        FOLIO_AUTOMATICO:=StrToInt(Txt_FolioAutomatico.Text);   
    end
    else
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

    if Txt_GuiaSDX.Text = '1' then begin
       GUIAS_ELECTRONICAS_TICKET:=True;
  //     ImprimeGuiaConvenioElectronica(Txt_IdMesa.Text,Txt_TipoDocto.Text,StrToInt(Txt_FolioAutomatico.Text),StrToInt(Txt_Vuelta.Text))
    end
    else begin
        GUIAS_ELECTRONICAS_TICKET:=False;
        FrmTransferencias.ImprimeDoctoElectronico(Txt_IdMesa.Text,Txt_TipoDocto.Text,StrToInt(Txt_FolioAutomatico.Text),StrToInt(Txt_Vuelta.Text));
    end;
end;


procedure TFrmAcepta.ValidarClick(Sender: TObject);
var
  SiteInfo:TStringList;
  SLista:TStringList;
  i:integer;
  TED_ACEPTA:string;
  arch:textfile;
  NombreArchivo:string;
  html,TipoTED:string;
  EstaOK:Boolean;
  LineaAEnviar,ceros,tipo:String;
  FolioAcepta:Integer;
  EMailReceptor:string;
  LineaCero,LineaEmisor,LineaReceptor:string;
  LineaTransporte,LineaTotales,LineaDescuento:string;
  SeparadorItem,FinItem,s,pc_name:string;
  httpfacturaPost:TIdHTTP;
  rut_cliente,nombre_cliente,giro,codigo,direccion,comuna,ciudad,nombre,diafiscal,tdocto:String;
begin
 SeparadorItem:='|';
 FinItem:='|}';

 if Txt_TipoDocto.text='61' then
     tdocto:='NOTA CREDITO';
 if Txt_TipoDocto.text='52' then
     tdocto:='GUIA';
 if Txt_TipoDocto.text='33' then
     tdocto:='FACTURA';


     s:='select numero+1 as folio from doctos_electronicos where upper(nombre_caja)='''+UpperCase(NombrePC)+''' '
                                 +'and upper(nombre)='''+tdocto+'''';
      ModuloBD.qSS_Q1.Close;
      ModuloBD.qSS_Q1.SQL.Clear;
      ModuloBD.qSS_Q1.SQL.Add(s);
      ModuloBD.qSS_Q1.Open;

      FolioAcepta:=ModuloBD.qSS_Q1.FieldByName('folio').AsInteger;
      FolioAcepta:=0;


     s:='select rut,nombre,direccion,comuna,ciudad,iva,id_local_sii,actividad_economica,diafiscal,'
       +'rut_docto_electronico,dv_docto_electronico,nombre_docto_electronico,giro_docto_electronico from conf_sistema';
      ModuloBD.qSS_Q1.Close;
      ModuloBD.qSS_Q1.SQL.Clear;
      ModuloBD.qSS_Q1.SQL.Add(s);
      ModuloBD.qSS_Q1.Open;

     rut_cliente:=ModuloBD.qSS_Q1.FieldByName('rut').AsString;
     comuna:=ModuloBD.qSS_Q1.FieldByName('comuna').AsString;
     ciudad:=ModuloBD.qSS_Q1.FieldByName('ciudad').AsString;
     direccion:=ModuloBD.qSS_Q1.FieldByName('direccion').AsString;
     giro:=ModuloBD.qSS_Q1.FieldByName('giro_docto_electronico').AsString;
     codigo:=ModuloBD.qSS_Q1.FieldByName('actividad_economica').AsString;
     nombre:=ModuloBD.qSS_Q1.FieldByName('nombre_docto_electronico').AsString;
     diafiscal:=ModuloBD.qSS_Q1.FieldByName('diafiscal').AsString;

     tipo:=Txt_TipoDocto.text;
     LineaAEnviar:=rut_cliente+'|'+nombre+'|'+giro+'|'+codigo+'|||'+direccion+'|'+comuna+'|'+ciudad+'||}';
     LineaAEnviar:=LineaAEnviar+'66666666-6||CLIENTE INDEFINIDO|INDEFINIDO||INDEFINIDO|INDEFINIDO|INDEFINIDO||}';
//     LineaAEnviar:=LineaAEnviar+'99549230-K||ADMINISTRADORA SAN FRANCISCO S.A|ADMINISTRADORA DE FO||MAGDALENA 140 OFIC 301|LAS CONDES|SANTIAGO||}';
	   SiteInfo := TStringList.Create;
     Ceros:='000000000';
     SiteInfo.Add('docid=T'+Tipo+'F'+AnsiRightStr(Ceros+Trim(IntToStr(FolioAcepta)),9));
     SiteInfo.Add('comando=emitir');
     SiteInfo.Add('datos='+Tipo+'|'+IntToStr(FolioAcepta)+'|'+diafiscal+'|0|2|5|1|'+diafiscal+'}'+LineaAEnviar+'|||||}2691|0|       19.00|511|3202|||||||||||||}~|ACEITE VEGETAL||3||897|||2691|242|}~|||||}~|||||||}~||||||||TRES MIL DOSCIENTOS DOS PESOS||||}~\');

    httpfacturapost:=TIdHTTP.Create(self);
    Application.Title:='Advertencia';
       Try
        html := httpfacturaPost.Post(URL_FACTURADOR_ACEPTA, SiteInfo);
       Except
        on E: Exception do
        begin
          RemoveComponent(httpfacturaPost);
          httpfacturaPost.Free;
          httpfacturaPost := Nil;
          httpfacturaPost := TIdHTTP.Create(self);
          ShowMessage('ERROR:'+CHR(13)+CHR(13)+'Se ha producido un error con el'+CHR(13)+'SERVICIO proporciado por ACEPTA.'+CHR(13)+''
                     +'Comuniquese con Mesa de Ayuda de Methodo.'+CHR(13)+'Disculpe las molestias');
          Exit;
        end;
      end;


	Memo1.Lines.Clear;
	Memo1.Lines.Add(html);

   	SLista := TStringList.Create;
    SLista.Delimiter := '|';
    SLista.DelimitedText := Memo1.Text;

    memo1.Lines.Add('');
    TED_ACEPTA:='';
    for i:=0 to SLista.Count-1 do begin
       memo1.Lines.Add('Linea '+IntToStr(i)+': '+Slista[i]);

       if i=0 then
         Txt_Respuesta.Text:=Slista[i];

       if i=3 then
         Txt_FolioAutomatico.Text:=Slista[i];

       if i>=7 then
         TED_ACEPTA:=TED_ACEPTA +' '+ Slista[i];
    end;

    if Txt_Respuesta.Text <> 'OK' then begin
          ShowMessage('ERROR:'+CHR(13)+CHR(13)+'Se ha producido un error con el FOLIO proporciado por ACEPTA.'+CHR(13)
                     +'Comuniquese con Mesa de Ayuda de Methodo,'+CHR(13)+'e informe que se debe revisar el'+CHR(13)
                     +'archivo LogACEPTA.TXT, para mayor información.'+CHR(13)
                     +'Disculpe las molestias');
          Exit;
    end;
   HABILITADO_FOLIADOR:=True;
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
