unit UFrmeRanchosDiarios;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Mask, DBCtrls, Dmbd, shared, uFrmMAsistenciaFunciopas,
  Data.DB, dateutils,
  Data.Win.ADODB, Vcl.ExtCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics,
  dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TfrmeRanchosDiarios = class(TForm)
    Salir: TcxButton;
    Grabar: TcxButton;
    Qryvalores: TADOQuery;
    DataSource1: TDataSource;
    Label3: TLabel;
    Fecha: TDateTimePicker;
    canrranchosnorm: TEdit;
    Label1: TLabel;
    cantranchoshipo: TEdit;
    Label4: TLabel;
    totalranchos: TEdit;
    Label5: TLabel;
    Button1: TcxButton;
    cbxdias: TComboBox;
    procedure GrabarClick(Sender: TObject);
    procedure SalirClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure cbxdiasChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    validar, nuevo: boolean;
    txt_id: string;
    function nombredia(mydate: TDateTime; nrodia: integer): boolean;
    procedure consulta(sdia: string);
    function diadelasemana: string;
  end;

var
  frmeRanchosDiarios: TfrmeRanchosDiarios;

implementation

{$R *.DFM}

uses Main, UFrmMRanchosDiarios, UFrmRptRanchosDiarios;

procedure TfrmeRanchosDiarios.Button1Click(Sender: TObject);
var
  s, ID_OPERADOR: string;
begin
  // Operador Transaccion
  PQueryADO(ModuloBD.qSS3, 'select * from operador where login = ''' +
    mainform.login + '''', 'o', 'Operador que modifica ranchos dias');
  ID_OPERADOR := ModuloBD.qSS3.FieldByName('id_operador').AsString;

  PQueryADO(ModuloBD.qSS3, 'insert into operador_transaccion' +
    ' (id_operador,login,id_tipo_registro,N_registro,fecha,observacion,hora,turno,NUMERO_IP)'
    + ' values(' + ID_OPERADOR + ',' + QuotedStr(mainform.login) + ',' +
    inttostr(33) + ',' // Elimina NOTA CREDITO
    + txt_id + ',' + QuotedStr(Fechabd(Date)) + ',' +
    QuotedStr('Modificacion Rancho Diario') + ',' + QuotedStr(TimeToStr(time)) +
    ',' + txt_id + ',' + '''' + IP + ''')', 'e', 'Impresion Rancho Diario');

  Application.CreateForm(TFrmRptRanchosDiarios, FrmRptRanchosDiarios);
  FrmRptRanchosDiarios.ADOTable1.open;
  // FrmRptRanchosDiarios.ADOQuery1.close;
  // FrmRptRanchosDiarios.ADOQuery1.sql.Clear;
  // s := 'select * from control_ranchos_diarios WHERE ID=' + txt_id;
  // FrmRptRanchosDiarios.ADOQuery1.sql.Add(s);
  // FrmRptRanchosDiarios.ADOQuery1.open;
  FrmRptRanchosDiarios.lblfecha.Caption := FormatDateTime('dd-mm-yyyy',
    Fecha.Date);
  FrmRptRanchosDiarios.lblcantnorm.Caption := canrranchosnorm.Text;
  FrmRptRanchosDiarios.lblcanthipo.Caption := cantranchoshipo.Text;
  FrmRptRanchosDiarios.lbltotcant.Caption := totalranchos.Text;

  FrmRptRanchosDiarios.quickrep1.preview;

end;

procedure TfrmeRanchosDiarios.cbxdiasChange(Sender: TObject);
begin
  consulta(trim(cbxdias.Text));
end;

procedure TfrmeRanchosDiarios.consulta(sdia: string);
var
  s, xdia: string;
  i, canthipo, cantnormal, tcanthipo, tcantnormal: integer;
begin
  canthipo := 0;
  cantnormal := 0;
  tcanthipo := 0;
  tcantnormal := 0;

  if sdia = 'LUNES' then
    xdia := 'LUN'
  else if sdia = 'MARTES' then
    xdia := 'MAR'
  else if sdia = 'MIERCOLES' then
    xdia := 'MIE'
  else if sdia = 'JUEVES' then
    xdia := 'JUE'
  else if sdia = 'VIERNES' then
    xdia := 'VIE'
  else if sdia = 'SABADO' then
    xdia := 'SAB'
  else if sdia = 'DOMINGO' then
    xdia := 'DOM';

  Qryvalores.close;
  Qryvalores.sql.Text :=
    'select count(ID_RANCHO_DIAS) as cant from rancho_dias where ' + xdia +
    '=1 and HIPOCALORICO=1';
  Qryvalores.open;
  canthipo := Qryvalores.FieldByName('cant').AsInteger;

  Qryvalores.close;
  Qryvalores.sql.Text :=
    'select count(ID_RANCHO_DIAS) as cant from rancho_dias where ' + xdia +
    '=1 and NORMAL=1';
  Qryvalores.open;
  cantnormal := Qryvalores.FieldByName('cant').AsInteger;

  cantranchoshipo.ReadOnly := False;
  cantranchoshipo.Text := inttostr(canthipo);
  cantranchoshipo.ReadOnly := True;

  canrranchosnorm.ReadOnly := False;
  canrranchosnorm.Text := inttostr(cantnormal);
  canrranchosnorm.ReadOnly := True;

  totalranchos.ReadOnly := False;
  totalranchos.Text := inttostr(canthipo + cantnormal);
  totalranchos.ReadOnly := True;

end;

function TfrmeRanchosDiarios.diadelasemana: string;
begin

  result := '';

  if DayOfWeek(Date) = 1 then
    result := 'DOMINGO'
  else if DayOfWeek(Date) = 2 then
    result := 'LUNES'
  else if DayOfWeek(Date) = 3 then
    result := 'MARTES'
  else if DayOfWeek(Date) = 4 then
    result := 'MIERCOLES'
  else if DayOfWeek(Date) = 5 then
    result := 'JUEVES'
  else if DayOfWeek(Date) = 6 then
    result := 'VIERNES'
  else if DayOfWeek(Date) = 7 then
    result := 'SABADO';

end;

procedure TfrmeRanchosDiarios.FormShow(Sender: TObject);
begin
  if nuevo then
  begin
    Fecha.Date := Date;
    canrranchosnorm.ReadOnly := False;
    cantranchoshipo.ReadOnly := False;
    totalranchos.ReadOnly := False;
    canrranchosnorm.Text := '0';
    cantranchoshipo.Text := '0';
    totalranchos.Text := '0';
    cbxdias.ItemIndex := cbxdias.Items.IndexOf(diadelasemana);
    canrranchosnorm.ReadOnly := True;
    cantranchoshipo.ReadOnly := True;
    totalranchos.ReadOnly := True;
    consulta(diadelasemana);
  end;
end;

procedure TfrmeRanchosDiarios.GrabarClick(Sender: TObject);
var
  s, s1, ID_OPERADOR: string;
  LongDayNames: array [1 .. 7] of string;
  i, ind, cantdias, ndiaactual, ndiacbxdias: integer;
begin

  If nuevo then
  begin

    LongDayNames[1] := 'LUNES';
    LongDayNames[2] := 'MARTES';
    LongDayNames[3] := 'MIERCOLES';
    LongDayNames[4] := 'JUEVES';
    LongDayNames[5] := 'VIERNES';
    LongDayNames[6] := 'SABADO';
    LongDayNames[7] := 'DOMINGO';

    for i := 0 to high(LongDayNames) do
    begin
      if LongDayNames[i] = diadelasemana then
      begin
        ndiaactual := i;
        break;
      end;
    end;

    for i := 0 to high(LongDayNames) do
    begin
      if LongDayNames[i] = trim(cbxdias.Text) then
      begin
        ndiacbxdias := i;
        break;
      end;
    end;

    cantdias := abs(ndiaactual - ndiacbxdias);

    if ndiaactual > ndiacbxdias then
    begin
      Fecha.Date := Date - cantdias
    end
    else
    begin
      Fecha.Date := Date + cantdias;
    end;

    ModuloBD.qSS.close;
    ModuloBD.qSS.sql.Text := 'delete from control_ranchos_diarios where fecha='
      + QuotedStr(Fechabd(Fecha.Date));
    ModuloBD.qSS.ExecSQL;

    s := 'INSERT INTO control_ranchos_diarios (FECHA,NOMBRE_DIA, CANT_PROGRAMADO_HIPO, CANT_PROGRAMADO_NORMAL,CANT_CONSUMO_HIPO, CANT_CONSUMO_NORMAL'
      + ') VALUES (' + QuotedStr(Fechabd(Fecha.Date)) + ',' +
      QuotedStr(trim(cbxdias.Text)) + ',' + trim(cantranchoshipo.Text) + ',' +
      trim(canrranchosnorm.Text) + ',' + '0' + ',' + '0' + ')';
    PQueryADO(ModuloBD.qSS, s, 'e', 'guardando ranchos dias');

    PQueryADO(ModuloBD.qSS3, 'select * from operador where login = ''' +
      mainform.login + '''', 'o', 'Operador que modifica ranchos dias');
    ID_OPERADOR := ModuloBD.qSS3.FieldByName('id_operador').AsString;

    PQueryADO(ModuloBD.qSS3, 'insert into operador_transaccion' +
      ' (id_operador,login,id_tipo_registro,N_registro,fecha,observacion,hora,turno,NUMERO_IP)'
      + ' values(' + ID_OPERADOR + ',' + QuotedStr(mainform.login) + ',' +
      inttostr(33) + ',' + txt_id + ',' + QuotedStr(Fechabd(Date)) + ',' +
      QuotedStr('Inserto Rancho Diario') + ',' + QuotedStr(TimeToStr(time)) +
      ',' + inttostr(strtoint(txt_id) + 1) + ',' + '''' + IP + ''')', 'e',
      'Inserto Rancho Diario');

  end;

  // BY HSB Imprimo
  Application.CreateForm(TFrmRptRanchosDiarios, FrmRptRanchosDiarios);
  FrmRptRanchosDiarios.ADOTable1.open;
  FrmRptRanchosDiarios.lblfecha.Caption := FormatDateTime('dd-mm-yyyy',
    Fecha.Date);
  FrmRptRanchosDiarios.lblcantnorm.Caption := canrranchosnorm.Text;
  FrmRptRanchosDiarios.lblcanthipo.Caption := cantranchoshipo.Text;
  FrmRptRanchosDiarios.lbltotcant.Caption := totalranchos.Text;
  FrmRptRanchosDiarios.quickrep1.preview;

  close;
end;

function TfrmeRanchosDiarios.nombredia(mydate: TDateTime;
  nrodia: integer): boolean;
var
  LongDayNames: array [1 .. 7] of string;
  myday: string;
  i: integer;
begin
  result := False;
  LongDayNames[1] := 'Sunday';
  LongDayNames[2] := 'Monday';
  LongDayNames[3] := 'Tuesday';
  LongDayNames[4] := 'Wednesday';
  LongDayNames[5] := 'Thursday';
  LongDayNames[6] := 'Friday';
  LongDayNames[7] := 'Saturday';

  myday := LongDayNames[DayOfWeek(mydate)];
  if LongDayNames[nrodia] = myday then
    result := True
  else
    result := False;

end;

procedure TfrmeRanchosDiarios.SalirClick(Sender: TObject);
begin
  close;
end;

end.
