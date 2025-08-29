unit FrmCargaCliente1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, strutils, MaskUtils,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Imaging.pngimage,
  Vcl.ExtCtrls, Vcl.OleServer, ExcelXP, Vcl.Grids, Data.DB, ComObj,
  Vcl.XPMan, Vcl.DBLookup, Vcl.DBCtrls, Vcl.Mask, Vcl.ComCtrls, Excel2000,
  Data.Win.ADODB, Vcl.ImgList, System.ImageList, cxGraphics,
  dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmCargaClientes1 = class(TForm)
    GroupBox1: TGroupBox;
    Memo1: TMemo;
    Button1: TcxButton;
    Button2: TcxButton;
    GroupBox2: TGroupBox;
    Button4: TcxButton;
    Image1: TImage;
    btn_exporta: TcxButton;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    GroupBox3: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    RadioButton3: TRadioButton;
    Button3: TcxButton;
    Excel: TExcelApplication;
    CargaMethodo: TStringGrid;
    Query1: TADOQuery;
    XPManifest1: TXPManifest;
    FileOpenDialog1: TFileOpenDialog;
    OpenDialog1: TOpenDialog;
    DataEmpresa: TDataSource;
    QEmpresa: TADOQuery;
    CBX_empresa: TDBLookupComboBox;
    Label4: TLabel;
    Q1: TADOQuery;
    Button5: TcxButton;
    Login: TPanel;
    GroupBox4: TGroupBox;
    Button6: TcxButton;
    Button7: TcxButton;
    pass: TMaskEdit;
    user: TEdit;
    Label6: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    ProgressBar1: TProgressBar;
    Label9: TLabel;
    Label8: TLabel;
    cbcentrocosto: TDBLookupComboBox;
    DataSource1: TDataSource;
    QryCentroCosto: TADOQuery;
    Label10: TLabel;
    QryCentroCostoID_CENTROCOSTO: TAutoIncField;
    QryCentroCostoID_CLIENTE: TIntegerField;
    QryCentroCostoNOMBRE: TWideStringField;
    QryCentroCostoACTIVO: TIntegerField;
    QryCentroCostocodigo: TWideStringField;
    Query2: TADOQuery;
    MaskEdit1: TMaskEdit;
    btnactualizadeptos: TcxButton;
    ImageList1: TImageList;
    SaveDialog1: TSaveDialog;
    Memologuser: TMemo;

    procedure FormActivate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnactualizadeptosClick(Sender: TObject);
  private
    { Private declarations }

  public
    { Public declarations }
  Var
    avanzada: boolean;

    function LastId: Integer;
    function LogCargarancho(smemo: TStringList; sfile: string): boolean;
    procedure actualizodeptos;
  end;

var
  FrmCargaClientes1: TFrmCargaClientes1;

implementation

{$R *.dfm}

uses DmBD, DecGral, Main, Shared;

var
  usuario: string;

function Devuelve(rut: string): string;
var
  largo_rut, cantidad_ceros: Integer;
  rut_c_ceros, rut_x: string;
begin

  largo_rut := Length(trim(rut));
  rut_x := rut;
  cantidad_ceros := 9 - largo_rut;

  Case cantidad_ceros of

    9:
      rut_x := '000000000';

    8:
      begin
        rut_c_ceros := trim(rut_x);
        rut_x := '00000000' + rut_c_ceros;
      end;

    7:
      begin
        rut_c_ceros := trim(rut_x);
        rut_x := '0000000' + rut_c_ceros;
      end;

    6:
      begin
        rut_c_ceros := trim(rut_x);
        rut_x := '000000' + rut_c_ceros;
      end;

    5:
      begin
        rut_c_ceros := trim(rut_x);
        rut_x := '00000' + rut_c_ceros;
      end;

    4:
      begin
        rut_c_ceros := trim(rut_x);
        rut_x := '0000' + rut_c_ceros;
      end;

    3:
      begin
        rut_c_ceros := trim(rut_x);
        rut_x := '000' + rut_c_ceros;
      end;

    2:
      begin
        rut_c_ceros := trim(rut_x);
        rut_x := '00' + rut_c_ceros;
      end;

    1:
      begin
        rut_c_ceros := trim(rut_x);
        rut_x := '0' + rut_c_ceros;
      end;

  end;

  Devuelve := trim(rut_x);

end;

function Calcula_digito(rut: string): string;
var
  suma, c, resto, digito, i: Integer;
  caracter, valor_digito: string;

begin

   suma := 0;

   c := 4;

   for i := 1 to 9 do begin

      caracter := copy(trim(rut), i, 1);

      suma     := (strtoint(caracter) * c) + suma;

      if   c = 2
      then c := 8;

      c := c - 1;

   end;

   resto := suma mod 11;

   digito := 11 - resto;

   if   digito = 10
   then Calcula_digito := 'K'
   else
   if   digito = 11
   then Calcula_digito := '0'
   else Calcula_digito := inttostr(digito);

end;

function TFrmCargaClientes1.LastId: Integer;
begin

  Result := 0;

  ModuloBD.qSS1.Close;
  ModuloBD.qSS1.SQL.Text := 'select IDENT_CURRENT(' + QuotedStr('clientes') + ') as lastid';
  ModuloBD.qSS1.Open;

  Result := ModuloBD.qSS1.FieldByName('lastid').asinteger + 1;

end;

procedure TFrmCargaClientes1.actualizodeptos;
var
  i: Integer;
  scentrocosto, scartel, srut, sdv, s, s1, si, nombre, rut, nrotarjeta: String;
  cantidad, reg_duplicados: Integer;
  Hoja: _WorkSheet;
  valor: String;
  Excel, WrkS, WrkB: OLEVariant;
  Row, Col: Integer;
  Rows, Cols: Integer;
  ruta, tope_credito, Sobre_giro, tope_consumo: String;
  CI, empresa, convenio, rut_temp, tarjeta_tmp, dv_tmp, valid_r, cliente, ccen,
    id_con, dv, campos_error: String;
  Formato: boolean;
  hipo, norm, admin, opera, idcliente, PosDV, j, jj, xidfuncionario: Integer;
  rutvalido2, rutvalido, scodigo, NombreLog: string;
  json, Result: TextFile;
  formatorutcorrecto: boolean;
  memolog: TStringList;
begin
  ProgressBar1.StepIt;
  Label8.Caption := '';
  Formato := False;
  FormatSettings.DateSeparator := '-';
  FormatSettings.ShortDateFormat := 'yyyy-mm-dd';
  idcliente := 0;
  memolog := TStringList.Create;
  campos_error := '';
  Memo1.Lines.Add('Se Comienza la Carga de Departamentos');

  if OpenDialog1.Execute then
    ruta := OpenDialog1.FileName;

  if ruta = '' then
  begin
    Button1.Enabled := True;
    exit;
  end;

  NombreLog := ExtractFilePath(ParamStr(0)) + 'CargaFuncionarios-' +
    DateTimeToStr(date) + '.txt';

  AssignFile(Result, NombreLog);
{$I-}
  append(Result);
{$I+}
  if IOResult <> 0 then
    Rewrite(Result);
  ProgressBar1.StepIt;
  Writeln(Result, 'Operador ' + inttostr(operador) +
    ' Realiza carga de clientes');
  Writeln(Result, 'fecha :' + DateToStr(date) + ' Hora :' + TimeToStr(time) +
    ' Ubicacion ' + ruta);

  Excel := CreateOleObject('Excel.Application');
  WrkB := Excel.Workbooks.Open(ruta);

  WrkS := WrkB.Worksheets[1];
  Cols := WrkS.UsedRange.Columns.Count;
  Rows := WrkS.UsedRange.Rows.Count;
  Edit1.Text := inttostr(Rows - 1);

  if Cols <> 6 then
  begin
    Memo1.Lines.Add('Estructura CSV no es valida Cantidad de columnas');
    showmessage('La estructura del archivo no es valida');
    Writeln(Result, 'fecha :' + DateToStr(date) + ' Hora :' + TimeToStr(time) +
      'La estructura del Archivo no es Valida');
    Button1.Enabled := True;
    CloseFile(Result);
    exit;
  end;

  Label8.Caption := ruta;
  for Row := 0 to CargaMethodo.RowCount do
    CargaMethodo.Rows[Row].Clear;

  CargaMethodo.FixedRows := 0;
  CargaMethodo.FixedCols := 0;
  CargaMethodo.RowCount := Rows + 1;
  CargaMethodo.ColCount := Cols + 1;
  ProgressBar1.StepIt;
  for Row := 0 to CargaMethodo.RowCount do
    for Col := 0 to CargaMethodo.ColCount do
    begin
      CargaMethodo.Cells[Col, Row] := WrkS.Cells[Row + 1, Col + 1].Value;
      ProgressBar1.StepIt;
    end;

  if (UpperCase(CargaMethodo.Cells[0, 0]) <> 'NRO') then
  begin
    campos_error := campos_error + UpperCase(CargaMethodo.Cells[0, 0]) +
      ' por NRO';
    Formato := True;
  end;

  if (UpperCase(CargaMethodo.Cells[1, 0]) <> 'CODIGO') then
  begin
    campos_error := campos_error + UpperCase(CargaMethodo.Cells[1, 0]) +
      ' por CODIGO';
    Formato := True;
  end;

  if (UpperCase(CargaMethodo.Cells[2, 0]) <> 'GRADO') then
  begin
    campos_error := campos_error + UpperCase(CargaMethodo.Cells[2, 0]) +
      ' por GRADO';
    Formato := True;
  end;

  if (UpperCase(CargaMethodo.Cells[3, 0]) <> 'NOMBRE') then
  begin
    campos_error := campos_error + UpperCase(CargaMethodo.Cells[3, 0]) +
      ' por NOMBRE';
    Formato := True;
  end;

  if (UpperCase(CargaMethodo.Cells[4, 0]) <> 'RUT') then
  begin
    campos_error := campos_error + UpperCase(CargaMethodo.Cells[4, 0]) +
      ' por RUT';
    Formato := True;
  end;

  if (UpperCase(CargaMethodo.Cells[5, 0]) <> 'DEPARTAMENTO') then
  begin
    campos_error := campos_error + UpperCase(CargaMethodo.Cells[5, 0]) +
      ' por DEPARTAMENTO';
    Formato := True;
  end;

  if Formato = True then
  begin
    Application.Title := 'Aviso';
    showmessage
      ('Existe un error en la estructura del archivo, Nombre columnas');
    Memo1.Lines.Add('La estructura del archivo. No Corresponde');
    Memo1.Lines.Add('Error ' + campos_error);
    Writeln(Result, 'La estructura del archivo. No Corresponde');
    Writeln(Result, 'Error ' + campos_error);
    CloseFile(Result);
    ProgressBar1.StepIt;

    for Row := 0 to CargaMethodo.RowCount do
      CargaMethodo.Rows[Row].Clear;
    exit;
  end;

  Excel.Quit;
  Memo1.Lines.Add('Se Finaliza Carga de Departamentos');
  Writeln(Result, 'Se realiza la carga del archivo CSV');
  Button1.Enabled := False;

  // BY HSB  actualizo por si no existe algun funcionario en el archivo pero
  // si se encuentra en la tabla clientes

  for i := 1 to CargaMethodo.RowCount do
  begin
    ProgressBar1.StepIt;
    if CargaMethodo.Rows[i].Strings[4] <> '' then
    begin

      // BY HSB
      srut := '';
      sdv := '';
      scodigo := '';
      scentrocosto := '';

      // BY HSB aqui va la verificacion de la nueva columna departamento
      s1 := 'select ID_CENTROCOSTO, NOMBRE from centro_costo where NOMBRE=' +
        QuotedStr(trim(CargaMethodo.Rows[i].Strings[5]));
      ModuloBD.qSS_Query1.Close;
      ModuloBD.qSS_Query1.SQL.Clear;
      ModuloBD.qSS_Query1.SQL.Add(s1);
      ModuloBD.qSS_Query1.Open;

      // BY HSB si no existe el departamento se agrega en tabla centro_costo
      if ModuloBD.qSS_Query1.RecordCount = 0 then
      begin

        Query2.Close;
        Query2.SQL.Text :=
          'select ID,ID_FUNCIONARIO from funcionario where ID_FUNCIONARIO=' +
          QuotedStr(CargaMethodo.Rows[i].Strings[1]);
        Query2.Open;

        if Query2.RecordCount > 0 then
          xidfuncionario := Query2.FieldByName('ID').asinteger
        else
          xidfuncionario := 0;

        s1 := 'INSERT INTO centro_costo (ID_CLIENTE,NOMBRE,ACTIVO,codigo) ' +
          ' VALUES (' + inttostr(xidfuncionario) + ',' +
          QuotedStr(trim(CargaMethodo.Rows[i].Strings[5])) + ',' + inttostr(1) +
          ',' + QuotedStr('') + ')';
        ModuloBD.qSS_Query1.SQL.Clear;
        ModuloBD.qSS_Query1.SQL.Add(s1);
        ModuloBD.qSS_Query1.ExecSQL;

      end;

      s1 := 'select ID_CENTROCOSTO, NOMBRE from centro_costo where NOMBRE=' +
        QuotedStr(trim(CargaMethodo.Rows[i].Strings[5]));
      ModuloBD.qSS_Query1.Close;
      ModuloBD.qSS_Query1.SQL.Clear;
      ModuloBD.qSS_Query1.SQL.Add(s1);
      ModuloBD.qSS_Query1.Open;

    end;
  end;

  CloseFile(Result);
  LogCargarancho(memolog, ruta);
  s := ' INSERT INTO operador_transaccion (ID_OPERADOR,LOGIN,ID_TIPO_REGISTRO,'
    + 'FECHA,OBSERVACION,HORA) VALUES (' + inttostr(operador) + ',' + '''' +
    MainForm.Login + ''',' + '999,' + '''' + fechabd(date) + ''',' +
    '''Carga masiva de clientes(Rancho) Archivo: ' + ruta + ''',' + '''' +
    TimeToStr(time) + ''')';

  PQueryADO(ModuloBD.qSS, s, 'e', 'Carga Departamentos');

  ProgressBar1.StepIt;

  memolog.Free;
  Application.Title := 'Aviso';
  showmessage('Carga Finalizada.....');
  QryCentroCosto.Close;
  QryCentroCosto.Open;
  Button1.Enabled := True;

end;

procedure TFrmCargaClientes1.btnactualizadeptosClick(Sender: TObject);
begin
  actualizodeptos;
end;

procedure TFrmCargaClientes1.Button1Click(Sender: TObject);
var

  i, cantidad, reg_duplicados, Row, Col, Rows, Cols, hipo, norm, admin, opera, idcliente, PosDV,
  j, jj, xidfuncionario : Integer;

  scentrocosto, scartel, srut, sdv, s, s1, si, nombre, rut, nrotarjeta, valor, ruta, tope_credito, Sobre_giro,
  tope_consumo, CI, empresa, convenio, rut_temp, tarjeta_tmp, dv_tmp, valid_r, cliente, ccen, id_con, dv,
  campos_error, scentrocostoxls, rutvalido2, rutvalido, scodigo, NombreLog : string;

  Hoja : _WorkSheet;

  Excel, WrkS, WrkB : OLEVariant;

  Formato, crearlogusuario, formatorutcorrecto : boolean;

  json, Result : TextFile;

  memolog : TStringList;

begin

   ProgressBar1.StepIt;

   Label8.Caption  := '';
   crearlogusuario := False;
   Formato         := False;

   FormatSettings.DateSeparator   := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   idcliente    := 0;
   memolog      := TStringList.Create;
   campos_error := '';

   Memo1.Lines.Add('Se Comienza Carga de CSV Clientes');

   if   OpenDialog1.Execute
   then ruta := OpenDialog1.FileName;

   if ruta = '' then begin

      Button1.Enabled := True;
      exit;

   end;

   NombreLog := ExtractFilePath(ParamStr(0)) + 'CargaFuncionarios-' +  DateTimeToStr(date) + '.txt';

   AssignFile(Result, NombreLog);
      {$I-}

   append(Result);
      {$I+}

   if   IOResult <> 0
   then Rewrite(Result);

   ProgressBar1.StepIt;

   Writeln(Result, 'Operador ' + inttostr(operador) + ' Realiza carga de clientes');
   Writeln(Result, 'fecha :' + DateToStr(date) + ' Hora :' + TimeToStr(time) + ' Ubicacion ' + ruta);

   Excel := CreateOleObject('Excel.Application');
   WrkB  := Excel.Workbooks.Open(ruta);
   WrkS  := WrkB.Worksheets[1];
   Cols  := WrkS.UsedRange.Columns.Count;
   Rows  := WrkS.UsedRange.Rows.Count;

   Edit1.Text := inttostr(Rows - 1);

   if Cols <> 6 then begin

      Memo1.Lines.Add('Estructura CSV no es valida Cantidad de columnas');

      showmessage('La estructura del archivo no es valida');

      Writeln(Result, 'fecha :' + DateToStr(date) + ' Hora :' + TimeToStr(time) + 'La estructura del Archivo no es Valida');

      Button1.Enabled := True;

      CloseFile(Result);

      exit;

   end;

   Label8.Caption := ruta;

   for Row := 0 to CargaMethodo.RowCount
   do  CargaMethodo.Rows[Row].Clear;

   CargaMethodo.FixedRows := 0;
   CargaMethodo.FixedCols := 0;
   CargaMethodo.RowCount  := Rows + 1;
   CargaMethodo.ColCount  := Cols + 1;

   ProgressBar1.StepIt;

   for Row := 0 to CargaMethodo.RowCount do

   for Col := 0 to CargaMethodo.ColCount do begin

      CargaMethodo.Cells[Col, Row] := WrkS.Cells[Row + 1, Col + 1].Value;

      ProgressBar1.StepIt;

   end;

   Memologuser.Clear;

   for i := 1 to Rows - 1 do begin

      if (CargaMethodo.Cells[0, i] = '') or (CargaMethodo.Cells[1, i] = '') or (CargaMethodo.Cells[2, i] = '') or (CargaMethodo.Cells[3, i] = '') or
         (CargaMethodo.Cells[4, i] = '') then begin

         Memologuser.Lines.Add(FormatDateTime('yyyy-mm-dd', date) + ' '
                             + FormatDateTime('HH:nn:ss', time)
                             + ' -> La linea ' + inttostr(i)
                             + ' contiene una columna vacia');

         crearlogusuario := True;

      end;

   end;

   if (UpperCase(CargaMethodo.Cells[0, 0]) <> 'NRO') then begin

      campos_error := campos_error + UpperCase(CargaMethodo.Cells[0, 0]) + ' por NRO';

      Formato := True;

   end;

   if (UpperCase(CargaMethodo.Cells[1, 0]) <> 'CODIGO') then begin

      campos_error := campos_error + UpperCase(CargaMethodo.Cells[1, 0]) + ' por CODIGO';

      Formato := True;

   end;

   if (UpperCase(CargaMethodo.Cells[2, 0]) <> 'GRADO') then begin

      campos_error := campos_error + UpperCase(CargaMethodo.Cells[2, 0]) + ' por GRADO';

      Formato := True;

   end;

   if (UpperCase(CargaMethodo.Cells[3, 0]) <> 'NOMBRE') then begin

      campos_error := campos_error + UpperCase(CargaMethodo.Cells[3, 0]) + ' por NOMBRE';

      Formato := True;

   end;

   if (UpperCase(CargaMethodo.Cells[4, 0]) <> 'RUT') then begin

      campos_error := campos_error + UpperCase(CargaMethodo.Cells[4, 0]) + ' por RUT';

      Formato := True;

   end;

   if (UpperCase(CargaMethodo.Cells[5, 0]) <> 'DEPARTAMENTO') then begin

      campos_error := campos_error + UpperCase(CargaMethodo.Cells[5, 0]) + ' por DEPARTAMENTO';

      Formato := True;

   end;

   if Formato = True then begin

      Application.Title := 'Aviso';

      showmessage('Existe un error en la estructura del archivo, Nombre columnas');

      Memo1.Lines.Add('La estructura del archivo. No Corresponde');

      Memo1.Lines.Add('Error ' + campos_error);

      Writeln(Result, 'La estructura del archivo. No Corresponde');

      Writeln(Result, 'Error ' + campos_error);

      CloseFile(Result);

      ProgressBar1.StepIt;

      for Row := 0 to CargaMethodo.RowCount
      do  CargaMethodo.Rows[Row].Clear;

      exit;

   end;

   Excel.Quit;

   Memo1.Lines.Add('Se Finaliza Carga de CSV Clientes');

   Writeln(Result, 'Se realiza la carga del archivo CSV');

   Button1.Enabled := False;

   // BY HSB  actualizo por si no existe algun funcionario en el archivo pero
   // si se encuentra en la tabla clientes

   s := 'UPDATE clientes set DERECHO_RANCHO=0';

   Query1.Close;
   Query1.SQL.Clear;
   Query1.SQL.Add(s);
   Query1.ExecSQL;

   for i := 1 to CargaMethodo.RowCount do begin

      ProgressBar1.StepIt;

      if (CargaMethodo.Rows[i].Strings[0] <> '') and (CargaMethodo.Rows[i].Strings[1] <> '') and (CargaMethodo.Rows[i].Strings[2] <> '') and
         (CargaMethodo.Rows[i].Strings[3] <> '') and (CargaMethodo.Rows[i].Strings[4] <> '') then begin

         // BY HSB
         srut         := '';
         sdv          := '';
         scodigo      := '';
         scentrocosto := '';

         // BY HSB aqui va la verificacion de la nueva columna departamento
         s1 := 'select ID_CENTROCOSTO, NOMBRE from centro_costo where NOMBRE=' + QuotedStr(trim(CargaMethodo.Rows[i].Strings[5]));

         ModuloBD.qSS_Query1.Close;
         ModuloBD.qSS_Query1.SQL.Clear;
         ModuloBD.qSS_Query1.SQL.Add(s1);
         ModuloBD.qSS_Query1.Open;

         // BY HSB si no existe el departamento se agrega en tabla centro_costo
         if ModuloBD.qSS_Query1.RecordCount = 0 then begin

            Query2.Close;
            Query2.SQL.Text := 'select ID,ID_FUNCIONARIO from funcionario where ID_FUNCIONARIO=' + QuotedStr(CargaMethodo.Rows[i].Strings[1]);
            Query2.Open;

            if   Query2.RecordCount > 0
            then xidfuncionario := Query2.FieldByName('ID').asinteger
            else xidfuncionario := 0;

            s1 := 'INSERT INTO centro_costo (ID_CLIENTE, NOMBRE, ACTIVO, codigo) VALUES ('
                + inttostr(xidfuncionario) + ','
                + QuotedStr(trim(CargaMethodo.Rows[i].Strings[5])) + ','
                + inttostr(1) + ','
                + QuotedStr('')
                + ')';

            ModuloBD.qSS_Query1.SQL.Clear;
            ModuloBD.qSS_Query1.SQL.Add(s1);
            ModuloBD.qSS_Query1.ExecSQL;

         end;

         s1 := 'select ID_CENTROCOSTO, NOMBRE from centro_costo where NOMBRE=' + QuotedStr(trim(CargaMethodo.Rows[i].Strings[5]));

         ModuloBD.qSS_Query1.Close;
         ModuloBD.qSS_Query1.SQL.Clear;
         ModuloBD.qSS_Query1.SQL.Add(s1);
         ModuloBD.qSS_Query1.Open;

         scentrocosto := inttostr(ModuloBD.qSS_Query1.FieldByName('ID_CENTROCOSTO').asinteger);

         // BY HSB aqui va la verificacion del formato del rut
         rutvalido := AnsiReplaceStr(trim(CargaMethodo.Rows[i].Strings[4]), '-', '');

         if (CheckRut2(rutvalido)) and (pos('-', CargaMethodo.Rows[i].Strings[4]) > 0) then begin

            scodigo := AnsiReplaceStr(CargaMethodo.Rows[i].Strings[1], '-', '');
            PosDV   := AnsiPos('-', CargaMethodo.Rows[i].Strings[4]);

            if PosDV > 1 then begin

               srut := copy(CargaMethodo.Rows[i].Strings[4], 1, PosDV - 1);
               sdv  := copy(CargaMethodo.Rows[i].Strings[4], Length(CargaMethodo.Rows[i].Strings[4]), 1);

            end;

            Query1.Close;
            Query1.SQL.Clear;
            s := 'Select rut from clientes where rut=' + QuotedStr(srut);
            Query1.SQL.Add(s);
            Query1.Open;

            if Query1.RecordCount = 0 then begin

               Query2.Close;
               Query2.SQL.Text := 'select ID,ID_FUNCIONARIO from funcionario where ID_FUNCIONARIO=' + QuotedStr(CargaMethodo.Rows[i].Strings[1]);
               Query2.Open;

               if   Query2.RecordCount > 0
               then xidfuncionario := Query2.FieldByName('ID').asinteger
               else xidfuncionario := 0;

               s := 'INSERT INTO clientes (rut,id_padre,id_funcionario,direccion, comuna, ciudad,id_convenio,telefono_casa,cdiario,id_centrocosto,actividad,nombre,codigo_funcionario, grado_funcionario,observaciones,fecha_ingreso,dv,DERECHO_RANCHO,tipo,activo) '
                  + ' VALUES ('
                  + QuotedStr(srut) + ','
                  + '1,'
                  + inttostr(xidfuncionario) + ','
                  + QuotedStr('S/D') + ','
                  + QuotedStr('S/C') + ','
                  + QuotedStr('S/C') + ','
                  + '1' + ','
                  + QuotedStr('9999999999') + ','
                  + '1' + ','
                  + scentrocosto + ','
                  + QuotedStr('FUNCIONARIO CARABINEROS') + ','
                  + QuotedStr(CargaMethodo.Rows[i].Strings[3]) + ','
                  + QuotedStr(scodigo) + ','
                  + QuotedStr(CargaMethodo.Rows[i].Strings[2]) + ','
                  + QuotedStr('INGRESADO DESDE SINCRO') + ','
                  + QuotedStr(DateToStr(date)) + ','
                  + QuotedStr(sdv) + ','
                  + '1' + ','
                  + QuotedStr('Empleado') + ','
                  + '1'
                  + ')';

               scartel := 'inserto';

            end
            else begin

               s := 'UPDATE clientes set nombre=' + QuotedStr(CargaMethodo.Rows[i].Strings[3])
                  + ',codigo_funcionario= ' + QuotedStr(scodigo)
                  + ', grado_funcionario=' + QuotedStr(CargaMethodo.Rows[i].Strings[2])
                  + ',id_centrocosto=' + scentrocosto
                  + ',DERECHO_RANCHO=1'
                  + ',Tipo=' + QuotedStr('Empleado')
                  + ',cdiario=1'
                  + ' where rut=' + QuotedStr(srut);

              scartel := 'modifico';

            end;

            memolog.Add(srut + ' ' + CargaMethodo.Rows[i].Strings[3]);

            Query1.Close;
            Query1.SQL.Clear;
            Query1.SQL.Add(s);
            Query1.ExecSQL;

            Memo1.Lines.Add('Se ' + scartel + ' cliente ' + CargaMethodo.Rows[i].Strings[3]);

         end
         else begin

            Memologuser.Lines.Add(FormatDateTime('yyyy-mm-dd', date) + ' '
                                + FormatDateTime('HH:nn:ss', time)
                                + ' -> RUT: ' + CargaMethodo.Rows[i].Strings[4]
                                + ' invalido');

            crearlogusuario := True;

         end;

      end;

   end;

   CloseFile(Result);

   LogCargarancho(memolog, ruta);

   s := 'INSERT INTO operador_transaccion (ID_OPERADOR, LOGIN, ID_TIPO_REGISTRO, FECHA, OBSERVACION, HORA) VALUES ('
      + inttostr(operador) + ','
      + '''' + MainForm.Login + ''','
      + '999,'
      + '''' + fechabd(date) + ''','
      + '''Carga masiva de clientes(Rancho) Archivo: ' + ruta + ''','
      + '''' + TimeToStr(time) + ''')';

   PQueryADO(ModuloBD.qSS, s, 'e', 'Carga Funcionarios');

   ProgressBar1.StepIt;

   if crearlogusuario then begin

      showmessage('Se detectaron errores en la carge del archivo. A continuacion seleccione la ruta donde grabar el archivo de errores.');

      SaveDialog1.FileName := 'Errores.txt';

      if SaveDialog1.Execute then begin

         Memologuser.Lines.SaveToFile(SaveDialog1.FileName);

         showmessage('Se Genero el archivo :' + SaveDialog1.FileName);

         crearlogusuario := False;
         memolog.Clear;

      end;

   end;

   memolog.Free;

   ProgressBar1.Position := 0;

   Application.Title := 'Aviso';

   showmessage('Carga Finalizada.....');

   Button1.Enabled := True;

end;

procedure TFrmCargaClientes1.Button4Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmCargaClientes1.Button5Click(Sender: TObject);
var
  NombreLog, s: String;
  Result: TextFile;
begin
  /// ///// RESPALDO TABLA CREDITO CLIENTE
  ///
  ///

  s := 'Select count(id_cliente) as clientes from clientes_hist';
  Query1.Close;
  Query1.SQL.Clear;
  Query1.SQL.Add(s);
  Query1.Open;

  if Query1.FieldByName('clientes').asinteger = 0 then
  begin
    Memo1.Lines.Add('No existen datos para traspasar');
    exit;
  end;

  s := 'Select count(id_credito) as clientes from credito_cliente_hist';
  Query1.Close;
  Query1.SQL.Clear;
  Query1.SQL.Add(s);
  Query1.Open;

  if Query1.FieldByName('clientes').asinteger = 0 then
  begin
    Memo1.Lines.Add('No existen datos para traspasar');
    exit;
  end;

  s := 'Select count(id_centrocosto) as clientes from centro_costo_hist';
  Query1.Close;
  Query1.SQL.Clear;
  Query1.SQL.Add(s);
  Query1.Open;

  if Query1.FieldByName('clientes').asinteger = 0 then
  begin
    Memo1.Lines.Add('No existen datos para traspasar');
    exit;
  end;

  ProgressBar1.StepIt;
  NombreLog := ExtractFilePath(ParamStr(0)) + 'CargaMasivaClientes-' +
    DateTimeToStr(date) + '.txt';

  AssignFile(Result, NombreLog);
{$I-}
  append(Result);
{$I+}
  if IOResult <> 0 then
    Rewrite(Result);
  Application.Title := 'Aviso';
  if MessageDlg('¿ESTÁ SEGURO DE VOLVER A UN ESTADO ANTERIOR?', mtCustom,
    [mbYes, mbNo], 0) = mrNo then
  begin
    Button1.Enabled := True;
    exit;
  end;

  Writeln(Result, 'Operador ' + usuario + ' reintegra datos historicos');
  s := 'delete from credito_cliente';
  Q1.SQL.Clear;
  Q1.SQL.Add(s);
  Q1.ExecSQL;
  Writeln(Result, 'Se elimina tabla credito cliente');
  Memo1.Lines.Add('Se comienza el respaldo Credito Cliente');
  ProgressBar1.StepIt;
  s := ' insert into credito_cliente select * from credito_cliente_hist';
  Q1.SQL.Clear;
  Q1.SQL.Add(s);
  try
    Q1.ExecSQL;
  except
    on E: Exception do
    begin
      showmessage('Error al transferir datos a la tabla movart_hist.' + chr(13)
        + E.Message);
      s := ' rollback;';
      Q1.SQL.Clear;
      Q1.SQL.Add(s);
      Q1.ExecSQL;
      exit;
    end;
  end;
  Memo1.Lines.Add('Finaliza respaldo Credito Cliente');
  Memo1.Lines.Add('Se elimina informacion historica');

  s := 'delete from credito_cliente_hist';
  Q1.SQL.Clear;
  Q1.SQL.Add(s);
  Q1.ExecSQL;
  Memo1.Lines.Add('Limpieza tabla Credito');
  ProgressBar1.StepIt;
  /// ///////// RESPALDO CLIENTES
  ///
  s := 'delete from clientes where tipo<>"Empresa"';
  Q1.SQL.Clear;
  Q1.SQL.Add(s);
  Q1.ExecSQL;
  ProgressBar1.StepIt;
  Memo1.Lines.Add('Se comienza el respaldo Cliente');
  s := ' insert into clientes select * from clientes_hist';
  Q1.SQL.Clear;
  Q1.SQL.Add(s);
  try
    Q1.ExecSQL;
  except
    on E: Exception do
    begin
      showmessage('Error al transferir datos a la tabla movart_hist.' + chr(13)
        + E.Message);
      s := ' rollback;';
      Q1.SQL.Clear;
      Q1.SQL.Add(s);
      Q1.ExecSQL;
      exit;
    end;
  end;
  Memo1.Lines.Add('Finaliza respaldo Cliente');
  Memo1.Lines.Add('Se elimina informacion historica');
  s := 'delete from clientes_hist';
  Q1.SQL.Clear;
  Q1.SQL.Add(s);
  Q1.ExecSQL;
  Memo1.Lines.Add('Limpieza tabla Credito');
  Writeln(Result, 'Se elimina tabla credito cliente historica');
  /// ///////// RESPALDO CLIENTES
  ///
  s := 'delete from centro_costo';
  Q1.SQL.Clear;
  Q1.SQL.Add(s);
  Q1.ExecSQL;
  ProgressBar1.StepIt;
  Memo1.Lines.Add('Se comienza el respaldo Credito Cliente');
  s := ' insert into centro_costo select * from centro_costo_hist';
  Q1.SQL.Clear;
  Q1.SQL.Add(s);
  try
    Q1.ExecSQL;
  except
    on E: Exception do
    begin
      showmessage('Error al transferir datos a la tabla movart_hist.' + chr(13)
        + E.Message);
      s := ' rollback;';
      Q1.SQL.Clear;
      Q1.SQL.Add(s);
      Q1.ExecSQL;
      exit;
    end;
  end;
  Memo1.Lines.Add('Finaliza respaldo Centro Costo');
  Memo1.Lines.Add('Se elimina informacion historica');
  s := 'delete from centro_costo_hist';
  Q1.SQL.Clear;
  Q1.SQL.Add(s);
  Q1.ExecSQL;
  Memo1.Lines.Add('Limpieza tabla Centro Costo');
  Writeln(Result, 'Se elimina tabla Centro Costo');
  ProgressBar1.StepIt;
  Application.Title := 'Aviso';
  showmessage('Traspaso historico finalizado..');
  CloseFile(Result);
end;

procedure TFrmCargaClientes1.Button6Click(Sender: TObject);
var
  s: String;
begin

  if (pass.Text = '') or (user.Text = '') then
  begin
    Application.Title := 'Aviso';
    showmessage('Usuario y/o Clave no son validas');
    exit;
  end;

  s := 'Select nombre from operador where clave=' + QuotedStr(pass.Text) +
    ' and login=' + QuotedStr(user.Text);
  Query1.Close;
  Query1.SQL.Clear;
  Query1.SQL.Add(s);
  Query1.Open;

  if not Query1.Eof then
  begin
    usuario := Query1.FieldByName('nombre').AsString;
    Login.SendToBack;
    Button1.Enabled := True;
    Button5.Enabled := True;
  end
  else
  begin
    showmessage('Usuario no valido');
    exit;
  end;

end;

procedure TFrmCargaClientes1.Button7Click(Sender: TObject);
begin
  Login.SendToBack;
  Close;
end;

procedure TFrmCargaClientes1.FormActivate(Sender: TObject);
begin
  FormatSettings.DateSeparator := '-';
  FormatSettings.ShortDateFormat := 'dd-mm-yyyy';
  Memo1.Clear;
end;

procedure TFrmCargaClientes1.FormShow(Sender: TObject);
var
  s: string;
begin
  Label10.Visible := False;
  cbcentrocosto.Visible := False;
  { QryCentroCosto.Close;
    QryCentroCosto.SQL.Text := 'select * from centro_costo where activo=1';
    QryCentroCosto.Open;
    cbcentrocosto.KeyValue := QryCentroCostoID_CENTROCOSTO.Value; }
end;

function TFrmCargaClientes1.LogCargarancho(smemo: TStringList;
  sfile: string): boolean;
Var
  ArchLog: TextFile;
  NombreLog: String;
begin

  NombreLog := ExtractFilePath(ParamStr(0)) + 'LogCARGAFUNCIONARIOS.txt';
  AssignFile(ArchLog, NombreLog);
{$I-}
  append(ArchLog);
{$I+}
  if IOResult <> 0 then
    Rewrite(ArchLog);

  Writeln(ArchLog, 'Archivo:  ' + sfile);
  Writeln(ArchLog, 'ID Operador:  ' + inttostr(operador));
  Writeln(ArchLog, 'Login:  ' + MainForm.Login);
  Writeln(ArchLog, 'Fecha:' + FormatDateTime('dd/mm/yyyy', date));
  Writeln(ArchLog, 'Hora:' + FormatDateTime('HH:nn:ss', time));
  Writeln(ArchLog, 'Carga de funcionarios para rancho: ');
  Writeln(ArchLog, smemo.Text);
  Writeln(ArchLog,
    '--------------------------------------------------------------------------------------');
  CloseFile(ArchLog);

end;

end.
