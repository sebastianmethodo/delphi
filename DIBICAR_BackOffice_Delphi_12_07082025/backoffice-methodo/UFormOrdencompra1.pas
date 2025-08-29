unit UFormOrdencompra1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Menus, Db,  StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, Sndkey32,
  decgral, shared,
  Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, cxButtons;

type
  TFormOrdencompra1 = class(TForm)
    DBCompra: TDBGrid;
    Panel1: TPanel;
    Editar: TcxButton;
    Nuevo: TcxButton;
    Borrar: TcxButton;
    BtnSalir: TcxButton;
    GroupBox2: TGroupBox;
    EOrden: TEdit;
    DCompra: TDataSource;
    MainMenu1: TMainMenu;
    Menu1: TMenuItem;
    Nuevo1: TMenuItem;
    Editar1: TMenuItem;
    Borrar1: TMenuItem;
    N1: TMenuItem;
    Salir1: TMenuItem;
    RadioGroup1: TRadioGroup;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    RadioButton3: TRadioButton;
    Ayuda1: TMenuItem;
    qSS_QCompra: TADOQuery;
    qSS_Qlee: TADOQuery;
    qSS_Qlee2: TADOQuery;
    qSS_Query1: TADOQuery;
    qSS_QeliminaOC: TADOQuery;
    qSS_QTodo: TADOQuery;
    qSS_QRoll: TADOQuery;
    qSS_QCompraid_orden: TIntegerField;
    qSS_QCompranorden: TIntegerField;
    qSS_QCompraid_proveedor: TIntegerField;
    qSS_QCompraestado: TWideStringField;
    qSS_QCompraobservacion: TWideStringField;
    qSS_QCompraobservacion2: TWideStringField;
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
    qSS_Qlee2ID_ORDEN_1: TIntegerField;
    qSS_Qlee2ID_ARTICULO: TIntegerField;
    qSS_Qlee2CANTIDAD: TFloatField;
    qSS_Qlee2PRECIO: TFloatField;
    qSS_Qlee2ESTADO_1: TIntegerField;
    qSS_Qlee2ID_PROVEEDOR_1: TIntegerField;
    qSS_Qlee2NFACTURA: TWideStringField;
    qSS_QRollID_ARTICULO: TIntegerField;
    qSS_QTodoID_ARTICULO: TAutoIncField;
    qSS_QTodoNOMBRE: TWideStringField;
    qSS_QTodoprecio: TBCDField;
    qSS_QTodoSINICIAL: TFloatField;
    qSS_QTodoSMIN: TFloatField;
    qSS_QTodoSMAX: TFloatField;
    qSS_QTodoID_BODEGA: TIntegerField;
    qSS_QTodoID_GRUPO: TIntegerField;
    qSS_QTodoDESCRIPCION: TWideStringField;
    qSS_QTodoSFINAL: TFloatField;
    qSS_QTodoPERIODO: TIntegerField;
    qSS_QTodoMARCA: TIntegerField;
    qSS_QTodoIMPUESTO1: TFloatField;
    qSS_QTodoIMPUESTO2: TFloatField;
    qSS_QTodoactivo: TIntegerField;
    qSS_QTodoULTPRECIO: TFloatField;
    qSS_QTodoID_RECETA: TIntegerField;
    qSS_QTodocostoini: TBCDField;
    qSS_QTodocostoini_anterior: TBCDField;
    qSS_QTodoid_artpadre: TIntegerField;
    qSS_QTodoCODIGO_BARRA_UCOMPRA: TWideStringField;
    qSS_QTodoCODIGO_BARRA_UINVENTARIO: TWideStringField;
    qSS_QTodoDIAS_REFRIGERADO: TIntegerField;
    qSS_QTodoDIAS_DESCONGELACION: TIntegerField;
    qSS_QTodoDIAS_CONGELACION: TIntegerField;
    qSS_QTodoDIAS_SECO: TIntegerField;
    qSS_QTodocodigo_softland: TWideStringField;
    qSS_QTodoflete: TBCDField;
    qSS_QTodoTRANSFORMADO: TIntegerField;
    qSS_QTodoreduce_imp: TIntegerField;
    qSS_QTodoSUBIDA_CLOUD: TIntegerField;
    qSS_QTodoELIMINADO: TIntegerField;
    qSS_QTodoDIAS_VENCIMIENTO: TIntegerField;
    qSS_QeliminaOCID_GUIA: TAutoIncField;
    qSS_QeliminaOCNGUIA: TWideStringField;
    qSS_QeliminaOCID_ORDEN: TIntegerField;
    qSS_QeliminaOCFECHA: TDateField;
    qSS_QeliminaOCESTADO: TWideStringField;
    qSS_QeliminaOCID_FACTURA: TIntegerField;
    qSS_QeliminaOCID_PROVEEDOR: TIntegerField;
    qSS_QeliminaOCID_NOTACREDITO: TIntegerField;
    qSS_QeliminaOCid_mov: TIntegerField;
    qSS_QeliminaOCestado2: TIntegerField;
    qSS_QeliminaOCFECHA_SISTEMA: TDateField;
    qSS_QeliminaOCDESC_PORCENT: TIntegerField;
    qSS_QeliminaOCDESC_MONTO: TIntegerField;
    qSS_QeliminaOCRECARGO_PORCENT: TIntegerField;
    qSS_QeliminaOCRECARGO_MONTO: TIntegerField;
    qSS_QeliminaOCID_GUIA_ORIGEN: TIntegerField;
    qSS_QeliminaOCID_GUIACENTRALIZADOR: TIntegerField;
    qSS_QeliminaOCESTADOCENTRALIZADOR: TWideStringField;
    qSS_QeliminaOCFLETETOTAL: TBCDField;
    qSS_QeliminaOCSUBIDA_CLOUD: TIntegerField;
    qSS_Query1ID_ARTICULO: TAutoIncField;
    qSS_Query1NOMBRE: TWideStringField;
    qSS_Query1precio: TBCDField;
    qSS_Query1SINICIAL: TFloatField;
    qSS_Query1SMIN: TFloatField;
    qSS_Query1SMAX: TFloatField;
    qSS_Query1ID_BODEGA: TIntegerField;
    qSS_Query1ID_GRUPO: TIntegerField;
    qSS_Query1DESCRIPCION: TWideStringField;
    qSS_Query1SFINAL: TFloatField;
    qSS_Query1PERIODO: TIntegerField;
    qSS_Query1MARCA: TIntegerField;
    qSS_Query1IMPUESTO1: TFloatField;
    qSS_Query1IMPUESTO2: TFloatField;
    qSS_Query1activo: TIntegerField;
    qSS_Query1ULTPRECIO: TFloatField;
    qSS_Query1ID_RECETA: TIntegerField;
    qSS_Query1costoini: TBCDField;
    qSS_Query1costoini_anterior: TBCDField;
    qSS_Query1id_artpadre: TIntegerField;
    qSS_Query1CODIGO_BARRA_UCOMPRA: TWideStringField;
    qSS_Query1CODIGO_BARRA_UINVENTARIO: TWideStringField;
    qSS_Query1DIAS_REFRIGERADO: TIntegerField;
    qSS_Query1DIAS_DESCONGELACION: TIntegerField;
    qSS_Query1DIAS_CONGELACION: TIntegerField;
    qSS_Query1DIAS_SECO: TIntegerField;
    qSS_Query1codigo_softland: TWideStringField;
    qSS_Query1flete: TBCDField;
    qSS_Query1TRANSFORMADO: TIntegerField;
    qSS_Query1reduce_imp: TIntegerField;
    qSS_Query1SUBIDA_CLOUD: TIntegerField;
    qSS_Query1ELIMINADO: TIntegerField;
    qSS_Query1DIAS_VENCIMIENTO: TIntegerField;
    procedure NuevoClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
    procedure EOrdenExit(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure RadioButton3Click(Sender: TObject);
    procedure EOrdenKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DBCompraKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Ayuda1Click(Sender: TObject);
    procedure EOrdenChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormOrdencompra1: TFormOrdencompra1;

implementation

uses UFormcompraarticulo, UFormAcOrden1, MAIN, UFrmMProv, DmBD;

{$R *.DFM}

procedure TFormOrdencompra1.NuevoClick(Sender: TObject);
begin

   Application.CreateForm(TFormcompraarticulo, Formcompraarticulo);

   Formcompraarticulo.SetExterno(false);

   Formcompraarticulo.showmodal;

   ModuloBD.qSS_qlee1.sql.Clear;
   ModuloBD.qSS_qlee1.sql.Add('delete from orden where id_proveedor is null');
   ModuloBD.qSS_qlee1.ExecSQL;

   Formcompraarticulo.destroy;

end;

procedure TFormOrdencompra1.BorrarClick(Sender: TObject);
var

  s, coma, id_operador, fecha: string;
  i: integer;
  id_turno: integer;

begin

   if qSS_QCompra.RecordCount = 0  then begin

      ShowMessage('No existe ordenes de compra.');

      Exit;


   end;


   if not TienePrivilegio(Operador, 275) then begin

      Showmessage('No tiene privilegios para realizar esta operacion.!');
      exit;

   end;

   coma := char(39);

   if   qSS_QCompraid_orden.AsString <= ''
   then exit;

   VALOR_RESPUESTA := MessageDlg('¿Borrar Registro?', mtConfirmation, [mbYes, mbNo], 0);

   if (VALOR_RESPUESTA = 1) or (VALOR_RESPUESTA = 6) then begin

      qSS_QeliminaOC.sql.Clear;
      qSS_QeliminaOC.sql.Add('select * from guia where id_orden =' + qSS_QCompraid_orden.AsString);
      qSS_QeliminaOC.open;

      if qSS_QeliminaOC.RecordCount > 0 then begin

         showmessage('Posee guia despacho asociada');
         exit;

      end;

      qSS_Qlee2.sql.Clear;
      qSS_Qlee2.sql.Add('select * from orden o , detalle_orden od where o.id_orden = ' + qSS_QCompraid_orden.AsString + ' and o.id_orden=od.id_orden');
      qSS_Qlee2.open;

      ModuloBD.qSS_qllenatab.sql.Clear;
      ModuloBD.qSS_qllenatab.sql.Add('delete from orden where id_orden = ' + qSS_QCompraid_orden.AsString);
      ModuloBD.qSS_qllenatab.ExecSQL;

      ModuloBD.qSS_qllenatab.sql.Clear;
      ModuloBD.qSS_qllenatab.sql.Add('delete from detalle_orden where id_orden = ' + qSS_QCompraid_orden.AsString);
      ModuloBD.qSS_qllenatab.ExecSQL;

      qSS_Qlee2.First;

      i := 0;

      while i < qSS_Qlee2.RecordCount do begin

         if qSS_Qlee2ID_ARTICULO.AsString <> '' then begin

            ModuloBD.qSS_qllenatab.sql.Clear;
            ModuloBD.qSS_qllenatab.sql.Add('update articulo set marca=0, subida_cloud=0 where id_articulo = ' + qSS_Qlee2ID_ARTICULO.AsString);
            ModuloBD.qSS_qllenatab.ExecSQL;

         end;

         i := i + 1;

         qSS_Qlee2.Next;

      end;

      ModuloBD.qSS_qllenatab.sql.Clear;
      ModuloBD.qSS_qllenatab.sql.Add('delete from modorden where id_orden = ' + qSS_QCompraid_orden.AsString);
      ModuloBD.qSS_qllenatab.ExecSQL;

      ModuloBD.qSS_qllenatab.sql.Clear;
      ModuloBD.qSS_qllenatab.sql.Add('select id_operador from operador where login = ''' + mainform.login + '''');
      ModuloBD.qSS_qllenatab.open;

      id_operador := ModuloBD.qSS_qllenatab.fieldbyname('id_operador').AsString;

      formatsettings.ShortDateFormat := 'YYYY-MM-DD';

      fecha := DateToStr(date);
      id_turno := FnSelectTurno;

      if   GetIP(Host, IP, Err)
      then IP := IP
      else IP := '';

      s := 'insert into operador_transaccion (id_operador, login, id_tipo_registro, N_registro, fecha, observacion, '
         + 'hora, turno,NUMERO_IP) values ('
         + id_operador + ','
         + '''' + mainform.login + ''','
         + IntToStr(3) + ','
         + qSS_QCompranorden.AsString + ','
         + '''' + fecha + ''','
         + '''' + ' Borró la orden de compra N° ' + qSS_QCompranorden.AsString + ' del proveedor ' + qSS_QCompranombre.AsString + ''','
         + '''' + TimeToStr(time) + ''','
         + IntToStr(id_turno) + ','
         + '''' + IP + ''')';

      ModuloBD.qSS_qllenatab.sql.Clear;
      ModuloBD.qSS_qllenatab.sql.Add(s);
      ModuloBD.qSS_qllenatab.ExecSQL;

      qSS_QCompra.close;
      qSS_QCompra.open;

   end;

end;

procedure TFormOrdencompra1.EditarClick(Sender: TObject);
begin

   if qSS_QCompraid_orden.AsString < '0' then begin

      showmessage('No hay ordenes para editar');
      exit;

   end;

   if not TienePrivilegio(Operador, EDICION_ORDEN_COMPRA) then begin

      showmessage('Usted NO tiene privilegios para ' + chr(13) +
                  'Editar Ordenes de Compra!!!');
      exit;

   end;

   Application.CreateForm(TFormAcOrden1, FormAcOrden1);

   FormAcOrden1.showmodal;

   FormAcOrden1.Free;

end;

procedure TFormOrdencompra1.BtnSalirClick(Sender: TObject);
begin

   modalresult := 1;

   ModuloBD.qSS_Qorden.close;

   qSS_QRoll.close;

   qSS_QTodo.close;

   ModuloBD.qSS_qllenatab.close;

   qSS_Qlee.close;

   qSS_QCompra.close;

   ModuloBD.qSS_QCompra1.close;

   ModuloBD.qSS_qlee1.close;

   qSS_Qlee2.close;

   qSS_Query1.close;

end;

procedure TFormOrdencompra1.EOrdenExit(Sender: TObject);
var
  coma: string;
  i, code: integer;
begin

   if EOrden.Text = '' then begin
     //qSS_QCompra.Filter := '';
   end
   else begin

      val(EOrden.Text, i, code);
      coma := char(39);

      if code <> 0 then begin

         EOrden.Clear;
         //qSS_QCompra.Filter := '';
         EOrden.SetFocus;

      end
      else begin

         //qSS_QCompra.Filter := 'Norden =' + EOrden.Text;
         if qSS_QCompra.RecordCount <= 0 then begin

            EOrden.SetFocus;

         end;

      end;

   end;

end;

procedure TFormOrdencompra1.FormActivate(Sender: TObject);
begin

   if   not TienePrivilegio(Operador, EDICION_ORDEN_COMPRA)
   then Editar.Enabled := false
   else Editar.Enabled := true;

   qSS_QCompra.close;
   qSS_QCompra.open;

   ModuloBD.qSS_qlee1.sql.Clear;
   ModuloBD.qSS_qlee1.sql.Add('delete from orden where id_proveedor is null');
   ModuloBD.qSS_qlee1.ExecSQL;

   qSS_QCompra.close;
   qSS_QCompra.open;

end;

procedure TFormOrdencompra1.RadioButton1Click(Sender: TObject);
var
   s : string;
begin

   s := 'select p.dv, p.rut, o.id_orden, o.norden, o.id_proveedor, o.estado, o.observacion, o.observacion2, o.fecha_creacion, '
      + 'o.fecha_modificacion, o.total_orden, p.nombre '
      + 'from orden o, proveedor p where o.id_proveedor=p.id_proveedor and o.guia is null and o.factura is null order by p.Nombre';

   qSS_QCompra.sql.Clear;
   qSS_QCompra.sql.Add(s);
   qSS_QCompra.open;

end;

procedure TFormOrdencompra1.RadioButton2Click(Sender: TObject);
var
   s : string;
begin

   s := 'select p.dv, p.rut, o.id_orden, o.norden, o.id_proveedor, o.estado, o.observacion, o.observacion2, o.fecha_creacion, '
      + 'o.fecha_modificacion, o.total_orden, p.nombre '
      + 'from orden o, proveedor p where o.id_proveedor=p.id_proveedor and o.guia is null and o.factura is null order by o.norden';

   qSS_QCompra.sql.Clear;
   qSS_QCompra.sql.Add(s);
   qSS_QCompra.open;

end;

procedure TFormOrdencompra1.RadioButton3Click(Sender: TObject);
var
   s : string;
begin

   s := 'select p.dv, p.rut, o.id_orden, o.norden, o.id_proveedor, o.estado, o.observacion, o.observacion2, o.fecha_creacion, '
      + 'o.fecha_modificacion, o.total_orden, p.nombre '
      + 'from orden o, proveedor p where o.id_proveedor=p.id_proveedor and o.guia is null and o.factura is null order by o.fecha_creacion';

   qSS_QCompra.sql.Clear;
   qSS_QCompra.sql.Add(s);
   qSS_QCompra.open;

end;

procedure TFormOrdencompra1.EOrdenKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin

   if   (Key = VK_RETURN)
   then DBCompra.SetFocus;

end;

procedure TFormOrdencompra1.DBCompraKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin

   if (Key = VK_RETURN) then begin

      if qSS_QCompraid_orden.AsString < '0' then begin

         showmessage('No hay ordenes para editar');
         exit;

      end;

      FormAcOrden1.showmodal

   end;

end;

procedure TFormOrdencompra1.Ayuda1Click(Sender: TObject);
begin
  Application.HelpJump('ejemplo');
end;

procedure TFormOrdencompra1.EOrdenChange(Sender: TObject);
begin

   if EOrden.Text='' then begin

     qSS_QCompra.close;
     qSS_QCompra.sql.text:=
       'select p.dv,p.rut,o.id_orden,o.norden,o.id_proveedor,o.estado,o.observacion,o.observacion2,'
       + 'o.fecha_creacion,o.fecha_modificacion,o.total_orden,p.nombre ' +
       'from orden o, proveedor p where o.id_proveedor=p.id_proveedor ' +
       'and o.guia is null and o.factura is null order by p.Nombre';
     qSS_QCompra.open;

     exit;

   end;

   qSS_QCompra.close;
   qSS_QCompra.sql.text:=
    'select p.dv,p.rut,o.id_orden,o.norden,o.id_proveedor,o.estado,o.observacion,o.observacion2,'
    + 'o.fecha_creacion,o.fecha_modificacion,o.total_orden,p.nombre ' +
    'from orden o, proveedor p where o.id_proveedor=p.id_proveedor ' +
    ' and p.nombre like '+QuotedStr(EOrden.Text+'%')+
    ' and o.guia is null and o.factura is null order by p.Nombre';
   qSS_QCompra.open;

end;

end.
