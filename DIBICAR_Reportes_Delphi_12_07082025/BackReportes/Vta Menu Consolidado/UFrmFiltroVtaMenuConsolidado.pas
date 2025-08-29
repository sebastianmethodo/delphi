unit UFrmFiltroVtaMenuConsolidado;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBCtrls, StdCtrls, ComCtrls, ExtCtrls, Data.Win.ADODB;

type
  TFrmFiltroVtaMenuConsolidado = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    chk_fechas: TCheckBox;
    GroupBox2: TGroupBox;
    rbHistoricos: TRadioButton;
    rbOnline: TRadioButton;
    Panel4: TPanel;
    Label6: TLabel;
    Chk_Todos: TCheckBox;
    Panel1: TPanel;
    Label3: TLabel;
    chk_menu: TCheckBox;
    cbx_menu: TDBLookupComboBox;
    Panel7: TPanel;
    Label9: TLabel;
    chk_operador: TCheckBox;
    cbx_operador: TDBLookupComboBox;
    DataSource1: TDataSource;
    DataSource2: TDataSource;
    Panel2: TPanel;
    Label4: TLabel;
    chk_centroingreso: TCheckBox;
    cbx_centroingreso: TDBLookupComboBox;
    DataSource3: TDataSource;
    ADOQuery1: TADOQuery;
    ADOQuery2: TADOQuery;
    ADOQuery3: TADOQuery;
    procedure hastaExit(Sender: TObject);
    procedure chk_menuClick(Sender: TObject);
    procedure chk_operadorClick(Sender: TObject);
    procedure chk_centroingresoClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroVtaMenuConsolidado: TFrmFiltroVtaMenuConsolidado;

implementation

uses UFrmRptVtaMenuConsolidado, DmBD;

{$R *.dfm}

procedure TFrmFiltroVtaMenuConsolidado.hastaExit(Sender: TObject);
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
       Showmessage('La fecha ''hasta'' no puede ser menor que la fecha ''desde''');
       hasta.SetFocus;
   end;
end;

procedure TFrmFiltroVtaMenuConsolidado.chk_menuClick(Sender: TObject);
begin
    if chk_menu.Checked then
        cbx_menu.Enabled:=True
    else
        cbx_menu.Enabled:=False;
end;

procedure TFrmFiltroVtaMenuConsolidado.chk_operadorClick(Sender: TObject);
begin
    if chk_operador.Checked then
        cbx_operador.Enabled:=True
    else
        cbx_operador.Enabled:=False;
end;

procedure TFrmFiltroVtaMenuConsolidado.chk_centroingresoClick(
  Sender: TObject);
begin
    if chk_centroingreso.Checked then
        cbx_centroingreso.Enabled:=True
    else
        cbx_centroingreso.Enabled:=False;
end;

procedure TFrmFiltroVtaMenuConsolidado.Button2Click(Sender: TObject);
begin
    Close;
end;

procedure TFrmFiltroVtaMenuConsolidado.FormCreate(Sender: TObject);
begin
    Desde.DateTime:=Date;
    Hasta.DateTime:=Date;
end;

procedure TFrmFiltroVtaMenuConsolidado.Button1Click(Sender: TObject);
var
  FiltroFechas,FiltroMenu,FiltroOperador:string;
  s,FiltroCentroIngreso:string;
  Hist,EnLinea,TipoTabla:string;
  Filtros:string;
  s2:string;
begin
    FormatSettings.DateSeparator := '-';
    FormatSettings.ShortDateFormat:='yyyy-mm-dd';

    FiltroFechas:='';
    FiltroMenu:='';
    FiltroOperador:='';
    FiltroCentroIngreso:='';

    Application.CreateForm(TFrmRptVtaMenuConsolidado,FrmRptVtaMenuConsolidado);

    if chk_fechas.Checked then
        FiltroFechas:=' and v.fecha>='''+DateToStr(Desde.DateTime)+''' and v.fecha<='''+DateToStr(hasta.DateTime)+''' ';

    if chk_menu.Checked then
        FiltroMenu:=' and v.id_menuespecial='+IntToStr(cbx_menu.KeyValue);

    if chk_operador.Checked then begin
        FiltroOperador:=' and v.id_operador='+IntToStr(cbx_operador.KeyValue);
        Filtros:='Operador: '+cbx_operador.Text;
    end
    else
        Filtros:='Operador: TODOS';

    if chk_centroingreso.Checked then begin
        FiltroCentroIngreso:=' and v.id_centroingreso='+IntToStr(cbx_centroingreso.KeyValue);
        Filtros:=Filtros+' - Centro Ingreso: '+cbx_centroingreso.Text;
    end
    else
        Filtros:=Filtros+' - Centro Ingreso: TODOS';

    if rbHistoricos.Checked then begin
        TipoTabla:=' venta_menuespecial_hist v,';

        FormatSettings.ShortDateFormat:='dd-mm-yyyy';
        FrmRptVtaMenuConsolidado.LblFecha.Caption:='Fechas de: '+DateToStr(desde.DateTime)+' hasta: '+DateToStr(hasta.DateTime);
        FrmRptVtaMenuConsolidado.LblFiltros.Caption:=Filtros;
        FormatSettings.ShortDateFormat:='yyyy-mm-dd';

        s2:='select Sum(cantidad*preciounit) as totalVta from venta_menuespecial_hist where fecha>='''+DateToStr(desde.DateTime)
              +''' and fecha<='''+DateToStr(hasta.DateTime)+'''';
        FrmRptVtaMenuConsolidado.ADOQuery2.Close;
        FrmRptVtaMenuConsolidado.ADOQuery2.SQL.Clear;
        FrmRptVtaMenuConsolidado.ADOQuery2.SQL.Add(s2);
        FrmRptVtaMenuConsolidado.ADOQuery2.Open;
    end
    else begin
        TipoTabla:=' pedido_menu_especial v,';

        FormatSettings.ShortDateFormat:='dd-mm-yyyy';
        FrmRptVtaMenuConsolidado.LblFecha.Caption:=DateToStr(Date);
        FrmRptVtaMenuConsolidado.LblFiltros.Caption:=Filtros;
        FormatSettings.ShortDateFormat:='yyyy-mm-dd';
        s2:='select Sum(cantidad*preciounit) as totalVta from pedido_menu_especial';
        FrmRptVtaMenuConsolidado.ADOQuery2.Close;
        FrmRptVtaMenuConsolidado.ADOQuery2.SQL.Clear;
        FrmRptVtaMenuConsolidado.ADOQuery2.SQL.Add(s2);
        FrmRptVtaMenuConsolidado.ADOQuery2.Open;
    end;


    s:='select v.id_menuespecial, m.descripcion, sum(v.cantidad) as Cant, v.preciounit, '
          +'Sum(v.cantidad*v.preciounit) as total, v.id_centroingreso, c.nombre as ''CIngreso'', '
          +'v.id_operador, o.nombre as ''Operador'' '
          +'from '+TipoTabla+' menu_especial m, centro_ingreso c, operador o '
          +'where v.id_menuespecial=m.id_menuespecial and v.id_centroingreso=c.id_centroingreso '
          +'and v.id_operador=o.id_operador '
          +FiltroFechas
          +FiltroMenu
          +FiltroOperador
          +FiltroCentroIngreso
          +' group by v.id_menuespecial,m.descripcion,v.preciounit,v.id_centroingreso,c.nombre,v.id_operador,o.nombre ';

   FrmRptVtaMenuConsolidado.ADOQuery1.Close;
   FrmRptVtaMenuConsolidado.ADOQuery1.SQL.Clear;
   FrmRptVtaMenuConsolidado.ADOQuery1.SQL.Add(s);
   FrmRptVtaMenuConsolidado.ADOQuery1.Open;

   if FrmRptVtaMenuConsolidado.ADOQuery1.Eof then
      ShowMessage('No existen datos para mostrar')
   else
      FrmRptVtaMenuConsolidado.RptVtaMenu.Preview;





end;

end.
