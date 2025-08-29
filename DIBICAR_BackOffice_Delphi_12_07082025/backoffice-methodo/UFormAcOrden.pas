unit UFormAcOrden;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Db,  Grids, DBGrids, ComCtrls,shared, Data.Win.ADODB;

type
  TFormAcOrden = class(TForm)
    DBMod: TDBGrid;
    DBArt: TDBGrid;
    DArt: TDataSource;
    GroupBox1: TGroupBox;
    LTitulo: TLabel;
    Label1: TLabel;
    Orden: TEdit;
    Prov: TEdit;
    Marca: TEdit;
    DMod: TDataSource;
    Label2: TLabel;
    Provee: TEdit;
    OrdenN: TLabel;
    Ord: TEdit;
    BFalta: TButton;
    BAceptar: TButton;
    Imprimir: TButton;
    Label3: TLabel;
    Codigo: TEdit;
    Fecha: TLabel;
    MFecha: TDateTimePicker;
    Label9: TLabel;
    Label6: TLabel;
    ERut: TEdit;
    Label7: TLabel;
    Dv: TEdit;
    Button1: TButton;
    Observacion: TEdit;
    Bt_AddArticulo: TButton;
    Bt_DelArticulo: TButton;
    qSS_QArt: TADOQuery;
    qSS_Q2: TADOQuery;
    qSS_Qsel: TADOQuery;
    qSS_QMod: TADOQuery;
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
    procedure FormActivate(Sender: TObject);
    procedure DBArtDblClick(Sender: TObject);
    procedure BFaltaClick(Sender: TObject);
    procedure BAceptarClick(Sender: TObject);
    procedure ImprimirClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Bt_DelArticuloClick(Sender: TObject);
    procedure Bt_AddArticuloClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormAcOrden: TFormAcOrden;

implementation

uses UFormOrdencompra, UFormMGuia, UFormAcCambio, UFrmPrintOC, main,
  UFormArticulo1, UFormArticulo,UFrmAyuda, DmBD;

{$R *.DFM}

procedure TFormAcOrden.FormActivate(Sender: TObject);
var
   coma,rut,nombre:string;
   RutAux:String;
   vRut,dvRut:array[0..9] of Char;
begin
     //MFecha.Date:=FormOrdencompra.QCompraFecha_Creacion.AsDateTime;
     Mfecha.date:=date;
     Observacion.Text:=FormOrdencompra.qSS_QCompraObservacion.AsString;
     Observacion.Enabled:=False;
     ERut.text:=FormOrdencompra.qSS_QComprarut.AsString;
     ERut.Enabled:=false;
     Dv.Text:=FormOrdencompra.qSS_QCompradv.AsString;
     Dv.Enabled:=false;
     Coma:=char(39);
     qSS_Qart.close;
     qSS_Qmod.close;
     qSS_Qart.Parameters[0].Value:=FormOrdencompra.qSS_QCompraid_Orden.AsInteger;
     qSS_Qmod.Parameters[0].Value:=FormOrdencompra.qSS_QCompraid_Orden.asinteger;
     Codigo.Text:=FormOrdencompra.qSS_QCompraid_proveedor.AsString;
     Codigo.Enabled:=FALSE;
     qSS_Qsel.sql.Clear;
     qSS_qsel.sql.Add('Select * from proveedor where Id_proveedor ='
     +  FormOrdencompra.qSS_QCompraId_proveedor.AsString);
     qSS_Qsel.open;
     Rut:=qSS_Qselrut.AsString;
     nombre:=qSS_Qselnombre.AsString;

     qSS_Qart.Parameters[1].Value:=qSS_QselID_proveedor.AsInteger;
     qSS_Qart.open;
     LTitulo.Caption:= 'Proveedor';
     provee.Text:=Nombre;
     provee.Enabled:=false;
     ordenn.Caption:='De La Orden N°';
     ord.Text:=Formordencompra.qSS_QCompraid_Orden.AsString;
     ord.Enabled:=false;
     Orden.Text:= Formordencompra.qSS_QCompraid_Orden.AsString;
     prov.Text :=qSS_QselNombre.AsString;

     marca.Text:='N';
     qSS_Qmod.close;
     qSS_Qmod.open;
end;

procedure TFormAcOrden.DBArtDblClick(Sender: TObject);
begin
       ModuloBD.qSS_Qestado.sql.Clear;
       ModuloBD.qSS_qestado.sql.Add('select * from guia where id_orden ='
       + Formordencompra.qSS_QCompraId_orden.AsString);

       ModuloBD.qSS_QEstado.open;
       if ModuloBD.qSS_QEstado.RecordCount > 0 then
       begin
            Showmessage('No se pueden realizar cambios');
            exit;
       end;
       Application.CreateForm(TFormAcCambio, FormAcCambio);
       FormAcCambio.showmodal;
       FormAcCambio.Destroy;
end;

procedure TFormAcOrden.BFaltaClick(Sender: TObject);
var
coma:string;
begin
     coma:=char(39);
     ModuloBD.qSS_qmod1.sql.Clear;
     ModuloBD.qSS_qmod1.sql.Add('Delete from modorden where marca =1');
     ModuloBD.qSS_qmod1.ExecSQL;
     modalresult:=1;
     qSS_QArt.close;
     qSS_Qsel.close;
     ModuloBD.qSS_QEstado.close;
     ModuloBD.qSS_Qmod1.close;
     qSS_Qmod.close;
end;

procedure TFormAcOrden.BAceptarClick(Sender: TObject);
var
coma,id_operador:string;
i:integer;
id_turno:integer;
begin
     coma:=char(39);
     
     qSS_Qsel.sql.Clear;
     qSS_qsel.sql.Add('Select * from proveedor where Id_proveedor ='
     +   Formordencompra.qSS_QCompraId_proveedor.AsString );
     qSS_Qsel.open;
     ModuloBD.qSS_Qestado.sql.Clear;
     ModuloBD.qSS_Qestado.sql.Add('Update orden set estado ='+ coma + marca.Text + coma
     + ' where id_orden ='
     +  Formordencompra.qSS_QCompraid_Orden.AsString
     + ' and ID_proveedor = '
     + Formordencompra.qSS_QCompraId_proveedor.AsString);
     ModuloBD.qSS_Qestado.ExecSQL;


     if marca.Text = 'M' then
     begin
          qSS_Qmod.close;
          qSS_Qmod.open;
          qSS_Qmod.First;
          i:=0;
          ModuloBD.qSS_Qestado.sql.Clear;
          ModuloBD.qSS_Qestado.sql.Add('Update Modorden set Marca = 2'
          + ' where id_orden ='
          + coma + Formordencompra.qSS_QCompraid_Orden.AsString + coma
          + ' and ID_proveedor = '
          + Formordencompra.qSS_QCompraId_proveedor.AsString );
          ModuloBD.qSS_Qestado.ExecSQL;

          while i < qSS_Qmod.RecordCount do
          begin
              ModuloBD.qSS_Qestado.SQL.Clear;
              ModuloBD.qSS_Qestado.sql.Add('Update detalle_Orden set Precio ='
              +  coma + qSS_QModPfinal.AsString + coma + ','
              + 'cantidad =' + coma + qSS_QModCfinal.AsString + coma
              + ' where id_orden ='  + qSS_QModid_orden.AsString + ' and id_articulo ='
              + qSS_QModId_articulo.AsString );
              ModuloBD.qSS_Qestado.sql.text;
              ModuloBD.qSS_Qestado.ExecSQL;

              formatsettings.ShortDateFormat:='YYYY-MM-DD';

              ModuloBD.qSS_Qestado.SQL.Clear;
              ModuloBD.qSS_Qestado.sql.Add('Update Orden set  Fecha_modificacion = '
              + coma+ datetostr(date) + coma + ','
              + ' estado = ' + coma + 'M' +  coma
              + ' where id_orden =' + qSS_QModid_orden.AsString);
              ModuloBD.qSS_Qestado.sql.text;
              ModuloBD.qSS_Qestado.ExecSQL;
              i:=i+1;
              qSS_qmod.Next
          end;
     ModuloBD.qSS_Qlee.sql.Clear;
     ModuloBD.qSS_Qlee.sql.Add('select * from operador where login =' + #39 + mainform.login + #39);
     ModuloBD.qSS_Qlee.open;
     id_operador:=ModuloBD.qSS_qlee.fieldbyname('id_operador').asstring;
     formatsettings.ShortDateFormat:='MM/DD/YYYY';
     ModuloBD.qSS_qlee.sql.Clear;
     id_turno:=FnSelectTurno;
                 if GetIP(Host, IP, Err) then
                    IP:=IP
                 ELSE
                    IP:='';

     ModuloBD.qSS_Qlee.sql.Add('insert into operador_transaccion'
     + '(id_operador,login,id_tipo_registro,N_registro,fecha,observacion,hora,turno,numero_ip)'
     + ' values('
     + id_operador + ','
     + #39 + MainForm.login + #39 + ','
     + IntToStr(2) + ','
     + orden.Text + ','
     + #39 + DateToStr(date) + #39 + ','
     + #39 + ' Modificó la orden de compra N° ' + orden.Text
     + ' del proveedor ' + Provee.Text +   #39
     + ',' + #39 + TimeToStr(time) + #39 + ','
     +IntToStr(id_turno)+','
     +''''+IP+''')'
     );
     ModuloBD.qSS_Qlee.ExecSQL;
     Application.CreateForm(TFrmPrintOC, FrmPrintOC);
     FrmPrintOC.qSS_QueryOC.close;
     FrmPrintOC.qSS_QueryOC.Parameters[0].Value:=strtoint(ord.Text);
     FrmPrintOC.qSS_QueryOC.open;
     FrmPrintOC.tSSTable1.open;
     FrmPrintOC.QuickRep1.Preview;
     FrmPrintOC.tSSTable1.close;
     FrmPrintOC.Destroy;
     end;
     marca.Text:='N';
     modalresult:=1;
     Formordencompra.qSS_QCompra.close;
     Formordencompra.qSS_qcompra.open;
     qSS_QArt.close;
     qSS_Qsel.close;
     ModuloBD.qSS_QEstado.close;
     ModuloBD.qSS_Qmod1.close;
     qSS_Qmod.close;
end;



procedure TFormAcOrden.ImprimirClick(Sender: TObject);
begin
     Application.CreateForm(TFrmPrintOC, FrmPrintOC);
     FrmPrintOC.qSS_QueryOC.close;
     FrmPrintOC.qSS_QueryOC.Parameters[0].Value:=strtoint(ord.Text);
     FrmPrintOC.qSS_QueryOC.open;

     ModuloBD.qSS_Impues2.close;
     ModuloBD.qSS_Impues2.sql.clear;
     ModuloBD.qSS_Impues2.sql.add('Select o.id_orden, SUM((a.Impuesto2)*od.precio*od.cantidad) As MontoImp2 ,'
     +' SUM((a.Impuesto1)*od.precio*od.cantidad) As MontoImp1'
     +'  From orden o, detalle_orden od, articulo a'
     +' Where o.id_orden='+ (orden.Text)
     +' And o.id_orden=od.id_orden And od.id_articulo=a.id_articulo'
    +' group by o.id_orden');
     ModuloBD.qSS_Impues2.open;
     FrmPrintOC.tSSTable1.open;
     FrmPrintOC.QuickRep1.Preview;
     FrmPrintOC.tSSTable1.close;
     FrmPrintOC.Destroy;
end;

procedure TFormAcOrden.Button1Click(Sender: TObject);
begin
//Application.HelpJump('orden_de_compra');
  Application.CreateForm(TFrmAyuda,FrmAyuda);
  FrmAyuda.ShowModal;
  FrmAyuda.Destroy;
end;

procedure TFormAcOrden.Bt_DelArticuloClick(Sender: TObject);
begin
   if MessageDlg('¿Borrar Registro ?',mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
      //Elimino de Detalle_Orden
      ModuloBD.qSS_q1.close;
      ModuloBD.qSS_q1.sql.clear;
      ModuloBD.qSS_q1.sql.add('delete from detalle_orden where id_articulo = '+qSS_QArtId_articulo.asstring);
      ModuloBD.qSS_q1.ExecSQL;

      //Elimino de ModOrden
      ModuloBD.qSS_q1.close;
      ModuloBD.qSS_q1.sql.clear;
      ModuloBD.qSS_q1.sql.add('delete from modorden where id_articulo = '+qSS_QArtId_articulo.asstring);
      ModuloBD.qSS_q1.ExecSQL;


      qSS_Qart.Close;
      qSS_Qart.Parameters[0].Value:=FormOrdencompra.qSS_QCompraid_Orden.AsInteger;
      qSS_Qart.Parameters[1].Value:=qSS_QselID_proveedor.AsInteger;
      qSS_Qart.open;

      qSS_Qmod.close;
      qSS_Qmod.Parameters[0].Value:=FormOrdencompra.qSS_QCompraid_Orden.asinteger;
      qSS_Qmod.open;
   end;
end;

procedure TFormAcOrden.Bt_AddArticuloClick(Sender: TObject);
begin
    FormArticulo1.marca.Text:='3';
    ModuloBD.qSS_q2.Filter:='';
    ModuloBD.qSS_q2.close;
    ModuloBD.qSS_q2.Parameters[0].Value:=strtoint(codigo.Text);
    ModuloBD.qSS_q2.open;
    FormArticulo1.DPro.dataset:=ModuloBD.qSS_q2;
    formarticulo1.ShowModal;
end;

end.
