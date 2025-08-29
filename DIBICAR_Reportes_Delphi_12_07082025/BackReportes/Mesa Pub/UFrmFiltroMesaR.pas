unit UFrmFiltroMesaR;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UFrmFiltromesa, StdCtrls, ComCtrls, ExtCtrls, Db, DBTables,decgral, shared,
  Vcl.OleServer, ExcelXP, Variants;

type
  TFrmFiltroMesaR = class(TFrmFiltroMesa)
    RadioGroup1: TRadioGroup;
    Pbar: TProgressBar;
    Panel1: TPanel;
    txt_desde: TEdit;
    txt_hasta: TEdit;
    Label3: TLabel;
    chk_rango: TCheckBox;
    GroupBox1: TGroupBox;
    chk_turno: TCheckBox;
    cbx_turno: TComboBox;
    Panel2: TPanel;
    chk_tipo: TCheckBox;
    cb_tipomesa: TComboBox;
    procedure Button1Click(Sender: TObject);
    procedure HistoricoClick(Sender: TObject);
    procedure onlineClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure HolaClick(Sender: TObject);
    procedure chk_tipoClick(Sender: TObject);
    procedure chk_turnoClick(Sender: TObject);
    procedure hastaExit(Sender: TObject);
    procedure txt_desdeKeyPress(Sender: TObject; var Key: Char);
    procedure txt_hastaKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroMesaR: TFrmFiltroMesaR;

implementation

uses DmBD, UFrmRptMesaR,UFrmAyuda;

{$R *.DFM}

procedure TFrmFiltroMesaR.Button1Click(Sender: TObject);
var
  tipo_pago:integer;
  MontoAnt, vrango, filtro_turno:string;
  cod, d, h:integer;
  s,FiltroTipo:string;

  {Variables para Exportacion}
  Hoja:_WorkSheet;
  color:OleVariant;
  NombreLocal,DireccionLocal,TelefonoLocal:string;
  Fila:integer;
  DestinoFile,NombreFamilia,Fechas:string;
  sql_excel:string;
  TotalCuenta,DifCaja:real;
  ConsumoPromedio:real;
  GeneroArchivo:Boolean;

  TotalVta,TotalDescto,TotalCta:real;
  TotalEfectivo,TotalCheque,TotalTarjeta:real;
  TotalOtros,TotalConv,TotalPropina:real;
  TotalDifCaja,TotalInv,TotalProm:real;
  {-}
begin

      Application.CreateForm(TFrmRptMesaR,FrmRptMesaR);

      if chk_turno.checked then
          filtro_turno:=' AND id_turno=' + cbx_turno.text
      else
          filtro_turno:='';

      vrango:='';

      If chk_rango.checked then begin
          if trim(txt_desde.Text) = '' then begin
               ShowMessage('Debe indicar un número de mesa.');
               txt_desde.setfocus;
               Exit;
          end;

          val(txt_desde.text,d,cod);
          If cod <> 0 then begin
              showmessage('Número inválido.');
              txt_desde.setfocus;
              exit;
          end;

          if StrToInt(txt_desde.Text) < 0 then begin
               ShowMessage('Número de mesa invalido.');
               txt_desde.setfocus;
               Exit;
          end;

          if trim(txt_hasta.Text) = '' then begin
               ShowMessage('Debe indicar un número de mesa.');
               txt_hasta.setfocus;
               Exit;
          end;

          val(txt_hasta.text,h,cod);
          If cod <> 0 then begin
              showmessage('Número inválido.');
              txt_hasta.setfocus;
              exit;
          end;

          if StrToInt(txt_hasta.Text) < 0 then begin
               ShowMessage('Número de mesa invalido.');
               txt_hasta.setfocus;
               Exit;
          end;

          If d > h then begin
              showmessage('Ingrese un rango válido');
              txt_hasta.text:=txt_desde.text;
              txt_hasta.setfocus;
              exit;
          end;

          vrango:=' AND numero >= ' + txt_desde.text + ' AND numero <= ' + txt_hasta.text+ ' ';
      end;

      FiltroTipo:='';
      FrmRptMesaR.TipoMesa.Caption:='Tipo Mesa: TODOS';
      if chk_tipo.Checked then begin
          case cb_tipomesa.ItemIndex of
            -1: begin
                  FiltroTipo:='';
                  FrmRptMesaR.TipoMesa.Caption:='Tipo Mesa: TODOS';
                end;
             0: begin
                  FiltroTipo:=' and numero not in (99999,9999,999) ';
                  FrmRptMesaR.TipoMesa.Caption:='Tipo Mesa: SALON';
                end;
             1: begin
                  FiltroTipo:=' and numero in (999) ';
                  FrmRptMesaR.TipoMesa.Caption:='Tipo Mesa: AUTO SERVICIO';
                end;
             2: begin
                  FiltroTipo:=' and numero in (9999) ';
                  FrmRptMesaR.TipoMesa.Caption:='Tipo Mesa: VENTA DIRECTA';
                end;
             3: begin
                  FiltroTipo:=' and numero in (99999)';
                  FrmRptMesaR.TipoMesa.Caption:='Tipo Mesa: DELIVERY';
                end;
          end;
      end;

      if Historico.Checked then begin
           FormatSettings.ShortDateFormat:='DD/MM/YYYY';
           FrmRptMesaR.fecha.caption:='Rango: '+DatetoStr(Desde.date)+' al '+DatetoStr(Hasta.date);

           if chk_turno.checked then
               FrmRptMesaR.fecha.caption:=FrmRptMesaR.fecha.caption + '     TURNO: '+cbx_turno.text;

           FormatSettings.ShortDateFormat:='yyyy-mm-dd';
           with ModuloBD.qSS do begin
               //VENTAS POR GARZON
               sql.clear;
               sql.add('delete from RptMesaPub');
               execsql;

               sql.clear;
               sql.add('Select id_Mesa, id_cliente, fecha from MesaHist '
                         +'  where fecha between ''' + fechaBD(Desde.date) + ''' AND '''+fechaBD(Hasta.date)+''' '
                         + vrango
                         + filtro_turno
                         + FiltroTipo
                         +' group  by id_mesa');
               open;
               s:=sql.Text;

               FormatSettings.ShortDateFormat:='yyyy-mm-dd';
               while not eof do begin
                    Pbar.stepit;
                    ModuloBD.qSS1.sql.clear;
                    ModuloBD.qSS1.sql.add('Insert into RptMesaPub (id_Mesa, id_cliente, fecha_rmp)'
                                    +' values ('
                                    +fieldbyname('id_mesa').asString+','
                                    +strOkorNull(fieldbyname('id_cliente').asString)+','
                                    +''''+fieldbyname('fecha').asString+''''
                                    +')');

                    s:=ModuloBD.qSS1.SQL.Text;
                    ModuloBD.qSS1.execsql;

                    next;
               end;

               sql.clear;
               sql.add('Select r.id_cliente, c.nombre from rptmesapub r inner join clientes c on r.id_cliente = c.id_cliente');
               open;
               while not eof do begin
                  Pbar.stepit;
                  ModuloBD.qSS1.sql.clear;
                  ModuloBD.qSS1.sql.add('update RptMesaPub set nombre = '''+fieldbyname('nombre').asString+''''
                                  +' where id_cliente = '+fieldbyname('id_cliente').asString);
                  ModuloBD.qSS1.execsql;
                  next;
               end;

               sql.clear;
               sql.add('Select id_mesa,sum(monto) as monto,id_tipoPago from Fpago_MesaHist f'
                         +' where fecha between ''' + fechaBD(Desde.date) + ''' AND '''+fechaBD(Hasta.date)+''' '
                         +' group  by f.id_mesa,f.monto,f.id_tipoPago');
               open;
               while not eof do begin
                   Pbar.stepit;
                   tipo_pago:=fieldbyname('id_tipoPago').asInteger;
                   MontoAnt:='0';
                   case Tipo_pago of
                      1000..1999: begin
                                    ModuloBD.qSS1.sql.clear;
                                    ModuloBD.qSS1.sql.add('select efectivo from rptMesaPub where id_mesa='
                                                     +fieldbyname('id_mesa').asString);

                                    ModuloBD.qSS1.open;
                                    MontoAnt:=ModuloBD.qSS1.fieldbyname('efectivo').asString;
                                    if (MontoAnt='') then
                                          MontoAnt:='0';

                                    ModuloBD.qSS1.close;
                                    ModuloBD.qSS1.sql.clear;
                                    ModuloBD.qSS1.sql.add('update RptMesaPub set Efectivo='+MontoAnt+'+'
                                                     +fieldbyname('monto').asString
                                                     +' where id_mesa='+fieldbyname('id_mesa').asString);
                                    ModuloBD.qSS1.execsql;
                                  end;
                      2000..2999: begin
                                    ModuloBD.qSS1.sql.clear;
                                    ModuloBD.qSS1.sql.add('select cheque from rptMesaPub where id_mesa='
                                                     +fieldbyname('id_mesa').asString);
                                    ModuloBD.qSS1.open;
                                    MontoAnt:=ModuloBD.qSS1.fieldbyname('cheque').asString;
                                    if (MontoAnt='') then
                                          MontoAnt:='0';

                                    ModuloBD.qSS1.close;
                                    ModuloBD.qSS1.sql.clear;
                                    ModuloBD.qSS1.sql.add('update RptMesaPub set Cheque='+MontoAnt+'+'
                                                     +fieldbyname('monto').asString
                                                     +' where id_mesa='+fieldbyname('id_mesa').asString);
                                    ModuloBD.qSS1.execsql;
                                  end;
                      3000..3999: begin
                                    ModuloBD.qSS1.sql.clear;
                                    ModuloBD.qSS1.sql.add('select Tarjeta from rptMesaPub where id_mesa='
                                                     +fieldbyname('id_mesa').asString);
                                    ModuloBD.qSS1.open;
                                    MontoAnt:=ModuloBD.qSS1.fieldbyname('tarjeta').asString;
                                    if (MontoAnt='') then
                                          MontoAnt:='0';

                                    ModuloBD.qSS1.close;
                                    ModuloBD.qSS1.sql.clear;
                                    ModuloBD.qSS1.sql.add('update RptMesaPub set Tarjeta='+MontoAnt+'+'
                                                     +fieldbyname('monto').asString
                                                     +' where id_mesa='+fieldbyname('id_mesa').asString);
                                    ModuloBD.qSS1.execsql;
                                  end;
                      4000..4999: begin
                                    ModuloBD.qSS1.sql.clear;
                                    ModuloBD.qSS1.sql.add('select Ch_Rest from rptMesaPub where id_mesa='
                                                     +fieldbyname('id_mesa').asString);
                                    ModuloBD.qSS1.open;
                                    MontoAnt:=ModuloBD.qSS1.fieldbyname('Ch_Rest').asString;
                                    if (MontoAnt='') then
                                          MontoAnt:='0';

                                    ModuloBD.qSS1.close;
                                    ModuloBD.qSS1.sql.clear;
                                    ModuloBD.qSS1.sql.add('update RptMesaPub set Ch_Rest='+MontoAnt+'+'
                                                     +fieldbyname('monto').asString
                                                     +' where id_mesa='+fieldbyname('id_mesa').asString);
                                    ModuloBD.qSS1.execsql;
                                  end;
                      5000..5001: begin
                                    ModuloBD.qSS1.sql.clear;
                                    ModuloBD.qSS1.sql.add('select Convenio from rptMesaPub where id_mesa='
                                                     +fieldbyname('id_mesa').asString);
                                    ModuloBD.qSS1.open;
                                    MontoAnt:=ModuloBD.qSS1.fieldbyname('Convenio').asString;
                                    if (MontoAnt='') then
                                          MontoAnt:='0';

                                    ModuloBD.qSS1.close;
                                    ModuloBD.qSS1.sql.clear;
                                    ModuloBD.qSS1.sql.add('update RptMesaPub set Convenio='+MontoAnt+'+'
                                                     +fieldbyname('monto').asString
                                                     +' where id_mesa='+fieldbyname('id_mesa').asString);
                                    ModuloBD.qSS1.execsql;
                                  end;
                      7000..7999: begin
                                    ModuloBD.qSS1.sql.clear;
                                    ModuloBD.qSS1.sql.add('select Propina from rptMesaPub where id_mesa='
                                                     +fieldbyname('id_mesa').asString);
                                    ModuloBD.qSS1.open;
                                    MontoAnt:=ModuloBD.qSS1.fieldbyname('Propina').asString;
                                    if (MontoAnt='') then
                                          MontoAnt:='0';

                                    ModuloBD.qSS1.close;
                                    ModuloBD.qSS1.sql.clear;
                                    ModuloBD.qSS1.sql.add('update RptMesaPub set Propina='+MontoAnt+'+'
                                                     +fieldbyname('monto').asString
                                                     +' where id_mesa='+fieldbyname('id_mesa').asString);
                                    ModuloBD.qSS1.execsql;
                                  end;
                      6000..6999: begin
                                    ModuloBD.qSS1.sql.clear;
                                    ModuloBD.qSS1.sql.add('select Descto from rptMesaPub where id_mesa='
                                                     +fieldbyname('id_mesa').asString);
                                    ModuloBD.qSS1.open;
                                    MontoAnt:=ModuloBD.qSS1.fieldbyname('Descto').asString;
                                    if (MontoAnt='') then
                                          MontoAnt:='0';

                                    ModuloBD.qSS1.close;
                                    ModuloBD.qSS1.sql.clear;
                                    ModuloBD.qSS1.sql.add('update RptMesaPub set Descto='+MontoAnt+'+'
                                                     +fieldbyname('monto').asString
                                                     +' where id_mesa='+fieldbyname('id_mesa').asString);
                                    ModuloBD.qSS1.execsql;
                                  end;
                   end;
                   next;
               end;
           end;

           {
            Aqui se debe incorporar las propinas en efectivo
            25/07/2019
            by
            A.N.
           }
           s:='select id_mesa, monto_propina from control_propinas_hist where fecha>='''+fechaBD(Desde.date)+''' '
                +' and fecha<='''+fechaBD(Hasta.date)+'''';
           PQueryADO(ModuloBD.qSS,s,'o','');
           while Not(ModuloBD.qSS.Eof) do begin
                 s:='update rptmesapub set propina=propina+'+ModuloBD.qSS.FieldByName('monto_propina').AsString
                      +' where id_mesa='+ModuloBD.qSS.FieldByName('id_mesa').AsString;
                 PQueryADO(ModuloBD.qSS2,s,'e','');

                 ModuloBD.qSS.Next;
           end;

           FrmRptMesaR.ADOquery1.close;
           with FrmRptMesaR.ADOquery1 do begin
               sql.clear;
               sql.add('Select R.id_mesa, R.efectivo, R.cheque, R.tarjeta, R.ch_rest, R.convenio, R.descto, M.numero, '
                        +'O.nombre as ''NomOperador'', M.tipo_docto, M.descuento, M.ndoc, M.consumo, R.propina, M.abierta, '
                        +'M.cerrada, M.invitados, R.nombre as ''NomCliente'', R.fecha_rmp '
                        +'from RptMesaPub R, MesaHist M, operador o '
                        +'where R.id_mesa=M.id_Mesa and m.creador=o.id_operador and M.fecha between '''+fechaBd(Desde.date)+''' and '''+fechaBd(Hasta.date)+''' ' + vrango
                        +' order by M.tipo_docto,M.ndoc');
           end;
           s:=FrmRptMesaR.ADOQuery1.SQL.Text;
           sql_excel:=s;
           FrmRptMesaR.ADOquery1.open;
           if FrmRptMesaR.ADOQuery1.Eof then
               ShowMessage('No Existen datos que mostrar')
           else
               FrmRptMesaR.qr.preview;
      end;

      if online.Checked then begin
           FormatSettings.ShortDateFormat:='DD/MM/YYYY';
           FrmRptMesaR.fecha.caption:=FrmRptMesaR.ADOTable1DiaFiscal.AsString;
           FormatSettings.ShortDateFormat:='MM/DD/YYYY';
           with ModuloBD.qSS do begin
             //VENTAS POR GARZON
             sql.clear;
             sql.add('delete from RptMesaPub');
             execsql;
             sql.clear;
             sql.add('Select id_Mesa, id_cliente from Mesa where id_mesa >=0 '
                       + vrango
                       + FiltroTipo);
             open;

             while not eof do begin
                  pbar.stepit;
                  ModuloBD.qSS1.sql.clear;
                  ModuloBD.qSS1.sql.add('Insert into RptMesaPub (id_Mesa,efectivo,cheque,tarjeta,ch_rest,Convenio,descto,Propina,id_cliente)'
                                    +' values ('+fieldbyname('id_mesa').asString+',0,0,0,0,0,0,0,'+strokornull(fieldbyname('id_cliente').asString)+')');
                  ModuloBD.qSS1.execsql;
                  next;
             end;

             sql.clear;
             sql.add('Select r.id_cliente, c.nombre from rptmesapub r inner join clientes c on r.id_cliente = c.id_cliente');
             open;
             while not eof do begin
                  Pbar.stepit;
                  ModuloBD.qSS1.sql.clear;
                  ModuloBD.qSS1.sql.add('update RptMesaPub set nombre = '''+fieldbyname('nombre').asString+''''
                                    +' where id_cliente = '+fieldbyname('id_cliente').asString);
                  ModuloBD.qSS1.execsql;
                  next;
             end;

             sql.clear;
             sql.add('Select id_mesa,sum(monto) as monto,id_tipoPago from Fpago_Mesa f'
                         +' group  by f.id_mesa,f.monto,f.id_tipoPago');
             open;
             while not eof do begin
                   pbar.stepit;
                   tipo_pago:=fieldbyname('id_tipoPago').asInteger;
                   MontoAnt:='0';
                   case Tipo_pago of
                      1000..1999: begin
                                    ModuloBD.qSS1.sql.clear;
                                    ModuloBD.qSS1.sql.add('select efectivo from rptMesaPub where id_mesa='
                                                     +fieldbyname('id_mesa').asString);
                                    ModuloBD.qSS1.open;
                                    MontoAnt:=ModuloBD.qSS1.fieldbyname('efectivo').asString;
                                    if (MontoAnt='') then
                                          MontoAnt:='0';
                                    ModuloBD.qSS1.close;
                                    ModuloBD.qSS1.sql.clear;
                                    ModuloBD.qSS1.sql.add('update RptMesaPub set Efectivo='+MontoAnt+'+'
                                                     +fieldbyname('monto').asString
                                                     +' where id_mesa='+fieldbyname('id_mesa').asString);
                                    ModuloBD.qSS1.execsql;
                                  end;
                      2000..2999: begin
                                    ModuloBD.qSS1.sql.clear;
                                    ModuloBD.qSS1.sql.add('select cheque from rptMesaPub where id_mesa='
                                                     +fieldbyname('id_mesa').asString);
                                    ModuloBD.qSS1.open;
                                    MontoAnt:=ModuloBD.qSS1.fieldbyname('cheque').asString;
                                    if (MontoAnt='') then
                                          MontoAnt:='0';
                                    ModuloBD.qSS1.close;
                                    ModuloBD.qSS1.sql.clear;
                                    ModuloBD.qSS1.sql.add('update RptMesaPub set Cheque='+MontoAnt+'+'
                                                     +fieldbyname('monto').asString
                                                     +' where id_mesa='+fieldbyname('id_mesa').asString);
                                    ModuloBD.qSS1.execsql;
                                  end;
                      3000..3999: begin
                                    ModuloBD.qSS1.sql.clear;
                                    ModuloBD.qSS1.sql.add('select Tarjeta from rptMesaPub where id_mesa='
                                                     +fieldbyname('id_mesa').asString);
                                    ModuloBD.qSS1.open;
                                    MontoAnt:=ModuloBD.qSS1.fieldbyname('tarjeta').asString;
                                    if (MontoAnt='') then
                                          MontoAnt:='0';
                                    ModuloBD.qSS1.close;
                                    ModuloBD.qSS1.sql.clear;
                                    ModuloBD.qSS1.sql.add('update RptMesaPub set Tarjeta='+MontoAnt+'+'
                                                     +fieldbyname('monto').asString
                                                     +' where id_mesa='+fieldbyname('id_mesa').asString);
                                    ModuloBD.qSS1.execsql;
                                  end;
                      4000..4999: begin
                                    ModuloBD.qSS1.sql.clear;
                                    ModuloBD.qSS1.sql.add('select Ch_Rest from rptMesaPub where id_mesa='
                                                     +fieldbyname('id_mesa').asString);
                                    ModuloBD.qSS1.open;
                                    MontoAnt:=ModuloBD.qSS1.fieldbyname('Ch_Rest').asString;
                                    if (MontoAnt='') then
                                          MontoAnt:='0';

                                    ModuloBD.qSS1.close;
                                    ModuloBD.qSS1.sql.clear;
                                    ModuloBD.qSS1.sql.add('update RptMesaPub set Ch_Rest='+MontoAnt+'+'
                                                     +fieldbyname('monto').asString
                                                     +' where id_mesa='+fieldbyname('id_mesa').asString);
                                    ModuloBD.qSS1.execsql;
                                  end;
                      5000..5001: begin
                                    ModuloBD.qSS1.sql.clear;
                                    ModuloBD.qSS1.sql.add('select Convenio from rptMesaPub where id_mesa='
                                                     +fieldbyname('id_mesa').asString);
                                    ModuloBD.qSS1.open;
                                    MontoAnt:=ModuloBD.qSS1.fieldbyname('Convenio').asString;
                                    if (MontoAnt='') then
                                          MontoAnt:='0';

                                    ModuloBD.qSS1.close;
                                    ModuloBD.qSS1.sql.clear;
                                    ModuloBD.qSS1.sql.add('update RptMesaPub set Convenio='+MontoAnt+'+'
                                                     +fieldbyname('monto').asString
                                                     +' where id_mesa='+fieldbyname('id_mesa').asString);
                                    ModuloBD.qSS1.execsql;
                                  end;
                      7000..7999: begin
                                    ModuloBD.qSS1.sql.clear;
                                    ModuloBD.qSS1.sql.add('select Propina from rptMesaPub where id_mesa='
                                                     +fieldbyname('id_mesa').asString);
                                    ModuloBD.qSS1.open;
                                    MontoAnt:=ModuloBD.qSS1.fieldbyname('Propina').asString;
                                    if (MontoAnt='') then
                                          MontoAnt:='0';

                                    ModuloBD.qSS1.close;
                                    ModuloBD.qSS1.sql.clear;
                                    ModuloBD.qSS1.sql.add('update RptMesaPub set Propina='+MontoAnt+'+'
                                                     +fieldbyname('monto').asString
                                                     +' where id_mesa='+fieldbyname('id_mesa').asString);
                                    ModuloBD.qSS1.execsql;
                                  end;
                      6000..6999: begin
                                    ModuloBD.qSS1.sql.clear;
                                    ModuloBD.qSS1.sql.add('select Descto from rptMesaPub where id_mesa='
                                                     +fieldbyname('id_mesa').asString);
                                    ModuloBD.qSS1.open;
                                    MontoAnt:=ModuloBD.qSS1.fieldbyname('Descto').asString;
                                    if (MontoAnt='') then
                                          MontoAnt:='0';

                                    ModuloBD.qSS1.close;
                                    ModuloBD.qSS1.sql.clear;
                                    ModuloBD.qSS1.sql.add('update RptMesaPub set Descto='+MontoAnt+'+'
                                                     +fieldbyname('monto').asString
                                                     +' where id_mesa='+fieldbyname('id_mesa').asString);
                                    ModuloBD.qSS1.execsql;
                                  end;
                   end;
                   next;
             end;
           end;

           {
            Aqui se debe incorporar las propinas en efectivo
            25/07/2019
            by
            A.N.
           }
           s:='select id_mesa, monto_propina from control_propinas';
           PQueryADO(ModuloBD.qSS,s,'o','');
           while Not(ModuloBD.qSS.Eof) do begin
                 s:='update rptmesapub set propina=propina+'+ModuloBD.qSS.FieldByName('monto_propina').AsString
                      +' where id_mesa='+ModuloBD.qSS.FieldByName('id_mesa').AsString;
                 PQueryADO(ModuloBD.qSS2,s,'e','');

                 ModuloBD.qSS.Next;
           end;


           FrmRptMesaR.ADOquery1.close;

           //Actualizo fecha
           FormatSettings.ShortDateFormat:='yyyy-mm-dd';
           s:='update rptmesapub set fecha_rmp='''+FrmRptMesaR.ADOTable1DiaFiscal.AsString+'''';
           PQueryADO(FrmRptMesaR.ADOQuery1,s,'e','');

           FrmRptMesaR.ADOquery1.close;
           with FrmRptMesaR.ADOquery1 do begin
              sql.clear;
              sql.add('Select R.id_mesa, R.efectivo, R.cheque, R.tarjeta, R.ch_rest, R.convenio, R.descto, M.numero, '
                        +'O.nombre as ''NomOperador'', M.tipo_docto, M.descuento, M.ndoc, M.consumo, R.propina, M.abierta, '
                        +'M.cerrada, M.invitados, R.nombre as ''NomCliente'', R.fecha_rmp '
                        +'from RptMesaPub R, Mesa M, operador O '
                        +'where R.id_mesa=M.id_Mesa and M.creador=O.id_operador ' + vrango
                        +' order by M.tipo_docto,M.ndoc');
           end;
           s:=FrmRptMesaR.ADOQuery1.SQL.Text;
           sql_excel:=s;
           FrmRptMesaR.ADOquery1.open;
           if FrmRptMesaR.ADOQuery1.Eof then
               ShowMessage('No Existen datos que mostrar')
           else begin
                 FrmRptMesaR.qr.preview;
           end;
      end;
      pbar.position:=0;

      if chk_excel.Checked then begin
                    s:='select nombre, direccion,telefono from conf_sistema';
                    PQueryADO(ModuloBD.Q1,s,'o','seleccionando datos del local');
                    NombreLocal:=ModuloBD.Q1.fieldbyname('nombre').asstring;
                    DireccionLocal:=ModuloBD.Q1.fieldbyname('direccion').asstring;
                    TelefonoLocal:=ModuloBD.Q1.fieldbyname('telefono').asstring;

                    {Ajustando tabla }
                    s:='update rptmesapub set efectivo=0 where efectivo is null';
                    PQueryADO(ModuloBD.Q2,s,'e','');
                    s:='update rptmesapub set cheque=0 where cheque is null';
                    PQueryADO(ModuloBD.Q2,s,'e','');
                    s:='update rptmesapub set tarjeta=0 where tarjeta is null';
                    PQueryADO(ModuloBD.Q2,s,'e','');
                    s:='update rptmesapub set ch_rest=0 where ch_rest is null';
                    PQueryADO(ModuloBD.Q2,s,'e','');
                    s:='update rptmesapub set convenio=0 where convenio is null';
                    PQueryADO(ModuloBD.Q2,s,'e','');
                    s:='update rptmesapub set descto=0 where descto is null';
                    PQueryADO(ModuloBD.Q2,s,'e','');

                    {Se pasa la query para general el excel}
                    PQueryADO(ModuloBD.Q2,sql_excel,'o','');

                    if ModuloBD.Q2.Eof then
                      Exit;

                    //Lo primero que hacemos antes de salir es guardarlo
                    FormatSettings.ShortDateFormat:='yyyymmdd';
                    SaveDialog1.FileName:='ResumenMesa_'+DatetoStr(desde.DateTime)+'_'+DateToStr(hasta.DateTime)+'.xls';
                    if SaveDialog1.Execute then begin
                      DestinoFile:=SaveDialog1.FileName;
                      GeneroArchivo:=True;
                    end
                    else
                       GeneroArchivo:=False;

                    if GeneroArchivo then begin
                          FormatSettings.ShortDateFormat:='dd-mm-yyyy';
                          Fechas:=DatetoStr(Desde.DateTime)+' al '+DatetoStr(Hasta.DateTime);

                          // Abrimos excel
                          Excel2.Connect;

                          // Creamos un nuevo libro con tres hojas (predeterminado)
                          Excel2.Workbooks.Add( NULL, 0 );

                          // Apuntamos a la primera hoja y le cambiamos el nombre
                          Hoja := Excel2.Worksheets.Item[1] as _WorkSheet;
                          Hoja.Name := 'Resumen Mesa';

                          //Generar el encabezado del archivo excel y determino propiedades gráficas
                          Hoja.Cells.Item[1, 1] := NombreLocal;
                          Hoja.Range['A1','D1'].MergeCells := True;
                          Hoja.Range['A1','D1'].Font.Bold := True;
                          Hoja.Range['A1','D1'].Font.Color := clBlack;
                          Hoja.Range['A1','D1'].Borders.Color := clBlack;
                          Hoja.Range['A1','D1'].Interior.Color := clMoneyGreen;//clLime;

                          Hoja.Cells.Item[2, 1] := 'Dirección: '+DireccionLocal;
                          Hoja.Range['A2','D2'].MergeCells := True;
                          Hoja.Range['A2','D2'].Font.Bold := True;
                          Hoja.Range['A2','D2'].Font.Color := clBlack;
                          Hoja.Range['A2','D2'].Borders.Color := clBlack;
                          Hoja.Range['A2','D2'].Interior.Color := clMoneyGreen;

                          Hoja.Cells.Item[3, 1] := 'Telefono: '+TelefonoLocal;
                          Hoja.Range['A3','D3'].MergeCells := True;
                          Hoja.Range['A3','D3'].Font.Bold := True;
                          Hoja.Range['A3','D3'].Font.Color := clBlack;
                          Hoja.Range['A3','D3'].Borders.Color := clBlack;
                          Hoja.Range['A3','D3'].Interior.Color := clMoneyGreen;

                          Hoja.Cells.Item[4, 1] := 'Fecha: '+Fechas;
                          Hoja.Range['A4','D4'].MergeCells := True;
                          Hoja.Range['A4','D4'].Font.Bold := True;
                          Hoja.Range['A4','D4'].Font.Color := clBlack;
                          Hoja.Range['A4','D4'].Borders.Color := clBlack;
                          Hoja.Range['A4','D4'].Interior.Color := clMoneyGreen;

                          //TITULO DEL REPORTE
                          Hoja.Cells.Item[6, 1] := 'RESUMEN DE MESA';
                          Hoja.Range['A6','U6'].Font.Bold := True;
                          Hoja.Range['A6','U6'].Font.Color := clBlack;
                          Hoja.Range['A6','U6'].MergeCells := True;
                          Hoja.Range['A6','U6'].Borders.Color := clBlack;
                          Hoja.Range['A6','U6'].Interior.Color := clMoneyGreen;
                          Hoja.Range['A6','U6'].HorizontalAlignment := xlCenter;

                          //ENCABEZADOS DE LOS DATOS
                          Hoja.Cells.Item[7, 1] := 'Nº MESA';
                          Hoja.Range['A7','A7'].Font.Bold := True;
                          Hoja.Range['A7','A7'].Font.Color := clBlack;
                          Hoja.Range['A7','A7'].Borders.Color := clBlack;
                          Hoja.Range['A7','A7'].Interior.Color := clMoneyGreen;
                          Hoja.Range['A7','A7'].HorizontalAlignment := xlCenter;

                          Hoja.Cells.Item[7, 2] := 'Nº CUENTA';
                          Hoja.Range['B7','B7'].Font.Bold := True;
                          Hoja.Range['B7','B7'].Font.Color := clBlack;
                          Hoja.Range['B7','B7'].Borders.Color := clBlack;
                          Hoja.Range['B7','B7'].Interior.Color := clMoneyGreen;
                          Hoja.Range['B7','B7'].HorizontalAlignment := xlCenter;
                          Hoja.Range['B7','B7'].WrapText := True;

                          Hoja.Cells.Item[7, 3] := 'GARZON';
                          Hoja.Range['C7','C7'].Font.Bold := True;
                          Hoja.Range['C7','C7'].Font.Color := clBlack;
                          Hoja.Range['C7','C7'].Borders.Color := clBlack;
                          Hoja.Range['C7','C7'].Interior.Color := clMoneyGreen;
                          Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;

                          Hoja.Cells.Item[7, 4] := 'DOCUMENTO';
                          Hoja.Range['D7','D7'].Font.Bold := True;
                          Hoja.Range['D7','D7'].Font.Color := clBlack;
                          Hoja.Range['D7','D7'].Borders.Color := clBlack;
                          Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
                          Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;
                          Hoja.Range['D7','D7'].WrapText := True;

                          Hoja.Cells.Item[7, 5] := 'Nº DOCTO';
                          Hoja.Range['E7','E7'].Font.Bold := True;
                          Hoja.Range['E7','E7'].Font.Color := clBlack;
                          Hoja.Range['E7','E7'].Borders.Color := clBlack;
                          Hoja.Range['E7','E7'].Interior.Color := clMoneyGreen;
                          Hoja.Range['E7','E7'].HorizontalAlignment := xlCenter;
                          Hoja.Range['E7','E7'].WrapText := True;

                          Hoja.Cells.Item[7, 6] := 'VENTA';
                          Hoja.Range['F7','F7'].Font.Bold := True;
                          Hoja.Range['F7','F7'].Font.Color := clBlack;
                          Hoja.Range['F7','F7'].Borders.Color := clBlack;
                          Hoja.Range['F7','F7'].Interior.Color := clMoneyGreen;
                          Hoja.Range['F7','F7'].HorizontalAlignment := xlCenter;
                          Hoja.Range['F7','F7'].WrapText := True;

                          Hoja.Cells.Item[7, 7] := 'DESCUENTO';
                          Hoja.Range['G7','G7'].Font.Bold := True;
                          Hoja.Range['G7','G7'].Font.Color := clBlack;
                          Hoja.Range['G7','G7'].Borders.Color := clBlack;
                          Hoja.Range['G7','G7'].Interior.Color := clMoneyGreen;
                          Hoja.Range['G7','G7'].HorizontalAlignment := xlCenter;
                          Hoja.Range['G7','G7'].WrapText := True;

                          Hoja.Cells.Item[7, 8] := 'TOTAL CUENTA';
                          Hoja.Range['H7','H7'].Font.Bold := True;
                          Hoja.Range['H7','H7'].Font.Color := clBlack;
                          Hoja.Range['H7','H7'].Borders.Color := clBlack;
                          Hoja.Range['H7','H7'].Interior.Color := clMoneyGreen;
                          Hoja.Range['H7','H7'].HorizontalAlignment := xlCenter;

                          Hoja.Cells.Item[7, 9] := 'EFECTIVO';
                          Hoja.Range['I7','I7'].Font.Bold := True;
                          Hoja.Range['I7','I7'].Font.Color := clBlack;
                          Hoja.Range['I7','I7'].Borders.Color := clBlack;
                          Hoja.Range['I7','I7'].Interior.Color := clMoneyGreen;
                          Hoja.Range['I7','I7'].HorizontalAlignment := xlCenter;
                          Hoja.Range['I7','I7'].WrapText := True;

                          Hoja.Cells.Item[7, 10] := 'CHEQUE';
                          Hoja.Range['J7','J7'].Font.Bold := True;
                          Hoja.Range['J7','J7'].Font.Color := clBlack;
                          Hoja.Range['J7','J7'].Borders.Color := clBlack;
                          Hoja.Range['J7','J7'].Interior.Color := clMoneyGreen;
                          Hoja.Range['J7','J7'].HorizontalAlignment := xlCenter;
                          Hoja.Range['J7','J7'].WrapText := True;

                          Hoja.Cells.Item[7, 11] := 'TARJETA';
                          Hoja.Range['K7','K7'].Font.Bold := True;
                          Hoja.Range['K7','K7'].Font.Color := clBlack;
                          Hoja.Range['K7','K7'].Borders.Color := clBlack;
                          Hoja.Range['K7','K7'].Interior.Color := clMoneyGreen;
                          Hoja.Range['K7','K7'].HorizontalAlignment := xlCenter;
                          Hoja.Range['K7','K7'].WrapText := True;

                          Hoja.Cells.Item[7, 12] := 'OTROS';
                          Hoja.Range['L7','L7'].Font.Bold := True;
                          Hoja.Range['L7','L7'].Font.Color := clBlack;
                          Hoja.Range['L7','L7'].Borders.Color := clBlack;
                          Hoja.Range['L7','L7'].Interior.Color := clMoneyGreen;
                          Hoja.Range['L7','L7'].HorizontalAlignment := xlCenter;
                          Hoja.Range['L7','L7'].WrapText := True;

                          Hoja.Cells.Item[7, 13] := 'CONVENIO';
                          Hoja.Range['M7','M7'].Font.Bold := True;
                          Hoja.Range['M7','M7'].Font.Color := clBlack;
                          Hoja.Range['M7','M7'].Borders.Color := clBlack;
                          Hoja.Range['M7','M7'].Interior.Color := clMoneyGreen;
                          Hoja.Range['M7','M7'].HorizontalAlignment := xlCenter;
                          Hoja.Range['M7','M7'].WrapText := True;

                          Hoja.Cells.Item[7, 14] := 'PROPINA';
                          Hoja.Range['N7','N7'].Font.Bold := True;
                          Hoja.Range['N7','N7'].Font.Color := clBlack;
                          Hoja.Range['N7','N7'].Borders.Color := clBlack;
                          Hoja.Range['N7','N7'].Interior.Color := clMoneyGreen;
                          Hoja.Range['N7','N7'].HorizontalAlignment := xlCenter;
                          Hoja.Range['N7','N7'].WrapText := True;

                          Hoja.Cells.Item[7, 15] := 'DIFERENCIA CAJA';
                          Hoja.Range['O7','O7'].Font.Bold := True;
                          Hoja.Range['O7','O7'].Font.Color := clBlack;
                          Hoja.Range['O7','O7'].Borders.Color := clBlack;
                          Hoja.Range['O7','O7'].Interior.Color := clMoneyGreen;
                          Hoja.Range['O7','O7'].HorizontalAlignment := xlCenter;
                          Hoja.Range['O7','O7'].WrapText := True;

                          Hoja.Cells.Item[7, 16] := 'HORA ABIERTA';
                          Hoja.Range['P7','P7'].Font.Bold := True;
                          Hoja.Range['P7','P7'].Font.Color := clBlack;
                          Hoja.Range['P7','P7'].Borders.Color := clBlack;
                          Hoja.Range['P7','P7'].Interior.Color := clMoneyGreen;
                          Hoja.Range['P7','P7'].HorizontalAlignment := xlCenter;
                          Hoja.Range['P7','P7'].WrapText := True;

                          Hoja.Cells.Item[7, 17] := 'HORA CERRADA';
                          Hoja.Range['Q7','Q7'].Font.Bold := True;
                          Hoja.Range['Q7','Q7'].Font.Color := clBlack;
                          Hoja.Range['Q7','Q7'].Borders.Color := clBlack;
                          Hoja.Range['Q7','Q7'].Interior.Color := clMoneyGreen;
                          Hoja.Range['Q7','Q7'].HorizontalAlignment := xlCenter;
                          Hoja.Range['Q7','Q7'].WrapText := True;

                          Hoja.Cells.Item[7, 18] := 'Nº INVITADOS';
                          Hoja.Range['R7','R7'].Font.Bold := True;
                          Hoja.Range['R7','R7'].Font.Color := clBlack;
                          Hoja.Range['R7','R7'].Borders.Color := clBlack;
                          Hoja.Range['R7','R7'].Interior.Color := clMoneyGreen;
                          Hoja.Range['R7','R7'].HorizontalAlignment := xlCenter;
                          Hoja.Range['R7','R7'].WrapText := True;


                          Hoja.Cells.Item[7, 19] := 'CLIENTE ASOCIADO';
                          Hoja.Range['S7','S7'].Font.Bold := True;
                          Hoja.Range['S7','S7'].Font.Color := clBlack;
                          Hoja.Range['S7','S7'].Borders.Color := clBlack;
                          Hoja.Range['S7','S7'].Interior.Color := clMoneyGreen;
                          Hoja.Range['S7','S7'].HorizontalAlignment := xlCenter;
                          Hoja.Range['S7','S7'].WrapText := True;

                          Hoja.Cells.Item[7, 20] := 'PROMEDIO POR MESA';
                          Hoja.Range['T7','T7'].Font.Bold := True;
                          Hoja.Range['T7','T7'].Font.Color := clBlack;
                          Hoja.Range['T7','T7'].Borders.Color := clBlack;
                          Hoja.Range['T7','T7'].Interior.Color := clMoneyGreen;
                          Hoja.Range['T7','T7'].HorizontalAlignment := xlCenter;
                          Hoja.Range['T7','T7'].WrapText := True;

                          Hoja.Cells.Item[7, 21] := 'FECHA';
                          Hoja.Range['U7','U7'].Font.Bold := True;
                          Hoja.Range['U7','U7'].Font.Color := clBlack;
                          Hoja.Range['U7','U7'].Borders.Color := clBlack;
                          Hoja.Range['U7','U7'].Interior.Color := clMoneyGreen;
                          Hoja.Range['U7','U7'].HorizontalAlignment := xlCenter;
                          Hoja.Range['U7','U7'].WrapText := True;

                          //Determinamos los anchos de columnas
                          Hoja.Range['A1','A1'].ColumnWidth:= 9;  {1}
                          Hoja.Range['B1','B1'].ColumnWidth:= 11; {2}
                          Hoja.Range['C1','C1'].ColumnWidth:= 20; {3}
                          Hoja.Range['D1','D1'].ColumnWidth:= 15; {4}
                          Hoja.Range['E1','E1'].ColumnWidth:= 11; {5}
                          Hoja.Range['F1','F1'].ColumnWidth:= 12; {6}
                          Hoja.Range['G1','G1'].ColumnWidth:= 12; {7}
                          Hoja.Range['H1','H1'].ColumnWidth:= 14; {8}
                          Hoja.Range['I1','I1'].ColumnWidth:= 12; {9}
                          Hoja.Range['J1','J1'].ColumnWidth:= 12; {10}
                          Hoja.Range['K1','K1'].ColumnWidth:= 12; {11}
                          Hoja.Range['L1','L1'].ColumnWidth:= 12; {12}
                          Hoja.Range['M1','M1'].ColumnWidth:= 12; {13}
                          Hoja.Range['N1','N1'].ColumnWidth:= 12; {14}
                          Hoja.Range['O1','O1'].ColumnWidth:= 12; {15}
                          Hoja.Range['P1','P1'].ColumnWidth:= 9;  {16}
                          Hoja.Range['Q1','Q1'].ColumnWidth:= 9;  {17}
                          Hoja.Range['R1','R1'].ColumnWidth:= 10; {18}
                          Hoja.Range['S1','S1'].ColumnWidth:= 23; {19}
                          Hoja.Range['T1','T1'].ColumnWidth:= 12; {20}
                          Hoja.Range['U1','U1'].ColumnWidth:= 12; {21}

                          Fila:=8;
                          TotalVta:=0;
                          TotalDescto:=0;
                          TotalCta:=0;
                          TotalEfectivo:=0;
                          TotalCheque:=0;
                          TotalTarjeta:=0;
                          TotalOtros:=0;
                          TotalConv:=0;
                          TotalPropina:=0;
                          TotalDifCaja:=0;
                          TotalInv:=0;
                          TotalProm:=0;
                          while Not(ModuloBD.Q2.Eof) do begin
                             if (Fila mod 2)=0 then
                                color:=clWhite
                             else
                                color:=clSilver;

                             TotalCuenta:=ModuloBD.Q2.FieldByName('consumo').AsFloat+ModuloBD.Q2.FieldByName('descuento').AsFloat;
                             DifCaja:=(ModuloBD.Q2.FieldByName('efectivo').AsFloat
                                      +ModuloBD.Q2.FieldByName('cheque').AsFloat
                                      +ModuloBD.Q2.FieldByName('tarjeta').AsFloat
                                      +ModuloBD.Q2.FieldByName('ch_rest').AsFloat
                                      +ModuloBD.Q2.FieldByName('convenio').AsFloat
                                      -ModuloBD.Q2.FieldByName('propina').AsFloat)
                                      -(ModuloBD.Q2.FieldByName('consumo').AsFloat+ModuloBD.Q2.FieldByName('descuento').AsFloat);

                             if TotalCuenta = 0 then
                                ConsumoPromedio:=0
                             else
                                ConsumoPromedio:=TotalCuenta/ModuloBD.Q2.FieldByName('invitados').AsFloat;

                             {
                                Calculos de subtotales
                             }
                             TotalVta:=TotalVta + ModuloBD.Q2.FieldByName('consumo').AsFloat;
                             TotalDescto:=TotalDescto + ModuloBD.Q2.FieldByName('descuento').AsFloat;
                             TotalCta:=TotalCta + TotalCuenta;
                             TotalEfectivo:=TotalEfectivo + ModuloBD.Q2.FieldByName('efectivo').AsFloat;
                             TotalCheque:=TotalCheque + ModuloBD.Q2.FieldByName('cheque').AsFloat;
                             TotalTarjeta:=TotalTarjeta + ModuloBD.Q2.FieldByName('tarjeta').AsFloat;
                             TotalOtros:=TotalOtros + ModuloBD.Q2.FieldByName('ch_rest').AsFloat;
                             TotalConv:=TotalConv + ModuloBD.Q2.FieldByName('convenio').AsFloat;
                             TotalPropina:=TotalPropina + ModuloBD.Q2.FieldByName('propina').AsFloat;
                             TotalDifCaja:=TotalDifCaja + DifCaja;
                             TotalInv:=TotalInv + ModuloBD.Q2.FieldByName('invitados').AsFloat;
                             TotalProm:=TotalProm + ConsumoPromedio;

                             Hoja.Cells.Item[fila, 1] := ModuloBD.Q2.FieldByName('numero').AsString;
                             Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

                             Hoja.Cells.Item[fila, 2] := ModuloBD.Q2.FieldByName('id_mesa').AsString;
                             Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

                             Hoja.Cells.Item[fila, 3] := ModuloBD.Q2.FieldByName('nomoperador').AsString;
                             Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

                             Hoja.Cells.Item[fila, 4] := ModuloBD.Q2.FieldByName('tipo_docto').AsString;
                             Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

                             Hoja.Cells.Item[fila, 5] := ModuloBD.Q2.FieldByName('ndoc').AsString;
                             Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

                             Hoja.Cells.Item[fila, 6] := ModuloBD.Q2.FieldByName('consumo').AsString;
                             Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

                             Hoja.Cells.Item[fila, 7] := ModuloBD.Q2.FieldByName('descuento').AsString;
                             Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

                             Hoja.Cells.Item[fila, 8] := Format('%12.2f', [TotalCuenta]);
                             Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;

                             Hoja.Cells.Item[fila, 9] := ModuloBD.Q2.FieldByName('efectivo').AsString;
                             Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;

                             Hoja.Cells.Item[fila, 10] := ModuloBD.Q2.FieldByName('cheque').AsString;
                             Hoja.Range['J'+inttostr(fila),'J'+inttostr(fila)].Interior.Color := color;

                             Hoja.Cells.Item[fila, 11] := ModuloBD.Q2.FieldByName('tarjeta').AsString;
                             Hoja.Range['K'+inttostr(fila),'K'+inttostr(fila)].Interior.Color := color;

                             Hoja.Cells.Item[fila, 12] := ModuloBD.Q2.FieldByName('ch_rest').AsString;
                             Hoja.Range['L'+inttostr(fila),'L'+inttostr(fila)].Interior.Color := color;

                             Hoja.Cells.Item[fila, 13] := ModuloBD.Q2.FieldByName('convenio').AsString;
                             Hoja.Range['M'+inttostr(fila),'M'+inttostr(fila)].Interior.Color := color;

                             Hoja.Cells.Item[fila, 14] := ModuloBD.Q2.FieldByName('propina').AsString;
                             Hoja.Range['N'+inttostr(fila),'N'+inttostr(fila)].Interior.Color := color;

                             Hoja.Cells.Item[fila, 15] := Format('%12.2f', [DifCaja]);
                             Hoja.Range['O'+inttostr(fila),'O'+inttostr(fila)].Interior.Color := color;

                             Hoja.Cells.Item[fila, 16] := ModuloBD.Q2.FieldByName('abierta').AsString;
                             Hoja.Range['P'+inttostr(fila),'P'+inttostr(fila)].Interior.Color := color;

                             Hoja.Cells.Item[fila, 17] := ModuloBD.Q2.FieldByName('cerrada').AsString;
                             Hoja.Range['Q'+inttostr(fila),'Q'+inttostr(fila)].Interior.Color := color;

                             Hoja.Cells.Item[fila, 18] := ModuloBD.Q2.FieldByName('invitados').AsString;
                             Hoja.Range['R'+inttostr(fila),'R'+inttostr(fila)].Interior.Color := color;

                             Hoja.Cells.Item[fila, 19] := ModuloBD.Q2.FieldByName('nomcliente').AsString;
                             Hoja.Range['S'+inttostr(fila),'S'+inttostr(fila)].Interior.Color := color;

                             Hoja.Cells.Item[fila, 20] := Format('%12.2f', [ConsumoPromedio]);
                             Hoja.Range['T'+inttostr(fila),'T'+inttostr(fila)].Interior.Color := color;

                             Hoja.Cells.Item[fila, 21] := ModuloBD.Q2.FieldByName('fecha_rmp').AsString;
                             Hoja.Range['U'+inttostr(fila),'U'+inttostr(fila)].Interior.Color := color;


                             ModuloBD.Q2.Next;
                             Fila:=Fila+1;
                          end;

                          Hoja.Cells.Item[fila, 1] := 'TOTALES';
                          Hoja.Cells.Item[fila, 6] := Format('%12.2f', [TotalVta]);
                          Hoja.Cells.Item[fila, 7] := Format('%12.2f', [TotalDescto]);
                          Hoja.Cells.Item[fila, 8] := Format('%12.2f', [TotalCta]);
                          Hoja.Cells.Item[fila, 9] := Format('%12.2f', [TotalEfectivo]);
                          Hoja.Cells.Item[fila, 10] := Format('%12.2f', [TotalCheque]);
                          Hoja.Cells.Item[fila, 11] := Format('%12.2f', [TotalTarjeta]);
                          Hoja.Cells.Item[fila, 12] := Format('%12.2f', [TotalOtros]);
                          Hoja.Cells.Item[fila, 13] := Format('%12.2f', [TotalConv]);
                          Hoja.Cells.Item[fila, 14] := Format('%12.2f', [TotalPropina]);
                          Hoja.Cells.Item[fila, 15] := Format('%12.2f', [TotalDifCaja]);
                          Hoja.Cells.Item[fila, 18] := Format('%12.2f', [TotalInv]);
                          Hoja.Cells.Item[fila, 20] := Format('%12.2f', [TotalProm]);

                          Excel2.ActiveWorkbook.SaveAs( DestinoFile,
                                                        EmptyParam, EmptyParam, EmptyParam,
                                                        EmptyParam, EmptyParam, xlNoChange,
                                                        EmptyParam, EmptyParam, EmptyParam,
                                                        EmptyParam, EmptyParam, 0);

                          Excel2.Quit;
                          Excel2.Disconnect;
                    end;
      end;
end;

procedure TFrmFiltroMesaR.HistoricoClick(Sender: TObject);
begin
  inherited;
  Desde.Enabled:=true;

end;

procedure TFrmFiltroMesaR.onlineClick(Sender: TObject);
begin
  inherited;
  Desde.Enabled:=false;
end;

procedure TFrmFiltroMesaR.txt_desdeKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
    If not (key in ['0'..'9',chr(8)]) then key:=chr(0);
end;

procedure TFrmFiltroMesaR.txt_hastaKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
    If not (key in ['0'..'9',chr(8)]) then key:=chr(0);
end;

procedure TFrmFiltroMesaR.FormCreate(Sender: TObject);
begin
  inherited;
  Desde.date:=date();
  Hasta.date:=date();

end;

procedure TFrmFiltroMesaR.FormActivate(Sender: TObject);
begin
 // inherited;

end;

procedure TFrmFiltroMesaR.FormShow(Sender: TObject);
begin
  cbx_turno.ItemIndex:=0;

  inherited;

end;

procedure TFrmFiltroMesaR.hastaExit(Sender: TObject);
Var
   fecha1,fecha2:string;
   dia1,dia2:TDateTime;
begin
  inherited;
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

procedure TFrmFiltroMesaR.HolaClick(Sender: TObject);
begin
//  inherited;
  Application.CreateForm(TFrmAyuda,FrmAyuda);
  FrmAyuda.ShowModal;
  FrmAyuda.Destroy;
end;

procedure TFrmFiltroMesaR.chk_tipoClick(Sender: TObject);
begin
  inherited;
  if chk_tipo.Checked then
      cb_tipomesa.Enabled:=True
  else
      cb_tipomesa.Enabled:=False;
end;

procedure TFrmFiltroMesaR.chk_turnoClick(Sender: TObject);
begin
  inherited;
  if chk_turno.Checked then
      cbx_turno.Enabled:=True
  else
      cbx_turno.Enabled:=False;
      
end;

end.
