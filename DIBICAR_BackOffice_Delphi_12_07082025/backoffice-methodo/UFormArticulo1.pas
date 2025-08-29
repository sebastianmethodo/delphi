unit UFormArticulo1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db,
  cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons,
  Vcl.ComCtrls, Vcl.ExtCtrls;

type
  TFormArticulo1 = class(TForm)
    DPro: TDataSource;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Prod: TLabel;
    DBPro: TDBGrid;
    BNuevo: TcxButton;
    BAgregar: TcxButton;
    BSalir: TcxButton;
    marca: TEdit;
    Button1: TcxButton;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    EPatron: TEdit;
    procedure DBProDblClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure BNuevoClick(Sender: TObject);
    procedure BSalirClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure EPatronChange(Sender: TObject);
    procedure EPatronExit(Sender: TObject);
    procedure EPatronKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RadioButton2Click(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    Cod_Prov: integer;
    tbusqueda: string;
    FechaVencimiento: string;
    CantidadCompra: real;
    procedure busqueda;
    { Public declarations }
  end;

var
  FormArticulo1: TFormArticulo1;

implementation

uses Main, UFormcompraarticulo, UFrmMArticulos, UFormCotizacion, UFrmNFacturaSG,
  shared, UFormAcOrden1, UFrmNuevoArtOC, UFormOrdencompra1, UFormAcOrden,
  UFormOrdencompra, DmBD;

{$R *.DFM}

procedure TFormArticulo1.DBProDblClick(Sender: TObject);
var
  id_orden, id_articulo, nombre_articulo, u_compra, s: string;
  costo: real;
  resp: string;
  Code: integer;
  cantidad, Canti: real;
begin

   if marca.Text = '1' then begin

      formcotizacion.SgIngredientes.Rows[formcotizacion.SgIngredientes.Row].strings[0] := formcotizacion.qSS_Qartid_articulo.AsString;
      formcotizacion.SgIngredientes.Rows[formcotizacion.SgIngredientes.Row].strings[1] := formcotizacion.qSS_QartNombre.AsString;

      formcotizacion.qSS_qlee.close;
      formcotizacion.qSS_qlee.Parameters[0].Value := formcotizacion.qSS_Qartid_articulo.AsInteger;
      formcotizacion.qSS_qlee.open;

      formcotizacion.SgIngredientes.Rows[formcotizacion.SgIngredientes.Row].strings[3] := formcotizacion.qSS_Qleenombre.AsString;

   end
   else
   if marca.Text = '2' then begin

      id_articulo := trim(FormAcOrden1.qSS_Q2Id_articulo.AsString);

      if FormAcOrden1.MemDbArt.Locate('Id_articulo', id_articulo, []) then begin

         ShowMessage('Este Artículo ya fue ingresado en la OC.' + chr(13) +
                     'Si lo desea, puede modificar la Cantidad o el Precio');
         Exit;

      end
      else begin

         {
         resp := InputBox(nombre_articulo, 'Ingrese la Cantidad:', '');

         if   resp = ''
         then Exit;

         Val(resp, cantidad, Code);

         if (Code <> 0) and (resp <> '') or (cantidad <= 0) then begin

            ShowMessage('Error de formato');
            Exit;

         end
         else begin
         }

         Application.CreateForm(TFrmNuevoArtOC, FrmNuevoArtOC);

         FrmNuevoArtOC.lbl_NombreArticulo.Caption := FormAcOrden1.qSS_Q2nombre.AsString;

         FrmNuevoArtOC.ShowModal;

         FormAcOrden1.MemDbArt.Append;

         FormAcOrden1.MemDbArtId_articulo.AsInteger        := FormAcOrden1.qSS_Q2Id_articulo.AsInteger;
         FormAcOrden1.MemDbArtnombre.AsString              := FormAcOrden1.qSS_Q2nombre.AsString;
         FormAcOrden1.MemDbArtprecio.AsFloat               := FormAcOrden1.qSS_Q2precio.AsFloat;
         FormAcOrden1.MemDbArtcantidad.AsFloat             := CantidadCompra;
         FormAcOrden1.MemDbArtfecha_vencimiento.AsDateTime := StrToDate(FechaVencimiento);

         FormAcOrden1.qunidad.close;
         FormAcOrden1.qunidad.SQL.Text := 'SELECT  CU.ID_ARTICULO, UN.ABREV FROM  conversion_unid AS CU '
                                        + ' LEFT OUTER JOIN unidad AS UN ON (CU.ID_UNID_COMPRA = UN.ID_UNIDAD) '
                                        + ' WHERE CU.ID_ARTICULO = ' + FormAcOrden1.MemDbArtId_articulo.AsString;
         FormAcOrden1.qunidad.open;

         FormAcOrden1.MemDbArtUnidad.AsString := FormAcOrden1.qunidad.FieldByName('ABREV').AsString;

         FormAcOrden1.MemDbArt.Post;

         FormAcOrden1.marca.Text := 'M';

         FrmNuevoArtOC.Release;

         //end;

      end;

   end
   else
   if marca.Text = '3' then begin

      id_orden        := FormAcOrden.Ord.Text;
      id_articulo     := FormAcOrden.qSS_Q2Id_articulo.AsString;
      nombre_articulo := FormAcOrden.qSS_Q2nombre.AsString;
      costo           := FormAcOrden.Qss_Q2UltPrecio.AsFloat;
      u_compra        := FormAcOrden.Qss_Q2Unidad_Compra.AsString;

      s := 'select id_articulo from detalle_orden where id_orden = ' + id_orden + ' and id_articulo = ' + id_articulo;

      ModuloBD.qSS_Q1.close;
      ModuloBD.qSS_Q1.SQL.Clear;
      ModuloBD.qSS_Q1.SQL.Add(s);
      ModuloBD.qSS_Q1.open;

      if ModuloBD.qSS_Q1.FieldByName('id_articulo').AsString <> '' then begin

         ShowMessage('Este Artículo ya fue ingresado en la OC.' + chr(13) +
                     'Si lo desea, puede modificar la Cantidad o el Precio');
         Exit;

      end;

      resp := InputBox(nombre_articulo, 'Ingrese la Cantidad:', '');

      if   resp = ''
      then Exit;

      Val(resp, cantidad, Code);

      if (Code <> 0) and (resp <> '') or (cantidad < 0) then begin

         ShowMessage('Error de formato y/o Cantidad Mayor a Cero');
         Exit;

      end
      else begin

         s := 'insert into detalle_orden (id_orden, id_articulo, cantidad, precio) values ('
            + id_orden + ','
            + id_articulo + ','
            + Format('%12.2f', [cantidad]) + ','
            + Format('%12.2f', [costo]) + ')';

         ModuloBD.qSS_Q1.close;
         ModuloBD.qSS_Q1.SQL.Clear;
         ModuloBD.qSS_Q1.SQL.Add(s);
         ModuloBD.qSS_Q1.ExecSQL;

         FormAcOrden.marca.Text := 'M';

         FormAcOrden.qSS_Qart.close;
         FormAcOrden.qSS_Qart.Parameters[0].Value := FormOrdencompra.qSS_QCompraid_Orden.AsInteger;
         FormAcOrden.qSS_Qart.Parameters[1].Value := FormAcOrden.qSS_QselID_proveedor.AsInteger;
         FormAcOrden.qSS_Qart.open;

         FormAcOrden.qSS_Qmod.close;
         FormAcOrden.qSS_Qmod.Parameters[0].Value := FormOrdencompra.qSS_QCompraid_Orden.AsInteger;
         FormAcOrden.qSS_Qmod.open;

      end

   end
   else begin

     if Formcompraarticulo.qSS_Qartid_articulo.AsString < '0' then begin

        ShowMessage('No hay articulos para comprar!!!');
        Exit;

     end;

     Formcompraarticulo.SgIngredientes.Rows[Formcompraarticulo.SgIngredientes.Row].strings[0] := Formcompraarticulo.qSS_Qartid_articulo.AsString;
     Formcompraarticulo.SgIngredientes.Rows[Formcompraarticulo.SgIngredientes.Row].strings[1] := Formcompraarticulo.qSS_QartNombre.AsString;
     Formcompraarticulo.SgIngredientes.Rows[Formcompraarticulo.SgIngredientes.Row].strings[6] := Formcompraarticulo.qSS_QartCantidad.AsString;

     Formcompraarticulo.qSS_qlee.close;

     Formcompraarticulo.qSS_qlee.Parameters[0].Value := Formcompraarticulo.qSS_Qartid_articulo.AsInteger;

     Formcompraarticulo.qSS_qlee.open;
     Formcompraarticulo.SgIngredientes.Rows[Formcompraarticulo.SgIngredientes.Row].strings[3] := Formcompraarticulo.qSS_Qleenombre.AsString;
     Formcompraarticulo.Sw2 := True;

   end;

   modalresult := 1;

end;

procedure TFormArticulo1.BNuevoClick(Sender: TObject);
begin

  if formcotizacion.Visible = True then begin
  end
  else begin

     FrmMArticulos.chkActivos.Visible := False;
     FrmMArticulos.ShowModal;

     FrmMArticulos.Destroy;

     Application.CreateForm(TFrmMArticulos, FrmMArticulos);

     if marca.Text = '2' then begin

       FormAcOrden1.qSS_Q2.close;
       FormAcOrden1.qSS_Q2.open;
       FormArticulo1.DPro.DataSet := FormAcOrden1.qSS_Q2;

     end
     else
     if marca.Text = '3' then begin

       FormAcOrden.qSS_Q2.close;
       FormAcOrden.qSS_Q2.open;

       FormArticulo1.DPro.DataSet := FormAcOrden.qSS_Q2;

     end
     else begin

       Formcompraarticulo.qSS_Qart.close;
       Formcompraarticulo.qSS_Qart.open;
       FormArticulo1.DPro.DataSet := Formcompraarticulo.qSS_Qart;

     end;

     DBPro.Refresh;
     DBPro.Repaint;

     if (marca.Text <> '2') and (marca.Text <> '3') then begin

       Formcompraarticulo.qSS_Qartprov.close;
       Formcompraarticulo.qSS_Qartprov.open;

     end;

  end;

end;

procedure TFormArticulo1.FormActivate(Sender: TObject);
begin

   if marca.Text = '1' then begin

     Prod.Caption := formcotizacion.Nombre.Text;
     DPro.DataSet := formcotizacion.qSS_Qart;

   end
   else
   if marca.Text = '2' then begin

     Prod.Caption := FormAcOrden1.Provee.Text;
     DPro.DataSet := FormAcOrden1.qSS_Q2;

   end
   else
   if marca.Text = '3' then begin

     Prod.Caption := FormAcOrden.Provee.Text;
     DPro.DataSet := FormAcOrden.qSS_Q2;

   end
   else begin

     Prod.Caption := Formcompraarticulo.Nombre.Text;
     // BY HSB
     busqueda;

   end;

   FormArticulo1.DBPro.Columns.Items[2].FieldName := 'Precio';

end;

procedure TFormArticulo1.BSalirClick(Sender: TObject);
begin

   modalresult := 1;

   if   marca.Text = '1'
   then formcotizacion.SgIngredientes.Rows[formcotizacion.SgIngredientes.Row].Clear
   else
   if marca.Text = '' then begin

      Formcompraarticulo.Sw2 := False;
      Formcompraarticulo.SgIngredientes.Rows[Formcompraarticulo.SgIngredientes.Row].Clear;

   end;

end;

procedure TFormArticulo1.busqueda;
var
  sbusqueda: string;
begin

   if EPatron.Text <> '' then begin

      if   tbusqueda = 'NOM'
      then sbusqueda := 'and a.Nombre like ' + QuotedStr(EPatron.Text + '%')
      else
      if   tbusqueda = 'COD'
      then sbusqueda := 'and a.id_Articulo like ' + QuotedStr(EPatron.Text + '%');

      Formcompraarticulo.qSS_Qart.SQL.Text := 'select a.nombre,st.cantidad, a.descripcion, a.ultprecio, a.impuesto1, a.impuesto2, '
                                            + 'a.codigo_barra_ucompra, a.codigo_barra_uinventario, p.rut, p.dv, p.nombre as NOMPROVEEDOR, '
                                            + 'p.giro, p.direccion, p.comuna, p.ciudad, p.telefono_op1, p.telefono_op2, ap.id_tabla, '
                                            + 'ap.id_proveedor, ap.id_articulo, ap.precio '
                                            + 'from articulo a, proveedor p,artprov ap,stock_bodega st '
                                            + 'where p.id_proveedor= ' + Formcompraarticulo.Prov.Text
                                            + ' and a.ID_BODEGA=st.ID_BODEGA and a.id_Articulo=st.ID_ARTICULO '
                                            + 'and p.id_proveedor=ap.id_proveedor and ap.id_articulo=a.id_articulo and a.activo=1 '
                                            + sbusqueda + ' order by a.nombre asc';

   end
   else begin

      Formcompraarticulo.qSS_Qart.SQL.Text := 'select a.nombre,st.cantidad, a.descripcion, a.ultprecio, a.impuesto1, a.impuesto2, '
                                            + 'a.codigo_barra_ucompra, a.codigo_barra_uinventario, p.rut, p.dv, p.nombre as NOMPROVEEDOR, '
                                            + 'p.giro, p.direccion, p.comuna, p.ciudad, p.telefono_op1, p.telefono_op2, ap.id_tabla, '
                                            + 'ap.id_proveedor, ap.id_articulo, ap.precio '
                                            + 'from articulo a, proveedor p,artprov ap,stock_bodega st '
                                            + 'where p.id_proveedor=' + Formcompraarticulo.Prov.Text
                                            + ' and a.ID_BODEGA=st.ID_BODEGA and a.id_Articulo=st.ID_ARTICULO and p.id_proveedor=ap.id_proveedor '
                                            + 'and ap.id_articulo=a.id_articulo and a.activo=1 '
                                            + 'order by a.nombre asc';

   end;

   Formcompraarticulo.qSS_Qart.open;

   DPro.DataSet := Formcompraarticulo.qSS_Qart;

end;

procedure TFormArticulo1.Button1Click(Sender: TObject);
begin
  Application.HelpJump('proveedores');
end;

procedure TFormArticulo1.EPatronChange(Sender: TObject);
begin

   if FrmNFacturaSG.Visible then begin

     ModuloBD.qSS_QArt2.filtered := True;
     ModuloBD.qSS_QArt2.filter := 'Nombre like ''' + EPatron.Text + '*' + '''';

   end
   else
   if Formcompraarticulo.Visible then begin

     Formcompraarticulo.qSS_Qart.close;
     busqueda;

   end
   else
   if marca.Text = '2' then begin

      if FormAcOrden1.Visible then begin

         ModuloBD.qSS_Q2.filtered := True;
         ModuloBD.qSS_Q2.filter := 'Nombre like ''' + uppercase(EPatron.Text) + '*' + '''';

      end

   end
   else
   if FormAcOrden.Visible then begin

      ModuloBD.qSS_Q2.filtered := True;
      ModuloBD.qSS_Q2.filter := 'Nombre like ''' + uppercase(EPatron.Text) + '*' + '''';

   end;

end;

procedure TFormArticulo1.EPatronExit(Sender: TObject);
begin

   if FrmNFacturaSG.Visible then begin

     if EPatron.Text <> '' then begin

       ModuloBD.qSS_QArt2.filtered := True;
       ModuloBD.qSS_QArt2.filter := 'Nombre like ''' + EPatron.Text + '*' + '''';

     end
     else ModuloBD.qSS_QArt2.filtered := False;

   end
   else if Formcompraarticulo.Visible then
   begin

     // BY HSB
     busqueda;

   end

end;

procedure TFormArticulo1.EPatronKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
    DBPro.SetFocus;
end;

procedure TFormArticulo1.RadioButton2Click(Sender: TObject);
begin
  if FrmNFacturaSG.Visible then
  begin
    ModuloBD.qSS_QArt2.SQL.Clear;
    ModuloBD.qSS_QArt2.SQL.Add
      ('Select * from articulo a, proveedor p,artprov Ap where and p.id_proveedor=ap.id_proveedor'
      + ' and ap.id_articulo=a.id_articulo and p.id_proveedor=' +
      FrmNFacturaSG.CodProv.Text);
    ModuloBD.qSS_QArt2.open;
  end
  else if Formcompraarticulo.Visible then
  begin
    ModuloBD.qSS_Qart.SQL.Clear;
    ModuloBD.qSS_Qart.SQL.Add
      ('select id_articulo, nombre, descripcion,precio,impuesto1,impuesto2 from articulo order by nombre');
    ModuloBD.qSS_Qart.open;
  end;
end;

procedure TFormArticulo1.RadioButton1Click(Sender: TObject);
begin
  if FrmNFacturaSG.Visible then
  begin
    ModuloBD.qSS_QArt2.SQL.Clear;
    ModuloBD.qSS_QArt2.SQL.Add
      ('select id_articulo, nombre, descripcion,precio,impuesto1, impuesto2 from articulo order by id_articulo');
    ModuloBD.qSS_QArt2.open;
  end
  else if Formcompraarticulo.Visible then
  begin
    ModuloBD.qSS_Qart.SQL.Clear;
    ModuloBD.qSS_Qart.SQL.Add
      ('select id_articulo, nombre, descripcion,precio,impuesto1, impuesto2 from articulo order by id_articulo');
    ModuloBD.qSS_Qart.open;
  end;
end;

procedure TFormArticulo1.FormShow(Sender: TObject);
begin
  _FormArticulo1 := True;
end;

procedure TFormArticulo1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  _FormArticulo1 := False;
end;

end.

