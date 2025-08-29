unit FrmCargaCliente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, strutils, MaskUtils,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Imaging.pngimage,
  Vcl.ExtCtrls, Vcl.OleServer, ExcelXP, Vcl.Grids, Data.DB, ComObj,
  Vcl.XPMan, Vcl.DBLookup, Vcl.DBCtrls, Vcl.Mask, Vcl.ComCtrls, Excel2000,
  Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons, dxSkinsCore, dxSkinBasic, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinTheBezier, dxSkinValentine, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint, dxSkinWXI, dxSkinXmas2008Blue;

type
  TFrmCargaClientes = class(TForm)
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
    Query3: TADOQuery;
    Qryvalores: TADOQuery;
    Query4: TADOQuery;
    Query5: TADOQuery;
    Memologuser: TMemo;
    SaveDialog1: TSaveDialog;
    mrutaarch: TMemo;

    procedure FormActivate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }

  public
    { Public declarations }
  Var
    avanzada: boolean;
    errores: integer;
    function LastId: Integer;
    function LogCargarancho(smemo: TStringList; sfile: string): boolean;
    function diadelasemana: string;

  end;

var
  FrmCargaClientes: TFrmCargaClientes;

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
  for i := 1 to 9 do
  begin
    caracter := copy(trim(rut), i, 1);
    suma := (strtoint(caracter) * c) + suma;
    if c = 2 then
      c := 8;
    c := c - 1;
  end;
  resto := suma mod 11;
  digito := 11 - resto;
  if digito = 10 then
    Calcula_digito := 'K'
  else if digito = 11 then
    Calcula_digito := '0'
  else
    Calcula_digito := inttostr(digito);
end;

function TFrmCargaClientes.LastId: Integer;
begin
  Result := 0;
  ModuloBD.qSS1.Close;
  ModuloBD.qSS1.SQL.Text := 'select IDENT_CURRENT(' + QuotedStr('clientes') + ') as lastid';
  ModuloBD.qSS1.Open;
  Result := ModuloBD.qSS1.FieldByName('lastid').asinteger + 1;

end;

procedure TFrmCargaClientes.Button1Click(Sender: TObject);
var

   i, cantdias, ndiacbxdias, ndiaactual, Row, Col, Rows, Cols, cantidad, reg_duplicados,
   hipo, norm, admin, opera, idcliente, PosDV, j, jj, xidfuncionario, cantranchosnorm,
   cantfilas, cantranchoshipo: Integer;

   scentrocosto, scartel, srut, sdv, s, s1, si, nombre, rut, nrotarjeta, valor, ruta, tope_credito,
   Sobre_giro, tope_consumo, CI, empresa, convenio, rut_temp, tarjeta_tmp, dv_tmp, valid_r, cliente,
   ccen, xdias, id_con, dv, campos_error, xvalor, sdia, xdia, rutvalido2, rutvalido, scodigo,
   NombreLog: string;

   fechaactu: TDateTime;

   Hoja: _WorkSheet;

   Excel, WrkS, WrkB: OLEVariant;

   Formato, crearlogusuario, formatorutcorrecto : boolean;

   json, Result: TextFile;

   stdias, memolog: TStringList;

   LongDayNames: array [1 .. 7] of string;

begin

   Memologuser.Visible := False;

   Memologuser.SendToBack;

   CargaMethodo.Visible := False;

   CargaMethodo.SendToBack;

   ProgressBar1.StepIt;

  mrutaarch.ReadOnly:=false;
  mrutaarch.Lines.Clear ;
  mrutaarch.ReadOnly:=true;

   Formato := False;

   crearlogusuario := False;

   stdias := TStringList.Create;

   FormatSettings.DateSeparator := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   idcliente := 0;

   memolog := TStringList.Create;

   campos_error := '';

   Memo1.Lines.Add('Se Comienza Carga de CSV Clientes');

   cantranchosnorm := 0;
   cantranchoshipo := 0;
   cantfilas := 0;

   if   OpenDialog1.Execute
   then ruta := OpenDialog1.FileName;

   if ruta = '' then begin

      Button1.Enabled := True;
      exit;

   end;

   NombreLog := ExtractFilePath(ParamStr(0)) + 'CargaFuncionarios-' + DateTimeToStr(date) + '.txt';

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

   WrkB := Excel.Workbooks.Open(ruta);

   WrkS := WrkB.Worksheets[1];
   Cols := WrkS.UsedRange.Columns.Count;

   for i := 1 to WrkS.UsedRange.Rows.Count do begin

      xvalor := WrkS.Cells[i + 1, 1].Value;

      if   xvalor <> ''
      then inc(cantfilas)
      else break;

      ProgressBar1.StepIt;

   end;

   Rows := cantfilas;
   Edit1.Text := inttostr(Rows);

   if Cols <> 15 then begin

      Memo1.Lines.Add('Estructura CSV no es valida Cantidad de columnas');

      showmessage('La estructura del archivo no es valida');

      Writeln(Result, 'fecha :' + DateToStr(date) + ' Hora :' + TimeToStr(time)
                     +'La estructura del Archivo no es Valida');

      Button1.Enabled := True;

      CloseFile(Result);

      exit;

   end;

  mrutaarch.ReadOnly:=false;
  mrutaarch.Lines.Text := ruta;
  mrutaarch.ReadOnly:=true;


   for Row := 0 to CargaMethodo.RowCount
   do  CargaMethodo.Rows[Row].Clear;

   CargaMethodo.FixedRows := 0;
   CargaMethodo.FixedCols := 0;
   CargaMethodo.RowCount := Rows + 1;
   CargaMethodo.ColCount := Cols + 1;

   ProgressBar1.StepIt;

   for Row := 0 to CargaMethodo.RowCount do begin

      for Col := 0 to CargaMethodo.ColCount do begin

         CargaMethodo.Cells[Col, Row] := WrkS.Cells[Row + 1, Col + 1].Value;

         ProgressBar1.StepIt;

      end;

   end;

   Memologuser.Clear;

   for i := 1 to Rows - 1 do begin

      if (CargaMethodo.Cells[0, i] = '') or (CargaMethodo.Cells[1, i] = '') or
         (CargaMethodo.Cells[2, i] = '') or (CargaMethodo.Cells[3, i] = '') or
         (CargaMethodo.Cells[4, i] = '')
      then begin

         Memologuser.Lines.Add(FormatDateTime('yyyy-mm-dd', date) + ' ' + FormatDateTime('HH:nn:ss', time) + ' -> La linea '
                                              + inttostr(i) + ' contiene una columna vacia');

         crearlogusuario := True;

      end;

   end;

   if (UpperCase(CargaMethodo.Cells[0, 0]) <> 'NRO') then begin

      campos_error := campos_error + UpperCase(CargaMethodo.Cells[0, 0]) + ' por NRO';
      Formato := True;

   end;

   if (UpperCase(CargaMethodo.Cells[1, 0]) <> 'CODIGO') then begin

      campos_error := campos_error + UpperCase(CargaMethodo.Cells[1, 0]) +  ' por CODIGO';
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

   if (UpperCase(CargaMethodo.Cells[6, 0]) <> 'DIETA') then begin

      campos_error := campos_error + UpperCase(CargaMethodo.Cells[6, 0]) + ' por DIETA';
      Formato := True;

   end;

   if (UpperCase(CargaMethodo.Cells[7, 0]) <> 'TIPO') then begin

      campos_error := campos_error + UpperCase(CargaMethodo.Cells[7, 0]) + ' por TIPO';
      Formato := True;

   end;

   if (UpperCase(CargaMethodo.Cells[8, 0]) <> 'DOM') then begin

      campos_error := campos_error + UpperCase(CargaMethodo.Cells[8, 0]) + ' por DIA DOM';
      Formato := True;

   end;

   if (UpperCase(CargaMethodo.Cells[9, 0]) <> 'LUN') then begin

      campos_error := campos_error + UpperCase(CargaMethodo.Cells[9, 0]) + ' por DIA LUN';
      Formato := True;

   end;

   if (UpperCase(CargaMethodo.Cells[10, 0]) <> 'MAR') then begin

      campos_error := campos_error + UpperCase(CargaMethodo.Cells[10, 0]) + ' por DIA MAR';
      Formato := True;

   end;

   if (UpperCase(CargaMethodo.Cells[11, 0]) <> 'MIE') then begin

      campos_error := campos_error + UpperCase(CargaMethodo.Cells[11, 0]) + ' por DIA MIE';
      Formato := True;

   end;

   if (UpperCase(CargaMethodo.Cells[12, 0]) <> 'JUE') then begin

      campos_error := campos_error + UpperCase(CargaMethodo.Cells[12, 0]) + ' por DIA JUE';
      Formato := True;

   end;

   if (UpperCase(CargaMethodo.Cells[13, 0]) <> 'VIE') then begin

      campos_error := campos_error + UpperCase(CargaMethodo.Cells[13, 0]) + ' por DIA VIE';
      Formato := True;

   end;

   if (UpperCase(CargaMethodo.Cells[14, 0]) <> 'SAB') then begin

      campos_error := campos_error + UpperCase(CargaMethodo.Cells[14, 0]) + ' por DIA SAB';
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

   s := 'UPDATE clientes set DERECHO_RANCHO=0';
   Query1.Close;
   Query1.SQL.Clear;
   Query1.SQL.Add(s);
   Query1.ExecSQL;

   s := 'select * from rancho_dias';
   Query1.Close;
   Query1.SQL.Clear;
   Query1.SQL.Add(s);
   Query1.Open;

   while not Query1.eof do begin

      s := 'select id_rancho_dias from rancho_dias_hist where rut='+QuotedStr(Query1.FieldByName('rut').asstring)
          +' and ID_CLIENTE='+inttostr(Query1.FieldByName('ID_CLIENTE').asinteger)
          +' and DOM='+Query1.FieldByName('DOM').asstring
          +' and LUN='+Query1.FieldByName('LUN').asstring
          +' and MAR='+Query1.FieldByName('MAR').asstring
          +' and MIE='+Query1.FieldByName('MIE').asstring
          +' and JUE='+Query1.FieldByName('JUE').asstring
          +' and VIE='+Query1.FieldByName('VIE').asstring
          +' and SAB='+Query1.FieldByName('SAB').asstring
          +' and HIPOCALORICO='+inttostr(Query1.FieldByName('HIPOCALORICO').asinteger)
          +' and NORMAL='+inttostr(Query1.FieldByName('NORMAL').asinteger)
          +' and ADMINISTRATIVO='+inttostr(Query1.FieldByName('ADMINISTRATIVO').asinteger)
          +' and OPERATIVO=' + inttostr(Query1.FieldByName('OPERATIVO').asinteger);

      ModuloBD.qSS_Query1.Close;
      ModuloBD.qSS_Query1.SQL.Clear;
      ModuloBD.qSS_Query1.SQL.Add(s);
      ModuloBD.qSS_Query1.Open;

      if ModuloBD.qSS_Query1.RecordCount = 0 then begin

         s1 := 'INSERT INTO rancho_dias_hist (ID_RANCHO_DIAS,rut,ID_CLIENTE,DOM,LUN,MAR,MIE,'
              +'JUE,VIE,SAB,HIPOCALORICO,NORMAL, ADMINISTRATIVO,OPERATIVO) '
              +' VALUES ('
              +Query1.FieldByName('ID_RANCHO_DIAS').asstring + ','
              +QuotedStr(Query1.FieldByName('rut').asstring) + ','
              +inttostr(Query1.FieldByName('ID_CLIENTE').asinteger) + ','
              +Query1.FieldByName('DOM').asstring + ','
              +Query1.FieldByName('LUN').asstring + ','
              +Query1.FieldByName('MAR').asstring + ','
              +Query1.FieldByName('MIE').asstring + ','
              +Query1.FieldByName('JUE').asstring + ','
              +Query1.FieldByName('VIE').asstring + ','
              +Query1.FieldByName('SAB').asstring + ','
              +inttostr(Query1.FieldByName('HIPOCALORICO').asinteger) + ','
              +inttostr(Query1.FieldByName('NORMAL').asinteger) + ','
              +inttostr(Query1.FieldByName('ADMINISTRATIVO').asinteger) + ','
              +inttostr(Query1.FieldByName('OPERATIVO').asinteger) + ')';

         ModuloBD.qSS_Query1.Close;
         ModuloBD.qSS_Query1.SQL.Clear;
         ModuloBD.qSS_Query1.SQL.Add(s1);
         ModuloBD.qSS_Query1.ExecSQL;

      end;

      Query1.next;

   end;

   s := 'DELETE from rancho_dias';
   Query1.Close;
   Query1.SQL.Clear;
   Query1.SQL.Add(s);
   Query1.ExecSQL;

   /// /////////////
   // BY HSB  actualizo por si no existe algun funcionario en el archivo pero
   // si se encuentra en la tabla clientes

   for i := 1 to CargaMethodo.RowCount do begin

      ProgressBar1.StepIt;

      if   (CargaMethodo.Rows[i].Strings[0] <> '') and
           (CargaMethodo.Rows[i].Strings[1] <> '') and
           (CargaMethodo.Rows[i].Strings[2] <> '') and
           (CargaMethodo.Rows[i].Strings[3] <> '') and
           (CargaMethodo.Rows[i].Strings[4] <> '')
      then begin

         // BY HSB
         srut := '';
         sdv := '';
         scodigo := '';
         scentrocosto := '';

         // BY HSB aqui va la verificacion de la nueva columna departamento
         if avanzada then begin

            s1 := 'select ID_CENTROCOSTO, NOMBRE from centro_costo where NOMBRE='+QuotedStr(trim(CargaMethodo.Rows[i].Strings[5]));

            ModuloBD.qSS_Query1.Close;
            ModuloBD.qSS_Query1.SQL.Clear;
            ModuloBD.qSS_Query1.SQL.Add(s1);
            ModuloBD.qSS_Query1.Open;

            // BY HSB si no existe el departamento se agrega en tabla centro_costo
            if ModuloBD.qSS_Query1.RecordCount = 0 then begin

               rutvalido := AnsiReplaceStr(trim(CargaMethodo.Rows[i].Strings[4]), '-', '');

               if   (CheckRut2(rutvalido)) and (pos('-', CargaMethodo.Rows[i].Strings[4]) > 0) then begin

                  scodigo := AnsiReplaceStr(CargaMethodo.Rows[i].Strings[1], '-', '');
                  PosDV := AnsiPos('-', CargaMethodo.Rows[i].Strings[4]);

                  if PosDV > 1 then begin

                     srut := copy(CargaMethodo.Rows[i].Strings[4], 1, PosDV - 1);

                     sdv := copy(CargaMethodo.Rows[i].Strings[4], Length(CargaMethodo.Rows[i].Strings[4]), 1);

                  end;

                  Query2.Close;
                  Query2.SQL.Clear;

                  s := 'Select id_cliente,rut from clientes where rut='+QuotedStr(srut);
                  Query2.SQL.Add(s);
                  Query2.Open;

               end
               else begin

                  Memologuser.Lines.Add(FormatDateTime('yyyy-mm-dd', date) + ' ' + FormatDateTime('HH:nn:ss', time)
                                        + ' -> RUT: ' + CargaMethodo.Rows[i].Strings[4] + ' invalido');

                  crearlogusuario := True;

               end;


               if   Query2.RecordCount > 0
               then xidfuncionario := Query2.FieldByName('ID_cliente').asinteger
               else xidfuncionario := 0;

               s1 := 'INSERT INTO centro_costo (ID_CLIENTE,NOMBRE,ACTIVO,codigo) '
                    +' VALUES ('
                    +inttostr(xidfuncionario) + ','
                    +QuotedStr(trim(CargaMethodo.Rows[i].Strings[5])) + ','
                    +inttostr(1) + ','
                    + QuotedStr('')
                    + ')';

               ModuloBD.qSS_Query1.SQL.Clear;
               ModuloBD.qSS_Query1.SQL.Add(s1);
               ModuloBD.qSS_Query1.ExecSQL;

            end;

            s1 := 'select ID_CENTROCOSTO, NOMBRE from centro_costo where NOMBRE='+QuotedStr(trim(CargaMethodo.Rows[i].Strings[5]));
            ModuloBD.qSS_Query1.Close;
            ModuloBD.qSS_Query1.SQL.Clear;
            ModuloBD.qSS_Query1.SQL.Add(s1);
            ModuloBD.qSS_Query1.Open;

            scentrocosto := inttostr(ModuloBD.qSS_Query1.FieldByName('ID_CENTROCOSTO').asinteger);

         end
         else scentrocosto := inttostr(cbcentrocosto.KeyValue);

         // BY HSB aqui va la verificacion del formato del rut
         rutvalido := AnsiReplaceStr(trim(CargaMethodo.Rows[i].Strings[4]), '-', '');

         if (CheckRut2(rutvalido)) and (pos('-', CargaMethodo.Rows[i].Strings[4]) > 0) then begin

            scodigo := AnsiReplaceStr(CargaMethodo.Rows[i].Strings[1], '-', '');
            PosDV := AnsiPos('-', CargaMethodo.Rows[i].Strings[4]);

            if PosDV > 1 then begin

                srut := copy(CargaMethodo.Rows[i].Strings[4], 1, PosDV - 1);
                sdv := copy(CargaMethodo.Rows[i].Strings[4], Length(CargaMethodo.Rows[i].Strings[4]), 1);

            end;

            Query1.Close;
            Query1.SQL.Clear;

            s := 'Select rut from clientes where rut=' + QuotedStr(srut);
            Query1.SQL.Add(s);
            Query1.Open;

            if Query1.RecordCount = 0 then begin

               Query2.Close;
               Query2.SQL.Text := 'select ID,ID_FUNCIONARIO from funcionario where ID_FUNCIONARIO='+QuotedStr(CargaMethodo.Rows[i].Strings[1]);
               Query2.Open;

               if   Query2.RecordCount > 0
               then xidfuncionario := Query2.FieldByName('ID').asinteger
               else xidfuncionario := 0;

               s := 'INSERT INTO clientes (rut,id_padre,id_funcionario,direccion, comuna, ciudad,id_convenio,telefono_casa,cdiario,id_centrocosto,actividad,nombre,codigo_funcionario, grado_funcionario,observaciones,fecha_ingreso,dv,DERECHO_RANCHO,tipo,activo) '
                  + ' VALUES (' + QuotedStr(srut) + ',' + '1,'
                  + inttostr(xidfuncionario) + ',' + QuotedStr('S/D') + ','
                  + QuotedStr('S/C') + ',' + QuotedStr('S/C') + ',' + '1' + ','
                  + QuotedStr('9999999999') + ',' + '1' + ',' + scentrocosto + ','
                  + QuotedStr('FUNCIONARIO CARABINEROS') + ','
                  + QuotedStr(CargaMethodo.Rows[i].Strings[3]) + ','
                  + QuotedStr(scodigo) + ',' + QuotedStr(CargaMethodo.Rows[i].Strings[2]) + ','
                  + QuotedStr('INGRESADO DESDE SINCRO') + ','
                  + QuotedStr(DateToStr(date)) + ',' + QuotedStr(sdv) + ',' + '1' + ','
                  + QuotedStr('Empleado') + ',' + '1' + ')';

               scartel := 'inserto';

               if avanzada then begin

                  hipo := 0;
                  norm := 0;
                  admin := 0;
                  opera := 0;

                  if   UpperCase(Trim(CargaMethodo.Rows[i].Strings[6])) = 'HIPOCALORICO'
                  then hipo := 1;

                  if   UpperCase(Trim(CargaMethodo.Rows[i].Strings[6])) = 'NORMAL'
                  then norm := 1;

                  if   UpperCase(Trim(CargaMethodo.Rows[i].Strings[7])) = 'ADMINISTRATIVO'
                  then admin := 1;

                  if   UpperCase(Trim(CargaMethodo.Rows[i].Strings[7])) = 'OPERATIVO'
                  then opera := 1;

                  s1 := 'INSERT INTO rancho_dias (rut,ID_CLIENTE,DOM,LUN,MAR,MIE,JUE,VIE,SAB,HIPOCALORICO,NORMAL, ADMINISTRATIVO,OPERATIVO) '
                      + ' VALUES (' + QuotedStr(srut + sdv) + ','
                      + inttostr(LastId) + ','
                      + CargaMethodo.Rows[i].Strings[8] + ','
                      + CargaMethodo.Rows[i].Strings[9] + ','
                      + CargaMethodo.Rows[i].Strings[10] + ','
                      + CargaMethodo.Rows[i].Strings[11] + ','
                      + CargaMethodo.Rows[i].Strings[12] + ','
                      + CargaMethodo.Rows[i].Strings[13] + ','
                      + CargaMethodo.Rows[i].Strings[14] + ','
                      + inttostr(hipo) + ','
                      + inttostr(norm) + ','
                      + inttostr(admin) + ','
                      + inttostr(opera) + ')';

               end;

            end
            else begin

               s := 'UPDATE clientes set nombre=' + QuotedStr(CargaMethodo.Rows[i].Strings[3])
                  + ',codigo_funcionario= ' + QuotedStr(scodigo)
                  + ', grado_funcionario=' + QuotedStr(CargaMethodo.Rows[i].Strings[2])
                  + ',id_centrocosto=' + scentrocosto + ',DERECHO_RANCHO=1'
                  + ',Tipo=' + QuotedStr('Empleado') + ',cdiario=1'
                  + ' where rut=' + QuotedStr(srut);

               if avanzada then begin

                  s1 := 'select * from rancho_dias where rut='+QuotedStr(srut + sdv);

                  Query1.Close;
                  Query1.SQL.Clear;
                  Query1.SQL.Add(s1);
                  Query1.Open;

                  hipo  := 0;
                  norm  := 0;
                  admin := 0;
                  opera := 0;

                  if UpperCase(Trim(CargaMethodo.Rows[i].Strings[6])) = 'HIPOCALORICO'
                  then hipo := 1;

                  if   UpperCase(Trim(CargaMethodo.Rows[i].Strings[6])) = 'NORMAL'
                  then norm := 1;

                  if   UpperCase(Trim(CargaMethodo.Rows[i].Strings[7])) = 'ADMINISTRATIVO'
                  then admin := 1;

                  if   UpperCase(Trim(CargaMethodo.Rows[i].Strings[7])) = 'OPERATIVO'
                  then opera := 1;

                  if Query1.RecordCount = 0 then begin

                     s1 := 'select * from clientes where rut=' + QuotedStr(srut);
                     Query1.Close;
                     Query1.SQL.Clear;
                     Query1.SQL.Add(s1);
                     Query1.Open;

                     idcliente := Query1.FieldByName('id_cliente').asinteger;

                     s1 := 'INSERT INTO rancho_dias (rut,ID_CLIENTE,DOM,LUN,MAR,MIE,JUE,VIE,SAB,HIPOCALORICO,NORMAL, ADMINISTRATIVO,OPERATIVO) '
                          +' VALUES (' + QuotedStr(srut + sdv) + ','
                          + inttostr(idcliente) + ','
                          + CargaMethodo.Rows[i].Strings[8] + ','
                          + CargaMethodo.Rows[i].Strings[9] + ','
                          + CargaMethodo.Rows[i].Strings[10] + ','
                          + CargaMethodo.Rows[i].Strings[11] + ','
                          + CargaMethodo.Rows[i].Strings[12] + ','
                          + CargaMethodo.Rows[i].Strings[13] + ','
                          + CargaMethodo.Rows[i].Strings[14] + ','
                          + inttostr(hipo) + ','
                          + inttostr(norm) + ','
                          + inttostr(admin) + ','
                          + inttostr(opera) + ')'

                  end
                  else begin

                     s1 := 'UPDATE rancho_dias set DOM=' + CargaMethodo.Rows[i].Strings[8]
                         + ',LUN=' + CargaMethodo.Rows[i].Strings[9]
                         + ',MAR=' + CargaMethodo.Rows[i].Strings[10]
                         + ',MIE=' + CargaMethodo.Rows[i].Strings[11]
                         + ',JUE=' + CargaMethodo.Rows[i].Strings[12]
                         + ',VIE=' + CargaMethodo.Rows[i].Strings[13]
                         + ',SAB=' + CargaMethodo.Rows[i].Strings[14] + ','
                         + ' HIPOCALORICO=' + inttostr(hipo) + ','
                         + ' NORMAL=' + inttostr(norm) + ','
                         + ' ADMINISTRATIVO=' + inttostr(admin) + ','
                         + ' OPERATIVO=' + inttostr(opera)
                         + ' where rut=' + QuotedStr(srut + sdv);

                  end;

               end;

               scartel := 'modifico';

            end;

            memolog.Add(srut + ' ' + CargaMethodo.Rows[i].Strings[3]);

            Query1.Close;
            Query1.SQL.Clear;
            Query1.SQL.Add(s);
            Query1.ExecSQL;

            if avanzada then begin

               Query1.Close;
               Query1.SQL.Clear;
               Query1.SQL.Add(s1);
               Query1.ExecSQL;

            end;

            Memo1.Lines.Add('Se ' + scartel + ' cliente ' + CargaMethodo.Rows[i].Strings[3]);

         end
         else begin

            Memologuser.Lines.Add(FormatDateTime('yyyy-mm-dd', date) + ' ' + FormatDateTime('HH:nn:ss', time)
                                  + ' -> RUT: ' + CargaMethodo.Rows[i].Strings[4] + ' invalido');

            crearlogusuario := True;

            Inc(errores);

         end;

      end
      else begin

         // ShowMessage('La Linea ' + inttostr(i) +
         // ' del archivo contiene una columna sin datos');
         // memolog.Add('La Linea ' + inttostr(i) +
         // ' del archivo contiene una columna sin datos');

      end;

   end;

   // BY HSB lleno tabla Ranchos Diarios
   Memo1.Lines.Add('Se Graba en Ranchos Diarios');

   Writeln(Result, 'Se Graba en Ranchos Diarios');

   stdias.Add('LUNES');
   stdias.Add('MARTES');
   stdias.Add('MIERCOLES');
   stdias.Add('JUEVES');
   stdias.Add('VIERNES');
   stdias.Add('SABADO');
   stdias.Add('DOMINGO');

   /// BY HSB modificado 25/02/2022 luego de converar con Alex.
   // Se decidio crear control_ranchos_diarios_hist

   Query4.Close;
   Query4.SQL.Text := 'select * from control_ranchos_diarios';
   Query4.Open;

   while not Query4.eof do begin

      Query5.Close;
      Query5.SQL.Text := 'select * from control_ranchos_diarios_hist where fecha='+QuotedStr(Fechabd(Query4.FieldByName('FECHA').AsDateTime));
      Query5.Open;

      if Query5.RecordCount = 0 then begin

         s := 'INSERT INTO control_ranchos_diarios_hist (FECHA,NOMBRE_DIA, CANT_PROGRAMADO_HIPO, CANT_PROGRAMADO_NORMAL,CANT_CONSUMO_HIPO, CANT_CONSUMO_NORMAL'
           + ') VALUES (' + QuotedStr
           (Fechabd(Query4.FieldByName('FECHA').AsDateTime)) + ',' +
           QuotedStr(Query4.FieldByName('NOMBRE_DIA').asstring) + ',' +
           inttostr(Query4.FieldByName('CANT_PROGRAMADO_HIPO').asinteger) + ',' +
           inttostr(Query4.FieldByName('CANT_PROGRAMADO_NORMAL').asinteger) + ',' +
           '0' + ',' + '0' + ')';
         PQueryADO(ModuloBD.qSS, s, 'e', 'guardando control ranchos dias hist');

      end;

      Query4.next;

   end;

   ModuloBD.qSS.Close;
   ModuloBD.qSS.SQL.Text := 'delete from control_ranchos_diarios';
   ModuloBD.qSS.ExecSQL;
   /// ////////////

   for i := 0 to stdias.Count - 1 do begin

      sdia := stdias[i];

      if   sdia = 'LUNES'
      then xdia := 'LUN'
      else
      if   sdia = 'MARTES'
      then xdia := 'MAR'
      else
      if   sdia = 'MIERCOLES'
      then xdia := 'MIE'
      else
      if   sdia = 'JUEVES'
      then xdia := 'JUE'
      else
      if   sdia = 'VIERNES'
      then xdia := 'VIE'
      else
      if   sdia = 'SABADO'
      then xdia := 'SAB'
      else
      if   sdia = 'DOMINGO'
      then xdia := 'DOM';

      Qryvalores.Close;
      Qryvalores.SQL.Text := 'select count(ID_RANCHO_DIAS) as cant from rancho_dias where ' + xdia + '=1 and HIPOCALORICO=1';
      Qryvalores.Open;

      cantranchoshipo := Qryvalores.FieldByName('cant').asinteger;

      Qryvalores.Close;
      Qryvalores.SQL.Text := 'select count(ID_RANCHO_DIAS) as cant from rancho_dias where ' + xdia + '=1 and NORMAL=1';
      Qryvalores.Open;

      cantranchosnorm := Qryvalores.FieldByName('cant').asinteger;

      LongDayNames[1] := 'LUNES';
      LongDayNames[2] := 'MARTES';
      LongDayNames[3] := 'MIERCOLES';
      LongDayNames[4] := 'JUEVES';
      LongDayNames[5] := 'VIERNES';
      LongDayNames[6] := 'SABADO';
      LongDayNames[7] := 'DOMINGO';

      fechaactu := date;

      for j := 1 to high(LongDayNames) do begin

         if LongDayNames[j] = diadelasemana then begin

           ndiaactual := j;
           break;

         end;

      end;

      for j := 1 to high(LongDayNames) do begin

         if LongDayNames[j] = trim(sdia) then begin

           ndiacbxdias := j;
           break;

         end;

      end;

      cantdias := abs(ndiaactual - ndiacbxdias);

      if   ndiaactual > ndiacbxdias
      then fechaactu := date - cantdias
      else fechaactu := date + cantdias;

      s := 'INSERT INTO control_ranchos_diarios (FECHA,NOMBRE_DIA, CANT_PROGRAMADO_HIPO, CANT_PROGRAMADO_NORMAL,CANT_CONSUMO_HIPO, CANT_CONSUMO_NORMAL) VALUES ('
          + QuotedStr(Fechabd(fechaactu)) + ','
          + QuotedStr(trim(stdias[i])) + ','
          + inttostr(cantranchoshipo) + ','
          +inttostr(cantranchosnorm) + ','
          + '0'
          + ','
          + '0'
          + ')';

      PQueryADO(ModuloBD.qSS, s, 'e', 'guardando control ranchos dias');


   end;

   CloseFile(Result);

   LogCargarancho(memolog, ruta);

   s := 'INSERT INTO operador_transaccion (ID_OPERADOR, LOGIN, ID_TIPO_REGISTRO, FECHA, OBSERVACION, HORA) VALUES ('
      + inttostr(operador) + ','
      + '''' + MainForm.Login + ''','
      + '999,'
      + '''' + Fechabd(date) + ''','
      + '''Carga masiva de clientes(Rancho) Archivo: ' + ruta + ''','
      + '''' + TimeToStr(time) + ''')';

   PQueryADO(ModuloBD.qSS, s, 'e', 'Carga Funcionarios');

   ProgressBar1.StepIt;

  Edit3.Text:= IntToStr(errores);

   if crearlogusuario then begin

      showmessage('Se detectaron errores en la carge del archivo. A continuacion seleccione la ruta donde grabar el archivo de errores.');

      SaveDialog1.FileName := 'Errores.txt';

      if SaveDialog1.Execute then begin

         Memologuser.Lines.SaveToFile(SaveDialog1.FileName);

         showmessage('Se Genero el archivo ' + SaveDialog1.FileName);

         crearlogusuario := False;

         memolog.Clear;

      end;

   end;


   Memo1.BringToFront;

   memolog.Free;

   ProgressBar1.Position := 0;

   showmessage('Carga Finalizada.....');

   Button1.Enabled := True;

end;

procedure TFrmCargaClientes.Button4Click(Sender: TObject);
begin

   Close;

end;

procedure TFrmCargaClientes.Button5Click(Sender: TObject);
var

   NombreLog, s: String;
   Result: TextFile;

begin

   /// ///// RESPALDO TABLA CREDITO CLIENTE
   s := 'Select count(id_cliente) as clientes from clientes_hist';

   Query1.Close;
   Query1.SQL.Clear;
   Query1.SQL.Add(s);
   Query1.Open;

   if Query1.FieldByName('clientes').asinteger = 0 then begin

      Memo1.Lines.Add('No existen datos para traspasar');
      exit;

   end;

   s := 'Select count(id_credito) as clientes from credito_cliente_hist';

   Query1.Close;
   Query1.SQL.Clear;
   Query1.SQL.Add(s);
   Query1.Open;

   if Query1.FieldByName('clientes').asinteger = 0 then begin

      Memo1.Lines.Add('No existen datos para traspasar');
      exit;

   end;

   s := 'Select count(id_centrocosto) as clientes from centro_costo_hist';

   Query1.Close;
   Query1.SQL.Clear;
   Query1.SQL.Add(s);
   Query1.Open;

   if Query1.FieldByName('clientes').asinteger = 0 then begin

      Memo1.Lines.Add('No existen datos para traspasar');
      exit;

   end;

   ProgressBar1.StepIt;

   NombreLog := ExtractFilePath(ParamStr(0)) + 'CargaMasivaClientes-' + DateTimeToStr(date) + '.txt';

   AssignFile(Result, NombreLog);
      {$I-}
   append(Result);
      {$I+}

   if   IOResult <> 0
   then Rewrite(Result);

   Application.Title := 'Aviso';

   if MessageDlg('¿ESTÁ SEGURO DE VOLVER A UN ESTADO ANTERIOR?', mtCustom, [mbYes, mbNo], 0) = mrNo then begin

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

         showmessage('Error al transferir datos a la tabla movart_hist.' + chr(13) + E.Message);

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

         showmessage('Error al transferir datos a la tabla movart_hist.' + chr(13) + E.Message);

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

         showmessage('Error al transferir datos a la tabla movart_hist.' + chr(13) + E.Message);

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

procedure TFrmCargaClientes.Button6Click(Sender: TObject);
var

  s: String;

begin

   if (pass.Text = '') or (user.Text = '') then begin

      Application.Title := 'Aviso';
      showmessage('Usuario y/o Clave no son validas');
      exit;

   end;

   s := 'Select nombre from operador where clave=' + QuotedStr(pass.Text) + ' and login=' + QuotedStr(user.Text);
   Query1.Close;
   Query1.SQL.Clear;
   Query1.SQL.Add(s);
   Query1.Open;

   if not Query1.eof then begin

      usuario := Query1.FieldByName('nombre').asstring;

      Login.SendToBack;

      Button1.Enabled := True;
      Button5.Enabled := True;

   end
   else begin

      showmessage('Usuario no valido');
      exit;

   end;

end;

procedure TFrmCargaClientes.Button7Click(Sender: TObject);
begin

  Login.SendToBack;
  Close;

end;

function TFrmCargaClientes.diadelasemana: string;
begin

   Result := '';

   if   DayOfWeek(date) = 1
   then Result := 'DOMINGO'
   else
   if   DayOfWeek(date) = 2
   then Result := 'LUNES'
   else
   if   DayOfWeek(date) = 3
   then Result := 'MARTES'
   else
   if   DayOfWeek(date) = 4
   then Result := 'MIERCOLES'
   else
   if   DayOfWeek(date) = 5
   then Result := 'JUEVES'
   else
   if   DayOfWeek(date) = 6
   then Result := 'VIERNES'
   else
   if   DayOfWeek(date) = 7
   then Result := 'SABADO';

end;

procedure TFrmCargaClientes.FormActivate(Sender: TObject);
begin

  FormatSettings.DateSeparator := '-';
  FormatSettings.ShortDateFormat := 'dd-mm-yyyy';
  Memo1.Clear;
  mrutaarch.ReadOnly:=false;
  mrutaarch.Lines.Clear ;
  mrutaarch.ReadOnly:=true;
end;

procedure TFrmCargaClientes.FormShow(Sender: TObject);
var

  s: string;

begin

   errores:=0;

   Edit3.Text:= IntToStr(errores);

   // BY HSB
   s := 'select codigo,valor,activo from parametro where codigo=246';

   ModuloBD.qSS_Query1.Close;
   ModuloBD.qSS_Query1.SQL.Clear;
   ModuloBD.qSS_Query1.SQL.Add(s);
   ModuloBD.qSS_Query1.Open;

   avanzada := False;

   if   ModuloBD.qSS_Query1.FieldByName('valor').asinteger = 1
   then avanzada := True;

   if avanzada then begin

      Label10.Visible := False;
      cbcentrocosto.Visible := False;

   end
   else begin

      Label10.Visible := True;
      cbcentrocosto.Visible := True;

      QryCentroCosto.Close;
      QryCentroCosto.SQL.Text := 'select * from centro_costo where activo=1';
      QryCentroCosto.Open;

      cbcentrocosto.KeyValue := QryCentroCostoID_CENTROCOSTO.Value;

   end;

end;

function TFrmCargaClientes.LogCargarancho(smemo: TStringList;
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

   if   IOResult <> 0
   then Rewrite(ArchLog);

   Writeln(ArchLog, 'Archivo:  ' + sfile);
   Writeln(ArchLog, 'ID Operador:  ' + inttostr(operador));
   Writeln(ArchLog, 'Login:  ' + MainForm.Login);
   Writeln(ArchLog, 'Fecha:' + FormatDateTime('dd/mm/yyyy', date));
   Writeln(ArchLog, 'Hora:' + FormatDateTime('HH:nn:ss', time));
   Writeln(ArchLog, 'Carga de funcionarios para rancho: ');
   Writeln(ArchLog, smemo.Text);
   Writeln(ArchLog, '--------------------------------------------------------------------------------------');

   CloseFile(ArchLog);

end;

end.
