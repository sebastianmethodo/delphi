unit UfrmSelecOCFactura;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, Db, Buttons, Menus, shared, decgral, AdvObj, BaseGrid, AdvGrid, Vcl.ExtCtrls,
  dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, cxButtons, cxGraphics;

type
  TFrmSelecOCFactura = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Num_OC: TEdit;
    nombre_proveedor: TEdit;
    Label3: TLabel;
    id_proveedor: TEdit;
    Label4: TLabel;
    rut_proveedor: TEdit;
    GroupBox2: TGroupBox;
    GroupBox4: TGroupBox;
    PopupMenu1: TPopupMenu;
    Transferir1: TMenuItem;
    strin: TPopupMenu;
    Transferir2: TMenuItem;
    n_factura: TEdit;
    Dv: TEdit;
    Label6: TLabel;
    St_Grid: TStringGrid;
    St_GridFactura: TStringGrid;
    Panel1: TPanel;
    Label29: TLabel;
    GroupBox3: TGroupBox;
    Button1: TcxButton;
    Bt_abajo: TcxButton;
    Bt_arriba: TcxButton;
    GroupBox5: TGroupBox;
    Bt_acepta: TcxButton;
    Bt_Cancela: TcxButton;
    procedure FormActivate(Sender: TObject);
    procedure Bt_CancelaClick(Sender: TObject);
    procedure St_GridSelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure St_GridClick(Sender: TObject);
    Procedure LimpiaGrillas;
    procedure Bt_abajoClick(Sender: TObject);
    procedure Bt_arribaClick(Sender: TObject);
    procedure Transferir1Click(Sender: TObject);
    procedure Transferir2Click(Sender: TObject);
    procedure Bt_aceptaClick(Sender: TObject);
    procedure St_GridDblClick(Sender: TObject);
    procedure St_GridFacturaDblClick(Sender: TObject);
    procedure St_GridFacturaKeyPress(Sender: TObject; var Key: Char);
    procedure St_GridFacturaExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);

  private
    { Private declarations }
  public

    { Public declarations }
  end;

var
  FrmSelecOCFactura: TFrmSelecOCFactura;
  GrowDest: Integer;

implementation

uses DmBD, UFrmNFacturaSG, UFormFacturaOC;

{$R *.DFM}

Procedure TFrmSelecOCFactura.LimpiaGrillas;
Var
  i: Integer;
begin

   For i := 1 to St_Grid.RowCount
   do  St_Grid.Rows[i].Clear;

   St_Grid.RowCount := 2;

end;

procedure TFrmSelecOCFactura.FormActivate(Sender: TObject);
Var
  s: string;
  i: Integer;
  Fila: TStringList;
begin

   LimpiaGrillas;

   s := 'select id_proveedor, nombre, rut, dv from proveedor where id_proveedor = ' + id_proveedor.Text;

   PQueryADO(ModuloBD.qSS4, s, 'o', '');

   if not ModuloBD.qSS4.Eof then begin

      nombre_proveedor.Text := ModuloBD.qSS4.fieldbyname('nombre').asstring;
      rut_proveedor.Text := ModuloBD.qSS4.fieldbyname('rut').asstring;
      Dv.Text := ModuloBD.qSS4.fieldbyname('dv').asstring;

   end
   else begin

      nombre_proveedor.Text := '';
      rut_proveedor.Text := '';
      Dv.Text := '';

   end;

   s := 'select DO.id_articulo,DO.cantidad,DO.precio,A.nombre '
      + 'from detalle_orden DO, articulo A where DO.id_orden = ' + Num_OC.Text
      + ' and DO.id_articulo = A.id_articulo and do.id_proveedor=0 ';

   ModuloBD.qSS_Q1.Close;
   ModuloBD.qSS_Q1.SQL.Clear;
   ModuloBD.qSS_Q1.SQL.Add(s);
   ModuloBD.qSS_Q1.Open;

   i := 1;

   While not ModuloBD.qSS_Q1.Eof do begin

      St_Grid.RowCount := St_Grid.RowCount + 1;

      Fila := TStringList.Create;

      with Fila do begin

        Add(ModuloBD.qSS_Q1.fieldbyname('id_articulo').asstring);
        Add(ModuloBD.qSS_Q1.fieldbyname('nombre').asstring);
        Add(Format('%12.2f', [ModuloBD.qSS_Q1.fieldbyname('Cantidad').AsFloat]));
        Add(Format('%12.2f', [ModuloBD.qSS_Q1.fieldbyname('precio').AsFloat]));

      end;

      St_Grid.Rows[i] := Fila;
      Fila.free;

      i := i + 1;

      ModuloBD.qSS_Q1.Next;

   end;

end;

procedure TFrmSelecOCFactura.FormCreate(Sender: TObject);
begin
  St_Grid.Cells[0, 0] := 'Cód. Art';
  St_Grid.Cells[1, 0] := 'Nombre Artículo';
  St_Grid.Cells[2, 0] := 'Cantidad';
  St_Grid.Cells[3, 0] := 'Precio';

  St_GridFactura.Cells[0, 0] := 'Cód. Art';
  St_GridFactura.Cells[1, 0] := 'Nombre Artículo';
  St_GridFactura.Cells[2, 0] := 'Cantidad';
  St_GridFactura.Cells[3, 0] := 'Precio';
end;

procedure TFrmSelecOCFactura.Bt_CancelaClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmSelecOCFactura.Button1Click(Sender: TObject);
var
  i, j: Integer;
  Fila_Grilla: TStringList;
  id_articulo, nombre_articulo, cantidad, precio: String;
begin

   for i := 1 to St_Grid.RowCount - 1 do begin

      id_articulo := St_Grid.Cells[0, i];
      nombre_articulo := St_Grid.Cells[1, i];
      cantidad := St_Grid.Cells[2, i];
      precio := St_Grid.Cells[3, i];

      if (id_articulo <> '') and (StrToFloat(cantidad) > 0) then begin

         Fila_Grilla := TStringList.Create;

         with Fila_Grilla do begin

           Add(id_articulo);
           Add(nombre_articulo);
           Add(cantidad);
           Add(precio);

         end;

         St_GridFactura.Rows[St_GridFactura.RowCount - 1] := Fila_Grilla;
         Fila_Grilla.free;
         St_GridFactura.RowCount := St_GridFactura.RowCount + 1;
         St_Grid.Cells[2, i] := Format('%12.2f', [StrToFloat('0')]);

      end;

   end;

end;

procedure TFrmSelecOCFactura.Button2Click(Sender: TObject);
var
  i, j, Idx: Integer;
  Fila_Grilla: TStringList;
  id_articulo, cantidad, cantidad2, s: String;
  Total, Cantidad_Original: real;
begin

end;

procedure TFrmSelecOCFactura.St_GridSelectCell(Sender: TObject;
  ACol, ARow: Integer; var CanSelect: Boolean);
begin
  GrowDest := ARow;
  case ACol of
    0:
      St_GridFactura.options := [goVertLine, goHorzLine, goFixedHorzLine,
        goFixedVertLine, goTabs];
    1:
      St_GridFactura.options := [goVertLine, goHorzLine, goFixedHorzLine,
        goFixedVertLine, goTabs];
    2:
      St_GridFactura.options := [goEditing, goVertLine, goHorzLine,
        goFixedHorzLine, goFixedVertLine, goTabs];
    3:
      St_GridFactura.options := [goVertLine, goHorzLine, goFixedHorzLine,
        goFixedVertLine, goTabs];
  end;
end;

procedure TFrmSelecOCFactura.St_GridClick(Sender: TObject);
begin
  // St_Grid.SelectedColorCell[2,3]:=ClRed;
end;

procedure TFrmSelecOCFactura.Bt_abajoClick(Sender: TObject);
Var
  i, j: Integer;
  Fila_Grilla: TStringList;
  id_articulo, nombre_articulo, cantidad, precio: String;
begin

  For i := St_Grid.Selection.Top to St_Grid.Selection.Bottom do
  begin
    id_articulo := St_Grid.Cells[0, i];
    nombre_articulo := St_Grid.Cells[1, i];
    cantidad := St_Grid.Cells[2, i];
    precio := St_Grid.Cells[3, i];
    if (id_articulo <> '') and (StrToFloat(cantidad) > 0) then
    begin
      Fila_Grilla := TStringList.Create;
      with Fila_Grilla do
      begin
        Add(id_articulo);
        Add(nombre_articulo);
        Add(cantidad);
        Add(precio);
      end;
      St_GridFactura.Rows[St_GridFactura.RowCount - 1] := Fila_Grilla;
      Fila_Grilla.free;
      St_GridFactura.RowCount := St_GridFactura.RowCount + 1;
    end;

    St_Grid.Cells[2, i] := Format('%12.2f', [StrToFloat('0')]);

  end;
end;

procedure TFrmSelecOCFactura.Bt_arribaClick(Sender: TObject);
Var
  i, j, Idx: Integer;
  Fila_Grilla: TStringList;
  id_articulo, cantidad, cantidad2, s: String;
  Total, Cantidad_Original: real;
begin

  For i := St_GridFactura.Selection.Top to St_GridFactura.Selection.Bottom do
  begin
    id_articulo := St_GridFactura.Cells[0, i];
    if id_articulo <> '' then
    begin
      Idx := St_Grid.cols[0].indexof(St_GridFactura.Rows[i].strings[0]);
      s := 'select cantidad from detalle_orden where id_orden = ' + Num_OC.Text
        + ' and id_articulo = ' + id_articulo;
      ModuloBD.qSS_Q1.Close;
      ModuloBD.qSS_Q1.SQL.Clear;
      ModuloBD.qSS_Q1.SQL.Add(s);
      ModuloBD.qSS_Q1.Open;
      Cantidad_Original := ModuloBD.qSS_Q1.fieldbyname('cantidad').AsFloat;
      // Calculos...
      cantidad := St_GridFactura.Cells[2, i];
      cantidad2 := St_Grid.Cells[2, Idx];
      Total := StrToFloat(cantidad) + StrToFloat(cantidad2);

      if Total > Cantidad_Original then
        St_Grid.Cells[2, Idx] := Format('%12.2f', [Cantidad_Original])
      else
        St_Grid.Cells[2, Idx] := Format('%12.2f', [Total]);
    end;

    For j := St_GridFactura.row to St_GridFactura.RowCount - 1 do
    begin
      St_GridFactura.Rows[j] := St_GridFactura.Rows[j + 1];
    end;
    if St_GridFactura.RowCount > 2 then
    begin
      St_GridFactura.RowCount := St_GridFactura.RowCount - 1;
    end;
  end;
end;

procedure TFrmSelecOCFactura.Transferir1Click(Sender: TObject);
begin
  Bt_abajo.Click
end;

procedure TFrmSelecOCFactura.Transferir2Click(Sender: TObject);
begin
  Bt_arriba.Click;
end;

procedure TFrmSelecOCFactura.Bt_aceptaClick(Sender: TObject);
Var
  Id_Mov, i, counta: Integer;
  Fila_Grilla: TStringList;
  id_articulo, nombre_articulo, cantidad, precio, s: String;
  subtotal, imp1, imp2, total_flete: double;
begin

   counta := 0;

   for i := 1 to (St_GridFactura.RowCount - 1) do

   if   (St_GridFactura.Cells[0, i] <> '')
   then counta := counta + 1;

   if counta = 0 then begin

      Application.Title := 'Aviso';
      showmessage('Debe seleccionar al menos un artículo');
      exit;

   end;

   if not(FrmFacturaconOC.checkbox1.Checked) then begin

      VALOR_RESPUESTA := MessageDlg('AVISO : LOS ARTICULOS QUE NO ' + chr(13) + 'FUERON SELECCIONADOS SE PERDERAN' + Char(13) + Char(13)
                                  + '¿ESTÁ SEGURO DE ASOCIAR LOS ARTÍCULOS SELECCIONADOS ' + chr(13)
                                  + 'A LA FACTURA Nº ' + n_factura.Text + ' ?', mtConfirmation, [mbYes, mbNo], 0);

      if   (VALOR_RESPUESTA <> 1) and (VALOR_RESPUESTA <> 6)
      then exit;

   end
   else  begin

      VALOR_RESPUESTA := MessageDlg('¿ESTÁ SEGURO DE ASOCIAR LOS ARTÍCULOS SELECCIONADOS ' + chr(13)
                                  + 'A LA FACTURA Nº ' + n_factura.Text + ' ?', mtConfirmation,       [mbYes, mbNo], 0);

      if   (VALOR_RESPUESTA <> 1) and (VALOR_RESPUESTA <> 6)
      then exit;

   end;

   Application.CreateForm(TFrmNFacturaSG, FrmNFacturaSG);

   FrmNFacturaSG.CodProv.Text := id_proveedor.Text;
   FrmNFacturaSG.Prov.Text := nombre_proveedor.Text;
   FrmNFacturaSG.Rut.Text := rut_proveedor.Text;
   FrmNFacturaSG.Dv.Text := Dv.Text;
   FrmNFacturaSG.Factura.Text := n_factura.Text;

   // BY HSB
   s := 'select codigo,valor,activo from parametro where codigo=248';

   ModuloBD.qSS_Query1.Close;
   ModuloBD.qSS_Query1.SQL.Clear;
   ModuloBD.qSS_Query1.SQL.Add(s);
   ModuloBD.qSS_Query1.Open;

   if ModuloBD.qSS_Query1.fieldbyname('valor').AsInteger = 1 then begin

      s := 'select diafiscal from conf_sistema ';
      ModuloBD.qSS_Query1.Close;
      ModuloBD.qSS_Query1.SQL.Clear;
      ModuloBD.qSS_Query1.SQL.Add(s);
      ModuloBD.qSS_Query1.Open;

      FrmNFacturaSG.Fecha.DateTime := ModuloBD.qSS_Query1.fieldbyname('diafiscal').Asdatetime;

      FrmNFacturaSG.Fecha_Vcmto.DateTime := ModuloBD.qSS_Query1.fieldbyname('diafiscal').Asdatetime;

   end
   else begin

      FrmNFacturaSG.Fecha.DateTime := date;
      FrmNFacturaSG.Fecha_Vcmto.DateTime := date;

   end;

   FrmNFacturaSG.vengo_deOC.Caption := Num_OC.Text;
   FrmNFacturaSG.Txt_IdFacturaCentralizador.Text := '';
   FrmNFacturaSG.Txt_Estado.Text := '';
   FrmNFacturaSG.Edit1.Text := 'CON OC ' + Num_OC.Text;
   FrmNFacturaSG.tipo := 'Nueva';
   FrmNFacturaSG.Caption := 'Factura con orden de compra';

   Fila_Grilla := TStringList.Create;

   with Fila_Grilla do begin

      Add('Cód');
      Add('Nombre');
      Add('Cant');
      Add('Precio Nto');
      Add('Unid');
      Add('Sub Total');
      Add('% Desc.');
      Add('Desc.$');
      Add('Recargos');
      Add('I.V.A');
      Add('Imp Var.');
      Add('Flete');
      Add('Total Flete');
      Add('Sub Total');
      Add('Vencimiento');

   end;

   FrmNFacturaSG.SgIngredientes.Rows[0] := Fila_Grilla;
   Fila_Grilla.free;

   for i := 1 to St_GridFactura.RowCount - 1 do begin

      id_articulo := St_GridFactura.Cells[0, i];
      nombre_articulo := St_GridFactura.Cells[1, i];
      cantidad := St_GridFactura.Cells[2, i];
      precio := St_GridFactura.Cells[3, i];
      Fila_Grilla := TStringList.Create;

      if id_articulo <> '' then begin

         subtotal := StrToFloat(cantidad) * StrToFloat(precio);

         s := 'select uni.ABREV as abrev,ar.flete as flete,ar.IMPUESTO1 as imp1,ar.IMPUESTO2 as imp2,ar.dias_vencimiento '
           + 'from articulo ar,unidad uni,conversion_unid cu ' +
           'where cu.id_articulo=ar.ID_ARTICULO ' +
           'and cu.ID_UNID_INVENTARIO=uni.id_unidad and  ar.id_articulo=' +
           id_articulo;
         ModuloBD.qSS_QOCFac.Close;
         ModuloBD.qSS_QOCFac.SQL.Clear;
         ModuloBD.qSS_QOCFac.SQL.Add(s);
         ModuloBD.qSS_QOCFac.Open;
         total_flete := StrToFloat(cantidad) * ModuloBD.qSS_QOCFac.fieldbyname
           ('flete').AsFloat;
         imp1 := subtotal * (ModuloBD.qSS_QOCFac.fieldbyname('imp1')
           .AsFloat / 100);
         imp2 := subtotal * (ModuloBD.qSS_QOCFac.fieldbyname('imp2')
           .AsFloat / 100);

         with Fila_Grilla do
         begin
           Add(id_articulo);
           Add(nombre_articulo);
           Add(cantidad);
           Add(precio);
           Add(ModuloBD.qSS_QOCFac.fieldbyname('abrev').asstring);
           Add(FloatToStr(subtotal));
           Add('0.00');
           Add('0.00');
           Add('0.00');
           Add(FloatToStr(imp1));
           Add(FloatToStr(imp2));
           Add(ModuloBD.qSS_QOCFac.fieldbyname('flete').asstring);
           Add(FloatToStr(total_flete));
           Add(FloatToStr(subtotal + imp1 + imp2));

           //Add(FormatDateTime('dd-mm-yyyy', FrmNFacturaSG.Fecha.DateTime + ModuloBD.qSS_QOCFac.fieldbyname('dias_vencimiento').AsInteger));
           Add('');

         end;

         FrmNFacturaSG.SgIngredientes.Rows[FrmNFacturaSG.SgIngredientes.RowCount]
           := Fila_Grilla;
         Fila_Grilla.free;
         FrmNFacturaSG.SgIngredientes.RowCount :=
           FrmNFacturaSG.SgIngredientes.RowCount + 1;

      end;

   end;

   FrmNFacturaSG.Qprov.Open;

   if USA_FLETE = False then begin

      FrmNFacturaSG.SgIngredientes.ColWidths[11] := -1;
      FrmNFacturaSG.SgIngredientes.ColWidths[12] := -1;

   end;

   // BY HSB selcciona alimentos y bebidas por defecto
   FrmNFacturaSG.cbx_clasificacion.KeyValue := 3;

   FrmNFacturaSG.showmodal;
   FrmNFacturaSG.destroy;
   FrmSelecOCFactura.Close;

end;

procedure TFrmSelecOCFactura.St_GridDblClick(Sender: TObject);
begin
  Bt_abajo.Click
end;

procedure TFrmSelecOCFactura.St_GridFacturaDblClick(Sender: TObject);
begin
  Bt_arriba.Click;
end;

procedure TFrmSelecOCFactura.St_GridFacturaKeyPress(Sender: TObject;
  var Key: Char);
Var
  s: string;
  Nueva_Cantidad: real;
  Idx: Integer;
begin
  If not(Key in ['0' .. '9', chr(8), chr(46), chr(13)]) then
    Key := chr(0);
  if Key = chr(13) then
    Bt_acepta.SetFocus;
end;

procedure TFrmSelecOCFactura.St_GridFacturaExit(Sender: TObject);
Var
  s: string;
  Nueva_Cantidad: real;
  Idx: Integer;
begin
  if St_GridFactura.Rows[GrowDest].strings[0] <> '' then
  begin

    if (St_GridFactura.Rows[GrowDest].strings[2] <> '') and
      (St_GridFactura.Rows[GrowDest].strings[2] <> 'Cantidad') then
    begin
      St_GridFactura.Rows[GrowDest].strings[2] :=
        Format('%12.2f',
        [StrToFloat(St_GridFactura.Rows[GrowDest].strings[2])]);
    end;
    s := 'select cantidad from detalle_orden where id_orden = ' + Num_OC.Text +
      ' and id_articulo = ' + St_GridFactura.Cells[0, St_GridFactura.row];
    ModuloBD.qSS_Q1.Close;
    ModuloBD.qSS_Q1.SQL.Clear;
    ModuloBD.qSS_Q1.SQL.Add(s);
    ModuloBD.qSS_Q1.Open;
    St_GridFactura.Refresh;
    Nueva_Cantidad := ModuloBD.qSS_Q1.fieldbyname('cantidad').AsFloat -
      StrToFloat(St_GridFactura.Cells[2, St_GridFactura.row]);
    Idx := St_Grid.cols[0].indexof(St_GridFactura.Rows[GrowDest].strings[0]);
    if Nueva_Cantidad < 0 then
      St_Grid.Cells[2, Idx] := Format('%12.2f', [StrToFloat('0')])
    else
      St_Grid.Cells[2, Idx] := Format('%12.2f', [Nueva_Cantidad]);
  end;
end;

end.
