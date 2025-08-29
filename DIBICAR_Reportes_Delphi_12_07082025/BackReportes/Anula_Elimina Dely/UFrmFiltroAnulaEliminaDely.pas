unit UFrmFiltroAnulaEliminaDely;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, ExtCtrls, DBCtrls, DB, DBTables;

type
  TFrmFiltroAnulaEliminaDely = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    chk_fechas: TCheckBox;
    Panel1: TPanel;
    Label6: TLabel;
    chk_tipo: TCheckBox;
    cb_tipo: TComboBox;
    Panel7: TPanel;
    Label9: TLabel;
    chk_operador: TCheckBox;
    cbx_operador: TDBLookupComboBox;
    Q1: TQuery;
    DataSource1: TDataSource;
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure chk_tipoClick(Sender: TObject);
    procedure chk_operadorClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure hastaExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroAnulaEliminaDely: TFrmFiltroAnulaEliminaDely;

implementation

uses UFrmRptAnulaEliminaDely;

{$R *.dfm}

procedure TFrmFiltroAnulaEliminaDely.Button2Click(Sender: TObject);
begin
    Close;
end;

procedure TFrmFiltroAnulaEliminaDely.FormCreate(Sender: TObject);
begin
    desde.Date:=Date;
    hasta.Date:=Date;
end;

procedure TFrmFiltroAnulaEliminaDely.chk_tipoClick(Sender: TObject);
begin
  if chk_tipo.Checked then
      cb_tipo.Enabled:=True
  else
      cb_tipo.Enabled:=False;
end;

procedure TFrmFiltroAnulaEliminaDely.chk_operadorClick(Sender: TObject);
begin
  if chk_operador.Checked then
      cbx_operador.Enabled:=True
  else
      cbx_operador.Enabled:=False;
end;

procedure TFrmFiltroAnulaEliminaDely.Button1Click(Sender: TObject);
var
  FiltroFechas,FiltroTipo,FiltroOp:string;
  s:string;
begin
    FormatSettings.DateSeparator:='-';
    FormatSettings.ShortDateFormat:='yyyy-mm-dd';

    Application.CreateForm(TFrmRptAnulaEliminaDely,FrmRptAnulaEliminaDely);
    FiltroFechas:='';
    FiltroTipo:='';
    FiltroOp:='';

    if chk_fechas.Checked then begin
        FiltroFechas:=' and op.fecha>="'+DateToStr(desde.DateTime)+'" '
                         +' and op.fecha <="'+DateToStr(hasta.DateTime)+'" ';
        FormatSettings.ShortDateFormat:='dd-mm-yyyy';
        FrmRptAnulaEliminaDely.Qrl_Fecha.Caption:='DE: '+DateToStr(desde.DateTime)+' HASTA: '+DateToStr(hasta.DateTime);
    end;

    FrmRptAnulaEliminaDely.Qrl_Filtros.Caption:='Filtros: ELIMINACION y ANULACION';
    FiltroTipo:=' and op.id_tipo_registro in (35,53) ';
    if chk_tipo.Checked then begin
        if cb_tipo.ItemIndex = 0 then begin
            FrmRptAnulaEliminaDely.Qrl_Filtros.Caption:='Filtros: ANULACION';
            FiltroTipo:=' and op.id_tipo_registro in (53) ';
        end;

        if cb_tipo.ItemIndex = 1 then begin
            FrmRptAnulaEliminaDely.Qrl_Filtros.Caption:='Filtros: ELIMINACION';
            FiltroTipo:=' and op.id_tipo_registro in (35) ';
        end;
    end;

    if chk_operador.Checked then begin
        if cbx_operador.KeyValue = -1 then begin
            showMessage('Debe selecionar un operador');
            Exit;
        end;

        FiltroOp:=' and op.id_operador='+IntToStr(cbx_operador.KeyValue);
    end;

    s:='select op.id_operador, op.fecha, op.observacion, op.hora, op.id_mesa, op.turno, op.id_tipo_registro, '
        +' o.nombre, p.nombre as perfil  '
        +' from operador_transaccion op, operador o, perfil p '
        +' where op.id_operador=o.id_operador '
        +' and o.id_perfil=p.id_perfil '
        +FiltroFechas
        +FiltroTipo
        +FiltroOp;
    FrmRptAnulaEliminaDely.Query1.Close;
    FrmRptAnulaEliminaDely.Query1.SQL.Clear;
    FrmRptAnulaEliminaDely.Query1.SQL.Add(s);
    FrmRptAnulaEliminaDely.Query1.Open;

    If FrmRptAnulaEliminaDely.Query1.Eof then
        ShowMessage('No existen datos que mostrar')
    else
        FrmRptAnulaEliminaDely.Rpt.Preview;
end;

procedure TFrmFiltroAnulaEliminaDely.hastaExit(Sender: TObject);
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

end.
