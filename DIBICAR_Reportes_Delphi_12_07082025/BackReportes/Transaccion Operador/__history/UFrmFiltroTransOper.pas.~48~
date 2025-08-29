unit UFrmFiltroTransOper;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, ExtCtrls, Db, decgral,shared,
  Data.Win.ADODB, QuickRpt;

type
  TFrmFiltroTransOper = class(TForm)
    DataSource2: TDataSource;
    Panel2: TPanel;
    Label4: TLabel;
    ChBOperador: TCheckBox;
    operador: TDBLookupComboBox;
    Panel4: TPanel;
    Label6: TLabel;
    CheckBox4: TCheckBox;
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    ChBFecha: TCheckBox;
    Button1: TButton;
    Button2: TButton;
    Panel1: TPanel;
    Label3: TLabel;
    Tipo: TCheckBox;
    Transaccion: TDBLookupComboBox;
    DataSource1: TDataSource;
    Hola: TButton;
    chkrazones: TCheckBox;
    Panel5: TPanel;
    Label7: TLabel;
    cbturno: TComboBox;
    operadores: TADOQuery;
    tipo_transaccion: TADOQuery;
    operadoresid_operador: TAutoIncField;
    operadoresnombre: TWideStringField;
    tipo_transaccionID_TIPO_REGISTRO: TIntegerField;
    tipo_transaccionNOMBRE: TWideStringField;
    procedure CheckBox4Click(Sender: TObject);
    procedure ChBFechaClick(Sender: TObject);
    procedure ChBOperadorClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure TipoClick(Sender: TObject);
    procedure HolaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroTransOper: TFrmFiltroTransOper;

implementation

uses  UFrmRptTranOper,UFrmAyuda, DmBD, UFrmFirma, FuncionesGenericasMethodo;

{$R *.DFM}

procedure TFrmFiltroTransOper.CheckBox4Click(Sender: TObject);
begin
     If CheckBox4.Checked= true then
     begin
        ChBFecha.Checked:=False;
        ChBOperador.Checked:= false;
        Tipo.Checked:=false;
     end;
end;

procedure TFrmFiltroTransOper.ChBFechaClick(Sender: TObject);
begin
     if ChBFecha.Checked=true then
     begin
          Desde.Enabled:=true;
          hasta.Enabled:=true;
          CheckBox4.Checked:=false;
     end
     else
     begin
          Desde.Enabled:=False;
          hasta.Enabled:=False;

     end;
end;

procedure TFrmFiltroTransOper.ChBOperadorClick(Sender: TObject);
begin
     if ChBOperador.Checked=true then
     begin
          CheckBox4.Checked:=false;
          operador.Enabled:=true;
     end
        else
            operador.Enabled:=false;
end;

procedure TFrmFiltroTransOper.Button2Click(Sender: TObject);
begin
     Close;
end;

procedure TFrmFiltroTransOper.Button1Click(Sender: TObject);
var
  floper,fltreg,flfecha,mensage,Finicial,FFinal,filtro_razones:string;
  Filtro_Turno:String;
  s:string;
begin
  FormatSettings.DateSeparator:='-';
  FormatSettings.ShortDateFormat:='yyyy-mm-dd';

     If (ChBOperador.Checked=true) then
     begin
          flOper:=' and t.id_operador = '
               + IntToStr(FrmFiltroTransOper.operadoresID_Operador.Value);
     end;
     If (ChBFecha.Checked=true) then
     begin
          flfecha:=' and t.fecha >= '''+DateToStr(FrmFiltroTransOper.Desde.date)+''' '
           + ' and t.fecha <= '''+DateToStr(FrmFiltroTransOper.hasta.date)+'''' ;
     end;
     If (CheckBox4.Checked=true) then
     begin
          fltreg:='';
     end;
     If (Tipo.Checked=true) then
     begin
       flTReg:=' and t.id_tipo_registro='+IntToStr(transaccion.KeyValue);
     end;


     if cbturno.Text <> 'Todos' then begin
       Filtro_Turno:=' and t.turno = '+cbturno.text;
       FrmRptTranOper.QRL_Turno.Caption:=cbturno.Text;
     end
     else begin
       Filtro_Turno:='';
       FrmRptTranOper.QRL_Turno.Caption:='TODOS';
     end;

     s:='select t.id_operador, o.nombre, t.observacion, t.fecha, convert(varchar,t.hora_digitado,8) as [hora_digitado], '
          +'convert(varchar,t.hora,8) as [hora], convert(varchar,m.cerrada,8) as [cerrada] '
          +'from operador o, tipo_registro r, operador_transaccion t LEFT JOIN mesahist m ON t.ID_MESA=m.ID_MESA '
          +'where t.id_operador=o.id_operador and  t.id_tipo_registro=r.id_tipo_registro '
          +fltReg
          +flOper
          +flfecha
          +Filtro_Turno
          +' order by o.id_operador, t.ID_TRANSACCION';
     FrmRptTranOper.ADOQuery1.sql.Clear;
     FrmRptTranOper.ADOQuery1.sql.Add(s);
     FrmRptTranOper.ADOQuery1.open;
     if not FrmRptTranOper.ADOQuery1.eof  then
     begin
          FrmRptTranOper.ADOTable1.open;
          FrmFiltroTransOper.FormStyle:=fsNormal;
          FormatSettings.ShortDateformat:=VSDFRPT;

          FrmRptTranOper.QuickRep1.Preview;

//          qrc_troperador.Preview;

          FormatSettings.ShortDateformat:=vSDFBD;
          FrmRptTranOper.ADOQuery1.close;
          FrmRptTranOper.ADOTable1.close;
          FrmFiltroTransOper.FormStyle:=fsStayOnTop;
     end
     else
          ShowMessage('No se encuentran registros para el criterio seleccionado');
end;

procedure TFrmFiltroTransOper.FormShow(Sender: TObject);
begin
     desde.DateTime:=Date;
     hasta.DateTime:=date;
     operadores.Active:=true;
     //En duro... by Alex.
        cbturno.items.add('Todos');
        cbturno.items.add('1');
        cbturno.items.add('2');
        cbturno.items.add('3');
        cbturno.items.add('4');
        cbturno.items.add('5');
        cbturno.items.add('6');
        cbturno.items.add('7');
        cbturno.items.add('8');
        cbturno.items.add('9');
        cbturno.items.add('10');
        cbturno.Itemindex:=0;
     //..........
end;

procedure TFrmFiltroTransOper.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
     operadores.Active:=false;
end;



procedure TFrmFiltroTransOper.TipoClick(Sender: TObject);
begin
  Transaccion.Enabled:=Tipo.Checked;
  chkrazones.Checked:=false;
  chkrazones.Visible:=false;
end;


procedure TFrmFiltroTransOper.HolaClick(Sender: TObject);
begin
   try
      if not IsForm('TFrmAyuda')
      then Application.CreateForm(TFrmAyuda, FrmAyuda);

      FrmAyuda.ShowModal;
   finally
      FrmAyuda.Free;
   end;
end;

end.

