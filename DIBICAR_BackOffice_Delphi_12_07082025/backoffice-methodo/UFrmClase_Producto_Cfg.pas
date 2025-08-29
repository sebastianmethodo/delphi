unit UFrmClase_Producto_Cfg;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, Grids, DBGrids, Db, shared, Buttons,
  Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmClase_Producto_Cfg = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    GroupBox2: TGroupBox;
    DataSource2: TDataSource;
    DataSource3: TDataSource;
    DataSource4: TDataSource;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    ImpPadre: TCheckBox;
    txtNombre: TEdit;
    txtDescripcion: TEdit;
    lblCodigo: TLabel;
    txtCodigo: TEdit;
    cboCentroIngreso: TDBLookupComboBox;
    cboPeriodoAtencion: TDBLookupComboBox;
    cboImpresora: TDBLookupComboBox;
    cboImpresoraCopia: TDBLookupComboBox;
    cboImpresoraBackup: TDBLookupComboBox;
    DImpresoraBackup: TDataSource;
    DCentroIngreso: TDataSource;
    DPeriodoAtencion: TDataSource;
    DImpresora: TDataSource;
    DImpresoraCopia: TDataSource;
    cboPrecio: TComboBox;
    btnCerrar: TcxButton;
    btnGrabar: TcxButton;
    cboBodega: TDBLookupComboBox;
    btnGrabaDetalle: TcxButton;
    btnEliminar: TcxButton;
    DBodegas: TDataSource;
    Label10: TLabel;
    id_claseprodcfg: TLabel;
    Bt_Edita: TcxButton;
    Label11: TLabel;
    cbx_CentroEntrega: TDBLookupComboBox;
    DataCentro: TDataSource;
    GroupBox3: TGroupBox;
    Check_Monitor: TCheckBox;
    qSS_Query1: TADOQuery;
    qSS_QImpresora: TADOQuery;
    qSS_QImpresoraCopia: TADOQuery;
    qSS_QImpresoraBackup: TADOQuery;
    qSS_QBodegas: TADOQuery;
    qSS_QCentro: TADOQuery;
    qSS_QCentroIngreso: TADOQuery;
    qSS_QPeriodoAtencion: TADOQuery;
    tSSPeriodo_atencion: TADOTable;
    tSSCPC: TADOTable;
    tSSCentro_ingreso: TADOTable;
    tSSimpresora: TADOTable;
    procedure btnCerrarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure DBGrid1CellClick(Column: TColumn);
    procedure AgregarClick(Sender: TObject);
    procedure btnEliminarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cboPrecioKeyPress(Sender: TObject; var Key: Char);
    procedure btnGrabarClick(Sender: TObject);
    procedure btnGrabaDetalleClick(Sender: TObject);
    procedure DBGrid1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Bt_EditaClick(Sender: TObject);
    function Text2BD(S:String):String;
    procedure txtNombreExit(Sender: TObject);
    procedure txtDescripcionExit(Sender: TObject);
    procedure Check_MonitorClick(Sender: TObject);
    
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmClase_Producto_Cfg: TFrmClase_Producto_Cfg;
  centroIngreso:string;
  periodoAtencion:string;
  precio:string;

implementation
uses UfrmMClase_producto_Cfg, DmBD;
{$R *.DFM}
//****************************************************************************//
procedure TFrmClase_Producto_Cfg.btnCerrarClick(Sender: TObject);
begin
  Close;
end;
//****************************************************************************//
procedure TFrmClase_Producto_Cfg.FormActivate(Sender: TObject);
var
  sql:string;
  modificando:boolean;
begin
  //COMPROBAR SI SE ESTÁ EDITANDO O NO
  if (txtNombre.Text='') and (txtDescripcion.Text='') then
     modificando:=false
  else
     modificando:=true;

  //CONSULTA DETALLE DE CLASE PRODUCTO
  sql:='SELECT i.id_impresora, '
              +'pa.id_periodoatencion, '
              +'cfg.id_centroingreso, '
              +'ci.nombre cin, '
              +'pa.nombre pan, '
              +'i.nombre impn, '
              +'h.nombre impcn, '
              +'j.nombre impbn, '
              +'bo.nombre bode, '
              +'precio, '
              +'cfg.impresorapadre, '
              +'cfg.id_claseproducto, '
              +'cfg.id_impresora id_normal, '
              +'cfg.id_impcopia id_copia, '
              +'cfg.id_impbackup id_backup, '
              +'cfg.id_bodega id_bodega, ' //<---- Alejandra
              +'cfg.id_claseprodcfg, '//<----Alejandra
              +'ce.descripcion as centrega, '
              +'ce.id_centroentrega '
      +'FROM '
              +'Centro_Ingreso ci, '
              +'Clase_Prod_Cfg cfg, '
              +'Periodo_Atencion pa, '
              +'impresora i, '
              +'impresora h, '
              +'impresora j, '
              +'bodega bo, '
              +'centro_entrega ce '
      +'WHERE '
              +'cfg.id_claseproducto='''+txtCodigo.Text+''' '
      +'AND '
              +'( ci.ID_CentroIngreso = cfg.Id_CentroIngreso ) '
      +'AND '
              +'( pa.Id_PeriodoAtencion = cfg.Id_PeriodoAtencion ) '
      +'AND '
              +'(i.id_impresora=cfg.id_impresora) '
      +'AND '
              +'(h.id_impresora=cfg.ID_IMPBACKUP) '
      +'AND '
              +'(j.id_impresora=cfg.ID_IMPCOPIA) '
      +'AND '
              +'(bo.id_bodega=cfg.ID_BODEGA) '
      +'AND '
              +'(cfg.id_centroentrega=ce.id_centroentrega) ';
      PQueryADO(qSS_Query1,sql,'o','Consulta');

  //ACTIVAMOS LOS QUERY
  qSS_QCentroIngreso.Active:=True;
  qSS_QPeriodoAtencion.Active:=True;
  qSS_QImpresora.Active:=True;
  qSS_QImpresoraCopia.Active:=True;
  qSS_QImpresoraBackup.Active:=True;
  qSS_QBodegas.Active:=True;
  
  // query1.Filter:='id_claseproducto='+frmMClase_producto_cfg.GClaseProducto.Cells[0,frmMClase_producto_cfg.GClaseProducto.Row];
  qSS_query1.Filter:='id_claseproducto='+txtCodigo.Text;
  qSS_query1.Filtered:=True;
  qSS_query1.Active:=True;
  qSS_query1.Open;

  //?
  sql:='SELECT '
              +'id_claseproducto, '
              +'id_centroingreso, '
              +'id_impresora, '
              +'id_periodoatencion, '
              +'precio, '
              +'id_impcopia, '
              +'id_impbackup, '
              +'impresorapadre, '
              +'id_bodega '
        +'FROM '
              +'clase_prod_cfg '
        +'WHERE id_claseproducto='''+Trim(txtCodigo.Text)+''' '
        +'ORDER BY '
              +'id_claseproducto';
  PQueryADO(ModuloBD.qSS_Qcpc,sql,'o','Consulta CPC');


if USA_CENTRO_REBAJE=False then
  begin
    label11.Visible:=False;
    cbx_CentroEntrega.Visible:=false;
    DBGrid1.Columns[7].Width:=1;
  end;

 if HABILITA_INVENTARIO=False then
   begin
     Label10.Visible:=False;
     cboBodega.Visible:=False;
     DBGrid1.Columns[6].Width:=1;
   end;

end;
//****************************************************************************//
procedure TFrmClase_Producto_Cfg.DBGrid1CellClick(Column: TColumn);
begin
  if qSS_query1.RecordCount=0 then
     Exit;

  //GUARDAMOS DATOS EN VARIABLES POR SI HAY MODIFICACION PARA PREGUNTAR EN EL WHERE
  centroIngreso:=qSS_query1.fieldbyname('id_centroingreso').AsString;
  periodoAtencion:=qSS_query1.fieldbyname('id_periodoatencion').AsString;
  precio:=Trim(qSS_query1.fieldbyname('precio').AsString);

  cboCentroIngreso.KeyValue:=qSS_query1.fieldbyname('id_centroingreso').AsString;
  cboPeriodoAtencion.KeyValue:=qSS_query1.fieldbyname('id_periodoatencion').AsString;
  cboPrecio.Text:=Trim(qSS_query1.fieldbyname('precio').AsString);
  cboImpresora.KeyValue:=qSS_query1.fieldbyname('id_normal').AsString;
  cboImpresoraCopia.KeyValue:=qSS_query1.fieldbyname('id_copia').AsString;
  cboImpresoraBackup.KeyValue:=qSS_query1.fieldbyname('id_backup').AsString;
  cboBodega.KeyValue:=qSS_query1.fieldbyname('id_bodega').AsString;
  id_claseprodcfg.Caption:=qSS_query1.fieldbyname('id_claseprodcfg').AsString;

  if (MOTORBD=BDPARADOX) then begin
    ImpPadre.Checked:=qSS_Query1.fieldbyname('impresorapadre').asboolean;
  end
  else begin
  if qSS_Query1.fieldbyname('impresorapadre').Value=1 then
    ImpPadre.Checked:=true
  else
    ImpPadre.Checked:=false;
  end;
////////////////////////////////////
///  CENTRO ENTREGA   //////////////
///
///
  if qSS_query1.fieldbyname('id_centroentrega').AsString='' then
   cbx_CentroEntrega.KeyValue:='0'
  else
   cbx_CentroEntrega.KeyValue:=qSS_query1.fieldbyname('id_centroentrega').AsString;

end;
//****************************************************************************//
procedure TFrmClase_Producto_Cfg.AgregarClick(Sender: TObject);
var
  i,Code:Integer;
  sql:string;
  impresoraPadre:string;
  agregando:boolean;
begin
    //VALIDAR DATOS
    if txtNombre.Text='' then
    begin
       Application.MessageBox('¡Ingrese el nombre!','Error',MB_OK+MB_ICONWARNING);
       txtNombre.SetFocus;
       Exit;
    end;
    if txtDescripcion.Text='' then
    begin
       Application.MessageBox('¡Ingrese la descripción!','Error',MB_OK+MB_ICONWARNING);
       txtDescripcion.SetFocus;
       Exit;
    end;
    if cboCentroIngreso.Text='' then
    begin
       Application.MessageBox('¡Seleccione centro de ingreso!','Error',MB_OK+MB_ICONWARNING);
       cboCentroIngreso.SetFocus;
       Exit;
    end;
    if cboPeriodoAtencion.Text='' then
    begin
       Application.MessageBox('¡Seleccione período de atención!','Error',MB_OK+MB_ICONWARNING);
       cboPeriodoAtencion.SetFocus;
       Exit;
    end;
    Val(cboPrecio.Text,I,Code);
    if (Code<>0) or (i<=0) then
    begin
      Application.MessageBox('¡Seleccione el precio!','Error',MB_OK+MB_ICONWARNING);
      cboPrecio.SetFocus;
      Exit;
    end;
    if cboImpresora.Text='' then
    begin
       Application.MessageBox('¡Seleccione impresora!','Error',MB_OK+MB_ICONWARNING);
       cboImpresora.SetFocus;
       Exit;
    end;

    //DEJAR EN CERO PARA QUE NO FALLE EL INSERT INTO O EL UPDATE
    if cboImpresoraCopia.Text='' then
    begin
       cboImpresoraCopia.KeyValue:=0;
    end;
    if cboImpresoraBackup.Text='' then
    begin
       cboImpresoraBackup.KeyValue:=0;
    end;

    //CASILLA VERIFICACION IMPRESORA PADRE
    If (motorbd=BDPARADOX) then
      if (ImpPadre.Checked) then
         impresoraPadre:='True'
      else
      //   CPC.fieldbyname('ImpresoraPadre').Value:=False
    else
    if (ImpPadre.Checked=True) then
      impresoraPadre:='1'
      else
      impresoraPadre:='0';

    //VERIFICAR SI CODIGO YA EXISTE
    //PARA USAR INSERT O UPDATE
    sql:='SELECT id_claseproducto FROM clase_producto WHERE id_claseproducto='''+txtCodigo.Text+'''';
    PQueryADO(ModuloBD.qSS_QExiste,sql,'o','Consulta si existe clase producto');
    if ModuloBD.qSS_QExiste.RecordCount=0 then //NO EXISTE
    begin
      //CADENA SQL CLASE_PRODUCTO INSERT INTO
      sql:='INSERT INTO clase_producto '
                      +'(id_claseproducto, '
                      +'nombre, '
                      +'descripcion) '
                 +'VALUES '
                      +'('''+txtCodigo.Text+''', '
                      +''''+txtNombre.Text+''', '
                      +''''+txtDescripcion.Text+''')';
      PQueryADO(ModuloBD.qSS_Qcpc,sql,'e','Ingreso en clase_producto');
    end
    else
    begin
      //CADENA SQL CLASE_PRODUCTO UPDATE
      sql:='UPDATE clase_producto '
          +'SET nombre='''+Trim(txtNombre.Text)+''', '
                +'descripcion='''+Trim(txtDescripcion.Text)+''' '
          +'WHERE id_claseproducto='''+txtCodigo.Text+'''';
      PQueryADO(ModuloBD.qSS_Qcpc,sql,'e','Modifica nombre y descripcion en clase_producto');
    end;

    //VERIFICAR SI EXISTE CLASE DE PRODUCTO PARA NO GRABAR
    //NO SE PUEDEN REPETIR:
    //id_claseproducto, id_centroingreso, id_periodoatencion,precio
    sql:='SELECT '
                 +'id_claseproducto '
        +'FROM '
                 +'clase_prod_cfg '
        +'WHERE '
                 +'id_claseproducto='''+Trim(txtCodigo.Text)+''' '
                 +'AND id_centroingreso='''+IntToStr(cboCentroIngreso.Keyvalue)+''' '
                 +'AND id_periodoatencion='''+IntToStr(cboPeriodoAtencion.Keyvalue)+''' '
                 +'AND precio='''+cboPrecio.Text+'''';
    PQueryADO(ModuloBD.qSS_QExiste,sql,'o','Consulta si existe');
    if ModuloBD.qSS_QExiste.RecordCount<>0 then
    begin
      sql:='UPDATE clase_prod_cfg SET '
                      +'precio='''+cboPrecio.Text+''', '
                      +'id_centroingreso='''+IntToStr(cboCentroIngreso.KeyValue)+''', '
                      +'id_periodoatencion='''+IntToStr(cboPeriodoAtencion.KeyValue)+''', '
                      +'id_impresora='''+IntToStr(cboImpresora.KeyValue)+''', '
                      +'id_impcopia='''+IntToStr(cboImpresoraCopia.KeyValue)+''', '
                      +'id_impbackup='''+IntToStr(cboImpresoraBackup.KeyValue)+''', '
                      +'impresorapadre='''+impresoraPadre+''', '
                      +'id_claseproducto='''+txtCodigo.Text+''' '
          +'WHERE '
                      +'id_claseproducto='''+Trim(txtCodigo.Text)+''' '
                      +'AND id_centroingreso='''+Trim(centroIngreso)+''' '
                      +'AND id_periodoatencion='''+Trim(periodoAtencion)+''' '
                      +'AND precio='''+Trim(precio)+''''
    end
    else
    begin
      //CADENA SQL CLASE_PROD_CFG
      sql:='INSERT INTO clase_prod_cfg '
                      +'(precio, '
                      +'id_centroingreso, '
                      +'id_periodoatencion, '
                      +'id_impresora, '
                      +'id_impcopia, '
                      +'id_impbackup, '
                      +'impresorapadre, '
                      +'id_Centroentrega, '
                      +'id_claseproducto) '
                 +'VALUES '
                      +'('''+cboPrecio.Text+''', '
                      +''''+IntToStr(cboCentroIngreso.KeyValue)+''', '
                      +''''+IntToStr(cboPeriodoAtencion.KeyValue)+''', '
                      +''''+IntToStr(cboImpresora.KeyValue)+''', '
                      +''''+IntToStr(cboImpresoraCopia.KeyValue)+''', '
                      +''''+IntToStr(cboImpresoraBackup.KeyValue)+''', '
                      +''''+impresoraPadre+''', '
                      +''''+IntToStr(cbx_CentroEntrega.KeyValue)+''', '
                      +''''+txtCodigo.Text+''')';
    end;
    PQueryADO(qSS_query1,sql,'e','Ingreso en clase_prod_cfg');

    //ACTUALIZAR GRILLA CON CLASES DE PRODUCTOS (FORMULARIO ANTERIOR)
    FrmMClase_Producto_Cfg.qSS_QClaseProducto.Active:=False;
    FrmMClase_Producto_Cfg.qSS_QClaseProducto.Active:=True;
    FrmMClase_Producto_Cfg.FormActivate(Sender);

    qSS_query1.filtered:=false;

    sql:='SELECT i.id_impresora, '
              +'pa.id_periodoatencion, '
              +'cfg.id_centroingreso, '
              +'ci.nombre cin, '
              +'pa.nombre pan, '
              +'i.nombre impn, '
              +'h.nombre impcn, '
              +'j.nombre impbn, '
              +'precio, '
              +'cfg.impresorapadre, '
              +'cfg.id_claseproducto, '
              +'cfg.id_impresora id_normal, '
              +'cfg.id_impcopia id_copia, '
              +'cfg.id_impbackup id_backup,' //<-- Alejandra
              +'cfg.id_claseprodcfg, '
              +'ce.id_centroentrega ' //<-- Alejandra
      +'FROM '
              +'Centro_Ingreso ci, '
              +'Clase_Prod_Cfg cfg, '
              +'Periodo_Atencion pa, '
              +'impresora i, '
              +'impresora h, '
              +'impresora j, '
              +'centro_entrega ce '
      +'WHERE '
              +'cfg.id_claseproducto='''+txtCodigo.Text+''' '
      +'AND '
              +'( ci.ID_CentroIngreso = cfg.Id_CentroIngreso ) '
      +'AND '
              +'( pa.Id_PeriodoAtencion = cfg.Id_PeriodoAtencion ) '
      +'AND '
              +'(i.id_impresora=cfg.id_impresora) '
      +'AND '
              +'(h.id_impresora=cfg.ID_IMPBACKUP) '
      +'AND '
              +'(j.id_impresora=cfg.ID_IMPCOPIA) '
      +'AND '
              +'(cfg.id_centroentrega=ce.id_centroentrega) ';

      qSS_query1.Filtered:=False;
      PQueryADO(qSS_Query1,sql,'o','Consulta');

  sql:='SELECT '
              +'id_claseproducto, '
              +'id_centroingreso, '
              +'id_impresora, '
              +'id_periodoatencion, '
              +'precio, '
              +'id_impcopia, '
              +'id_impbackup, '
              +'impresorapadre, '
              +'id_claseprodcfg, '
              +'id_centroentrega '
        +'FROM '
              +'clase_prod_cfg '
        +'WHERE id_claseproducto='''+Trim(txtCodigo.Text)+''' '
        +'ORDER BY '
              +'id_claseproducto';
  PQueryADO(ModuloBD.qSS_Qcpc,sql,'o','Consulta CPC');
end;

procedure TFrmClase_Producto_Cfg.btnEliminarClick(Sender: TObject);
var sql:string;
begin
   if (txtCodigo.Text='') or (centroIngreso='') or (periodoAtencion='') or (precio='') then
   begin
     Application.Messagebox('¡Seleccione clase de producto a eliminar!','Error',MB_ICONERROR);
     DbGrid1.SetFocus;
     Exit;
   end;

   If Application.Messagebox('¿Esta seguro de eliminar?','Eliminar',MB_YESNO)=IDNO then
     Exit;

  sql:='DELETE FROM clase_prod_cfg '
      +'WHERE '
      +'id_claseproducto='''+Trim(txtCodigo.Text)+''' '
      +'AND id_centroingreso='''+Trim(centroIngreso)+''' '
      +'AND id_periodoatencion='''+Trim(periodoAtencion)+''' '
      +'AND precio='''+Trim(precio)+''''
      +' and id_claseprodcfg = '+id_claseprodcfg.Caption;
  PQueryADO(ModuloBD.qSS_QEliminar,sql,'e','Tratando de eliminar');

  //ACTUALIZAR DATOS
  qSS_query1.filtered:=false;

    sql:='SELECT i.id_impresora, '
              +'pa.id_periodoatencion, '
              +'cfg.id_centroingreso, '
              +'ci.nombre cin, '
              +'pa.nombre pan, '
              +'i.nombre impn, '
              +'h.nombre impcn, '
              +'j.nombre impbn, '
              +'bo.nombre bode, '
              +'precio, '
              +'cfg.impresorapadre, '
              +'cfg.id_claseproducto, '
              +'cfg.id_impresora id_normal, '
              +'cfg.id_impcopia id_copia, '
              +'cfg.id_impbackup id_backup, '
              +'cfg.id_bodega id_bodega, ' // <-- Alejandra
              +'cfg.id_claseprodcfg, '
              +'ce.id_centroentrega ' //<-- Alejandra
      +'FROM '
              +'Centro_Ingreso ci, '
              +'Clase_Prod_Cfg cfg, '
              +'Periodo_Atencion pa, '
              +'impresora i, '
              +'impresora h, '
              +'impresora j, '
              +'bodega bo,'
              +'centro_entrega ce '
      +'WHERE '
              +'cfg.id_claseproducto='''+txtCodigo.Text+''' '
      +'AND '
              +'( ci.ID_CentroIngreso = cfg.Id_CentroIngreso ) '
      +'AND '
              +'( pa.Id_PeriodoAtencion = cfg.Id_PeriodoAtencion ) '
      +'AND '
              +'(i.id_impresora=cfg.id_impresora) '
      +'AND '
              +'(h.id_impresora=cfg.ID_IMPBACKUP) '
      +'AND '
              +'(j.id_impresora=cfg.ID_IMPCOPIA) '
      +'AND '
              +'(bo.id_bodega=cfg.ID_bodega) '
      +'AND '
              +'(cfg.id_centroentrega=ce.id_centroentrega) ';

      qSS_query1.Filtered:=False;
      PQueryADO(qSS_Query1,sql,'o','Consulta');

      centroIngreso:='';
      periodoAtencion:='';
      precio:='';
      cboCentroIngreso.KeyValue:=0;
      cboPeriodoAtencion.KeyValue:=0;
      cboImpresora.KeyValue:=0;
      cboPrecio.Text:='';
      cboImpresoraCopia.KeyValue:=0;
      cboImpresoraBackup.KeyValue:=0;
      ImpPadre.Checked:=false;
      cboBodega.KeyValue:=0;

      id_claseprodcfg.Caption:='00';
      //fin Alejandra



end;
//****************************************************************************//
procedure TFrmClase_Producto_Cfg.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  qSS_Query1.Close;
  ModuloBD.qSS_QExiste.Close;
  qSS_QCentroIngreso.Close;
  qSS_QPeriodoAtencion.Close;
  qSS_QImpresora.Close;
  qSS_QImpresoraCopia.Close;
  qSS_QImpresoraBackup.Close;
  ModuloBD.qSS_Qcpc.Close;

  txtCodigo.Text:='';
  centroIngreso:='';
  periodoAtencion:='';
  precio:='';

end;
//****************************************************************************//
procedure TFrmClase_Producto_Cfg.cboPrecioKeyPress(Sender: TObject;
  var Key: Char);
begin
  Key:=chr(0);
end;
procedure TFrmClase_Producto_Cfg.Check_MonitorClick(Sender: TObject);
Var
s:String;
begin

    if Check_Monitor.Checked=True then
          s:='update clase_producto set monitor=1 where id_claseproducto='+Txtcodigo.text
        else
          s:='update clase_producto set monitor=1 where id_claseproducto='+Txtcodigo.Text;

          ModuloBD.qSS_QMonitor.Close;
          ModuloBD.qSS_QMonitor.SQL.Clear;
          ModuloBD.qSS_QMonitor.SQL.Add(s);
          ModuloBD.qSS_QMonitor.Open;

end;

procedure TFrmClase_Producto_Cfg.btnGrabarClick(Sender: TObject);
var sql:string;
begin
  //VERIFICAR SI CODIGO YA EXISTE
  //PARA USAR INSERT O UPDATE
  sql:='SELECT id_claseproducto FROM clase_producto WHERE id_claseproducto='''+txtCodigo.Text+'''';
  PQueryADO(ModuloBD.qSS_QExiste,sql,'o','Consulta si existe clase producto');
  if ModuloBD.qSS_QExiste.RecordCount=0 then //NO EXISTE
  begin
    //CADENA SQL CLASE_PRODUCTO INSERT INTO
    sql:='INSERT INTO clase_producto '
                    +'(id_claseproducto, '
                    +'nombre, '
                    +'descripcion) '
               +'VALUES '
                    +'('''+txtCodigo.Text+''', '
                    +''''+txtNombre.Text+''', '
                    +''''+txtDescripcion.Text+''')';
    PQueryADO(ModuloBD.qSS_Qcpc,sql,'e','Ingreso en clase_producto');
  end
  else
  begin
    //CADENA SQL CLASE_PRODUCTO UPDATE
    sql:='UPDATE clase_producto '
        +'SET nombre='''+Trim(txtNombre.Text)+''', '
              +'descripcion='''+Trim(txtDescripcion.Text)+''' '
        +'WHERE id_claseproducto='''+txtCodigo.Text+'''';
    PQueryADO(ModuloBD.qSS_Qcpc,sql,'e','Modifica nombre y descripcion en clase_producto');
  end;

  //ACTUALIZAR GRILLA CON CLASES DE PRODUCTOS (FORMULARIO ANTERIOR)
  FrmMClase_Producto_Cfg.qSS_QClaseProducto.Active:=False;
  FrmMClase_Producto_Cfg.qSS_QClaseProducto.Active:=True;
  FrmMClase_Producto_Cfg.FormActivate(Sender);
end;
//****************************************************************************//
procedure TFrmClase_Producto_Cfg.btnGrabaDetalleClick(Sender: TObject);
var
  i,Code:Integer;
  sql:string;
  impresoraPadre,check_cocina:string;
  agregando:boolean;
  // inicio Alejandra
  btnseleccion: integer;
  //fin Alejandra
begin
    //VALIDAR DATOS
    if Trim(txtNombre.Text) = '' then
    begin
       Application.MessageBox('¡Ingrese el nombre!','Error',MB_OK+MB_ICONWARNING);
       txtNombre.SetFocus;
       Exit;
    end;
    if Trim(txtDescripcion.Text) = '' then
    begin
       Application.MessageBox('¡Ingrese la descripción!','Error',MB_OK+MB_ICONWARNING);
       txtDescripcion.SetFocus;
       Exit;
    end;
    if cboCentroIngreso.Text='' then
    begin
       Application.MessageBox('¡Seleccione centro de ingreso!','Error',MB_OK+MB_ICONWARNING);
       cboCentroIngreso.SetFocus;
       Exit;
    end;
    if cboPeriodoAtencion.Text='' then
    begin
       Application.MessageBox('¡Seleccione período de atención!','Error',MB_OK+MB_ICONWARNING);
       cboPeriodoAtencion.SetFocus;
       Exit;
    end;
    Val(cboPrecio.Text,I,Code);
    if (Code<>0) or (i<=0) then
    begin
      Application.MessageBox('¡Seleccione el precio!','Error',MB_OK+MB_ICONWARNING);
      cboPrecio.SetFocus;
      Exit;
    end;
    if cboImpresora.Text='' then
    begin
       Application.MessageBox('¡Seleccione impresora!','Error',MB_OK+MB_ICONWARNING);
       cboImpresora.SetFocus;
       Exit;
    end;

    if HABILITA_INVENTARIO=False then
     begin
        cboBodega.KeyValue:=1;
     end;

    if cboBodega.Text='' then
    begin
       Application.MessageBox('¡Seleccione bodega!','Error',MB_OK+MB_ICONWARNING);
       cboBodega.SetFocus;
       Exit;
    end;

    btnGrabarClick(Sender); //BOTON DE ARRIBA

    //IMPRESORA NINGUNA
    if cboImpresoraCopia.Text='' then
       cboImpresoraCopia.KeyValue:=4; //IMPRESORA:NINGUNA

    if cboImpresoraBackup.Text='' then
       cboImpresoraBackup.KeyValue:=4;//IMPRESORA:NINGUNA

    //CASILLA VERIFICACION IMPRESORA PADRE
    If (motorbd=BDPARADOX) then
      if (ImpPadre.Checked) then
         impresoraPadre:='True'
      else
      //   CPC.fieldbyname('ImpresoraPadre').Value:=False
    else
    if (ImpPadre.Checked=True) then
      impresoraPadre:='1'
      else
      impresoraPadre:='0';

    //VERIFICAR SI CODIGO YA EXISTE
    //PARA USAR INSERT O UPDATE
    sql:='SELECT id_claseproducto FROM clase_producto WHERE id_claseproducto='''+txtCodigo.Text+'''';
    PQueryADO(ModuloBD.qSS_QExiste,sql,'o','Consulta si existe clase producto');
    if ModuloBD.qSS_QExiste.RecordCount=0 then //NO EXISTE
    begin
      //CADENA SQL CLASE_PRODUCTO INSERT INTO
      sql:='INSERT INTO clase_producto '
                      +'(id_claseproducto, '
                      +'nombre, '
                      +'descripcion,subida_cloud) '
                 +'VALUES '
                      +'('''+txtCodigo.Text+''', '
                      +''''+txtNombre.Text+''', '
                      +''''+txtDescripcion.Text+''',0)';
      PQueryADO(ModuloBD.qSS_Qcpc,sql,'e','Ingreso en clase_producto');
    end
    else
    begin
      //CADENA SQL CLASE_PRODUCTO UPDATE
      sql:='UPDATE clase_producto '
          +'SET nombre='''+Trim(txtNombre.Text)+''',subida_cloud=0, '
              +'descripcion='''+Trim(txtDescripcion.Text)+''' '
          +'WHERE id_claseproducto='''+txtCodigo.Text+'''';
      PQueryADO(ModuloBD.qSS_Qcpc,sql,'e','Modifica nombre y descripcion en clase_producto');
    end;

    //VERIFICAR SI EXISTE CLASE DE PRODUCTO PARA NO GRABAR
    //NO SE PUEDEN REPETIR:
    //id_claseproducto, id_centroingreso, id_periodoatencion,precio

   if cbx_CentroEntrega.Text='' then
      begin
          cbx_CentroEntrega.KeyValue:=0;
       end;



    //---- inicio Alejandra
    sql:='SELECT * FROM clase_prod_cfg WHERE'
        +' id_centroingreso='''+IntToStr(cboCentroIngreso.KeyValue)+''' '
        +'AND id_periodoatencion='''+IntToStr(cboPeriodoAtencion.KeyValue)+''' '
        +'AND id_impresora='''+IntToStr(cboImpresora.KeyValue)+''' '
        +'AND precio='''+cboPrecio.Text+''' '
        +'AND id_impcopia='''+IntToStr(cboImpresoraCopia.KeyValue)+''' '
        +'AND id_impbackup='''+IntToStr(cboImpresoraBackup.KeyValue)+''' '
        +'AND impresorapadre='''+impresoraPadre+''' '
        +'AND id_bodega='''+IntToStr(cboBodega.KeyValue)+''' '
        +'AND id_claseproducto='''+txtCodigo.Text+''' '
        +'AND id_centroentrega='''+IntToStr(cbx_CentroEntrega.KeyValue)+''' ';

    PQueryADO(ModuloBD.qSS_QExiste,sql,'o','revisa modificacion');

    if (id_claseprodcfg.Caption<>'00') then
        begin       //busco el registro segun los datos en el formulario
          if ModuloBD.qSS_QExiste.RecordCount=0 then         //si no encuentra, entonces esta modificado
            begin
                      sql:='INSERT INTO clase_prod_cfg'
                         +'(id_centroingreso,id_periodoatencion,'
                         +'id_impresora,precio,'
                         +'id_impcopia,id_impbackup,'
                         +'impresorapadre,id_bodega,id_claseproducto,id_centroentrega)'
                         +' VALUES('''+IntToStr(cboCentroIngreso.KeyValue)+''','''+IntToStr(cboPeriodoAtencion.KeyValue)+''','
                         +''''+IntToStr(cboImpresora.KeyValue)+''','''+cboPrecio.Text+''','
                         +''''+IntToStr(cboImpresoraCopia.KeyValue)+''','''+IntToStr(cboImpresoraBackup.KeyValue)+''','
                         +''''+impresoraPadre+''','''+IntToStr(cboBodega.KeyValue)+''','''+txtCodigo.Text+''','''+IntToStr(cbx_CentroEntrega.KeyValue)+''')';
                      PQueryADO(ModuloBD.qSS_QExiste,sql,'e','revisa modificacion');
                      id_claseprodcfg.Caption:='00';
                //end;
            end
          else
                ShowMessage('El registro ya existe');
                id_claseprodcfg.Caption:='00';
        end
    else
        begin
          if ModuloBD.qSS_QExiste.RecordCount<>0 then
            begin
                showMessage('El registro ya existe');
                exit;
            end
          else
            begin
                sql:='INSERT INTO clase_prod_cfg'
                +'(id_centroingreso,id_periodoatencion,'
                +'id_impresora,precio,'
                +'id_impcopia,id_impbackup,'
                +'impresorapadre,id_bodega,id_claseproducto,id_centroentrega)'
                +' VALUES('''+IntToStr(cboCentroIngreso.KeyValue)+''','''+IntToStr(cboPeriodoAtencion.KeyValue)+''','
                +''''+IntToStr(cboImpresora.KeyValue)+''','''+cboPrecio.Text+''','
                +''''+IntToStr(cboImpresoraCopia.KeyValue)+''','''+IntToStr(cboImpresoraBackup.KeyValue)+''','
                +''''+impresoraPadre+''','''+IntToStr(cboBodega.KeyValue)+''','''+txtCodigo.Text+''','''+IntToStr(cbx_CentroEntrega.KeyValue)+''')';
                PQueryADO(ModuloBD.qSS_QExiste,sql,'e','revisa modificacion');
                id_claseprodcfg.Caption:='00';
            end;
        end;
   //vuelve a nada los valores de entrada
   cboCentroIngreso.KeyValue:=0;
   cboPeriodoAtencion.KeyValue:=0;
   cboImpresora.KeyValue:=0;
   cboPrecio.Text:='';
   cboImpresoraCopia.KeyValue:=0;
   cboImpresoraBackup.KeyValue:=0;
   ImpPadre.Checked:=false;
   cboBodega.KeyValue:=0;
   cbx_CentroEntrega.KeyValue:=0;

    //ACTUALIZAR GRILLA CON CLASES DE PRODUCTOS (FORMULARIO ANTERIOR)
    FrmMClase_Producto_Cfg.qSS_QClaseProducto.Active:=False;
    FrmMClase_Producto_Cfg.qSS_QClaseProducto.Active:=True;
    FrmMClase_Producto_Cfg.FormActivate(Sender);

    qSS_query1.filtered:=false;

    sql:='SELECT i.id_impresora, '
              +'pa.id_periodoatencion, '
              +'cfg.id_centroingreso, '
              +'ci.nombre cin, '
              +'pa.nombre pan, '
              +'i.nombre impn, '
              +'h.nombre impcn, '
              +'j.nombre impbn, '
              +'bo.nombre bode, '
              +'precio, '
              +'cfg.impresorapadre, '
              +'cfg.id_claseproducto, '
              +'cfg.id_impresora id_normal, '
              +'cfg.id_impcopia id_copia, '
              +'cfg.id_impbackup id_backup, '
              +'cfg.id_bodega id_bodega, ' //<-- Alejandra
              +'cfg.id_claseprodcfg,'
              +'ce.Descripcion as centrega,'
              +'ce.id_centroentrega '
              +'FROM '
              +'Centro_Ingreso ci, '
              +'Clase_Prod_Cfg cfg, '
              +'Periodo_Atencion pa, '
              +'impresora i, '
              +'impresora h, '
              +'impresora j, '
              +'bodega bo, '
              +'centro_entrega ce '
      +'WHERE '
              +'cfg.id_claseproducto='''+txtCodigo.Text+''' '
      +'AND '
              +'( ci.ID_CentroIngreso = cfg.Id_CentroIngreso ) '
      +'AND '
              +'( pa.Id_PeriodoAtencion = cfg.Id_PeriodoAtencion ) '
      +'AND '
              +'(i.id_impresora=cfg.id_impresora) '
      +'AND '
              +'(h.id_impresora=cfg.ID_IMPBACKUP) '
      +'AND '
              +'(j.id_impresora=cfg.ID_IMPCOPIA) '
      +'AND '
              +'(bo.id_bodega=cfg.ID_bodega) '
      +'AND '
              +'(cfg.id_centroentrega=ce.id_centroentrega) ';

      qSS_query1.Filtered:=False;
      PQueryADO(qSS_Query1,sql,'o','Consulta');

  sql:='SELECT '
              +'id_claseproducto, '
              +'id_centroingreso, '
              +'id_impresora, '
              +'id_periodoatencion, '
              +'precio, '
              +'id_impcopia, '
              +'id_impbackup, '
              +'impresorapadre, '
              +'id_bodega, '   // <-- Alejandra
              +'id_claseprodcfg, ' // <-- Alejandra
              +'id_centroentrega '
        +'FROM '
              +'clase_prod_cfg '
        +'WHERE id_claseproducto='''+Trim(txtCodigo.Text)+''' '
        +'ORDER BY '
              +'id_claseproducto';
  PQueryADO(ModuloBD.qSS_Qcpc,sql,'o','Consulta CPC');
end;
//****************************************************************************//
procedure TFrmClase_Producto_Cfg.DBGrid1KeyUp(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin

   //**MISMO CODIGO QUE HAY EN DBGRID EVENTO CELL CLICK**//

   if qSS_query1.RecordCount=0 then
     Exit;

  //GUARDAMOS DATOS EN VARIABLES POR SI HAY MODIFICACION PARA PREGUNTAR EN EL WHERE
  centroIngreso:=qSS_query1.fieldbyname('id_centroingreso').AsString;
  periodoAtencion:=qSS_query1.fieldbyname('id_periodoatencion').AsString;
  precio:=Trim(qSS_query1.fieldbyname('precio').AsString);
  cboCentroIngreso.KeyValue:=qSS_query1.fieldbyname('id_centroingreso').AsString;
  cboPeriodoAtencion.KeyValue:=qSS_query1.fieldbyname('id_periodoatencion').AsString;
  cboPrecio.Text:=Trim(qSS_query1.fieldbyname('precio').AsString);
  cboImpresora.KeyValue:=qSS_query1.fieldbyname('id_normal').AsString;
  cboImpresoraCopia.KeyValue:=qSS_query1.fieldbyname('id_copia').AsString;
  cboImpresoraBackup.KeyValue:=qSS_query1.fieldbyname('id_backup').AsString;
  cboBodega.KeyValue:=qSS_query1.fieldbyname('id_bodega').AsString;

  if (MOTORBD=BDPARADOX) then begin
    ImpPadre.Checked:=qSS_Query1.fieldbyname('impresorapadre').asboolean;
  end
  else begin
  if qSS_Query1.fieldbyname('impresorapadre').Value=1 then
    ImpPadre.Checked:=true
  else
    ImpPadre.Checked:=false;
  end;
end;
//****************************************************************************//
procedure TFrmClase_Producto_Cfg.Bt_EditaClick(Sender: TObject);
Var
   s,sql,ImpresoraPadre:String;
begin

    sql:='SELECT * FROM clase_prod_cfg WHERE'
        +' id_centroingreso='''+IntToStr(cboCentroIngreso.KeyValue)+''' '
        +'AND id_periodoatencion='''+IntToStr(cboPeriodoAtencion.KeyValue)+''' '
        +'AND id_impresora='''+IntToStr(cboImpresora.KeyValue)+''' '
        +'AND precio='''+cboPrecio.Text+''' '
        +'AND id_impcopia='''+IntToStr(cboImpresoraCopia.KeyValue)+''' '
        +'AND id_impbackup='''+IntToStr(cboImpresoraBackup.KeyValue)+''' '
        +'AND impresorapadre='''+impresoraPadre+''' '
        +'AND id_bodega='''+IntToStr(cboBodega.KeyValue)+''' '
        +'AND id_centroentrega='''+IntToStr(cbx_CentroEntrega.KeyValue)+''' '
        +'AND id_claseproducto='''+txtCodigo.Text+''' ';
           PQueryADO(ModuloBD.qSS_QExiste,sql,'o','revisa modificacion');

           if ModuloBD.qSS_QExiste.RecordCount>0 then
                 begin
                   ShowMessage('La configuración ya existe ');
                   exit;
                 end;

   if id_claseprodcfg.Caption = '00' then begin
       ShowMessage('Debe seleccionar una fila de la grilla que EDITAR');
       Exit;
   end;

   If Application.Messagebox('¿Esta seguro de EDITAR el registro?','Eliminar',MB_YESNO)=IDNO then
     Exit;

   if ImpPadre.Checked then
     ImpresoraPadre:='1'
   else
     ImpresoraPadre:='0';

   s:='update clase_prod_cfg set '
     +' id_centroingreso = '+IntToStr(cboCentroIngreso.keyvalue)
     +', id_impresora = '+IntToStr(cboImpresora.KeyValue)
     +', id_periodoatencion = '+IntToStr(cboPeriodoAtencion.KeyValue)
     +', precio = '+cboprecio.Text
     +', id_impcopia = '+IntToStr(cboImpresoraCopia.KeyValue)
     +', id_impbackup = '+IntToStr(cboImpresoraBackup.KeyValue)
     +', impresorapadre = '+ImpresoraPadre
     +',subida_cloud=0'
     +', id_bodega = '+IntToStr(cboBodega.KeyValue)
     +', id_centroentrega ='+IntToStr(cbx_CentroEntrega.KeyValue)
     +' Where id_claseprodcfg = '+id_claseprodcfg.caption;
   PQueryADO(ModuloBD.qSS_Qcpc,s,'e','Actualizando la clase_producto');

   s:='SELECT i.id_impresora,pa.id_periodoatencion,cfg.id_centroingreso,ci.nombre cin, '
     +'pa.nombre pan, i.nombre impn, h.nombre impcn, j.nombre impbn, bo.nombre bode, '
     +'precio, cfg.impresorapadre, cfg.id_claseproducto, cfg.id_impresora id_normal, '
     +'cfg.id_impcopia id_copia, cfg.id_impbackup id_backup, cfg.id_bodega id_bodega, '
     +'cfg.id_claseprodcfg,ce.id_Centroentrega,'
     +'ce.descripcion as centrega '
     +'FROM '
     +'Centro_Ingreso ci, '
     +'Clase_Prod_Cfg cfg, '
     +'Periodo_Atencion pa, '
     +'impresora i, '
     +'impresora h, '
     +'impresora j, '
     +'bodega bo, '
     +'centro_entrega ce '
     +'WHERE cfg.id_claseproducto='''+txtCodigo.Text+''' '
     +'AND ( ci.ID_CentroIngreso = cfg.Id_CentroIngreso ) '
     +'AND ( pa.Id_PeriodoAtencion = cfg.Id_PeriodoAtencion ) '
     +'AND (i.id_impresora=cfg.id_impresora) '
     +'AND (h.id_impresora=cfg.ID_IMPBACKUP) '
     +'AND (j.id_impresora=cfg.ID_IMPCOPIA) '
     +'AND (bo.id_bodega=cfg.ID_BODEGA) '
     +'AND (cfg.id_centroentrega=ce.id_centroentrega) ';
   PQueryADO(qSS_Query1,s,'o','Consulta');

   qSS_Query1.Open;
end;

function TFrmClase_Producto_Cfg.Text2BD(S:String):String;
var
  I,Largo:Integer;
  M:Char;
  Palabra:String;
begin
   Palabra:='';
   I:=1;
   Largo:=Length(S);
   while (I <= Largo) do
    begin
      M:=S[I];
      if ((((Ord(M)>=33) and (Ord(M)<=41) and (Ord(M)<>37)) or ((Ord(M)>=58) and (Ord(M)<=64))) or (((Ord(M)>=91) and (Ord(M)<=96)) or ((M='¿') or (M='¡'))) or
         (((Ord(M)>=123) and (Ord(M)<=163)) or ((Ord(M)>=166) and (Ord(M)<=208)))) or ((((Ord(M)>=210) and (Ord(M)<=240)) or ((Ord(M)>=242) and (Ord(M)<=254)))) then
        begin
           Palabra:=M+Palabra;
           Delete(S,I,1); //Borra del String S, la Posicion I un caracter
           Dec(Largo);  //Disminuye el Tamaño(Cifra) del String S
        end
       else
        Inc(I);
    end;

   Text2BD:=S;
end;

procedure TFrmClase_Producto_Cfg.txtNombreExit(Sender: TObject);
begin
    txtnombre.Text:=trim(text2bd(txtnombre.Text));
end;

procedure TFrmClase_Producto_Cfg.txtDescripcionExit(Sender: TObject);
begin
    txtdescripcion.Text:=trim(text2bd(txtdescripcion.Text));
end;

end.

