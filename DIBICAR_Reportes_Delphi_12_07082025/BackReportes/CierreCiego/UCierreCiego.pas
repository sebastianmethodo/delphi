unit UCierreCiego;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, Db, shared, StdCtrls, Buttons, Data.Win.ADODB, cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxTextEdit, cxCurrencyEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, Vcl.Menus, cxButtons, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TfrmCierreCiego = class(TForm)
    Label1: TLabel;
    Txt_TipoCierre: TEdit;
    cxgrilla_respuestas: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridLevel2: TcxGridLevel;
    bt_cancela: TcxButton;
    bt_graba: TcxButton;
    ds_memCierreCiego: TDataSource;
    qCierreCiego: TADOQuery;
    mem_CierreCiego: TFDMemTable;
    mem_CierreCiegoid: TIntegerField;
    mem_CierreCiegonombre: TStringField;
    mem_CierreCiegomonto: TFloatField;
    mem_CierreCiegomonto_sistema: TFloatField;
    cxGridDBTableView2id: TcxGridDBColumn;
    cxGridDBTableView2nombre: TcxGridDBColumn;
    cxGridDBTableView2monto: TcxGridDBColumn;
    cxGridDBTableView2monto_sistema: TcxGridDBColumn;
    procedure FormActivate(Sender: TObject);
    procedure bt_cancelaClick(Sender: TObject);
    procedure bt_grabaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure LlenaGrid2(grilla:TStringGrid; Query:TADOQuery;  medidas:array of integer; cols_derecha: array of integer);
  end;

var
  frmCierreCiego: TfrmCierreCiego;
  ArchLog:textfile;
  NombreArchivo:string;


implementation

uses Ufrmlogin, DmBD;

{$R *.DFM}

procedure TfrmCierreCiego.LlenaGrid2(grilla:TStringGrid; Query:TADOQuery;  medidas:array of integer; cols_derecha: array of integer);
begin
end;

procedure TfrmCierreCiego.bt_cancelaClick(Sender: TObject);
begin

   if MessageDlg('¿ Esta seguro de cancelar el cierre ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

      CANCELA_CIERRE_DIARIO_TURNO := True;

      Close;

      Exit;

   end;

end;

procedure TfrmCierreCiego.bt_grabaClick(Sender: TObject);
var

   s : string;

   id_turno, id_Operador : integer;

   MontoSistema, diferencia, Temp : real;

begin

   if MULTIPLES_CAJAS then  begin

      if   UpperCase(Txt_TipoCierre.Text) = 'TURNO'
      then s := 'SELECT max(id_turno) AS elturno FROM turno WHERE  termino<>'''' and fecha='''+Diafiscalbd+''' and caja = '''+COMPUTERNAME+''''
      else s :='SELECT max(id_turno) AS elturno FROM turno WHERE fecha='''+Diafiscalbd+''' and caja = '''+COMPUTERNAME+'''';

   end
   else begin

      if   UpperCase(Txt_TipoCierre.Text) = 'TURNO'
      then s := 'SELECT max(id_turno) AS elturno FROM turno WHERE termino<>'''' and fecha='''+DiafiscalBD+''''
      else s :='SELECT max(id_turno) AS elturno FROM turno WHERE fecha='''+DiafiscalBD+''''

   end;

   PQueryADO(ModuloBD.Q1, s, 'o', '');

   id_turno := ModuloBD.Q1.fieldbyname('elturno').asinteger;

   s := 'Select id_operador From Operador Where Login='''+frmLogin.Edit1.Text+''' And Clave='''+frmLogin.Edit2.text+'''';
   PQueryADO(ModuloBD.SS_Query,s, 'o', '');

   id_Operador := ModuloBD.SS_Query.FieldByName('id_operador').AsInteger;

   if   MULTIPLES_CAJAS
   then s := 'delete from cierre_caja where fecha='''+DiaFiscalBD+''' and id_turno='''+IntToStr(id_turno)+''' and upper(nombre_caja)='''+CAJA+''''
   else s := 'delete from cierre_caja where fecha='''+DiaFiscalBD+''' and id_turno='''+IntToStr(id_turno)+'''';

   PQueryADO(ModuloBD.Q1, s, 'e', '');

   mem_CierreCiego.First;
   mem_CierreCiego.DisableControls;

   while not(mem_CierreCiego.Eof) do begin

      if   MULTIPLES_CAJAS
      then s := 'select sum(monto) montosistema from fpago_mesa where id_tipopago='+mem_CierreCiegoid.AsString
              + ' and upper(nombre_caja) = '''+CAJA+''' and cierre_fiscal=1 '
      else s := 'select sum(monto) montosistema from fpago_mesa where id_tipopago='+mem_CierreCiegoid.AsString+' and cierre_fiscal=1 ';

      PQueryADO(ModuloBD.SS_Query, s, 'o', '');

      if   ModuloBD.SS_Query.FieldByName('montosistema').AsFloat = 0
      then MontoSistema := 0
      else MontoSistema := ModuloBD.SS_Query.FieldByName('montosistema').AsFloat;

      diferencia := mem_CierreCiegomonto.AsFloat - MontoSistema;

      s := 'insert into cierre_caja (fecha, id_turno, id_operador, id_tipopago, montocaja, montosistema, diferencia, nombre_caja) '
         + ' values ( '
         + '''' + DiaFiscalBD + ''','
         + IntToStr(id_turno) + ','
         + IntToStr(id_operador) + ','
         + mem_CierreCiegoid.AsString + ','
         + FloatToStr(mem_CierreCiegomonto.AsFloat) + ','
         + FloatToStr(MontoSistema) + ','
         + FloatToStr(diferencia) + ','
         + '''' + CAJA + ''')';
      PQueryADO(ModuloBD.Q1, s, 'e', 'Inserta cierre_caja');

      mem_CierreCiego.Next;

   end;

   mem_CierreCiego.EnableControls;

   diferencia := 0;

   if   MULTIPLES_CAJAS
   then s := 'select sum(monto) montosistema from fpago_mesa where id_tipopago >= 8000 and id_tipopago <= 8999 and upper(nombre_caja) = '''+CAJA+''''
           + ' and cierre_fiscal=1 '
   else s := 'select sum(monto) montosistema from fpago_mesa where id_tipopago >= 8000 and id_tipopago <= 8999 and cierre_fiscal=1';

   PQueryADO(ModuloBD.SS_Query, s, 'o', '');

   if   NO_USA_RESTA_EFECTIVO
   then diferencia := 0
   else diferencia := diferencia + ModuloBD.SS_Query.FieldByName('montosistema').AsFloat;

   if   MULTIPLES_CAJAS
   then s := 'select sum(monto) montosistema from fpago_mesa where id_tipopago >= 7000 and id_tipopago <= 7999 and upper(nombre_caja) = '''+CAJA+''''
           + ' and cierre_fiscal=1 '
   else s := 'select sum(monto) montosistema from fpago_mesa where id_tipopago >= 7000 and id_tipopago <= 7999 and cierre_fiscal=1 ';

   PQueryADO(ModuloBD.SS_Query, s, 'o', '');

   if   NO_USA_RESTA_EFECTIVO
   then diferencia := 0
   else begin

      mem_CierreCiego.First;

      Temp := mem_CierreCiegomonto.AsFloat;

      diferencia := diferencia + ModuloBD.SS_Query.FieldByName('montosistema').AsFloat;

      diferencia := Temp - diferencia - mem_CierreCiegomonto_sistema.AsFloat;

   end;

   if   MULTIPLES_CAJAS
   then s := 'update cierre_caja set diferencia='+FloatToStr(diferencia)+' where id_tipopago=1000'
           + ' and upper(nombre_caja)='''+CAJA+''' and fecha='''+DiaFiscalBD+''''
           + ' and id_turno='+IntToStr(id_turno)
   else s := 'update cierre_caja set diferencia='+FloatToStr(diferencia)+' where id_tipopago=1000 '
           + ' and fecha='''+DiaFiscalBD+''''
           + ' and id_turno='+IntToStr(id_turno);

   PQueryADO(ModuloBD.Q1, s, 'e', '');

   CANCELA_CIERRE_DIARIO_TURNO := False;

   Close;

end;

procedure TfrmCierreCiego.FormActivate(Sender: TObject);
var

   sql:string;
   id_turno:integer;
   TotalEfectivo,TotalPropinaEfectivo:real;

begin

   if   MULTIPLES_CAJAS
   then sql := 'SELECT max(id_turno) AS elturno FROM turno WHERE termino is not null and  fecha='''+Diafiscalbd+''' and caja = '''+COMPUTERNAME+''''
   else sql := 'SELECT max(id_turno) AS elturno FROM turno WHERE termino is not null  and fecha='''+DiafiscalBD+'''';

   PQueryADO(ModuloBD.Q1,sql,'o','Turno');

   id_turno := ModuloBD.Q1.fieldbyname('elturno').asinteger;

   if MULTIPLES_CAJAS then
       sql:='select sum(monto) MontoSistema from fpago_mesa where id_tipopago>=1000 and id_tipopago<=1999 '
               +' and upper(nombre_caja)='''+CAJA+''' and cierre_fiscal=1 '
   else
       sql:='select sum(monto) MontoSistema from fpago_mesa '
               +' where id_tipopago>=1000 and id_tipopago<=1999 and cierre_fiscal=1 ';

   PQueryADO(ModuloBD.Q1,sql,'o','Consulta tipo_pago');

   TotalEfectivo:=ModuloBD.Q1.FieldByName('MontoSistema').AsFloat;
   TotalPropinaEfectivo:=0;

   if USA_SUMA_PROPINA_EFECTIVO then begin

      if MULTIPLES_CAJAS then
           sql:='select sum(monto_propina) as total_propinas from control_propinas_hist '
                 +'where fecha='''+DiaFiscalBD+''' and id_turno='+IntToStr(id_turno)
                 +' and upper(caja)='''+CAJA+''''
      else
           sql:='select sum(monto_propina) as total_propinas from control_propinas_hist '
                 +'where fecha='''+DiaFiscalBD+''' and id_turno='+IntToStr(id_turno);

      PQueryADO(ModuloBD.Q1,sql,'o','');
      TotalPropinaEfectivo:=ModuloBD.Q1.FieldByName('total_propinas').AsFloat;

   end;

   if (TotalEfectivo+TotalPropinaEfectivo) = 0 then
      sql := 'select top 1 ''1000'' as ID, ''Efectivo'' as NOMBRE, ''0'' as Monto, ''0'' as MontoSistema from fpago_mesa '
           + 'union all '
           + 'select id_tipopago as ID, nombre as NOMBRE, '''' as Monto, '''' as MontoSistema from tipo_pago where id_tipopago >= 2000 and id_tipopago <= 5999 '
           + 'and id_tipopago in (select distinct(id_tipopago) from fpago_mesa) order by id'
   else
      sql := 'select top 1 ''1000'' as ID, ''Efectivo'' as NOMBRE, '''' as Monto, '''+FloatToStr(TotalEfectivo+TotalPropinaEfectivo)+''' as MontoSistema '
           + 'from fpago_mesa where id_tipopago>=1000 and id_tipopago<=1999 '
           + 'union all '
           + 'select id_tipopago as ID, nombre as NOMBRE, '''' as Monto, '''' as MontoSistema from tipo_pago where id_tipopago >= 2000 and id_tipopago <= 5999 '
           + 'and id_tipopago in (select distinct(id_tipopago) from fpago_mesa) order by id';

   qCierreCiego.Close;
   qCierreCiego.SQL.Clear;
   qCierreCiego.SQL.Add(sql);
   qCierreCiego.Open;

   if   not mem_CierreCiego.Active
   then mem_CierreCiego.Open;

   while not(qCierreCiego.Eof) do begin

      mem_CierreCiego.Append;

      mem_CierreCiegoid.AsInteger          := qCierreCiego.FieldByName('id').AsInteger;
      mem_CierreCiegonombre.AsString       := qCierreCiego.FieldByName('nombre').AsString;

      if   qCierreCiego.FieldByName('monto').AsString = ''
      then mem_CierreCiegomonto.AsFloat := 0
      else mem_CierreCiegomonto.AsFloat := qCierreCiego.FieldByName('monto').AsFloat;

      if   qCierreCiego.FieldByName('montosistema').AsString = ''
      then mem_CierreCiegomonto_sistema.AsFloat := 0
      else mem_CierreCiegomonto_sistema.AsFloat := qCierreCiego.FieldByName('montosistema').AsFloat;

      mem_CierreCiego.Post;

      qCierreCiego.Next;

   end;

end;

end.
