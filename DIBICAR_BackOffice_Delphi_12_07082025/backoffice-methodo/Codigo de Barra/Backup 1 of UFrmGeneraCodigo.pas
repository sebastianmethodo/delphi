unit UFrmGeneraCodigo;

interface

uses
  Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Data.DB, Bde.DBTables,
  Vcl.DBCtrls, Vcl.ExtCtrls, QuickRpt, QRCtrls, Printers,
  Vcl.Imaging.jpeg, Math, Data.Win.ADODB, ArchivosBackOffice, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  psBarcode, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TFrmGeneraCodigo = class(TForm)
    GroupBox1: TGroupBox;
    Button1: TButton;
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
    Button2: TButton;
    Button3: TButton;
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
    Button4: TButton;
    rb_precio1: TRadioButton;
    rb_precio2: TRadioButton;
    rb_precio3: TRadioButton;
    qSS_Qproducto: TFDQuery;
    QRAsBarcode1: TpsBarcode;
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

Function LocalPrintIdx(vPrinter: string): integer;
var
  vPName, lPrinter: string;
  i: integer;
  // dPName:array[0..100] of char;
  dPName: Pchar;

begin
  LocalPrintIdx := -100;
  dPName := '0';
  with Printer do
  begin
    for i := 0 to Printers.count - 1 do
    begin
      vPName := StrScan(Pchar(Printers[i]), ' ');
      GetMem(dPName, 100 * sizeof(Char));
      StrPLCopy(dPName, Printers[i], StrLen(Pchar(Printers[i])) -
        StrLen(Pchar(vPName)));
      vPrinter := UpperCase(vPrinter);
      lPrinter := dPName;
      lPrinter := UpperCase(lPrinter);
      if (StrComp(Pchar(lPrinter), Pchar(vPrinter)) = 0) then
      begin
        LocalPrintIdx := i;
        exit;
      end;
    end;

  end;

end;

procedure TFrmGeneraCodigo.Button1Click(Sender: TObject);
Var
  codigo_producto, s, concatenado: String;
  i, resto, valido: integer;
  resultado, precio: Real;
begin
  // Label1.Visible:=True;
  Label6.Visible := True;
  Image1.Visible := True;
  codigo_producto := Edit3.Text;
  while codigo_producto.Length < 5 do
  begin
    codigo_producto := '0' + codigo_producto;
  end;
  concatenado := Concat(Trim(Txt_pais.Text) + Trim(Txt_CodComercio.Text) +
    Trim(codigo_producto));
  for i := 1 to Length(concatenado) do
  begin
    valido := i mod 2;
    if valido = 1 then
    begin
      resultado := resultado + StrToInt(concatenado[i]) * 1;
      resto := resto + StrToInt(concatenado[i]) * 1;
    end
    else
    begin
      resultado := resultado + StrToInt(concatenado[i]) * 3;
      resto := resto + StrToInt(concatenado[i]) * 3;
    end;
  end;
  resultado := ceil(resultado / 10);
  resultado := resultado * 10;
  Lbl_CodBarra.Caption := concatenado + IntToStr(Round(resultado - resto));
  Label6.Caption := DBLookupComboBox1.Text;

//  Image1.Picture := QRAsBarcode1.Picture;
//  Image2.Picture := QRAsBarcode1.Picture;
  Application.Title := 'Aviso';
  ShowMessage('Código generado');
end;

procedure TFrmGeneraCodigo.Button2Click(Sender: TObject);
Var
  PrintIdx, PrintHeight, dias, PtrCuenta, cont: integer;
  // relHeight, relWidth: integer;
  ScaleX, ScaleY: integer;
  RR: TRect;
  i, copias: integer;
  valor: String;
begin
  if Trim(Lbl_CodBarra.Caption) = '' then
  begin
    ShowMessage('Debe Generar código de barras');
    exit;
  end;
  if Trim(Cbx_copias.Text) = '' then
    Cbx_copias.Text := '1';

  if rb_precio1.Checked then
    valor := rb_precio1.Caption;

  if rb_precio2.Checked then
    valor := rb_precio2.Caption;

  if rb_precio3.Checked then
    valor := rb_precio3.Caption;

  Application.Title := 'Advertencia';
  if MessageDlg('Se Imprimirán ' + Cbx_copias.Text + ' copias códigos de barra'
    + Chr(13) + 'Del producto ' + Label6.Caption + Chr(13) +
    '¿Desea Continuar?', mtCustom, [mbYes, mbNo], 0) = mrNo then
  begin
    exit;
  end;

  if Trim(Cbx_copias.Text) = '' then
    Cbx_copias.Text := '1';

  copias := StrToInt(Cbx_copias.Text);
  Image2.Proportional := True;

  PtrCuenta := LocalPrintIdx('ETIQUETA');
  PrintHeight := 14;
  Printer.Canvas.Font.Style := [fsBold];
  Printer.printerindex := PtrCuenta;
  for i := 1 to copias do
  Begin
    Printer.BeginDoc;
    PrintIdx := 2;
    Printer.Canvas.Font.Size := 9;
    Printer.Canvas.TextOut(30, PrintIdx * PrintHeight, LblNombre.Caption);
    Printer.Canvas.Font.Size := 7;
    PrintIdx := PrintIdx + 4;
    Printer.Canvas.TextOut(30, PrintIdx * PrintHeight, DBLookupComboBox1.Text);
    PrintIdx := PrintIdx + 3;
    Printer.Canvas.Draw(400, PrintIdx * PrintHeight, Image2.Picture.Graphic);
    Printer.Canvas.Font.Size := 10;
    Printer.Canvas.TextOut(30, PrintIdx * PrintHeight, '$ ' + valor);
    Printer.Canvas.Font.Size := 7;
    PrintIdx := PrintIdx + 6;
    Printer.Canvas.Font.Style := [fsBold];
    Printer.Canvas.TextOut(380, PrintIdx * PrintHeight, Lbl_CodBarra.Caption);
    PrintIdx := PrintIdx + 3;
    Printer.Canvas.Font.Size := 5;
    Printer.Canvas.TextOut(10, PrintIdx * PrintHeight, LblDireccion.Caption);
    Printer.Canvas.TextOut(0, PrintIdx * PrintHeight, '');
    Printer.EndDoc;
  End;
end;

procedure TFrmGeneraCodigo.Button3Click(Sender: TObject);
Var
  s: String;
begin
  if Trim(Lbl_CodBarra.Caption) = '' then
  begin
    ShowMessage('Debe Generar código de barras');
    exit;
  end;

  s := 'Select * from producto_asociado where codigo=''' +
    Trim(Lbl_CodBarra.Caption) + '''';
  Archivos.qSS_QSelect.Close;
  Archivos.qSS_QSelect.SQL.Clear;
  Archivos.qSS_QSelect.SQL.Add(s);
  Archivos.qSS_QSelect.Open;

  if NOT Archivos.qSS_QSelect.Eof then
  Begin
    Application.Title := 'Advertencia';
    if MessageDlg('El código se encuentra asociado a otro productos' + Chr(13) +
      '¿Desea desasicarlos al código?', mtCustom, [mbYes, mbNo], 0) = mrNo then
    begin
      exit;
    end;
    s := 'delete  from producto_asociado Where codigo=''' +
      Trim(Lbl_CodBarra.Caption) + '''';
    Archivos.qSS_QSelect.Close;
    Archivos.qSS_QSelect.SQL.Clear;
    Archivos.qSS_QSelect.SQL.Add(s);
    Archivos.qSS_QSelect.ExecSQL;

    s := 'delete  from producto_asociado Where id_producto=''' +
      Trim(Edit3.Text) + '''';
    Archivos.qSS_QSelect.Close;
    Archivos.qSS_QSelect.SQL.Clear;
    Archivos.qSS_QSelect.SQL.Add(s);
    Archivos.qSS_QSelect.ExecSQL;

    s := 'insert into producto_asociado (id_producto,codigo,descripcion,id_articulo,unidad_medida,usa_balanza) '
      + ' values (' + Edit3.Text + ',' + '''' + Trim(Lbl_CodBarra.Caption) +
      ''',' + '''' + Trim(DBLookupComboBox1.Text) + ''',' + 'NULL,' +
      '''Unidad'',' + '0)';

    Archivos.qSS_QSelect.Close;
    Archivos.qSS_QSelect.SQL.Clear;
    Archivos.qSS_QSelect.SQL.Add(s);
    Archivos.qSS_QSelect.ExecSQL;

  End
  Else
  Begin
    s := 'delete  from producto_asociado Where id_producto=''' +
      Trim(Edit3.Text) + '''';
    Archivos.qSS_QSelect.Close;
    Archivos.qSS_QSelect.SQL.Clear;
    Archivos.qSS_QSelect.SQL.Add(s);
    Archivos.qSS_QSelect.ExecSQL;

    s := 'insert into producto_asociado (id_producto,codigo,descripcion,id_articulo,unidad_medida,usa_balanza) '
      + ' values (' + Edit3.Text + ',' + '''' + Trim(Lbl_CodBarra.Caption) +
      ''',' + '''' + Trim(DBLookupComboBox1.Text) + ''',' + 'NULL,' +
      '''Unidad'',' + '0)';

    Archivos.qSS_QSelect.Close;
    Archivos.qSS_QSelect.SQL.Clear;
    Archivos.qSS_QSelect.SQL.Add(s);
    Archivos.qSS_QSelect.ExecSQL;
  End;
  Txt_codigobarra.Text := Lbl_CodBarra.Caption;
  ShowMessage('El Código de barra se asocia correctamente');
end;

procedure TFrmGeneraCodigo.Button4Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmGeneraCodigo.DBLookupComboBox1Click(Sender: TObject);
Var
  s: String;
  precio, precio2, precio3: Real;
  Largo: integer;
  i: integer;
begin
  Edit3.Text := DBLookupComboBox1.KeyValue;

  s := 'Select precio1,precio2,precio3 from producto where id_producto=' +
    Edit3.Text;
  Archivos.qSS_QSelect.Close;
  Archivos.qSS_QSelect.SQL.Clear;
  Archivos.qSS_QSelect.SQL.Add(s);
  Archivos.qSS_QSelect.Open;
  FormatSettings.ThousandSeparator := '.';
  precio := Archivos.qSS_QSelect.FieldByName('precio1').AsInteger;
  precio2 := Archivos.qSS_QSelect.FieldByName('precio2').AsInteger;
  precio3 := Archivos.qSS_QSelect.FieldByName('precio3').AsInteger;
  rb_precio1.Caption := Trim(format('%12.0m', [precio]));
  rb_precio2.Caption := Trim(format('%12.0m', [precio2]));
  rb_precio3.Caption := Trim(format('%12.0m', [precio3]));

  s := 'select codigo from producto_asociado where id_producto=' + Edit3.Text;
  Archivos.qSS_QSelect.Close;
  Archivos.qSS_QSelect.SQL.Clear;
  Archivos.qSS_QSelect.SQL.Add(s);
  Archivos.qSS_QSelect.Open;

  if Trim(Archivos.qSS_QSelect.FieldByName('codigo').AsString) = '' then
  Begin
    Txt_codigobarra.Text := 'S/N'
  End
  Else
  Begin
    Txt_codigobarra.Text := Trim(Archivos.qSS_QSelect.FieldByName('codigo')
      .AsString);
    Largo := Length(Txt_codigobarra.Text);

    if Largo < 13 then
    begin
      Largo := 13 - Largo;
      for i := 1 to Largo do
      begin
        Txt_codigobarra.Text := '0' + Txt_codigobarra.Text;
      end;
    end;
    Label6.Visible := True;
    Image1.Visible := True;
    Lbl_CodBarra.Caption := Txt_codigobarra.Text;
    Label6.Caption := DBLookupComboBox1.Text;
   // Image1.Picture := QRAsBarcode1.Picture;
   // Image2.Picture := QRAsBarcode1.Picture;
  End;

  Cbx_copias.Text := '1';
  rb_precio1.Checked := True;
end;

procedure TFrmGeneraCodigo.FormActivate(Sender: TObject);
Var
  s, id_local: String;
  i: integer;
begin
  // Label1.Visible:=False;
  Label6.Visible := False;
  Image1.Visible := False;
  s := 'select * from conf_sistema';
  Archivos.qSS_QConf_sistema.Close;
  Archivos.qSS_QConf_sistema.SQL.Clear;
  Archivos.qSS_QConf_sistema.SQL.Add(s);
  Archivos.qSS_QConf_sistema.Open;
  LblDireccion.Caption := Archivos.qSS_QConf_sistema.FieldByName('direccion')
    .AsString + ' / Tel :' + Archivos.qSS_QConf_sistema.FieldByName
    ('Telefono').AsString;

  id_local := Archivos.qSS_QConf_sistema.FieldByName('Id_local').AsString;

  if id_local.Length > 4 then
    id_local := copy(id_local, 1, 4);

  while id_local.Length < 4 do
  begin
    id_local := '0' + id_local;
  end;

  Txt_CodComercio.Text := id_local;
  LblNombre.Caption := Archivos.qSS_QConf_sistema.FieldByName('nombre')
    .AsString;

  for i := 0 to 30 do
  begin
    Cbx_copias.Items.Add(IntToStr(i));
  end;
end;

procedure TFrmGeneraCodigo.Cbx_copiasKeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9']) then
    Key := Chr(0);
end;

end.
