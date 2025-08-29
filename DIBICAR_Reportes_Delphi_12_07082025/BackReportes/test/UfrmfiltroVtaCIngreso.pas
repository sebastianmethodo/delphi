unit Ufrmfiltroformapago;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, ExtCtrls,ufrmrptformapago, DBCtrls, Db, DBTables;

type
  TFrmFiltroFormaPago = class(TForm)
    Panel1: TPanel;
    CheckBox1: TCheckBox;
    Button1: TButton;
    Button2: TButton;
    GroupBox1: TGroupBox;
    Historicos: TRadioButton;
    Actuales: TRadioButton;
    Label1: TLabel;
    Label2: TLabel;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    Panel4: TPanel;
    Label4: TLabel;
    CheckBox2: TCheckBox;
    DBTipo: TDBLookupComboBox;
    DataSource1: TDataSource;
    TipoPago: TTable;
    TipoPagoId_TipoPago: TIntegerField;
    TipoPagoNombre: TStringField;
    TipoPagoDescripcion: TStringField;
    TipoPagoValor: TFloatField;
    TipoPagoPrioridad: TIntegerField;
    TipoPagoFactor: TSmallintField;
    TipoPagoId_Propina: TIntegerField;
    procedure Button2Click(Sender: TObject);
    procedure ActualesClick(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure HistoricosClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure CheckBox2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroFormaPago: TFrmFiltroFormaPago;
implementation

{$R *.DFM}

procedure TFrmFiltroFormaPago.Button2Click(Sender: TObject);
begin
  close;
end;

procedure TFrmFiltroFormaPago.ActualesClick(Sender: TObject);
begin
  desde.Enabled:=false;
  hasta.Enabled:=false;
  CheckBox1.Enabled:=false;
  CheckBox1.Checked:=false;
end;

procedure TFrmFiltroFormaPago.CheckBox1Click(Sender: TObject);
begin
  desde.Enabled:=CheckBox1.Checked;
  hasta.Enabled:=CheckBox1.Checked;
end;

procedure TFrmFiltroFormaPago.HistoricosClick(Sender: TObject);
begin
  CheckBox1.Enabled:=true;
end;

procedure TFrmFiltroFormaPago.Button1Click(Sender: TObject);
var
fecha,sql,Check2,Check:string;
begin
   if Desde.Date > Hasta.Date then
    ShowMessage('Fecha Desde es Mayor a la Fecha Hasta')
  else
   begin
       fecha:='';
       sql:='';
       Check2:='';
       Check:='';
       frmRptFormaPago.periodo.caption:='';
       if CheckBox1.Checked then
       begin
            ShortDateFormat:='MM/DD/YYYY';
            fecha:=' fecha>='''+DateToStr(desde.Date)+''' and fecha<='''+DateToStr(hasta.Date)+''' ';
            ShortDateFormat:='DD/MM/YYYY';
            frmRptFormaPago.periodo.caption:='Periodo: '+DateToStr(desde.Date)+' - '+DateToStr(hasta.Date);
       end;
       if (Checkbox2.Checked=True) then
        Check2:='T.Id_TipoPago='+IntToStr(TipoPagoId_TipoPago.Value);
       if Historicos.Checked then
       begin
            if Check2='' then
              sql:='select * '+
                 'from fpago_mesahist f'+
                 ' where '+fecha+
                 'order by fecha,id_tipopago'
            else
              sql:='select * '+
                 'from fpago_mesahist f, Tipo_Pago T '+
                 'where '+fecha+ 'And F.Id_TipoPago=T.Id_TipoPago And '+Check2+
                 'order by fecha,id_tipopago';
            frmRptFormaPago.Fecha.Enabled:=true;
            frmRptFormaPago.LFecha.Enabled:=true;
       end else
       begin
            if Check2<>'' then
              sql:='select * '+
                 'from  fpago_mesa F, Tipo_Pago T'+
                 ' Where F.Id_TipoPago=T.Id_TipoPago And '+Check2+
                 'order by F.id_tipopago'
            else
              sql:='select * '+
                 'from  fpago_mesa '+
                 'order by id_tipopago';
            frmRptFormaPago.Fecha.Enabled:=false;
            frmRptFormaPago.LFecha.Enabled:=false;
       end;
       frmRptFormaPago.Query1.sql.Clear;
       frmRptFormaPago.Query1.sql.Add(sql);
       frmRptFormaPago.Query1.open;
       if frmRptFormaPago.Query1.Eof then
            ShowMessage('No hay Datos')
       else
            frmRptFormaPago.QuickRep1.Preview;
   end;
end;

procedure TFrmFiltroFormaPago.FormShow(Sender: TObject);
begin
   Application.CreateForm(TFrmrptFormapago,FrmrptFormapago);
   TipoPago.Open;
   Desde.Date:=Date;
   Hasta.Date:=Date;
end;

procedure TFrmFiltroFormaPago.CheckBox2Click(Sender: TObject);
begin
  if CheckBox2.Checked then
    DBTipo.Enabled:=True
  else
    DBTipo.Enabled:=False;
end;

end.
