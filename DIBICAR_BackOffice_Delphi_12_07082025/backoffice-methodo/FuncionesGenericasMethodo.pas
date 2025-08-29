{ =====================================================================
  Funciones Genericas Methodo
  ===================================================================== }

unit FuncionesGenericasMethodo;


interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, Dbctrls, IniFiles, StdCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error,   cxGrid, StrUtils, Variants, System.UITypes,
  FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool,
  FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MySQL, FireDAC.Phys.MySQLDef,
  FireDAC.VCLUI.Wait, FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf,
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

 type
  TLoggingOptions = (ssDEBUG_FULLLOGGING, ssDEBUG_MEDIUMLOGGING);

  TLogItems = (teLOG_ALWAYS, teLOG_GENERAL, teLOG_CONNECT, teLOG_CONNECTION,
    teLOG_KEEPCONNECTION, teLOG_ACCESS, teLOG_ACCESSING, teLOG_KEEPACCESS,
    teLOG_COMMAND_BASIC, teLOG_COMMAND_DETAIL, teLOG_SENDNOCONNECTIONS,
    teLOG_LOGCLEAN, teLOG_LOGTIME);
  TLogOptions = Set of TLogItems;


procedure UnderConstruction;
function GetExePath: string;

// Mensajes
procedure MsgError(const AMsg: string);
procedure MsgWarning(const AMsg: string);
procedure MsgInformation(const AMsg: string);
function MsgConfirmation(const AMsg: string): Boolean;

// Archivo Ini
function ReadInteger_Ini(const AFileName, ASection, AIndent: string; ADefault: Integer): Integer;
function ReadString_Ini(const AFileName, ASection, AIndent: string; ADefault: string): string;
procedure WriteInteger_Ini(const AFileName, ASection, AIndent: string; AValue: Integer);
procedure WriteString_Ini(const AFileName, ASection, AIndent: string; AValue: string);

// Tablas
procedure TransactionStart(const AIBTransaction: TFDTransaction);
procedure TransactionCommit(const AIBTransaction: TFDTransaction);
procedure TransactionsCommit(const AIBTransactions: array of TFDTransaction);
procedure TransactionCommitRetaining(const AIBTransaction: TFDTransaction);
procedure TransactionRollback(const AIBTransaction: TFDTransaction);
procedure TransactionRollbackRetaining(const AIBTransaction: TFDTransaction);
procedure OpenDataSets(const ADataSets: array of TDataSet);
procedure CloseDataSets(const ADataSets: array of TDataSet);

procedure FastExecSQL(ASQL: TFDQuery; SQLText: string; const AParams: array of Variant; AutoCommit: Boolean); overload;

function IfNull( const Value, Default : OleVariant ) : OleVariant;

// Generales

function LogToFile(const sMsg: AnsiString; LoggingOptions: TLogOptions = [teLOG_GENERAL, teLOG_LOGTIME]): Boolean;
function HasToLog(MyLoggingOptions: TLogOptions): Boolean;
function LogException(E: Exception): Boolean;
function IsForm(FormClass: String): Boolean;
function Letras(Numero: Real): String;
function Parcial(Cadena: String; Inicio, Abarca: Integer): Integer;
function comasapuntos(Numero: Real): string;
function ExisteRut(nRut, nDigitoVerificador : string) : boolean;
procedure KeyPress1(padre: TForm; var Key: char);
procedure KeyDown1(padre: TForm; var Key: Word);


const
  DecimalSeparator = ',';
  DateSeparator = '.';
  ShortDateFormat = 'dd.mm.yyyy';
  ShortTimeFormat = 'hh:mm:ss';
  NOTA_CREDITO_AMBAS = 95;
  LogOptions: TLogOptions = [
                              teLOG_ALWAYS,
                              teLOG_GENERAL,
                              teLOG_CONNECT,
//                                  teLOG_CONNECTION,
//                                  teLOG_KEEPCONNECTION,
                              teLOG_ACCESS,
//                                  teLOG_ACCESSING,
//                                  teLOG_KEEPACCESS,
                              teLOG_COMMAND_BASIC//,
//                              teLOG_COMMAND_DETAIL
//                              teLOG_SENDNOCONNECTIONS
                            ];

implementation

uses DmBD;



var glLogFileName: AnsiString;

function ExisteRut(nRut, nDigitoVerificador : string) : boolean;
begin

   result:= False;

   ModuloBD.QryExecute2.Close;

   ModuloBD.QryExecute2.SQL.text := 'select id_operador from operador where rut = ' + QuotedStr(Trim(nRut) + Trim(nDigitoVerificador));

   ModuloBD.QryExecute2.Open;

   if   ModuloBD.QryExecute2.RecordCount > 0
   then result := True;

end;


procedure KeyPress1(Padre: TForm; var Key: char);
var
   ds: TDataSet;
begin

   if Key = #13 then begin

      if not(padre.ActiveControl is TcxGrid) and not(padre.ActiveControl is TDBMemo) then begin

         Key := #0;

         Padre.Perform(WM_NEXTDLGCTL, 0, 0); //

      end;

   end;

   if Key = #16
   then ds.Refresh;

end;

function comasapuntos(Numero: Real): string;
begin

   result := ansireplacestr(FloatToStr(Numero), ',', '.');

end;


procedure KeyDown1(padre: TForm; var Key: Word);
var
   ds: TDataSet;
begin

   if ds <> nil then begin

      if Key = VK_F2
      then ds.First;

      if Key = VK_F3
      then ds.Prior;

      if Key = VK_F4
      then ds.Next;

      if Key = VK_F5
      then ds.Last;

      if Key = VK_F6
      then ds.Append;

      if Key = VK_F7 then begin

         if Application.MessageBox('Desea borrar el registro?', 'Advertencia', MB_YESNO + MB_ICONQUESTION) = IDYES
         then ds.Delete;

      end;

      if Key = VK_F8
      then ds.Edit;

      if Key = VK_F9 then

      if ds.State in [dsEdit, dsInsert]
      then ds.Post;

      if Key = VK_F10 then

      if ds.State in [dsEdit, dsInsert]
      then ds.Cancel;

   end;

end;

function HasToLog(MyLoggingOptions: TLogOptions): Boolean;
begin

  Result := ((MyLoggingOptions - [teLOG_LOGTIME, teLOG_LOGCLEAN]) *
    (LogOptions - [teLOG_LOGTIME, teLOG_LOGCLEAN])) <> [];
end;

function LogToFile(const sMsg: AnsiString; LoggingOptions: TLogOptions = [teLOG_GENERAL, teLOG_LOGTIME]): Boolean;
var
   F: TextFile;
begin

   Result := False;

   glLogFileName := ExtractFilePath(ParamStr(0)) + 'TransacBackoffice.log';

   if HasToLog(LoggingOptions) then

   try

      AssignFile(F, glLogFileName);

      if  ((not(teLOG_LOGCLEAN in LoggingOptions)) and FileExists(glLogFileName))
      then Append(F)
      else Rewrite(F);

      if  (teLOG_LOGTIME in LoggingOptions)
      then WriteLn(F, Format('[%s] %s', [FormatDateTime('dd/mm/yyyy hh:nn:ss.zzz', Now), sMsg]))
      else WriteLn(F, sMsg);

      CloseFile(F);

      Result := True;

   except

      on E: Exception do;

   end;

end;

function LogException(E: Exception): Boolean;
begin

   LogToFile(Format('EXCEPTION: %s', [E.ToString]), [teLOG_ALWAYS, teLOG_LOGTIME]);
   LogToFile(Format('EXCEPTION Message: %s', [E.Message]), [teLOG_ALWAYS, teLOG_LOGTIME]);
   Result := LogToFile(Format('EXCEPTION Stack: %s', [E.StackTrace]), [teLOG_ALWAYS, teLOG_LOGTIME]);

end;

function IsForm(FormClass: String): Boolean;
var
   i: Integer;
begin

   result := False;

   for i := 0 to Application.ComponentCount - 1 do begin

       if (Application.Components[i].ClassName = FormClass) then begin

          result := True;

          Break;

       end;

   end;

end;

function Letras(Numero: Real): String;
var
   NumeroEntero, x, y: Integer;
   StrNum, NumAux: String;
   NumNum, Numi: Real;
const
   Den1: array [1 .. 29] of String[12] = ('Un', 'Dos', 'Tres', 'Cuatro', 'Cinco',
    'Seis', 'Siete', 'Ocho', 'Nueve', 'Diez', 'Once', 'Doce', 'Trece',
    'Catorce', 'Quince', 'Dieciseis', 'Diecisiete', 'Dieciocho', 'Diecinueve',
    'Veinte', 'Veintiuno', 'Veintidos', 'Veintitres', 'Veinticuatro',
    'Veinticinco', 'Veintiseis', 'Veintisiete', 'Veintiocho', 'Veintinueve');

   Den2: array [1 .. 10] of String[11] = ('Diez', 'Veinte', 'Treinta',
    'Cuarenta', 'Cincuenta', 'Sesenta', 'Setenta', 'Ochenta',
    'Noventa', 'Cien');

   Den3: array [1 .. 9] of String[13] = ('Cien', 'Doscientos', 'Trescientos',
    'Cuatrocientos', 'Quinientos', 'Seiscientos', 'Setecientos', 'Ochocientos',
    'Novecientos');
begin

  result := '';
  NumeroEntero := Trunc(Numero);
  StrNum := Trim(IntToStr(NumeroEntero));
  NumNum := StrToInt(StrNum);
  NumAux := FormatFloat('000000000000', NumNum);
  Numi := 0;

  for x := 0 to 3 do
  begin

    NumNum := Parcial(NumAux, x * 3 + 1, 3);

    for y := 1 to 3 do
    begin

      if (y = 1) then
      begin

        Numi := Parcial(NumAux, x * 3 + y, 1);

        if (Numi = 1) then
          if (Parcial(NumAux, x * 3 + y, 3) = 100) then
            result := result + 'Cien '
          else
            result := result + 'Ciento '
        else if (Trunc(Numi) > 0) then
          result := result + Den3[Trunc(Numi)] + ' ';
      end;

      if (y > 1) then
      begin

        Numi := Parcial(NumAux, x * 3 + y, 4 - y);

        if (Numi < 30) then
        begin
          if (Numi > 0) then
          begin
            result := result + Den1[Trunc(Numi)] + ' ';
            Break;
          end;
        end
        else if (Parcial(NumAux, x * 3 + y + 1, 1) = 0) then
          result := result + Den2[Trunc(Numi) div 10] + ' '
        else
        begin
          result := result + Den2[Trunc(Numi) div 10] + ' Y ' +
            Den1[Parcial(NumAux, x * 3 + 3, 1)] + ' ';
          Break;
        end;
      end;
    end;
    if (NumNum > 0) then
    begin
      if (x = 0) then
        result := result + 'Mil Millones ';
      if (x = 1) then
        if (Numi <> 1) then
          result := result + 'Millones '
        else
          result := result + 'Millon ';
      if (x = 2) then
        result := result + 'Mil ';
    end;

  end;

  if (Numero - Trunc(Numero) > 0) then
  begin
    if (NumNum > 0) then
      result := result + 'con ';
    result := result + FloatToStr(Round((Numero - Trunc(Numero)) * 100))
      + '/100 ';
  end;

end;

procedure UnderConstruction;
begin

//   MsgWarning(UNDER_CONSTRUCTION);

end;

function GetExePath: string;
begin

   result := ExtractFilePath(Application.ExeName);

end;

procedure MsgError(const AMsg: string);
begin

   MessageDlg(AMsg, mtError, [mbOk], 0);

end;

procedure MsgWarning(const AMsg: string);
begin

   MessageDlg(AMsg, mtWarning, [mbOk], 0);

end;

procedure MsgInformation(const AMsg: string);
begin

   MessageDlg(AMsg, mtInformation, [mbOk], 0);

end;

function MsgConfirmation(const AMsg: string): Boolean;
begin

   result := MessageDlg(AMsg, mtConfirmation, [mbYes, mbNo], 0) = mrYes;

end;

function ReadInteger_Ini(const AFileName, ASection, AIndent: string; ADefault: Integer): Integer;
var
   IniFile: TIniFile;
begin

   IniFile := TIniFile.Create(AFileName);

   try

      result := IniFile.ReadInteger(ASection, AIndent, ADefault);

   finally

      IniFile.Free;

   end;

end;

function ReadString_Ini(const AFileName, ASection, AIndent: string; ADefault: string): string;
var
   IniFile: TIniFile;
begin

   IniFile := TIniFile.Create(AFileName);

   try

      result := IniFile.ReadString(ASection, AIndent, ADefault);

   finally

      IniFile.Free;
   end;

end;

procedure WriteInteger_Ini(const AFileName, ASection, AIndent: string; AValue: Integer);
var
   IniFile: TIniFile;
begin

   IniFile := TIniFile.Create(AFileName);

   try

      IniFile.WriteInteger(ASection, AIndent, AValue);

   finally

      IniFile.Free;

   end;

end;

procedure WriteString_Ini(const AFileName, ASection, AIndent: string; AValue: string);
var
   IniFile: TIniFile;
begin

   IniFile := TIniFile.Create(AFileName);

   try

      IniFile.WriteString(ASection, AIndent, AValue);

   finally

      IniFile.Free;

   end;

end;

procedure TransactionStart(const AIBTransaction: TFDTransaction);
begin

   AIBTransaction.StartTransaction;

end;

procedure TransactionCommit(const AIBTransaction: TFDTransaction);
begin

   AIBTransaction.Commit;

end;

procedure TransactionsCommit(const AIBTransactions: array of TFDTransaction);
var
   i: Integer;
begin

   for i := 0 to High(AIBTransactions)
   do AIBTransactions[i].Commit;

end;

procedure TransactionCommitRetaining(const AIBTransaction: TFDTransaction);
begin

   AIBTransaction.CommitRetaining;

end;

procedure TransactionRollback(const AIBTransaction: TFDTransaction);
begin

   AIBTransaction.Rollback;

end;

procedure TransactionRollbackRetaining(const AIBTransaction: TFDTransaction);
begin

   AIBTransaction.RollbackRetaining;

end;

procedure OpenDataSets(const ADataSets: array of TDataSet);
var
   i: Integer;
begin

   for i := 0 to High(ADataSets)
   do ADataSets[i].Open;

end;

procedure CloseDataSets(const ADataSets: array of TDataSet);
var
   i: Integer;
begin

   for i := 0 to High(ADataSets)
   do ADataSets[i].Close;

end;

procedure FastExecSQL(ASQL: TFDQuery; SQLText: string; const AParams: array of Variant; AutoCommit: Boolean);
var
   i: Integer;
begin

   with ASQL do begin

      if Active
      then Close;

      SQL.Clear;

      SQL.Text := SQLText;

      TransactionStart(TFDTransaction(Transaction));

      Prepare;

      if (Params.Count - 1 > High(AParams))
      then raise Exception.Create('Faltan parámetros');

      if Length(AParams) > 0 then begin

         for i := 0 to Params.Count - 1
         do Params[i].AsString := AParams[i];

      end;

      ExecSQL;

      if AutoCommit then begin

        Close;
        TransactionCommit(TFDTransaction(Transaction));

      end;

   end;

end;

function Parcial(Cadena: String; Inicio: Integer; Abarca: Integer): Integer;
begin

   result := StrToInt(Copy(Trim(Cadena), Inicio, Abarca));

end;

function IfNull( const Value, Default : OleVariant ) : OleVariant;
begin

   if   Value = NULL
   then Result := Default
   else Result := Value;

end;


end.
