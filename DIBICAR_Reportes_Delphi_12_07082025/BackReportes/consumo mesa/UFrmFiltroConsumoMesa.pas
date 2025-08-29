unit UFrmFiltroConsumoMesa;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Db, DBCtrls, ComCtrls, Grids, DBGrids,Ufrmrptconsumomesa,
  shared,decgral,variants, Data.Win.ADODB, QuickRpt;

type
  TFrmFiltroConsumoMesa = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Panel4: TPanel;
    Label4: TLabel;
    CheckBox4: TCheckBox;
    Label5: TLabel;
    pBAR: TProgressBar;
    Panel1: TPanel;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    fecha: TDateTimePicker;
    CBNCuenta: TCheckBox;
    ENCuenta: TEdit;
    cbFecha: TCheckBox;
    ndoc: TEdit;
    fechafin: TDateTimePicker;
    Label1: TLabel;
    DSdocto: TDataSource;
    chk_Operador: TCheckBox;
    DSope: TDataSource;
    cbx_ope: TDBLookupComboBox;
    chk_turno: TCheckBox;
    cbx_turno: TComboBox;
    Qdocto: TADOQuery;
    Qope: TADOQuery;
    chk_folio: TCheckBox;
    Txt_NumFolio: TEdit;
    cbDocto: TDBLookupComboBox;
    procedure Button2Click(Sender: TObject);
    procedure CheckBox4Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure fechafinExit(Sender: TObject);
    procedure ENCuentaKeyPress(Sender: TObject; var Key: Char);
    procedure ndocKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_NumFolioKeyPress(Sender: TObject; var Key: Char);
    procedure chk_folioClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroConsumoMesa: TFrmFiltroConsumoMesa;


implementation

uses DmBD, UFrmFirma;

{$R *.DFM}

procedure TFrmFiltroConsumoMesa.Button2Click(Sender: TObject);
begin
close;
end;

procedure TFrmFiltroConsumoMesa.chk_folioClick(Sender: TObject);
begin
   if chk_folio.Checked then
     Txt_NUmFolio.Enabled:=True
   else
     Txt_NumFolio.Enabled:=False;

end;

procedure TFrmFiltroConsumoMesa.CheckBox4Click(Sender: TObject);
begin
if CheckBox4.Checked then
   CBDOCTO.Enabled:=true
else
begin
   CBDOCTO.Enabled:=false;
   ModuloBD.SS_Query2.close;
   ModuloBD.SS_Query2.sql.clear;
   ModuloBD.SS_Query2.sql.add('select  distinct(numero) as nmesa,tipo_docto,id_mesa, fecha,ndoc'
    +' from mesahist'
    +' where fecha>='''+ fechabd(fecha.date)+''' and fecha<='''+fechabd(fechafin.date)+'''');
    ModuloBD.SS_Query2.open;

end;
end;

procedure TFrmFiltroConsumoMesa.ENCuentaKeyPress(Sender: TObject;
  var Key: Char);
begin
  If not (key in ['0'..'9',chr(8),chr(13)]) then
    key:=chr(0);
end;

procedure TFrmFiltroConsumoMesa.fechafinExit(Sender: TObject);
Var
   fecha1,fecha2:string;
   dia1,dia2:TDateTime;
begin
   FormatSettings.DateSeparator := '-';
   FormatSettings.ShortDateFormat:='yyyy-mm-dd';

   Fecha1:=DateToStr(fecha.DateTime);
   Fecha2:=DateToStr(fechafin.DateTime);
   dia1:=EncodeDate(strtoint(copy(Fecha1,1,4)),
                                    strtoint(copy(Fecha1,6,2)),
                                    strtoint(copy(Fecha1,9,2)));
   dia2:=EncodeDate(strtoint(copy(Fecha2,1,4)),
                                    strtoint(copy(Fecha2,6,2)),
                                    strtoint(copy(Fecha2,9,2)));

   if dia2<dia1 then begin
       Showmessage('La fecha "hasta" no puede ser menor que la fecha "desde"');
       fechafin.SetFocus;
   end;
end;

procedure TFrmFiltroConsumoMesa.FormActivate(Sender: TObject);
begin
    FormatSettings.ShortDateFormat:='dd/mm/yyyy';
    ModuloBD.SS_Query2.close;
    ModuloBD.SS_Query2.sql.clear;
    ModuloBD.SS_Query2.sql.add('select  distinct(numero) as nmesa,tipo_docto,id_mesa, fecha,ndoc'
                      +' from mesahist'
                      +' where fecha>='''+ fechabd(fecha.date)+''' and fecha<='''+fechabd(fechafin.date)+'''');
    ModuloBD.SS_Query2.open;
end;

procedure TFrmFiltroConsumoMesa.Button1Click(Sender: TObject);
var
  code,id:integer;
  vVenta,vMesa,votrans,vtfpago,vfpago,S,aux,sql,sfecha,
  idmesa,sId_mesa,total,creador,sOperador, filtro_turno:string;
  NombreFuncionario,TipoDocto:string;
  FiltroNumFolio:string;
begin
  if radiobutton2.Checked then
    if Not(cbFecha.Checked) and Not(CBNCuenta.Checked) and Not(CheckBox4.Checked) and
       Not(chk_Operador.Checked) and Not(chk_turno.Checked) and Not(chk_folio.Checked) then begin
           ShowMessage('Debe seleccionar al menos un filtro');
           Exit;
    end;

  if (CBNCuenta.Checked) then
    if (Trim(ENCuenta.text)='') then begin
        ShowMessage('Debe ingresar el número de cuenta');
        Exit;
    end;

  sfecha:='';
  sid_mesa:='';

  sOperador:='';

  If (chk_turno.Checked) and (radiobutton2.Checked) then
    filtro_turno:=' AND m.id_turno='+inttostr(cbx_turno.itemindex + 1) + ' '
  else
    filtro_turno:='';

  FiltroNUmFolio:='';
  if chk_folio.Checked then begin
    if Trim(Txt_NumFolio.Text) = '' then begin
        ShowMessage('Debe ingresar el número de folio.');
        Exit;
    end;

    FiltroNumFolio:=' and m.numero_folio='+Txt_NumFolio.Text;
  end;


  If chk_Operador.Checked then
    sOperador:=' AND m.creador='+IntToStr(cbx_Ope.keyvalue)+' ';

  if (cbFecha.checked) then
    sfecha:='and v.fecha>='''+fechaBD(fecha.date)+''' and v.fecha<='''+fechaBD(fechafin.date)+'''';
    if (RadioButton2.Checked) then begin
      vMesa:=' MesaHist ';
      vVenta:=' VentaHist ';
      vtFpago:=' Fpago_mesahist ' ;
      sql:='select v.id_producto,v.cantidad,v.desc_prod,v.preciounit,o.nombre,v.fecha,m.numero,m.invitados,m.id_mesa,m.creador,m.consumo, '
             +'convert(varchar,m.abierta,8) as [abierta], convert(varchar,m.cerrada,8) as [cerrada], m.tipo_docto, m.numero_folio, '
             +'m.ndoc,convert(varchar,v.hora,8) as [hora], m.id_funcionario '
             +'from '+vMesa+' m, '+vVenta+' v, operador o '
             +'where m.id_mesa=v.id_mesa and o.id_operador=m.creador '
             +sfecha+ ' ' + sOperador+' '+ filtro_turno+ ' '
             +FiltroNumFolio;
    end
    else begin
      vMesa:=' Mesa ';
      vVenta:=' Pedido ';
      vtFpago:=' Fpago_mesa ';
      sfecha:='';
      sql:='select v.id_producto,v.cantidad,p.descripcion,v.preciounit,o.nombre,m.numero,m.invitados,m.id_mesa,m.creador,m.consumo,'
             +'convert(varchar,m.abierta,8) as [abierta], convert(varchar,m.cerrada,8) as [cerrada], m.tipo_docto, getdate() as fecha, m.numero_folio, '
             +'m.ndoc,convert(varchar,v.hora,8) as [hora], m.id_funcionario '
             +'from '+vMesa+' m, '+vVenta+' v, operador o, producto p '
             +'where m.cerrada is not null and p.id_producto=v.id_producto and '
             +' m.id_mesa=v.id_mesa and o.id_operador=m.creador ' +sfecha + ' ' +sOperador+' '+ filtro_turno+ ' '
             +FiltroNumFolio;
    end;

    if (ndoc.Text='') and (CheckBox4.Checked) then begin
      showmessage('Debe seleccionar Nro de Docto.');
      ndoc.SetFocus;
      exit;
    end
    else begin
      ModuloBD.SS_Query1.sql.Clear;
      FormatSettings.ShortDateFormat:='mm/dd/yyyy';
      aux:='';
      if (CheckBox4.Checked) then aux:='and m.tipo_docto='''+CBDOCTO.Text+''' and ndoc='''+ndoc.text+''' ';
      if (CBNCuenta.Checked) then aux:='and m.id_mesa='+ENCuenta.text+' ';

      ModuloBD.SS_Query1.sql.add(sql+aux+'order by m.id_mesa');
      s:=ModuloBD.SS_Query1.SQL.Text;
      ModuloBD.SS_Query1.open;

      if (ModuloBD.SS_Query1.Eof) then begin
        showmessage('NO HAY REGISTROS PARA EL CRITERIO SELECCIONADO');
        exit;
      end;

      s:='delete from tmpconsumoMesa';
      PQueryADO(ModuloBD.qSS1,S,'e','Consumo Hist: limpia temporal');

      ModuloBD.SS_Query1.First;
      while not ModuloBD.SS_Query1.Eof do begin
        Pbar.stepit;
        idmesa:=ModuloBD.SS_Query1.fieldbyname('id_mesa').asString;
        creador:=ModuloBD.SS_Query1.fieldbyname('creador').asString;
        total:=ModuloBD.SS_Query1.fieldbyname('consumo').asString;
        s:='select nombre from funcionario where id_funcionario='''+ModuloBD.SS_Query1.fieldbyname('id_funcionario').asString+'''';
        PQueryADO(ModuloBD.qSS2,s,'o','');
        NombreFuncionario:=ModuloBD.qSS2.FieldByName('nombre').AsString;

        //consumo
        while (idmesa=ModuloBD.SS_Query1.fieldbyname('id_mesa').asString) and (not ModuloBD.SS_Query1.Eof) do begin
          Pbar.stepit;
          if ModuloBD.SS_Query1.fieldbyname('tipo_docto').asString = 'S/D' then
             TipoDocto:='BOLETA'
          else
             TipoDocto:=ModuloBD.SS_Query1.fieldbyname('tipo_docto').asString;


          if (RadioButton2.Checked) then
            s:='insert into tmpConsumoMesa (codigo,cant,descripcion,'
                 +' preciounit,PrecioTotal,Operador,Fecha,Nmesa,Invitados,Id_mesa,'
                 +' Apertura,Cierre,Tipo_docto,n_docto,hora_envio,nombre_funcionario) values ('''
                 +ModuloBD.SS_Query1.fieldbyname('id_producto').asString+''','''
                 +ModuloBD.SS_Query1.fieldbyname('cantidad').asString+''','''
                 +ModuloBD.SS_Query1.fieldbyname('desc_prod').asString+''','
                 +ModuloBD.SS_Query1.fieldbyname('preciounit').asString+','
                 +n2bd(ModuloBD.SS_Query1.fieldbyname('cantidad').asFloat*ModuloBD.SS_Query1.fieldbyname('preciounit').asfloat)+','''
                 +ModuloBD.SS_Query1.fieldbyname('nombre').asString+''','''
                 +fechabd(ModuloBD.SS_Query1.fieldbyname('fecha').asDatetime)+''','
                 +ModuloBD.SS_Query1.fieldbyname('numero').asString+','
                 +ModuloBD.SS_Query1.fieldbyname('invitados').asString+','
                 +ModuloBD.SS_Query1.fieldbyname('id_mesa').asString+','''
                 +ModuloBD.SS_Query1.fieldbyname('abierta').asString+''','''
                 +ModuloBD.SS_Query1.fieldbyname('cerrada').asString+''','''
                 +TipoDocto+''','''
                 +ModuloBD.SS_Query1.fieldbyname('numero_folio').asString+''','
                 +''''+ModuloBD.SS_Query1.fieldbyname('hora').asString+''','
                 +''''+NombreFuncionario+''')'
          else
             s:='insert into tmpConsumoMesa (codigo,cant,descripcion,'
                  +' preciounit,PrecioTotal,Operador,Fecha,Nmesa,Invitados,Id_mesa,'
                  +' Apertura,Cierre,Tipo_docto,n_docto,hora_envio,nombre_funcionario) values ('''
                  +ModuloBD.SS_Query1.fieldbyname('id_producto').asString+''','''
                  +ModuloBD.SS_Query1.fieldbyname('cantidad').asString+''','''
                  +ModuloBD.SS_Query1.fieldbyname('descripcion').asString+''','
                  +ModuloBD.SS_Query1.fieldbyname('preciounit').asString+','
                  +n2bd(ModuloBD.SS_Query1.fieldbyname('cantidad').asFloat*ModuloBD.SS_Query1.fieldbyname('preciounit').asfloat)+','''
                  +ModuloBD.SS_Query1.fieldbyname('nombre').asString+''','''
                  +fechaBD(date)+''','
                  +ModuloBD.SS_Query1.fieldbyname('numero').asString+','
                  +ModuloBD.SS_Query1.fieldbyname('invitados').asString+','
                  +ModuloBD.SS_Query1.fieldbyname('id_mesa').asString+','''
                  +ModuloBD.SS_Query1.fieldbyname('abierta').asString+''','''
                  +ModuloBD.SS_Query1.fieldbyname('cerrada').asString+''','''
                  +TipoDocto+''','''
                  +ModuloBD.SS_Query1.fieldbyname('numero_folio').asString+''','
                  +''''+ModuloBD.SS_Query1.fieldbyname('hora').asString+''','
                  +''''+NombreFuncionario+''')';

          PQueryADO(ModuloBD.qSS1,S,'e','Consumo Hist: limpia temporal');
          ModuloBD.SS_Query1.next;
        end;

          // ingreso total
        s:='insert into TmpConsumoMesa (descripcion,PrecioTotal,id_mesa) values ('
            +'''TOTAL'''+','
            +TOTAL+','
            +IDMESA+')';
        PQueryADO(ModuloBD.qSS1,S,'e','Consumo Hist: limpia temporal');
        vfpago:=' where id_mesa='+idmesa;;
        if (cbfecha.checked) then vfpago:=vfpago+' and fecha>='''+fechaBD(fecha.date)+''' and fecha<='''+fechaBD(fechafin.date)+'''';
        if (CBNCuenta.Checked) then vfpago:=' where id_mesa='+ENCuenta.text+' ';

        s:='select * from '+ vtfpago +' '+vfpago;
        PQueryADO(ModuloBD.qSS2,S,'o','Consumo Hist: limpia temporal');


        while not ModuloBD.qSS2.Eof do begin
          Pbar.stepit;
          s:='insert into TmpConsumoMesa (descripcion,PrecioTotal,Id_mesa) values ('''
           + ModuloBD.qSS2.fieldbyname('tipo_pago').asString+''','
           + ModuloBD.qSS2.fieldbyname('Monto').asString+','
           + idmesa+')';
          PQueryADO(ModuloBD.qSS1,S,'e','Consumo Hist: limpia temporal');
          ModuloBD.qSS2.next;
        end;
      end;
    end;

  s:='select codigo,id_operador,mes_id_mesa,cant,descripcion,preciounit,preciototal,id_mesa,invitados,operador,fecha,'
        +'nmesa,convert(varchar,apertura,8) as [apertura],convert(varchar,cierre,8) as [cierre],tipo_docto,n_docto,'
        +'convert(varchar,hora_envio,8) as [hora_envio], nombre_funcionario from tmpconsumomesa';
  FrmRptConsumoMesa.Q1.Close;
  FrmRptConsumoMesa.Q1.SQL.Clear;
  FrmRptConsumoMesa.Q1.SQL.Add(s);
  FrmRptConsumoMesa.Q1.Open;

  if USA_HR_ENVIO then begin
    FrmRptConsumoMesa.qrl_hrenvio.Font.Color:=clBlack;
    FrmRptConsumoMesa.qrt_hrenvio.Font.Color:=clBlack;
  end
  else begin
        FrmRptConsumoMesa.qrl_hrenvio.Font.Color:=clInfoBk;
        FrmRptConsumoMesa.qrt_hrenvio.Font.Color:=clWhite;
  end;

  FrmRptConsumoMesa.QuickRep1.Preview;

//  qrc_consumomesas.Preview;

  pbar.position:=0;
end;


procedure TFrmFiltroConsumoMesa.RadioButton1Click(Sender: TObject);
begin
fecha.enabled:=false;
cbfecha.enabled:=false;
end;

procedure TFrmFiltroConsumoMesa.RadioButton2Click(Sender: TObject);
begin
fecha.enabled:=true;
cbfecha.enabled:=true;

end;

procedure TFrmFiltroConsumoMesa.Txt_NumFolioKeyPress(Sender: TObject;
  var Key: Char);
begin
  If not (key in ['0'..'9',chr(8),chr(13)]) then
    key:=chr(0);
end;

procedure TFrmFiltroConsumoMesa.FormCreate(Sender: TObject);
begin
fecha.Date:=date;
fechafin.Date:=date;

end;

procedure TFrmFiltroConsumoMesa.FormShow(Sender: TObject);
begin
  cbx_turno.ItemIndex:=0;
end;

procedure TFrmFiltroConsumoMesa.ndocKeyPress(Sender: TObject; var Key: Char);
begin
  If not (key in ['0'..'9',chr(8),chr(13)]) then
    key:=chr(0);
end;

end.
