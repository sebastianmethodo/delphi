unit UFrmMostrarCierresDispo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, Vcl.Grids,
  Vcl.DBGrids, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.DBCtrls, AdvObj,
  BaseGrid, AdvGrid, AdvUtil;

type
  TFrmMostrarCierresDispo = class(TForm)
    DataSource1: TDataSource;
    qSS_ReportesDispo: TADOQuery;
    RadioGroup1: TRadioGroup;
    Edcaja: TEdit;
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
    GrillaCuadratura: TAdvStringGrid;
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
    procedure FormCreate(Sender: TObject);
    procedure GrillaCuadraturaDblClick(Sender: TObject);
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

   s, FiltroFecha, FiltroCaja, FiltroFolio, NombreCaja : string;

   MontoCaja, MontoSistema, MontoDiferencia : real;

   Fila:TStringList;

   MaxFila, i, IdTurno : integer;

begin

   FormatSettings.DateSeparator := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   FiltroFecha := '';
   FiltroCaja := '';
   FiltroFolio := '';

   if   chk_fecha.Checked
   then FiltroFecha := ' and fecha>='''+DateToStr(Desde.Date)+''' and fecha<='''+DateToStr(Hasta.Date)+''' ';

   if chk_Caja.Checked then begin

      if cbx_caja.Text = '' then begin

         ShowMessage('Debe seleccionar un nombre de caja');

         Exit;

      end;

      FiltroCaja := ' and CAJA='''+UpperCase(cbx_caja.Text)+''' '

   end;

   if chk_folio.Checked then begin

      if Txt_NumFolio.Text = '' then begin

         ShowMessage('Debe seleccionar un número de folio');

         Exit;

      end;

      FiltroFolio := ' and NUMERO_FOLIO='+Txt_NUmFolio.Text;

   end;

   s := 'delete from rpt_cuadraturas';
   PQueryADO(Q1,s,'e','');

   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   s := 'select fecha, caja, numero_folio, id_turno from log_cierre where upper(caja) LIKE ''BOLETA%'' '
      + FiltroFecha
      + FiltroCaja
      + FiltroFolio;

   PQueryADO(Q1,s,'o','');

   while not(Q1.Eof) do begin

      NombreCaja := Copy(Q1.FieldByName('caja').AsString,8,Length(Q1.FieldByName('caja').AsString)-7);

      s := 'select SUM(montocaja) as monto_caja, sum(montosistema) as monto_sistema, sum(diferencia) as monto_diferencia '
          +'from cierre_caja where fecha='''+Q1.FieldByName('fecha').AsString+''' '
          +' and upper(nombre_caja)='''+NombreCaja+''' '
          +'and id_turno='+Q1.FieldByName('id_turno').AsString;
      PQueryADO(Q2,s,'o','');

      IdTurno := Q1.FieldByName('id_turno').AsInteger;
      MontoCaja := Q2.FieldByName('monto_caja').AsFloat;
      MontoSistema := Q2.FieldByName('monto_sistema').AsFloat;
      MontoDiferencia := Q2.FieldByName('monto_diferencia').AsFloat;

      s := 'Insert into rpt_cuadraturas (fecha,caja,numero_folio,monto_caja,monto_sistema,monto_diferencia,monto) '
          +' values ('
          +''''+Q1.FieldByName('fecha').AsString+''','
          +''''+Q1.FieldByName('caja').AsString+''','
          +Q1.FieldByName('numero_folio').AsString+','
          +FloatToStr(MontoCaja)+','
          +FloatToStr(MontoSistema)+','
          +FloatToStr(MontoDiferencia)+','
          +IntToStr(IdTurno)+')';
      PQueryADO(Q2,s,'e','');

      Q1.Next;

   end;

   s := 'select id, convert(varchar,FECHA,105) as fecha, caja, numero_folio, monto_caja, monto_sistema, monto_diferencia from rpt_cuadraturas order by id';

   qSS_ReportesDispo.close;
   qSS_ReportesDispo.SQL.Clear;
   qSS_ReportesDispo.SQL.Add(s);
   qSS_ReportesDispo.Open;

   for i := 1 to GrillaCuadratura.RowCount-1
   do  GrillaCuadratura.Rows[i].Clear;

   GrillaCuadratura.RowCount := 2;

   MaxFila := 1;

   while not(qSS_ReportesDispo.Eof) do begin

      Fila := TStringList.Create;

      with Fila do begin

        Add(qSS_ReportesDispo.FieldByName('id').AsString);
        Add(qSS_ReportesDispo.FieldByName('fecha').AsString);
        Add(qSS_ReportesDispo.FieldByName('caja').AsString);
        Add(qSS_ReportesDispo.FieldByName('numero_folio').AsString);
        Add(qSS_ReportesDispo.FieldByName('monto_caja').AsString);
        Add(qSS_ReportesDispo.FieldByName('monto_sistema').AsString);
        Add(qSS_ReportesDispo.FieldByName('monto_diferencia').AsString);

      end;

      GrillaCuadratura.Rows[MaxFila] := Fila;
      GrillaCuadratura.RowCount := GrillaCuadratura.RowCount+1;

      Fila.Free;
      MaxFila := MaxFila+1;

      qSS_ReportesDispo.Next;

   end;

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

procedure TFrmMostrarCierresDispo.FormCreate(Sender: TObject);
begin
  GrillaCuadratura.Cells[0,0]:='ID';
  GrillaCuadratura.Cells[1,0]:='FECHA';
  GrillaCuadratura.Cells[2,0]:='CAJA';
  GrillaCuadratura.Cells[3,0]:='Nº FOLIO';
  GrillaCuadratura.Cells[4,0]:='MONTO CAJA';
  GrillaCuadratura.Cells[5,0]:='MONTO SISTEMA';
  GrillaCuadratura.Cells[6,0]:='MONTO DIFERENCIA';

  GrillaCuadratura.ColWidths[0]:=50;
  GrillaCuadratura.ColWidths[1]:=80;
  GrillaCuadratura.ColWidths[2]:=250;
  GrillaCuadratura.ColWidths[3]:=100;
  GrillaCuadratura.ColWidths[4]:=120;
  GrillaCuadratura.ColWidths[5]:=120;
  GrillaCuadratura.ColWidths[6]:=120;

  GrillaCuadratura.RowHeights[0]:=30;

  GrillaCuadratura.Font.Size:=10;
end;

procedure TFrmMostrarCierresDispo.FormShow(Sender: TObject);
var
  s:string;
begin
  FormatSettings.ShortDateFormat:='dd-mm-yyyy';
  s:='select diafiscal from conf_sistema';
  PQueryADO(ModuloBD.qSS1,s,'o','');
  Desde.date:=ModuloBD.qSS1.FieldByName('diafiscal').AsDateTime;
  Hasta.date:=ModuloBD.qSS1.FieldByName('diafiscal').AsDateTime;

  s:='delete from rpt_cuadraturas';
  PQueryADO(Q1,s,'e','');
  s:='select id, convert(varchar,FECHA,105) as fecha, caja, numero_folio, monto_caja, monto_sistema, monto_diferencia from rpt_cuadraturas order by id';
  qSS_ReportesDispo.close;
  qSS_ReportesDispo.SQL.Clear;
  qSS_ReportesDispo.SQL.Add(s);
  qSS_ReportesDispo.Open;

end;

procedure TFrmMostrarCierresDispo.GrillaCuadraturaDblClick(Sender: TObject);
var
  s:string;
begin

  FormatSettings.ShortDateFormat:='dd-mm-yyyy';
  FrmRptCDiariaHist.Fecha.DateTime:=StrToDate(GrillaCuadratura.Rows[GrillaCuadratura.Row].Strings[1]);
  s:='select monto from rpt_cuadraturas where id='+GrillaCuadratura.Rows[GrillaCuadratura.Row].Strings[0];
  qSS_ReportesDispo.close;
  qSS_ReportesDispo.SQL.Clear;
  qSS_ReportesDispo.SQL.Add(s);
  qSS_ReportesDispo.Open;

  FrmRptCDiariaHist.cbturno.ItemIndex:=qSS_ReportesDispo.FieldByName('monto').AsInteger;
  //FrmRptCDiariaHist.cbturno.Text:=qSS_ReportesDispo.FieldByName('monto').AsString;
  FrmRptCDiariaHist.cb_caja.Text:=GrillaCuadratura.Rows[GrillaCuadratura.Row].Strings[2];

  Close;
  FrmRptCDiariaHist.Aceptar.Click;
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
