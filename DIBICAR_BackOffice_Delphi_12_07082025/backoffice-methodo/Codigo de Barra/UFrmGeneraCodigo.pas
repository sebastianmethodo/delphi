unit UFrmGeneraCodigo;

interface

uses
  Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Data.DB,
  Vcl.DBCtrls, Vcl.ExtCtrls, QuickRpt, QRCtrls, Printers,
  Vcl.Imaging.jpeg,Math, Data.Win.ADODB, DmBD, psBarcode, cxGraphics,
  dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmGeneraCodigo = class(TForm)
    GroupBox1: TGroupBox;
    Button1: TcxButton;
    Label4: TLabel;
    Label5: TLabel;
    Label3: TLabel;
    Label2: TLabel;
    Txt_pais: TEdit;
    Txt_CodComercio: TEdit;
    DBLookupComboBox1: TDBLookupComboBox;
    Edit3: TEdit;
    Image1: TImage;
    Label6: TLabel;
    Lbl_CodBarra: TLabel;
    Button2: TcxButton;
    Button3: TcxButton;
    Image2: TImage;
    DataProducto: TDataSource;
    Lbl_Precio: TLabel;
    LblDireccion: TLabel;
    LblNombre: TLabel;
    Txt_codigobarra: TEdit;
    Label1: TLabel;
    Label7: TLabel;
    Cbx_copias: TComboBox;
    Label8: TLabel;
    Button4: TcxButton;
    rb_precio1: TRadioButton;
    rb_precio2: TRadioButton;
    rb_precio3: TRadioButton;
    qSS_Qproducto: TADOQuery;
    psBarcode1: TpsBarcode;
    procedure Button1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure DBLookupComboBox1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Cbx_copiasKeyPress(Sender: TObject; var Key: Char);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmGeneraCodigo: TFrmGeneraCodigo;

implementation

{$R *.dfm}
Function LocalPrintIdx(vPrinter:string):integer;
var vPName,lPrinter:string;
    i:integer;
    //dPName:array[0..100] of char;
    dPName:Pchar;

begin
 LocalPrintIdx:=-100;
 dPname:='0';
 with Printer do  begin
   for i:=0 to printers.count-1 do begin
     vPName:=StrScan(Pchar(Printers[i]),' ');
     GetMem(dPName,100*sizeof(char));
     StrPLCopy(dPName,Printers[i],StrLen(Pchar(Printers[i]))-Strlen(Pchar(vPName)));
     vPrinter:=UpperCase(vPrinter);
     lPrinter:=dPName;
     lPrinter:=UpperCase(lPrinter);
     if (StrComp(pchar(lPrinter),pchar(vPrinter))=0) then begin
         LocalPrintIdx:=i;
         exit;
     end;
   end;

 end;

end;
procedure TFrmGeneraCodigo.Button1Click(Sender: TObject);
Var
codigo_producto,s,concatenado:String;
i,resto,valido:integer;
resultado,precio:Real;
begin
//Label1.Visible:=True;
Label6.Visible:=True;
Image1.Visible:=True;
codigo_producto:=Edit3.Text;
while codigo_producto.Length<5 do
begin
  codigo_producto:='0'+codigo_producto;
end;
concatenado:=Concat(Trim(Txt_pais.Text)+Trim(Txt_CodComercio.Text)+Trim(codigo_producto));
for I := 1 to Length(concatenado) do
begin
valido:= i mod 2;
 if valido=1 then
   begin
    resultado:=resultado+StrToInt(concatenado[i])*1;
    resto:=resto+StrToInt(concatenado[i])*1;
   end
 else
   begin
    resultado:=resultado+StrToInt(concatenado[i])*3;
    resto:=resto+StrToInt(concatenado[i])*3;
   end;
end;
Resultado:=ceil(resultado/10);
resultado:=resultado*10;
Lbl_CodBarra.Caption:=concatenado+IntToStr(Round(resultado-resto));
Label6.Caption:=DBLookupComboBox1.Text;

//Image1.Picture:=QRAsBarcode1.Picture;
//Image2.Picture:=QRAsBarcode1.Picture;
 Application.Title:='Aviso';
 ShowMessage('Código generado');
end;

procedure TFrmGeneraCodigo.Button2Click(Sender: TObject);
Var
PrintIdx,PrintHeight,dias,PtrCuenta,cont:integer;
//relHeight, relWidth: integer;
 ScaleX, ScaleY: Integer;
 RR: TRect;
 I,copias:Integer;
 valor:String;
begin
if Trim(Lbl_CodBarra.Caption)='' then
 begin
   ShowMessage('Debe Generar código de barras');
   Exit;
 end;
if Trim(Cbx_copias.Text)='' then
   Cbx_copias.Text:='1';

if rb_precio1.Checked then
   valor:=rb_precio1.Caption;

if rb_precio2.Checked then
   valor:=rb_precio2.Caption;

if rb_precio3.Checked then
   valor:=rb_precio3.Caption;

 Application.Title:='Advertencia';
       if MessageDlg('Se Imprimirán '+Cbx_copias.Text+' copias códigos de barra'+Chr(13)
           +'Del producto '+Label6.Caption+Chr(13)+'¿Desea Continuar?',mtCustom, [mbYes, mbNo], 0) = mrNo then
         begin
              exit;
         end;

if Trim(Cbx_copias.Text)='' then
   Cbx_copias.Text:='1';

  copias:=StrToInt(Cbx_copias.Text);
  image2.Proportional:=True;

        PtrCuenta:=LocalPrintIdx('ETIQUETA');
        PrintHeight:=14;
        Printer.Canvas.Font.Style:=[fsBold];
        Printer.printerindex:=PtrCuenta;
    for I := 1 to copias do
     Begin
        Printer.BeginDoc;
     PrintIdx:=2;
        Printer.Canvas.Font.Size:=9;
        Printer.Canvas.TextOut(30, PrintIdx*PrintHeight,LblNombre.Caption);
        Printer.Canvas.Font.Size:=7;
        PrintIdx:=PrintIdx+4;
        Printer.Canvas.TextOut(30, PrintIdx*PrintHeight,DBLookupComboBox1.Text);
        PrintIdx:=PrintIdx+3;
        Printer.Canvas.Draw (400,PrintIdx*PrintHeight,Image2.Picture.Graphic);
        Printer.Canvas.Font.Size:=10;
        Printer.Canvas.TextOut (30,PrintIdx*PrintHeight,'$ '+Valor);
        Printer.Canvas.Font.Size:=7;
        PrintIdx:=PrintIdx+6;
        Printer.Canvas.Font.Style:=[fsBold];
        Printer.Canvas.TextOut(380, PrintIdx*PrintHeight,Lbl_CodBarra.caption);
        PrintIdx:=PrintIdx+3;
        Printer.Canvas.Font.Size:=5;
        Printer.Canvas.TextOut(10, PrintIdx*PrintHeight,LblDireccion.Caption);
        Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'');
        printer.EndDoc;
     End;
end;

procedure TFrmGeneraCodigo.Button3Click(Sender: TObject);
Var
s:String;
begin
if Trim(Lbl_CodBarra.Caption)='' then
 begin
   ShowMessage('Debe Generar código de barras');
   Exit;
 end;

S:='Select * from producto_asociado where codigo='''+Trim(Lbl_CodBarra.Caption)+'''';
ModuloBD.qSS_QSelect.Close;
ModuloBD.qSS_QSelect.SQL.Clear;
ModuloBD.qSS_QSelect.SQL.Add(s);
ModuloBD.qSS_QSelect.Open;

if NOT ModuloBD.qSS_QSelect.Eof then
 Begin
   Application.Title:='Advertencia';
       if MessageDlg('El código se encuentra asociado a otro productos'+Chr(13)+'¿Desea desasicarlos al código?',mtCustom, [mbYes, mbNo], 0) = mrNo then
         begin
              exit;
         end;
  s:='delete  from producto_asociado Where codigo='''+Trim(Lbl_CodBarra.Caption)+'''';
    ModuloBD.qSS_QSelect.Close;
    ModuloBD.qSS_QSelect.SQL.Clear;
    ModuloBD.qSS_QSelect.SQL.Add(s);
    ModuloBD.qSS_QSelect.ExecSQL;

  s:='delete  from producto_asociado Where id_producto='''+Trim(Edit3.Text)+'''';
    ModuloBD.qSS_QSelect.Close;
    ModuloBD.qSS_QSelect.SQL.Clear;
    ModuloBD.qSS_QSelect.SQL.Add(s);
    ModuloBD.qSS_QSelect.ExecSQL;

      s:='insert into producto_asociado (id_producto,codigo,descripcion,id_articulo,unidad_medida,usa_balanza) '
     +' values ('
     +Edit3.Text+','
     +''''+Trim(Lbl_CodBarra.Caption)+''','
     +''''+trim(DBLookupComboBox1.text)+''','
     +'NULL,'
     +'''Unidad'','
     +'0)';

    ModuloBD.qSS_QSelect.Close;
    ModuloBD.qSS_QSelect.SQL.Clear;
    ModuloBD.qSS_QSelect.SQL.Add(s);
    ModuloBD.qSS_QSelect.ExecSQL;

 End
Else
 Begin
   s:='delete  from producto_asociado Where id_producto='''+Trim(Edit3.Text)+'''';
    ModuloBD.qSS_QSelect.Close;
    ModuloBD.qSS_QSelect.SQL.Clear;
    ModuloBD.qSS_QSelect.SQL.Add(s);
    ModuloBD.qSS_QSelect.ExecSQL;

  s:='insert into producto_asociado (id_producto,codigo,descripcion,id_articulo,unidad_medida,usa_balanza) '
     +' values ('
     +Edit3.Text+','
     +''''+Trim(Lbl_CodBarra.Caption)+''','
     +''''+trim(DBLookupComboBox1.text)+''','
     +'NULL,'
     +'''Unidad'','
     +'0)';

    ModuloBD.qSS_QSelect.Close;
    ModuloBD.qSS_QSelect.SQL.Clear;
    ModuloBD.qSS_QSelect.SQL.Add(s);
    ModuloBD.qSS_QSelect.ExecSQL;
 End;
  Txt_codigobarra.Text:=Lbl_CodBarra.Caption;
  ShowMessage('El Código de barra se asocia correctamente');
end;

procedure TFrmGeneraCodigo.Button4Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmGeneraCodigo.DBLookupComboBox1Click(Sender: TObject);
Var
 s:String;
 precio,precio2,precio3:Real;
 Largo:Integer;
  I: Integer;
begin
Edit3.Text:=DBLookupComboBox1.KeyValue;

S:='Select precio1,precio2,precio3 from producto where id_producto='+edit3.Text;
ModuloBD.qSS_QSelect.Close;
ModuloBD.qSS_QSelect.SQL.Clear;
ModuloBD.qSS_QSelect.SQL.Add(s);
ModuloBD.qSS_QSelect.Open;
FormatSettings.ThousandSeparator := '.';
precio:=ModuloBD.qSS_QSelect.FieldByName('precio1').AsInteger;
precio2:=ModuloBD.qSS_QSelect.FieldByName('precio2').AsInteger;
precio3:=ModuloBD.qSS_QSelect.FieldByName('precio3').AsInteger;
rb_precio1.Caption:=Trim(format('%12.0m',[precio]));
rb_precio2.Caption:=Trim(format('%12.0m',[precio2]));
rb_precio3.Caption:=Trim(format('%12.0m',[precio3]));

S:='select codigo from producto_asociado where id_producto='+Edit3.Text;
ModuloBD.qSS_QSelect.Close;
ModuloBD.qSS_QSelect.SQL.Clear;
ModuloBD.qSS_QSelect.SQL.Add(s);
ModuloBD.qSS_QSelect.Open;

if Trim(ModuloBD.qSS_QSelect.FieldByName('codigo').AsString)='' then
   Begin
    Txt_codigobarra.Text:='S/N'
   End
 Else
  Begin
    Txt_codigobarra.Text:=Trim(ModuloBD.qSS_QSelect.FieldByName('codigo').AsString);
    Largo:=Length(Txt_codigobarra.Text);

    if Largo<13 then
      begin
        Largo:=13-Largo;
          for I := 1 to Largo do
             begin
               Txt_codigobarra.Text:='0'+Txt_codigobarra.Text;
             end;
       end;
     Label6.Visible:=True;
     Image1.Visible:=True;
     Lbl_CodBarra.Caption:=Txt_codigobarra.Text;
     Label6.Caption:=DBLookupComboBox1.Text;
     //Image1.Picture:=QRAsBarcode1.Picture;
     //Image2.Picture:=QRAsBarcode1.Picture;
  End;



Cbx_copias.Text:='1';
rb_precio1.Checked:=True;
end;

procedure TFrmGeneraCodigo.FormActivate(Sender: TObject);
Var
  s,id_local:String;
  I: Integer;
begin
//Label1.Visible:=False;
Label6.Visible:=False;
Image1.Visible:=False;
s:='select * from conf_sistema';
ModuloBD.qSS_QConf_sistema.Close;
ModuloBD.qSS_QConf_sistema.SQL.Clear;
ModuloBD.qSS_QConf_sistema.SQL.Add(s);
ModuloBD.qSS_QConf_sistema.Open;
LblDireccion.Caption:=ModuloBD.qSS_QConf_sistema.FieldByName('direccion').AsString
+' / Tel :'+ModuloBD.qSS_QConf_sistema.FieldByName('Telefono').AsString;

id_local:=ModuloBD.qSS_QConf_sistema.FieldByName('Id_local').AsString;

if id_local.Length>4 then
 id_local:=copy(id_local,1,4);

while id_local.Length<4 do
begin
  id_local:='0'+id_local;
end;

Txt_CodComercio.Text:=id_local;
LblNombre.Caption:=ModuloBD.qSS_QConf_sistema.FieldByName('nombre').AsString;

for I := 0 to 30 do
 begin
   Cbx_copias.Items.Add(IntToStr(I));
 end;
end;

procedure TFrmGeneraCodigo.Cbx_copiasKeyPress(Sender: TObject; var Key: Char);
begin
 If not (key in ['0'..'9']) then key:=chr(0);
end;

end.
