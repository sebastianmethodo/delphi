unit UFrmFiltroResumenMesa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.OleServer, ExcelXP, Shared,
  Vcl.ExtCtrls, Vcl.ComCtrls, Data.DB, Data.Win.ADODB, QuickRpt;

type
  TFrmFiltroResumenMesa = class(TForm)
    Panel3: TPanel;
    Label5: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    Panel1: TPanel;
    Label3: TLabel;
    txt_desde: TEdit;
    txt_hasta: TEdit;
    chk_rango: TCheckBox;
    Panel2: TPanel;
    chk_tipo: TCheckBox;
    cb_tipomesa: TComboBox;
    GroupBox1: TGroupBox;
    chk_turno: TCheckBox;
    cbx_turno: TComboBox;
    RadioGroup1: TRadioGroup;
    Panel4: TPanel;
    chk_excel: TCheckBox;
    Excel2: TExcelApplication;
    SaveDialog1: TSaveDialog;
    Historico: TRadioButton;
    online: TRadioButton;
    Button1: TButton;
    Button2: TButton;
    Q1: TADOQuery;
    Q2: TADOQuery;
    qMesa: TADOQuery;
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure txt_desdeKeyPress(Sender: TObject; var Key: Char);
    procedure txt_hastaKeyPress(Sender: TObject; var Key: Char);
    procedure hastaExit(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure chk_tipoClick(Sender: TObject);
    procedure chk_turnoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroResumenMesa: TFrmFiltroResumenMesa;

implementation

uses UFrmRptResumenMesa, DmBD, UfrmFirma;

{$R *.dfm}

procedure TFrmFiltroResumenMesa.Button1Click(Sender: TObject);
var

   tipo_pago, cod, d, h, Fila : integer;

   MontoAnt, vrango, filtro_turno, s, FiltroTipo, NombreLocal, DireccionLocal, TelefonoLocal, DestinoFile,
   NombreFamilia, Fechas, sql_excel :string;

   Hoja:_WorkSheet;

   color:OleVariant;

   TotalCuenta, DifCaja, ConsumoPromedio, TotalVta, TotalDescto, TotalCta,
   TotalEfectivo, TotalCheque, TotalTarjeta, TotalOtros, TotalConv, TotalPropina,
   TotalDifCaja, TotalInv, TotalProm, TotalDebito, TotalCredito, TotalDesctoPlanilla,
   TotalCargoHabitacion, TotalRancho, TotalPorFacturar, TotalTransferencia : real;

   GeneroArchivo:Boolean;

begin

   if   chk_turno.checked
   then filtro_turno := ' AND id_turno=' + cbx_turno.text
   else filtro_turno := '';

   vrango := '';

   if chk_rango.checked then begin

      if trim(txt_desde.Text) = '' then begin

         ShowMessage('Debe indicar un número de mesa.');
         txt_desde.setfocus;
         Exit;

      end;

      val(txt_desde.text,d,cod);

      if cod <> 0 then begin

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

      if cod <> 0 then begin

         showmessage('Número inválido.');
         txt_hasta.setfocus;
         exit;

      end;

      if StrToInt(txt_hasta.Text) < 0 then begin

         ShowMessage('Número de mesa invalido.');
         txt_hasta.setfocus;
         Exit;

      end;

      if d > h then begin

         showmessage('Ingrese un rango válido');
         txt_hasta.text := txt_desde.text;
         txt_hasta.setfocus;
         exit;

      end;

      vrango := ' AND numero >= ' + txt_desde.text + ' AND numero <= ' + txt_hasta.text+ ' ';

   end;

   FiltroTipo := '';
   FrmRptResumenMesa.TipoMesa.Caption := 'Tipo Mesa: TODOS';

   if chk_tipo.Checked then begin

      case cb_tipomesa.ItemIndex of

         -1:
         begin

            FiltroTipo := '';
            FrmRptResumenMesa.TipoMesa.Caption := 'Tipo Mesa: TODOS';

         end;

         0:
         begin

            FiltroTipo := ' and numero not in (99999,9999,999) ';
            FrmRptResumenMesa.TipoMesa.Caption := 'Tipo Mesa: SALON';

         end;

         1:
         begin

            FiltroTipo := ' and numero in (999) ';
            FrmRptResumenMesa.TipoMesa.Caption := 'Tipo Mesa: AUTO SERVICIO';

         end;

         2:
         begin

            FiltroTipo := ' and numero in (9999) ';
            FrmRptResumenMesa.TipoMesa.Caption := 'Tipo Mesa: VENTA DIRECTA';

         end;

         3:
         begin

            FiltroTipo := ' and numero in (99999)';
            FrmRptResumenMesa.TipoMesa.Caption := 'Tipo Mesa: DELIVERY';

         end;

      end;

   end;

   if Historico.Checked then begin

      FormatSettings.ShortDateFormat := 'DD/MM/YYYY';
      FrmRptResumenMesa.fecha.caption := 'Rango: '+DatetoStr(Desde.date)+' al '+DatetoStr(Hasta.date);

      if   chk_turno.checked
      then FrmRptResumenMesa.fecha.caption := FrmRptResumenMesa.fecha.caption + '     TURNO: '+cbx_turno.text;

      FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

      with Modulobd.qSS do begin

         sql.clear;
         sql.add('delete from RptMesaPub');
         execsql;

         sql.clear;
         sql.add('select m.id_Mesa, m.id_cliente, m.fecha, p.NUMERO_COMENSALES, p.ID '
               + 'from MesaHist m left join prorrateo_cuenta p on m.id_mesa=p.id_mesa '
               + 'where m.fecha>=''' + fechaBD(Desde.date) + ''' AND m.fecha<='''+fechaBD(Hasta.date)+''' '
               + vrango
               + filtro_turno
               + FiltroTipo
               + ' group by m.id_mesa, m.id_cliente, m.fecha, p.numero_comensales, p.id');
         open;

         s := sql.Text;

         FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

         while not eof do begin

            if FieldByName('numero_comensales').AsInteger > 0 then begin

               s := 'select id_cliente from detalle_prorrateo_cuenta where id_prorrateo='+FieldByName('id').AsString;
               PQueryADO(ModuloBD.qSS1,s,'o','');

               while not(ModuloBD.qSS1.Eof) do begin

                  s := 'Insert into RptMesaPub (id_Mesa,efectivo,cheque,tarjeta,ch_rest,Convenio,'
                     + 'descto,Propina,id_cliente,cuenta_prorrateada,fecha_rmp) '
                     + ' values ('
                     + fieldbyname('id_mesa').asString+',0,0,0,0,0,0,0,'
                     + ModuloBD.qSS1.FieldByName('id_cliente').AsString+',1,'
                     + ''''+fieldbyname('fecha').asString+''')';
                  PQueryADO(ModuloBD.qSS2,s,'e','');

                  ModuloBD.qSS1.Next;

               end;

            end
            else begin

               qMesa.sql.clear;
               qMesa.sql.add('Insert into RptMesaPub (id_Mesa, id_cliente, fecha_rmp) '
                           + ' values ('
                           + fieldbyname('id_mesa').asString+','
                           + strOkorNull(fieldbyname('id_cliente').asString)+','
                           + ''''+fieldbyname('fecha').asString+''')');
               qMesa.execsql;

            end;

            next;

         end;

         sql.clear;
         sql.add('Select r.id_cliente, c.nombre, c.rut, c.dv from rptmesapub r inner join clientes c on r.id_cliente = c.id_cliente');
         open;

         while not eof do begin

            qMesa.sql.clear;
            qMesa.sql.add('update RptMesaPub set nombre='''+fieldbyname('nombre').asString+''','
                        + 'rut='''+FieldByName('rut').AsString+'-'+FieldByName('dv').AsString+''' '
                        + ' where id_cliente = '+fieldbyname('id_cliente').asString);
            qMesa.execsql;

            next;

         end;

         sql.clear;

         sql.add('select f.id_fpago_mesahist, f.id_mesa, sum(f.monto) as monto, f.id_tipoPago, pr.id as id_prorrateo '
               + 'from Fpago_MesaHist f left join prorrateo_cuenta pr on f.id_mesa=pr.id_mesa '
               + 'where f.fecha>='''+fechaBD(Desde.date)+''' AND f.fecha<='''+fechaBD(Hasta.date)+''' '
               + ' group by f.id_fpago_mesahist, f.id_mesa,f.monto, f.id_tipoPago, pr.id');
         open;

         while not eof do begin

            tipo_pago := fieldbyname('id_tipoPago').asInteger;

            MontoAnt := '0';

            if FieldByName('id_prorrateo').AsInteger = 0 then

            case Tipo_pago of

               1000..1999:
               begin

                  qMesa.sql.clear;
                  qMesa.sql.add('select efectivo from rptMesaPub where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.open;

                  MontoAnt := qMesa.fieldbyname('efectivo').asString;

                  if   (MontoAnt='')
                  then MontoAnt := '0';

                  qMesa.close;
                  qMesa.sql.clear;
                  qMesa.sql.add('update RptMesaPub set Efectivo='+MontoAnt+'+'+fieldbyname('monto').asString
                               +',consumo_total=consumo_total+'+MontoAnt+'+'+fieldbyname('monto').asString
                               +' where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.execsql;

               end;

               2000..2999:
               begin

                  qMesa.sql.clear;
                  qMesa.sql.add('select cheque from rptMesaPub where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.open;

                  MontoAnt := qMesa.fieldbyname('cheque').asString;

                  if   (MontoAnt='')
                  then MontoAnt := '0';

                  qMesa.close;
                  qMesa.sql.clear;
                  qMesa.sql.add('update RptMesaPub set Cheque='+MontoAnt+'+'+fieldbyname('monto').asString
                              + ',consumo_total=consumo_total+'+MontoAnt+'+'+fieldbyname('monto').asString
                              + ' where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.execsql;

               end;

               3001:
               begin

                  qMesa.sql.clear;
                  qMesa.sql.add('select credito from rptMesaPub where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.open;

                  MontoAnt := qMesa.fieldbyname('credito').asString;

                  if   (MontoAnt='')
                  then MontoAnt := '0';

                  qMesa.close;
                  qMesa.sql.clear;
                  qMesa.sql.add('update RptMesaPub set credito='+MontoAnt+'+'+fieldbyname('monto').asString
                              + ',consumo_total=consumo_total+'+MontoAnt+'+'+fieldbyname('monto').asString
                              + ' where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.execsql;

               end;

               3002:
               begin

                  qMesa.sql.clear;
                  qMesa.sql.add('select debito from rptMesaPub where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.open;

                  MontoAnt := qMesa.fieldbyname('debito').asString;

                  if   (MontoAnt='')
                  then MontoAnt := '0';

                  qMesa.close;
                  qMesa.sql.clear;
                  qMesa.sql.add('update RptMesaPub set debito='+MontoAnt+'+'+fieldbyname('monto').asString
                              + ',consumo_total=consumo_total+'+MontoAnt+'+'+fieldbyname('monto').asString
                              + ' where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.execsql;

               end;

               3003:
               begin

                  qMesa.sql.clear;
                  qMesa.sql.add('select transferencia from rptMesaPub where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.open;

                  MontoAnt := qMesa.fieldbyname('transferencia').asString;

                  if   (MontoAnt='')
                  then MontoAnt := '0';

                  qMesa.close;
                  qMesa.sql.clear;
                  qMesa.sql.add('update RptMesaPub set transferencia='+MontoAnt+'+'+fieldbyname('monto').asString
                              + ',consumo_total=consumo_total+'+MontoAnt+'+'+fieldbyname('monto').asString
                              + ' where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.execsql;

               end;

               5005:
               begin

                  qMesa.sql.clear;
                  qMesa.sql.add('select descto_planilla from rptMesaPub where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.open;

                  MontoAnt := qMesa.fieldbyname('descto_planilla').asString;

                  if   (MontoAnt='')
                  then MontoAnt := '0';

                  qMesa.close;
                  qMesa.sql.clear;
                  qMesa.sql.add('update RptMesaPub set descto_planilla='+MontoAnt+'+'+fieldbyname('monto').asString
                              + ',consumo_total=consumo_total+'+MontoAnt+'+'+fieldbyname('monto').asString
                              + ' where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.execsql;

               end;

               5006:
               begin

                  qMesa.sql.clear;
                  qMesa.sql.add('select cargo_habitacion from rptMesaPub where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.open;

                  MontoAnt := qMesa.fieldbyname('cargo_habitacion').asString;

                  if   (MontoAnt='')
                  then MontoAnt := '0';

                  qMesa.close;
                  qMesa.sql.clear;
                  qMesa.sql.add('update RptMesaPub set cargo_habitacion='+MontoAnt+'+'+fieldbyname('monto').asString
                              + ',consumo_total=consumo_total+'+MontoAnt+'+'+fieldbyname('monto').asString
                              + ' where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.execsql;

               end;

               5007:
               begin

                  qMesa.sql.clear;
                  qMesa.sql.add('select rancho from rptMesaPub where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.open;

                  MontoAnt := qMesa.fieldbyname('rancho').asString;

                  if   (MontoAnt='')
                  then MontoAnt := '0';

                  qMesa.close;
                  qMesa.sql.clear;
                  qMesa.sql.add('update RptMesaPub set rancho='+MontoAnt+'+'+fieldbyname('monto').asString
                              + ',consumo_total=consumo_total+'+MontoAnt+'+'+fieldbyname('monto').asString
                              + ' where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.execsql;

               end;

               5008:
               begin

                  qMesa.sql.clear;
                  qMesa.sql.add('select por_facturar from rptMesaPub where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.open;

                  MontoAnt := qMesa.fieldbyname('por_facturar').asString;

                  if   (MontoAnt='')
                  then MontoAnt := '0';

                  qMesa.close;
                  qMesa.sql.clear;
                  qMesa.sql.add('update RptMesaPub set por_facturar='+MontoAnt+'+'+fieldbyname('monto').asString
                              + ',consumo_total=consumo_total+'+MontoAnt+'+'+fieldbyname('monto').asString
                              + ' where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.execsql;

               end;

               7000..7999:
               begin

                  qMesa.sql.clear;
                  qMesa.sql.add('select Propina from rptMesaPub where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.open;

                  MontoAnt := qMesa.fieldbyname('Propina').asString;

                  if   (MontoAnt='')
                  then MontoAnt := '0';

                  qMesa.close;
                  qMesa.sql.clear;
                  qMesa.sql.add('update RptMesaPub set Propina='+MontoAnt+'+'+fieldbyname('monto').asString
                              + ',consumo_total=consumo_total+'+MontoAnt+'+'+fieldbyname('monto').asString
                              + ' where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.execsql;

               end;

               6000..6999:
               begin

                  qMesa.sql.clear;
                  qMesa.sql.add('select Descto from rptMesaPub where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.open;

                  MontoAnt := qMesa.fieldbyname('Descto').asString;

                  if   (MontoAnt='')
                  then MontoAnt := '0';

                  qMesa.close;
                  qMesa.sql.clear;
                  qMesa.sql.add('update RptMesaPub set Descto='+MontoAnt+'+'+fieldbyname('monto').asString
                              + ',consumo_total=consumo_total+'+MontoAnt+'+'+fieldbyname('monto').asString
                              + ' where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.execsql;

               end;

            end;

            next;

         end;

      end;

      s := 'select rp.id_cliente, rp.id_mesa, pr.id from rptmesapub rp left join prorrateo_cuenta pr on rp.ID_MESA=pr.ID_MESA';
      PQueryADO(ModuloBD.qSS1,s,'o','');

      while not(ModuloBD.qSS1.Eof) do begin

         if ModuloBD.qSS1.FieldByName('id').AsInteger > 0 then begin

            s := 'select monto_pagado, id_tipopago from detalle_prorrateo_cuenta where id_prorrateo='+ModuloBD.qSS1.FieldByName('id').AsString
               + ' and id_cliente='+ModuloBD.qSS1.FieldByName('id_cliente').AsString;
            PQueryADO(ModuloBD.qSS2,s,'o','');

            case ModuloBD.qSS2.FieldByName('id_tipopago').AsInteger of

               1000..1999:
               begin

                  s := 'update rptmesapub set efectivo='+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                     + ',consumo_total=consumo_total+'+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                     + ',cuenta_prorrateada=1 '
                     + ' where id_mesa='+ModuloBD.qSS1.FieldByName('id_mesa').AsString
                     + ' and id_cliente='+ModuloBD.qSS1.FieldByName('id_cliente').AsString;

               end;

               2000..2999:
               begin

                  s := 'update rptmesapub set cheque='+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                     + ',consumo_total=consumo_total+'+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                     + ',cuenta_prorrateada=1 '
                     + ' where id_mesa='+ModuloBD.qSS1.FieldByName('id_mesa').AsString
                     + ' and id_cliente='+ModuloBD.qSS1.FieldByName('id_cliente').AsString;

               end;

               3001:
               begin

                  s := 'update rptmesapub set credito='+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                     + ',consumo_total=consumo_total+'+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                     + ',cuenta_prorrateada=1 '
                     + ' where id_mesa='+ModuloBD.qSS1.FieldByName('id_mesa').AsString
                     + ' and id_cliente='+ModuloBD.qSS1.FieldByName('id_cliente').AsString;

               end;

               3002:
               begin

                  s := 'update rptmesapub set debito='+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                     + ',consumo_total=consumo_total+'+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                     + ',cuenta_prorrateada=1 '
                     + ' where id_mesa='+ModuloBD.qSS1.FieldByName('id_mesa').AsString
                     + ' and id_cliente='+ModuloBD.qSS1.FieldByName('id_cliente').AsString;

               end;

               3003:
               begin

                  s := 'update rptmesapub set transferencia='+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                     + ',consumo_total=consumo_total+'+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                     + ',cuenta_prorrateada=1 '
                     + ' where id_mesa='+ModuloBD.qSS1.FieldByName('id_mesa').AsString
                     + ' and id_cliente='+ModuloBD.qSS1.FieldByName('id_cliente').AsString;

               end;

               5005:
               begin

                  s := 'update rptmesapub set descto_planilla='+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                     + ',consumo_total=consumo_total+'+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                     + ',cuenta_prorrateada=1 '
                     + ' where id_mesa='+ModuloBD.qSS1.FieldByName('id_mesa').AsString
                     + ' and id_cliente='+ModuloBD.qSS1.FieldByName('id_cliente').AsString;

               end;

               5006:
               begin

                  s := 'update rptmesapub set cargo_habitacion='+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                     + ',consumo_total=consumo_total+'+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                     + ',cuenta_prorrateada=1 '
                     + ' where id_mesa='+ModuloBD.qSS1.FieldByName('id_mesa').AsString
                     + ' and id_cliente='+ModuloBD.qSS1.FieldByName('id_cliente').AsString;

               end;

               5007:
               begin

                  s := 'update rptmesapub set rancho='+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                     + ',consumo_total=consumo_total+'+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                     + ',cuenta_prorrateada=1 '
                     + ' where id_mesa='+ModuloBD.qSS1.FieldByName('id_mesa').AsString
                     + ' and id_cliente='+ModuloBD.qSS1.FieldByName('id_cliente').AsString;

               end;

               5008:
               begin

                  s := 'update rptmesapub set por_facturar='+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                     + ',consumo_total=consumo_total+'+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                     + ',cuenta_prorrateada=1 '
                     + ' where id_mesa='+ModuloBD.qSS1.FieldByName('id_mesa').AsString
                     + ' and id_cliente='+ModuloBD.qSS1.FieldByName('id_cliente').AsString;

               end;

            end;

            PQueryADO(ModuloBD.qSS2, s, 'e', '');

         end;

         ModuloBD.qSS1.Next;

      end;

      s := 'select id_mesa, monto_propina from control_propinas_hist where fecha>='''+fechaBD(Desde.date)+''' '
         + ' and fecha<='''+fechaBD(Hasta.date)+'''';
      PQueryADO(ModuloBD.qSS,s,'o','');

      while Not(ModuloBD.qSS.Eof) do begin

         s := 'update rptmesapub set propina=propina+'+ModuloBD.qSS.FieldByName('monto_propina').AsString
            + ', efectivo=efectivo+'+ModuloBD.qSS.FieldByName('monto_propina').AsString
            + ' where id_mesa='+ModuloBD.qSS.FieldByName('id_mesa').AsString;

         PQueryADO(ModuloBD.qSS2, s, 'e', '');

         ModuloBD.qSS.Next;

      end;

      FrmRptResumenMesa.ADOQuery1.close;

      with FrmRptResumenMesa.ADOQuery1 do begin

         sql.clear;

         sql.add('select R.id_mesa, R.efectivo, R.cheque, R.descto_planilla, R.rancho, R.cargo_habitacion, R.credito, R.debito, R.por_facturar, R.transferencia, R.rut, '
               + 'O.nombre as [NomOperador],IIF(M.tipo_docto = ''S/D'', ''BOLETA'',M.tipo_docto) AS tipo_docto, M.numero_folio, M.consumo, M.descuento, '
               + 'Convert(varchar,M.abierta,8) as [abierta], Convert(varchar,M.cerrada,8) as [cerrada], R.nombre as [NomCliente], R.fecha_rmp, R.consumo_total, R.cuenta_prorrateada '
               + 'from RptMesaPub R, MesaHist M, operador o '
               + 'where R.id_mesa=M.id_Mesa and m.creador=o.id_operador '
               + 'and M.fecha>='''+fechaBd(Desde.date)+''' and M.fecha<='''+fechaBd(Hasta.date)+''' ' + vrango
               + ' order by R.fecha_rmp,M.tipo_docto,M.numero_folio');

      end;

      sql_excel := FrmRptResumenMesa.ADOQuery1.SQL.Text;

      FrmRptResumenMesa.ADOQuery1.open;

      if   FrmRptResumenMesa.ADOQuery1.Eof
      then ShowMessage('No Existen datos que mostrar')
      else FrmRptResumenMesa.QR.Preview;

   end;

   if online.Checked then begin

      FormatSettings.ShortDateFormat := 'DD/MM/YYYY';

      FrmRptResumenMesa.fecha.caption := FrmRptResumenMesa.ADOTable1DIAFISCAL.AsString;

      FormatSettings.ShortDateFormat := 'MM/DD/YYYY';

      with Modulobd.qSS do begin

         sql.clear;
         sql.add('delete from RptMesaPub');
         execsql;

         sql.clear;
         sql.add('select m.id_Mesa, m.id_cliente,p.NUMERO_COMENSALES, p.ID  '
               + 'from Mesa m left join prorrateo_cuenta p on m.id_mesa=p.id_mesa '
               + 'where m.id_mesa >=0 '
               + vrango
               + FiltroTipo);
         open;

         while not eof do begin

            if FieldByName('numero_comensales').AsInteger > 0 then begin

               s := 'select id_cliente from detalle_prorrateo_cuenta where id_prorrateo='+FieldByName('id').AsString;
               PQueryADO(ModuloBD.qSS1,s,'o','');

               while not(ModuloBD.qSS1.Eof) do begin

                  s := 'Insert into RptMesaPub (id_Mesa,efectivo,cheque,tarjeta,ch_rest,Convenio,'
                     + 'descto,Propina,id_cliente,cuenta_prorrateada) '
                     + ' values ('
                     + fieldbyname('id_mesa').asString+',0,0,0,0,0,0,0,'
                     + ModuloBD.qSS1.FieldByName('id_cliente').AsString+',0)';
                  PQueryADO(ModuloBD.qSS2,s,'e','');

                  ModuloBD.qSS1.Next;

               end;

            end
            else begin

               qMesa.sql.clear;
               qMesa.sql.add('Insert into RptMesaPub (id_Mesa,efectivo,cheque,tarjeta,ch_rest,Convenio,descto,Propina,id_cliente,cuenta_prorrateada)'
                           + ' values ('+fieldbyname('id_mesa').asString+',0,0,0,0,0,0,0,'+strokornull(fieldbyname('id_cliente').asString)+',0)');
               qMesa.execsql;

            end;

            next;

         end;

         sql.clear;
         sql.add('Select r.id_cliente, c.nombre, c.rut, c.dv from rptmesapub r inner join clientes c on r.id_cliente = c.id_cliente');
         open;

         while not eof do begin

            qMesa.sql.clear;
            qMesa.sql.add('update RptMesaPub set nombre='''+fieldbyname('nombre').asString+''','
                        + 'rut='''+FieldByName('rut').AsString+'-'+FieldByName('dv').AsString+''' '
                        + ' where id_cliente = '+fieldbyname('id_cliente').asString);
            qMesa.execsql;

            next;
         end;

         sql.clear;
         sql.add('select f.id, f.id_mesa, sum(f.monto) as monto, f.id_tipoPago, pr.id as id_prorrateo '
               + 'from Fpago_Mesa f left join prorrateo_cuenta pr on f.id_mesa=pr.id_mesa '
               + 'group by f.id, f.id_mesa,f.monto, f.id_tipoPago, pr.id');
         open;

         while not eof do begin

            tipo_pago := fieldbyname('id_tipoPago').asInteger;
            MontoAnt := '0';

            if FieldByName('id_prorrateo').AsInteger = 0 then case Tipo_pago of

               1000..1999:
               begin

                  qMesa.sql.clear;
                  qMesa.sql.add('select efectivo from rptMesaPub where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.open;

                  MontoAnt := qMesa.fieldbyname('efectivo').asString;

                  if   (MontoAnt='')
                  then MontoAnt := '0';

                  qMesa.close;
                  qMesa.sql.clear;
                  qMesa.sql.add('update RptMesaPub set Efectivo='+MontoAnt+'+'+fieldbyname('monto').asString
                              + ',consumo_total=consumo_total+'+MontoAnt+'+'+fieldbyname('monto').asString
                              + ' where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.execsql;

               end;

               2000..2999:
               begin

                  qMesa.sql.clear;
                  qMesa.sql.add('select cheque from rptMesaPub where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.open;

                  MontoAnt := qMesa.fieldbyname('cheque').asString;

                  if   (MontoAnt='')
                  then MontoAnt := '0';

                  qMesa.close;
                  qMesa.sql.clear;
                  qMesa.sql.add('update RptMesaPub set Cheque='+MontoAnt+'+'+fieldbyname('monto').asString
                              + ',consumo_total=consumo_total+'+MontoAnt+'+'+fieldbyname('monto').asString
                              + ' where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.execsql;

               end;

               3001:
               begin

                  qMesa.sql.clear;
                  qMesa.sql.add('select credito from rptMesaPub where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.open;

                  MontoAnt := qMesa.fieldbyname('credito').asString;

                  if   (MontoAnt='')
                  then MontoAnt := '0';

                  qMesa.close;
                  qMesa.sql.clear;
                  qMesa.sql.add('update RptMesaPub set credito='+MontoAnt+'+'+fieldbyname('monto').asString
                              + ',consumo_total=consumo_total+'+MontoAnt+'+'+fieldbyname('monto').asString
                              + ' where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.execsql;

               end;

               3002:
               begin

                  qMesa.sql.clear;
                  qMesa.sql.add('select debito from rptMesaPub where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.open;

                  MontoAnt := qMesa.fieldbyname('debito').asString;

                  if   (MontoAnt='')
                  then MontoAnt := '0';

                  qMesa.close;
                  qMesa.sql.clear;
                  qMesa.sql.add('update RptMesaPub set debito='+MontoAnt+'+'+fieldbyname('monto').asString
                              + ',consumo_total=consumo_total+'+MontoAnt+'+'+fieldbyname('monto').asString
                              + ' where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.execsql;

               end;

               3003:
               begin

                  qMesa.sql.clear;
                  qMesa.sql.add('select transferencia from rptMesaPub where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.open;

                  MontoAnt := qMesa.fieldbyname('transferencia').asString;

                  if   (MontoAnt='')
                  then MontoAnt := '0';

                  qMesa.close;
                  qMesa.sql.clear;
                  qMesa.sql.add('update RptMesaPub set transferencia='+MontoAnt+'+'+fieldbyname('monto').asString
                              + ',consumo_total=consumo_total+'+MontoAnt+'+'+fieldbyname('monto').asString
                              + ' where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.execsql;

               end;

               5005:
               begin

                  qMesa.sql.clear;
                  qMesa.sql.add('select descto_planilla from rptMesaPub where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.open;

                  MontoAnt := qMesa.fieldbyname('descto_planilla').asString;

                  if   (MontoAnt='')
                  then MontoAnt := '0';

                  qMesa.close;
                  qMesa.sql.clear;
                  qMesa.sql.add('update RptMesaPub set descto_planilla='+MontoAnt+'+'+fieldbyname('monto').asString
                              + ',consumo_total=consumo_total+'+MontoAnt+'+'+fieldbyname('monto').asString
                              + ' where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.execsql;

               end;

               5006:
               begin

                  qMesa.sql.clear;
                  qMesa.sql.add('select cargo_habitacion from rptMesaPub where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.open;

                  MontoAnt := qMesa.fieldbyname('cargo_habitacion').asString;

                  if   (MontoAnt='')
                  then MontoAnt := '0';

                  qMesa.close;
                  qMesa.sql.clear;
                  qMesa.sql.add('update RptMesaPub set cargo_habitacion='+MontoAnt+'+'+fieldbyname('monto').asString
                              + ',consumo_total=consumo_total+'+MontoAnt+'+'+fieldbyname('monto').asString
                              + ' where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.execsql;

               end;

               5007:
               begin

                  qMesa.sql.clear;
                  qMesa.sql.add('select rancho from rptMesaPub where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.open;

                  MontoAnt := qMesa.fieldbyname('rancho').asString;

                  if   (MontoAnt='')
                  then MontoAnt := '0';

                  qMesa.close;
                  qMesa.sql.clear;
                  qMesa.sql.add('update RptMesaPub set rancho='+MontoAnt+'+'+fieldbyname('monto').asString
                              + ',consumo_total=consumo_total+'+MontoAnt+'+'+fieldbyname('monto').asString
                              + ' where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.execsql;

               end;

               5008:
               begin

                  qMesa.sql.clear;
                  qMesa.sql.add('select por_facturar from rptMesaPub where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.open;

                  MontoAnt := qMesa.fieldbyname('por_facturar').asString;

                  if   (MontoAnt='')
                  then MontoAnt := '0';

                  qMesa.close;
                  qMesa.sql.clear;
                  qMesa.sql.add('update RptMesaPub set por_facturar='+MontoAnt+'+'+fieldbyname('monto').asString
                              + ',consumo_total=consumo_total+'+MontoAnt+'+'+fieldbyname('monto').asString
                              + ' where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.execsql;

               end;

               7000..7999:
               begin

                  qMesa.sql.clear;
                  qMesa.sql.add('select Propina from rptMesaPub where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.open;

                  MontoAnt := qMesa.fieldbyname('Propina').asString;

                  if   (MontoAnt='')
                  then MontoAnt := '0';

                  qMesa.close;
                  qMesa.sql.clear;
                  qMesa.sql.add('update RptMesaPub set Propina='+MontoAnt+'+'+fieldbyname('monto').asString
                              + ',consumo_total=consumo_total+'+MontoAnt+'+'+fieldbyname('monto').asString
                              + ' where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.execsql;

               end;

               6000..6999:
               begin

                  qMesa.sql.clear;
                  qMesa.sql.add('select Descto from rptMesaPub where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.open;

                  MontoAnt := qMesa.fieldbyname('Descto').asString;

                  if   (MontoAnt='')
                  then MontoAnt := '0';

                  qMesa.close;
                  qMesa.sql.clear;
                  qMesa.sql.add('update RptMesaPub set Descto='+MontoAnt+'+'+fieldbyname('monto').asString
                              + ',consumo_total=consumo_total+'+MontoAnt+'+'+fieldbyname('monto').asString
                              + ' where id_mesa='+fieldbyname('id_mesa').asString);
                  qMesa.execsql;

               end;

            end;

            next;

         end;

         s := 'select rp.id_cliente, rp.id_mesa, pr.id from rptmesapub rp left join prorrateo_cuenta pr on rp.ID_MESA=pr.ID_MESA';
         PQueryADO(ModuloBD.qSS1,s,'o','');

         while not(ModuloBD.qSS1.Eof) do begin

            if ModuloBD.qSS1.FieldByName('id').AsInteger > 0 then begin

               s := 'select monto_pagado, id_tipopago from detalle_prorrateo_cuenta where id_prorrateo='+ModuloBD.qSS1.FieldByName('id').AsString
                  + ' and id_cliente='+ModuloBD.qSS1.FieldByName('id_cliente').AsString;
               PQueryADO(ModuloBD.qSS2,s,'o','');

               case ModuloBD.qSS2.FieldByName('id_tipopago').AsInteger of

                  1000..1999:
                  begin

                     s := 'update rptmesapub set efectivo='+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                         +',consumo_total=consumo_total+'+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                         +',cuenta_prorrateada=1 '
                         +' where id_mesa='+ModuloBD.qSS1.FieldByName('id_mesa').AsString
                         +' and id_cliente='+ModuloBD.qSS1.FieldByName('id_cliente').AsString;

                  end;

                  2000..2999:
                  begin

                     s := 'update rptmesapub set cheque='+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                         +',consumo_total=consumo_total+'+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                         +',cuenta_prorrateada=1 '
                         +' where id_mesa='+ModuloBD.qSS1.FieldByName('id_mesa').AsString
                         +' and id_cliente='+ModuloBD.qSS1.FieldByName('id_cliente').AsString;

                  end;

                  3001:
                  begin

                     s := 'update rptmesapub set credito='+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                         +',consumo_total=consumo_total+'+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                         +',cuenta_prorrateada=1 '
                         +' where id_mesa='+ModuloBD.qSS1.FieldByName('id_mesa').AsString
                         +' and id_cliente='+ModuloBD.qSS1.FieldByName('id_cliente').AsString;

                  end;

                  3002:
                  begin

                     s := 'update rptmesapub set debito='+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                         +',consumo_total=consumo_total+'+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                         +',cuenta_prorrateada=1 '
                         +' where id_mesa='+ModuloBD.qSS1.FieldByName('id_mesa').AsString
                         +' and id_cliente='+ModuloBD.qSS1.FieldByName('id_cliente').AsString;

                  end;

                  3003:
                  begin

                     s := 'update rptmesapub set transferencia='+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                         +',consumo_total=consumo_total+'+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                         +',cuenta_prorrateada=1 '
                         +' where id_mesa='+ModuloBD.qSS1.FieldByName('id_mesa').AsString
                         +' and id_cliente='+ModuloBD.qSS1.FieldByName('id_cliente').AsString;

                  end;

                  5005:
                  begin

                     s := 'update rptmesapub set descto_planilla='+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                         +',consumo_total=consumo_total+'+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                         +',cuenta_prorrateada=1 '
                         +' where id_mesa='+ModuloBD.qSS1.FieldByName('id_mesa').AsString
                         +' and id_cliente='+ModuloBD.qSS1.FieldByName('id_cliente').AsString;

                  end;

                  5006:
                  begin

                     s := 'update rptmesapub set cargo_habitacion='+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                         +',consumo_total=consumo_total+'+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                         +',cuenta_prorrateada=1 '
                         +' where id_mesa='+ModuloBD.qSS1.FieldByName('id_mesa').AsString
                         +' and id_cliente='+ModuloBD.qSS1.FieldByName('id_cliente').AsString;

                  end;

                  5007:
                  begin

                     s := 'update rptmesapub set rancho='+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                         +',consumo_total=consumo_total+'+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                         +',cuenta_prorrateada=1 '
                         +' where id_mesa='+ModuloBD.qSS1.FieldByName('id_mesa').AsString
                         +' and id_cliente='+ModuloBD.qSS1.FieldByName('id_cliente').AsString;

                  end;

                  5008:
                  begin

                     s := 'update rptmesapub set por_facturar='+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                         +',consumo_total=consumo_total+'+ModuloBD.qSS2.FieldByName('monto_pagado').AsString
                         +',cuenta_prorrateada=1 '
                         +' where id_mesa='+ModuloBD.qSS1.FieldByName('id_mesa').AsString
                         +' and id_cliente='+ModuloBD.qSS1.FieldByName('id_cliente').AsString;

                  end;

               end;

               PQueryADO(ModuloBD.qSS2,s,'e','');

            end;

            ModuloBD.qSS1.Next;

         end;

      end;

      s := 'select id_mesa, monto_propina from control_propinas';
      PQueryADO(ModuloBD.qSS,s,'o','');

      while not(ModuloBD.qSS.Eof) do begin

         s := 'update rptmesapub set propina=propina+'+ModuloBD.qSS.FieldByName('monto_propina').AsString
            + ' where id_mesa='+ModuloBD.qSS.FieldByName('id_mesa').AsString;
         PQueryADO(ModuloBD.qSS2,s,'e','');

         ModuloBD.qSS.Next;

      end;

      FrmRptResumenMesa.ADOQuery1.close;

      FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

      s := 'update rptmesapub set fecha_rmp='''+FrmRptResumenMesa.ADOTable1DiaFiscal.AsString+''' ';
      PQueryADO(FrmRptResumenMesa.ADOQuery1,s,'e','');

      FrmRptResumenMesa.ADOQuery1.close;

      with FrmRptResumenMesa.ADOQuery1 do begin

         sql.clear;
         sql.add('select R.id_mesa, R.efectivo, R.cheque, R.descto_planilla, R.rancho, R.cargo_habitacion, R.credito, R.debito, R.por_facturar, R.transferencia, R.rut, '
               + 'O.nombre as [NomOperador], M.tipo_docto, M.numero_folio, M.consumo, M.descuento, Convert(varchar,M.abierta,8) as [abierta], '
               + 'Convert(varchar,M.cerrada,8) as [cerrada], R.nombre as [NomCliente], R.fecha_rmp, R.consumo_total, R.cuenta_prorrateada '
               + 'from RptMesaPub R, Mesa M, operador o '
               + 'where R.id_mesa=M.id_Mesa and M.creador=O.id_operador ' + vrango
               + ' order by M.tipo_docto,M.numero_folio');

      end;

      sql_excel := FrmRptResumenMesa.ADOQuery1.SQL.Text;

      FrmRptResumenMesa.ADOquery1.open;

      if   FrmRptResumenMesa.ADOQuery1.Eof
      then ShowMessage('No Existen datos que mostrar')
      else FrmRptResumenMesa.QR.Preview;

   end;

   if chk_excel.Checked then begin

      s := 'select nombre, direccion,telefono from conf_sistema';
      PQueryADO(Q1,s,'o','seleccionando datos del local');

      NombreLocal := Q1.fieldbyname('nombre').asstring;
      DireccionLocal := Q1.fieldbyname('direccion').asstring;
      TelefonoLocal := Q1.fieldbyname('telefono').asstring;

      s := 'update rptmesapub set efectivo=0 where efectivo is null';
      PQueryADO(Q2,s,'e','');

      s := 'update rptmesapub set cheque=0 where cheque is null';
      PQueryADO(Q2,s,'e','');

      s := 'update rptmesapub set tarjeta=0 where tarjeta is null';
      PQueryADO(Q2,s,'e','');

      s := 'update rptmesapub set ch_rest=0 where ch_rest is null';
      PQueryADO(Q2,s,'e','');

      s := 'update rptmesapub set convenio=0 where convenio is null';
      PQueryADO(Q2,s,'e','');

      s := 'update rptmesapub set descto=0 where descto is null';
      PQueryADO(Q2,s,'e','');

      s := 'update rptmesapub set consumo_total=0 where descto is null';
      PQueryADO(Q2,s,'e','');

      PQueryADO(Q2,sql_excel,'o','');

      if   Q2.Eof
      then Exit;

      FormatSettings.ShortDateFormat := 'ddmmyyyy';
      SaveDialog1.FileName := 'ResumenMesa_'+DatetoStr(desde.DateTime)+'_'+DateToStr(hasta.DateTime)+'.xlsx';

      if SaveDialog1.Execute then begin

         DestinoFile := SaveDialog1.FileName;
         GeneroArchivo := True;

      end
      else GeneroArchivo := False;

      if GeneroArchivo then begin

         FormatSettings.ShortDateFormat := 'dd-mm-yyyy';
         Fechas := DatetoStr(Desde.DateTime)+' al '+DatetoStr(Hasta.DateTime);

         Excel2.Connect;

         Excel2.Workbooks.Add( NULL, 0 );

         Hoja  :=  Excel2.Worksheets.Item[1] as _WorkSheet;
         Hoja.Name  :=  'Resumen Mesa';

         Hoja.Cells.Item[1, 1]  :=  NombreLocal;
         Hoja.Range['A1','D1'].MergeCells  :=  True;
         Hoja.Range['A1','D1'].Font.Bold  :=  True;
         Hoja.Range['A1','D1'].Font.Color  :=  clBlack;
         Hoja.Range['A1','D1'].Borders.Color  :=  clBlack;
         Hoja.Range['A1','D1'].Interior.Color  :=  clMoneyGreen;//clLime;

         Hoja.Cells.Item[2, 1]  :=  'Dirección: '+DireccionLocal;
         Hoja.Range['A2','D2'].MergeCells  :=  True;
         Hoja.Range['A2','D2'].Font.Bold  :=  True;
         Hoja.Range['A2','D2'].Font.Color  :=  clBlack;
         Hoja.Range['A2','D2'].Borders.Color  :=  clBlack;
         Hoja.Range['A2','D2'].Interior.Color  :=  clMoneyGreen;

         Hoja.Cells.Item[3, 1]  :=  'Telefono: '+TelefonoLocal;
         Hoja.Range['A3','D3'].MergeCells  :=  True;
         Hoja.Range['A3','D3'].Font.Bold  :=  True;
         Hoja.Range['A3','D3'].Font.Color  :=  clBlack;
         Hoja.Range['A3','D3'].Borders.Color  :=  clBlack;
         Hoja.Range['A3','D3'].Interior.Color  :=  clMoneyGreen;

         Hoja.Cells.Item[4, 1]  :=  'Fecha: '+Fechas;
         Hoja.Range['A4','D4'].MergeCells  :=  True;
         Hoja.Range['A4','D4'].Font.Bold  :=  True;
         Hoja.Range['A4','D4'].Font.Color  :=  clBlack;
         Hoja.Range['A4','D4'].Borders.Color  :=  clBlack;
         Hoja.Range['A4','D4'].Interior.Color  :=  clMoneyGreen;

         Hoja.Cells.Item[6, 1]  :=  'RESUMEN DE MESA';
         Hoja.Range['A6','T6'].Font.Bold  :=  True;
         Hoja.Range['A6','T6'].Font.Color  :=  clBlack;
         Hoja.Range['A6','T6'].MergeCells  :=  True;
         Hoja.Range['A6','T6'].Borders.Color  :=  clBlack;
         Hoja.Range['A6','T6'].Interior.Color  :=  clMoneyGreen;
         Hoja.Range['A6','T6'].HorizontalAlignment  :=  xlCenter;

         Hoja.Cells.Item[7, 1]  :=  'FECHA';
         Hoja.Range['A7','A7'].Font.Bold  :=  True;
         Hoja.Range['A7','A7'].Font.Color  :=  clBlack;
         Hoja.Range['A7','A7'].Borders.Color  :=  clBlack;
         Hoja.Range['A7','A7'].Interior.Color  :=  clMoneyGreen;
         Hoja.Range['A7','A7'].HorizontalAlignment  :=  xlCenter;

         Hoja.Cells.Item[7, 2]  :=  'Nº CUENTA';
         Hoja.Range['B7','B7'].Font.Bold  :=  True;
         Hoja.Range['B7','B7'].Font.Color  :=  clBlack;
         Hoja.Range['B7','B7'].Borders.Color  :=  clBlack;
         Hoja.Range['B7','B7'].Interior.Color  :=  clMoneyGreen;
         Hoja.Range['B7','B7'].HorizontalAlignment  :=  xlCenter;
         Hoja.Range['B7','B7'].WrapText  :=  True;

         Hoja.Cells.Item[7, 3]  :=  'ABIERTA';
         Hoja.Range['C7','C7'].Font.Bold  :=  True;
         Hoja.Range['C7','C7'].Font.Color  :=  clBlack;
         Hoja.Range['C7','C7'].Borders.Color  :=  clBlack;
         Hoja.Range['C7','C7'].Interior.Color  :=  clMoneyGreen;
         Hoja.Range['C7','C7'].HorizontalAlignment  :=  xlCenter;

         Hoja.Cells.Item[7, 4]  :=  'CERRADA';
         Hoja.Range['D7','D7'].Font.Bold  :=  True;
         Hoja.Range['D7','D7'].Font.Color  :=  clBlack;
         Hoja.Range['D7','D7'].Borders.Color  :=  clBlack;
         Hoja.Range['D7','D7'].Interior.Color  :=  clMoneyGreen;
         Hoja.Range['D7','D7'].HorizontalAlignment  :=  xlCenter;
         Hoja.Range['D7','D7'].WrapText  :=  True;

         Hoja.Cells.Item[7, 5]  :=  'GARZON';
         Hoja.Range['E7','E7'].Font.Bold  :=  True;
         Hoja.Range['E7','E7'].Font.Color  :=  clBlack;
         Hoja.Range['E7','E7'].Borders.Color  :=  clBlack;
         Hoja.Range['E7','E7'].Interior.Color  :=  clMoneyGreen;
         Hoja.Range['E7','E7'].HorizontalAlignment  :=  xlCenter;
         Hoja.Range['E7','E7'].WrapText  :=  True;

         Hoja.Cells.Item[7, 6]  :=  'DOCUMENTO';
         Hoja.Range['F7','F7'].Font.Bold  :=  True;
         Hoja.Range['F7','F7'].Font.Color  :=  clBlack;
         Hoja.Range['F7','F7'].Borders.Color  :=  clBlack;
         Hoja.Range['F7','F7'].Interior.Color  :=  clMoneyGreen;
         Hoja.Range['F7','F7'].HorizontalAlignment  :=  xlCenter;
         Hoja.Range['F7','F7'].WrapText  :=  True;

         Hoja.Cells.Item[7, 7]  :=  'NUMERO DOCUMENTO';
         Hoja.Range['G7','G7'].Font.Bold  :=  True;
         Hoja.Range['G7','G7'].Font.Color  :=  clBlack;
         Hoja.Range['G7','G7'].Borders.Color  :=  clBlack;
         Hoja.Range['G7','G7'].Interior.Color  :=  clMoneyGreen;
         Hoja.Range['G7','G7'].HorizontalAlignment  :=  xlCenter;
         Hoja.Range['G7','G7'].WrapText  :=  True;

         Hoja.Cells.Item[7, 8]  :=  'RUT';
         Hoja.Range['H7','H7'].Font.Bold  :=  True;
         Hoja.Range['H7','H7'].Font.Color  :=  clBlack;
         Hoja.Range['H7','H7'].Borders.Color  :=  clBlack;
         Hoja.Range['H7','H7'].Interior.Color  :=  clMoneyGreen;
         Hoja.Range['H7','H7'].HorizontalAlignment  :=  xlCenter;

         Hoja.Cells.Item[7, 9]  :=  'CLIENTE';
         Hoja.Range['I7','I7'].Font.Bold  :=  True;
         Hoja.Range['I7','I7'].Font.Color  :=  clBlack;
         Hoja.Range['I7','I7'].Borders.Color  :=  clBlack;
         Hoja.Range['I7','I7'].Interior.Color  :=  clMoneyGreen;
         Hoja.Range['I7','I7'].HorizontalAlignment  :=  xlCenter;
         Hoja.Range['I7','I7'].WrapText  :=  True;

         Hoja.Cells.Item[7, 10]  :=  'TOTAL CUENTA';
         Hoja.Range['J7','J7'].Font.Bold  :=  True;
         Hoja.Range['J7','J7'].Font.Color  :=  clBlack;
         Hoja.Range['J7','J7'].Borders.Color  :=  clBlack;
         Hoja.Range['J7','J7'].Interior.Color  :=  clMoneyGreen;
         Hoja.Range['J7','J7'].HorizontalAlignment  :=  xlCenter;
         Hoja.Range['J7','J7'].WrapText  :=  True;

         Hoja.Cells.Item[7, 11]  :=  'EFECTIVO';
         Hoja.Range['K7','K7'].Font.Bold  :=  True;
         Hoja.Range['K7','K7'].Font.Color  :=  clBlack;
         Hoja.Range['K7','K7'].Borders.Color  :=  clBlack;
         Hoja.Range['K7','K7'].Interior.Color  :=  clMoneyGreen;
         Hoja.Range['K7','K7'].HorizontalAlignment  :=  xlCenter;
         Hoja.Range['K7','K7'].WrapText  :=  True;

         Hoja.Cells.Item[7, 12]  :=  'CHEQUE';
         Hoja.Range['L7','L7'].Font.Bold  :=  True;
         Hoja.Range['L7','L7'].Font.Color  :=  clBlack;
         Hoja.Range['L7','L7'].Borders.Color  :=  clBlack;
         Hoja.Range['L7','L7'].Interior.Color  :=  clMoneyGreen;
         Hoja.Range['L7','L7'].HorizontalAlignment  :=  xlCenter;
         Hoja.Range['L7','L7'].WrapText  :=  True;

         Hoja.Cells.Item[7, 13]  :=  'DEBITO';
         Hoja.Range['M7','M7'].Font.Bold  :=  True;
         Hoja.Range['M7','M7'].Font.Color  :=  clBlack;
         Hoja.Range['M7','M7'].Borders.Color  :=  clBlack;
         Hoja.Range['M7','M7'].Interior.Color  :=  clMoneyGreen;
         Hoja.Range['M7','M7'].HorizontalAlignment  :=  xlCenter;
         Hoja.Range['M7','M7'].WrapText  :=  True;

         Hoja.Cells.Item[7, 14]  :=  'CREDITO';
         Hoja.Range['N7','N7'].Font.Bold  :=  True;
         Hoja.Range['N7','N7'].Font.Color  :=  clBlack;
         Hoja.Range['N7','N7'].Borders.Color  :=  clBlack;
         Hoja.Range['N7','N7'].Interior.Color  :=  clMoneyGreen;
         Hoja.Range['N7','N7'].HorizontalAlignment  :=  xlCenter;
         Hoja.Range['N7','N7'].WrapText  :=  True;

         Hoja.Cells.Item[7, 15]  :=  'DESCUENTO POR PLANILLA';
         Hoja.Range['O7','O7'].Font.Bold  :=  True;
         Hoja.Range['O7','O7'].Font.Color  :=  clBlack;
         Hoja.Range['O7','O7'].Borders.Color  :=  clBlack;
         Hoja.Range['O7','O7'].Interior.Color  :=  clMoneyGreen;
         Hoja.Range['O7','O7'].HorizontalAlignment  :=  xlCenter;
         Hoja.Range['O7','O7'].WrapText  :=  True;

         Hoja.Cells.Item[7, 16]  :=  'CARGO HABITACION';
         Hoja.Range['P7','P7'].Font.Bold  :=  True;
         Hoja.Range['P7','P7'].Font.Color  :=  clBlack;
         Hoja.Range['P7','P7'].Borders.Color  :=  clBlack;
         Hoja.Range['P7','P7'].Interior.Color  :=  clMoneyGreen;
         Hoja.Range['P7','P7'].HorizontalAlignment  :=  xlCenter;
         Hoja.Range['P7','P7'].WrapText  :=  True;

         Hoja.Cells.Item[7, 17]  :=  'RANCHO';
         Hoja.Range['Q7','Q7'].Font.Bold  :=  True;
         Hoja.Range['Q7','Q7'].Font.Color  :=  clBlack;
         Hoja.Range['Q7','Q7'].Borders.Color  :=  clBlack;
         Hoja.Range['Q7','Q7'].Interior.Color  :=  clMoneyGreen;
         Hoja.Range['Q7','Q7'].HorizontalAlignment  :=  xlCenter;
         Hoja.Range['Q7','Q7'].WrapText  :=  True;

         Hoja.Cells.Item[7, 18]  :=  'POR FACTURAR';
         Hoja.Range['R7','R7'].Font.Bold  :=  True;
         Hoja.Range['R7','R7'].Font.Color  :=  clBlack;
         Hoja.Range['R7','R7'].Borders.Color  :=  clBlack;
         Hoja.Range['R7','R7'].Interior.Color  :=  clMoneyGreen;
         Hoja.Range['R7','R7'].HorizontalAlignment  :=  xlCenter;
         Hoja.Range['R7','R7'].WrapText  :=  True;

         Hoja.Cells.Item[7, 19]  :=  'TRANSFERENCIA';
         Hoja.Range['S7','S7'].Font.Bold  :=  True;
         Hoja.Range['S7','S7'].Font.Color  :=  clBlack;
         Hoja.Range['S7','S7'].Borders.Color  :=  clBlack;
         Hoja.Range['S7','S7'].Interior.Color  :=  clMoneyGreen;
         Hoja.Range['S7','S7'].HorizontalAlignment  :=  xlCenter;
         Hoja.Range['S7','S7'].WrapText  :=  True;

         Hoja.Cells.Item[7, 20]  :=  'CUENTA PRORRATEADA';
         Hoja.Range['T7','T7'].Font.Bold  :=  True;
         Hoja.Range['T7','T7'].Font.Color  :=  clBlack;
         Hoja.Range['T7','T7'].Borders.Color  :=  clBlack;
         Hoja.Range['T7','T7'].Interior.Color  :=  clMoneyGreen;
         Hoja.Range['T7','T7'].HorizontalAlignment  :=  xlCenter;
         Hoja.Range['T7','T7'].WrapText  :=  True;

         Hoja.Range['A1','A1'].ColumnWidth :=  12; {1}
         Hoja.Range['B1','B1'].ColumnWidth :=  12; {2}
         Hoja.Range['C1','C1'].ColumnWidth :=  9;  {3}
         Hoja.Range['D1','D1'].ColumnWidth :=  9;  {4}
         Hoja.Range['E1','E1'].ColumnWidth :=  35; {5}
         Hoja.Range['F1','F1'].ColumnWidth :=  27; {6}
         Hoja.Range['G1','G1'].ColumnWidth :=  14; {7}
         Hoja.Range['H1','H1'].ColumnWidth :=  14; {8}
         Hoja.Range['I1','I1'].ColumnWidth :=  42; {9}
         Hoja.Range['J1','J1'].ColumnWidth :=  12; {10}
         Hoja.Range['K1','K1'].ColumnWidth :=  12; {11}
         Hoja.Range['L1','L1'].ColumnWidth :=  12; {12}
         Hoja.Range['M1','M1'].ColumnWidth :=  12; {13}
         Hoja.Range['N1','N1'].ColumnWidth :=  12; {14}
         Hoja.Range['O1','O1'].ColumnWidth :=  12; {15}
         Hoja.Range['P1','P1'].ColumnWidth :=  12; {16}
         Hoja.Range['Q1','Q1'].ColumnWidth :=  12; {17}
         Hoja.Range['R1','R1'].ColumnWidth :=  12; {18}
         Hoja.Range['S1','S1'].ColumnWidth :=  17; {19}
         Hoja.Range['T1','T1'].ColumnWidth :=  16; {20}

         Fila                 := 8;
         Totalvta             := 0;
         TotalEfectivo        := 0;
         TotalCheque          := 0;
         TotalDebito          := 0;
         TotalCredito         := 0;
         TotalDesctoPlanilla  := 0;
         TotalCargoHabitacion := 0;
         TotalRancho          := 0;
         TotalPorFacturar     := 0;
         TotalTransferencia   := 0;

         while not(Q2.Eof) do begin

            if   (Fila mod 2)=0
            then color := clWhite
            else color := clSilver;

            TotalCuenta := Q2.FieldByName('consumo').AsFloat+Q2.FieldByName('descuento').AsFloat;

            TotalVta             := TotalVta + Q2.FieldByName('consumo').AsFloat;
            TotalEfectivo        := TotalEfectivo + Q2.FieldByName('efectivo').AsFloat;
            TotalCheque          := TotalCheque + Q2.FieldByName('cheque').AsFloat;
            TotalDebito          := TotalDebito + Q2.FieldByName('debito').AsFloat;
            TotalCredito         := TotalCredito + Q2.FieldByName('credito').AsFloat;
            TotalDesctoPlanilla  := TotalDesctoPlanilla + Q2.FieldByName('descto_planilla').AsFloat;
            TotalCargoHabitacion := TotalCargoHabitacion + Q2.FieldByName('cargo_habitacion').AsFloat;
            TotalRancho          := TotalRancho + Q2.FieldByName('rancho').AsFloat;
            TotalPorFacturar     := TotalPorFacturar + Q2.FieldByName('por_facturar').AsFloat;
            TotalTransferencia   := TotalTransferencia + Q2.FieldByName('transferencia').AsFloat;

            Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].NumberFormat := '@';
            Hoja.Cells.Item[fila, 1]  :=  Q2.FieldByName('fecha_rmp').AsString;
            Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color  :=  color;

            Hoja.Cells.Item[fila, 2]  :=  Q2.FieldByName('id_mesa').AsString;
            Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color  :=  color;

            Hoja.Cells.Item[fila, 3]  :=  Q2.FieldByName('abierta').AsString;
            Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color  :=  color;

            Hoja.Cells.Item[fila, 4]  :=  Q2.FieldByName('cerrada').AsString;
            Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color  :=  color;

            Hoja.Cells.Item[fila, 5]  :=  Q2.FieldByName('nomoperador').AsString;
            Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color  :=  color;

            Hoja.Cells.Item[fila, 6]  :=  Q2.FieldByName('tipo_docto').AsString;
            Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color  :=  color;

            Hoja.Cells.Item[fila, 7]  :=  Q2.FieldByName('numero_folio').AsString;
            Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color  :=  color;

            Hoja.Cells.Item[fila, 8]  :=  Q2.FieldByName('rut').AsString;
            Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color  :=  color;

            Hoja.Cells.Item[fila, 9]  :=  Q2.FieldByName('nomcliente').AsString;
            Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color  :=  color;

            Hoja.Cells.Item[fila, 10]  :=  Format('%12.2f', [TotalCuenta]);
            Hoja.Range['J'+inttostr(fila),'J'+inttostr(fila)].Interior.Color  :=  color;

            Hoja.Cells.Item[fila, 11]  :=  Format('%12.2f', [Q2.FieldByName('efectivo').AsFloat]);
            Hoja.Range['K'+inttostr(fila),'K'+inttostr(fila)].Interior.Color  :=  color;

            Hoja.Cells.Item[fila, 12]  :=  Format('%12.2f', [Q2.FieldByName('cheque').AsFloat]);
            Hoja.Range['L'+inttostr(fila),'L'+inttostr(fila)].Interior.Color  :=  color;

            Hoja.Cells.Item[fila, 13]  :=  Format('%12.2f', [Q2.FieldByName('debito').AsFloat]);
            Hoja.Range['M'+inttostr(fila),'M'+inttostr(fila)].Interior.Color  :=  color;

            Hoja.Cells.Item[fila, 14]  :=  Format('%12.2f', [Q2.FieldByName('credito').AsFloat]);
            Hoja.Range['N'+inttostr(fila),'N'+inttostr(fila)].Interior.Color  :=  color;

            Hoja.Cells.Item[fila, 15]  :=  Format('%12.2f', [Q2.FieldByName('descto_planilla').AsFloat]);
            Hoja.Range['O'+inttostr(fila),'O'+inttostr(fila)].Interior.Color  :=  color;

            Hoja.Cells.Item[fila, 16]  :=  Format('%12.2f', [Q2.FieldByName('cargo_habitacion').AsFloat]);
            Hoja.Range['P'+inttostr(fila),'P'+inttostr(fila)].Interior.Color  :=  color;

            Hoja.Cells.Item[fila, 17]  :=  Format('%12.2f', [Q2.FieldByName('rancho').AsFloat]);
            Hoja.Range['Q'+inttostr(fila),'Q'+inttostr(fila)].Interior.Color  :=  color;

            Hoja.Cells.Item[fila, 18]  :=  Format('%12.2f', [Q2.FieldByName('por_facturar').AsFloat]);
            Hoja.Range['R'+inttostr(fila),'R'+inttostr(fila)].Interior.Color  :=  color;

            Hoja.Cells.Item[fila, 19]  :=  Format('%12.2f', [Q2.FieldByName('transferencia').AsFloat]);
            Hoja.Range['S'+inttostr(fila),'S'+inttostr(fila)].Interior.Color  :=  color;

            if Q2.FieldByName('cuenta_prorrateada').AsInteger = 1 then begin

               Hoja.Cells.Item[fila, 20]  :=  'SI';
               Hoja.Range['T'+inttostr(fila),'T'+inttostr(fila)].Interior.Color  :=  color;
               Hoja.Range['T'+inttostr(fila),'T'+inttostr(fila)].HorizontalAlignment  :=  xlCenter;

            end
            else begin

               Hoja.Cells.Item[fila, 20]  :=  'NO';
               Hoja.Range['T'+inttostr(fila),'T'+inttostr(fila)].Interior.Color  :=  color;
               Hoja.Range['T'+inttostr(fila),'T'+inttostr(fila)].HorizontalAlignment  :=  xlCenter;

            end;

            Q2.Next;

            Fila := Fila+1;

         end;

         Hoja.Cells.Item[fila, 1]  := 'TOTALES';
         Hoja.Cells.Item[fila, 10] := Format('%12.2f', [TotalVta]);
         Hoja.Cells.Item[fila, 11] := Format('%12.2f', [TotalEfectivo]);
         Hoja.Cells.Item[fila, 12] := Format('%12.2f', [TotalCheque]);
         Hoja.Cells.Item[fila, 13] := Format('%12.2f', [TotalDebito]);
         Hoja.Cells.Item[fila, 14] := Format('%12.2f', [TotalCredito]);
         Hoja.Cells.Item[fila, 15] := Format('%12.2f', [TotalDesctoPlanilla]);
         Hoja.Cells.Item[fila, 16] := Format('%12.2f', [TotalCargoHabitacion]);
         Hoja.Cells.Item[fila, 17] := Format('%12.2f', [TotalRancho]);
         Hoja.Cells.Item[fila, 18] := Format('%12.2f', [TotalPorFacturar]);
         Hoja.Cells.Item[fila, 19] := Format('%12.2f', [TotalTransferencia]);

         Excel2.ActiveWorkbook.SaveAs( DestinoFile,
                                       EmptyParam,
                                       EmptyParam,
                                       EmptyParam,
                                       EmptyParam,
                                       EmptyParam,
                                       xlNoChange,
                                       EmptyParam,
                                       EmptyParam,
                                       EmptyParam,
                                       EmptyParam,
                                       EmptyParam,
                                       0);

         Excel2.Quit;
         Excel2.Disconnect;

         ShowMessage('Archivo generado.');

      end;

   end;

end;

procedure TFrmFiltroResumenMesa.Button2Click(Sender: TObject);
begin

   Close;

end;

procedure TFrmFiltroResumenMesa.chk_tipoClick(Sender: TObject);
begin

  if   chk_tipo.Checked
  then cb_tipomesa.Enabled := True
  else cb_tipomesa.Enabled := False;

end;

procedure TFrmFiltroResumenMesa.chk_turnoClick(Sender: TObject);
begin

   if   chk_turno.Checked
   then cbx_turno.Enabled := True
   else cbx_turno.Enabled := False;

end;

procedure TFrmFiltroResumenMesa.FormCreate(Sender: TObject);
begin

   Desde.date := date();
   Hasta.date := date();

end;

procedure TFrmFiltroResumenMesa.hastaExit(Sender: TObject);
Var

   fecha1,fecha2:string;

   dia1,dia2:TDateTime;

begin

   inherited;

   FormatSettings.DateSeparator := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   Fecha1 := DateToStr(desde.DateTime);
   Fecha2 := DateToStr(hasta.DateTime);
   dia1 := EncodeDate(strtoint(copy(Fecha1,1,4)),
                                    strtoint(copy(Fecha1,6,2)),
                                    strtoint(copy(Fecha1,9,2)));
   dia2 := EncodeDate(strtoint(copy(Fecha2,1,4)),
                                    strtoint(copy(Fecha2,6,2)),
                                    strtoint(copy(Fecha2,9,2)));

   if   dia2<dia1
   then begin

      Showmessage('La fecha "hasta" no puede ser menor que la fecha "desde"');
      hasta.SetFocus;

   end;

end;

procedure TFrmFiltroResumenMesa.txt_desdeKeyPress(Sender: TObject;
  var Key: Char);
begin

   if   not (key in ['0'..'9',chr(8)])
   then key := chr(0);

end;

procedure TFrmFiltroResumenMesa.txt_hastaKeyPress(Sender: TObject;
  var Key: Char);
begin

   if   not (key in ['0'..'9',chr(8)])
   then key := chr(0);

end;

end.
