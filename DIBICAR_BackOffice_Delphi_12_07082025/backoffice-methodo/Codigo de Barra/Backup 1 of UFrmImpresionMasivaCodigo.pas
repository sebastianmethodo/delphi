unit UFrmImpresionMasivaCodigo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Grids, Vcl.StdCtrls,
  Vcl.Imaging.jpeg,
  Vcl.ExtCtrls, Data.DB, Vcl.Imaging.pngimage, Printers, Math,
  QuickRpt, QRCtrls, ArchivosBackOffice, Data.Win.ADODB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, psBarcode, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TFrmImpresionMasivaCodigo = class(TForm)
    ListadoCodigos: TStringGrid;
    ListadoImpresion: TStringGrid;
    codigos: TGroupBox;
    Button1: TButton;
    BtnLimpia: TButton;
    Derecha: TImage;
    Izquierda: TImage;
    DataSource1: TDataSource;
    Label6: TLabel;
    Busca: TEdit;
    PorNombre: TRadioButton;
    Nro_Etiquetas: TComboBox;
    Label1: TLabel;
    Txt_direccion: TEdit;
    Txt_Nombre: TEdit;
    Txt_local: TEdit;
    Txt_pais: TEdit;
    Image1: TImage;
    P1: TRadioButton;
    P2: TRadioButton;
    P3: TRadioButton;
    Label2: TLabel;
    Label3: TLabel;
    qSS_QPCodigo: TFDQuery;
    QRAsBarcode1: TpsBarcode;
    procedure FormActivate(Sender: TObject);
    procedure BuscaChange(Sender: TObject);
    procedure ListadoCodigosDblClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure BtnLimpiaClick(Sender: TObject);
    procedure ListadoCodigosDrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure Nro_EtiquetasKeyPress(Sender: TObject; var Key: Char);
    procedure IzquierdaClick(Sender: TObject);
    procedure ListadoImpresionDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmImpresionMasivaCodigo: TFrmImpresionMasivaCodigo;

implementation

{$R *.dfm}

var
  FilPinta: Integer;

Function LocalPrintIdx(vPrinter: string): Integer;
var
  vPName, lPrinter: string;
  i: Integer;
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

procedure TFrmImpresionMasivaCodigo.BuscaChange(Sender: TObject);
Var
  S: String;
  fila: TStringList;
  i: Integer;
begin

  ListadoCodigos.RowCount := 0;

  i := 1;
  fila := TStringList.Create;
  with fila do
  begin
    Add('Código');
    Add('Nombre');
    Add('Cant');
    Add('Unidad');
  end;
  ListadoCodigos.Rows[0] := fila;
  fila.free;

  qSS_QPCodigo.Close;
  qSS_QPCodigo.sql.Clear;
  if PorNombre.Checked then
  begin
    S := 'select id_producto,descripcion,codigo from producto_asociado ' +
      'Where upper(descripcion) like ''%' + Busca.Text + '%''';
  end;
  qSS_QPCodigo.sql.Add(S);
  qSS_QPCodigo.Open;
  while not qSS_QPCodigo.Eof do
  begin
    fila := TStringList.Create;
    with fila do
    begin
      Add(qSS_QPCodigo.FieldByName('id_producto').AsString);
      Add(qSS_QPCodigo.FieldByName('descripcion').AsString);
      if qSS_QPCodigo.FieldByName('codigo').AsString.Length < 13 then
        Add('Error Código')
      Else
        Add(qSS_QPCodigo.FieldByName('codigo').AsString);
    end;
    ListadoCodigos.RowCount := ListadoCodigos.RowCount + 1;
    ListadoCodigos.Rows[i] := fila;
    fila.free;
    i := i + 1;
    qSS_QPCodigo.Next;
  end;
end;

procedure TFrmImpresionMasivaCodigo.Button1Click(Sender: TObject);
Var
  PrintIdx, PrintHeight, dias, PtrCuenta, cont: Integer;

  ScaleX, ScaleY: Integer;
  RR: TRect;
  Cant_articulos, J, i, copias: Integer;
  S, Nombre_producto, codigo, precio_producto: String;
  precio: real;
begin

  Cant_articulos := ListadoImpresion.RowCount;
  Application.Title := 'Advertencia';
  if Cant_articulos = 1 then
  Begin
    ShowMessage('Debe agregar al menos UN PRODUCTO para imprimir etiquetas');
    exit;
  End;

  if Trim(Nro_Etiquetas.Text) = '' then
    Nro_Etiquetas.Text := '1';

  Application.Title := 'Advertencia';
  if MessageDlg('Se Imprimirán ' + Nro_Etiquetas.Text + ' etiqueta(as)' +
    Chr(13) + 'Para los productos listados' + Chr(13) + '¿Desea Continuar?',
    mtCustom, [mbYes, mbNo], 0) = mrNo then
  begin
    exit;
  end;

  copias := StrToInt(Nro_Etiquetas.Text);
  PtrCuenta := LocalPrintIdx('ETIQUETA');
  PrintHeight := 14;
  Printer.Canvas.Font.Style := [fsBold];
  Printer.printerindex := PtrCuenta;

  for J := 1 to Cant_articulos - 1 do
  begin
    if ListadoImpresion.Rows[J].strings[0] = '' then
      exit;
    QRAsBarcode1.BarCode := ListadoImpresion.Rows[J].strings[2];
//    Image1.Picture := QRAsBarcode1.Picture;
    Image1.Proportional := True;
    S := 'select precio1,precio2,precio3 from producto where id_producto=' +
      ListadoImpresion.Rows[J].strings[0];
    Archivos.qSS_QConf_sistema.Close;
    Archivos.qSS_QConf_sistema.sql.Clear;
    Archivos.qSS_QConf_sistema.sql.Add(S);
    Archivos.qSS_QConf_sistema.Open;

    if P1.Checked then
      precio := Archivos.qSS_QConf_sistema.FieldByName('precio1').AsInteger;
    if P2.Checked then
      precio := Archivos.qSS_QConf_sistema.FieldByName('precio2').AsInteger;
    if P3.Checked then
      precio := Archivos.qSS_QConf_sistema.FieldByName('precio3').AsInteger;

    precio_producto := format('%12.0m', [precio]);;

    for i := 1 to copias do
    Begin
      Printer.BeginDoc;
      PrintIdx := 2;
      Printer.Canvas.Font.Size := 9;
      Printer.Canvas.TextOut(30, PrintIdx * PrintHeight, Txt_Nombre.Text);
      Printer.Canvas.Font.Size := 7;
      PrintIdx := PrintIdx + 4;
      Printer.Canvas.TextOut(30, PrintIdx * PrintHeight,
        ListadoImpresion.Rows[J].strings[1]);
      PrintIdx := PrintIdx + 3;
      Printer.Canvas.Draw(400, PrintIdx * PrintHeight, Image1.Picture.Graphic);
      Printer.Canvas.Font.Size := 10;
      Printer.Canvas.TextOut(30, PrintIdx * PrintHeight,
        '$ ' + precio_producto);
      Printer.Canvas.Font.Size := 7;
      PrintIdx := PrintIdx + 6;
      Printer.Canvas.Font.Style := [fsBold];
      Printer.Canvas.TextOut(380, PrintIdx * PrintHeight,
        ListadoImpresion.Rows[J].strings[2]);
      PrintIdx := PrintIdx + 3;
      Printer.Canvas.Font.Size := 5;
      Printer.Canvas.TextOut(10, PrintIdx * PrintHeight, Txt_direccion.Text);
      Printer.Canvas.TextOut(0, PrintIdx * PrintHeight, '');
      Printer.EndDoc;
    End;
  End;
  ShowMessage('Proceso Finalizado...');
  BtnLimpia.Click;
  Nro_Etiquetas.Text := '1';
  P1.Checked := True;
end;

procedure TFrmImpresionMasivaCodigo.BtnLimpiaClick(Sender: TObject);
var
  i: Integer;
begin
  Busca.Text := '';

  for i := 1 to ListadoCodigos.RowCount do
  begin
    ListadoImpresion.Rows[i].Clear;
    ListadoImpresion.RowCount := ListadoImpresion.RowCount - 1;
  end;

end;

procedure TFrmImpresionMasivaCodigo.FormActivate(Sender: TObject);
Var
  Sg2, sg: TStringList;
  S, producto: String;
  i: Integer;
begin
  S := 'select * from conf_sistema';
  Archivos.qSS_QConf_sistema.Close;
  Archivos.qSS_QConf_sistema.sql.Clear;
  Archivos.qSS_QConf_sistema.sql.Add(S);
  Archivos.qSS_QConf_sistema.Open;
  Txt_direccion.Text := Archivos.qSS_QConf_sistema.FieldByName('direccion')
    .AsString + ' / Tel :' + Archivos.qSS_QConf_sistema.FieldByName
    ('Telefono').AsString;
  Txt_Nombre.Text := Archivos.qSS_QConf_sistema.FieldByName('nombre').AsString;
  Txt_local.Text := Archivos.qSS_QConf_sistema.FieldByName('Id_local').AsString;

  PorNombre.Checked := True;
  ListadoCodigos.ColWidths[0] := 45;
  ListadoCodigos.ColWidths[1] := 130;
  ListadoCodigos.ColWidths[2] := 120;

  ListadoImpresion.ColWidths[0] := 45;
  ListadoImpresion.ColWidths[1] := 130;
  ListadoImpresion.ColWidths[2] := 120;

  Sg2 := TStringList.Create;
  with Sg2 do
  begin
    Add('Id');
    Add('Producto');
    Add('Código');
  end;
  ListadoCodigos.Rows[0] := Sg2;
  ListadoImpresion.Rows[0] := Sg2;
  Sg2.free;

  qSS_QPCodigo.Close;
  qSS_QPCodigo.Open;

  for i := 1 to qSS_QPCodigo.RecordCount do
  begin
    Sg2 := TStringList.Create;
    with Sg2 do
    begin
      Add(qSS_QPCodigo.FieldByName('id_producto').AsString);

      if Trim(qSS_QPCodigo.FieldByName('descripcion').AsString) = '' then
      Begin
        S := 'Select descripcion from producto ' + 'where id_producto=' +
          qSS_QPCodigo.FieldByName('id_producto').AsString;
        Archivos.qSS_Q1.Close;
        Archivos.qSS_Q1.sql.Clear;
        Archivos.qSS_Q1.sql.Add(S);
        Archivos.qSS_Q1.Open;
        producto := Trim(Archivos.qSS_Q1.FieldByName('descripcion').AsString);
        if producto = '' then
          Add('Producto No Existe')
        Else
          Add(producto);
      End
      Else
      Begin
        Add(qSS_QPCodigo.FieldByName('descripcion').AsString);
      End;

      if qSS_QPCodigo.FieldByName('codigo').AsString.Length < 13 then
        Add('Error Código')
      Else
        Add(qSS_QPCodigo.FieldByName('codigo').AsString);
    end;

    ListadoCodigos.Rows[i] := Sg2;
    ListadoCodigos.RowCount := ListadoCodigos.RowCount + 1;
    Sg2.free;
    qSS_QPCodigo.Next;
  end;
  // ListadoCodigos.RowCount:= ListadoCodigos.RowCount-1;

  for i := 1 to 100 do
    Nro_Etiquetas.Items.Add(IntToStr(i));

  Nro_Etiquetas.Text := '1';
end;

procedure TFrmImpresionMasivaCodigo.IzquierdaClick(Sender: TObject);
var
  i: Integer;
begin
  if ListadoImpresion.row = 0 then
    exit;
  for i := ListadoImpresion.row to ListadoImpresion.RowCount - 1 do
  begin
    ListadoImpresion.Rows[i] := ListadoImpresion.Rows[i + 1];
  end;
  ListadoImpresion.RowCount := ListadoImpresion.RowCount - 1;
end;

procedure TFrmImpresionMasivaCodigo.ListadoCodigosDblClick(Sender: TObject);
var
  fila: TStringList;
  registro, filas: Integer;
  i: Integer;
  Codigo_agregar, codigo_comparar: String;
begin
  registro := ListadoCodigos.row;

  if registro = 0 then
    exit;

  if Trim(ListadoCodigos.Rows[registro].strings[2]) = 'Error Código' then
  begin
    ShowMessage('Existe un error, el código no es valido');
    exit;
  end;
  if Trim(ListadoCodigos.Rows[registro].strings[2]) = 'Error SIN NOMBRE' then
  begin
    ShowMessage('Existe un error, el Nombre no es valido');
    exit;
  end;

  Codigo_agregar := ListadoCodigos.Rows[registro].strings[0];
  for i := 1 to ListadoImpresion.RowCount do
  Begin
    codigo_comparar := ListadoImpresion.Rows[i].strings[0];
    if Trim(Codigo_agregar) = Trim(codigo_comparar) then
    begin
      Application.Title := 'Aviso';
      ShowMessage('El producto ' + ListadoCodigos.Rows[registro].strings[1] +
        ' ya fue agregado');
      exit;
    end;

  end;
  P1.Checked := True;
  filas := ListadoImpresion.RowCount;
  fila := TStringList.Create;
  with fila do
  begin
    Add(ListadoCodigos.Rows[registro].strings[0]);
    Add(ListadoCodigos.Rows[registro].strings[1]);
    Add(ListadoCodigos.Rows[registro].strings[2]);
  end;
  ListadoImpresion.Rows[filas] := fila;
  ListadoImpresion.RowCount := ListadoImpresion.RowCount + 1;
  fila.free;

end;

procedure TFrmImpresionMasivaCodigo.ListadoCodigosDrawCell(Sender: TObject;
  ACol, ARow: Integer; Rect: TRect; State: TGridDrawState);
Var
  S: String;
  Col3: Integer;
  max, min, critico: real;
  RectForText: TRect;
  Error: String;
begin
  Col3 := -1;
  Error := (Sender as TStringGrid).Cells[2, ARow];
  if Trim(Error) = 'Error Código' then
  begin
    FilPinta := ARow;
    ListadoCodigos.Canvas.Brush.Color := ClYellow;
    ListadoCodigos.Canvas.Font.Color := clBlack;
    ListadoCodigos.Canvas.FillRect(ListadoCodigos.CellRect(ACol, ARow));
    ListadoCodigos.Canvas.TextOut(Rect.Left + 3, Rect.Top + 5,
      ListadoCodigos.Cells[ACol, ARow]);
  end
end;

procedure TFrmImpresionMasivaCodigo.ListadoImpresionDblClick(Sender: TObject);
var
  i: Integer;
begin
  if ListadoImpresion.row = 0 then
    exit;
  for i := ListadoImpresion.row to ListadoImpresion.RowCount - 1 do
  begin
    ListadoImpresion.Rows[i] := ListadoImpresion.Rows[i + 1];
  end;
  ListadoImpresion.RowCount := ListadoImpresion.RowCount - 1;
end;

procedure TFrmImpresionMasivaCodigo.Nro_EtiquetasKeyPress(Sender: TObject;
  var Key: Char);
begin
  If not(Key in ['0' .. '9']) then
    Key := Chr(0);
end;

end.
