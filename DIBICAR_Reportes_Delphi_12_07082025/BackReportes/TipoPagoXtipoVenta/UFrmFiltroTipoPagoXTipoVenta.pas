unit UFrmFiltroTipoPagoXTipoVenta;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ExtCtrls,
  Vcl.DBCtrls, Data.DB, Bde.DBTables, Shared;

type
  TFrmFiltroTipoPagoXTipoVenta = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    chk_fecha: TCheckBox;
    Panel1: TPanel;
    chk_FormaPago: TCheckBox;
    cbx_FormaPago: TDBLookupComboBox;
    Panel2: TPanel;
    chk_TipoVenta: TCheckBox;
    Label3: TLabel;
    Label4: TLabel;
    Button1: TButton;
    cbx_TipoVenta: TComboBox;
    Query1: TQuery;
    DataSource1: TDataSource;
    Button2: TButton;
    Query2: TQuery;
    Query3: TQuery;
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure chk_FormaPagoClick(Sender: TObject);
    procedure chk_TipoVentaClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroTipoPagoXTipoVenta: TFrmFiltroTipoPagoXTipoVenta;

implementation

{$R *.dfm}

uses UFrmRptFormaPagoXTipoVenta;

procedure TFrmFiltroTipoPagoXTipoVenta.Button1Click(Sender: TObject);
VAR
  s:string;
  FiltroFecha,FiltroFormaPago,FiltroTipoVenta:string;
  FiltroFechaDos:string;
begin
   FiltroFecha:='';
   FiltroFormaPago:='';
   FiltroTipoVenta:='';
   FormatSettings.DateSeparator:='-';
   FormatSettings.ShortDateFormat:='yyyy-mm-dd';

   Application.CreateForm(TFrmRptFormaPagoXTipoVenta, FrmRptFormaPagoXTipoVenta);

   if chk_fecha.Checked then begin
       FiltroFecha:=' and fecha>="'+DateToStr(desde.DateTime)+'" and fecha<="'+DateToStr(hasta.DateTime)+'" ';
       FiltroFechaDos:=' and m.fecha>="'+DateToStr(desde.DateTime)+'" and m.fecha<="'+DateToStr(hasta.DateTime)+'" ';

       FormatSettings.ShortDateFormat:='dd-mm-yyyy';
       FrmRptFormaPagoXTipoVenta.LblFecha.Caption:='FECHAS: '+DateToStr(desde.DateTime)+' A '+DateToStr(hasta.DateTime);

       FormatSettings.ShortDateFormat:='yyyy-mm-dd';
   end;

   if chk_FormaPago.Checked then
       FiltroFormaPago:=' and id_tipopago='+IntToStr(cbx_FormaPago.KeyValue);

   if chk_TipoVenta.Checked then begin
       case cbx_TipoVenta.ItemIndex of
          1: FiltroTipoVenta:=' and m.numero = 999 ';
          2: FiltroTipoVenta:=' and m.numero = 99999 ';
          3: FiltroTipoVenta:=' and m.numero <> 999 and m.numero <> 9999 and m.numero <> 99999 ';
          4: FiltroTipoVenta:=' and m.numero <> 9999 ';
       end;
   end;

   s:='delete from rpttipopagoxtipoventa';
   PQuery(Query2,s,'e','');

   s:='select distinct(id_tipopago) as ID, tipo_pago from fpago_mesahist where  id_tipopago < 6000 and id_mesa NOT IN(-1,-2) '
        +FiltroFecha
        +FiltroFormaPago
        +' order by id_tipopago';
   PQuery(Query2,s,'o','');
   while Not(Query2.Eof) do begin
      s:='insert into rpttipopagoxtipoventa (id_tipopago, tipo_pago) values ('
            +Query2.FieldByName('id').AsString+','
            +'"'+Query2.FieldByName('tipo_pago').AsString+'")';
      PQuery(Query3,s,'e','');


      Query2.Next;
   end;


   {AUTOSERVICIO}
   s:='select m.id_mesa, m.numero, SUM(f.monto) as Total, r.id_tipopago '
        +'from mesahist m, fpago_mesahist f, rpttipopagoxtipoventa r '
        +'where m.id_mesa=f.id_mesa and f.id_tipopago=r.id_tipopago '
        +FiltroFechaDos
        +' and m.numero = 999 '
        +' GROUP BY r.id_tipopago';
   PQuery(Query2,s,'o','');
   while Not(Query2.Eof) do begin
      s:='update rpttipopagoxtipoventa set monto_autoservicio='+Query2.FieldByName('Total').AsString
            +' where id_tipopago='+Query2.FieldByName('id_tipopago').AsString;
      PQuery(Query3,s,'e','');

      Query2.Next;
   end;

   {DELIVERY}
   s:='select m.id_mesa, m.numero, SUM(f.monto) as Total, r.id_tipopago '
        +'from mesahist m, fpago_mesahist f, rpttipopagoxtipoventa r '
        +'where m.id_mesa=f.id_mesa and f.id_tipopago=r.id_tipopago '
        +FiltroFechaDos
        +' and m.numero = 99999 '
        +' GROUP BY r.id_tipopago';
   PQuery(Query2,s,'o','');
   while Not(Query2.Eof) do begin
      s:='update rpttipopagoxtipoventa set monto_delivery='+Query2.FieldByName('Total').AsString
            +' where id_tipopago='+Query2.FieldByName('id_tipopago').AsString;
      PQuery(Query3,s,'e','');

      Query2.Next;
   end;

   {SALON}
   s:='select m.id_mesa, m.numero, SUM(f.monto) as Total, r.id_tipopago '
        +'from mesahist m, fpago_mesahist f, rpttipopagoxtipoventa r '
        +'where m.id_mesa=f.id_mesa and f.id_tipopago=r.id_tipopago '
        +FiltroFechaDos
        +' and m.numero <> 999 and m.numero <> 9999 and m.numero <> 99999 '
        +' GROUP BY r.id_tipopago';
   PQuery(Query2,s,'o','');
   while Not(Query2.Eof) do begin
      s:='update rpttipopagoxtipoventa set monto_salon='+Query2.FieldByName('Total').AsString
            +' where id_tipopago='+Query2.FieldByName('id_tipopago').AsString;
      PQuery(Query3,s,'e','');

      Query2.Next;
   end;

   {VENTADIRECTA}
   s:='select m.id_mesa, m.numero, SUM(f.monto) as Total, r.id_tipopago '
        +'from mesahist m, fpago_mesahist f, rpttipopagoxtipoventa r '
        +'where m.id_mesa=f.id_mesa and f.id_tipopago=r.id_tipopago '
        +FiltroFechaDos
        +' and m.numero = 9999 '
        +' GROUP BY r.id_tipopago';
   PQuery(Query2,s,'o','');
   while Not(Query2.Eof) do begin
      s:='update rpttipopagoxtipoventa set monto_ventadirecta='+Query2.FieldByName('Total').AsString
            +' where id_tipopago='+Query2.FieldByName('id_tipopago').AsString;
      PQuery(Query3,s,'e','');

      Query2.Next;
   end;

   s:='update rpttipopagoxtipoventa set monto_delivery=0 where monto_delivery is NULL';
   PQuery(Query3,s,'e','');

   s:='update rpttipopagoxtipoventa set monto_autoservicio=0 where monto_autoservicio is NULL';
   PQuery(Query3,s,'e','');

   s:='update rpttipopagoxtipoventa set monto_salon=0 where monto_salon is NULL';
   PQuery(Query3,s,'e','');

   s:='update rpttipopagoxtipoventa set monto_ventadirecta=0 where monto_ventadirecta is NULL';
   PQuery(Query3,s,'e','');

   s:='select * from rpttipopagoxtipoventa';
   FrmRptFormaPagoXTipoVenta.Query1.Close;
   FrmRptFormaPagoXTipoVenta.Query1.SQL.Clear;
   FrmRptFormaPagoXTipoVenta.Query1.SQL.Add(s);
   FrmRptFormaPagoXTipoVenta.Query1.Open;
   if FrmRptFormaPagoXTipoVenta.Query1.Eof then
      ShowMessage('No existen datos para mostrar')
   else
      FrmRptFormaPagoXTipoVenta.QR1.Preview;

end;

procedure TFrmFiltroTipoPagoXTipoVenta.Button2Click(Sender: TObject);
begin
    Close;
end;

procedure TFrmFiltroTipoPagoXTipoVenta.chk_FormaPagoClick(Sender: TObject);
begin
    if chk_FormaPago.Checked then
        cbx_FormaPago.Enabled:=True
    else
        cbx_FormaPago.Enabled:=False;
end;

procedure TFrmFiltroTipoPagoXTipoVenta.chk_TipoVentaClick(Sender: TObject);
begin
    if chk_TipoVenta.Checked then
        cbx_TipoVenta.Enabled:=True
    else
        cbx_TipoVenta.Enabled:=False;
end;

procedure TFrmFiltroTipoPagoXTipoVenta.FormCreate(Sender: TObject);
begin
    Desde.DateTime:=Date;
    Hasta.DateTime:=Date;
end;

end.
