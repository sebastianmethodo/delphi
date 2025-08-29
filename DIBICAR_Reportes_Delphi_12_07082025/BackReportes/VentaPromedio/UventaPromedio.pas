unit UventaPromedio;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Db, ComCtrls, ExtCtrls, ComObj, QuickRpt;

type
  TfrmVentaPromedio = class(TForm)
    btnProcesa: TButton;
    GroupBox1: TGroupBox;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    Label1: TLabel;
    Label2: TLabel;
    Button1: TButton;
    RadioGroup1: TRadioGroup;
    rb_con: TRadioButton;
    rb_sin: TRadioButton;
    chkExcel: TCheckBox;
    procedure btnProcesaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure chkExcelClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmVentaPromedio: TfrmVentaPromedio;

implementation

uses Ureporteventapromedio, shared, DmBD, UFrmFirma;

{$R *.DFM}

procedure TfrmVentaPromedio.btnProcesaClick(Sender: TObject);
const
  xlCellTypeLastCell = $0000000B;

var salir:boolean;
    fecha:Tdate;
    s, filt_mesas, linea,dir:string;
    mIVA:real;
    XLApp: OLEVariant;
    fila:integer;
    suma_venta1:real;
    suma_venta2:real;
    suma_venta3:real;

    suma_trans1:real;
    suma_trans2:real;
    suma_trans3:real;

    cant_transaccion1,cant_transaccion2,cant_transaccion3:real;

begin
    SetFormats;

  If desde.date > hasta.date then begin
    showmessage('Rango inválido.');
    exit;
  end;

  if rb_sin.checked then
    mIVA:=gIVA
  else
    mIVA:=0;

  ModuloBD.Q1.sql.clear;
  ModuloBD.Q1.sql.add('delete from rptventapromedio');
  ModuloBD.Q1.ExecSQL;

  fecha := desde.DateTime;
  salir:=false;

  If (fecha > hasta.DateTime) then
    salir:=true;

  while not salir do begin
    ModuloBD.Q1.sql.clear;
    ModuloBD.Q1.sql.add('insert into rptventapromedio (fecha) values ('''+DateToStr(fecha)+''')');
    ModuloBD.Q1.ExecSQL;

    fecha:=fecha+1;
    If (fecha > hasta.DateTime) then
      salir:=true;
  end;

  filt_mesas:=''; // ids de mesas que estan en credito_cliente
  s:='select distinct(id_mesa) as id_mesa from credito_cliente where fecha between '''+DateToStr(desde.datetime)+''' and '''+DateToStr(hasta.datetime)+'''';
  ModuloBD.Q1.sql.clear;
  ModuloBD.Q1.sql.add(s);
  ModuloBD.Q1.open;

  while not ModuloBD.Q1.eof do begin
    filt_mesas:=filt_mesas + ','+ModuloBD.Q1.fieldbyname('id_mesa').asstring;
    ModuloBD.Q1.next;
  end;

  //--------------- VENTAS QUE NO SON DELIVERY NI CREDITO -------------
  s:=' select'
    +'  fecha as Fecha,'
    +'  round(sum(consumo + descuento)/'+Format('%4.2f',[((mIVA/100)+1)])+',0) as ''Venta Neta'','
    +'  count(id_mesa) as ''Nº Mesas'''
    +' from'
    +'  mesahist'
    +' where'
    +'  fecha between '''+DateToStr(desde.datetime)+''' and '''+DateToStr(hasta.datetime)+''' and'
    +'  consumo > 0 and'
    +'  numero <> 99999 and'
    +'  id_mesa not in (0'+filt_mesas+')'
    +' group by'
    +'  Fecha';
  ModuloBD.Q1.sql.clear;
  ModuloBD.Q1.sql.add(s);
  ModuloBD.Q1.open;

  while not ModuloBD.Q1.eof do begin
    s:=' update rptventapromedio set '
      +' venta1='''+ModuloBD.Q1.fieldbyname('Venta Neta').asstring+''','
      +' transac1='''+ModuloBD.Q1.fieldbyname('Nº Mesas').asstring+''','
      +' promedio1='''+Format('%8.0f',[ModuloBD.Q1.fieldbyname('Venta Neta').asfloat/ModuloBD.Q1.fieldbyname('Nº Mesas').asfloat])+''''
      +' where fecha = '''+ModuloBD.Q1.fieldbyname('Fecha').asstring+'''';
    ModuloBD.Q2.sql.clear;
    ModuloBD.Q2.sql.add(s);
    ModuloBD.Q2.execsql;

    ModuloBD.Q1.next;
  end;


  //--------------- VENTAS DELIVERY  -------------
  s:=' select'
    +'  fecha as Fecha,'
    +'  round(sum(consumo + descuento)/'+Format('%4.2f',[((mIVA/100)+1)])+',0) as ''Venta Neta'','
    +'  count(id_mesa) as ''Nº Mesas'''
    +' from'
    +'  mesahist'
    +' where'
    +'  fecha between '''+DateToStr(desde.datetime)+''' and '''+DateToStr(hasta.datetime)+''' and'
    +'  consumo > 0 and'
    +'  numero = 99999 and'
    +'  id_mesa not in (0'+filt_mesas+')'
    +' group by'
    +'  Fecha';
  ModuloBD.Q1.sql.clear;
  ModuloBD.Q1.sql.add(s);
  ModuloBD.Q1.open;

  while not ModuloBD.Q1.eof do begin
    s:=' update rptventapromedio set '
      +' venta2='''+ModuloBD.Q1.fieldbyname('Venta Neta').asstring+''','
      +' transac2='''+ModuloBD.Q1.fieldbyname('Nº Mesas').asstring+''','
      +' promedio2='''+Format('%8.0f',[ModuloBD.Q1.fieldbyname('Venta Neta').asfloat/ModuloBD.Q1.fieldbyname('Nº Mesas').asfloat])+''''
      +' where fecha = '''+ModuloBD.Q1.fieldbyname('Fecha').asstring+'''';
    ModuloBD.Q2.sql.clear;
    ModuloBD.Q2.sql.add(s);
    ModuloBD.Q2.execsql;

    ModuloBD.Q1.next;
  end;

  //--------------- VENTAS CREDITO  -------------
  s:=' select'
    +'  fecha as Fecha,'
    +'  round(sum(consumo + descuento)/'+Format('%4.2f',[((mIVA/100)+1)])+',0) as ''Venta Neta'','
    +'  count(id_mesa) as ''Nº Mesas'''
    +' from'
    +'  mesahist'
    +' where'
    +'  fecha between '''+DateToStr(desde.datetime)+''' and '''+DateToStr(hasta.datetime)+''' and'
    +'  consumo > 0 and'
    +'  numero <> 99999 and'
    +'  id_mesa in (0'+filt_mesas+')'
    +' group by'
    +'  Fecha';
  ModuloBD.Q1.sql.clear;
  ModuloBD.Q1.sql.add(s);
  ModuloBD.Q1.open;

  while not ModuloBD.Q1.eof do begin
    s:=' update rptventapromedio set '
      +' venta3='''+ModuloBD.Q1.fieldbyname('Venta Neta').asstring+''','
      +' transac3='''+ModuloBD.Q1.fieldbyname('Nº Mesas').asstring+''','
      +' promedio3='''+Format('%8.0f',[ModuloBD.Q1.fieldbyname('Venta Neta').asfloat/ModuloBD.Q1.fieldbyname('Nº Mesas').asfloat])+''''
      +' where fecha = '''+ModuloBD.Q1.fieldbyname('Fecha').asstring+'''';
    ModuloBD.Q2.sql.clear;
    ModuloBD.Q2.sql.add(s);
    ModuloBD.Q2.execsql;

    ModuloBD.Q1.next;
  end;

  {
     updateo los valores en NULL
     02/12/2020
     by A.N.
  }
  s:='update rptventapromedio set venta1=0 where venta1 is NULL';
  PQueryADO(ModuloBD.Q3,s,'e','');

  s:='update rptventapromedio set transac1=0 where transac1 is NULL';
  PQueryADO(ModuloBD.Q3,s,'e','');

  s:='update rptventapromedio set promedio1=0 where promedio1 is NULL';
  PQueryADO(ModuloBD.Q3,s,'e','');

  s:='update rptventapromedio set venta2=0 where venta2 is NULL';
  PQueryADO(ModuloBD.Q3,s,'e','');

  s:='update rptventapromedio set transac2=0 where transac2 is NULL';
  PQueryADO(ModuloBD.Q3,s,'e','');

  s:='update rptventapromedio set promedio2=0 where promedio2 is NULL';
  PQueryADO(ModuloBD.Q3,s,'e','');

  s:='update rptventapromedio set venta3=0 where venta3 is NULL';
  PQueryADO(ModuloBD.Q3,s,'e','');

  s:='update rptventapromedio set transac3=0 where transac3 is NULL';
  PQueryADO(ModuloBD.Q3,s,'e','');

  s:='update rptventapromedio set promedio3=0 where promedio3 is NULL';
  PQueryADO(ModuloBD.Q3,s,'e','');


  // ordeno el formato de fecha al generar la vista en reporte o excel.
  FormatSettings.ShortDateFormat:='dd-mm-YYYY';
  If chkExcel.Checked then begin
    XLApp := CreateOleObject('Excel.Application');
    try
      s:='SELECT FECHA, VENTA1, TRANSAC1, PROMEDIO1, VENTA2, TRANSAC2, PROMEDIO2, VENTA3, TRANSAC3, PROMEDIO3 FROM rptventapromedio';
      ModuloBD.Q1.sql.clear;
      ModuloBD.Q1.sql.add(s);
      ModuloBD.Q1.open;
       dir:='VentaPromedio.xls';
       XLApp.Visible := False;
       XLApp.Workbooks.Open(ExtractFilePath(ParamStr(0))+dir);

      XLApp.Cells.Item[1, 1] := 'REPORTE DE VENTA PROMEDIO';
      XLApp.Cells.Item[2, 1] := 'Desde: '+ DateToStr(desde.date);
      XLApp.Cells.Item[3, 1] := 'Hasta: '+ DateToStr(hasta.date);

      XLApp.Cells.Item[5, 3] := 'LOCAL';
      XLApp.Cells.Item[6, 3] := 'Venta';
      XLApp.Cells.Item[6, 4] := 'Transac.';
      XLApp.Cells.Item[6, 5] := 'Promedio';

      XLApp.Cells.Item[5, 7] := 'DELIVERY';
      XLApp.Cells.Item[6, 7] := 'Venta';
      XLApp.Cells.Item[6, 8] := 'Transac.';
      XLApp.Cells.Item[6, 9] := 'Promedio';

      XLApp.Cells.Item[5, 11] := 'CREDITO / CONVENIO';
      XLApp.Cells.Item[6, 11] := 'Venta';
      XLApp.Cells.Item[6, 12] := 'Transac.';
      XLApp.Cells.Item[6, 13] := 'Promedio';

      XLApp.Cells.Item[6, 15] := 'SUBTOTAL';

      linea := '----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------';
      linea := linea + '--------------------------------------------------------------------';
      XLApp.Cells.Item[7, 1] := linea;

      suma_venta1:=0;
      suma_venta2:=0;
      suma_venta3:=0;

      suma_trans1:=0;
      suma_trans2:=0;
      suma_trans3:=0;

      
      fila:=8;
      while not ModuloBD.Q1.eof do begin
        XLApp.Cells.Item[fila, 1] := ModuloBD.Q1.FieldByName('fecha').asdatetime;

        XLApp.Cells.Item[fila, 3] := ModuloBD.Q1.FieldByName('venta1').asinteger;
        XLApp.Cells.Item[fila, 4] := ModuloBD.Q1.FieldByName('transac1').asinteger;
        XLApp.Cells.Item[fila, 5] := ModuloBD.Q1.FieldByName('promedio1').asinteger;
        suma_venta1:=suma_venta1 + ModuloBD.Q1.FieldByName('venta1').asinteger;
        suma_trans1:=suma_trans1 + ModuloBD.Q1.FieldByName('promedio1').asinteger;
        cant_transaccion1:=cant_transaccion1+ModuloBD.Q1.FieldByName('transac1').asinteger;

        XLApp.Cells.Item[fila, 7] := ModuloBD.Q1.FieldByName('venta2').asinteger;
        XLApp.Cells.Item[fila, 8] := ModuloBD.Q1.FieldByName('transac2').asinteger;
        XLApp.Cells.Item[fila, 9] := ModuloBD.Q1.FieldByName('promedio2').asinteger;
        suma_venta2:=suma_venta2 + ModuloBD.Q1.FieldByName('venta2').asinteger;
        suma_trans2:=suma_trans2 + ModuloBD.Q1.FieldByName('promedio2').asinteger;
        cant_transaccion2:=cant_transaccion2+ModuloBD.Q1.FieldByName('transac2').asinteger;

        XLApp.Cells.Item[fila, 11] := ModuloBD.Q1.FieldByName('venta3').asinteger;
        XLApp.Cells.Item[fila, 12] := ModuloBD.Q1.FieldByName('transac3').asinteger;
        XLApp.Cells.Item[fila, 13] := ModuloBD.Q1.FieldByName('promedio3').asinteger;
        suma_venta3:=suma_venta3 + ModuloBD.Q1.FieldByName('venta3').asinteger;
        suma_trans3:=suma_trans3 + ModuloBD.Q1.FieldByName('promedio3').asinteger;
        cant_transaccion3:=cant_transaccion3+ModuloBD.Q1.FieldByName('transac3').asinteger;

        XLApp.Cells.Item[fila, 15] := ModuloBD.Q1.FieldByName('venta1').asinteger + ModuloBD.Q1.FieldByName('venta2').asinteger + ModuloBD.Q1.FieldByName('venta3').asinteger;

        inc(fila);
        ModuloBD.Q1.next;
      end;


      XLApp.Cells.Item[fila, 1] := linea;
      inc(fila);
      XLApp.Cells.Item[fila, 2] := 'TOTAL';
      XLApp.Cells.Item[fila, 3] := suma_venta1;
      XLApp.Cells.Item[fila, 4] := cant_transaccion1;
      XLApp.Cells.Item[fila, 5] := suma_trans1;
      XLApp.Cells.Item[fila, 7] := cant_transaccion2;
      XLApp.Cells.Item[fila, 8] := suma_venta2;
      XLApp.Cells.Item[fila, 9] := suma_trans2;
      XLApp.Cells.Item[fila, 11] := suma_venta3;
      XLApp.Cells.Item[fila, 12] := cant_transaccion3;
      XLApp.Cells.Item[fila, 13] := suma_trans3;
      XLApp.Cells.Item[fila, 15] := suma_venta1 + suma_venta2 + suma_venta3;

      inc(fila);
      XLApp.Cells.Item[fila, 1] := '  ';
      inc(fila);
      XLApp.Cells.Item[fila, 1] := '  ';

    finally
      XLApp.Visible := True;
    end;
  end
  else begin

    s:='SELECT FECHA, VENTA1, TRANSAC1, PROMEDIO1, VENTA2, TRANSAC2, PROMEDIO2, VENTA3, TRANSAC3, PROMEDIO3 FROM rptventapromedio';
    frmReporteventapromedio.Q1.sql.clear;
    frmReporteventapromedio.Q1.sql.add(s);
    frmReporteventapromedio.Q1.open;
    frmReporteventapromedio.desde.Caption:=DateToStr(desde.date);
    frmReporteventapromedio.hasta.Caption:=DateToStr(hasta.date);
    frmReporteventapromedio.RPT.Preview;
  end;

end;

procedure TfrmVentaPromedio.FormShow(Sender: TObject);
begin
  desde.date:=date-1;
  hasta.date:=date-1;
end;

procedure TfrmVentaPromedio.Button1Click(Sender: TObject);
begin
  close;
end;

procedure TfrmVentaPromedio.chkExcelClick(Sender: TObject);
var
dir:String;

begin
      dir:='VentaPromedio.xls';
      if not fileExists(dir) then
          begin
            FileCreate(ExtractFilePath(ParamStr(0))+dir);
            ShowMessage('Existe un error favor, Reincie el modulo');
          end;

end;

end.
