unit UFrmMostrarCierresDispo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, Vcl.Grids,
  Vcl.DBGrids, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.DBCtrls;

type
  TFrmMostrarCierresDispo = class(TForm)
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    qSS_ReportesDispo: TADOQuery;
    qSS_ReportesDispoID_CIERRE: TAutoIncField;
    qSS_ReportesDispoID_OPERADOR: TIntegerField;
    qSS_ReportesDispoFECHA: TDateField;
    qSS_ReportesDispoHORA_INICIO: TBytesField;
    qSS_ReportesDispoHORA_FIN: TBytesField;
    qSS_ReportesDispoTIPO_CIERRE: TWideStringField;
    qSS_ReportesDispoCAJA: TWideStringField;
    qSS_ReportesDispoSUBIDA_CLOUD: TIntegerField;
    qSS_ReportesDispoID_TURNO: TIntegerField;
    qSS_ReportesDispoNUMERO_FOLIO: TIntegerField;
    RadioGroup1: TRadioGroup;
    Edcaja: TEdit;
    Label1: TLabel;
    edfecha: TDateTimePicker;
    Button1: TButton;
    Button2: TButton;
    Panel3: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    chk_fecha: TCheckBox;
    Panel1: TPanel;
    chk_caja: TCheckBox;
    cbx_caja: TDBLookupComboBox;
    Panel2: TPanel;
    chk_folio: TCheckBox;
    Txt_NumFolio: TEdit;
    qCaja: TADOQuery;
    ds_Caja: TDataSource;
    Q1: TADOQuery;
    Q2: TADOQuery;
    procedure DBGrid1DblClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure RadioGroup1Click(Sender: TObject);
    procedure EdcajaChange(Sender: TObject);
    procedure edfechaExit(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure chk_cajaClick(Sender: TObject);
    procedure chk_folioClick(Sender: TObject);
    procedure Txt_NumFolioKeyPress(Sender: TObject; var Key: Char);
    procedure hastaExit(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    ffecha: TDateTime;
    fturno, fcaja: string;
    fnfolio: integer;
  end;

var
  FrmMostrarCierresDispo: TFrmMostrarCierresDispo;

implementation

{$R *.dfm}

uses DmBD, Shared, UFrmRptCDiariaHist;

procedure TFrmMostrarCierresDispo.Button1Click(Sender: TObject);
var
  s:string;
  FiltroFecha, FiltroCaja, FiltroFolio:string;
  NombreCaja:string;
  Monto:real;
begin
  FormatSettings.DateSeparator:='-';
  FormatSettings.ShortDateFormat:='yyyy-mm-dd';

  FiltroFecha:='';
  FiltroCaja:='';
  FiltroFolio:='';
  if chk_fecha.Checked then
   FiltroFecha:=' and log_cierre.fecha>='''+DateToStr(Desde.Date)+''' and log_cierre.fecha<='''+DateToStr(Hasta.Date)+''' ';

  if chk_Caja.Checked then begin
    if cbx_caja.Text = '' then begin
      ShowMessage('Debe seleccionar un nombre de caja');
      Exit;
    end;

    FiltroCaja:=' and log_cierre.CAJA='''+UpperCase(cbx_caja.Text)+''' '
  end;

  if chk_folio.Checked then begin
    if Txt_NumFolio.Text = '' then begin
      ShowMessage('Debe seleccionar un número de folio');
      Exit;
    end;

    FiltroFolio:=' and log_cierre.NUMERO_FOLIO='+Txt_NUmFolio.Text;
  end;


  s:='delete from rpt_cuadraturas';
  PQueryADO(Q1,s,'e','');

  FormatSettings.ShortDateFormat:='yyyy-mm-dd';
  s:='select * from log_cierre LEFT OUTER JOIN tipo_docto ON (log_cierre.CAJA = tipo_docto.DOCUMENTO) '
        +'where upper(tipo_docto.DOCUMENTO) LIKE ''BOLETA%'' and log_cierre.NUMERO_FOLIO<>0 '
        +FiltroFecha
        +FiltroCaja
        +FiltroFolio;
  PQueryADO(Q1,s,'o','');
  while Not(Q1.Eof) do begin
     NombreCaja:=Copy(Q1.FieldByName('caja').AsString,8,Length(Q1.FieldByName('caja').AsString)-7);
     s:='select sum(montosistema) as monto from cierre_caja where fecha='''+Q1.FieldByName('fecha').AsString+''' '
          +' and upper(nombre_caja)='''+NombreCaja+'''';
     PQueryADO(Q2,s,'o','');
     Monto:=Q2.FieldByName('monto').AsFloat;

     s:='Insert into rpt_cuadraturas (fecha,caja,mumero_folio,monto) '
          +' values ('
          +''''+Q1.FieldByName('fecha').AsString+''','
          +''''+Q1.FieldByName('caja').AsString+''','
          +Q1.FieldByName('numero_folio').AsString+','
          +FloatToStr(Monto)+')';
     PQueryADO(Q2,s,'e','');

     Q1.Next;
  end;


  qSS_ReportesDispo.close;
  qSS_ReportesDispo.SQL.Clear;
  qSS_ReportesDispo.SQL.Add(s);
  qSS_ReportesDispo.Open;
end;

procedure TFrmMostrarCierresDispo.Button2Click(Sender: TObject);
var
  s:String;
begin
  FormatSettings.ShortDateFormat:='dd-mm-yyyy';
  s:='select diafiscal from conf_sistema';
  PQueryADO(ModuloBD.qSS1,s,'o','');
  FrmRptCDiariaHist.Fecha.Date:=ModuloBD.qSS1.FieldByName('diafiscal').AsDateTime;

  Close;

end;

procedure TFrmMostrarCierresDispo.chk_cajaClick(Sender: TObject);
begin
   if chk_caja.Checked then
     cbx_caja.Enabled:=True
   else
     cbx_caja.Enabled:=False;
end;

procedure TFrmMostrarCierresDispo.chk_folioClick(Sender: TObject);
begin
  if chk_folio.Checked then begin
    Txt_NumFolio.Text:='';
    Txt_NumFolio.Enabled:=True;
  end
  else begin
    Txt_NumFolio.Text:='';
    Txt_NumFolio.Enabled:=False;
  end;

end;

procedure TFrmMostrarCierresDispo.DBGrid1DblClick(Sender: TObject);
begin
{
  ffecha := qSS_ReportesDispoFECHA.AsDateTime;
  fturno := inttostr(qSS_ReportesDispoID_TURNO.AsInteger);
  fcaja := qSS_ReportesDispoCAJA.AsString;
  fnfolio := qSS_ReportesDispoNUMERO_FOLIO.AsInteger;
  ModalResult := mrOk;
  close;
}

  FormatSettings.ShortDateFormat:='yyyy-mm-dd';
  FrmRptCDiariaHist.Fecha.DateTime:=qSS_ReportesDispoFECHA.AsDateTime;
  FrmRptCDiariaHist.cbturno.Text:='TODOS';
  FrmRptCDiariaHist.cb_caja.Text:=qSS_ReportesDispoCAJA.AsString;

  Close;
  FrmRptCDiariaHist.Aceptar.Click;
end;

procedure TFrmMostrarCierresDispo.EdcajaChange(Sender: TObject);
begin
  if Edcaja.Text = '' then
  begin

    qSS_ReportesDispo.close;
    qSS_ReportesDispo.SQL.Text := 'select * from dbo.log_cierre' +
      ' LEFT OUTER JOIN dbo.tipo_docto ON (dbo.log_cierre.CAJA = dbo.tipo_docto.DOCUMENTO)'
      + ' where upper(dbo.tipo_docto.DOCUMENTO) LIKE ' + QuotedStr('BOLETA%') ;
      qSS_ReportesDispo.Open;
    exit;
  end;
  case RadioGroup1.ItemIndex of
    1:
      BEGIN

        qSS_ReportesDispo.close;
        qSS_ReportesDispo.SQL.Text := 'select * from dbo.log_cierre' +
          ' LEFT OUTER JOIN dbo.tipo_docto ON (dbo.log_cierre.CAJA = dbo.tipo_docto.DOCUMENTO)'
          + ' where upper(dbo.tipo_docto.DOCUMENTO) LIKE ' + QuotedStr('BOLETA%')
          + ' and dbo.log_cierre.caja like ' + QuotedStr(Edcaja.Text + '%');
        qSS_ReportesDispo.Open;
      END;
    2:
      begin
        qSS_ReportesDispo.close;
        qSS_ReportesDispo.SQL.Text := 'select * from dbo.log_cierre' +
          ' LEFT OUTER JOIN dbo.tipo_docto ON (dbo.log_cierre.CAJA = dbo.tipo_docto.DOCUMENTO)'
          + ' where upper(dbo.tipo_docto.DOCUMENTO) LIKE ' + QuotedStr('BOLETA%')
          + ' and dbo.log_cierre.numero_folio like ' + QuotedStr(Edcaja.Text + '%');
        qSS_ReportesDispo.Open;

      end;
  end;
end;

procedure TFrmMostrarCierresDispo.edfechaExit(Sender: TObject);
begin
  qSS_ReportesDispo.close;
  qSS_ReportesDispo.SQL.Text := 'select * from dbo.log_cierre' +
    ' LEFT OUTER JOIN dbo.tipo_docto ON (dbo.log_cierre.CAJA = dbo.tipo_docto.DOCUMENTO)'
    + ' where upper(dbo.tipo_docto.DOCUMENTO) LIKE ' + QuotedStr('BOLETA%') +
    ' and dbo.log_cierre.fecha = ' + QuotedStr(Fechabd(edfecha.Date));

  qSS_ReportesDispo.Open;

end;

procedure TFrmMostrarCierresDispo.FormShow(Sender: TObject);
var
  s:string;
begin
{
  qSS_ReportesDispo.close;
  qSS_ReportesDispo.Open;
  qSS_ReportesDispo.First;
  RadioGroup1.ItemIndex := 0;
  Edcaja.Visible := False;
  edfecha.Visible := true;
  edfecha.Date := Date;
  Edcaja.Text := '';
  //edfecha.SetFocus;
}
  FormatSettings.ShortDateFormat:='dd-mm-yyyy';
  s:='select diafiscal from conf_sistema';
  PQueryADO(ModuloBD.qSS1,s,'o','');
  Desde.date:=ModuloBD.qSS1.FieldByName('diafiscal').AsDateTime;
  Hasta.date:=ModuloBD.qSS1.FieldByName('diafiscal').AsDateTime;
end;

procedure TFrmMostrarCierresDispo.hastaExit(Sender: TObject);
Var
   fecha1,fecha2:string;
   dia1,dia2:TDateTime;
begin
   FormatSettings.DateSeparator := '-';
   FormatSettings.ShortDateFormat:='yyyy-mm-dd';

   Fecha1:=DateToStr(desde.DateTime);
   Fecha2:=DateToStr(hasta.DateTime);
   dia1:=EncodeDate(strtoint(copy(Fecha1,1,4)),
                                    strtoint(copy(Fecha1,6,2)),
                                    strtoint(copy(Fecha1,9,2)));
   dia2:=EncodeDate(strtoint(copy(Fecha2,1,4)),
                                    strtoint(copy(Fecha2,6,2)),
                                    strtoint(copy(Fecha2,9,2)));

   if dia2<dia1 then begin
       Showmessage('La fecha "hasta" no puede ser menor que la fecha "desde"');
       hasta.SetFocus;
   end;
end;

procedure TFrmMostrarCierresDispo.RadioGroup1Click(Sender: TObject);
begin
  qSS_ReportesDispo.close;
  qSS_ReportesDispo.SQL.Text := 'select * from dbo.log_cierre' +
    ' LEFT OUTER JOIN dbo.tipo_docto ON (dbo.log_cierre.CAJA = dbo.tipo_docto.DOCUMENTO)'
    + ' where upper(dbo.tipo_docto.DOCUMENTO) LIKE ' + QuotedStr('BOLETA%');
  qSS_ReportesDispo.Open;
  case RadioGroup1.ItemIndex of
    0:
      BEGIN
        Edcaja.Visible := False;
        edfecha.Visible := true;
        edfecha.Date := Date;
        edfecha.SetFocus;
      END;
    1, 2:
      BEGIN
        Edcaja.Visible := true;
        edfecha.Visible := False;
        Edcaja.Text := '';
        Edcaja.SetFocus;
      END;
  end;
end;

procedure TFrmMostrarCierresDispo.Txt_NumFolioKeyPress(Sender: TObject;
  var Key: Char);
begin
  if not(ord(key)in[48..57,8])then
     key:=chr(0);
end;

end.
