unit UFrmNuevasGuias;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids, Vcl.StdCtrls, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons, Data.Win.ADODB;

type
  TFrmNuevasGuias = class(TForm)
    db_NuevasGuias: TDBGrid;
    Proveedor: TLabel;
    txt_NomProveedor: TEdit;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    q_NuevasGruias: TADOQuery;
    ds_NuevasGuias: TDataSource;
    q_NuevasGruiasid_guia: TAutoIncField;
    q_NuevasGruiasnguia: TWideStringField;
    q_NuevasGruiasnombre: TWideStringField;
    q_NuevasGruiasrut: TIntegerField;
    q_NuevasGruiasfecha: TDateField;
    q_NuevasGruiassuma: TFloatField;
    q_NuevasGruiasid_proveedor: TAutoIncField;
    Label1: TLabel;
    txt_NumFactura: TEdit;
    procedure db_NuevasGuiasCellClick(Column: TColumn);
    procedure cxButton2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }

    id_proveedor, id_factura, id_operador, nombre_operador : string;
  end;

var
  FrmNuevasGuias: TFrmNuevasGuias;

implementation

uses DmBD, Shared, UFrmEdFactura;

{$R *.dfm}

procedure TFrmNuevasGuias.cxButton1Click(Sender: TObject);
var

   i, id_turno : integer;

   s, descuento_monto, recargo_monto : string;

   total, imp1, imp2, aux_cant, aux_prec, aux_imp1, aux_imp2, SubTotal, imp1x, imp2x, descuento, recargo, fleteu,
   fletet, valor_iva : real;

   Bookmark : TBookmark;

begin

   ModuloBD.bd_sqlserver.BeginTrans;

   try

      for i := 0 to db_nuevasguias.SelectedRows.Count - 1 do begin

         q_NuevasGruias.GotoBookmark(db_nuevasguias.SelectedRows.Items[i]);

         ModuloBD.qSS_Q1.sql.Clear;
         ModuloBD.qSS_Q1.sql.Add('SELECT g.id_articulo,g.cantidad2,g.precio2,g.desc_monto,g.recargo_monto,g.fleteunit, '
                               + 'a.impuesto1,a.impuesto2 FROM detalle_guia g, articulo a '
                               + 'WHERE id_guia=' + q_NuevasGruiasid_guia.AsString + ' and a.id_articulo=g.id_articulo');
         ModuloBD.qSS_Q1.open;

         imp1     := 0;
         imp2     := 0;
         total    := 0;
         SubTotal := 0;
         imp1x    := 0;
         imp2x    := 0;

         while not ModuloBD.qSS_Q1.Eof do begin

            aux_cant := ModuloBD.qSS_Q1.FieldByName('cantidad2').asfloat;
            aux_prec := ModuloBD.qSS_Q1.FieldByName('precio2').asfloat;
            aux_imp1 := ModuloBD.qSS_Q1.FieldByName('impuesto1').asfloat;
            aux_imp2 := ModuloBD.qSS_Q1.FieldByName('impuesto2').asfloat;
            fleteu   := ModuloBD.qSS_Q1.FieldByName('fleteunit').asfloat;

            descuento_monto := ModuloBD.qSS_Q1.FieldByName('desc_monto').AsString;
            recargo_monto   := ModuloBD.qSS_Q1.FieldByName('recargo_monto').AsString;


            SubTotal := (aux_cant * aux_prec) - StrToFloat(descuento_monto) + StrToFloat(recargo_monto) + (fleteu * aux_cant);
            imp1x    := SubTotal * (ModuloBD.qSS_Q1.FieldByName('impuesto1').asfloat / 100);
            imp2x    := ((aux_cant * aux_prec) - StrToFloat(descuento_monto)) * (ModuloBD.qSS_Q1.FieldByName('impuesto2').asfloat / 100);
            total    := total + SubTotal + imp1x + imp2x;
            fletet   := fletet + (ModuloBD.qSS_Q1.FieldByName('fleteunit').asfloat * aux_cant);
            imp1     := imp1 + imp1x;
            imp2     := imp2 + imp2x;

            s := 'INSERT INTO detalle_factura (id_factura, id_articulo, cantidad, precio, imp1, imp2, desc_monto, fleteunit, recargo_monto) VALUES ('
               + id_factura + ','
               + ModuloBD.qSS_Q1.FieldByName('id_articulo').AsString + ','
               + FloatToStr(aux_cant) + ','
               + FloatToStr(aux_prec) + ','
               + FloatToStr(imp1x) + ','
               + FloatToStr(imp2x) + ','
               + descuento_monto + ','
               + FloatToStr(fleteu) + ','
               + recargo_monto + ')';

            if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'e', 'detalle factura'))
            then Exit;

            ModuloBD.qSS_Q1.Next;

         end;

         ModuloBD.qSS_Q1.sql.clear;
         ModuloBD.qSS_Q1.sql.Add('Update guia set id_factura =' + id_factura + ',subida_cloud=0, estado2=3, estado=''A'' '
                               + ' where id_guia = ' + q_NuevasGruiasid_guia.AsString);
         ModuloBD.qSS_Q1.ExecSQL;

      end;

      formatsettings.ShortDateFormat := 'yyyy-mm-dd';

      id_turno := FnSelectTurno;

      if   GetIP(Host, IP, Err)
      then IP := IP
      else IP := '';

      s := 'insert into operador_transaccion (id_operador, login, id_tipo_registro, N_registro, fecha, observacion, hora, turno, NUMERO_IP) '
         + ' values ('
         + id_operador + ','
         + '''' + nombre_operador + ''','
         + IntToStr(1) + ','
         + txt_NumFactura.Text + ','
         + '''' + DateToStr(Date) + ''','
         + '''' + 'Ingreso la Factura N° ' + txt_NumFactura.Text + ' del proveedor ' + txt_NomProveedor.Text + ''','
         + '''' + TimeToStr(time) + ''','
         + IntToStr(id_turno) + ','
         + '''' + IP + ''')';

      ModuloBD.qSS_Qlee1.sql.Clear;
      ModuloBD.qSS_Qlee1.sql.Add(s);
      ModuloBD.qSS_Qlee1.ExecSQL;

      s := 'SELECT sum(cantidad*precio) as lasuma from detalle_factura where id_factura = ' + id_factura;

      if not(PQueryADO(ModuloBD.qSS1, s, 'o', ''))
      then Exit;

      total := ModuloBD.qSS1.FieldByName('lasuma').asfloat;

      s := 'SELECT sum(imp1) as lasuma from detalle_factura where id_factura = ' + id_factura;

      if   not(PQueryADO(ModuloBD.qSS1, s, 'o', ''))
      then Exit;

      imp1 := ModuloBD.qSS1.FieldByName('lasuma').asfloat;

      s := 'SELECT sum(imp2) as lasuma from detalle_factura where id_factura = ' + id_factura;

      if   not(PQueryADO(ModuloBD.qSS1, s, 'o', ''))
      then Exit;

      imp2 := ModuloBD.qSS1.FieldByName('lasuma').asfloat;

      s := 'SELECT sum(desc_monto) as lasuma from detalle_factura where id_factura = ' + id_factura;

      if   not(PQueryADO(ModuloBD.qSS1, s, 'o', 'asociando guia a factura'))
      then Exit;

      descuento := ModuloBD.qSS1.FieldByName('lasuma').asfloat;

      s := 'SELECT sum(recargo_monto) as lasuma from detalle_factura where id_factura = ' + id_factura;

      if   not(PQueryADO(ModuloBD.qSS1, s, 'o', 'asociando guia a factura'))
      then Exit;

      recargo := ModuloBD.qSS1.FieldByName('lasuma').asfloat;

      s := 'update factura set total = ' + FloatToStr(total - descuento + recargo) + ','
         + 'SUBIDA_CLOUD = 0,'
         + 'imp1 = ' + FloatToStr(imp1) + ','
         + 'imp2 = ' + FloatToStr(imp2) + ','
         + 'desc_monto = ' + FloatToStr(descuento) + ','
         + 'recargo_monto = ' + FloatToStr(recargo) + ','
         + 'totalflete = ' + FloatToStr(fletet) + ','
         + 'id_proveedor = ' + id_proveedor + ' Where id_factura = ' + id_factura;

      if   not(PQueryADO(ModuloBD.qSS_Q1, s, 'e', ''))
      then Exit;

      ModuloBD.bd_sqlserver.CommitTrans;

      FrmEdFactura.qSS_QFac.Close;
      FrmEdFactura.qSS_QFac.Open;

   except

      if ModuloBD.bd_sqlserver.InTransaction then begin

         ShowMessage('ADVERTENCIA: No se logro insertar la informaciòn en la base de datos.'
                     +chr(13)
                     +'Por favor, intente nuevamente.');

         ModuloBD.bd_sqlserver.RollbackTrans;

      end;

   end;

   Close;

end;

procedure TFrmNuevasGuias.cxButton2Click(Sender: TObject);
begin

   Close;

end;

procedure TFrmNuevasGuias.db_NuevasGuiasCellClick(Column: TColumn);
var

  i: Integer;
  sum: real;

begin

   if db_nuevasguias.SelectedRows.Count > 0 then

   with db_nuevasguias.DataSource.DataSet do

   for i := 0 to db_nuevasguias.SelectedRows.Count - 1 do begin

      GotoBookmark(db_nuevasguias.SelectedRows.Items[i]);

      sum := sum + 1;

   end;


end;

procedure TFrmNuevasGuias.FormShow(Sender: TObject);
var

   s : string;

begin

   s := 'select g.id_guia, g.nguia,p.nombre,p.rut,g.fecha, ROUND(sum(dg.precio2 * dg.cantidad2 - dg.desc_monto + dg.recargo_monto) '
      + '+ sum((dg.precio2 * dg.cantidad2 - dg.desc_monto + dg.recargo_monto)  * (a.impuesto1 / 100)) '
      + '+ sum((dg.precio2 * dg.cantidad2 - dg.desc_monto) * (a.impuesto2 / 100)),0) as suma, p.id_proveedor '
      + 'from detalle_guia dg, guia g, articulo a, proveedor p '
      + 'where (g.id_factura = -1 or  g.id_factura is null) and dg.id_articulo = a.id_articulo and g.estado <> ''R'' '
      + 'and g.id_proveedor = p.id_proveedor and g.id_guia = dg.id_guia and g.id_proveedor=' + id_proveedor
      + ' group by g.id_guia, g.nguia, p.nombre, p.rut, g.fecha, p.id_proveedor '
      + 'order by p.nombre, g.fecha desc, g.nguia desc';

   q_NuevasGruias.Close;
   q_NuevasGruias.SQL.Clear;
   q_NuevasGruias.SQL.Add(s);
   q_NuevasGruias.Open;

   db_NuevasGuias.Refresh;

end;

end.
