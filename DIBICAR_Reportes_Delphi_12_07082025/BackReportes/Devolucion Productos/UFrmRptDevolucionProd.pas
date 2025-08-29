unit UFrmRptDevolucionProd;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DBCtrls, ComCtrls, ExtCtrls, DB, Shared,
  Data.Win.ADODB, QuickRpt;

type
  TFrmFiltroDevolucionProd = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    Chk_Fecha: TCheckBox;
    Panel1: TPanel;
    Label3: TLabel;
    chk_operador: TCheckBox;
    cbx_operador: TDBLookupComboBox;
    Panel2: TPanel;
    Label4: TLabel;
    cbx_producto: TDBLookupComboBox;
    chk_producto: TCheckBox;
    GroupBox1: TGroupBox;
    rdb_enlinea: TRadioButton;
    rdb_historico: TRadioButton;
    Button1: TButton;
    Button2: TButton;
    DataSource1: TDataSource;
    DataSource2: TDataSource;
    Q1: TADOQuery;
    Q2: TADOQuery;
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure chk_operadorClick(Sender: TObject);
    procedure chk_productoClick(Sender: TObject);
    procedure rdb_enlineaClick(Sender: TObject);
    procedure rdb_historicoClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure hastaExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroDevolucionProd: TFrmFiltroDevolucionProd;

implementation

uses UFrmQrpDevolucionProd, DmBD, UfrmFirma;

{$R *.dfm}

procedure TFrmFiltroDevolucionProd.Button2Click(Sender: TObject);
begin
    Close;
end;

procedure TFrmFiltroDevolucionProd.FormCreate(Sender: TObject);
begin
    Desde.DateTime:=Date;
    Hasta.DateTime:=Date;
end;

procedure TFrmFiltroDevolucionProd.hastaExit(Sender: TObject);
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

procedure TFrmFiltroDevolucionProd.chk_operadorClick(Sender: TObject);
begin
    if chk_operador.Checked then
       cbx_operador.Enabled:=True
    else
       cbx_operador.Enabled:=False;

end;

procedure TFrmFiltroDevolucionProd.chk_productoClick(Sender: TObject);
begin
    if chk_producto.Checked then
        cbx_producto.Enabled:=True
    else
        cbx_producto.Enabled:=False;
end;

procedure TFrmFiltroDevolucionProd.rdb_enlineaClick(Sender: TObject);
begin
    if rdb_enlinea.Checked then
       chk_fecha.Checked:=False;
        
end;

procedure TFrmFiltroDevolucionProd.rdb_historicoClick(Sender: TObject);
begin
    if rdb_historico.Checked then
       chk_fecha.Checked:=True;

end;

procedure TFrmFiltroDevolucionProd.Button1Click(Sender: TObject);
var
    s:string;
    FiltroFecha,FiltroOp,FiltroProd,TablaMesa:string;
    qSelect:string;
begin
    FormatSettings.DateSeparator:= '-';
    FormatSettings.ShortDateFormat:='yyyy-mm-dd';

    Application.CreateForm(TFrmRptDevolucionProd,FrmRptDevolucionProd);

    FiltroFecha:='';
    FiltroOp:='';
    FiltroProd:='';
    if chk_fecha.Checked then begin
        FiltroFecha:=' and  m.fecha>='''+DateToStr(Desde.DateTime)+''' and m.fecha <='''+DateToStr(Hasta.DateTime)+''' ';
        FormatSettings.ShortDateFormat:='dd-mm-yyyy';
        FrmRptDevolucionProd.desde.Caption:=DateToStr(Desde.DateTime);
        FrmRptDevolucionProd.hasta.Caption:=DateToStr(Hasta.DateTime);
    end;

    if chk_operador.Checked then
        FiltroOp:=' and p.id_operador='+IntToStr(cbx_operador.KeyValue)+' ';

    if chk_producto.Checked then
        FiltroProd:=' and p.id_producto='+IntToStr(cbx_producto.KeyValue)+' ';

    if rdb_enlinea.Checked then begin
        qSelect:='select p.id_mesa,p.id_operador,p.id_producto,p.preciounit,p.cantidad,getdate() as ''fecha'', convert(varchar,p.hora,8) as [hora],'
                    +'p.id_razon,pr.descripcion as ''nombre_producto'', r.descripcion as ''nombre_razon'','
                    +'o.nombre as ''nombre_operador'' ';
        TablaMesa:=' mesa m, ';

        FrmRptDevolucionProd.desde.Caption:=DiaFiscalBD;
        FrmRptDevolucionProd.hasta.Caption:=DiaFiscalBD;
    end
    else begin
        qSelect:='select p.id_mesa,p.id_operador,p.id_producto,p.preciounit,p.cantidad,m.fecha as ''fecha'', convert(varchar,p.hora,8) as [hora],'
                    +'p.id_razon,pr.descripcion as ''nombre_producto'', r.descripcion as ''nombre_razon'','
                    +'o.nombre as ''nombre_operador'' ';
       TablaMesa:=' mesahist m, ';
    end;


    s:=qSelect
        +'from pedido_anul p, '
        +TablaMesa
        +'producto pr, razones r, operador o '
        +'where p.id_mesa=m.id_mesa and p.id_producto=pr.id_producto '
        +'and p.id_razon=r.id_razon and p.id_operador=o.id_operador and p.TIPO_ACCION=''ANULA'' ' //Se agrega para traer solo anulados
        +FiltroFecha
        +FiltroOp
        +FiltroProd;

    FrmRptDevolucionProd.ADOQuery1.Close;
    FrmRptDevolucionProd.ADOQuery1.SQL.Clear;
    FrmRptDevolucionProd.ADOQuery1.SQL.Add(s);
    FrmRptDevolucionProd.ADOQuery1.Open;

    if FrmRptDevolucionProd.ADOQuery1.Eof then
        ShowMessage('No existen datos para mostrar')
    else

        FrmRptDevolucionProd.ListadoProd.Preview;

//        qrc_devolucion.Preview;

end;

end.
