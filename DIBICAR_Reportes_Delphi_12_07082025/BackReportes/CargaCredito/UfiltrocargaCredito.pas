unit UfiltrocargaCredito;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, Db, DBTables, DBCtrls, ExtCtrls;

type
  TfrmFiltroCargaCredito = class(TForm)
    btnProcesar: TButton;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    fechaini: TDateTimePicker;
    fechafin: TDateTimePicker;
    Label2: TLabel;
    GroupBox2: TGroupBox;
    chk_cliente: TCheckBox;
    GroupBox3: TGroupBox;
    chk_centro: TCheckBox;
    GroupBox4: TGroupBox;
    chk_operador: TCheckBox;
    cbx_cliente: TDBLookupComboBox;
    Qcli: TQuery;
    DataSource1: TDataSource;
    cbx_centro: TDBLookupComboBox;
    DataSource2: TDataSource;
    Qcentro: TQuery;
    cbx_operador: TDBLookupComboBox;
    Qoperador: TQuery;
    DataSource3: TDataSource;
    RadioGroup1: TRadioGroup;
    rb_todas: TRadioButton;
    rb_rest: TRadioButton;
    rb_libre: TRadioButton;
    Button1: TButton;
    procedure btnProcesarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure chk_clienteClick(Sender: TObject);
    procedure chk_centroClick(Sender: TObject);
    procedure chk_operadorClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmFiltroCargaCredito: TfrmFiltroCargaCredito;

implementation

uses UcargaCredito;

{$R *.DFM}

procedure TfrmFiltroCargaCredito.btnProcesarClick(Sender: TObject);
var filtro:string;
    estado_variableQ1:String;
begin
  Application.CreateForm(TfrmRptCargaCredito, frmRptCargaCredito);

  frmRptCargaCredito.f_fecha.caption:=datetostr(fechaini.date)+' al '+datetostr(fechafin.date);

  filtro:='';


  if chk_cliente.checked then begin
    if trim(cbx_cliente.text)='' then begin
      showmessage('Seleccione Cliente.');
      cbx_cliente.setfocus;
      exit;
    end;
    frmRptCargaCredito.f_cliente.Caption:=cbx_cliente.text;
    filtro:=filtro + ' and clientes.id_cliente='+inttostr(cbx_cliente.keyvalue);
  end else
    frmRptCargaCredito.f_cliente.Caption:='Todos';

  if chk_centro.checked then begin
    if trim(cbx_centro.text)='' then begin
      showmessage('Seleccione Centro Ingreso.');
      cbx_centro.setfocus;
      exit;
    end;
    frmRptCargaCredito.f_centro.Caption:=cbx_centro.text;
    filtro:=filtro + ' and centro_ingreso.id_centroingreso='+inttostr(cbx_centro.keyvalue);
  end else
    frmRptCargaCredito.f_centro.Caption:='Todos';

  if chk_operador.checked then begin
    if trim(cbx_operador.text)='' then begin
      showmessage('Seleccione Operador.');
      cbx_operador.setfocus;
      exit;
    end;

    frmRptCargaCredito.f_operador.Caption:=cbx_operador.text;
    filtro:=filtro + ' and operador.id_operador='+inttostr(cbx_operador.keyvalue);
  end else
    frmRptCargaCredito.f_operador.Caption:='Todos';

  if rb_todas.checked then begin
    frmRptCargaCredito.f_tipo.Caption:='Todas';
    filtro:=filtro + ' and (`ventahist`.`DESC_PROD` =  "Carga Credito Restringido" OR `ventahist`.`DESC_PROD` =  "Carga Credito Libre") ';
  end else if rb_rest.checked then begin
    frmRptCargaCredito.f_tipo.Caption:='Restringido';
    filtro:=filtro + ' and (`ventahist`.`DESC_PROD` =  "Carga Credito Restringido") ';
  end else begin
    frmRptCargaCredito.f_tipo.Caption:='Libre';
    filtro:=filtro + ' and (`ventahist`.`DESC_PROD` =  "Carga Credito Libre") ';
  end;

  frmRptCargaCredito.q1.sql.clear;
  frmRptCargaCredito.q1.sql.add('SELECT distinct(`mesahist`.`NDOC`) AS `boletas`'
             +' FROM'
             +' `clientes` ,'
             +' `ventahist`'
             +' Inner Join `mesahist` ON `mesahist`.`ID_MESA` = `ventahist`.`ID_MESA` AND `mesahist`.`ID_CLIENTE` = `clientes`.`id_cliente`'
             +' Inner Join `operador` ON `mesahist`.`CREADOR` = `operador`.`ID_OPERADOR`'
             +' Inner Join `centro_ingreso` ON `mesahist`.`ID_CENTROINGRESO` = `centro_ingreso`.`ID_CENTROINGRESO`'
             +' WHERE'
             +' `mesahist`.`FECHA` between  "'+datetostr(fechaini.date)+'" and "'+datetostr(fechafin.date)+'" '
             + filtro);
  estado_variableQ1:=FrmRptCargaCredito.Q1.Text;
  frmRptCargaCredito.q1.open;
  frmRptCargaCredito.n_boletas.Caption:=  inttostr(frmRptCargaCredito.q1.recordcount);

  if frmRptCargaCredito.q1.recordcount < 1 then begin
    showmessage('No se encontraron registros.');
    exit;
  end;

  frmRptCargaCredito.q1.sql.clear;
  frmRptCargaCredito.q1.sql.add('SELECT count(`mesahist`.`FECHA`) AS `n_rest_norest`'
             +' FROM'
             +' `clientes` ,'
             +' `ventahist`'
             +' Inner Join `mesahist` ON `mesahist`.`ID_MESA` = `ventahist`.`ID_MESA` AND `mesahist`.`ID_CLIENTE` = `clientes`.`id_cliente`'
             +' Inner Join `operador` ON `mesahist`.`CREADOR` = `operador`.`ID_OPERADOR`'
             +' Inner Join `centro_ingreso` ON `mesahist`.`ID_CENTROINGRESO` = `centro_ingreso`.`ID_CENTROINGRESO`'
             +' WHERE'
             +' `mesahist`.`FECHA` between  "'+datetostr(fechaini.date)+'" and "'+datetostr(fechafin.date)+'" '
             + filtro);
  estado_variableQ1:=FrmRptCargaCredito.Q1.Text;
  frmRptCargaCredito.q1.open;
  frmRptCargaCredito.n_rest_norest.Caption:=  frmRptCargaCredito.q1.fieldbyname('n_rest_norest').asstring;

  frmRptCargaCredito.q1.sql.clear;
  frmRptCargaCredito.q1.sql.add('SELECT count(`mesahist`.`FECHA`) AS `n_rest`'
             +' FROM'
             +' `clientes` ,'
             +' `ventahist`'
             +' Inner Join `mesahist` ON `mesahist`.`ID_MESA` = `ventahist`.`ID_MESA` AND `mesahist`.`ID_CLIENTE` = `clientes`.`id_cliente`'
             +' Inner Join `operador` ON `mesahist`.`CREADOR` = `operador`.`ID_OPERADOR`'
             +' Inner Join `centro_ingreso` ON `mesahist`.`ID_CENTROINGRESO` = `centro_ingreso`.`ID_CENTROINGRESO`'
             +' WHERE'
             +' `mesahist`.`FECHA` between  "'+datetostr(fechaini.date)+'" and "'+datetostr(fechafin.date)+'" '
             + filtro+ ' and (`ventahist`.`DESC_PROD` =  "Carga Credito Restringido") ');
  estado_variableQ1:=FrmRptCargaCredito.Q1.Text;
  frmRptCargaCredito.q1.open;
  frmRptCargaCredito.n_rest.Caption:=  frmRptCargaCredito.q1.fieldbyname('n_rest').asstring;

  frmRptCargaCredito.q1.sql.clear;
  frmRptCargaCredito.q1.sql.add('SELECT count(`mesahist`.`FECHA`) AS `n_norest`'
             +' FROM'
             +' `clientes` ,'
             +' `ventahist`'
             +' Inner Join `mesahist` ON `mesahist`.`ID_MESA` = `ventahist`.`ID_MESA` AND `mesahist`.`ID_CLIENTE` = `clientes`.`id_cliente`'
             +' Inner Join `operador` ON `mesahist`.`CREADOR` = `operador`.`ID_OPERADOR`'
             +' Inner Join `centro_ingreso` ON `mesahist`.`ID_CENTROINGRESO` = `centro_ingreso`.`ID_CENTROINGRESO`'
             +' WHERE'
             +' `mesahist`.`FECHA` between  "'+datetostr(fechaini.date)+'" and "'+datetostr(fechafin.date)+'" '
             + filtro+ ' and (`ventahist`.`DESC_PROD` =  "Carga Credito Libre")');
  estado_variableQ1:=FrmRptCargaCredito.Q1.Text;
  frmRptCargaCredito.q1.open;
  frmRptCargaCredito.n_norest.Caption:=  frmRptCargaCredito.q1.fieldbyname('n_norest').asstring;


  frmRptCargaCredito.q1.sql.clear;
  frmRptCargaCredito.q1.sql.add('SELECT '
             +' `mesahist`.`FECHA` AS `Fecha`,'
             +' `clientes`.`NOMBRE` AS `Cliente`,'
             +' `centro_ingreso`.`NOMBRE` AS `Centro Ingreso`,'
             +' `mesahist`.`CONSUMO` AS `Consumo`,'
             +' `mesahist`.`TIPO_DOCTO` AS `Documento`,'
             +' `mesahist`.`NDOC` AS `Numero Documento`,'
             +' `mesahist`.`CERRADA` AS `Hora`,'
             +' `operador`.`NOMBRE` AS `Operador`,'
             +' `mesahist`.`ID_MESA` AS `Cuenta`,'
             +' `ventahist`.`preciounit` AS `Preciounit`,'
             +' `ventahist`.`DESC_PROD` AS `Tipo`'
             +' FROM'
             +' `clientes` ,'
             +' `ventahist`'
             +' Inner Join `mesahist` ON `mesahist`.`ID_MESA` = `ventahist`.`ID_MESA` AND `mesahist`.`ID_CLIENTE` = `clientes`.`id_cliente`'
             +' Inner Join `operador` ON `mesahist`.`CREADOR` = `operador`.`ID_OPERADOR`'
             +' Inner Join `centro_ingreso` ON `mesahist`.`ID_CENTROINGRESO` = `centro_ingreso`.`ID_CENTROINGRESO`'
             +' WHERE'
             +' `mesahist`.`FECHA` between  "'+datetostr(fechaini.date)+'" and "'+datetostr(fechafin.date)+'" '
             + filtro);
  estado_variableQ1:=FrmRptCargaCredito.Q1.Text;
  frmRptCargaCredito.q1.open;

  frmRptCargaCredito.reportecredito.Preview;
end;

procedure TfrmFiltroCargaCredito.FormShow(Sender: TObject);
begin
  fechaini.date:=date-1;
  fechafin.date:=date-1;
end;

procedure TfrmFiltroCargaCredito.Button1Click(Sender: TObject);
begin
  close;
end;

procedure TfrmFiltroCargaCredito.FormCreate(Sender: TObject);
begin
  FormatSettings.ShortDateFormat:='yyyy-mm-dd';
end;

procedure TfrmFiltroCargaCredito.chk_clienteClick(Sender: TObject);
begin
  if chk_cliente.Checked then
     QCli.Active:=True
  Else
     QCli.Active:=False;
     


end;

procedure TfrmFiltroCargaCredito.chk_centroClick(Sender: TObject);
begin
    if chk_centro.Checked then
        Qcentro.Active:=True
    else
        QCentro.Active:=False;
end;

procedure TfrmFiltroCargaCredito.chk_operadorClick(Sender: TObject);
begin
     if chk_operador.Checked then
         QOperador.Active:=True
     else
         QOperador.Active:=False;
         
end;

end.
