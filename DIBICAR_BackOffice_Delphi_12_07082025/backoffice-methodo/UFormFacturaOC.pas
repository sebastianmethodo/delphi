unit UFormFacturaOC;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, StdCtrls, Grids, DBGrids, shared, Data.Win.ADODB, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, cxButtons, cxGraphics, Vcl.Menus;

type
  TFrmFacturaconOC = class(TForm)
    Label1: TLabel;
    DBOrden: TDBGrid;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Buscar: TLabel;
    Factura: TEdit;
    Busca: TEdit;
    DOrden: TDataSource;
    DBGrid1: TDBGrid;
    DetOrdenData: TDataSource;
    CheckBox1: TCheckBox;
    GroupBox2: TGroupBox;
    BCancelar: TcxButton;
    Button2: TcxButton;
    BAceptar: TcxButton;
    Button1: TcxButton;
    Edit1: TEdit;
    qSS_ConOC: TADOQuery;
    qSS_ConOCid_orden: TIntegerField;
    qSS_ConOCid_proveedor: TIntegerField;
    qSS_ConOCfecha_creacion: TDateField;
    qSS_ConOCestado: TWideStringField;
    qSS_ConOCobservacion: TWideStringField;
    qSS_ConOCfecha_modificacion: TDateField;
    qSS_ConOCid_operador: TIntegerField;
    qSS_ConOCtotal_orden: TFloatField;
    qSS_ConOCnombre: TWideStringField;
    qSS_ConOCnorden: TIntegerField;
    DetOrden: TADOQuery;
    procedure FormActivate(Sender: TObject);
    procedure BCancelarClick(Sender: TObject);
    procedure BAceptarClick(Sender: TObject);
    procedure BuscaExit(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure BuscaChange(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure DBOrdenCellClick(Column: TColumn);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFacturaconOC: TFrmFacturaconOC;

implementation

uses UFrmMFactura, UfrmSelecOCFactura, UFrmAyuda, Main, FrmAlertaInvPausado,
  DmBD;

{$R *.DFM}

procedure TFrmFacturaconOC.FormActivate(Sender: TObject);
begin

   formatsettings.ShortDateFormat := 'dd-mm-yyyy';

   qSS_ConOC.close;

   qSS_ConOC.open;

end;

procedure TFrmFacturaconOC.BCancelarClick(Sender: TObject);
begin

   Factura.Clear;

   FrmMFactura.qSS_qorden.close;

   FrmMFactura.qSS_qorden.open;

   Modalresult := 1;

   qSS_ConOC.close;

   ModuloBD.qSS_Q2.close;

end;

procedure TFrmFacturaconOC.BAceptarClick(Sender: TObject);
var

   i, code, j, largo_string: integer;
   s, ss, sql: string;
   Fila: TStringList;

begin

   formatsettings.ShortDateFormat := 'DD-MM-YYYY';
   formatsettings.LongDateFormat  := 'DD-MM-YYYY';

   if qSS_ConOC.RecordCount = 0 then begin

      ShowMessage('No existen OC para asociar!');

      Exit;

   end;

   if Usa_pausa_inventario then begin

      s := 'select cierre_iniciado from conf_sistema';

      ModuloBD.qSS_Qtransformacion.close;
      ModuloBD.qSS_Qtransformacion.sql.Clear;
      ModuloBD.qSS_Qtransformacion.sql.Add(s);
      ModuloBD.qSS_Qtransformacion.open;

      if ModuloBD.qSS_Qtransformacion.FieldByName('cierre_iniciado').AsInteger = 1 then begin

         Application.CreateForm(TUFrmAlertaInvPausado, UFrmAlertaInvPausado);
         UFrmAlertaInvPausado.ShowModal;
         UFrmAlertaInvPausado.Destroy;
         Exit;

      end;

   end;

   if (DBGrid1.SelectedRows.Count = 0) and (CheckBox1.Checked = True) then begin

      ShowMessage('Debe seleccionar al menos un artículo.');

      Exit;

   end;

   i := 0;

   while i < 1 do begin

      Factura.Text := InputBox('Nº Factura C/O', 'Ingrese Número de Factura :', '');

      val(Factura.Text, i, code);

      if Factura.Text <> '' then begin

         if   i < 1
         then ShowMessage('Ingrese número mayor a cero.');

      end
      else begin

         ShowMessage('El N° de factura no es válido.');

         i := 1;

         Exit;

      end;

   end;

   if CheckBox1.Checked then begin

      Application.CreateForm(TFrmSelecOCFactura, FrmSelecOCFactura);

      if DBGrid1.SelectedRows.Count > 0 then

      with DBGrid1.DataSource.DataSet do

      for i := 0 to DBGrid1.SelectedRows.Count - 1 do begin

         GotoBookmark(DBGrid1.SelectedRows.Items[i]);

         FrmSelecOCFactura.St_GridFactura.RowCount := FrmSelecOCFactura.St_GridFactura.RowCount + 1;

         Fila := TStringList.Create;

         with Fila do begin

            Add(Fields[1].AsString);
            Add(Fields[2].AsString);
            Add(Fields[3].AsString);
            Add(Fields[4].AsString);

         end;

         FrmSelecOCFactura.St_GridFactura.Rows[i + 1] := Fila;

         Fila.free;

      end;

      FrmSelecOCFactura.GroupBox2.Visible     := False;
      FrmSelecOCFactura.GroupBox4.Top         := 99;
      FrmSelecOCFactura.St_GridFactura.Height := 385;
      FrmSelecOCFactura.GroupBox4.Height      := 390;
      FrmSelecOCFactura.Bt_abajo.Visible      := False;
      FrmSelecOCFactura.Bt_arriba.Visible     := False;
      FrmSelecOCFactura.Button1.Visible       := False;
      FrmSelecOCFactura.Num_OC.Text           := qSS_ConOCid_orden.AsString;
      FrmSelecOCFactura.id_proveedor.Text     := qSS_ConOCid_proveedor.AsString;
      FrmSelecOCFactura.n_factura.Text        := Factura.Text;

      FrmSelecOCFactura.ShowModal;

      FrmSelecOCFactura.Destroy;

      FrmFacturaconOC.BCancelar.Click;

   end
   else begin

      s := 'select * from factura where id_proveedor = ' + qSS_ConOCid_proveedor.AsString + ' and nfactura = ' + Factura.Text;

      ModuloBD.qSS_Q2.close;
      ModuloBD.qSS_Q2.sql.Clear;
      ModuloBD.qSS_Q2.sql.Add(s);
      ModuloBD.qSS_Q2.open;

      if not ModuloBD.qSS_Q2.Eof then begin

         ShowMessage('Error, ya existe el Nº de Factura que esta ingresando ' + chr(13)
                   + 'para este proveedor. Favor ingrese otro número.');

         Exit;

      end;

      Application.CreateForm(TFrmSelecOCFactura, FrmSelecOCFactura);

      FrmSelecOCFactura.Num_OC.Text       := qSS_ConOCid_orden.AsString;
      FrmSelecOCFactura.id_proveedor.Text := qSS_ConOCid_proveedor.AsString;
      FrmSelecOCFactura.n_factura.Text    := Factura.Text;

      FrmSelecOCFactura.ShowModal;

      FrmSelecOCFactura.Destroy;

      FrmFacturaconOC.BCancelar.Click;

   end;

end;

procedure TFrmFacturaconOC.BuscaExit(Sender: TObject);
Var
  i, code: integer;
begin

   if (Busca.Text <> '') then begin

      val(Busca.Text, i, code);

      if (code = 0) and (Busca.Text <> '') then begin

         if (i < 0) then begin

            ShowMessage('Ingrese número mayor a cero.');
            Busca.Text := '';
            Busca.SetFocus;

         end
         else begin

            qSS_ConOC.Filter := 'id_orden = ' + Busca.Text;

            if qSS_ConOC.RecordCount <= 0 then begin

               ShowMessage('No existe esa Orden');

               Busca.Text := '';

               Busca.SetFocus;

            end;

         end;

      end
      else
      if (code <> 0) and (Busca.Text <> '') then begin

         ShowMessage('Ingrese sólo números.');
         Busca.Clear;
         Busca.SetFocus;

      end;

   end;

end;

procedure TFrmFacturaconOC.Button1Click(Sender: TObject);
var
  i, j, code: integer;
  s: string;
  Fila: TStringList;
begin

   i := 0;

   while i < 1 do begin

      Factura.Text := InputBox('Nº Factura C/O', 'Ingrese número de factura :', '');

      val(Factura.Text, i, code);

      if Factura.Text <> '' then begin

         if code <> 0 then begin

            ShowMessage('Ingrese sólo números.');
            i := 0;

         end
         else

         if   i < 1
         then ShowMessage('Ingrese números mayor a cero.');

      end
      else begin

         i := 1;
         Exit;

      end;

   end;

   Application.CreateForm(TFrmSelecOCFactura, FrmSelecOCFactura);

   if DBGrid1.SelectedRows.Count > 0 then

   with DBGrid1.DataSource.DataSet do

   for i := 0 to DBGrid1.SelectedRows.Count - 1 do begin

      GotoBookmark(DBGrid1.SelectedRows.Items[i]);

      s := s + ', ';
      s := s + Fields[1].AsString;

      FrmSelecOCFactura.St_GridFactura.RowCount := FrmSelecOCFactura.St_GridFactura.RowCount + 1;

      Fila := TStringList.Create;

      with Fila do begin

         Add(Fields[1].AsString);
         Add(Fields[2].AsString);
         Add(Fields[3].AsString);
         Add(Fields[4].AsString);

      end;

      FrmSelecOCFactura.St_GridFactura.Rows[i + 1] := Fila;

      Fila.free;

   end;

   FrmSelecOCFactura.GroupBox2.Visible     := False;
   FrmSelecOCFactura.Bt_abajo.Visible      := False;
   FrmSelecOCFactura.GroupBox4.Top         := 99;
   FrmSelecOCFactura.St_GridFactura.Height := 385;
   FrmSelecOCFactura.GroupBox4.Height      := 390;
   FrmSelecOCFactura.Num_OC.Text           := qSS_ConOCid_orden.AsString;
   FrmSelecOCFactura.id_proveedor.Text     := qSS_ConOCid_proveedor.AsString;
   FrmSelecOCFactura.n_factura.Text        := Factura.Text;

   FrmSelecOCFactura.ShowModal;

   FrmSelecOCFactura.Destroy;

   FrmFacturaconOC.BCancelar.Click;

end;

procedure TFrmFacturaconOC.Button2Click(Sender: TObject);
begin
  Application.CreateForm(TFrmAyuda, FrmAyuda);
  FrmAyuda.ShowModal;
  FrmAyuda.Destroy;
end;

procedure TFrmFacturaconOC.CheckBox1Click(Sender: TObject);
begin

   if CheckBox1.Checked then begin

     FrmFacturaconOC.Width := 1037;
     FrmFacturaconOC.AutoSize := True;

   end
   else begin

     FrmFacturaconOC.AutoSize := False;
     FrmFacturaconOC.Width := 563;

   end;

end;

procedure TFrmFacturaconOC.DBOrdenCellClick(Column: TColumn);
var

   nroorden : string;

begin

   DBGrid1.SelectedRows.Clear;

   DetOrden.Filtered := True;

   DetOrden.Filter := 'norden = ' + DBOrden.Fields[0].AsString;

   Edit1.Text := DBOrden.Fields[0].AsString;

{
   nroorden:=DBOrden.Fields[0].AsString;

   qSS_ConOC.close;
   qSS_ConOC.sql.Text := 'select o.id_orden, o.norden, o.id_proveedor, o.fecha_creacion, o.estado, o.observacion, '
                       + 'o.fecha_modificacion, o.id_operador, o.total_orden, p.nombre '
                       + 'from orden o, proveedor p, detalle_orden dot '
                       + 'where (guia = ' + QuotedStr('N')
                       + ' or guia is null) and factura is null and dot.id_orden=o.ID_ORDEN and  dot.estado=0 '
                       + 'and o.id_proveedor=p.id_proveedor' + ' and norden =' + nroorden
                       + ' group by o.ID_ORDEN,  norden, o.id_proveedor, o.fecha_creacion, o.estado, '
                       + 'o.observacion, o.fecha_modificacion, o.id_operador, o.total_orden, p.nombre';
   qSS_ConOC.open;
}



end;

procedure TFrmFacturaconOC.BuscaChange(Sender: TObject);
begin

   if Busca.Text = '' then begin

      qSS_ConOC.close;
      qSS_ConOC.sql.Text := 'select o.id_orden, o.norden, o.id_proveedor, o.fecha_creacion, o.estado, o.observacion, o.fecha_modificacion, '
                          + 'o.id_operador, o.total_orden, p.nombre '
                          + 'from orden o, proveedor p, detalle_orden dot '
                          + 'where (guia = ' + QuotedStr('N')
                          + ' or guia is null) and factura is null and dot.id_orden=o.ID_ORDEN and  dot.estado=0 '
                          + 'and o.id_proveedor=p.id_proveedor '
                          + 'group by o.ID_ORDEN,  o.norden, o.id_proveedor, o.fecha_creacion, o.estado, o.observacion, '
                          + 'o.fecha_modificacion, o.id_operador, o.total_orden, p.nombre';
      qSS_ConOC.open;

   end
   else begin

      qSS_ConOC.close;
      qSS_ConOC.sql.Text := 'select o.id_orden, o.norden, o.id_proveedor, o.fecha_creacion, o.estado, o.observacion, o.fecha_modificacion, '
                          + 'o.id_operador, o.total_orden, p.nombre '
                          + 'from orden o, proveedor p, detalle_orden dot '
                          + 'where (guia = ' + QuotedStr('N')
                          + ' or guia is null) and factura is null and dot.id_orden=o.ID_ORDEN and  dot.estado=0 '
                          + 'and o.id_proveedor=p.id_proveedor' + ' and o.norden = ' + Busca.Text
                          + ' group by o.ID_ORDEN,  o.norden, o.id_proveedor, o.fecha_creacion, o.estado, '
                          + 'o.observacion, o.fecha_modificacion, o.id_operador, o.total_orden, p.nombre';
      qSS_ConOC.open;

   end;

end;

end.
