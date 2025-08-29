unit UadminClientes_v2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db,  StdCtrls, ComCtrls, Grids, Buttons, ExtCtrls, Menus, shared,
  DBCtrls, Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, cxButtons;

type
  TfrmAdminClientes_v2 = class(TForm)
    Q1: TADOQuery;
    Page1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    sg2: TStringGrid;
    sg3: TStringGrid;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    pnl_Empresa: TPanel;
    label_tipo: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label16: TLabel;
    txt_nombre: TEdit;
    txt_rut: TEdit;
    txt_dv: TEdit;
    txt_dire: TEdit;
    txt_ciudad: TEdit;
    txt_comuna: TEdit;
    txt_giro: TEdit;
    txt_fono1: TEdit;
    txt_topeCredito: TEdit;
    GroupBox1: TGroupBox;
    Label15: TLabel;
    chk_indef: TCheckBox;
    chk_periodo: TCheckBox;
    cal_desde: TDateTimePicker;
    cal_hasta: TDateTimePicker;
    txt_razonbloqueo: TEdit;
    txt_obs: TEdit;
    btn_Guardar: TcxButton;
    btn_Cancelar: TcxButton;
    txt_fono2: TEdit;
    txt_ID: TEdit;
    chk_nuevo: TCheckBox;
    pnl_CentroCosto: TPanel;
    Label17: TLabel;
    Label18: TLabel;
    txt_cc_ID: TEdit;
    txt_cc_nombre: TEdit;
    Button1: TcxButton;
    Button2: TcxButton;
    txt_cc_IDClie: TEdit;
    chk_cc_nuevo: TCheckBox;
    PopupCC: TPopupMenu;
    Nuevo2: TMenuItem;
    N2: TMenuItem;
    Cancelar1: TMenuItem;
    chk_Empresa: TCheckBox;
    txt_tarjeta: TEdit;
    btn_generar: TcxButton;
    label_tarjeta: TLabel;
    txt_consumos: TEdit;
    label_consumos: TLabel;
    txt_id_padre: TEdit;
    txt_id_cc: TEdit;
    PopupEmpleado1: TPopupMenu;
    Nuevo3: TMenuItem;
    N3: TMenuItem;
    Cancelar2: TMenuItem;
    sg4: TStringGrid;
    Label4: TLabel;
    PopupEmpresa: TPopupMenu;
    Nuevo1: TMenuItem;
    N1: TMenuItem;
    Cancelar: TMenuItem;
    PopupPersona: TPopupMenu;
    Nueva1: TMenuItem;
    N4: TMenuItem;
    Cancelar3: TMenuItem;
    Eliminar1: TMenuItem;
    Eliminar2: TMenuItem;
    Eliminar3: TMenuItem;
    Eliminar4: TMenuItem;
    txt_ID_memory: TEdit;
    txt_ID_Padre_memory: TEdit;
    txt_busca_empresa: TEdit;
    txt_busca_cc: TEdit;
    txt_busca_empleado: TEdit;
    txt_busca_persona: TEdit;
    Button3: TcxButton;
    pnl_Convenio: TPanel;
    lbl_convenio: TLabel;
    sg_convenio: TStringGrid;
    sg_consumos: TStringGrid;
    txt_consumo_convenio: TEdit;
    Label20: TLabel;
    Button4: TcxButton;
    Button5: TcxButton;
    Label19: TLabel;
    Label21: TLabel;
    txt_sobregiro: TEdit;
    label_sobregiro: TLabel;
    Label22: TLabel;
    txt_cc_codigo: TEdit;
    pnl_busqueda: TPanel;
    Label23: TLabel;
    chk_busca1: TRadioButton;
    chk_busca2: TRadioButton;
    chk_busca5: TRadioButton;
    chk_busca6: TRadioButton;
    chk_busca3: TRadioButton;
    chk_busca4: TRadioButton;
    Bevel1: TBevel;
    Bevel2: TBevel;
    Bevel3: TBevel;
    txt_busca: TEdit;
    Button6: TcxButton;
    Button7: TcxButton;
    btn_busca: TcxButton;
    lbl_busca: TLabel;
    Q2: TADOQuery;
    sg_busca: TStringGrid;
    chk_busca7: TRadioButton;
    lbl_tachado: TLabel;
    Activar: TMenuItem;
    lbl_normal: TLabel;
    DTipoPuntaje: TDataSource;
    QTipoPuntaje: TADOQuery;
    QParametro: TADOQuery;
    grpPuntajes: TGroupBox;
    lblTipoPuntaje: TLabel;
    cboTipoPuntaje: TDBLookupComboBox;
    lblPuntaje: TLabel;
    txtPuntaje: TEdit;
    lblFecha: TLabel;
    FechaNacimiento: TDateTimePicker;
    lblEMAIL: TLabel;
    txtE1: TEdit;
    lblArroba: TLabel;
    txtE2: TEdit;
    chk_socio: TCheckBox;
    chk_horario: TCheckBox;
    hinicio: TDateTimePicker;
    hfin: TDateTimePicker;
    cbx_ciudad: TDBLookupComboBox;
    cbx_comuna: TDBLookupComboBox;
    QCiu: TADOQuery;
    DataSource1: TDataSource;
    QCom: TADOQuery;
    DataSource2: TDataSource;
    QBusca: TADOQuery;
    transferir1: TMenuItem;
    transferir2: TMenuItem;
    panel_cambio_empresa: TPanel;
    Label24: TLabel;
    qBusca1: TADOQuery;
    Label25: TLabel;
    Txt_NombreCliente: TEdit;
    Txt_EmpresaActual: TEdit;
    Txt_CentroCosto: TEdit;
    Txt_Convenio: TEdit;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    cbx_empresa: TDBLookupComboBox;
    cbx_centrocosto: TDBLookupComboBox;
    cbx_convenio: TDBLookupComboBox;
    Label29: TLabel;
    Label30: TLabel;
    Button8: TcxButton;
    Button9: TcxButton;
    qEmpresa: TADOQuery;
    DataSource3: TDataSource;
    qCentroCosto: TADOQuery;
    DataSource4: TDataSource;
    qConvenio: TADOQuery;
    DataSource5: TDataSource;
    Label31: TLabel;
    Txt_IdCliente: TEdit;
    Txt_Tipo: TEdit;
    Txt_RespTarjeta: TEdit;
    sg1: TStringGrid;
    QvalidaDeuda: TADOQuery;
    procedure FormActivate(Sender: TObject);

    procedure CargarEmpresas;
    procedure CargarPersonas;
    procedure CreaGrillaID(grilla:TStringGrid; query:TAdoQuery; anchoID:integer; anchoGlosa:integer);
    procedure CreaGrillaID_activo(grilla:TStringGrid; query:TAdoQuery; anchoID:integer; anchoGlosa:integer);
    procedure LimpiaGrilla(grilla:TStringGrid);
    function DatosOk(cual:string):boolean;
    procedure BuscarTextoGrilla(grilla:TStringGrid;Columna:integer;Cadena:string);
    procedure BuscarTextoGrilla_Exacto(grilla:TStringGrid;Columna:integer;Cadena:string);

    Procedure MostrarEmpresa(id:string);
    procedure MostrarEmpleado(id_cliente,id_padre,id_cc:string);
    procedure MostrarPersona(id_cliente:string);

    procedure sg1Click(Sender: TObject);
    procedure sg2Click(Sender: TObject);
    procedure sg2MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure sg1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure sg3MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FormCreate(Sender: TObject);
    procedure sg1DblClick(Sender: TObject);
    procedure btn_CancelarClick(Sender: TObject);
    procedure sg3Click(Sender: TObject);
    procedure chk_indefClick(Sender: TObject);
    procedure chk_periodoClick(Sender: TObject);
    procedure btn_GuardarClick(Sender: TObject);
    function FechaBD(Fecha:TDAtetime):string;
    procedure txt_topeCreditoKeyPress(Sender: TObject; var Key: Char);
    procedure Nuevo1Click(Sender: TObject);
    procedure sg2DblClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Nuevo2Click(Sender: TObject);
    procedure sg3DblClick(Sender: TObject);
    procedure Nuevo3Click(Sender: TObject);
    procedure btn_generarClick(Sender: TObject);
    procedure Nueva1Click(Sender: TObject);
    procedure Page1Change(Sender: TObject);
    procedure sg4DblClick(Sender: TObject);
    procedure sg4MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure Eliminar2Click(Sender: TObject);
    procedure Eliminar3Click(Sender: TObject);
    procedure Eliminar1Click(Sender: TObject);
    procedure PopupEmpresaPopup(Sender: TObject);
    procedure PopupCCPopup(Sender: TObject);
    procedure PopupEmpleado1Popup(Sender: TObject);
    procedure PopupPersonaPopup(Sender: TObject);
    procedure Eliminar4Click(Sender: TObject);
    procedure Cortar3Click(Sender: TObject);
    procedure Pegar3Click(Sender: TObject);
    procedure txt_busca_ccChange(Sender: TObject);
    procedure txt_busca_empleadoChange(Sender: TObject);
    procedure txt_busca_personaChange(Sender: TObject);
    procedure txt_busca_empresaChange(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure sg_consumosClick(Sender: TObject);
    procedure Cortar4Click(Sender: TObject);
    procedure Pegar4Click(Sender: TObject);
    procedure txt_consumo_convenioKeyPress(Sender: TObject; var Key: Char);
    procedure txt_consumosKeyPress(Sender: TObject; var Key: Char);
    procedure txt_rutKeyPress(Sender: TObject; var Key: Char);
    procedure chk_busca1Click(Sender: TObject);
    procedure chk_busca2Click(Sender: TObject);
    procedure chk_busca3Click(Sender: TObject);
    procedure chk_busca4Click(Sender: TObject);
    procedure chk_busca5Click(Sender: TObject);
    procedure chk_busca6Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure chk_busca7Click(Sender: TObject);
    procedure sg_buscaDblClick(Sender: TObject);
    procedure ActivarClick(Sender: TObject);
    procedure txtE1KeyPress(Sender: TObject; var Key: Char);
    procedure txtE2KeyPress(Sender: TObject; var Key: Char);
    procedure txtPuntajeKeyPress(Sender: TObject; var Key: Char);
    procedure chk_horarioClick(Sender: TObject);
    procedure txt_rutExit(Sender: TObject);
    procedure txt_dvExit(Sender: TObject);
    procedure cal_hastaExit(Sender: TObject);
    procedure cal_desdeExit(Sender: TObject);
    procedure hfinExit(Sender: TObject);
    procedure hinicioExit(Sender: TObject);
    procedure txt_tarjetaExit(Sender: TObject);
    procedure cbx_ciudadClick(Sender: TObject);
    procedure txt_fono1KeyPress(Sender: TObject; var Key: Char);
    procedure txt_fono2KeyPress(Sender: TObject; var Key: Char);
    Function FnBuscaIdCiudad(nombre:string):string;
    Function FnBuscaIdComuna(nombre:string):string;
    procedure transferir1Click(Sender: TObject);
    procedure transferir2Click(Sender: TObject);
    procedure Button9Click(Sender: TObject);
    procedure cbx_empresaClick(Sender: TObject);
    procedure Button8Click(Sender: TObject);
    procedure cbx_comunaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmAdminClientes_v2: TfrmAdminClientes_v2;

implementation

uses DmBD;


var ultima_busqueda:string;
var numero:integer;

{$R *.DFM}

function Devuelve (rut:string): string;
var
    largo_rut, cantidad_ceros: integer;
    rut_c_ceros, rut_x: string;
begin
   largo_rut:=Length(trim(rut));
   rut_x:=rut;
   cantidad_ceros:=9-largo_rut;
   Case cantidad_ceros of
      9 :
          rut_x:='000000000';
      8 :
         begin
           rut_c_ceros:=Trim(rut_x);
           rut_x:='00000000' + rut_c_ceros;
         end;
      7 :
         begin
           rut_c_ceros:=trim(rut_x);
           rut_x:='0000000' + rut_c_ceros;
         end;
      6 :
         begin
           rut_c_ceros:=trim(rut_x);
           rut_x:='000000' + rut_c_ceros;
         end;
      5 :
         begin
           rut_c_ceros:=trim(rut_x);
           rut_x:='00000' + rut_c_ceros;
         end;
      4 :
         begin
           rut_c_ceros:=trim(rut_x);
           rut_x:='0000' + rut_c_ceros;
         end;
      3 :
         begin
           rut_c_ceros:=trim(rut_x);
           rut_x:='000' + rut_c_ceros;
         end;
      2 :
         begin
           rut_c_ceros:=trim(rut_x);
           rut_x:='00' + rut_c_ceros;
         end;
      1 :
         begin
           rut_c_ceros:=trim(rut_x);
           rut_x:='0' + rut_c_ceros;
         end;
   end;
   Devuelve:=Trim(rut_x);
end;

function Calcula_digito(rut:string):string;
var
    suma,c,resto,digito,i: integer;
    caracter,valor_digito:string;

begin

    suma:=0;
    c:=4;
    for i:=1 to 9 do
      begin
        caracter:=copy(trim(rut),i,1);
        suma:=(strtoint(caracter) * c) + suma;
        if c=2 then
           c:=8;
        c:=c - 1;
      end;

  if suma=0 then
    begin
      ShowMessage('Rut no válido');
      frmAdminClientes_v2.txt_rut.SetFocus;
      exit;
    end;

    resto:=suma mod 11;
    digito:=11 - resto;
    if digito = 10 then
       Calcula_digito:='K'
    else
       if digito = 11 then
          Calcula_digito:='0'
       else
          Calcula_digito:=inttostr(digito);

end;

function TfrmAdminClientes_v2.FechaBD(Fecha:TDAtetime):string;
begin
  FormatSettings.ShortdateFormat:='YYYY-MM-DD';
  FechaBD:=DateToStr(Fecha);
  FormatSettings.ShortdateFormat:='DD/MM/YYYY';
end;

procedure TfrmAdminClientes_v2.CargarEmpresas;
//var motorBD,BDMYSQL : string;
begin
 // motorBD:='cambiar'; // cambiar una vezx integrado con back cliente
 // BDMYSQL:='cambiar';
  Q1.Sql.clear;
  Q1.SQL.add(' SELECT id_cliente,concat('+QuotedStr('(')+',rut,'+QuotedStr('-')+',dv,'+QuotedStr(') ')+',nombre) as rut_nombre, activo FROM clientes'
              +' WHERE tipo = '+QuotedStr('Empresa')+' and activo=1'
              +' ORDER BY nombre');
  Q1.open;

  CreaGrillaID_activo(sg1,Q1,0,300);
  LimpiaGrilla(sg2);
  LimpiaGrilla(sg3);

end;

procedure TfrmAdminClientes_v2.CargarPersonas;
//var motorBD,BDMYSQL : string;
begin
//  motorBD:='cambiar'; // cambiar una vezx integrado con back cliente
 // BDMYSQL:='cambiar';
  Q1.Sql.clear;

  If (motorBD=BDMYSQL) then

    Q1.SQL.add(' SELECT id_cliente,concat('+QuotedStr('(')+',rut,'+QuotedStr('-')+',dv,'+QuotedStr(') ')+',nombre) as rut_nombre FROM clientes'
              +' WHERE tipo = '+QuotedStr('Persona')
              +' AND activo=1 '
              +' ORDER BY nombre')
  else

    Q1.SQL.add(' SELECT id_cliente, concat('+QuotedStr('(')+',rut,'+QuotedStr('-')+',dv,'+QuotedStr(') ')+',nombre) AS nombre FROM clientes'
              +' WHERE tipo = '+QuotedStr('Persona')
              +' AND activo=1 '
              +' ORDER BY nombre');
  Q1.open;

  CreaGrillaID(sg4,Q1,0,300);
//  CreaGrillaID_activo(sg4,Q1,0,300); diferente tipo de grilla

end;

procedure TfrmAdminClientes_v2.FormActivate(Sender: TObject);
begin
  CargarEmpresas;
  hinicio.Time:=time;
  hfin.Time:=time;
  FormatSettings.ShortDateFormat:='YYYY-MM-DD';
end;

procedure TfrmAdminClientes_v2.CreaGrillaID_activo(grilla:TStringGrid; query:TAdoQuery; anchoID:integer; anchoGlosa:integer);
var i:integer;
Begin

  For i:=0 to grilla.rowcount-1 do
   grilla.Rows[i].clear;

  grilla.RowCount:=0;

  query.first;
  While not query.eof do begin
    grilla.Cells[0,grilla.RowCount-1]:=Query.fields[0].asstring;
    grilla.Cells[1,grilla.RowCount-1]:=Query.fields[1].asstring;
    grilla.RowCount:=grilla.RowCount+1;
    query.next;
  end;

  If grilla.rowcount>1 then grilla.RowCount:=grilla.RowCount-1;

  grilla.ColWidths[0]:=anchoID;
  grilla.ColWidths[1]:=anchoGlosa;
end;




procedure TfrmAdminClientes_v2.CreaGrillaID(grilla:TStringGrid; query:TAdoQuery; anchoID:integer; anchoGlosa:integer);
var i:integer;
Begin

  For i:=0 to grilla.rowcount-1 do
   grilla.Rows[i].clear;

  grilla.RowCount:=0;

  query.first;

  While not query.eof do begin
    grilla.Cells[0,grilla.RowCount-1]:=Query.fields[0].asstring;
    grilla.Cells[1,grilla.RowCount-1]:=Query.fields[1].asstring;
    grilla.RowCount:=grilla.RowCount+1;
    query.next;
  end;

  If grilla.rowcount>1 then grilla.RowCount:=grilla.RowCount-1;

  grilla.ColWidths[0]:=anchoID;
  grilla.ColWidths[1]:=anchoGlosa;




end;

procedure TfrmAdminClientes_v2.LimpiaGrilla(grilla:TStringGrid);
var i:integer;
Begin

  For i:=0 to grilla.rowcount-1 do
   grilla.Rows[i].clear;

  grilla.RowCount:=0;
end;

procedure TfrmAdminClientes_v2.sg1Click(Sender: TObject);
Var
   s:string;
begin

  If trim(sg1.Cells[0,sg1.Row])='' then exit;

  Q1.Close;
  Q1.sql.clear;
  Q1.SQL.add(' SELECT id_centrocosto,nombre FROM centro_costo'
            +' WHERE id_cliente = '+QuotedStr(sg1.Cells[0,sg1.Row])
            +' and activo=1 '
            +' ORDER BY nombre');
  s:=Q1.SQL.Text;
  Q1.open;

  CreaGrillaID(sg2,Q1,0,300);
  Sg2Click(sender);

end;

procedure TfrmAdminClientes_v2.sg2Click(Sender: TObject);
var
   s: string;
begin
 // motorBD:='cambiar'; // cambiar una vezx integrado con back cliente
 // BDMYSQL:='cambiar';

  If trim(sg2.Cells[0,sg2.Row])='' then begin
      LimpiaGrilla(sg3);
      exit;
  end;

  Q1.Close;
  Q1.Sql.clear;
if ESCONDE_RUT then
begin
   Q1.SQL.add(' SELECT id_cliente,concat('+QuotedStr('(')+',id_cliente,'+QuotedStr(') ')+',nombre) as rut_nombre FROM clientes'
              +' WHERE id_centrocosto = '+QuotedStr(sg2.Cells[0,sg2.Row])
              +' AND tipo='+QuotedStr('Empleado')
              +' AND activo=1 '
              +' ORDER BY nombre');
end
Else
begin

  Q1.SQL.add(' SELECT id_cliente,concat('+QuotedStr('(')+',rut,'+QuotedStr('-')+',dv,'+QuotedStr(') ')+',nombre) as rut_nombre FROM clientes'
              +' WHERE id_centrocosto = '+QuotedStr(sg2.Cells[0,sg2.Row])
              +' AND tipo='+QuotedStr('Empleado')
              +' AND activo=1 '
              +' ORDER BY nombre');
end;


  s:=Q1.SQL.Text;
  Q1.open;

  CreaGrillaID(sg3,Q1,0,300);
end;

procedure TfrmAdminClientes_v2.sg2MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var colu,rowa:integer;
begin
  Sg2.MouseToCell(X, Y, Colu, Rowa);
  If rowa <> -1 then sg2.row:=rowa;
end;

procedure TfrmAdminClientes_v2.sg1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var colu,rowa:integer;
begin
  Sg1.MouseToCell(X, Y, Colu, Rowa);
  If rowa <> -1 then sg1.row:=rowa;
end;

procedure TfrmAdminClientes_v2.sg3MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var colu,rowa:integer;
begin
  Sg3.MouseToCell(X, Y, Colu, Rowa);
  If rowa <> -1 then sg3.row:=rowa;
end;

Function TfrmAdminClientes_v2.FnBuscaIdCiudad(nombre:string):string;
var
    s:string;
begin
    s:='select ciu_prin_codigo from ciudad where ciu_prin_nombre = '+QuotedStr(nombre);
    QBusca.Close;
    QBusca.SQL.Clear;
    QBusca.SQL.Add(s);
    QBusca.Open;

    if QBusca.FieldByName('ciu_prin_codigo').AsString = '' then
        FnBuscaIdCiudad:=''
    else
        FnBuscaIdCiudad:=QBusca.FieldByName('ciu_prin_codigo').AsString;

end;


Function TfrmAdminClientes_v2.FnBuscaIdComuna(nombre:string):string;
var
    s:string;
begin
    QCom.Close;
    QCom.Open;
    s:='select ciu_sec_codigo from ciudad where ciu_sec_nombre = '+QuotedStr(nombre);
    QBusca.Close;
    QBusca.SQL.Clear;
    QBusca.SQL.Add(s);
    QBusca.Open;

    if QBusca.FieldByName('ciu_sec_codigo').AsString = '' then
        FnBuscaIdComuna:=''
    else
        FnBuscaIdComuna:=QBusca.FieldByName('ciu_sec_codigo').AsString;

end;




procedure TfrmAdminClientes_v2.FormCreate(Sender: TObject);
begin
  FormatSettings.ShortDateFormat:='YYYY-MM-DD';
  FormatSettings.ShortTimeFormat:='HH:mm:ss';
  FormatSettings.TimeSeparator:=':';
  FechaNacimiento.DateTime:=Date;
  Cal_desde.DateTime:=Date;
  Cal_hasta.DateTime:=Date;

  pnl_Empresa.visible:=false;
  pnl_CentroCosto.visible:=false;
  pnl_Convenio.visible:=false;
  pnl_busqueda.Visible:=false;
  lbl_busca.caption:='Persona';
  txt_ID_memory.text:='';

  txt_busca_empresa.text:='';
  txt_busca_cc.text:='';
  txt_busca_empleado.text:='';
  txt_busca_persona.text:='';

  cbx_ciudad.ListFieldIndex:=-1;
  cbx_comuna.ListFieldIndex:=-1;


  //CONSULTA SI TIENE CLIENTE FRECUENTE
    QParametro.SQL.Clear;
    QParametro.SQL.Add('SELECT valor FROM parametro WHERE codigo=15 and valor=1');
    QParametro.Open;
    if not QParametro.Eof then
    begin
       if QParametro.FieldByName('valor').asstring='1' then
          grpPuntajes.Visible:=True
       else
          grpPuntajes.Visible:=False;
    end;

 if ESCONDE_RUT then
     begin
       Label6.Caption:='Codigo';
       Label7.Visible:=False;
       txt_dv.Visible:=False;
       txt_rut.Enabled:=False;
       chk_busca3.Caption:='Código';
     end;

end;

procedure TfrmAdminClientes_v2.sg1DblClick(Sender: TObject);
begin
  cboTipoPuntaje.KeyValue:=0;
  txtPuntaje.Text:='';
  txtE1.Text:='';
  txtE2.Text:='';
  FechaNacimiento.Date:=Date;
  MostrarEmpresa(trim(sg1.cells[0,sg1.row]));
end;

Procedure TfrmAdminClientes_v2.MostrarEmpresa(id:string);
var
  fact:string;
  pag,s:string;
begin
  If  id = '' then exit;

  txt_ID.text:=id;

  Q1.SQL.clear;
  Q1.SQL.add('SELECT * FROM clientes WHERE id_cliente = '+QuotedStr(txt_ID.Text)+' AND (activo=1 OR activo=0)');
  Q1.open;

  If Q1.Eof then begin
    showmessage('Empresa no se encuentra.');
    exit;
  end else begin
    if Q1.FieldByName('tipo').asstring='Empresa' then
       grpPuntajes.Visible:=False;

    txt_nombre.Text:=Q1.fieldbyname('nombre').asstring;
    txt_rut.Text:=Q1.fieldbyname('rut').asstring;

    txt_dv.Text:=Q1.fieldbyname('dv').asstring;
    txt_giro.Text:=Q1.fieldbyname('actividad').asstring;
    txt_dire.Text:=Q1.fieldbyname('direccion').asstring;


    cbx_comuna.KeyValue:=FnBuscaIdComuna(Q1.fieldbyname('comuna').asstring);
    s:='select ciu_sec_codigo, ciu_sec_nombre from ciudad where ciu_sec_codigo='
        +QuotedStr(cbx_comuna.KeyValue);
    QCom.Close;
    QCom.SQL.Clear;
    QCom.SQL.Add(s);
    QCom.Open;





//    cbx_comuna.KeyValue:=FnBuscaIdComuna(Q1.fieldbyname('comuna').asstring);
    cbx_ciudad.KeyValue:=FnBuscaIdCiudad(Q1.fieldbyname('ciudad').asstring);
    txt_comuna.Text:=Q1.fieldbyname('comuna').asstring;


    txt_fono1.Text:=Q1.fieldbyname('telefono_casa').asstring;
    txt_fono2.Text:=Q1.fieldbyname('telefono_of').asstring;
    txt_topeCredito.Text:=Q1.fieldbyname('tope_credito').asstring;
    txt_consumos.Text:=Q1.fieldbyname('cdiario').asstring;
    txt_tarjeta.text:=Q1.fieldbyname('nrotarjeta').asstring;
    txt_obs.Text:=Q1.fieldbyname('observaciones').asstring;
    txt_razonbloqueo.Text:=Q1.fieldbyname('razonbloq').asstring;
    txt_sobregiro.text:=Q1.fieldbyname('sobregiro').asstring;

    If trim(Q1.fieldbyname('bloqueado').asstring)='1' then begin
        if trim(Q1.fieldbyname('inibloq').asstring)<>'' then begin //blokeado por fechas
              chk_Indef.checked:=false;
              chk_periodo.Checked:=True;
              cal_desde.date:=Q1.fieldbyname('inibloq').asdatetime;
              cal_hasta.date:=Q1.fieldbyname('finbloq').asdatetime;
              chk_horario.Checked:=False;
              hinicio.Time:=Time;
              hfin.Time:=Time;
              chk_indef.Enabled:=False;
              chk_horario.Enabled:=False;
        end
        else if trim(Q1.fieldbyname('h_ini_bloqueo').asstring)<>'' then begin //blokeado por horas
                      chk_Indef.checked:=false;
                      chk_periodo.Checked:=false;
                      cal_desde.date:=date;
                      cal_hasta.date:=date;
                      chk_horario.Checked:=true;
                      hinicio.Time:=Q1.fieldbyname('h_ini_bloqueo').asdatetime;
                      hfin.Time:=Q1.fieldbyname('h_fin_bloqueo').asdatetime;
                      chk_indef.Enabled:=False;
                      chk_periodo.Enabled:=False;
             end
             else begin //blokeado indefinido
                      chk_Indef.checked:=True;
                      chk_periodo.Checked:=false;
                      chk_horario.Checked:=False;
                      cal_desde.date:=date;
                      cal_hasta.date:=date;
                      hinicio.Time:=Time;
                      hfin.Time:=Time;
                      chk_horario.Enabled:=False;
                      chk_periodo.Enabled:=False;
             end;
    end
    else begin //no esta blokeado
         chk_indef.Checked:=false;
         chk_periodo.Checked:=false;
         chk_horario.Checked:=false;
         cal_desde.date:=date;
         cal_hasta.date:=date;
         hinicio.Time:=Time;
         hfin.Time:=Time;
         chk_indef.Enabled:=True;
         chk_periodo.Enabled:=True;
         chk_horario.Enabled:=True;
    end;

    chk_nuevo.Checked:=false;
    chk_Empresa.checked:=true;

    label_tipo.caption:='Empresa';

    txt_consumos.visible:=false;
    label_consumos.visible:=false;
    txt_tarjeta.visible:=false;
    label_tarjeta.visible:=false;
    btn_generar.visible:=false;
    txt_sobregiro.visible:=false;
    label_sobregiro.Visible:=false;
    chk_socio.visible:=false;

    chk_horario.Visible:=True;
    hinicio.Visible:=True;
    hfin.Visible:=True;

    Page1.Enabled:=false;
    txt_rut.enabled:=true;
    txt_dv.enabled:=true;
    txt_rut.color:=clwhite;
    txt_dv.color:=clwhite;

    pnl_Empresa.visible:=true;
if txt_nombre.Enabled then 
    txt_Nombre.setfocus;
  end;

    QvalidaDeuda.SQL.clear;
    QvalidaDeuda.SQL.add('SELECT facturado, pagado FROM credito_cliente WHERE id_cliente='+QuotedStr(txt_ID.text)+';');
    QvalidaDeuda.open;


    if QvalidaDeuda.FieldByName('facturado').AsString <> '' then begin
    fact:= QvalidaDeuda.FieldByName('facturado').AsString;
    pag:=QvalidaDeuda.FieldByName('pagado').AsString;
    end;

    if (fact='0') or (pag='0') then begin
         txt_giro.SetFocus;
         txt_nombre.Enabled:= false;
         txt_rut.Enabled:= false;
         txt_dv.Enabled:= false;
    end;

end;

procedure TfrmAdminClientes_v2.btn_CancelarClick(Sender: TObject);
begin
  pnl_Empresa.visible:=false;
  Page1.Enabled:=true;
  cboTipoPuntaje.KeyValue:=0;
  txtPuntaje.Text:='';
  txtE1.Text:='';
  txtE2.Text:='';
  FechaNacimiento.Date:=Date;
  btn_guardar.Enabled:=True;
end;

procedure TfrmAdminClientes_v2.sg3Click(Sender: TObject);
begin
  If trim(sg3.Cells[0,sg3.Row])='' then exit;
end;

procedure TfrmAdminClientes_v2.chk_indefClick(Sender: TObject);
begin
  if chk_Indef.checked then begin
    chk_periodo.enabled:=false;
    cal_desde.enabled:=false;
    cal_hasta.enabled:=false;
    chk_horario.Checked:=false;
    hinicio.Enabled:=false;
    hfin.Enabled:=false;
    chk_horario.Enabled:=false;
  end else begin
    chk_periodo.enabled:=true;
    cal_desde.enabled:=true;
    cal_hasta.enabled:=true;
    chk_horario.Enabled:=true;
    hinicio.Enabled:=true;
    hfin.Enabled:=true;
  end;
end;

procedure TfrmAdminClientes_v2.chk_periodoClick(Sender: TObject);
begin
  if chk_Periodo.checked then begin
    chk_Indef.enabled:=false;
    cal_desde.enabled:=true;
    cal_hasta.enabled:=true;
    chk_horario.Enabled:=False;
    hinicio.Enabled:=false;
    hfin.Enabled:=false;
  end else begin
    chk_Indef.enabled:=true;
    cal_desde.enabled:=true;
    cal_hasta.enabled:=true;
    chk_horario.Enabled:=true;
    hinicio.Enabled:=true;
    hfin.Enabled:=true;
  end;
end;

function TfrmAdminClientes_v2.DatosOk(cual:string):boolean;
begin
  result:=true;
if ESCONDE_RUT=False then
begin
  If (cual='Empresa') then begin
    If trim(txt_nombre.text)='' then begin
      showmessage('Debe indicar un Nombre.');
      txt_nombre.setfocus;
      result:=false;
      exit;
    end;
    If (chk_nuevo.Checked) and ((trim(txt_rut.text)='') or (trim(txt_dv.text)='')) then begin
      showmessage('Debe ingresar el Rut Correctamente.');
      txt_rut.setfocus;
      result:=false;
      exit;
    end;
  end;
end;

  

end;

procedure TfrmAdminClientes_v2.btn_GuardarClick(Sender: TObject);
var tmp_bloq,tmp_bloqini,tmp_bloqfin,tmp_tipo,id,activo:string;
    correo:string;
    tipoPuntaje:string;
    fechaCumple:string;
    s:string;
    tmp_socio:string;
    tmp_hini,tmp_hfin:string;
    fecha_bloqueo:string;
    Inserta:Boolean;
begin
    FormatSettings.ShortDateFormat:='YYYY-MM-DD';
    If not DatosOk('Empresa') then exit;
    FormatSettings.ShortDateFormat:='YYYY-MM-DD';
    FormatSettings.DateSeparator:='-';

    fecha_bloqueo:='2000-01-01';

    //Validaciones
    if Trim(Txt_nombre.Text) = '' then begin
        ShowMessage('Debe indicar un nombre.');
       if txt_nombre.Enabled then        
        Txt_nombre.SetFocus;
        Exit;
    end;

   if Trim(Txt_Rut.Text) = '' then begin
        ShowMessage('Debe indicar un Rut Valido');
        txt_rut.Text:='';
        txt_rut.SetFocus;
        Exit;
    end;


 {  if Trim(txt_giro.Text) = '' then begin
        ShowMessage('Debe indicar el giro.');
        txt_giro.SetFocus;
        Exit;
    end;   }

    if Trim(txt_dire.Text) = '' then begin
        ShowMessage('Debe indicar la dirección.');
        txt_dire.SetFocus;
        Exit;
    end;

  {    if Trim(cbx_ciudad.Text) = '' then begin
        ShowMessage('Debe indicar la ciudad.');
        cbx_ciudad.SetFocus;
        Exit;
    end; }

   { if Trim(cbx_comuna.Text) = '' then begin
        ShowMessage('Debe indicar la comuna.');
        cbx_comuna.SetFocus;
        Exit;
    end;}

   { if (Trim(txt_fono1.Text) = '') and (Trim(txt_fono2.Text) = '') then begin
        ShowMessage('Debe indicar al menos un teléfono.');
        txt_fono1.SetFocus;
        Exit;
    end;}
    //------------


   { correo:=Trim(txtE1.Text)+'@'+Trim(txtE2.Text);
    if Length(correo)=1 then
      correo:='';

           }
    if (cboTipoPuntaje.KeyValue=0) or (cboTipoPuntaje.Text='') then begin
       tipoPuntaje:='';
       fechaCumple:='NULL';
    end
    else begin
       tipoPuntaje:=IntToStr(cboTipoPuntaje.KeyValue);
       fechaCumple:=QuotedStr(FechaBD(FechaNacimiento.Date));
    end;

   If chk_socio.checked then
     tmp_socio:='1'
   else
     tmp_socio:='0';

  If chk_nuevo.checked then begin
    {validar los RUT repetidos que no sean rut del tipo 11111111-1, 22222222-2, etc}
    s:='select id_cliente, rut from clientes where ABS(rut)='+Txt_Rut.Text;
    PQueryAdo(Q1,s,'o','');
    Inserta:=True;
    if Q1.FieldByName('rut').AsString <> '' then begin
        Inserta:=False;
        Case Q1.FieldByName('rut').AsInteger of
            11111111: Inserta:=True;
            22222222: Inserta:=True;
            33333333: Inserta:=True;
            44444444: Inserta:=True;
            55555555: Inserta:=True;
            66666666: Inserta:=True;
            77777777: Inserta:=True;
            88888888: Inserta:=True;
            99999999: Inserta:=True;
        end;
    end;

    if Not(Inserta) then begin
        ShowMessage('Este RUT, ya existe en la base de datos.');
        Exit;
    end;

    If chk_Indef.checked then begin
      tmp_bloq:='1';
      tmp_bloqini:='NULL';
      tmp_bloqfin:='NULL';
      tmp_hini:='NULL';
      tmp_hfin:='NULL';
      fecha_bloqueo:=DateToStr(date);
    end
    else if chk_Periodo.checked then begin
           tmp_bloq:='1';
           tmp_bloqini:=QuotedStr(fechaBD(cal_desde.date));
           tmp_bloqfin:=QuotedStr(fechaBD(cal_hasta.date));
           tmp_hini:='NULL';
           tmp_hfin:='NULL';
         end
         else if chk_horario.Checked then begin
                tmp_bloq:='1';
                tmp_bloqini:='NULL';
                tmp_bloqfin:='NULL';
                tmp_hini:=QuotedStr(TimeTostr(hinicio.time));
                tmp_hfin:=QuotedStr(TimeTostr(hfin.time));
              end
              else begin
                  tmp_bloq:='0';
                  tmp_bloqini:='NULL';
                  tmp_bloqfin:='NULL';
                  tmp_hini:='NULL';
                  tmp_hfin:='NULL';
                  txt_razonbloqueo.text:='';
                  fecha_bloqueo:='2000-01-01';
              end;

    If trim(txt_topeCredito.text)='' then txt_topeCredito.text:='0';

    If chk_Empresa.checked then
      tmp_Tipo:='Empresa'
    else
      tmp_Tipo:='Empleado';

    If Page1.activePage.TabIndex=1 then
      tmp_Tipo:='Persona';

    Q1.Close;
    Q1.sql.clear;
    Q1.sql.add('SELECT max(id_cliente) as new_id FROM clientes');
    Q1.Open;
    id:=IntToStr(Q1.fieldbyname('new_id').asinteger+1);
    fechaCumple:=QuotedStr(FechaBD(FechaNacimiento.Date));
    Q1.Close;
    Q1.sql.clear;
     if txt_consumos.text = '' then
      txt_consumos.text := '0';

    if txt_id_cc.text = '' then
      txt_id_cc.text := '0';

     if txt_id_padre.text = '' then
      txt_id_padre.text:='0';

if ESCONDE_RUT then
 begin
    Q1.sql.add(' INSERT INTO clientes (nombre,rut,dv,actividad,direccion,comuna,ciudad,telefono_casa,'
              +' telefono_of,tope_credito,cdiario,nrotarjeta,observaciones,razonbloq,bloqueado,inibloq,finbloq,'
              +' fecha_ingreso,fecha_modificacion,tipo,id_centrocosto,id_padre,sobregiro,activo,tipo_puntaje,'
              +' puntaje,cumple,email,socio,h_ini_bloqueo,h_fin_bloqueo,fecha_bloqueo) VALUES ('
              + QuotedStr(StringReplace(txt_nombre.text,chr(34),'',[rfReplaceAll]))+','
              + txt_rut.Text + ','
              + QuotedStr('')+','
              + QuotedStr(StringReplace(txt_giro.text,chr(34),'',[rfReplaceAll]))+','
              + QuotedStr(StringReplace(txt_dire.text,chr(34),'',[rfReplaceAll]))+','
              + QuotedStr(cbx_comuna.Text) +','
              + QuotedStr(cbx_ciudad.Text) +','
              + QuotedStr(StringReplace(txt_fono1.text,chr(34),'',[rfReplaceAll]))+','
              + QuotedStr(StringReplace(txt_fono2.text,chr(34),'',[rfReplaceAll]))+','
              + QuotedStr(StringReplace(txt_topeCredito.text,chr(34),'',[rfReplaceAll]))+','
              + QuotedStr(StringReplace(txt_consumos.text,chr(34),'',[rfReplaceAll]))+','
              + QuotedStr(StringReplace(txt_tarjeta.text,chr(34),'',[rfReplaceAll]))+','
              + QuotedStr(StringReplace(txt_obs.text,chr(34),'',[rfReplaceAll]))+','
              + QuotedStr(StringReplace(txt_razonbloqueo.text,chr(34),'',[rfReplaceAll]))+','
              + tmp_bloq+','
              + tmp_bloqini+','
              + tmp_bloqfin+','
              + QuotedStr(FechaBD(date))+','
              + QuotedStr(FechaBD(date))+','
              + QuotedStr(tmp_Tipo)+','
              + QuotedStr(txt_id_cc.text)+','
              + QuotedStr(txt_id_padre.text)+','
              + StrOKorNull(txt_sobregiro.text)+','
              + '1,'
              + StrOKorNull(TipoPuntaje)+','
              + StrOKorNull(txtPuntaje.Text)+','
              + fechaCumple+','
              + StrOKorNull(correo)+ ','
              + tmp_socio +','
              +tmp_hini+','
              +tmp_hfin+','
              +QuotedStr(fecha_bloqueo)+')');
  end
Else
 begin
    Q1.sql.add(' INSERT INTO clientes (nombre,rut,dv,actividad,direccion,comuna,ciudad,telefono_casa,'
              +' telefono_of,tope_credito,cdiario,nrotarjeta,observaciones,razonbloq,bloqueado,inibloq,finbloq,'
              +' fecha_ingreso,fecha_modificacion,tipo,id_centrocosto,id_padre,sobregiro,activo,tipo_puntaje,'
              +' puntaje,cumple,email,socio,h_ini_bloqueo,h_fin_bloqueo,fecha_bloqueo) VALUES ('
              + QuotedStr(StringReplace(txt_nombre.text,chr(34),'',[rfReplaceAll]))+','
              + QuotedStr(StringReplace(txt_rut.text,chr(34),'',[rfReplaceAll]))+','
              + QuotedStr(StringReplace(txt_dv.text,chr(34),'',[rfReplaceAll]))+','
              + QuotedStr(StringReplace(txt_giro.text,chr(34),'',[rfReplaceAll]))+','
              + QuotedStr(StringReplace(txt_dire.text,chr(34),'',[rfReplaceAll]))+','
              + QuotedStr(cbx_comuna.Text) +','
              + QuotedStr(cbx_ciudad.Text) +','
              + QuotedStr(StringReplace(txt_fono1.text,chr(34),'',[rfReplaceAll]))+','
              + QuotedStr(StringReplace(txt_fono2.text,chr(34),'',[rfReplaceAll]))+','
              + QuotedStr(StringReplace(txt_topeCredito.text,chr(34),'',[rfReplaceAll]))+','
              + QuotedStr(StringReplace(txt_consumos.text,chr(34),'',[rfReplaceAll]))+','
              + QuotedStr(StringReplace(txt_tarjeta.text,chr(34),'',[rfReplaceAll]))+','
              + QuotedStr(StringReplace(txt_obs.text,chr(34),'',[rfReplaceAll]))+','
              + QuotedStr(StringReplace(txt_razonbloqueo.text,chr(34),'',[rfReplaceAll]))+','
              + tmp_bloq+','
              + tmp_bloqini+','
              + tmp_bloqfin+','
              + QuotedStr(FechaBD(date))+','
              + QuotedStr(FechaBD(date))+','
              + QuotedStr(tmp_Tipo)+','
              + QuotedStr(txt_id_cc.text)+','
              + QuotedStr(txt_id_padre.text)+','
              + StrOKorNull(txt_sobregiro.text)+','
              + '1,'
              + StrOKorNull(TipoPuntaje)+','
              + StrOKorNull(txtPuntaje.Text)+','
              + fechaCumple+','
              + StrOKorNull(correo)+ ','
              + tmp_socio +','
              +tmp_hini+','
              +tmp_hfin+','
              +QuotedStr(fecha_bloqueo)+')');



 end;
    s:=Q1.SQL.Text;
    Q1.ExecSQL;
    pnl_Empresa.Visible:=false;
    Page1.Enabled:=true;
    If Page1.ActivePageIndex=0 then begin
      If chk_Empresa.checked then
        CargarEmpresas
      else
        sg2Click(sender);  // cargar empleados del cc
    end else
      CargarPersonas;
  end else begin // si esta en edicion
    If chk_Indef.checked then begin
         tmp_bloq:='1';
         tmp_bloqini:='NULL';
         tmp_bloqfin:='NULL';
         tmp_hini:='NULL';
         tmp_hfin:='NULL';
         fecha_bloqueo:=DateToStr(date);
    end
    else if chk_Periodo.checked then begin
             tmp_bloq:='1';
             tmp_bloqini:=QuotedStr(fechaBD(cal_desde.date));
             tmp_bloqfin:=QuotedStr(fechaBD(cal_hasta.date));
             tmp_hini:='NULL';
             tmp_hfin:='NULL';
         end
         else if (chk_horario.Checked) and (chk_empresa.Checked) then begin
                  tmp_bloq:='1';
                  tmp_bloqini:='NULL';
                  tmp_bloqfin:='NULL';
                  tmp_hini:=QuotedStr(TimeTostr(hinicio.time));
                  tmp_hfin:=QuotedStr(TimeTostr(hfin.time));
              end
              else begin
                     tmp_bloq:='0';
                     tmp_bloqini:='NULL';
                     tmp_bloqfin:='NULL';
                     tmp_hini:='NULL';
                     tmp_hfin:='NULL';
                     txt_razonbloqueo.text:='';
                     fecha_bloqueo:='200-01-01';
              end;

    If trim(txt_topeCredito.text)='' then txt_topeCredito.text:='0';

    if Trim(Txt_RespTarjeta.Text) <> '' then
        if Trim(Txt_Tarjeta.Text) = '' then begin
            tmp_bloq:='1';
            fecha_bloqueo:=DateToStr(date);
        end;

   if txt_id_cc.Text='' then
      txt_ID_cc.text:='1';

   if txt_ID_padre.text='' then
     txt_ID_padre.text:='0';


    fechaCumple:='';
  //  fechaCumple:='"'+DateToStr(FechaNacimiento.Date)+'"';
    fechaCumple:=QuotedStr(FechaBD(FechaNacimiento.Date));
    Q1.Close;
    Q1.sql.clear;



if ESCONDE_RUT then
 begin
    Q1.sql.add(' UPDATE clientes SET'
              +' nombre='+QuotedStr(StringReplace(txt_nombre.text,chr(34),'',[rfReplaceAll]))+','
              +' rut='+QuotedStr('')+','
              +' dv='+QuotedStr('')+','
              +' actividad='+QuotedStr(StringReplace(txt_giro.text,chr(34),'',[rfReplaceAll]))+','
              +' direccion='+QuotedStr(StringReplace(txt_dire.text,chr(34),'',[rfReplaceAll]))+','
              +' comuna='+QuotedStr(cbx_comuna.Text)+','
              +' ciudad='+QuotedStr(cbx_ciudad.Text)+','
              +' telefono_casa='+QuotedStr(StringReplace(txt_fono1.text,chr(34),'',[rfReplaceAll]))+','
              +' telefono_of='+QuotedStr(StringReplace(txt_fono2.text,chr(34),'',[rfReplaceAll]))+','
              +' tope_credito='+QuotedStr(StringReplace(txt_topeCredito.text,chr(34),'',[rfReplaceAll]))+','
              +' cdiario='+QuotedStr(StringReplace(txt_Consumos.text,chr(34),'',[rfReplaceAll]))+','
              +' nrotarjeta='+QuotedStr(StringReplace(txt_tarjeta.text,chr(34),'',[rfReplaceAll]))+','
              +' observaciones='+QuotedStr(StringReplace(txt_obs.text,chr(34),'',[rfReplaceAll]))+','
              +' razonbloq='+QuotedStr(StringReplace(txt_razonbloqueo.text,chr(34),'',[rfReplaceAll]))+','
              +' bloqueado='+tmp_bloq+','
              +' inibloq='+tmp_bloqini+','
              +' finbloq='+tmp_bloqfin+','
              +' id_centrocosto='+QuotedStr(txt_ID_cc.text)+','
              +' id_padre='+QuotedStr(txt_ID_padre.text)+','
              +' fecha_modificacion='+QuotedStr(FechaBD(date))+','
              +' sobregiro='+StrOKorNull(txt_sobregiro.text)+','
              +' tipo_puntaje='+StrOKorNull(TipoPuntaje)+','
              +' puntaje='+StrOKorNull(txtPuntaje.Text)+','
              +' cumple='+fechaCumple+','
              +' email='+StrOKorNull(correo)+', '
              +' socio='+tmp_socio+', '
              +' h_ini_bloqueo='+tmp_hini+', '
              +' h_fin_bloqueo='+tmp_hfin+', '
              +' fecha_bloqueo='+QuotedStr(fecha_bloqueo)+' '
              +' WHERE id_cliente='+txt_ID.text);
  end
Else
 begin
      Q1.sql.add(' UPDATE clientes SET'
              +' nombre='+QuotedStr(StringReplace(txt_nombre.text,chr(34),'',[rfReplaceAll]))+','
              +' rut='+QuotedStr(StringReplace(txt_rut.text,chr(34),'',[rfReplaceAll]))+','
              +' dv='+QuotedStr(StringReplace(txt_dv.text,chr(34),'',[rfReplaceAll]))+','
              +' actividad='+QuotedStr(StringReplace(txt_giro.text,chr(34),'',[rfReplaceAll]))+','
              +' direccion='+QuotedStr(StringReplace(txt_dire.text,chr(34),'',[rfReplaceAll]))+','
              +' comuna='+QuotedStr(cbx_comuna.Text)+','
              +' ciudad='+QuotedStr(cbx_ciudad.Text)+','
              +' telefono_casa='+QuotedStr(StringReplace(txt_fono1.text,chr(34),'',[rfReplaceAll]))+','
              +' telefono_of='+QuotedStr(StringReplace(txt_fono2.text,chr(34),'',[rfReplaceAll]))+','
              +' tope_credito='+QuotedStr(StringReplace(txt_topeCredito.text,chr(34),'',[rfReplaceAll]))+','
              +' cdiario='+QuotedStr(StringReplace(txt_Consumos.text,chr(34),'',[rfReplaceAll]))+','
              +' nrotarjeta='+QuotedStr(StringReplace(txt_tarjeta.text,chr(34),'',[rfReplaceAll]))+','
              +' observaciones='+QuotedStr(StringReplace(txt_obs.text,chr(34),'',[rfReplaceAll]))+','
              +' razonbloq='+QuotedStr(StringReplace(txt_razonbloqueo.text,chr(34),'',[rfReplaceAll]))+','
              +' bloqueado='+tmp_bloq+','
              +' inibloq='+tmp_bloqini+','
              +' finbloq='+tmp_bloqfin+','
              +' id_centrocosto='+QuotedStr(txt_ID_cc.text)+','
              +' id_padre='+QuotedStr(txt_ID_padre.text)+','
              +' fecha_modificacion='+QuotedStr(FechaBD(date))+','
              +' sobregiro='+StrOKorNull(txt_sobregiro.text)+','
              +' tipo_puntaje='+StrOKorNull(TipoPuntaje)+','
              +' puntaje='+StrOKorNull(txtPuntaje.Text)+','
              +' cumple='+fechaCumple+','
              +' email='+StrOKorNull(correo)+', '
              +' socio='+tmp_socio+', '
              +' h_ini_bloqueo='+tmp_hini+', '
              +' h_fin_bloqueo='+tmp_hfin+', '
              +' fecha_bloqueo='+QuotedStr(fecha_bloqueo)+' '
              +' WHERE id_cliente='+txt_ID.text);


 end;



         s:=q1.SQL.Text;

    Q1.ExecSQL;
    pnl_Empresa.Visible:=false;
    Page1.Enabled:=true;
    If Page1.ActivePageIndex=0 then begin
      If chk_Empresa.checked then
        sg1.cells[1,sg1.Row]:='('+txt_rut.text+'-'+txt_dv.text+') '+txt_nombre.text
      else
        sg3.cells[1,sg3.Row]:='('+txt_rut.text+'-'+txt_dv.text+') '+txt_nombre.text
    end else
      sg4.cells[1,sg4.Row]:='('+txt_rut.text+'-'+txt_dv.text+') '+txt_nombre.text;


  end;
   cboTipoPuntaje.KeyValue:=0;
   txtPuntaje.Text:='';
   txtE1.Text:='';
   txtE2.Text:='';
   FechaNacimiento.Date:=Date;
end;

procedure TfrmAdminClientes_v2.txt_topeCreditoKeyPress(Sender: TObject;
  var Key: Char);
begin
  If not (key in ['0'..'9',chr(8)]) then key:=chr(0);
end;

procedure TfrmAdminClientes_v2.Nuevo1Click(Sender: TObject);
begin

if txt_nombre.Enabled=false then
   txt_nombre.Enabled:=True;



  txt_ID.text:='';
  txt_ID_cc.text:='';
  txt_ID_padre.text:='';

  chk_nuevo.checked:=true;
  chk_Empresa.checked:=true;

  label_tipo.caption:='Empresa';

  txt_nombre.text:='';
  txt_rut.Text:='';
  txt_dv.Text:='';
  txt_giro.text:='';
  txt_dire.text:='';
  txt_comuna.text:='';
  txt_ciudad.text:='';
  txt_fono1.text:='';
  txt_fono2.text:='';
  txt_topeCredito.text:='';
  txt_obs.text:='';

  cbx_ciudad.KeyValue:='NULL';
  cbx_comuna.KeyValue:='NULL';

  chk_Indef.checked:=false;
  chk_Periodo.checked:=false;
  cal_desde.date:=date;
  cal_hasta.date:=date;
  txt_razonbloqueo.Text:='';

  chk_horario.Checked:=False;
  chk_horario.Visible:=True;
  hinicio.Visible:=True;
  hfin.Visible:=true;
  hinicio.Time:=Time;
  hfin.Time:=Time;

  txt_topeCredito.text:='';
  txt_Consumos.text:='';
  txt_tarjeta.text:='';

  txt_consumos.visible:=false;
  label_consumos.visible:=false;
  txt_tarjeta.visible:=false;
  label_tarjeta.visible:=false;
  btn_generar.visible:=false;

  txt_rut.enabled:=true;
  txt_dv.enabled:=true;
  txt_rut.color:=clWhite;
  txt_dv.color:=clWhite;
  txt_sobregiro.visible:=false;
  chk_socio.visible:=false;
  label_sobregiro.Visible:=false;
  txt_sobregiro.text:='';

  pnl_Empresa.Visible:=true;
  Page1.Enabled:=false;
 if txt_nombre.Enabled then
  txt_Nombre.setfocus;

  GrpPuntajes.Visible:=False;
end;

procedure TfrmAdminClientes_v2.sg2DblClick(Sender: TObject);
begin
  If trim(sg2.cells[0,sg2.row]) = '' then exit;

  txt_cc_ID.text:=sg2.Cells[0,sg2.row];
  txt_cc_IDClie.text:=sg1.Cells[0,sg1.row];

  Q1.SQL.clear;
  Q1.SQL.add('SELECT * FROM centro_costo WHERE id_centrocosto='+QuotedStr(txt_cc_ID.text)+' AND id_cliente = '+QuotedStr(txt_cc_IDClie.Text));
  Q1.open;

  If Q1.Eof then begin
    showmessage('Centro de Costo no se encuentra.');
    exit;
  end else begin
    txt_cc_nombre.Text:=Q1.fieldbyname('nombre').asstring;
    txt_cc_codigo.Text:=Q1.fieldbyname('codigo').asstring;

    txt_cc_codigo.enabled:=false;
    txt_cc_codigo.color:=clSilver;

    chk_cc_nuevo.Checked:=false;

    Page1.Enabled:=false;
    pnl_CentroCosto.visible:=true;
    txt_cc_Nombre.setfocus;
  end;
end;

procedure TfrmAdminClientes_v2.Button2Click(Sender: TObject);
begin
  pnl_CentroCosto.visible:=false;
  Page1.enabled:=true;
end;

procedure TfrmAdminClientes_v2.Button1Click(Sender: TObject);
var id:string;
begin
  If trim(txt_cc_Nombre.text) = '' then Begin
    showmessage('Debe Indicar el Nombre del Centro de Costo.');
    txt_cc_Nombre.setfocus;
    exit;
  end;

  If trim(txt_cc_codigo.Text) = '' then Begin
    showmessage('Debe Indicar el Codigo del Centro de Costo.');
    txt_cc_codigo.setfocus;
    exit;
  end;


  If chk_cc_nuevo.checked then begin

    Q1.sql.clear;
    Q1.sql.add('SELECT max(id_centrocosto) as new_id FROM centro_costo');
    Q1.Open;
    id:=IntToStr(Q1.fieldbyname('new_id').asinteger+1);

    Q1.sql.clear;
    Q1.sql.add(' INSERT INTO centro_costo (nombre,id_cliente,codigo,activo) VALUES ('
              + QuotedStr(StringReplace(txt_cc_nombre.text,chr(34),'',[rfReplaceAll]))+','
              + QuotedStr(StringReplace(txt_cc_IDClie.text,chr(34),'',[rfReplaceAll]))+','
              + QuotedStr(StringReplace(txt_cc_codigo.text,chr(34),'',[rfReplaceAll]))+','
              +'1)');

    Q1.ExecSQL;
    pnl_CentroCosto.Visible:=false;
    Page1.Enabled:=true;
    sg1Click(sender);
  end else begin // si esta en edicion
    Q1.sql.clear;
    Q1.sql.add(' UPDATE centro_costo SET'
              +' nombre='+QuotedStr(StringReplace(txt_cc_nombre.text,chr(34),'',[rfReplaceAll]))
              +' WHERE id_centrocosto='+txt_cc_ID.text);
    Q1.ExecSQL;
    pnl_CentroCosto.Visible:=false;
    Page1.Enabled:=true;
    sg2.cells[1,sg2.Row]:=txt_cc_nombre.text;
  end;

end;

procedure TfrmAdminClientes_v2.Nuevo2Click(Sender: TObject);
begin
  txt_cc_ID.text:='';
  txt_cc_IDClie.text:=sg1.cells[0,sg1.row];

  chk_cc_nuevo.checked:=true;

  txt_cc_nombre.text:='';

  txt_cc_codigo.Text:='';
  txt_cc_codigo.enabled:=true;
  txt_cc_codigo.color:=clWhite;


  pnl_CentroCosto.Visible:=true;
  Page1.Enabled:=false;
  txt_cc_Nombre.setfocus;
end;

procedure TfrmAdminClientes_v2.sg3DblClick(Sender: TObject);
begin
  MostrarEmpleado(sg3.cells[0,sg3.row],sg1.cells[0,sg1.row],sg2.cells[0,sg2.row]);
end;

procedure TfrmAdminClientes_v2.MostrarEmpleado(id_cliente,id_padre,id_cc:string);
var
  i:integer;
  s:string;
  fact:string;
  pag:string;
begin
  If trim(id_cliente) = '' then exit;

  txt_ID.text:=id_cliente;
  txt_ID_padre.Text:=id_padre;
  txt_ID_cc.text:=id_cc;

  {
  Se comenta hasta nuevo aviso
  01/02/2018
  by A.N.

  s:='select id_credito from credito_cliente where id_cliente='+txt_ID.Text
        +' and pagado=0';
  PQuery(Q1,s,'o','');
  if Q1.FieldByName('id_credito').AsString <> '' then begin
      ShowMessage('Este usuario, posee CREDITOS VIGENTES, sólo podra revisar sus datos, pero no editarlos');
      btn_guardar.Enabled:=False;
  end;
  }

  Q1.SQL.clear;
  Q1.SQL.add('SELECT * FROM clientes WHERE id_cliente = '+QuotedStr(txt_ID.Text)+' AND (activo=1 OR activo=0)');
  Q1.open;

  If Q1.Eof then begin
    showmessage('Cliente no se encuentra.');
    exit;
  end else begin
    grpPuntajes.Visible:=True;

    txt_nombre.Text:=Q1.fieldbyname('nombre').asstring;

    txt_dv.Text:=Q1.fieldbyname('dv').asstring;
    txt_giro.Text:=Q1.fieldbyname('actividad').asstring;
    txt_dire.Text:=Q1.fieldbyname('direccion').asstring;

    cbx_comuna.KeyValue:=FnBuscaIdComuna(Q1.fieldbyname('comuna').asstring);
    s:='select ciu_sec_codigo, ciu_sec_nombre from ciudad where ciu_sec_codigo='
        +QuotedStr(cbx_comuna.KeyValue);
    QCom.Close;
    QCom.SQL.Clear;
    QCom.SQL.Add(s);
    QCom.Open;

    cbx_ciudad.KeyValue:=FnBuscaIdCiudad(Q1.fieldbyname('ciudad').asstring);

    txt_fono1.Text:=Q1.fieldbyname('telefono_casa').asstring;
    txt_fono2.Text:=Q1.fieldbyname('telefono_of').asstring;
    txt_topeCredito.Text:=Q1.fieldbyname('tope_credito').asstring;
    txt_consumos.Text:=Q1.fieldbyname('cdiario').asstring;
    txt_tarjeta.text:=Q1.fieldbyname('nrotarjeta').asstring;
    Txt_RespTarjeta.Text:=Q1.fieldbyname('nrotarjeta').asstring;
    txt_obs.Text:=Q1.fieldbyname('observaciones').asstring;
    txt_razonbloqueo.Text:=Q1.fieldbyname('razonbloq').asstring;
    txt_sobregiro.text:=Q1.fieldbyname('sobregiro').asstring;

    If (trim(Q1.fieldbyname('bloqueado').asstring)='1') and  ((trim(Q1.fieldbyname('inibloq').asstring)='') or (trim(Q1.fieldbyname('finbloq').asstring)='')) then begin
      chk_Indef.checked:=true;
      chk_Periodo.checked:=false;
      cal_desde.Date:=date;
      cal_hasta.Date:=date;
    end
    else If (trim(Q1.fieldbyname('bloqueado').asstring)='1') and (trim(Q1.fieldbyname('inibloq').asstring)<>'') or (trim(Q1.fieldbyname('finbloq').asstring)<>'') then begin
      chk_Indef.checked:=false;
      chk_Periodo.checked:=true;
      cal_desde.date:=Q1.fieldbyname('inibloq').asdatetime;
      cal_hasta.date:=Q1.fieldbyname('finbloq').asdatetime;
    end
    else if (trim(Q1.fieldbyname('bloqueado').asstring)<>'1') then begin
      chk_Indef.checked:=false;
      chk_Periodo.checked:=false;
      cal_desde.date:=date;
      cal_hasta.date:=date;
    end;

    chk_nuevo.Checked:=false;
    chk_Empresa.checked:=false;

    label_tipo.caption:='Empleado';

    txt_consumos.visible:=true;
    label_consumos.visible:=true;
    txt_tarjeta.visible:=true;
    label_tarjeta.visible:=true;
    btn_generar.visible:=true;
    txt_sobregiro.Visible:=true;
    label_sobregiro.Visible:=true;

    chk_horario.Visible:=False;
    hinicio.Visible:=False;
    hfin.Visible:=False;

    Page1.Enabled:=false;
    txt_rut.enabled:=true;
    txt_dv.enabled:=true;
    txt_rut.color:=clWhite;
    txt_dv.color:=clWhite;

    pnl_Empresa.visible:=true;
     //Tipo puntaje cliente (cliente)
    if Q1.FieldByName('tipo_puntaje').asstring<>'' then
    begin
       cboTipoPuntaje.KeyValue:=Q1.FieldByName('tipo_puntaje').AsString;
       txtPuntaje.Text:=Q1.FIeldByname('puntaje').AsString;
    end;

    if Q1.FieldByname('cumple').AsString = '' then
        FechaNacimiento.Date:=date
    else
        FechaNacimiento.Date:=Q1.FieldByname('cumple').AsDateTime;

    for  i:=1 to Length(Q1.FieldByName('email').AsString) do
    begin
          if Copy(Q1.FieldByName('email').AsString,i,1)<>'@' then
             txtE1.Text:=Trim(txtE1.Text)+Copy(Q1.FieldByName('email').AsString,i,1)
          else
             Break;
    end;
    txtE2.Text:=Trim(txtE2.Text)+Copy(Q1.FieldByName('email').AsString,i+1,Length(Q1.FieldByName('email').AsString)-i);

 //   txt_Nombre.setfocus;
  end;

    QvalidaDeuda.SQL.clear;
    QvalidaDeuda.SQL.add('SELECT facturado, pagado FROM credito_cliente WHERE id_cliente='+QuotedStr(txt_ID.text)+';');
    QvalidaDeuda.open;

    if QvalidaDeuda.FieldByName('facturado').AsString <> '' then begin
    fact:= QvalidaDeuda.FieldByName('facturado').AsString;
    pag:=QvalidaDeuda.FieldByName('pagado').AsString;
    end;

  if ESCONDE_RUT then
   begin
    txt_rut.Text:=Q1.fieldbyname('id_cliente').asstring;
    txt_rut.Enabled:=False;
   end
   Else
    begin
    txt_rut.Text:=Q1.fieldbyname('rut').asstring;
    end;

    if (fact='0') or (pag='0') then begin
         txt_giro.SetFocus;
         txt_nombre.Enabled:= false;
         txt_rut.Enabled:= false;
         txt_dv.Enabled:= false;
    end;
end;

procedure TfrmAdminClientes_v2.Nuevo3Click(Sender: TObject);
begin

if txt_nombre.Enabled=false then
   txt_nombre.Enabled:=True;



FormatSettings.ShortDateFormat:='YYYY-MM-DD';
  txt_ID.text:='';
  txt_ID_cc.text:=sg2.cells[0,sg2.row];
  txt_ID_padre.text:=sg1.cells[0,sg1.row];

  if Trim(txt_ID_padre.text) = '' then begin
      ShowMessage('Debe crear primero la EMPRESA, para poder generar empleados');
      Exit;
  end;

  if Trim(txt_ID_cc.text) = '' then begin
      ShowMessage('Debe crear primero el CENTRO DE COSTO, para poder generar empleados');
      Exit;
  end;

  chk_nuevo.checked:=true;
  chk_Empresa.checked:=false;

  label_tipo.caption:='Empleado';

  txt_nombre.text:='';
  txt_rut.Text:='';
  txt_dv.Text:='';
  txt_giro.text:='';
  txt_dire.text:='';
  txt_comuna.text:='';
  txt_ciudad.text:='';
  txt_fono1.text:='';
  txt_fono2.text:='';

  cbx_ciudad.KeyValue:='NULL';
  cbx_comuna.KeyValue:='NULL';

  txt_topeCredito.text:='0';
  txt_Consumos.text:='1';
  txt_tarjeta.text:='';
  txt_obs.text:='';
  txt_sobregiro.text:='0';
  chk_socio.Checked:=false;

  txt_consumos.visible:=true;
  label_consumos.visible:=true;
  txt_tarjeta.visible:=true;
  label_tarjeta.visible:=true;
  btn_generar.visible:=true;

  chk_Indef.checked:=false;
  chk_Periodo.checked:=false;
  cal_desde.date:=date;
  cal_hasta.date:=date;
  txt_razonbloqueo.Text:='';

  chk_horario.Checked:=False;
  chk_horario.Visible:=False;
  hinicio.Visible:=False;
  hfin.Visible:=false;

  txt_rut.enabled:=true;
  txt_dv.enabled:=true;
  txt_rut.color:=clWhite;
  txt_dv.color:=clWhite;
  txt_sobregiro.visible:=true;
  //chk_socio.visible:=true;
  label_sobregiro.visible:=true;

  if ESCONDE_RUT then
   begin
     q1.Close;
     Q1.SQL.clear;
     Q1.SQL.add('SELECT max(id_cliente) as maximo from clientes');
     Q1.open;

     txt_rut.Text:=IntToStr(Q1.FieldByName('maximo').AsInteger+1);

     txt_rut.Enabled:=False;
     txt_dv.Visible:=False;
     Label6.Caption:='Código';
     Label7.Visible:=False;
   end;

  pnl_Empresa.Visible:=true;
  Page1.Enabled:=false;
if txt_nombre.Enabled then
  txt_Nombre.setfocus;

end;

procedure TfrmAdminClientes_v2.btn_generarClick(Sender: TObject);
var
nro,s:String;
begin
   if txt_tarjeta.text='' then
     txt_tarjeta.text:=txt_rut.text+'001'
   else
   begin
     nro:=txt_tarjeta.text;
     nro:=nro[length(nro)-2]+nro[length(nro)-1]+nro[length(nro)];
     nro:=inttostr(strtoint(nro)+1);
     while Length(nro)<3 do
       nro:='0'+nro;
     txt_tarjeta.text:=txt_Rut.text+nro;
   end;

   if trim(txt_tarjeta.text) <> '' then begin
       s:='select nrotarjeta from clientes where nrotarjeta = '+trim(txt_tarjeta.text);
       Q1.Close;
       Q1.SQL.Clear;
       Q1.SQL.Add(s);
       Q1.Open;
       QvalidaDeuda.Close;
       if not Q1.Eof then begin
           ShowMessage('Este Número de Tarjeta, ya existe en nuestros registros.'+chr(13)
                        +'Favor intentelo nuevamente');
           txt_tarjeta.SetFocus;
           Exit;
       end;
   end;
end;

procedure TfrmAdminClientes_v2.Nueva1Click(Sender: TObject);
begin

if txt_nombre.Enabled=false then
   txt_nombre.Enabled:=True;


  FormatSettings.ShortDateFormat:='YYYY-MM-DD';
  txt_ID.text:='';
  txt_ID_cc.text:='';
  txt_ID_padre.text:='';

  chk_nuevo.checked:=true;
  chk_Empresa.checked:=false;

  label_tipo.caption:='Persona';

  txt_nombre.text:='';
  txt_rut.Text:='';
  txt_dv.Text:='';
  txt_giro.text:='';
  txt_dire.text:='';
  txt_comuna.text:='';
  txt_ciudad.text:='';
  txt_fono1.text:='';
  txt_fono2.text:='';
  txt_topeCredito.text:='';
  txt_obs.text:='';

  cbx_ciudad.KeyValue:='NULL';
  cbx_comuna.KeyValue:='NULL';

  chk_Indef.checked:=false;
  chk_Periodo.checked:=false;
  cal_desde.date:=date;
  cal_hasta.date:=date;
  txt_razonbloqueo.Text:='';

  chk_horario.Checked:=False;
  chk_horario.Visible:=False;
  hinicio.Visible:=False;
  hfin.Visible:=false;

  txt_topeCredito.text:='0';
  txt_Consumos.text:='1';
  txt_tarjeta.text:='';

  txt_consumos.visible:=true;
  label_consumos.visible:=true;
  txt_tarjeta.visible:=true;
  label_tarjeta.visible:=true;
  btn_generar.visible:=true;

  txt_rut.enabled:=true;
  txt_dv.enabled:=true;
  txt_rut.color:=clWhite;
  txt_dv.color:=clWhite;
  txt_sobregiro.visible:=true;
  //chk_socio.visible:=true;
  label_sobregiro.visible:=true;
  txt_sobregiro.text:='';

  if ESCONDE_RUT then
   begin
     q1.Close;
     Q1.SQL.clear;
     Q1.SQL.add('SELECT max(id_cliente) as maximo from clientes');
     Q1.open;

     txt_rut.Text:=IntToStr(Q1.FieldByName('maximo').AsInteger+1);

     txt_rut.Enabled:=False;
     txt_dv.Visible:=False;
     Label6.Caption:='Código';
     Label7.Visible:=False;
   end;

  pnl_Empresa.Visible:=true;
  Page1.Enabled:=false;
 if txt_nombre.Enabled then
  txt_Nombre.setfocus;

end;

procedure TfrmAdminClientes_v2.Page1Change(Sender: TObject);
begin
  If Page1.ActivePage.PageIndex=0 then begin
    CargarEmpresas;
  end else begin
    CargarPersonas;
  end;

  txt_busca_empresa.text:='';
  txt_busca_cc.text:='';
  txt_busca_empleado.text:='';
  txt_busca_persona.text:='';

end;

procedure TfrmAdminClientes_v2.sg4DblClick(Sender: TObject);
begin
  cboTipoPuntaje.Enabled:=True;
  QTipoPuntaje.Active:=True;
  cboTipoPuntaje.KeyValue:=0;
  txtPuntaje.Text:='';
  txtE1.Text:='';
  txtE2.Text:='';
  FechaNacimiento.Date:=Date;
  MostrarPersona(trim(sg4.cells[0,sg4.row]));
end;

procedure TfrmAdminClientes_v2.MostrarPersona(id_cliente:string);
var
  i:integer;
  s:string;
begin
  If trim(id_cliente) = '' then exit;

  txt_ID.text:=id_cliente;
  txt_ID_padre.Text:='';
  txt_ID_cc.text:='';

  q1.Close;
  Q1.SQL.clear;
  Q1.SQL.add('SELECT * FROM clientes WHERE id_cliente = '+QuotedStr(txt_ID.Text)+' AND (activo=1 OR activo=0)');
  s:=Q1.SQL.Text;
  Q1.open;

  If Q1.Eof then begin
    showmessage('Cliente no se encuentra.');
    exit;
  end else begin
    txt_nombre.Text:=Q1.fieldbyname('nombre').asstring;
    txt_ID_padre.Text:=Q1.fieldbyname('id_padre').asstring;
    txt_dv.Text:=Q1.fieldbyname('dv').asstring;
    txt_giro.Text:=Q1.fieldbyname('actividad').asstring;
    txt_dire.Text:=Q1.fieldbyname('direccion').asstring;
    txt_id_cc.Text:=Q1.fieldbyname('id_centrocosto').asstring;
    txt_fono1.Text:=Q1.fieldbyname('telefono_casa').asstring;
    txt_fono2.Text:=Q1.fieldbyname('telefono_of').asstring;
    txt_topeCredito.Text:=Q1.fieldbyname('tope_credito').asstring;
    txt_consumos.Text:=Q1.fieldbyname('cdiario').asstring;
    txt_tarjeta.text:=Q1.fieldbyname('nrotarjeta').asstring;
    txt_obs.Text:=Q1.fieldbyname('observaciones').asstring;
    txt_razonbloqueo.Text:=Q1.fieldbyname('razonbloq').asstring;
    txt_sobregiro.text:=Q1.fieldbyname('sobregiro').asstring;

  //  cbx_comuna.KeyValue:=FnBuscaIdComuna(Q1.fieldbyname('comuna').asstring);

    cbx_comuna.KeyValue:=FnBuscaIdComuna(Q1.fieldbyname('comuna').asstring);
    s:='select ciu_sec_codigo, ciu_sec_nombre from ciudad where ciu_sec_codigo='
        +QuotedStr(cbx_comuna.KeyValue);
    QCom.Close;
    QCom.SQL.Clear;
    QCom.SQL.Add(s);
    QCom.Open;

    cbx_ciudad.KeyValue:=FnBuscaIdCiudad(Q1.fieldbyname('ciudad').asstring);

    If Q1.fieldbyname('socio').asstring='1' then
      chk_socio.checked:=true
    else
      chk_socio.checked:=false;


    If (trim(Q1.fieldbyname('bloqueado').asstring)='1') and  ((trim(Q1.fieldbyname('inibloq').asstring)='') or (trim(Q1.fieldbyname('finbloq').asstring)='')) then begin
      chk_Indef.checked:=true;
      chk_Periodo.checked:=false;
      cal_desde.Date:=date;
      cal_hasta.Date:=date;
    end
    else If (trim(Q1.fieldbyname('bloqueado').asstring)='1') and (trim(Q1.fieldbyname('inibloq').asstring)<>'') or (trim(Q1.fieldbyname('finbloq').asstring)<>'') then begin
      chk_Indef.checked:=false;
      chk_Periodo.checked:=true;
      cal_desde.date:=Q1.fieldbyname('inibloq').asdatetime;
      cal_hasta.date:=Q1.fieldbyname('finbloq').asdatetime;
    end
    else if (trim(Q1.fieldbyname('bloqueado').asstring)<>'1') then begin
      chk_Indef.checked:=false;
      chk_Periodo.checked:=false;
      cal_desde.date:=date;//Q1.fieldbyname('inibloq').asdatetime;
      cal_hasta.date:=date;//Q1.fieldbyname('finbloq').asdatetime;
    end;

    chk_nuevo.Checked:=false;
    chk_Empresa.checked:=false;

    label_tipo.caption:='Persona';

    txt_consumos.visible:=true;
    label_consumos.visible:=true;
    txt_tarjeta.visible:=true;
    label_tarjeta.visible:=true;
    btn_generar.visible:=true;
    txt_sobregiro.visible:=true;
    //chk_socio.visible:=true;
    label_sobregiro.Visible:=true;

    chk_horario.Visible:=False;
    hinicio.Visible:=False;
    hfin.Visible:=False;

    Page1.Enabled:=false;
    txt_rut.enabled:=true;
    txt_dv.enabled:=true;
    txt_rut.color:=clWhite;
    txt_dv.color:=clWhite;

    pnl_Empresa.visible:=true;

if ESCONDE_RUT then
   begin
    txt_rut.Text:=Q1.fieldbyname('id_cliente').asstring;
    txt_rut.Enabled:=False;
   end
  Else
   begin
    txt_rut.Text:=Q1.fieldbyname('rut').asstring;
   end;
    //Tipo puntaje cliente (cliente)
    if Q1.FieldByName('tipo_puntaje').asstring<>'' then
    begin
       cboTipoPuntaje.KeyValue:=Q1.FieldByName('tipo_puntaje').asstring;
       txtPuntaje.Text:=Q1.FieldByName('puntaje').asstring;
    end;
    grpPuntajes.Visible:=True;

    if Q1.FieldByName('cumple').AsString = '' then
       FechaNacimiento.DateTime:=Date
    else
       FechaNacimiento.DateTime:=Q1.FieldByName('cumple').asdatetime;
       
    for  i:=1 to Length(Q1.FieldByName('email').AsString) do
    begin
          if Copy(Q1.FieldByName('email').AsString,i,1)<>'@' then
             txtE1.Text:=Trim(txtE1.Text)+Copy(Q1.FieldByName('email').AsString,i,1)
          else
             Break;
    end;
    txtE2.Text:=Trim(txtE2.Text)+Copy(Q1.FieldByName('email').AsString,i+1,Length(Q1.FieldByName('email').AsString)-i);

  if txt_nombre.Enabled then    
    txt_Nombre.setfocus;
  end;

end;

procedure TfrmAdminClientes_v2.sg4MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var colu,rowa:integer;
begin
  Sg4.MouseToCell(X, Y, Colu, Rowa);
  If rowa <> -1 then sg4.row:=rowa;
end;

procedure TfrmAdminClientes_v2.Eliminar2Click(Sender: TObject);
var
   s:string;
begin
  Q1.sql.clear;
  Q1.sql.add(' SELECT * FROM clientes'
            +' WHERE id_centrocosto='+sg2.cells[0,sg2.row]+' AND (activo=1 OR activo=0)');
  s:=Q1.SQL.Text;
  Q1.open;

  if not (Q1.Eof) then begin
    showmessage('No se puede eliminar centro de costo pues tiene Empleados relacionados.');
    exit;
  end;

  Q1.sql.clear;
  Q1.sql.add(' SELECT * FROM credito_cliente '
            +' WHERE id_centrocosto='+sg2.cells[0,sg2.row]
            +' AND (facturado=0 OR pagado=0)');
  Q1.open;

  if not (Q1.Eof) then begin
    showmessage('No se puede eliminar centro de costo pues '+chr(13)+'tiene créditos pendientes relacionados.');
    exit;
  end;

  if (MessageDlg('Va a eliminar un Centro de Costo, ¿Esta seguro?', mtConfirmation, [mbYes, mbNo], 0) = mrYes ) then begin
    Q1.sql.clear;
    Q1.sql.add(' UPDATE Centro_costo SET activo=0 '
              +' WHERE id_centroCosto='+sg2.cells[0,sg2.row]);
    Q1.ExecSQL;
    sg1Click(sender);
  end;

end;

procedure TfrmAdminClientes_v2.Eliminar3Click(Sender: TObject);
begin
  Q1.sql.clear;
  Q1.sql.add(' SELECT * FROM credito_cliente'
            +' WHERE id_cliente='+sg3.cells[0,sg3.row]
            +' AND (facturado=0 OR pagado=0)');
  Q1.open;

  if not Q1.eof then begin
      //showmessage('No se pueden eliminar Empleados que '+chr(13)+'tengan créditos pendientes.');
      //exit;
      if (MessageDlg('Va a eliminar un Empleado que tiene '+chr(13)
                    +'créditos pendientes, ¿Esta seguro?', mtConfirmation, [mbYes, mbNo], 0) = mrYes ) then begin
          Q1.sql.clear;
          Q1.sql.add(' UPDATE clientes SET activo=0'
                    +' WHERE id_cliente='+sg3.cells[0,sg3.row]);
          Q1.ExecSQL;
          sg2Click(sender);
          Exit;
      end
      else
          Exit;
  end;

  if (MessageDlg('Va a eliminar un Empleado, ¿Esta seguro?', mtConfirmation, [mbYes, mbNo], 0) = mrYes ) then begin
    Q1.sql.clear;
    Q1.sql.add(' UPDATE clientes SET activo=0'
              +' WHERE id_cliente='+sg3.cells[0,sg3.row]);
    Q1.ExecSQL;
    sg2Click(sender);
    Exit;
  end;
end;

procedure TfrmAdminClientes_v2.Eliminar1Click(Sender: TObject);
var
   DejeInactivo:boolean;
begin
  DejeInactivo:=false;
  Q1.sql.clear;
  Q1.sql.add(' SELECT * FROM credito_cliente'
            +' WHERE id_cliente='+sg1.cells[0,sg1.row]
            +' AND (facturado=0 OR pagado=0)');
  Q1.open;

  if not Q1.Eof then begin
    showmessage('No se puede eliminar esta Empresa. '+chr(13)+'Contiene créditos pendientes relacionados.');
    exit;
  end;

  Q1.sql.clear;
  Q1.sql.add(' SELECT * FROM clientes'
            +' WHERE id_padre='+sg1.cells[0,sg1.row]
            +' AND (activo=1 OR activo=0)');
  Q1.open;

  if not Q1.Eof then begin
    DejeInactivo:=True;
    if (MessageDlg('La Empresa, contiene clientes asociados. Sólo podrá BLOQUEARLA.'+chr(13)
                   +'¿Esta seguro de bloquear la Empresa?', mtConfirmation, [mbYes, mbNo], 0) = mrYes ) then begin
            Q1.sql.clear;
            Q1.sql.add(' UPDATE clientes SET activo=0 '
              +' WHERE id_cliente='+sg1.cells[0,sg1.row]);
            Q1.ExecSQL;
    end
  end;

  {Q1.sql.clear;
  Q1.sql.add(' SELECT * FROM centro_costo'
            +' WHERE id_cliente='+sg1.cells[0,sg1.row]
            +' AND (activo=1 OR activo=0)');
  Q1.open;
  if not Q1.Eof then begin
    showmessage('No se puede eliminar esta Empresa. '+chr(13)+'Contiene centros de costo relacionados.');
    exit;
  end;}

  if Not DejeInactivo then
          if (MessageDlg('Va a eliminar una Empresa, ¿Esta seguro?', mtConfirmation, [mbYes, mbNo], 0) = mrYes ) then begin
                    Q1.sql.clear;
                    Q1.sql.add(' delete from clientes '
                              +' WHERE id_cliente='+sg1.cells[0,sg1.row]);
                    Q1.ExecSQL;
          end;

  CargarEmpresas;

end;

procedure TfrmAdminClientes_v2.PopupEmpresaPopup(Sender: TObject);
begin
  If trim(sg1.cells[0,sg1.row])='' then begin
    Eliminar1.Enabled:=false;
    Activar.enabled:=false;
    exit;
  end;

  {
  If sg1.CellFont[1,sg1.row].Style=lbl_tachado.font.Style then begin
    Activar.enabled:=true;
    Eliminar1.Enabled:=false;
  end else begin
    Activar.enabled:=false;
    Eliminar1.Enabled:=true;
  end;
  }

  grpPuntajes.Visible:=False;

end;

procedure TfrmAdminClientes_v2.PopupCCPopup(Sender: TObject);
begin
  If trim(sg2.cells[0,sg2.row])='' then
    Eliminar2.Enabled:=false
  else
    Eliminar2.Enabled:=true;

  If trim(sg1.cells[0,sg1.row])='' then
    Nuevo2.Enabled:=false
  else
    Nuevo2.Enabled:=true;

    
end;

procedure TfrmAdminClientes_v2.PopupEmpleado1Popup(Sender: TObject);
begin
  If trim(sg3.cells[0,sg3.row])='' then
    Eliminar3.Enabled:=false
  else
    Eliminar3.Enabled:=true;

  If trim(sg2.cells[0,sg2.row])='' then
    Nuevo3.Enabled:=false
  else
    Nuevo3.Enabled:=true;

  {
  If trim(sg3.cells[0,sg3.row])='' then
    Cortar3.Enabled:=false
  else
    Cortar3.Enabled:=true;

  If txt_id_memory.text='' then
    Pegar3.Enabled:=false
  else begin
    If (trim(sg1.cells[0,sg1.row])='') or ((trim(sg2.cells[0,sg2.row])='')) then
      Pegar3.Enabled:=false
    else
      Pegar3.Enabled:=true;
  end;
  }
  
  grpPuntajes.Visible:=True;
end;

procedure TfrmAdminClientes_v2.PopupPersonaPopup(Sender: TObject);
begin
  If trim(sg4.cells[0,sg4.row])='' then
    Eliminar4.Enabled:=false
  else
    Eliminar4.Enabled:=true;

  {
  If trim(sg4.cells[0,sg4.row])='' then
    Cortar4.Enabled:=false
  else
    Cortar4.Enabled:=true;

  If txt_id_memory.text='' then
    Pegar4.Enabled:=false
  else
    Pegar4.Enabled:=true;
  }



  grpPuntajes.Visible:=True;
end;

procedure TfrmAdminClientes_v2.Eliminar4Click(Sender: TObject);
begin
  Q1.sql.clear;
  Q1.sql.add(' SELECT * FROM credito_cliente'
            +' WHERE id_cliente='+sg4.cells[0,sg4.row]
            +' AND (facturado=0 OR pagado=0)');
  Q1.open;

  if not Q1.eof then begin
    showmessage('No se pueden eliminar Personas que '+chr(13)+'tengan créditos pendientes.');
    exit;
  end;

  if (MessageDlg('Va a eliminar una Persona, ¿Esta seguro?', mtConfirmation, [mbYes, mbNo], 0) = mrYes ) then begin
    Q1.sql.clear;
    Q1.sql.add(' UPDATE clientes SET activo=0'
              +' WHERE id_cliente='+sg4.cells[0,sg4.row]);
    Q1.ExecSQL;
    CargarPersonas;
  end;
end;

procedure TfrmAdminClientes_v2.Cortar3Click(Sender: TObject);
begin
  txt_ID_Memory.text:=sg3.cells[0,sg3.row];
  txt_ID_Padre_Memory.text:=sg1.cells[0,sg1.row];
end;

procedure TfrmAdminClientes_v2.Pegar3Click(Sender: TObject);
label fin;
begin

  If trim(sg1.cells[0,sg1.row])<>trim(txt_ID_Padre_Memory.text) then begin
    Q1.sql.clear;
    Q1.SQL.add('SELECT id_convenio, nombre from convenio WHERE id_cliente='+QuotedStr(sg1.cells[0,sg1.row])+' AND bloqueado=0');
    Q1.open;
    CreaGrillaID(sg_convenio,Q1, 0, 250);

    Q1.sql.clear;
    Q1.SQL.add('SELECT DISTINCT(tope_credito),tope_credito as tope FROM clientes WHERE id_padre='+QuotedStr(sg1.cells[0,sg1.row])+' ORDER BY tope');
    Q1.open;
    CreaGrillaID(sg_consumos,Q1, 0, 172);

    Q1.sql.clear;
    Q1.SQL.add('SELECT tope_credito FROM clientes WHERE id_cliente='+QuotedStr(txt_ID_Memory.text));
    Q1.open;

    If trim(Q1.fieldbyname('tope_credito').asstring)<>'' then
      txt_consumo_convenio.text:=trim(Q1.fieldbyname('tope_credito').asstring)
    else
      txt_consumo_convenio.text:='0';

    lbl_Convenio.caption:=sg1.Cells[1,sg1.row];
    pnl_Convenio.visible:=true;
    Page1.Enabled:=false;
    exit;
  end;

  Q1.SQL.clear;
  Q1.sql.add(' UPDATE clientes SET'
            +' id_padre='+QuotedStr(sg1.Cells[0,sg1.row])+', '
            +' id_centrocosto='+QuotedStr(sg2.Cells[0,sg2.row])+','
            +' tipo='+QuotedStr('Empleado')
            +' WHERE id_cliente='+QuotedStr(txt_id_memory.Text));
  Q1.ExecSQL;

  sg2Click(sender);

  txt_Id_Memory.text:='';
  txt_ID_Padre_Memory.text:='';
end;

procedure TfrmAdminClientes_v2.BuscarTextoGrilla(grilla:TStringGrid;Columna:integer;Cadena:string);
var i,j:integer;
    ok:boolean;
Begin
  ok:=false;
  i:=0;
  While not ok do begin
    If length(cadena)>length(grilla.cells[columna,i]) then begin
      ok:=true
    end else If length(cadena)=length(grilla.cells[columna,i]) then begin
      If uppercase(cadena)=uppercase(grilla.cells[columna,i]) then begin
        grilla.row:=i;
        ok:=true;
      end
    end else begin
      For j:=1 to (length(grilla.cells[columna,i])-length(cadena))+1 do begin
        If uppercase(cadena)=uppercase(Copy(grilla.cells[columna,i],j,length(cadena))) then begin
          grilla.row:=i;
          ok:=true;
        end
      end;
    end;

    inc(i);
    If i=grilla.RowCount then ok:=true
  end;
end;

procedure TfrmAdminClientes_v2.txt_busca_ccChange(Sender: TObject);
begin
  BuscarTextoGrilla(sg2,1,txt_busca_cc.Text);
end;

procedure TfrmAdminClientes_v2.txt_busca_empleadoChange(Sender: TObject);
begin
  BuscarTextoGrilla(sg3,1,txt_busca_empleado.Text);
end;

procedure TfrmAdminClientes_v2.txt_busca_personaChange(Sender: TObject);
begin
  BuscarTextoGrilla(sg4,1,txt_busca_persona.Text);
end;

procedure TfrmAdminClientes_v2.txt_busca_empresaChange(Sender: TObject);
begin
    BuscarTextoGrilla(sg1,1,txt_busca_empresa.Text);
end;

procedure TfrmAdminClientes_v2.Button3Click(Sender: TObject);
begin
  close;
end;

procedure TfrmAdminClientes_v2.Button4Click(Sender: TObject);
var s1,s2: string;
label fin;
begin
  If trim(sg_convenio.Cells[0,sg_convenio.row])='' then begin
    s1:='NULL';
    If Application.messageBox('No hay un convenio seleccionado. Si elige SI deberá asignarle un convenio'+chr(13)
                             +'mas tarde con el administrador de Convenios.'+chr(13)+chr(13)
                             +'¿Grabarlo de todas formas?','Advertencia',mb_YesNo)=IdNo then goto fin;
  end
  else s1:=QuotedStr(trim(sg_convenio.Cells[0,sg_convenio.row]));

  If trim(txt_consumo_convenio.Text)='' then
    s2:='0'
  else
    s2:=QuotedStr(trim(txt_consumo_convenio.Text));

  Q1.SQL.clear;
  Q1.sql.add(' UPDATE clientes SET'
            +' id_padre='+QuotedStr(sg1.Cells[0,sg1.row])+', '
            +' id_centrocosto='+QuotedStr(sg2.Cells[0,sg2.row])+','
            +' id_convenio='+s1+','
            +' tope_credito='+s2+','
            +' tipo='+QuotedStr('Empleado')
            +' WHERE id_cliente='+QuotedStr(txt_id_memory.Text));
  Q1.ExecSQL;

  sg2Click(sender);

fin:
  txt_ID_Padre_memory.text:='';
  txt_ID_Memory.text:='';
  pnl_Convenio.visible:=false;
  Page1.Enabled:=true;
end;

procedure TfrmAdminClientes_v2.Button5Click(Sender: TObject);
begin
  txt_ID_Padre_memory.text:='';
  txt_ID_Memory.text:='';
  pnl_Convenio.visible:=false;
  Page1.Enabled:=true;
end;

procedure TfrmAdminClientes_v2.sg_consumosClick(Sender: TObject);
begin
  If sg_consumos.RowCount>=1 then
    txt_consumo_convenio.text:=sg_consumos.cells[1,sg_consumos.row]
  else
    txt_consumo_convenio.text:='0';
end;

procedure TfrmAdminClientes_v2.Cortar4Click(Sender: TObject);
begin
  txt_ID_Memory.text:=sg4.cells[0,sg4.row];
  txt_ID_Padre_Memory.text:='SinPadre';
end;

procedure TfrmAdminClientes_v2.Pegar4Click(Sender: TObject);
begin
  Q1.SQL.clear;
  Q1.sql.add(' UPDATE clientes SET'
            +' id_padre=NULL,'
            +' id_centrocosto=NULL,'
            +' tipo='+QuotedStr('Persona')
            +' WHERE id_cliente='+QuotedStr(txt_id_memory.Text));
  Q1.ExecSQL;

  CargarPersonas;

  txt_Id_Memory.text:='';
  txt_ID_Padre_Memory.text:='';
end;

procedure TfrmAdminClientes_v2.txt_consumo_convenioKeyPress(
  Sender: TObject; var Key: Char);
begin
  If not (key in ['0'..'9',chr(8)]) then key:=chr(0);
end;

procedure TfrmAdminClientes_v2.txt_consumosKeyPress(Sender: TObject;
  var Key: Char);
begin
  If not (key in ['0'..'9',chr(8)]) then key:=chr(0);
end;

procedure TfrmAdminClientes_v2.txt_rutKeyPress(Sender: TObject;
  var Key: Char);
begin
 If not (key in ['0'..'9',chr(8)]) then key:=chr(0);
end;

procedure TfrmAdminClientes_v2.chk_busca1Click(Sender: TObject);
begin
  txt_busca.SetFocus;
  lbl_busca.caption:='Empresa';
  txt_busca.MaxLength:=40;
end;

procedure TfrmAdminClientes_v2.chk_busca2Click(Sender: TObject);
begin
  txt_busca.SetFocus;
  lbl_busca.caption:='Persona';
  txt_busca.MaxLength:=40;
end;

procedure TfrmAdminClientes_v2.chk_busca3Click(Sender: TObject);
begin
  txt_busca.SetFocus;

 if ESCONDE_RUT then
   lbl_busca.caption:='Código'
Else
   lbl_busca.caption:='Rut';

  txt_busca.text:='';
  txt_busca.MaxLength:=8;
end;

procedure TfrmAdminClientes_v2.chk_busca4Click(Sender: TObject);
begin
  txt_busca.SetFocus;
  lbl_busca.caption:='Nº Tarjeta';
  txt_busca.MaxLength:=50;
end;

procedure TfrmAdminClientes_v2.chk_busca5Click(Sender: TObject);
begin
  txt_busca.SetFocus;
  lbl_busca.caption:='Nombre Centro Costo';
  txt_busca.MaxLength:=50;
end;

procedure TfrmAdminClientes_v2.chk_busca6Click(Sender: TObject);
begin
  txt_busca.SetFocus;
  lbl_busca.caption:='Código Centro Costo';
  txt_busca.MaxLength:=25;
end;

procedure TfrmAdminClientes_v2.Button7Click(Sender: TObject);
begin
  pnl_busqueda.Visible:=false;
  Page1.enabled:=true;
end;

procedure TfrmAdminClientes_v2.BitBtn1Click(Sender: TObject);
begin
if pnl_Empresa.Visible=true then
   pnl_Empresa.Visible:=False;

  pnl_busqueda.Visible:=true;
  Page1.enabled:=false;
  txt_busca.Text:='';
  txt_busca.setfocus;
end;

procedure TfrmAdminClientes_v2.Button6Click(Sender: TObject);
var s:string;
begin
  If chk_busca2.Checked then begin
    Q1.SQL.clear;
    s:=' SELECT c1.id_cliente,concat(c1.nombre,'+QuotedStr('[')+',c1.rut,'+QuotedStr('-')+',c1.dv,'+QuotedStr(']')+','+QuotedStr('(')+',c2.nombre,'+QuotedStr(')')+') as nombre '
      +' FROM clientes c1 inner join clientes c2 '
      +' on c1.id_padre=c2.id_cliente '
      +' WHERE (c1.tipo='+QuotedStr('Empleado')+') and c1.activo=1 and c1.nombre like '+QuotedStr('%'+trim(txt_busca.text)+'%')
      +' UNION '
      +' SELECT c1.id_cliente,concat(c1.nombre,'+QuotedStr('[')+',c1.rut,'+QuotedStr('-')+',c1.dv,'+QuotedStr(']')+','+QuotedStr('(')+','+QuotedStr('(Persona Natural)')+') as nombre '
      +' FROM clientes c1 '
      +' WHERE (c1.tipo='+QuotedStr('Persona')+') and c1.activo=1 and c1.nombre like '+QuotedStr('%'+trim(txt_busca.text)+'%')
      +' ORDER BY nombre';
    Q1.sql.add(s);
    Q1.open;

    If not Q1.eof then begin
      LimpiaGrilla(sg_busca);
      CreaGrillaID(sg_busca,Q1,-1,510);
      ultima_busqueda:='Persona';
    end else begin
      showmessage('NO SE ENCONTRARON COINCIDENCIAS.');
    end;

  end;

  If chk_busca3.Checked then begin
    Q1.SQL.clear;
  if ESCONDE_RUT=True then
   begin
    s:=' SELECT c1.id_cliente,concat(c1.nombre,'+QuotedStr('[')+',c1.rut,'+QuotedStr('-')+',c1.dv,'+QuotedStr(']')+','+QuotedStr('(')+',c2.nombre,'+QuotedStr(')')+') as nombre '
      +' FROM clientes c1 inner join clientes c2 '
      +' on c1.id_padre=c2.id_cliente '
      +' WHERE (c1.tipo='+QuotedStr('Empleado')+') and c1.activo=1 and c1.id_cliente like '+QuotedStr('%'+trim(txt_busca.text)+'%')
      +' UNION '
      +' SELECT c1.id_cliente,concat(c1.nombre,'+QuotedStr('[')+',c1.rut,'+QuotedStr('-')+',c1.dv,'+QuotedStr(']')+','+QuotedStr('(')+','+QuotedStr(' (Persona Natural)')+') as nombre '
      +' FROM clientes c1 '
      +' WHERE (c1.tipo='+QuotedStr('Persona')+') and c1.activo=1 and c1.id_cliente like '+QuotedStr('%'+trim(txt_busca.text)+'%')
      +' ORDER BY nombre';
   end
  Else
   Begin
    s:=' SELECT c1.id_cliente,concat(c1.nombre,'+QuotedStr(' [')+',c1.rut,'+QuotedStr('-')+',c1.dv,'+QuotedStr(']')+','+QuotedStr('(')+',c2.nombre,'+QuotedStr(')')+') as nombre '
      +' FROM clientes c1 inner join clientes c2 '
      +' on c1.id_padre=c2.id_cliente '
      +' WHERE (c1.tipo='+QuotedStr('Empleado')+') and c1.activo=1 and c1.rut like '+QuotedStr('%'+trim(txt_busca.text)+'%')
      +' UNION '
      +' SELECT c1.id_cliente,concat(c1.nombre,'+QuotedStr('[')+',c1.rut,'+QuotedStr('-')+',c1.dv,'+QuotedStr(']')+','+QuotedStr(' (')+','+QuotedStr(' (Persona Natural)')+') as nombre '
      +' FROM clientes c1 '
      +' WHERE (c1.tipo='+QuotedStr('Persona')+') and c1.activo=1 and c1.rut like '+QuotedStr('%'+trim(txt_busca.text)+'%')
      +' ORDER BY nombre';
   End;
    Q1.sql.add(s);
    Q1.open;

    If not Q1.eof then begin
      LimpiaGrilla(sg_busca);
      CreaGrillaID(sg_busca,Q1,-1,510);
      ultima_busqueda:='Persona';
    end else begin
      showmessage('NO SE ENCONTRARON COINCIDENCIAS.');
    end;
  end;

  If chk_busca4.Checked then begin
    Q1.SQL.clear;
    s:=' SELECT c1.id_cliente,concat(c1.nombre,'+QuotedStr('[')+',c1.rut,'+QuotedStr('-')+',c1.dv,'+QuotedStr(']')+','+QuotedStr('[')+',c1.nrotarjeta,'+QuotedStr(']')+','+QuotedStr(' (')+',c2.nombre,'+QuotedStr(')')+') as nombre '
      +' FROM clientes c1 inner join clientes c2 '
      +' on c1.id_padre=c2.id_cliente '
      +' WHERE (c1.tipo='+QuotedStr('Empleado')+') and c1.activo=1 and c1.nrotarjeta like '+QuotedStr('%'+trim(txt_busca.text)+'%')
      +' UNION '
      +' SELECT c1.id_cliente,concat(c1.nombre,'+QuotedStr(' [')+',c1.rut,'+QuotedStr('-')+',c1.dv,'+QuotedStr(']')+','+QuotedStr(' [')+',c1.nrotarjeta,'+QuotedStr(']')+','+QuotedStr(' (')+','+QuotedStr(' (Persona Natural)')+') as nombre '
      +' FROM clientes c1 '
      +' WHERE (c1.tipo='+QuotedStr('Persona')+') and c1.activo=1 and c1.nrotarjeta like '+QuotedStr('%'+trim(txt_busca.text)+'%')
      +' ORDER BY nombre';
    Q1.sql.add(s);
    Q1.open;

    If not Q1.eof then begin
      LimpiaGrilla(sg_busca);
      CreaGrillaID(sg_busca,Q1,-1,510);
      ultima_busqueda:='Persona';
    end else begin
      showmessage('NO SE ENCONTRARON COINCIDENCIAS.');
    end;
  end;

  If chk_busca1.Checked then begin
    Q1.SQL.clear;
    s:=' SELECT c1.id_cliente,concat(c1.nombre,'+QuotedStr(' [')+',c1.rut,'+QuotedStr('-')+',c1.dv,'+QuotedStr(']')+') as nombre '
      +' FROM clientes c1 '
      +' WHERE (c1.tipo='+QuotedStr('Empresa')+') and c1.activo=1 and c1.nombre like '+QuotedStr('%'+trim(txt_busca.text)+'%')
      +' ORDER BY nombre';
    Q1.sql.add(s);
    Q1.open;

    If not Q1.eof then begin
      LimpiaGrilla(sg_busca);
      CreaGrillaID(sg_busca,Q1,-1,510);
      ultima_busqueda:='Empresa';
    end else begin
      showmessage('NO SE ENCONTRARON COINCIDENCIAS.');
    end;
  end;

  If chk_busca7.Checked then begin
    Q1.SQL.clear;
    s:=' SELECT c1.id_cliente,concat(c1.nombre,'+QuotedStr(' [')+',c1.rut,'+QuotedStr('-')+',c1.dv,'+QuotedStr(']')+') as nombre '
      +' FROM clientes c1 '
      +' WHERE (c1.tipo='+QuotedStr('Empresa')+') and c1.activo=1 and c1.rut like '+QuotedStr('%'+trim(txt_busca.text)+'%')
      +' ORDER BY nombre';
    Q1.sql.add(s);
    Q1.open;

    If not Q1.eof then begin
      LimpiaGrilla(sg_busca);
      CreaGrillaID(sg_busca,Q1,-1,510);
      ultima_busqueda:='Empresa';
    end else begin
      showmessage('NO SE ENCONTRARON COINCIDENCIAS.');
    end;
  end;

  If chk_busca5.Checked then begin
    Q1.SQL.clear;
    s:=' SELECT cc.id_centrocosto,concat(cc.nombre,'+QuotedStr(' [')+',cc.codigo,'+QuotedStr(']')+','+QuotedStr(' (')+',c1.nombre,'+QuotedStr(')')+') as nombre '
      +' FROM centro_costo cc left join clientes c1 '
      +' on cc.id_cliente=c1.id_cliente '
      +' WHERE  c1.activo=1 and cc.nombre like '+QuotedStr('%'+trim(txt_busca.text)+'%')
      +' ORDER BY nombre';
    Q1.sql.add(s);
    Q1.open;

    If not Q1.eof then begin
      LimpiaGrilla(sg_busca);
      CreaGrillaID(sg_busca,Q1,-1,510);
      ultima_busqueda:='CC';
    end else begin
      showmessage('NO SE ENCONTRARON COINCIDENCIAS.');
    end;
  end;

  If chk_busca6.Checked then begin
    Q1.SQL.clear;
    s:=' SELECT cc.id_centrocosto,concat(cc.nombre,'+QuotedStr(' [')+',cc.codigo,'+QuotedStr(']')+','+QuotedStr(' (')+',c1.nombre,'+QuotedStr(')')+') as nombre '
      +' FROM centro_costo cc left join clientes c1 '
      +' on cc.id_cliente=c1.id_cliente '
      +' WHERE  c1.activo=1 and cc.codigo like '+QuotedStr('%'+trim(txt_busca.text)+'%')
      +' ORDER BY nombre';
    Q1.sql.add(s);
    Q1.open;

    If not Q1.eof then begin
      LimpiaGrilla(sg_busca);
      CreaGrillaID(sg_busca,Q1,-1,510);
      ultima_busqueda:='CC';
    end else begin
      showmessage('NO SE ENCONTRARON COINCIDENCIAS.');
    end;
  end;


end;

procedure TfrmAdminClientes_v2.chk_busca7Click(Sender: TObject);
begin
  txt_busca.SetFocus;
  lbl_busca.caption:='Rut Empresa';
  txt_busca.text:='';
  txt_busca.MaxLength:=8;
end;

procedure TfrmAdminClientes_v2.sg_buscaDblClick(Sender: TObject);
begin
  If trim(sg_busca.Cells[0,sg_busca.row])='' then exit;

  If ultima_busqueda='Empresa' then begin
     pnl_busqueda.visible:=false;

     MostrarEmpresa(trim(sg_busca.Cells[0,sg_busca.row]));
     page1.ActivePageIndex:=0;
     BuscarTextoGrilla_Exacto(sg1,0,sg_busca.Cells[0,sg_busca.row]);
  end;

  If ultima_busqueda='Persona' then begin
     pnl_busqueda.visible:=false;

     Q2.sql.clear;
     Q2.sql.add('SELECT tipo, id_padre, id_centrocosto, id_cliente FROM clientes WHERE id_cliente='+trim(sg_busca.Cells[0,sg_busca.row]));
     Q2.open;
     If trim(Q2.fieldbyname('tipo').asstring)='Empleado' then begin
       page1.ActivePageIndex:=0;
       BuscarTextoGrilla_Exacto(sg1,0,trim(Q2.fieldbyname('id_padre').asstring));
       BuscarTextoGrilla_Exacto(sg2,0,trim(Q2.fieldbyname('id_centrocosto').asstring));
       BuscarTextoGrilla_Exacto(sg3,0,trim(Q2.fieldbyname('id_cliente').asstring));
       MostrarEmpleado(trim(sg_busca.Cells[0,sg_busca.row]),Q2.fieldbyname('id_padre').asstring,Q2.fieldbyname('id_centrocosto').asstring);
     end;

     If trim(Q2.fieldbyname('tipo').asstring)='Persona' then begin
       page1.ActivePageIndex:=1;
       CargarPersonas;
       BuscarTextoGrilla_Exacto(sg4,0,trim(Q2.fieldbyname('id_cliente').asstring));
       MostrarPersona(trim(sg_busca.Cells[0,sg_busca.row]));
     end;
  end;

  If ultima_busqueda='CC' then begin
     pnl_busqueda.visible:=false;

     Q2.sql.clear;
     Q2.sql.add('SELECT id_cliente,id_centrocosto FROM centro_costo WHERE id_centrocosto='+trim(sg_busca.Cells[0,sg_busca.row]));
     Q2.open;

     page1.ActivePageIndex:=0;
     BuscarTextoGrilla_Exacto(sg1,0,trim(Q2.fieldbyname('id_cliente').asstring));
     BuscarTextoGrilla_Exacto(sg2,0,trim(Q2.fieldbyname('id_centrocosto').asstring));
     Page1.Enabled:=true;
  end;

end;

procedure TfrmAdminClientes_v2.BuscarTextoGrilla_Exacto(grilla:TStringGrid;Columna:integer;Cadena:string);
var i:integer;
begin
  For i:=0 to grilla.RowCount-1 do begin
    If grilla.cells[Columna,i]=Cadena then begin
      grilla.row:=i;
      exit;
    end;
  end;
end;

procedure TfrmAdminClientes_v2.ActivarClick(Sender: TObject);
begin
  Q1.sql.clear;
  Q1.sql.add('UPDATE clientes SET activo=1 where id_cliente='+sg1.cells[0,sg1.row]+' and tipo='+QuotedStr('Empresa'));
  try
    Q1.execsql;
    CargarEmpresas;
  except
    showmessage('No se pudo actualizar la empresa.');
  end;

end;

procedure TfrmAdminClientes_v2.txtE1KeyPress(Sender: TObject;
  var Key: Char);
begin
  if key='@' then Key:=Chr(0);
end;

procedure TfrmAdminClientes_v2.txtE2KeyPress(Sender: TObject;
  var Key: Char);
begin
  if key='@' then Key:=Chr(0);
end;

procedure TfrmAdminClientes_v2.txtPuntajeKeyPress(Sender: TObject;
  var Key: Char);
begin
  If not (key in ['0'..'9',chr(8)]) then key:=chr(0);
end;

procedure TfrmAdminClientes_v2.chk_horarioClick(Sender: TObject);
begin
    if chk_horario.Checked then begin
            chk_Indef.enabled:=false;
            chk_periodo.Enabled:=false;
            cal_desde.enabled:=false;
            cal_hasta.enabled:=false;
            hinicio.Enabled:=true;
            hfin.Enabled:=true;
    end
    else begin
            chk_Indef.enabled:=true;
            chk_periodo.Enabled:=true;
            cal_desde.enabled:=true;
            cal_hasta.enabled:=true;
            hinicio.Enabled:=true;
            hfin.Enabled:=true;
    end;
end;

procedure TfrmAdminClientes_v2.txt_rutExit(Sender: TObject);
var
    rut_tempo:string;
begin
 if txt_rut.Text<>'' then
  begin
    rut_tempo:=Devuelve(Trim(txt_rut.Text));
    txt_dv.Text:=Calcula_digito(rut_tempo);
  end;
end;

procedure TfrmAdminClientes_v2.txt_dvExit(Sender: TObject);
begin
    txt_rut.OnExit(sender);
end;

procedure TfrmAdminClientes_v2.cal_hastaExit(Sender: TObject);
Var
   fecha1,fecha2:string;
   dia1,dia2:TDateTime;
begin
   FormatSettings.DateSeparator := '-';
   FormatSettings.ShortDateFormat:='yyyy-mm-dd';

   Fecha1:=DateToStr(cal_desde.DateTime);
   Fecha2:=DateToStr(cal_hasta.DateTime);
   dia1:=EncodeDate(strtoint(copy(Fecha1,1,4)),
                                    strtoint(copy(Fecha1,6,2)),
                                    strtoint(copy(Fecha1,9,2)));
   dia2:=EncodeDate(strtoint(copy(Fecha2,1,4)),
                                    strtoint(copy(Fecha2,6,2)),
                                    strtoint(copy(Fecha2,9,2)));

   if dia2<dia1 then begin
       ShowMessage('La segunda fecha debe ser mayor que la primera');
       Cal_Hasta.SetFocus;
   end;
end;

procedure TfrmAdminClientes_v2.cal_desdeExit(Sender: TObject);
begin
   cal_hasta.SetFocus;
end;

procedure TfrmAdminClientes_v2.hfinExit(Sender: TObject);
Var
   hora1,hora2:string;
   HH1,HH2:TDateTime;
begin

   hora1:=TimeToStr(hinicio.Time);
   hora2:=TimeToStr(hfin.Time);

   HH1:=EncodeTime(strtoint(copy(hora1,1,2)),
                                      strtoint(copy(hora1,4,2)),
                                      strtoint(copy(hora1,7,2)),
                                      0);
   HH2:=EncodeTime(strtoint(copy(hora2,1,2)),
                                      strtoint(copy(hora2,4,2)),
                                      strtoint(copy(hora2,7,2)),
                                      0);

   if HH2<HH1 then begin
       ShowMessage('La segunda hora debe ser mayor que la primera');
       hfin.SetFocus;
   end;
end;

procedure TfrmAdminClientes_v2.hinicioExit(Sender: TObject);
begin
    hfin.SetFocus;
end;

procedure TfrmAdminClientes_v2.txt_tarjetaExit(Sender: TObject);
var
    s:string;
begin
   if trim(txt_tarjeta.text) <> '' then begin
       s:='select nrotarjeta from clientes where id_cliente<>'+txt_ID.Text+' and nrotarjeta = '+QuotedStr(trim(txt_tarjeta.text));
       Q1.Close;
       Q1.SQL.Clear;
       Q1.SQL.Add(s);
       Q1.Open;

       if not Q1.Eof then begin
           ShowMessage('Este Número de Tarjeta, ya existe en nuestros registros.'+chr(13)
                        +'Favor intentelo nuevamente');
           txt_tarjeta.SetFocus;
           Exit;
       end;
   end;
end;

procedure TfrmAdminClientes_v2.cbx_ciudadClick(Sender: TObject);
var
    s:string;
begin
    s:='SELECT ciu_sec_codigo,ciu_sec_nombre FROM ciudad WHERE ciu_prin_codigo='
       +QuotedStr(cbx_ciudad.KeyValue)+' ORDER BY ciu_sec_nombre';

    QCom.SQL.Clear;
    QCom.SQL.Add(s);
    QCom.Open;
end;

procedure TfrmAdminClientes_v2.cbx_comunaClick(Sender: TObject);
begin
 txt_comuna.Text:=cbx_comuna.KeyField;
end;

procedure TfrmAdminClientes_v2.txt_fono1KeyPress(Sender: TObject;
  var Key: Char);
begin
  If not (key in ['0'..'9',chr(8)]) then key:=chr(0);
end;

procedure TfrmAdminClientes_v2.txt_fono2KeyPress(Sender: TObject;
  var Key: Char);
begin
    If not (key in ['0'..'9',chr(8)]) then key:=chr(0);
end;

procedure TfrmAdminClientes_v2.transferir1Click(Sender: TObject);
var
  IdCliente,IdPadre,IdCentroCosto,IdConvenio:string;
  s:string;
begin
    s:='select id_cliente, nombre, id_padre, id_centrocosto, id_convenio, tipo from clientes '
          +' where id_cliente = '+sg3.cells[0,sg3.row];
    PQueryAdo(qBusca1,s,'o','');

    Txt_NombreCliente.Text:=qBusca1.FieldByName('nombre').AsString;
    IdCliente:=qBusca1.FieldByName('id_cliente').AsString;
    IdPadre:=qBusca1.FieldByName('id_padre').AsString;
    IdCentroCosto:=qBusca1.FieldByName('id_centrocosto').AsString;
    IdConvenio:=qBusca1.FieldByName('id_convenio').AsString;
    Txt_Tipo.Text:=qBusca1.FieldByName('tipo').AsString;

    s:='select nombre from clientes where id_cliente='+IdPadre;
    PQueryAdo(qBusca1,s,'o','');
    Txt_EmpresaActual.Text:=qBusca1.FieldByName('nombre').AsString;

    s:='select nombre from centro_costo where id_centrocosto='+IdCentroCosto;
    PQueryAdo(qBusca1,s,'o','');
    Txt_CentroCosto.Text:=qBusca1.FieldByName('nombre').AsString;

    s:='select nombre from convenio where id_convenio='+IdConvenio;
    PQueryAdo(qBusca1,s,'o','');
    Txt_Convenio.Text:=qBusca1.FieldByName('nombre').AsString;

    Txt_IdCliente.Text:=IdCliente;


    panel_cambio_empresa.Visible:=True;
end;

procedure TfrmAdminClientes_v2.transferir2Click(Sender: TObject);
var
  IdCliente,IdPadre,IdCentroCosto,IdConvenio:string;
  s:string;
begin
    s:='select id_cliente, nombre, id_padre, id_centrocosto, id_convenio, tipo from clientes '
          +' where id_cliente = '+sg4.cells[0,sg4.row];
    PQueryAdo(qBusca1,s,'o','');

    Txt_NombreCliente.Text:=qBusca1.FieldByName('nombre').AsString;
    IdCliente:=qBusca1.FieldByName('id_cliente').AsString;
    if qBusca1.FieldByName('id_padre').AsInteger = 0 then
        Txt_EmpresaActual.Text:='SIN EMPRESA';

    if qBusca1.FieldByName('id_centrocosto').AsInteger = 0 then
        Txt_CentroCosto.Text:='SIN CENTRO COSTO';

    if qBusca1.FieldByName('id_convenio').AsInteger = 0 then
        Txt_Convenio.Text:='SIN CONVENIO';


    Txt_IdCliente.Text:=IdCliente;
    Txt_Tipo.Text:=qBusca1.FieldByName('tipo').AsString;

    panel_cambio_empresa.Visible:=True;
end;

procedure TfrmAdminClientes_v2.Button9Click(Sender: TObject);
begin
  Txt_NombreCliente.Text:='';
  Txt_EmpresaActual.Text:='';
  Txt_CentroCosto.Text:='';
  Txt_Convenio.Text:='';
  Txt_IdCliente.Text:='';

  cbx_empresa.KeyValue:=-1;
  cbx_centrocosto.KeyValue:=-1; 
  cbx_convenio.KeyValue:=-1;

  panel_cambio_empresa.Visible:=False;
end;

procedure TfrmAdminClientes_v2.cbx_empresaClick(Sender: TObject);
var
  s,IdCliente:string;

begin
    if cbx_empresa.Text <> '' then begin
        IdCliente:=IntToStr(cbx_empresa.KeyValue);

        s:='select id_centrocosto, nombre from centro_costo where id_cliente='+IdCliente;
        qCentroCosto.Active:=True;
        qCentroCosto.Close;
        qCentroCosto.SQL.Clear;
        qCentroCosto.SQL.Add(s);
        qCentroCosto.Open;
        cbx_centrocosto.Enabled:=True;

        s:='select id_convenio, nombre from convenio where id_cliente='+IdCliente;
        qConvenio.Active:=True;
        qConvenio.Close;
        qConvenio.SQL.Clear;
        qConvenio.SQL.Add(s);
        qConvenio.Open;
        cbx_convenio.Enabled:=True;

    end;
end;

procedure TfrmAdminClientes_v2.Button8Click(Sender: TObject);
var
  s:string;
begin
  if cbx_empresa.Text = '' then begin
      ShowMessage('Falta la Empresa');
      Exit;
  end;

  if cbx_centrocosto.Text = '' then begin
      ShowMessage('Falta el Centro Costo');
      Exit;
  end;

  if cbx_convenio.Text = '' then begin
      ShowMessage('Falta el Convenio');
      Exit;
  end;

  s:='UPDATE clientes SET id_padre='+IntToStr(cbx_empresa.KeyValue)
        +', id_centrocosto='+IntToStr(cbx_centrocosto.KeyValue)
        +', id_convenio='+IntToStr(cbx_convenio.KeyValue)
        +' WHERE id_cliente='+Txt_IdCliente.Text;
  PQueryAdo(qBusca1,s,'e','');

  if Txt_Tipo.Text <> 'Persona' then begin
      Button9.Click;
      sg2.OnClick(SENDER);
  end
  else begin
        s:='UPDATE clientes SET tipo='+QuotedStr('Empleado')+' where id_cliente='+Txt_IdCliente.Text;
        PQueryAdo(qBusca1,s,'e','');
        CargarPersonas;
        Button9.Click;
  end;     
end;

end.
