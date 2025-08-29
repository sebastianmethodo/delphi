unit UFrmFiltroVoucherTransbank;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.DBCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls, Data.DB, Bde.DBTables;

type
  TFrmFiltroVoucherTransbank = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    chk_fechas: TCheckBox;
    Panel2: TPanel;
    Label4: TLabel;
    cbx_tipopago: TDBLookupComboBox;
    chk_tipopago: TCheckBox;
    Hola: TButton;
    Button2: TButton;
    Button1: TButton;
    DS_TipoPago: TDataSource;
    qTipoPago: TQuery;
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure HolaClick(Sender: TObject);
    procedure chk_tipopagoClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure hastaExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroVoucherTransbank: TFrmFiltroVoucherTransbank;

implementation

uses UFrmAyuda, UFrmRptVoucherTransbak;

{$R *.dfm}

procedure TFrmFiltroVoucherTransbank.Button1Click(Sender: TObject);
var
  s:string;
  FiltroFecha,FiltroTipoPago:string;
begin
    FormatSettings.ShortTimeFormat:='hh:mm:ss';
    FormatSettings.TimeSeparator:=':';

    FormatSettings.DateSeparator:='-';
    FormatSettings.ShortDateFormat:='yyyy-mm-dd';

    FiltroFecha:='';
    FiltroTipoPago:='';

    Application.CreateForm(TUFrmRptVoucherTransbank,UFrmRptVoucherTransbank);
    if chk_fechas.Checked then begin
        FiltroFecha:=' and vt.fecha>="'+DateToStr(Desde.DateTime)+'" and vt.fecha<="'+DateToStr(Hasta.DateTime)+'" ';
        FormatSettings.ShortDateFormat:='dd-mm-yyyy';
        UFrmRptVoucherTransbank.desde.Caption:=DateToStr(Desde.DateTime);
        UFrmRptVoucherTransbank.hasta.Caption:=DateToStr(Hasta.DateTime);
    end;

    if chk_tipopago.Checked then
        FiltroTipoPago:=' and vt.id_tipopago='+IntToStr(cbx_tipopago.KeyValue);

    s:='select vt.id_mesa, vt.id_tipopago, tp.nombre, vt.numero_voucher, vt.fecha, vt.hora, vt.monto '
        +'from voucher_transbank vt, tipo_pago tp where vt.id_tipopago=tp.id_tipopago '
        +FiltroFecha
        +FiltroTipoPago
        +' order by vt.fecha';

    UFrmRptVoucherTransbank.qVoucher.Close;
    UFrmRptVoucherTransbank.qVoucher.SQL.Clear;
    UFrmRptVoucherTransbank.qVoucher.SQL.Add(s);
    UFrmRptVoucherTransbank.qVoucher.Open;

    if UFrmRptVoucherTransbank.qVoucher.Eof then
        ShowMessage('No existen datos para mostrar')
    else
        UFrmRptVoucherTransbank.VoucherTransbank.Preview;

end;

procedure TFrmFiltroVoucherTransbank.Button2Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmFiltroVoucherTransbank.chk_tipopagoClick(Sender: TObject);
begin
    if chk_tipopago.Checked then
        cbx_tipopago.Enabled:=True
    else
        cbx_tipopago.Enabled:=False;
end;

procedure TFrmFiltroVoucherTransbank.FormCreate(Sender: TObject);
begin
  Desde.DateTime:=Date;
  Hasta.DateTime:=Date;
end;

procedure TFrmFiltroVoucherTransbank.hastaExit(Sender: TObject);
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

procedure TFrmFiltroVoucherTransbank.HolaClick(Sender: TObject);
begin
  Application.CreateForm(TFrmAyuda,FrmAyuda);
  FrmAyuda.ShowModal;
  FrmAyuda.Destroy;
end;

end.
