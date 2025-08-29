unit UFormAcOrden1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Db,  Grids, DBGrids, ComCtrls, shared, Vcl.ExtCtrls,
  Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFormAcOrden1 = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    DBMod: TDBGrid;
    GroupBox1: TGroupBox;
    LTitulo: TLabel;
    OrdenN: TLabel;
    Provee: TEdit;
    Ord: TEdit;
    Orden: TEdit;
    Prov: TEdit;
    Marca: TEdit;
    DBArt: TDBGrid;
    DArt: TDataSource;
    DMod: TDataSource;
    BFalta: TcxButton;
    BAceptar: TcxButton;
    Imprimir: TcxButton;
    Label3: TLabel;
    Codigo: TEdit;
    MFecha: TDateTimePicker;
    Fecha: TLabel;
    Label9: TLabel;
    ERut: TEdit;
    Label6: TLabel;
    Label7: TLabel;
    Dv: TEdit;
    Button1: TcxButton;
    Observacion: TEdit;
    txt_id_orden: TEdit;
    Bt_AddArticulo: TcxButton;
    Bt_DelArticulo: TcxButton;
    Panel1: TPanel;
    Label22: TLabel;
    Observacion2: TEdit;
    Label4: TLabel;
    qSS_QArt: TADOQuery;
    qSS_QMod: TADOQuery;
    qSS_Qsel: TADOQuery;
    qSS_Q2: TADOQuery;
    qSS_QArtid_articulo: TIntegerField;
    qSS_QArtid_proveedor: TIntegerField;
    qSS_QArtnombre: TWideStringField;
    qSS_QArtprecio: TFloatField;
    qSS_QArtcantidad: TFloatField;
    qSS_QArtunidad: TWideStringField;
    qSS_QModID_MODIFICA: TIntegerField;
    qSS_QModID_ORDEN: TIntegerField;
    qSS_QModID_PROVEEDOR: TIntegerField;
    qSS_QModID_ARTICULO: TIntegerField;
    qSS_QModORD_ID_ORDEN: TIntegerField;
    qSS_QModnombre: TWideStringField;
    qSS_QModPINICIAL: TWideStringField;
    qSS_QModPFINAL: TWideStringField;
    qSS_QModCINICIAL: TWideStringField;
    qSS_QModCFINAL: TWideStringField;
    qSS_QModUCOMPRA: TWideStringField;
    qSS_QModMARCA: TIntegerField;
    qSS_QModFECHA: TWideStringField;
    qSS_Qselid_proveedor: TAutoIncField;
    qSS_QselRUT: TIntegerField;
    qSS_QselDV: TWideStringField;
    qSS_QselNOMBRE: TWideStringField;
    qSS_QselGIRO: TWideStringField;
    qSS_QselDIRECCION: TWideStringField;
    qSS_QselCOMUNA: TWideStringField;
    qSS_QselCIUDAD: TWideStringField;
    qSS_QselTELEFONO_OP1: TWideStringField;
    qSS_QselTELEFONO_OP2: TWideStringField;
    qSS_QselFECHA_INGRESO: TWideStringField;
    qSS_QselFECHA_MOD: TDateField;
    qSS_Qselid_local: TIntegerField;
    qSS_QselSUBIDA_CLOUD: TIntegerField;
    qSS_Q2nombre: TWideStringField;
    qSS_Q2descripcion: TWideStringField;
    qSS_Q2ultprecio: TFloatField;
    qSS_Q2impuesto1: TFloatField;
    qSS_Q2impuesto2: TFloatField;
    qSS_Q2codigo_barra_ucompra: TWideStringField;
    qSS_Q2codigo_barra_uinventario: TWideStringField;
    qSS_Q2rut: TIntegerField;
    qSS_Q2dv: TWideStringField;
    qSS_Q2NOMPROVEEDOR: TWideStringField;
    qSS_Q2giro: TWideStringField;
    qSS_Q2direccion: TWideStringField;
    qSS_Q2comuna: TWideStringField;
    qSS_Q2ciudad: TWideStringField;
    qSS_Q2telefono_op1: TWideStringField;
    qSS_Q2telefono_op2: TWideStringField;
    qSS_Q2id_tabla: TAutoIncField;
    qSS_Q2id_proveedor: TIntegerField;
    qSS_Q2id_articulo: TIntegerField;
    qSS_Q2precio: TFloatField;
    qSS_Q2unidad_compra: TWideStringField;
    MemDbArt: TFDMemTable;
    MemDbArtId_articulo: TIntegerField;
    MemDbArtId_proveedor: TIntegerField;
    MemDbArtnombre: TStringField;
    MemDbArtprecio: TFloatField;
    MemDbArtcantidad: TFloatField;
    MemDbArtUnidad: TStringField;
    qunidad: TADOQuery;
    MemDbArtfecha_vencimiento: TDateField;
    qSS_QArtfecha_vencimiento: TDateField;
    procedure FormActivate(Sender: TObject);
    procedure BAceptarClick(Sender: TObject);
    procedure BFaltaClick(Sender: TObject);
    procedure DBArtDblClick(Sender: TObject);
    procedure ImprimirClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Bt_DelArticuloClick(Sender: TObject);
    procedure Bt_AddArticuloClick(Sender: TObject);
  private
    { Private declarations }
  public
    modo: string;
    procedure Actualzarmemdbart;

    { Public declarations }
  end;

var
  FormAcOrden1: TFormAcOrden1;

implementation

uses UFormOrdencompra1, UFormAcCambio1, UFrmPrintOC, MAIN, UFrmMArticulos,
  UFormArticulo1, UFrmAyuda, DmBD;

{$R *.DFM}

procedure TFormAcOrden1.FormActivate(Sender: TObject);
var
  coma, rut, nombre: string;
  RutAux: String;
  vRut, dvRut: array [0 .. 9] of Char;
begin

   MFecha.date  := date;
   ERut.text    := FormOrdencompra1.qSS_QComprarut.AsString;
   ERut.Enabled := false;
   Dv.text      := FormOrdencompra1.qSS_QCompradv.AsString;
   Dv.Enabled   := false;

   Observacion.text  := FormOrdencompra1.qSS_QCompraObservacion.AsString;
   Observacion2.text := FormOrdencompra1.qSS_QCompraObservacion2.AsString;
   Codigo.text       := FormOrdencompra1.qSS_QCompraid_proveedor.AsString;
   Codigo.Enabled    := false;

   coma := Char(39);

   qSS_QArt.close;
   qSS_QMod.close;

   qSS_QArt.Parameters[1].Value := FormOrdencompra1.qSS_QCompraid_Orden.AsInteger;
   qSS_QMod.Parameters[0].Value := FormOrdencompra1.qSS_QCompraid_Orden.AsInteger;

   qSS_Qsel.sql.Clear;
   qSS_Qsel.sql.Add('Select * from proveedor where Id_proveedor = ' + FormOrdencompra1.qSS_QCompraid_proveedor.AsString);
   qSS_Qsel.open;

   rut    := qSS_QselRUT.AsString;
   nombre := qSS_QselNOMBRE.AsString;

   qSS_QArt.Parameters[0].Value := qSS_Qselid_proveedor.AsInteger;
   qSS_QArt.open;

   // by HSB lleno tabla memoria
   Actualzarmemdbart;

   LTitulo.Caption := 'Proveedor';
   Provee.text     := nombre;
   Provee.Enabled  := false;
   OrdenN.Caption  := 'De La Orden N°';
   Ord.text        := FormOrdencompra1.qSS_QCompraid_Orden.AsString;
   Ord.Enabled     := false;
   Orden.text      := FormOrdencompra1.qSS_QCompraid_Orden.AsString;
   Prov.text       := qSS_QselNOMBRE.AsString;

   Marca.text := 'N';

   qSS_QMod.close;
   qSS_QMod.open;

   modo := 'I';

end;

procedure TFormAcOrden1.Actualzarmemdbart;
begin

   MemDbArt.close;
   MemDbArt.open;
   MemDbArt.EmptyDataSet;
   MemDbArt.CopyDataSet(qSS_QArt, [coAppend]);
   MemDbArt.First;

end;

procedure TFormAcOrden1.BAceptarClick(Sender: TObject);
var
  coma, id_operador, total_orden: string;
  i: integer;
  id_turno: integer;
  s: string;
begin

   qSS_Qsel.sql.Clear;
   qSS_Qsel.sql.Add('Select * from proveedor where Id_proveedor = ' + FormOrdencompra1.qSS_QCompraid_proveedor.AsString);
   qSS_Qsel.open;

   ModuloBD.qSS_Qestado.sql.Clear;
   ModuloBD.qSS_Qestado.sql.Add('Update orden set estado = ''' + Marca.text + ''' where id_orden = ' + FormOrdencompra1.qSS_QCompraid_Orden.AsString
                              + ' and ID_proveedor = ' + FormOrdencompra1.qSS_QCompraid_proveedor.AsString);
   ModuloBD.qSS_Qestado.ExecSQL;

   txt_id_orden.text := FormOrdencompra1.qSS_QCompraid_Orden.AsString;

   //Actualzarmemdbart;

   if Marca.text = 'M' then begin

      qSS_QMod.close;
      qSS_QMod.open;
      qSS_QMod.First;

      s := qSS_QMod.sql.text;
      i := 0;

      formatsettings.ShortDateFormat := 'yyyy-mm-dd';

      ModuloBD.qSS_Qestado.sql.Clear;
      ModuloBD.qSS_Qestado.sql.Add('Delete from detalle_orden  where id_orden = ' + FormOrdencompra1.qSS_QCompraid_Orden.AsString);
      ModuloBD.qSS_Qestado.ExecSQL;

      ModuloBD.qSS_Qestado.sql.Clear;
      ModuloBD.qSS_Qestado.sql.Add('Update Modorden set Marca = 2 where id_orden = ' + FormOrdencompra1.qSS_QCompraid_Orden.AsString
                                 + ' and ID_proveedor = ' + FormOrdencompra1.qSS_QCompraid_proveedor.AsString);
      MemDbArt.First;

      while not MemDbArt.eof do begin

         s := 'insert into detalle_orden (id_orden, id_articulo, cantidad, precio, fecha_vencimiento) values ('
            + FormOrdencompra1.qSS_QCompraid_Orden.AsString + ','
            + MemDbArtId_articulo.AsString + ','
            + Format('%12.2f', [MemDbArtcantidad.AsFloat]) + ','
            + Format('%12.2f', [MemDbArtprecio.AsFloat]) + ','
            + '''' + DateToStr(MemDbArtfecha_vencimiento.AsDateTime) + ''')';

         ModuloBD.qSS_Qestado.sql.Clear;
         ModuloBD.qSS_Qestado.sql.text := s;
         ModuloBD.qSS_Qestado.ExecSQL;

         MemDbArt.Next;

      end;

      formatsettings.ShortDateFormat := 'yyyy-mm-dd';

      while i < qSS_QMod.RecordCount do begin

         ModuloBD.qSS_Qestado.sql.Clear;
         ModuloBD.qSS_Qestado.sql.Add('Update detalle_Orden set Precio = ' + qSS_QModPFINAL.AsString + ', cantidad =' + qSS_QModCFINAL.AsString
                                    + ' where id_orden =' + qSS_QModID_ORDEN.AsString + ' and id_articulo= ' + qSS_QModID_ARTICULO.AsString);
         ModuloBD.qSS_Qestado.ExecSQL;

         ModuloBD.qSS_Qestado.sql.Clear;
         ModuloBD.qSS_Qestado.sql.Add('Update Orden set  Fecha_modificacion = ''' + datetostr(date) + ''', estado = ''M'' where Id_orden = '
                                    +  qSS_QModID_ORDEN.AsString);
         ModuloBD.qSS_Qestado.ExecSQL;

         i := i + 1;

         qSS_QMod.Next

      end;

      ModuloBD.qSS_Qestado.sql.Clear;

      if   qSS_QModID_ORDEN.AsString <> ''
      then ModuloBD.qSS_Qestado.sql.Add('select sum(cantidad * precio) as total from detalle_orden where id_orden = ' + qSS_QModID_ORDEN.AsString)
      else ModuloBD.qSS_Qestado.sql.Add('select sum(cantidad * precio) as total from detalle_orden where id_orden = ' + txt_id_orden.text);

      ModuloBD.qSS_Qestado.open;

      total_orden := ModuloBD.qSS_Qestado.FieldByName('total').AsString;

      ModuloBD.qSS_Qestado.sql.Clear;

      if   qSS_QModID_ORDEN.AsString <> ''
      then ModuloBD.qSS_Qestado.sql.Add('update orden set total_orden = ' + total_orden + ' where id_orden = ' + qSS_QModID_ORDEN.AsString)
      else ModuloBD.qSS_Qestado.sql.Add('update orden set total_orden = ' + total_orden + ' where id_orden = ' + txt_id_orden.text);

      ModuloBD.qSS_Qestado.ExecSQL;

      ModuloBD.qSS_Qlee.sql.Clear;
      ModuloBD.qSS_Qlee.sql.Add('select id_operador from operador where login = ''' + mainform.login + '''');
      ModuloBD.qSS_Qlee.open;

      id_operador := ModuloBD.qSS_Qlee.FieldByName('id_operador').AsString;

      formatsettings.ShortDateFormat := 'yyyy-mm-dd';

      id_turno := 1;

      if   GetIP(Host, IP, Err)
      then IP := IP
      else IP := '';

      ModuloBD.qSS_Qlee.sql.Clear;
      ModuloBD.qSS_Qlee.Sql.Add('insert into operador_transaccion (id_operador, login, id_tipo_registro, N_registro, fecha, observacion, hora, turno, subida_cloud, NUMERO_IP) values('
                              + id_operador + ', '
                              + '''' + MainForm.login + ''', '
                              + IntToStr(2) + ', '
                              + Orden.Text + ', '
                              + '''' + DateToStr(Date) + ''', '
                              + '''Modificó la orden de compra N° ' + Orden.Text + ' del proveedor ' + Provee.Text + ''', '
                              + '''' + TimeToStr(Time) + ''', '
                              + IntToStr(id_turno) + ', '
                              + '0, '
                              + '''' + IP + ''')');
      ModuloBD.qSS_Qlee.ExecSQL;

   end;

   if modo = 'U' then begin

      // imprimir

      Application.CreateForm(TFrmPrintOC, FrmPrintOC);

      FrmPrintOC.qSS_QueryOC.close;

      FrmPrintOC.qSS_QueryOC.Parameters[0].Value := strtoint(Orden.text);

      FrmPrintOC.Impues2.close;
      FrmPrintOC.Impues2.sql.Clear;
      FrmPrintOC.Impues2.sql.Add('Select o.id_orden, SUM((a.Impuesto2)*od.precio*od.cantidad) As MontoImp2, SUM((a.Impuesto1)*od.precio*od.cantidad) As MontoImp1 '
                               + 'From orden o, detalle_orden od, articulo a Where o.id_orden = ' + (Orden.text)
                               + ' And o.id_orden=od.id_orden And od.id_articulo=a.id_articulo '
                               + ' group by o.id_orden');
      FrmPrintOC.Impues2.open;

      FrmPrintOC.qSS_QueryOC.open;

      FrmPrintOC.tSSTable1.open;

      FrmPrintOC.QuickRep1.Preview;

      FrmPrintOC.tSSTable1.close;

      FrmPrintOC.QuickRep1.Free;

      FrmPrintOC.Free;

      modo := 'I';

   end;

   FormArticulo1.Marca.text := '';
   Marca.text  := 'N';
   modalresult := 1;

   FormOrdencompra1.qSS_QCompra.close;
   FormOrdencompra1.qSS_QCompra.open;

   qSS_QArt.close;
   qSS_Qsel.close;
   ModuloBD.qSS_Qestado.close;
   ModuloBD.qSS_Qmod1.close;
   qSS_QMod.close;

end;

procedure TFormAcOrden1.BFaltaClick(Sender: TObject);
var
  coma: string;
begin
  coma := Char(39);
  ModuloBD.qSS_Qmod1.sql.Clear;
  ModuloBD.qSS_Qmod1.sql.Add('Delete from Modorden where marca =1');
  ModuloBD.qSS_Qmod1.ExecSQL;
  modalresult := 1;
  FormArticulo1.Marca.text := '';
  qSS_QArt.close;
  qSS_Qsel.close;
  ModuloBD.qSS_Qestado.close;
  ModuloBD.qSS_Qmod1.close;
  qSS_QMod.close;
end;

procedure TFormAcOrden1.DBArtDblClick(Sender: TObject);
begin

  ModuloBD.qSS_Qestado.sql.Clear;
  ModuloBD.qSS_Qestado.sql.Add('select * from guia where id_orden =' + FormOrdencompra1.qSS_QCompraid_Orden.AsString);
  ModuloBD.qSS_Qestado.open;

  if ModuloBD.qSS_Qestado.RecordCount > 0 then begin

    Showmessage('No se pueden realizar cambios');
    exit;

  end;

  Application.CreateForm(TFormAcCambio1, FormAcCambio1);

  FormAcCambio1.showmodal;

  FormAcCambio1.Destroy;

end;

procedure TFormAcOrden1.ImprimirClick(Sender: TObject);
var
  paginas: integer;
begin
  Application.CreateForm(TFrmPrintOC, FrmPrintOC);
  FrmPrintOC.qSS_QueryOC.close;
  FrmPrintOC.qSS_QueryOC.sql.text :=
    '  select * from orden  o, detalle_orden od, proveedor p, articulo a, conversion_unid c,unidad u'
    + ' where o.id_orden=' + Ord.text + ' and o.id_orden=od.id_orden         ' +
    ' and o.id_proveedor =p.id_proveedor  ' +
    ' and od.id_articulo=a.id_articulo    ' +
    ' and    a.Id_Articulo=c.id_articulo  ' +
    ' and   c.id_unid_compra=u.id_unidad  ';

  // FrmPrintOC.qSS_QueryOC.Parameters[0].Value := strtoint(Ord.text);
  FrmPrintOC.qSS_QueryOC.open;
  FrmPrintOC.Impues2.close;
  FrmPrintOC.Impues2.sql.Clear;
  FrmPrintOC.Impues2.sql.Add
    ('Select o.id_orden, SUM((a.Impuesto2)*od.precio*od.cantidad) As MontoImp2 ,'
    + ' SUM((a.Impuesto1)*od.precio*od.cantidad) As MontoImp1' +
    '  From orden o, detalle_orden od, articulo a' + ' Where o.id_orden=' +
    (Orden.text) +
    ' And o.id_orden=od.id_orden And od.id_articulo=a.id_articulo' +
    ' group by o.id_orden');
  FrmPrintOC.Impues2.open;
  FrmPrintOC.tSSTable1.open;
  FrmPrintOC.qrlabelidcd.Caption :=orden.text;// obtenernrofolio(89,strtoint(orden.text));
  FrmPrintOC.QuickRep1.Prepare;
  paginas := FrmPrintOC.QuickRep1.QRPrinter.PageCount;
  FrmPrintOC.cantidad_pagina.Caption := ' de ' + IntToStr(paginas) + ' Pag.';
  FrmPrintOC.QuickRep1.Preview;
  FrmPrintOC.tSSTable1.close;
  FrmPrintOC.QuickRep1.Free;
  FrmPrintOC.Free;
end;

procedure TFormAcOrden1.Button1Click(Sender: TObject);
begin
  // Application.HelpJump('orden_de_compra');
  Application.CreateForm(TFrmAyuda, FrmAyuda);
  FrmAyuda.showmodal;
  FrmAyuda.Destroy;
end;

procedure TFormAcOrden1.Bt_DelArticuloClick(Sender: TObject);
begin
  // showmessage(QArtId_articulo.asstring);
  if MessageDlg('¿Borrar Registro?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

    // Elimino de Detalle_Orden
    Marca.text := 'M';
    //modo       := 'U';

    MemDbArt.Delete;

  end;

end;

procedure TFormAcOrden1.Bt_AddArticuloClick(Sender: TObject);
begin
  modo := 'U';

  FormArticulo1.Marca.text := '2';
  qSS_Q2.Filter := '';
  qSS_Q2.close;
  qSS_Q2.Parameters[0].Value := strtoint(Codigo.text);
  qSS_Q2.open;
  FormArticulo1.DPro.DataSet := qSS_Q2;
  FormArticulo1.showmodal;

end;

end.
