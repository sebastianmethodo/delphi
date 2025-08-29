unit UFrmFiltroVentaMenu;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DB, ComCtrls, ExtCtrls, DBCtrls, Data.Win.ADODB;

type
  TFrmFiltroVtaMenu = class(TForm)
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
    chk_menu: TCheckBox;
    cbx_menu: TDBLookupComboBox;
    Label3: TLabel;
    Panel7: TPanel;
    Label9: TLabel;
    chk_operador: TCheckBox;
    cbx_operador: TDBLookupComboBox;
    DataSource1: TDataSource;
    DataSource2: TDataSource;
    qSS_VtaMenu1: TADOQuery;
    qSS_VtaMenu2: TADOQuery;
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure rbOnlineClick(Sender: TObject);
    procedure chk_menuClick(Sender: TObject);
    procedure chk_operadorClick(Sender: TObject);
    procedure Chk_TodosClick(Sender: TObject);
    procedure chk_fechasClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure hastaExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroVtaMenu: TFrmFiltroVtaMenu;

implementation

uses UFrmRptVentaMenu, DmBD;

{$R *.dfm}

procedure TFrmFiltroVtaMenu.Button2Click(Sender: TObject);
begin
    Close;
end;

procedure TFrmFiltroVtaMenu.FormCreate(Sender: TObject);
begin
  Desde.DateTime:=Date;
  Hasta.DateTime:=Date;
end;

procedure TFrmFiltroVtaMenu.rbOnlineClick(Sender: TObject);
begin
    if rbonline.Checked then begin
        chk_fechas.Checked:=False;
        chk_todos.Checked:=False;
    end

end;

procedure TFrmFiltroVtaMenu.chk_menuClick(Sender: TObject);
begin
    if chk_menu.Checked then
        cbx_menu.Enabled:=True
    else
        cbx_menu.Enabled:=False;
end;

procedure TFrmFiltroVtaMenu.chk_operadorClick(Sender: TObject);
begin
    if chk_operador.Checked then
        cbx_operador.Enabled:=True
    else
        cbx_operador.Enabled:=False;
end;

procedure TFrmFiltroVtaMenu.Chk_TodosClick(Sender: TObject);
begin
    if chk_todos.Checked then begin
        chk_fechas.Checked:=False;
        chk_menu.Checked:=False;
        chk_operador.Checked:=False;
    end;
end;

procedure TFrmFiltroVtaMenu.chk_fechasClick(Sender: TObject);
begin
    if chk_fechas.Checked then
        chk_todos.Checked:=False;
end;

procedure TFrmFiltroVtaMenu.Button1Click(Sender: TObject);
var
  FiltroFechas,FiltroOperador,FiltroMenu:string;
  s:string;
  TablaMenu,TablaCambio,Fechita,WhereCambio:string;
  Diferencia:real;
begin
    FormatSettings.DateSeparator := '-';
    FormatSettings.ShortDateFormat:='yyyy-mm-dd';

    FiltroFechas:='';
    FiltroOperador:='';
    FiltroMenu:='';

    Application.CreateForm(TFrmRptVentaMenu,FrmRptVentaMenu);
    FormatSettings.ShortDateFormat:='dd-mm-yyyy';
    if rbhistoricos.Checked then
        FrmRptVentaMenu.QRLabel9.Caption:='Fecha: '+DateToStr(desde.DateTime)+' hasta: '+DateToStr(hasta.DateTime)
    else
        FrmRptVentaMenu.QRLabel9.Caption:='Fecha: '+DateToStr(date);

    FormatSettings.ShortDateFormat:='yyyy-mm-dd';
    if chk_fechas.Checked then
        FiltroFechas:=' and v.fecha >='''+DateToStr(desde.DateTime)+''' and v.fecha <='''+DateToStr(hasta.DateTime)+''' ';

    if chk_menu.Checked then
        FiltroMenu:=' and v.id_menuespecial='+IntToStr(cbx_menu.KeyValue)+' ';

    if chk_operador.Checked then
        FiltroOperador:=' and v.id_operador='+IntToStr(cbx_operador.KeyValue)+' ';

    if rbHistoricos.Checked then begin
        TablaMenu:=' venta_menuespecial_hist v, operador o, menu_especial m ';
        TablaCambio:=' cambio_productohist ';
        Fechita:=' v.fecha as ''fechita'' ';
        WhereCambio:=' where fecha >='''+DateToStr(desde.DateTime)+''' and fecha <='''+DateToStr(hasta.DateTime)+''' ';

    end
    else begin
        TablaMenu:=' pedido_menu_especial v, operador o, menu_especial m ';
        TablaCambio:=' cambio_producto ';
        Fechita:=' CURDATE() as ''fechita'' ';
        WhereCambio:=' ';
    end;

    //Limpio la tabla del Rpt
    s:='delete from rptmenu';
    ModuloBD.Q1.Close;
    ModuloBD.Q1.SQL.Clear;
    ModuloBD.Q1.SQL.Add(s);
    ModuloBD.Q1.ExecSQL;

    //Genero la consulta, según los filtros
    s:='SELECT v.id_menuespecial,v.id_mesa, v.id_operador, v.preciounit, v.cantidad, o.nombre, m.descripcion, '
        +Fechita
        +'FROM '+
        TablaMenu
        +' WHERE v.id_operador=o.id_operador and v.id_menuespecial=m.id_menuespecial '
        +FiltroFechas
        +FiltroMenu
        +FiltroOperador
        +' ORDER BY fechita';
    ModuloBD.Q1.Close;
    ModuloBD.Q1.SQL.Clear;
    ModuloBD.Q1.SQL.Add(s);
    ModuloBD.Q1.Open;

    while not ModuloBD.Q1.Eof do begin
        s:='INSERT INTO rptmenu (id_menuespecial,descripcion,operador,fecha,id_mesa,cantidad,precio) '
              +' values ('
              +ModuloBD.Q1.FieldByName('id_menuespecial').AsString+','
              +''''+ModuloBD.Q1.FieldByName('descripcion').AsString+''','
              +''''+ModuloBD.Q1.FieldByName('nombre').AsString+''','
              +''''+ModuloBD.Q1.FieldByName('fechita').AsString+''','
              +ModuloBD.Q1.FieldByName('id_mesa').AsString+','
              +ModuloBD.Q1.FieldByName('cantidad').AsString+','
              +ModuloBD.Q1.FieldByName('preciounit').AsString+')';
        ModuloBD.Q2.Close;
        ModuloBD.Q2.SQL.Clear;
        ModuloBD.Q2.SQL.Add(s);
        ModuloBD.Q2.ExecSQL;

        ModuloBD.Q1.Next;
    end;

    s:='select id_mesa, sum(precio_producto_entra) as suma_prod_entra, '
        +' sum(precio_producto_sale) as suma_prod_sale '
        +' from '
        +TablaCambio
        +WhereCambio
        +' group by id_mesa';
    ModuloBD.Q1.Close;
    ModuloBD.Q1.SQL.Clear;
    ModuloBD.Q1.SQL.Add(s);
    ModuloBD.Q1.Open;
    Diferencia:=0;
    while not ModuloBD.Q1.Eof do begin
        Diferencia:=ModuloBD.Q1.FieldByName('suma_prod_entra').AsFloat - ModuloBD.Q1.FieldByName('suma_prod_sale').AsFloat;

        if Diferencia > 0 then begin
            s:='UPDATE rptmenu SET diferencia='+FloatToStr(Diferencia)
                  +', total=precio+'+FloatToStr(Diferencia)
                  +' WHERE id_mesa='+ModuloBD.Q1.FieldByName('id_mesa').AsString;
        end
        else begin
            s:='UPDATE rptmenu SET diferencia=0'
                  +', total=precio'
                  +' WHERE id_mesa='+ModuloBD.Q1.FieldByName('id_mesa').AsString;
        end;

        ModuloBD.Q2.Close;
        ModuloBD.Q2.SQL.Clear;
        ModuloBD.Q2.SQL.Add(s);
        ModuloBD.Q2.ExecSQL;

        ModuloBD.Q1.Next;
    end;

    //ultimos ajustes
    s:='update rptmenu set diferencia=0 where diferencia is NULL';
    ModuloBD.Q2.Close;
    ModuloBD.Q2.SQL.Clear;
    ModuloBD.Q2.SQL.Add(s);
    ModuloBD.Q2.ExecSQL;

    s:='update rptmenu set total=precio where total is NULL';
    ModuloBD.Q2.Close;
    ModuloBD.Q2.SQL.Clear;
    ModuloBD.Q2.SQL.Add(s);
    ModuloBD.Q2.ExecSQL;

    s:='select * from rptmenu';
    FrmRptVentaMenu.ADOQuery1.Close;
    FrmRptVentaMenu.ADOQuery1.SQL.Clear;
    FrmRptVentaMenu.ADOQuery1.SQL.Add(s);
    FrmRptVentaMenu.ADOQuery1.Open;

    if FrmRptVentaMenu.ADOQuery1.Eof then
        ShowMessage('No hay datos para mostrar')
    else
        FrmRptVentaMenu.ListaMenu.Preview;
end;

procedure TFrmFiltroVtaMenu.hastaExit(Sender: TObject);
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
