unit UFormOrdencompra;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Menus, StdCtrls, Mask, Buttons, ExtCtrls, Grids, DBGrids, Db, Sndkey32,decgral,shared,
  Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, cxButtons;

type
  TFormOrdencompra = class(TForm)
    DCompra: TDataSource;
    DBCompra: TDBGrid;
    Panel1: TPanel;
    Editar: TcxButton;
    Nuevo: TcxButton;
    Borrar: TcxButton;
    BtnSalir: TcxButton;
    GroupBox2: TGroupBox;
    MainMenu1: TMainMenu;
    Menu1: TMenuItem;
    Eorden: TEdit;
    Nuevo1: TMenuItem;
    Editar1: TMenuItem;
    Borrar1: TMenuItem;
    N1: TMenuItem;
    Salir1: TMenuItem;
    RadioGroup1: TRadioGroup;
    RadioButton2: TRadioButton;
    RadioButton1: TRadioButton;
    RadioButton3: TRadioButton;
    Ayuda1: TMenuItem;
    qSS_QCompra: TADOQuery;
    qSS_Qlee2: TADOQuery;
    qSS_QTodo: TADOQuery;
    qSS_QRoll: TADOQuery;
    qSS_Qorden: TADOQuery;
    qSS_Qlee: TADOQuery;
    qSS_QCompraid_orden: TIntegerField;
    qSS_QCompranorden: TIntegerField;
    qSS_QCompraid_proveedor: TIntegerField;
    qSS_QCompraestado: TWideStringField;
    qSS_QCompraobservacion: TWideStringField;
    qSS_QComprafecha_creacion: TDateField;
    qSS_QComprafecha_modificacion: TDateField;
    qSS_QCompratotal_orden: TFloatField;
    qSS_QCompranombre: TWideStringField;
    qSS_QComprarut: TIntegerField;
    qSS_QCompradv: TWideStringField;
    qSS_QleeID_ARTICULO: TAutoIncField;
    qSS_QleeNOMBRE: TWideStringField;
    qSS_Qleeprecio: TBCDField;
    qSS_QleeSINICIAL: TFloatField;
    qSS_QleeSMIN: TFloatField;
    qSS_QleeSMAX: TFloatField;
    qSS_QleeID_BODEGA: TIntegerField;
    qSS_QleeID_GRUPO: TIntegerField;
    qSS_QleeDESCRIPCION: TWideStringField;
    qSS_QleeSFINAL: TFloatField;
    qSS_QleePERIODO: TIntegerField;
    qSS_QleeMARCA: TIntegerField;
    qSS_QleeIMPUESTO1: TFloatField;
    qSS_QleeIMPUESTO2: TFloatField;
    qSS_Qleeactivo: TIntegerField;
    qSS_QleeULTPRECIO: TFloatField;
    qSS_QleeID_RECETA: TIntegerField;
    qSS_Qleecostoini: TBCDField;
    qSS_Qleecostoini_anterior: TBCDField;
    qSS_Qleeid_artpadre: TIntegerField;
    qSS_QleeCODIGO_BARRA_UCOMPRA: TWideStringField;
    qSS_QleeCODIGO_BARRA_UINVENTARIO: TWideStringField;
    qSS_QleeDIAS_REFRIGERADO: TIntegerField;
    qSS_QleeDIAS_DESCONGELACION: TIntegerField;
    qSS_QleeDIAS_CONGELACION: TIntegerField;
    qSS_QleeDIAS_SECO: TIntegerField;
    qSS_Qleecodigo_softland: TWideStringField;
    qSS_Qleeflete: TBCDField;
    qSS_QleeTRANSFORMADO: TIntegerField;
    qSS_Qleereduce_imp: TIntegerField;
    qSS_QleeSUBIDA_CLOUD: TIntegerField;
    qSS_QleeELIMINADO: TIntegerField;
    qSS_QleeDIAS_VENCIMIENTO: TIntegerField;
    qSS_QleeFECHA_CREACION: TDateField;
    qSS_QleeCENTRALIZADO: TIntegerField;
    qSS_QleeID_COMISION: TStringField;
    qSS_Qlee2ID_ORDEN: TIntegerField;
    qSS_Qlee2NORDEN: TIntegerField;
    qSS_Qlee2ID_PROVEEDOR: TIntegerField;
    qSS_Qlee2FECHA_CREACION: TDateField;
    qSS_Qlee2ESTADO: TWideStringField;
    qSS_Qlee2FECHA_MODIFICACION: TDateField;
    qSS_Qlee2ID_OPERADOR: TIntegerField;
    qSS_Qlee2TOTAL_ORDEN: TFloatField;
    qSS_Qlee2GUIA: TWideStringField;
    qSS_Qlee2observacion: TWideStringField;
    qSS_Qlee2EXTERNA: TIntegerField;
    qSS_Qlee2EXT_NOMBRE: TWideStringField;
    qSS_Qlee2EXT_DIRECCION: TWideStringField;
    qSS_Qlee2EXT_FONO: TWideStringField;
    qSS_Qlee2FACTURA: TWideStringField;
    qSS_Qlee2observacion2: TWideStringField;
    qSS_Qlee2SUBIDA_CLOUD: TIntegerField;
    qSS_Qlee2ID_ORDEN_1: TIntegerField;
    qSS_Qlee2ID_ARTICULO: TIntegerField;
    qSS_Qlee2CANTIDAD: TFloatField;
    qSS_Qlee2PRECIO: TFloatField;
    qSS_Qlee2ESTADO_1: TIntegerField;
    qSS_Qlee2ID_PROVEEDOR_1: TIntegerField;
    qSS_Qlee2NFACTURA: TWideStringField;
    qSS_Qlee2SUBIDA_CLOUD_1: TIntegerField;
    qSS_Qlee2ACTIVO: TIntegerField;
    procedure NuevoClick(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
 
    procedure EOrdenExit(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure RadioButton3Click(Sender: TObject);
    procedure EordenKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBCompraKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Ayuda1Click(Sender: TObject);
    procedure EordenChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormOrdencompra: TFormOrdencompra;

implementation

uses UFormIngreso, UFormAcOrden, main, UFormAcOrden1, DmBD;

{$R *.DFM}

procedure TFormOrdencompra.NuevoClick(Sender: TObject);
begin
     Application.CreateForm(TFormIngreso, FormIngreso);
     FormIngreso.showmodal;
     FormIngreso.free;
     ModuloBD.qSS_qlee1.sql.Clear;
     ModuloBD.qSS_qlee1.sql.Add('delete from orden where id_proveedor is null');
     ModuloBD.qSS_qlee1.ExecSQL;
end;

procedure TFormOrdencompra.EditarClick(Sender: TObject);
begin
     if qSS_QCompraId_orden.AsString < '0' then
     begin
          showmessage('No hay ordenes para editar');
          exit;
     end;

     if not TienePrivilegio(Operador,EDICION_ORDEN_COMPRA) then begin
         Showmessage('Usted NO tiene privilegios para '+chr(13)
                    +'Editar Ordenes de Compra!!!');
         exit;
     end;

     Application.CreateForm(TFormAcOrden, FormAcOrden);
     FormAcOrden.showmodal;
     FormAcOrden.Destroy;

end;

procedure TFormOrdencompra.FormActivate(Sender: TObject);
begin

     if not TienePrivilegio(Operador,EDICION_ORDEN_COMPRA) then
         Editar.Enabled:=false
     else
         Editar.Enabled:=true;
         
     ModuloBD.qSS_qlee1.sql.Clear;
     ModuloBD.qSS_qlee1.sql.Add('delete from orden where id_proveedor is null');
     ModuloBD.qSS_qlee1.ExecSQL;
     qSS_qcompra.close;
     qSS_qcompra.open;
end;

procedure TFormOrdencompra.BorrarClick(Sender: TObject);
var
   coma,id_operador:string;
   i:integer;
   id_turno:integer;
begin
     coma:=char(39);
     if qSS_QcompraId_orden.AsString <= '' then
        exit;

    if MessageDlg('¿Borrar Registro ?',mtConfirmation, [mbYes, mbNo], 0) = mrYes then
     begin
           qSS_Qlee.sql.Clear;
           qSS_Qlee.sql.Add('select * from guia where id_orden ='
           + qSS_QCompraId_orden.AsString);
           qSS_Qlee.open;
           if qSS_Qlee.RecordCount > 0 then
           begin
             showmessage('Posee guia despacho asociada');
             exit;
          end;
          qSS_qlee2.sql.Clear;
          qSS_qlee2.sql.Add('select * from orden o , detalle_orden od where o.id_orden='
          +  qSS_qcompraid_orden.AsString + ' and o.id_orden=od.id_orden');
          qSS_qlee2.open;

          ModuloBD.qSS_qllenatab.sql.Clear;
          ModuloBD.qSS_qllenatab.sql.Add('delete from orden where id_orden = '
          + qSS_qcompraid_orden.AsString );
          ModuloBD.qSS_qllenatab.ExecSQL;

          ModuloBD.qSS_qllenatab.sql.Clear;
          ModuloBD.qSS_qllenatab.sql.Add('delete from detalle_orden where id_orden = '
          + qSS_qcompraid_orden.AsString );
          ModuloBD.qSS_qllenatab.ExecSQL;

          qSS_qlee2.First;
          i:=0;
          while  i < qSS_qlee2.RecordCount do
          begin
             if qSS_qlee2id_articulo.AsString <>'' then
             begin
             ModuloBD.qSS_qllenatab.sql.Clear;
             ModuloBD.qSS_qllenatab.sql.Add('update articulo set marca=0, subida_cloud=0 where id_articulo='+qSS_Qlee2Id_articulo.AsString);
             ModuloBD.qSS_qllenatab.ExecSQL;
             end;
             i:=i+1;
             qSS_qlee2.Next;
          end;
          ModuloBD.qSS_qllenatab.sql.Clear;
          ModuloBD.qSS_qllenatab.sql.Add('delete from modorden where id_orden = '
          +  coma + qSS_qcompraid_orden.AsString + coma );
          ModuloBD.qSS_qllenatab.ExecSQL;
          ModuloBD.qSS_qllenatab.sql.Clear;
          ModuloBD.qSS_qllenatab.sql.Add('select * from operador where login =' + #39 + mainform.login + #39);
          ModuloBD.qSS_qllenatab.open;
          id_operador:=ModuloBD.qSS_qllenatab.fieldbyname('id_operador').asstring;
          formatsettings.ShortDateFormat:='MM/DD/YYYY';
          id_turno:=FnSelectTurno;
                 if GetIP(Host, IP, Err) then
                    IP:=IP
                 ELSE
                    IP:='';
          ModuloBD.qSS_qllenatab.sql.Clear;
          ModuloBD.qSS_qllenatab.sql.Add('insert into operador_transaccion'
          + '(id_operador,login,id_tipo_registro,N_registro,fecha,observacion,hora,turno,NUMERO_IP)'
          + ' values('
          + id_operador + ','
          + #39 + MainForm.login + #39 + ','
          + inttostr(3) + ','
          + qSS_QCompraNorden.AsString + ','
          + #39 + fechabd(date) + #39 + ','
          + #39 + ' Borró la orden de compra N° ' + qSS_QCompraNorden.AsString
          + ' del proveedor ' + qSS_QCompranombre.AsString +   #39 + ','
          + #39 + TimeToStr(time) + #39 + ','
          +IntToStr(id_turno)+','
          +''''+IP+''')'
          );
          ModuloBD.qSS_qllenatab.ExecSQL;
          qSS_qcompra.close;
          qSS_qcompra.open;
     end;
end;

procedure TFormOrdencompra.EOrdenExit(Sender: TObject);
var
coma:string;
i,code:integer;
begin
     if eorden.Text='' then
     begin
          qSS_qcompra.Filter:='';
     end
     else
     begin
          val(eorden.Text,i,code);
          coma:=char(39);
          if code<>0 then
          begin
               eorden.Clear;
               qSS_qcompra.Filter:='';
               Eorden.SetFocus;
          end
          else
          begin
               qSS_qcompra.Filter:= 'Norden ='+ eorden.Text;
               if qSS_qcompra.RecordCount<=0 then
               begin
                    eorden.SetFocus;
               end;
          end;
     end;
end;

procedure TFormOrdencompra.BtnSalirClick(Sender: TObject);
begin
     modalresult:=1;
     qSS_Qorden.close;
     qSS_QRoll.close;
     qSS_QTodo.close;
     ModuloBD.qSS_QLLenaTab.close;
     ModuloBD.qSS_Qlee.close;
     qSS_QCompra.close;
     ModuloBD.qSS_Qlee1.close;
     qSS_Qlee2.close;
end;

procedure TFormOrdencompra.RadioButton1Click(Sender: TObject);
begin
     qSS_QCompra.sql.Clear;
     qSS_QCompra.sql.Add('select p.dv,p.rut,o.id_orden,o.norden,o.id_proveedor,o.estado,o.observacion,'
                     +'o.fecha_creacion,o.fecha_modificacion,o.total_orden,p.nombre '
                     +'from orden o, proveedor p where o.id_proveedor=p.id_proveedor '
                     +'and o.guia is null and o.factura is null order by p.Nombre');
     qSS_QCompra.open;
end;

procedure TFormOrdencompra.RadioButton2Click(Sender: TObject);
begin
     qSS_QCompra.sql.Clear;
     qSS_QCompra.sql.Add('select p.dv,p.rut,o.id_orden,o.norden,o.id_proveedor,o.estado,o.observacion,'
                     +'o.fecha_creacion,o.fecha_modificacion,o.total_orden,p.nombre '
                     +'from orden o, proveedor p where o.id_proveedor=p.id_proveedor '
                     +'and o.guia is null and o.factura is null order by o.norden');
     qSS_QCompra.open;
end;

procedure TFormOrdencompra.RadioButton3Click(Sender: TObject);
begin
     qSS_QCompra.sql.Clear;
     qSS_QCompra.sql.Add('select p.dv,p.rut,o.id_orden,o.norden,o.id_proveedor,o.estado,o.observacion,'
                     +'o.fecha_creacion,o.fecha_modificacion,o.total_orden,p.nombre '
                     +'from orden o, proveedor p where o.id_proveedor=p.id_proveedor '
                     +'and o.guia is null and o.factura is null order by o.fecha_creacion');
     qSS_QCompra.open;
end;

procedure TFormOrdencompra.EordenKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
if (Key = VK_RETURN) then
    SendKeys('{TAB}', false);
end;

procedure TFormOrdencompra.DBCompraKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_RETURN) then
     begin
     if qSS_QCompraId_orden.AsString < '0' then
     begin
          showmessage('No hay ordenes para editar');
          exit;
     end;
     Application.CreateForm(TFormAcOrden, FormAcOrden);
     FormAcOrden.showmodal;
     FormAcOrden.Destroy;
     end;
end;

procedure TFormOrdencompra.Ayuda1Click(Sender: TObject);
begin
Application.HelpJump('ejemplo');
end;

procedure TFormOrdencompra.EordenChange(Sender: TObject);
begin
     qSS_QCompra.Filtered:=True;
     qSS_QCompra.Filter:='Nombre='+#39+EOrden.text+'*'+#39;

     if qSS_QCompra.eof then begin
          qSS_QCompra.Filtered:=false;
          EOrden.Text:='';
     end;
end;

end.
