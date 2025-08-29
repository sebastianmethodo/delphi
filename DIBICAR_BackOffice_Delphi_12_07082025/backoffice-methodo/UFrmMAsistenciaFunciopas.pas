unit UFrmMAsistenciaFunciopas;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db, Buttons, ExtCtrls, DBTables, DmBD, shared,
  Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmMAsistenciaFuncio = class(TForm)
    Panel1: TPanel;
    Nuevo: TcxButton;
    Editar: TcxButton;
    Borrar: TcxButton;
    DataSource1: TDataSource;
    BtnSalir: TcxButton;
    DBGrid1: TDBGrid;
    GroupBox2: TGroupBox;
    EPatron: TEdit;
    GroupBox1: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    qSS_Q1: TADOQuery;
    qSS_Q1ID_RANCHO_DIAS: TAutoIncField;
    qSS_Q1RUT: TWideStringField;
    qSS_Q1ID_CLIENTE: TIntegerField;
    qSS_Q1DOM: TIntegerField;
    qSS_Q1LUN: TIntegerField;
    qSS_Q1MAR: TIntegerField;
    qSS_Q1MIE: TIntegerField;
    qSS_Q1JUE: TIntegerField;
    qSS_Q1VIE: TIntegerField;
    qSS_Q1SAB: TIntegerField;
    qSS_Q1NOMBRE: TWideStringField;
    qSS_Q1APELLIDOS: TWideStringField;
    qSS_Q1DERECHO_RANCHO: TIntegerField;
    RadioButton3: TRadioButton;
    qSS_Q1ID_CENTROCOSTO: TAutoIncField;
    qSS_Q1departamento: TWideStringField;
    RadioButton4: TRadioButton;
    qSS_Q1HIPOCALORICO: TIntegerField;
    qSS_Q1NORMAL: TIntegerField;
    qSS_Q1ADMINISTRATIVO: TIntegerField;
    qSS_Q1OPERATIVO: TIntegerField;
    btncargamasiva: TcxButton;
    btnranchodiarios: TcxButton;
    btnnuevofuncio: TcxButton;
    procedure NuevoClick(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure EPatronChange(Sender: TObject);
    procedure btncargamasivaClick(Sender: TObject);
    procedure btnranchodiariosClick(Sender: TObject);
    procedure btnnuevofuncioClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function LastId: integer;

  end;

var
  FrmMAsistenciaFuncio: TFrmMAsistenciaFuncio;

implementation

{$R *.DFM}

uses UFrmeAsistenciaFuncio, UFrmeCargaMasivaAsistenFuncio, UFrmMRanchosDiarios,
  UFrmeRanchosDiarios, UFrmeAsistenciaNuevoFuncio;

procedure TFrmMAsistenciaFuncio.NuevoClick(Sender: TObject);
var

   s: String;

begin

   // BY HSB
   s := 'select codigo,valor,activo from parametro where codigo=244';

   ModuloBD.qSS_Query1.Close;
   ModuloBD.qSS_Query1.SQL.Clear;
   ModuloBD.qSS_Query1.SQL.add(s);
   ModuloBD.qSS_Query1.Open;

   if   ModuloBD.qSS_Query1.FieldByName('valor').AsInteger = 1
   then begin

      s := 'select conex_cloud from conf_sistema';
      ModuloBD.qSS_Query3.Close;
      ModuloBD.qSS_Query3.SQL.Clear;
      ModuloBD.qSS_Query3.SQL.add(s);
      ModuloBD.qSS_Query3.Open;

      if   ModuloBD.qSS_Query3.FieldByName('conex_cloud').AsInteger = 1
      then begin

         Application.Title := 'Aviso';
         ShowMessage('La Gestión de Asistencia Funcionarios debe ser por el Cloud.');
         Exit;

      end;

   end;

   Application.CreateForm(TfrmeAsistenciaFuncio, frmeAsistenciaFuncio);

   frmeAsistenciaFuncio.Nuevo := true;
   frmeAsistenciaFuncio.ckLun.Checked := False;
   frmeAsistenciaFuncio.ckMar.Checked := False;
   frmeAsistenciaFuncio.ckMie.Checked := False;
   frmeAsistenciaFuncio.ckJue.Checked := False;
   frmeAsistenciaFuncio.ckVie.Checked := False;
   frmeAsistenciaFuncio.ckSab.Checked := False;
   frmeAsistenciaFuncio.ckDom.Checked := False;
   frmeAsistenciaFuncio.txt_id.text := '';

   frmeAsistenciaFuncio.ShowModal;
   frmeAsistenciaFuncio.Destroy;

end;

procedure TFrmMAsistenciaFuncio.EditarClick(Sender: TObject);
var

  s: String;

begin

   // BY HSB
   s := 'select codigo,valor,activo from parametro where codigo=244';
   ModuloBD.qSS_Query1.Close;
   ModuloBD.qSS_Query1.SQL.Clear;
   ModuloBD.qSS_Query1.SQL.add(s);
   ModuloBD.qSS_Query1.Open;

   if   ModuloBD.qSS_Query1.FieldByName('valor').AsInteger = 1
   then begin

      s := 'select conex_cloud from conf_sistema';
      ModuloBD.qSS_Query3.Close;
      ModuloBD.qSS_Query3.SQL.Clear;
      ModuloBD.qSS_Query3.SQL.add(s);
      ModuloBD.qSS_Query3.Open;

      if   ModuloBD.qSS_Query3.FieldByName('conex_cloud').AsInteger = 1
      then begin

         Application.Title := 'Aviso';

         ShowMessage('La Gestión de Asistencia Funcionarios debe ser por el Cloud.');

         Exit;

      end;

   end;

   Application.CreateForm(TfrmeAsistenciaFuncio, frmeAsistenciaFuncio);

   { configura los checkbox de los dias }
   frmeAsistenciaFuncio.validar := False;

   if   (qSS_Q1.FieldByName('lun').Value = 1)
   then frmeAsistenciaFuncio.ckLun.Checked := true;

   if   (qSS_Q1.FieldByName('mar').Value = 1)
   then frmeAsistenciaFuncio.ckMar.Checked := true;

   if   (qSS_Q1.FieldByName('mie').Value = 1)
   then frmeAsistenciaFuncio.ckMie.Checked := true;

   if   (qSS_Q1.FieldByName('jue').Value = 1)
   then frmeAsistenciaFuncio.ckJue.Checked := true;

   if   (qSS_Q1.FieldByName('vie').Value = 1)
   then frmeAsistenciaFuncio.ckVie.Checked := true;

   if   (qSS_Q1.FieldByName('sab').Value = 1)
   then frmeAsistenciaFuncio.ckSab.Checked := true;

   if   (qSS_Q1.FieldByName('dom').Value = 1)
   then frmeAsistenciaFuncio.ckDom.Checked := true;

   frmeAsistenciaFuncio.validar := true;

   if   (qSS_Q1.FieldByName('HIPOCALORICO').Value = 1)
   then frmeAsistenciaFuncio.rgdieta.ItemIndex := 0;

   if   (qSS_Q1.FieldByName('NORMAL').Value = 1)
   then frmeAsistenciaFuncio.rgdieta.ItemIndex := 1;

   if   (qSS_Q1.FieldByName('ADMINISTRATIVO').Value = 1)
   then frmeAsistenciaFuncio.rgtipo.ItemIndex := 0;

   if   (qSS_Q1.FieldByName('OPERATIVO').Value = 1)
   then frmeAsistenciaFuncio.rgtipo.ItemIndex := 1;

   frmeAsistenciaFuncio.Nuevo := False;

   frmeAsistenciaFuncio.QryCentroCosto.Close;

   frmeAsistenciaFuncio.QryCentroCosto.SQL.text := 'select * from centro_costo where activo=1 order by nombre';
   frmeAsistenciaFuncio.QryCentroCosto.Open;

   frmeAsistenciaFuncio.cbcentrocosto.KeyValue := qSS_Q1ID_CENTROCOSTO.Value;

   frmeAsistenciaFuncio.txt_id.text := qSS_Q1ID_RANCHO_DIAS.AsString;

   frmeAsistenciaFuncio.cbfuncionario.KeyValue := qSS_Q1ID_CLIENTE.AsInteger;

   frmeAsistenciaFuncio.ShowModal;

   frmeAsistenciaFuncio.Destroy;

end;

procedure TFrmMAsistenciaFuncio.EPatronChange(Sender: TObject);
begin

   if   EPatron.text = ''
   then begin

      qSS_Q1.SQL.Clear;
      qSS_Q1.SQL.add('SELECT dbo.rancho_dias.ID_RANCHO_DIAS,  dbo.rancho_dias.RUT, dbo.rancho_dias.ID_CLIENTE,'
                   + 'dbo.rancho_dias.DOM, dbo.rancho_dias.LUN,  dbo.rancho_dias.MAR,  dbo.rancho_dias.MIE,'
                   + 'dbo.rancho_dias.HIPOCALORICO, dbo.rancho_dias.NORMAL,  dbo.rancho_dias.ADMINISTRATIVO,  dbo.rancho_dias.OPERATIVO,'
                   + 'dbo.rancho_dias.JUE, dbo.rancho_dias.VIE, dbo.rancho_dias.SAB, dbo.clientes.NOMBRE, '
                   + 'dbo.clientes.APELLIDOS,  dbo.clientes.DERECHO_RANCHO,dbo.centro_costo.ID_CENTROCOSTO,'
                   + 'dbo.centro_costo.NOMBRE AS departamento  FROM  dbo.rancho_dias '
                   + ' LEFT OUTER JOIN dbo.clientes ON (dbo.rancho_dias.ID_CLIENTE = dbo.clientes.id_cliente)'
                   + ' LEFT OUTER JOIN dbo.centro_costo ON (dbo.clientes.id_centrocosto = dbo.centro_costo.ID_CENTROCOSTO)'
                   + ' where dbo.clientes.DERECHO_RANCHO=1');

      qSS_Q1.Open;

      Exit;

   end;

   if   RadioButton1.Checked
   then begin

      qSS_Q1.SQL.Clear;
      qSS_Q1.SQL.add('SELECT dbo.rancho_dias.ID_RANCHO_DIAS,  dbo.rancho_dias.RUT, dbo.rancho_dias.ID_CLIENTE,'
                   + 'dbo.rancho_dias.DOM, dbo.rancho_dias.LUN,  dbo.rancho_dias.MAR,  dbo.rancho_dias.MIE,'
                   + 'dbo.rancho_dias.HIPOCALORICO, dbo.rancho_dias.NORMAL,  dbo.rancho_dias.ADMINISTRATIVO,  dbo.rancho_dias.OPERATIVO,'
                   + 'dbo.rancho_dias.JUE, dbo.rancho_dias.VIE, dbo.rancho_dias.SAB, dbo.clientes.NOMBRE, '
                   + 'dbo.clientes.APELLIDOS,  dbo.clientes.DERECHO_RANCHO,dbo.centro_costo.ID_CENTROCOSTO,'
                   + ' dbo.centro_costo.NOMBRE AS departamento  FROM  dbo.rancho_dias '
                   + ' LEFT OUTER JOIN dbo.clientes ON (dbo.rancho_dias.ID_CLIENTE = dbo.clientes.id_cliente)'
                   + ' LEFT OUTER JOIN dbo.centro_costo ON (dbo.clientes.id_centrocosto = dbo.centro_costo.ID_CENTROCOSTO)'
                   + ' WHERE dbo.rancho_dias.ID_RANCHO_DIAS=' + trim(EPatron.text)
                   + ' and dbo.clientes.DERECHO_RANCHO=1');

      qSS_Q1.Open;

   end;

   if   RadioButton2.Checked
   then begin

      qSS_Q1.SQL.Clear;
      qSS_Q1.SQL.add('SELECT dbo.rancho_dias.ID_RANCHO_DIAS,  dbo.rancho_dias.RUT, dbo.rancho_dias.ID_CLIENTE,'
                   + 'dbo.rancho_dias.DOM, dbo.rancho_dias.LUN,  dbo.rancho_dias.MAR,  dbo.rancho_dias.MIE,'
                   + 'dbo.rancho_dias.HIPOCALORICO, dbo.rancho_dias.NORMAL,  dbo.rancho_dias.ADMINISTRATIVO,  dbo.rancho_dias.OPERATIVO,'
                   + 'dbo.rancho_dias.JUE, dbo.rancho_dias.VIE, dbo.rancho_dias.SAB, dbo.clientes.NOMBRE, '
                   + 'dbo.clientes.APELLIDOS,  dbo.clientes.DERECHO_RANCHO,dbo.centro_costo.ID_CENTROCOSTO,'
                   + ' dbo.centro_costo.NOMBRE AS departamento  FROM  dbo.rancho_dias '
                   + ' LEFT OUTER JOIN dbo.clientes ON (dbo.rancho_dias.ID_CLIENTE = dbo.clientes.id_cliente)'
                   + ' LEFT OUTER JOIN dbo.centro_costo ON (dbo.clientes.id_centrocosto = dbo.centro_costo.ID_CENTROCOSTO)'
                   + ' WHERE dbo.clientes.NOMBRE like ' + quotedstr('%' + trim(EPatron.text)
                   + '%') + ' and dbo.clientes.DERECHO_RANCHO=1');

      qSS_Q1.Open;

   end;

   if   RadioButton3.Checked
   then begin

      qSS_Q1.SQL.Clear;
      qSS_Q1.SQL.add('SELECT dbo.rancho_dias.ID_RANCHO_DIAS,  dbo.rancho_dias.RUT, dbo.rancho_dias.ID_CLIENTE,'
                   + 'dbo.rancho_dias.DOM, dbo.rancho_dias.LUN,  dbo.rancho_dias.MAR,  dbo.rancho_dias.MIE,'
                   + 'dbo.rancho_dias.HIPOCALORICO, dbo.rancho_dias.NORMAL,  dbo.rancho_dias.ADMINISTRATIVO,  dbo.rancho_dias.OPERATIVO,'
                   + 'dbo.rancho_dias.JUE, dbo.rancho_dias.VIE, dbo.rancho_dias.SAB, dbo.clientes.NOMBRE, '
                   + 'dbo.clientes.APELLIDOS,  dbo.clientes.DERECHO_RANCHO,dbo.centro_costo.ID_CENTROCOSTO,'
                   + ' dbo.centro_costo.NOMBRE AS departamento  FROM  dbo.rancho_dias '
                   + ' LEFT OUTER JOIN dbo.clientes ON (dbo.rancho_dias.ID_CLIENTE = dbo.clientes.id_cliente)'
                   + ' LEFT OUTER JOIN dbo.centro_costo ON (dbo.clientes.id_centrocosto = dbo.centro_costo.ID_CENTROCOSTO)'
                   + ' WHERE dbo.rancho_dias.RUT like ' + quotedstr('%' + trim(EPatron.text)
                   + '%') + ' and dbo.clientes.DERECHO_RANCHO=1');

      qSS_Q1.Open;

   end;

   if   RadioButton4.Checked
   then begin

      qSS_Q1.SQL.Clear;
      qSS_Q1.SQL.add('SELECT dbo.rancho_dias.ID_RANCHO_DIAS,  dbo.rancho_dias.RUT, dbo.rancho_dias.ID_CLIENTE,'
                   + 'dbo.rancho_dias.DOM, dbo.rancho_dias.LUN,  dbo.rancho_dias.MAR,  dbo.rancho_dias.MIE,'
                   + 'dbo.rancho_dias.HIPOCALORICO, dbo.rancho_dias.NORMAL,  dbo.rancho_dias.ADMINISTRATIVO,  dbo.rancho_dias.OPERATIVO,'
                   + 'dbo.rancho_dias.JUE, dbo.rancho_dias.VIE, dbo.rancho_dias.SAB, dbo.clientes.NOMBRE, '
                   + 'dbo.clientes.APELLIDOS,  dbo.clientes.DERECHO_RANCHO,dbo.centro_costo.ID_CENTROCOSTO,'
                   + ' dbo.centro_costo.NOMBRE AS departamento  FROM  dbo.rancho_dias '
                   + ' LEFT OUTER JOIN dbo.clientes ON (dbo.rancho_dias.ID_CLIENTE = dbo.clientes.id_cliente)'
                   + ' LEFT OUTER JOIN dbo.centro_costo ON (dbo.clientes.id_centrocosto = dbo.centro_costo.ID_CENTROCOSTO)'
                   + ' WHERE dbo.centro_costo.NOMBRE like ' + quotedstr('%' + trim(EPatron.text) + '%')
                   + ' and dbo.clientes.DERECHO_RANCHO=1');

      qSS_Q1.Open;

   end;

end;

procedure TFrmMAsistenciaFuncio.FormShow(Sender: TObject);
begin

   qSS_Q1.SQL.Clear;
   qSS_Q1.SQL.add('SELECT dbo.rancho_dias.ID_RANCHO_DIAS,  dbo.rancho_dias.RUT, dbo.rancho_dias.ID_CLIENTE,'
                + 'dbo.rancho_dias.DOM, dbo.rancho_dias.LUN,  dbo.rancho_dias.MAR,  dbo.rancho_dias.MIE,'
                + 'dbo.rancho_dias.HIPOCALORICO, dbo.rancho_dias.NORMAL,  dbo.rancho_dias.ADMINISTRATIVO,  dbo.rancho_dias.OPERATIVO,'
                + 'dbo.rancho_dias.JUE, dbo.rancho_dias.VIE, dbo.rancho_dias.SAB, dbo.clientes.NOMBRE, '
                + 'dbo.clientes.APELLIDOS,  dbo.clientes.DERECHO_RANCHO,dbo.centro_costo.ID_CENTROCOSTO,'
                + ' dbo.centro_costo.NOMBRE AS departamento  FROM  dbo.rancho_dias '
                + ' LEFT OUTER JOIN dbo.clientes ON (dbo.rancho_dias.ID_CLIENTE = dbo.clientes.id_cliente)'
                + ' LEFT OUTER JOIN dbo.centro_costo ON (dbo.clientes.id_centrocosto = dbo.centro_costo.ID_CENTROCOSTO)'
                + ' where dbo.clientes.DERECHO_RANCHO=1');

   qSS_Q1.Open;

end;

procedure TFrmMAsistenciaFuncio.btncargamasivaClick(Sender: TObject);
begin

   Application.CreateForm(TfrmeCargaMasivaAsistenFuncio, frmeCargaMasivaAsistenFuncio);
   frmeCargaMasivaAsistenFuncio.ShowModal;

end;

procedure TFrmMAsistenciaFuncio.btnnuevofuncioClick(Sender: TObject);
var

   s: string;

begin

   // BY HSB
   s := 'select codigo,valor,activo from parametro where codigo=244';
   ModuloBD.qSS_Query1.Close;
   ModuloBD.qSS_Query1.SQL.Clear;
   ModuloBD.qSS_Query1.SQL.add(s);
   ModuloBD.qSS_Query1.Open;

   if   ModuloBD.qSS_Query1.FieldByName('valor').AsInteger = 1
   then begin

      s := 'select conex_cloud from conf_sistema';
      ModuloBD.qSS_Query3.Close;
      ModuloBD.qSS_Query3.SQL.Clear;
      ModuloBD.qSS_Query3.SQL.add(s);
      ModuloBD.qSS_Query3.Open;

      if   ModuloBD.qSS_Query3.FieldByName('conex_cloud').AsInteger = 1
      then begin

         Application.Title := 'Aviso';

         ShowMessage('La Gestión de Asistencia Funcionarios debe ser por el Cloud.');

         Exit;

      end;

   end;

   Application.CreateForm(TfrmeAsistenciaNuevoFuncio, frmeAsistenciaNuevoFuncio);

   frmeAsistenciaNuevoFuncio.Nuevo := true;
   frmeAsistenciaNuevoFuncio.ckLun.Checked := False;
   frmeAsistenciaNuevoFuncio.ckMar.Checked := False;
   frmeAsistenciaNuevoFuncio.ckMie.Checked := False;
   frmeAsistenciaNuevoFuncio.ckJue.Checked := False;
   frmeAsistenciaNuevoFuncio.ckVie.Checked := False;
   frmeAsistenciaNuevoFuncio.ckSab.Checked := False;
   frmeAsistenciaNuevoFuncio.ckDom.Checked := False;

   frmeAsistenciaNuevoFuncio.txt_id.text := '';
   frmeAsistenciaNuevoFuncio.ednombre.text := '';
   frmeAsistenciaNuevoFuncio.edrut.text := '';

   frmeAsistenciaNuevoFuncio.ShowModal;
   frmeAsistenciaNuevoFuncio.Destroy;

end;

function TFrmMAsistenciaFuncio.LastId: integer;
begin

   result := 0;

   ModuloBD.qSS1.Close;
   ModuloBD.qSS1.SQL.text := 'select IDENT_CURRENT(' + quotedstr('control_ranchos_diarios') + ') as lastid';
   ModuloBD.qSS1.Open;

   result := ModuloBD.qSS1.FieldByName('lastid').AsInteger;

end;

procedure TFrmMAsistenciaFuncio.btnranchodiariosClick(Sender: TObject);
begin

   Application.CreateForm(TfrmeRanchosDiarios, frmeRanchosDiarios);

   { configura los checkbox de los dias }

   frmeRanchosDiarios.Nuevo := true;
   frmeRanchosDiarios.txt_id := inttostr(LastId);

   frmeRanchosDiarios.ShowModal;
   frmeRanchosDiarios.Destroy;

end;

procedure TFrmMAsistenciaFuncio.BorrarClick(Sender: TObject);
var
  s: string;
begin

   if MessageDlg('Va a eliminar este Registro. ¿Desea continuar?',
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes
   then begin

      s := 'DELETE FROM rancho_dias WHERE ID_RANCHO_DIAS='+qSS_Q1ID_RANCHO_DIAS.AsString;
      PqueryADO(ModuloBD.qSS, s, 'e', 'eliminando asistencia funcionarios');

      qSS_Q1.Close;
      qSS_Q1.Open;

   end;

end;

procedure TFrmMAsistenciaFuncio.DBGrid1DblClick(Sender: TObject);
begin
  EditarClick(Sender);
end;

end.
