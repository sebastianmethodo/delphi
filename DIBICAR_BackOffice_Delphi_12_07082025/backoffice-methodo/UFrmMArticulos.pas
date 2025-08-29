unit UFrmMArticulos;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UFrmMtpl, Menus, Grids, StdCtrls, Buttons, ExtCtrls, Db, shared,
  DBGrids, Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, cxButtons;

type
  TFrmMArticulos = class(TFrmMtpl)
    sgrid: TDBGrid;
    DataSource1: TDataSource;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    Ayuda1: TMenuItem;
    chkActivos: TCheckBox;
    chkElaborados: TCheckBox;
    Txt_Estado: TEdit;
    qSS_QARt: TADOQuery;
    qSS_QARtid_articulo: TAutoIncField;
    qSS_QARtnombre: TWideStringField;
    qSS_QARtdescripcion: TWideStringField;
    qSS_QARtprecio: TBCDField;
    qSS_QARtImpuesto1: TFloatField;
    qSS_QARtImpuesto2: TFloatField;
    qSS_QARtultprecio: TFloatField;
    qSS_QARtactivo: TIntegerField;
    qSS_QARtElaborado: TStringField;
    qSS_QARtflete: TBCDField;
    qSS_QARtdias_vencimiento: TIntegerField;
    qSS_QARtesactivo: TStringField;
    procedure NuevoClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure sgridDblClick(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
    procedure sgridKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure EPatronExit(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure EPatronChange(Sender: TObject);
    procedure EPatronKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Ayuda1Click(Sender: TObject);
    procedure chkActivosClick(Sender: TObject);
    procedure chkElaboradosClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public

    { Public declarations }
  end;

var
  FrmMArticulos: TFrmMArticulos;
  Habilita: Boolean;
  searchhwere: string;

implementation

uses UFrmIngArt, DmBD, UFrmEArticulos, UFrmSubRecetas, UReceta,
  UFrmERecetas, UFrmESubRecetas, UFrmNFacturaSG, UFormArticulo1,
  UFormcompraarticulo, UFormCotizacion, UFormAGProductos, UFrmMProv,
  UFormActualizaProv, UFrmNBoletaCompra, UFormPro, UFormEProv,
  UFrmConsumodirecto,
  UFrmNotaAjuste, UGuias, UfrmNuevaGuia, Main, UFormAcOrden1, UFormAcOrden,
  ufrmutilitarios, DecGral, UFrmDetFacturaExenta, URecetaNotasPedido;

{$R *.DFM}

procedure ValidaConexion;
begin

  Habilita := True;

end;

procedure TFrmMArticulos.NuevoClick(Sender: TObject);
begin

   Habilita := True;

   ValidaConexion;

   if   Habilita = False
   then Exit;

   Application.Createform(TFrmArticulos, FrmArticulos);

   Txt_Estado.Text := 'Nuevo';

   // 12/09/2023
   if VALIDA_SINICIAL then begin

      FrmArticulos.sinicial.Text := '0';
      FrmArticulos.sinicial.Enabled := True;

   end
   else FrmArticulos.sinicial.Enabled := False;

   FrmMArticulos.hide;

   FrmArticulos.showmodal;

   FrmMArticulos.show;

   qSS_QARt.filtered := False;

end;

procedure TFrmMArticulos.FormActivate(Sender: TObject);
begin
  if EPatron.Text = '' then
    searchhwere := ''
  else
    searchhwere := EPatron.Text;

  chkActivosClick(Sender);

  FrmMArticulos.sgrid.Refresh;
  FrmMArticulos.sgrid.setfocus;
  FrmMArticulos.qSS_QARt.Close;
  FrmMArticulos.qSS_QARt.Open;
end;

procedure TFrmMArticulos.BorrarClick(Sender: TObject);
var
  id_receta, id_subreceta: string;
  s: string;
begin
  Habilita := True;
  ValidaConexion;

  if Habilita = False then
    Exit;

  if qSS_QARt.recordcount = 0 then
  begin
    Application.MessageBox('¡Primero debe seleccionar el artículo!', 'Error',
      MB_OK + MB_ICONEXCLAMATION);
    Exit;
  end;

  with ModuloBD.qSS do
  begin
    SQL.Clear;
    SQL.Add('Select * from detalle_factura where id_articulo =' +
      FrmMArticulos.sgrid.fields[0].asString);
    Open;
    if recordcount > 0 then
    begin
      ShowMessage('Articulo presente en Facturas');
      Exit
    end;
    Close;

    SQL.Clear;
    SQL.Add('Select * from detalle_orden where id_articulo =' +
      FrmMArticulos.sgrid.fields[0].asString);
    Open;
    if recordcount > 0 then
    begin
      ShowMessage('Articulo presente en Ordenes');
      Exit
    end;
    Close;
    SQL.Clear;
    SQL.Add('Select * from detalle_transferencia where id_articulo =' +
      FrmMArticulos.sgrid.fields[0].asString);
    Open;
    if recordcount > 0 then
    begin
      ShowMessage('Articulo presente en Transferecias');
      Exit
    end;
    Close;
    SQL.Clear;
    SQL.Add('Select * from det_transferhist where id_articulo =' +
      FrmMArticulos.sgrid.fields[0].asString);
    Open;
    if recordcount > 0 then
    begin
      ShowMessage('Articulo presente en Transferecias');
      Exit
    end;
    Close;

    SQL.Clear;
    SQL.Add('Select * from detalle_cotizacion where id_articulo =' +
      FrmMArticulos.sgrid.fields[0].asString);
    Open;
    if recordcount > 0 then
    begin
      ShowMessage('Articulo presente en Cotizaciones');
      Exit
    end;
    Close;

    SQL.Clear;
    SQL.Add('Select * from detalle_facturahist where id_articulo =' +
      FrmMArticulos.sgrid.fields[0].asString);
    Open;
    if recordcount > 0 then
    begin
      ShowMessage('Articulo presente en Facturas Históricas');
      Exit
    end;
    Close;
    SQL.Clear;
    SQL.Add('Select * from detalle_ordenhist where id_articulo =' +
      FrmMArticulos.sgrid.fields[0].asString);
    Open;
    if recordcount > 0 then
    begin
      ShowMessage('Articulo presente en Ordenes Históricas');
      Exit
    end;
    Close;
    SQL.Clear;
    SQL.Add('Select * from receta_ingrediente where id_articulo =' +
      FrmMArticulos.sgrid.fields[0].asString);
    Open;
    if recordcount > 0 then
    begin
      ShowMessage('Articulo presente en Recetas');
      // exit
    end;
    Close;
    SQL.Clear;
    SQL.Add('Select * from Subreceta_ingrediente where id_articulo =' +
      FrmMArticulos.sgrid.fields[0].asString);
    Open;
    if recordcount > 0 then
    begin
      ShowMessage('Articulo presente en Sub Recetas');
      // exit
    end;
    Close;
  end;

  if MessageDlg
    ('Las recetas que incluyan este artículo se modificarán.  Desea Continuar?',
    mtWarning, [mbYes, mbNo], 0) = mrYes then
  begin
    with ModuloBD.qSS do
    begin
      SQL.Clear;
      SQL.Add('delete from articulo where id_articulo=''' +
        FrmMArticulos.sgrid.fields[0].asString + '''');
      execsql;

      SQL.Clear;
      SQL.Add('delete from conversion_unid where id_articulo=''' +
        FrmMArticulos.sgrid.fields[0].asString + '''');
      execsql;

      SQL.Clear;
      SQL.Add('delete from stock_bodega where id_articulo=''' +
        FrmMArticulos.sgrid.fields[0].asString + '''');
      execsql;

      SQL.Clear;
      SQL.Add('delete from Cingreso_bodega where id_articulo=''' +
        FrmMArticulos.sgrid.fields[0].asString + '''');
      execsql;
    end;

    // Procesamos Recetas y Subrecetas
    s := 'select id_receta from receta_ingrediente where id_articulo=' +
      FrmMArticulos.sgrid.fields[0].asString;
    PQueryADO(ModuloBD.qSS_qDelArt1, s, 'o', '');
    while not ModuloBD.qSS_qDelArt1.Eof do
    begin
      id_receta := ModuloBD.qSS_qDelArt1.FieldByName('id_receta').asString;
      s := 'delete from receta_ingrediente where id_articulo=' +
        FrmMArticulos.sgrid.fields[0].asString + ' and id_receta=' + id_receta;
      PQueryADO(ModuloBD.qSS_qDelArt2, s, 'e', '');

      s := 'select count(id_receta) as cuantos from receta_ingrediente where id_receta='
        + id_receta;
      PQueryADO(ModuloBD.qSS_qDelArt2, s, 'o', '');
      if ModuloBD.qSS_qDelArt2.FieldByName('cuantos').AsInteger = 0 then
      begin // Elimino la receta
        s := 'delete from receta where id_receta=' + id_receta;
        PQueryADO(ModuloBD.qSS_qDelArt2, s, 'e', '');
      end
      else
      begin // Actualizo Costos
        ActualizarCostoReceta(id_receta);
        s := 'update receta set costo_inicial = costoporcion, subida_cloud=0 where id_receta = '
          + id_receta;
        PQueryADO(ModuloBD.qSS_qDelArt2, s, 'e', 'Actualizando COSTO-RECETA');
      end;

      ModuloBD.qSS_qDelArt1.Next;
    end;

    s := 'select id_subreceta from subreceta_ingrediente where id_articulo=' +
      FrmMArticulos.sgrid.fields[0].asString;
    PQueryADO(ModuloBD.qSS_qDelArt1, s, 'o', '');
    while not ModuloBD.qSS_qDelArt1.Eof do
    begin
      id_subreceta := ModuloBD.qSS_qDelArt1.FieldByName('id_subreceta')
        .asString;
      s := 'delete from subreceta_ingrediente where id_articulo=' +
        FrmMArticulos.sgrid.fields[0].asString + ' and id_subreceta=' +
        id_subreceta;
      PQueryADO(ModuloBD.qSS_qDelArt2, s, 'e', '');

      s := 'select count(id_subreceta) as cuantos from subreceta_ingrediente where id_subreceta='
        + id_subreceta;
      PQueryADO(ModuloBD.qSS_qDelArt2, s, 'o', '');
      if ModuloBD.qSS_qDelArt2.FieldByName('cuantos').AsInteger = 0 then
      begin
        s := 'delete from subreceta where id_subreceta=' + id_subreceta;
        PQueryADO(ModuloBD.qSS_qDelArt2, s, 'e', '');

        s := 'select id_receta from receta_ingrediente where id_subreceta=' +
          id_subreceta;
        PQueryADO(ModuloBD.qSS_qDelArt2, s, 'o', '');
        while not ModuloBD.qSS_qDelArt2.Eof do
        begin
          id_receta := ModuloBD.qSS_qDelArt2.FieldByName('id_receta').asString;
          s := 'delete from receta_ingrediente where id_subreceta=' +
            id_subreceta + ' and id_receta=' + id_receta;
          PQueryADO(ModuloBD.qSS_qDelArt3, s, 'e', '');

          s := 'select count(id_receta) as cuantos from receta_ingrediente where id_receta='
            + id_receta;
          PQueryADO(ModuloBD.qSS_qDelArt3, s, 'o', '');
          if ModuloBD.qSS_qDelArt3.FieldByName('cuantos').AsInteger = 0 then
          begin // Elimino la receta
            s := 'delete from receta where id_receta=' + id_receta;
            PQueryADO(ModuloBD.qSS_qDelArt3, s, 'e', '');
          end
          else
          begin // Actualizo Costos
            ActualizarCostoReceta(id_receta);
            s := 'update receta set costo_inicial = costoporcion, subida_cloud=0 where id_receta = '
              + id_receta;
            PQueryADO(ModuloBD.qSS_qDelArt3, s, 'e',
              'Actualizando COSTO-RECETA');
          end;

          ModuloBD.qSS_qDelArt2.Next;
        end;
      end
      else
      begin
      end;

      ModuloBD.qSS_qDelArt1.Next;
    end;
  end;

  FrmMArticulos.FormActivate(Sender);
  qSS_QARt.filtered := False;

end;

procedure TFrmMArticulos.sgridDblClick(Sender: TObject);
var
   s, elprecio, abrev, id_proveedor : string;
   invxcompra, Impues2, PrecioCompraBoleta : real;
   i, FilaActual, Cont, j : integer;
begin

   Habilita := True;
   ValidaConexion;

   if   Habilita = False
   then Exit;

   if qSS_QARt.recordcount = 0 then begin

      Application.MessageBox('¡Primero debe seleccionar el artículo!', 'Error', MB_OK + MB_ICONEXCLAMATION);
      Exit;

   end;

   Application.Createform(TFrmEArticulos, FrmEArticulos);

   // BY HSB
   if TienePrivilegio(Operador, 271) then begin

      FrmEArticulos.GroupBox1.Enabled := True;
      FrmEArticulos.GroupBox2.Enabled := True;
      FrmEArticulos.GroupBox3.Enabled := True;
      FrmEArticulos.GroupBox4.Enabled := True;
      FrmEArticulos.GroupBox6.Enabled := True;
      FrmEArticulos.GroupBox9.Enabled := True;
      FrmEArticulos.GroupBox10.Enabled := True;

   end
   else begin

      FrmEArticulos.GroupBox1.Enabled := False;
      FrmEArticulos.GroupBox2.Enabled := False;
      FrmEArticulos.GroupBox3.Enabled := False;
      FrmEArticulos.GroupBox4.Enabled := False;
      FrmEArticulos.GroupBox6.Enabled := False;
      FrmEArticulos.GroupBox9.Enabled := False;
      FrmEArticulos.GroupBox10.Enabled := False;

   end;


   FrmEArticulos.sinicial.Enabled:=true;
   FrmEArticulos.sinicial.ReadOnly:=false;

   Txt_Estado.Text := 'Edicion';

   if _FormArticulo1 then begin

      with FormArticulo1 do begin

         id_proveedor := FormcompraArticulo.Prov.Text;

         if marca.Text = '2' then
           id_proveedor := FormAcOrden1.codigo.Text;

         if marca.Text = '3' then
           id_proveedor := FormAcOrden.codigo.Text;

         s := 'select id_articulo from artprov where id_articulo = ' + qSS_QARtid_articulo.asString + ' and id_proveedor = ' + id_proveedor;

         ModuloBD.qSS_QInserta.Close;
         ModuloBD.qSS_QInserta.SQL.Clear;
         ModuloBD.qSS_QInserta.SQL.Add(s);
         ModuloBD.qSS_QInserta.Open;

         if   ModuloBD.qSS_QInserta.FieldByName('id_articulo').asString <> ''
         then ShowMessage('Este artículo ya se encuentra asociado al proveedor')
         else begin

           ModuloBD.qSS_QInserta.SQL.Clear;
           ModuloBD.qSS_QInserta.SQL.Add('insert into artprov(id_articulo,id_proveedor,precio)' + 'values(' +
             qSS_QARtid_articulo.asString + ',' + id_proveedor + ',' +
             FormatFloat('0.00', qSS_QARtultprecio.AsFloat) + ')');
           ModuloBD.qSS_QInserta.SQL.Text;
           ModuloBD.qSS_QInserta.execsql;

         end;

      end;

      FrmMArticulos.Close;

   end
   else
   if (_FrmnFacturaSG) or (_FrmnBoletaCompra) or (_FrmFacturaExenta) then begin

      // BY HSB
      if qSS_QARtactivo.AsInteger = 0 then begin

        ShowMessage('No se pueden agregar articulos inactivos!.');
        Exit;

      end;

      if (_FrmnFacturaSG) then begin

         chkActivos.Visible := False;

         FrmnFacturaSG.SgIngredientes.Rows[FrmnFacturaSG.SgIngredientes.Row].strings[0] := qSS_QARtid_articulo.asString;
         FrmnFacturaSG.SgIngredientes.Rows[FrmnFacturaSG.SgIngredientes.Row].strings[1] := qSS_QARtnombre.asString;
         FrmnFacturaSG.SgIngredientes.Rows[FrmnFacturaSG.SgIngredientes.Row].strings[11] := qSS_QARtflete.asString;
         {
         FormatSettings.ShortDateFormat := 'DD-MM-YYYY';
         FrmnFacturaSG.SgIngredientes.Rows[FrmnFacturaSG.SgIngredientes.Row].strings[14] := DateToStr(Date() + qSS_QARtdias_vencimiento.AsInteger);
         }
         FrmnFacturaSG.SgIngredientes.Rows[FrmnFacturaSG.SgIngredientes.Row].strings[14] := '';

         if CAMBIA_PRECIO then begin

            FrmnFacturaSG.SgIngredientes.Rows[FrmnFacturaSG.SgIngredientes.Row].strings[3] := FormatFloat('0.00', qSS_QARtultprecio.AsFloat);
            FrmnFacturaSG.Precio := qSS_QARtultprecio.AsFloat;

         end
         else begin

            s := 'select max(id_orden) as ultima_orden from orden where id_proveedor = ' + FrmnFacturaSG.CodProv.Text;
            PQueryADO(ModuloBD.qSS, s, 'o', 'buscando ultima OC');

            if Not ModuloBD.qSS.Eof then begin

               s := 'select precio from detalle_orden where id_orden = ' +
                 ModuloBD.qSS.FieldByName('ultima_orden').asString +
                 ' and id_articulo = ' + qSS_QARtid_articulo.asString;
               PQueryADO(ModuloBD.qSS, s, 'o', 'buscando ultima precio');

               if Not ModuloBD.qSS.Eof then begin

                  FrmnFacturaSG.SgIngredientes.Rows[FrmnFacturaSG.SgIngredientes.Row].strings[3] := ModuloBD.qSS.FieldByName('precio').asString;
                  FrmnFacturaSG.Precio := ModuloBD.qSS.FieldByName('precio').AsFloat;

               end
               else begin

                  FrmnFacturaSG.SgIngredientes.Rows[FrmnFacturaSG.SgIngredientes.Row].strings[3] := qSS_QARtultprecio.asString;
                  FrmnFacturaSG.Precio := qSS_QARtultprecio.AsFloat;

               end;

            end
            else begin

               FrmnFacturaSG.SgIngredientes.Rows[FrmnFacturaSG.SgIngredientes.Row].strings[3] := qSS_QARtultprecio.asString;
               FrmnFacturaSG.Precio := qSS_QARtultprecio.AsFloat;

            end;

         end;

         FrmnFacturaSG.Sw := True;

         FrmnFacturaSG.qlee.Close;
         FrmnFacturaSG.qlee.Parameters[0].Value := qSS_QARtid_articulo.AsInteger;
         FrmnFacturaSG.qlee.Open;

         FrmnFacturaSG.SgIngredientes.Rows[FrmnFacturaSG.SgIngredientes.Row].strings[4] := FrmnFacturaSG.QleeAbrev.asString;

         FrmnFacturaSG.QARt.Close;
         FrmnFacturaSG.QARt.Open;

         FrmnFacturaSG.Imp1 := qSS_QARtImpuesto1.AsFloat;
         FrmnFacturaSG.Imp2 := qSS_QARtImpuesto2.AsFloat;

         FrmnFacturaSG.SgIngredientes.Col := 1;

         FrmMArticulos.Close;

      end;

      if (_FrmnBoletaCompra) then begin

         chkActivos.Visible := False;

         FrmNBoletaCompra.SgIngredientes.Rows[FrmNBoletaCompra.SgIngredientes.Row].strings[0]  := qSS_QARtid_articulo.asString;
         FrmNBoletaCompra.SgIngredientes.Rows[FrmNBoletaCompra.SgIngredientes.Row].strings[1]  := qSS_QARtnombre.asString;
         FrmNBoletaCompra.SgIngredientes.Rows[FrmNBoletaCompra.SgIngredientes.Row].strings[11] := '0';
         {
         FormatSettings.ShortDateFormat := 'DD-MM-YYYY';
         FrmNBoletaCompra.SgIngredientes.Rows[FrmNBoletaCompra.SgIngredientes.Row].strings[14] := DateToStr(Date() + qSS_QARtdias_vencimiento.AsInteger);
         }
         FrmNBoletaCompra.SgIngredientes.Rows[FrmNBoletaCompra.SgIngredientes.Row].strings[14] := '';

         if CAMBIA_PRECIO then begin

            // aqui debo multiplicar por el IVA el ultimo precio de compra, ya que esta en neto. 28/07/2025

            PrecioCompraBoleta := qSS_QARtultprecio.AsFloat * 1.19;

            FrmNBoletaCompra.SgIngredientes.Rows[FrmNBoletaCompra.SgIngredientes.Row].strings[3] := FormatFloat('0.00', PrecioCompraBoleta);

            FrmNBoletaCompra.Precio := PrecioCompraBoleta;

         end
         else begin

            PrecioCompraBoleta := qSS_QARtultprecio.AsFloat * 1.19;

            FrmNBoletaCompra.SgIngredientes.Rows[FrmNBoletaCompra.SgIngredientes.Row].strings[3] := FormatFloat('0.00', PrecioCompraBoleta);

            FrmNBoletaCompra.Precio := PrecioCompraBoleta;

         end;

         FrmNBoletaCompra.Sw := True;

         FrmNBoletaCompra.qlee.Close;
         FrmNBoletaCompra.qlee.Parameters[0].Value := qSS_QARtid_articulo.AsInteger;
         FrmNBoletaCompra.qlee.Open;

         FrmNBoletaCompra.SgIngredientes.Rows[FrmNBoletaCompra.SgIngredientes.Row].strings[4] := FrmNBoletaCompra.QleeAbrev.asString;

         FrmNBoletaCompra.QARt.Close;
         FrmNBoletaCompra.QARt.Open;

         FrmNBoletaCompra.Imp1 := qSS_QARtImpuesto1.AsFloat;
         FrmNBoletaCompra.Imp2 := 0;

         FrmNBoletaCompra.SgIngredientes.Col := 1;

         FrmMArticulos.Close;

      end;

      if _FrmFacturaExenta then begin

         FrmDetFacturaExenta.SgIngredientes.Rows[FrmDetFacturaExenta.SgIngredientes.Row].strings[0] := qSS_QARtid_articulo.asString;
         FrmDetFacturaExenta.SgIngredientes.Rows[FrmDetFacturaExenta.SgIngredientes.Row].strings[1] := qSS_QARtnombre.asString;

         FrmMArticulos.Close;

      end;

   end
   else
   if (_FrmSubRecetas) then begin

      // BY HSB
      if qSS_QARtactivo.AsInteger = 0 then begin

         ShowMessage('No se pueden agregar articulos inactivos!.');
         Exit;

      end;

      chkActivos.Visible := False;

      with FrmSubRecetas do begin

         FrmSubRecetas.SgIngredientes.Cells[0, FrmSubRecetas.SgIngredientes.Row] := sgrid.fields[0].asString;
         FrmSubRecetas.SgIngredientes.Cells[1, FrmSubRecetas.SgIngredientes.Row] := sgrid.fields[1].asString;

         ModuloBD.qSS_QueryArt.SQL.Clear;
         s := 'select c.id_unid_receta from conversion_unid c, articulo a where a.Id_articulo=c.Id_articulo and a.id_articulo=' + sgrid.fields[0].asString;
         PQueryADO(ModuloBD.qSS, s, 'o', '');

         s := 'select u.Abrev from Unidad u where u.Id_unidad=' + ModuloBD.qSS.FieldByName('id_unid_receta').asString;
         ModuloBD.qSS_QueryArt.SQL.Add(s);

         ModuloBD.qSS_QueryArt.Open;
         unidad.Clear;

         while not ModuloBD.qSS_QueryArt.Eof do
         begin

           unidad.items.Add(ModuloBD.qSS_QueryArt.FieldByName('Abrev').asString);
           unidad.Text := ModuloBD.qSS_QueryArt.FieldByName('Abrev').asString;
           SgIngredientes.Rows[SgIngredientes.Row].strings[3] := ModuloBD.qSS_QueryArt.FieldByName('Abrev').asString;

           ModuloBD.qSS_QueryArt.Next;

         end;

      end;

      FrmMArticulos.Close;

   end
   else
   if (_FrmESubRecetas) then begin

      // BY HSB
      if qSS_QARtactivo.AsInteger = 0 then begin

        ShowMessage('No se pueden agregar articulos inactivos!.');
        Exit;

      end;

      chkActivos.Visible := False;

      with FrmESubRecetas do
      begin

         SgIngredientes.Rows[SgIngredientes.Row].strings[0] := sgrid.fields[0].asString;
         SgIngredientes.Rows[SgIngredientes.Row].strings[1] := sgrid.fields[1].asString;

         ModuloBD.qSS_QueryArt.SQL.Clear;
         s := ' select c.id_unid_receta from conversion_unid c, articulo a where a.Id_articulo=c.Id_articulo and a.id_articulo=' + sgrid.fields[0].asString;
         PQueryADO(ModuloBD.qSS, s, 'o', '');

         s := 'select u.Abrev from Unidad u where u.Id_unidad=' + ModuloBD.qSS.FieldByName('id_unid_receta').asString;
         ModuloBD.qSS_QueryArt.SQL.Add(s);

         ModuloBD.qSS_QueryArt.Open;

         unidad.Clear;

         while not ModuloBD.qSS_QueryArt.Eof do
         begin

            unidad.items.Add(ModuloBD.qSS_QueryArt.FieldByName('Abrev').asString);
            unidad.Text := ModuloBD.qSS_QueryArt.FieldByName('Abrev').asString;
            SgIngredientes.Rows[SgIngredientes.Row].strings[3] := ModuloBD.qSS_QueryArt.FieldByName('Abrev').asString;
            ModuloBD.qSS_QueryArt.Next;

         end;

      end;

      FrmMArticulos.Close;

   end
   else
   if (_FrmRecetas) then begin

      // BY HSB
      if qSS_QARtactivo.AsInteger = 0 then begin

        ShowMessage('No se pueden agregar articulos inactivos!.');
        Exit;

      end;

      chkActivos.Visible := False;

      with FrmRecetas do
      begin

         FrmRecetas.SgIngredientes.Rows[FrmRecetas.SgIngredientes.Row].strings[1] := sgrid.fields[0].asString;
         FrmRecetas.SgIngredientes.Rows[FrmRecetas.SgIngredientes.Row].strings[2] := sgrid.fields[1].asString;

         /// VALIDO EL INGRESO POR NOMBRE
         FilaActual := FrmRecetas.SgIngredientes.Row;
         Cont := 0;

         for j := 1 to SgIngredientes.RowCount - 1 do

         if   (Trim(FrmRecetas.SgIngredientes.Rows[FilaActual].strings[1]) = Trim(FrmRecetas.SgIngredientes.Rows[j].strings[1]))
         and  (Uppercase(FrmRecetas.SgIngredientes.Rows[j].strings[0]) = 'I')
         then Cont := Cont + 1;

         if Cont > 1 then begin

            ShowMessage('Este Artículo ya fue ingresado en la receta');
            FrmRecetas.SgIngredientes.Rows[FilaActual].strings[1] := '';
            FrmRecetas.SgIngredientes.Rows[FilaActual].strings[2] := '';
            FrmRecetas.Button1.Click;
            Exit;

         end;

         if (FrmRecetas.SgIngredientes.Rows[SgIngredientes.Row].strings[0] = 'I') then begin

            ModuloBD.qSS_QueryArt.SQL.Clear;
            s := 'select c.id_unid_receta from conversion_unid c, articulo a where a.Id_articulo=c.Id_articulo '
               + 'and a.id_articulo=' + sgrid.fields[0].asString;
            PQueryADO(ModuloBD.qSS, s, 'o', '');

            s := 'select u.Abrev from Unidad u where u.Id_unidad=' + ModuloBD.qSS.FieldByName('id_unid_receta').asString;
            ModuloBD.qSS_QueryArt.SQL.Add(s);

            ModuloBD.qSS_QueryArt.Open;
            unidad.Clear;

            while not ModuloBD.qSS_QueryArt.Eof do
            begin

               unidad.items.Add(ModuloBD.qSS_QueryArt.FieldByName('Abrev').asString);
               unidad.Text := ModuloBD.qSS_QueryArt.FieldByName('Abrev').asString;
               FrmRecetas.SgIngredientes.Rows[FrmRecetas.SgIngredientes.Row].strings[4] := ModuloBD.qSS_QueryArt.FieldByName('Abrev').asString;

               ModuloBD.qSS_QueryArt.Next;

            end;

            FrmRecetas.SgIngredientes.Col := 3;
            FrmRecetas.SgIngredientes.setfocus;

         end;

         if (FrmRecetas.SgIngredientes.Rows[FrmRecetas.SgIngredientes.Row].strings[0] = 'R') then begin

            ModuloBD.qSS_QueryArt.SQL.Clear;

            s := 'select UnidProd from SubReceta where id_subreceta= ' + sgrid.fields[0].asString;

            PQueryADO(ModuloBD.qSS, s, 'o', '');

            s := 'select u.Abrev from Unidad u where u.Id_unidad=' + ModuloBD.qSS.FieldByName('unidprod').asString;

            ModuloBD.qSS_QueryArt.SQL.Add(s);

            ModuloBD.qSS_QueryArt.Open;
            unidad.Clear;

            while not ModuloBD.qSS_QueryArt.Eof do
            begin

               unidad.items.Add(ModuloBD.qSS_QueryArt.FieldByName('Abrev').asString);
               unidad.Text := ModuloBD.qSS_QueryArt.FieldByName('Abrev').asString;
               FrmRecetas.SgIngredientes.Rows[FrmRecetas.SgIngredientes.Row].strings[4] := ModuloBD.qSS_QueryArt.FieldByName('Abrev').asString;

               ModuloBD.qSS_QueryArt.Next;

            end;

         end;

      end;

      FrmRecetas.SwOk := True;
      FrmMArticulos.Close;


      // Recetas por Nota Pedido 11/01/2023

      if _FrmRecetaNP then begin

         if qSS_QARtactivo.AsInteger = 0 then begin

            ShowMessage('No se pueden agregar articulos inactivos!.');
            Exit;

         end;

         chkActivos.Visible := False;

         with FrmRecetasNotasPedido do
         begin

            SgIngredientes.Rows[FrmRecetasNotasPedido.SgIngredientes.Row].strings[1] := sgrid.fields[0].asString;
            SgIngredientes.Rows[FrmRecetasNotasPedido.SgIngredientes.Row].strings[2] := sgrid.fields[1].asString;

            FilaActual := FrmRecetasNotasPedido.SgIngredientes.Row;
            Cont := 0;

            for j := 1 to SgIngredientes.RowCount - 1 do

            if (Trim(FrmRecetasNotasPedido.SgIngredientes.Rows[FilaActual].strings[1]) =
               Trim(FrmRecetasNotasPedido.SgIngredientes.Rows[j].strings[1])) and
               (Uppercase(FrmRecetasNotasPedido.SgIngredientes.Rows[j].strings[0]) = 'I')
            then Cont := Cont + 1;

            if Cont > 1 then begin

               ShowMessage('Este Artículo ya fue ingresado en la receta');
               FrmRecetasNotasPedido.SgIngredientes.Rows[FilaActual].strings[1] := '';
               FrmRecetasNotasPedido.SgIngredientes.Rows[FilaActual].strings[2] := '';

               Exit;

            end;

            if (FrmRecetasNotasPedido.SgIngredientes.Rows[SgIngredientes.Row].strings[0] = 'I') then begin

               ModuloBD.qSS_QueryArt.SQL.Clear;

               s := 'select c.id_unid_receta from conversion_unid c, articulo a '
                   +'where a.Id_articulo=c.Id_articulo '
                   +' and a.id_articulo='+sgrid.fields[0].asString;
               PQueryADO(ModuloBD.qSS, s, 'o', 'Edición Artículo:seleccionando max secuencia');

               s := 'select u.Abrev from Unidad u where u.Id_unidad=' + ModuloBD.qSS.FieldByName('id_unid_receta').asString;

               ModuloBD.qSS_QueryArt.SQL.Add(s);
               ModuloBD.qSS_QueryArt.Open;

               unidad.Clear;

               while not ModuloBD.qSS_QueryArt.Eof do
               begin

                  unidad.items.Add(ModuloBD.qSS_QueryArt.FieldByName('Abrev').asString);
                  unidad.Text := ModuloBD.qSS_QueryArt.FieldByName('Abrev').asString;

                  FrmRecetasNotasPedido.SgIngredientes.Rows[FrmRecetas.SgIngredientes.Row].strings[4] := ModuloBD.qSS_QueryArt.FieldByName('Abrev').asString;
                  ModuloBD.qSS_QueryArt.Next;

               end;

               FrmRecetasNotasPedido.SgIngredientes.Col := 3;
               FrmRecetasNotasPedido.SgIngredientes.setfocus;

            end;

            if (FrmRecetasNotasPedido.SgIngredientes.Rows[FrmRecetasNotasPedido.SgIngredientes.Row].strings[0] = 'R') then begin

               ModuloBD.qSS_QueryArt.SQL.Clear;

               s := 'select UnidProd from SubReceta where id_subreceta= ' + sgrid.fields[0].asString;
               PQueryADO(ModuloBD.qSS, s, 'o', '');

               s := 'select u.Abrev from Unidad u where u.Id_unidad=' + ModuloBD.qSS.FieldByName('unidprod').asString;
               ModuloBD.qSS_QueryArt.SQL.Add(s);
               ModuloBD.qSS_QueryArt.Open;

               unidad.Clear;

               while not ModuloBD.qSS_QueryArt.Eof do
               begin

                  unidad.items.Add(ModuloBD.qSS_QueryArt.FieldByName('Abrev').asString);
                  unidad.Text := ModuloBD.qSS_QueryArt.FieldByName('Abrev').asString;
                  FrmRecetasNotasPedido.SgIngredientes.Rows[FrmRecetasNotasPedido.SgIngredientes.Row].strings[4] := ModuloBD.qSS_QueryArt.FieldByName('Abrev').asString;

                  ModuloBD.qSS_QueryArt.Next;
               end;

            end;

         end;

      end;

   end
   else
   if (_FrmERecetas) then begin

      // BY HSB
      if qSS_QARtactivo.AsInteger = 0 then begin

         ShowMessage('No se pueden agregar articulos inactivos!.');
         Exit;

      end;

      chkActivos.Visible := False;

      with FrmERecetas do
      begin

         FrmERecetas.SgIngredientes.Rows[FrmERecetas.SgIngredientes.Row].strings[1] := sgrid.fields[0].asString;
         FrmERecetas.SgIngredientes.Rows[FrmERecetas.SgIngredientes.Row].strings[2] := sgrid.fields[1].asString;

         /// VALIDO EL INGRESO POR NOMBRE
         FilaActual := FrmERecetas.SgIngredientes.Row;
         Cont := 0;

         For j := 1 to SgIngredientes.RowCount - 1 do

         if   (Trim(FrmERecetas.SgIngredientes.Rows[FilaActual].strings[1]) = Trim(FrmERecetas.SgIngredientes.Rows[j].strings[1]))
         and  (Uppercase(FrmERecetas.SgIngredientes.Rows[j].strings[0]) = 'I')
         then Cont := Cont + 1;

         if Cont > 1 then begin

            ShowMessage('Este Artículo ya fue ingresado en la receta');
            FrmERecetas.SgIngredientes.Rows[FilaActual].strings[1] := '';
            FrmERecetas.SgIngredientes.Rows[FilaActual].strings[2] := '';
            FrmERecetas.Button2.Click;
            Exit;

         end;

         if (FrmERecetas.SgIngredientes.Rows[FrmERecetas.SgIngredientes.Row].strings[0] = 'I') then begin

            ModuloBD.qSS_QueryArt.SQL.Clear;

            s := 'select c.id_unid_receta from conversion_unid c, articulo a where a.Id_articulo=c.Id_articulo '
               + 'and a.id_articulo=' + sgrid.fields[0].asString;

            PQueryADO(ModuloBD.qSS, s, 'o', '');

            s := 'select u.Abrev from Unidad u where u.Id_unidad=' + ModuloBD.qSS.FieldByName('id_unid_receta').asString;

            ModuloBD.qSS_QueryArt.SQL.Add(s);
            ModuloBD.qSS_QueryArt.Open;

            unidad.Clear;

            while not ModuloBD.qSS_QueryArt.Eof do begin

               unidad.items.Add(ModuloBD.qSS_QueryArt.FieldByName('Abrev').asString);

               unidad.Text := ModuloBD.qSS_QueryArt.FieldByName('Abrev').asString;

               FrmERecetas.SgIngredientes.Rows[FrmERecetas.SgIngredientes.Row].strings[4] := ModuloBD.qSS_QueryArt.FieldByName('Abrev').asString;

               ModuloBD.qSS_QueryArt.Next;

            end;

         end;

      end;

      FrmMArticulos.Close;

   end
   else
   if _FormAGProductos then begin

      with FormAGProductos do
      begin

         s := 'select id_articulo from artprov where id_articulo = ' + FrmMArticulos.qSS_QARtid_articulo.asString
            + ' and id_proveedor = ' + FormActualizaProv.Id;

         ModuloBD.qSS_QProducto.Close;
         ModuloBD.qSS_QProducto.SQL.Clear;
         ModuloBD.qSS_QProducto.SQL.Add(s);
         ModuloBD.qSS_QProducto.Open;

         if   ModuloBD.qSS_QProducto.FieldByName('id_articulo').asString <> ''
         then ShowMessage('Este artículo ya fue asociado')
         else
         begin

            ModuloBD.qSS_QProducto.Close;
            ModuloBD.qSS_QProducto.SQL.Clear;
            ModuloBD.qSS_QProducto.SQL.Add('insert into artprov(id_articulo,id_proveedor,precio) values ('
                                         + FrmMArticulos.qSS_QARtid_articulo.asString + ','
                                         + FormActualizaProv.Id + ','
                                         + FormatFloat('0.00', FrmMArticulos.qSS_QARtultprecio.AsFloat) + ')'
                                         );

            ModuloBD.qSS_QProducto.execsql;

         end;

         ModuloBD.qSS_QProducto.Close;

      end;

      FrmMArticulos.Close;

   end
   else
   if _FormProd then begin

      with FormProd do
      begin

         ModuloBD.qSS_QProducto.Close;
         ModuloBD.qSS_QProducto.SQL.Clear;
         ModuloBD.qSS_QProducto.SQL.Add('insert into artprov(id_articulo,id_proveedor,precio) values( '
                                      + FrmMArticulos.qSS_QARtid_articulo.asString + ','
                                      + FormEProv.Id_Prov + ','
                                      + FrmMArticulos.qSS_QARtultprecio.asString + ')'
                                      );
         ModuloBD.qSS_QProducto.execsql;
         ModuloBD.qSS_QProducto.Close;

      end;

      FrmMArticulos.Close;

   end
   else begin

      if (_FrmConsumoDirecto) then begin

         // BY HSB
         if qSS_QARtactivo.AsInteger = 0 then begin

            ShowMessage('No se pueden agregar articulos inactivos!.');
            Exit;

         end;

         chkActivos.Visible := False;

         with FrmConsumoDirecto do
         begin

            SgIngredientes.Rows[SgIngredientes.Row].strings[1] := sgrid.fields[0].asString;
            SgIngredientes.Rows[SgIngredientes.Row].strings[2] := sgrid.fields[1].asString;

            if (SgIngredientes.Rows[SgIngredientes.Row].strings[0] = 'I') then begin

               s := 'select c.id_unid_inventario from conversion_unid c, articulo a where a.Id_articulo=c.Id_articulo and a.nombre=''' + sgrid.fields[1].asString + '''';
               PQueryADO(ModuloBD.qSS, s, 'o', '');

               ModuloBD.qSS_QueryArt.SQL.Clear;
               ModuloBD.qSS_QueryArt.SQL.Add('select u.Abrev from Unidad u where u.Id_unidad = ' + ModuloBD.qSS.FieldByName('id_unid_inventario').asString);
               ModuloBD.qSS_QueryArt.Open;

               unidad.Clear;
               while not ModuloBD.qSS_QueryArt.Eof do begin

                  unidad.items.Add(ModuloBD.qSS_QueryArt.FieldByName('Abrev').asString);

                  unidad.Text := ModuloBD.qSS_QueryArt.FieldByName('Abrev').asString;

                  SgIngredientes.Rows[SgIngredientes.Row].strings[4] := ModuloBD.qSS_QueryArt.FieldByName('Abrev').asString;

                  ModuloBD.qSS_QueryArt.Next;

               end;

            end;

         end;

         FrmMArticulos.Close;

      end
      else
      if (_FrmNotaajuste) then begin

         // BY HSB
         if qSS_QARtactivo.AsInteger = 0 then begin

           ShowMessage('No se pueden agregar articulos inactivos!.');
           Exit;

         end;

         chkActivos.Visible := False;

         with FrmNotaAjuste do
         begin

            SgIngredientes.Rows[SgIngredientes.Row].strings[0] := qSS_QARtid_articulo.asString;
            SgIngredientes.Rows[SgIngredientes.Row].strings[1] := qSS_QARtnombre.asString;
            Impues2 := qSS_QARtImpuesto2.AsFloat / 100;

            // si es credito cantidad, precio, debito use unid compra
            if (TipoNotaAjuste = NOTA_CREDITO) or (TipoNotaAjuste = NOTA_DEBITO) then begin

               SgIngredientes.Rows[SgIngredientes.Row].strings[3] := Format('%12.2f', [qSS_QARtultprecio.AsFloat]);

            end
            else
            begin // sino, use la unid de inventario

               s := 'select invxcompra from articulo,conversion_unid where articulo.id_articulo=' + qSS_QARtid_articulo.asString
                  + ' and articulo.id_articulo=conversion_unid.id_articulo';
               PQueryADO(ModuloBD.qSS, s, 'o', 'NotaAjusteArt');

               if   not ModuloBD.qSS.Eof
               then invxcompra := ModuloBD.qSS.FieldByName('invxcompra').AsFloat
               else invxcompra := StrToFloat('1.0');

               // BY HSB
               SgIngredientes.Rows[SgIngredientes.Row].strings[5] := Format('%12.2f', [qSS_QARtprecio.AsFloat]);

               SgIngredientes.Rows[SgIngredientes.Row].strings[6] := Format('%12.2f', [qSS_QARtprecio.AsFloat]);

               PRECIO_ORIGINAL[SgIngredientes.Row].id_prod := qSS_QARtid_articulo.asString;
               PRECIO_ORIGINAL[SgIngredientes.Row].Precio := Format('%12.2f', [qSS_QARtprecio.AsFloat]);

            end;

            Sw := True;

            if (TipoNotaAjuste = NOTA_CREDITO) or (TipoNotaAjuste = NOTA_DEBITO) then begin

               ModuloBD.qSS_qlee.Close;
               ModuloBD.qSS_qlee.SQL.Clear;
               ModuloBD.qSS_qlee.SQL.Add('select * from conversion_unid c,unidad u where c.id_articulo=' + qSS_QARtid_articulo.asString
                                       + ' and id_unid_compra=id_unidad'); // id es un parametro
               ModuloBD.qSS_qlee.Open;

            end
            else begin // sino, use la unid de inventario

               ModuloBD.qSS_qlee.Close;
               ModuloBD.qSS_qlee.SQL.Clear;
               ModuloBD.qSS_qlee.SQL.Add('select * from conversion_unid c,unidad u, articulo ar where c.id_articulo=' + qSS_QARtid_articulo.asString
                                       + ' and id_unid_inventario=id_unidad'); // id es un parametro
               ModuloBD.qSS_qlee.Open;

            end;

            if   TipoNotaAjuste <> NOTA_AJUSTE
            then SgIngredientes.Rows[SgIngredientes.Row].strings[4] := qSS_qleenombre.asString;

            qSS_QARt.Close;
            qSS_QARt.Open;

            SgIngredientes.Col := 1;

            Imp1 := qSS_QARtImpuesto1.AsFloat;
            Imp2 := qSS_QARtImpuesto2.AsFloat;

            Precio := qSS_QARtultprecio.AsFloat;

         end;

         FrmMArticulos.Close;

      end
      else
      if (_frmGuias) then begin

         if qSS_QARtactivo.AsInteger = 0 then begin

            ShowMessage('No se pueden agregar articulos inactivos!.');
            Exit;

         end;

         chkActivos.Visible := False;
         elprecio := Format('%12.2f', [qSS_QARtultprecio.AsFloat]);
         FormatSettings.ShortDateFormat := 'DD-MM-YYYY';

         if frmGuias.NuevoConBoton then begin

            s := 'SELECT unidad.ABREV FROM articulo Inner Join  conversion_unid ON articulo.ID_ARTICULO = conversion_unid.ID_ARTICULO '
               + 'Inner Join unidad ON conversion_unid.ID_UNID_COMPRA = unidad.ID_UNIDAD '
               + 'WHERE articulo.ID_ARTICULO = ' + qSS_QARtid_articulo.asString;

            PQueryADO(ModuloBD.qSS, s, 'o', '');

            abrev := '';

            if   not ModuloBD.qSS.Eof
            then abrev := ModuloBD.qSS.FieldByName('abrev').asString;

            if (Trim(frmGuias.SG1.Cells[0, 0]) = '') then begin

               frmGuias.SG1.Cells[0, 0] := qSS_QARtid_articulo.asString;
               frmGuias.SG1.Cells[1, 0] := qSS_QARtnombre.asString + ' [' + abrev + ']';
               frmGuias.SG1.Cells[2, 0] := '0.00';
               frmGuias.SG1.Cells[3, 0] := '0.00';
               frmGuias.SG1.Cells[4, 0] := '1';
               frmGuias.SG1.Cells[5, 0] := elprecio;
               frmGuias.SG1.Cells[9, 0] := qSS_QARtflete.asString;

            end
            else begin

               frmGuias.SG1.Col := 0;

               for i := 0 to frmGuias.SG1.RowCount - 1
               do  frmGuias.SG1.Row := i;

               If (Trim(frmGuias.SG1.Cells[0, frmGuias.SG1.Row]) <> '') then begin

                  frmGuias.SG1.RowCount := frmGuias.SG1.RowCount + 1;
                  frmGuias.SG1.Row := frmGuias.SG1.RowCount - 1;

               end;

               frmGuias.SG1.Cells[0, frmGuias.SG1.RowCount - 1] := qSS_QARtid_articulo.asString;
               frmGuias.SG1.Cells[1, frmGuias.SG1.RowCount - 1] := qSS_QARtnombre.asString + ' [' + abrev + ']';
               frmGuias.SG1.Cells[2, frmGuias.SG1.RowCount - 1] := '0.00';
               frmGuias.SG1.Cells[3, frmGuias.SG1.RowCount - 1] := '0.00';
               frmGuias.SG1.Cells[4, frmGuias.SG1.RowCount - 1] := '1';
               frmGuias.SG1.Cells[5, frmGuias.SG1.RowCount - 1] := elprecio;
               frmGuias.SG1.Cells[9, frmGuias.SG1.RowCount - 1] := qSS_QARtflete.asString;

               {
               if   frmGuias.SG1.Cells[12, frmGuias.SG1.Row] = ''
               then frmGuias.SG1.Cells[12, frmGuias.SG1.Row] := DateToStr(Date() + qSS_QARtdias_vencimiento.AsInteger);
               }
               frmGuias.SG1.Cells[12, frmGuias.SG1.Row] := '';

            end;

         end
         else begin

           frmGuias.SG1.Cells[0, frmGuias.SG1.Row] := qSS_QARtid_articulo.asString;
           frmGuias.SG1.Cells[1, frmGuias.SG1.Row] := qSS_QARtnombre.asString + ' [' + abrev + ']';
           frmGuias.SG1.Cells[2, frmGuias.SG1.Row] := '0.00';
           frmGuias.SG1.Cells[3, frmGuias.SG1.Row] := '0.00';
           frmGuias.SG1.Cells[4, frmGuias.SG1.Row] := '1';
           frmGuias.SG1.Cells[5, frmGuias.SG1.Row] := elprecio;
           frmGuias.SG1.Cells[9, frmGuias.SG1.Row] := qSS_QARtflete.asString;

           {
           if   frmGuias.SG1.Cells[12, frmGuias.SG1.Row] = ''
           then frmGuias.SG1.Cells[12, frmGuias.SG1.Row] := DateToStr(Date() + qSS_QARtdias_vencimiento.AsInteger);
           }
           frmGuias.SG1.Cells[12, frmGuias.SG1.Row] := '';

         end;

         frmGuias.SG1.Col := 3;
         frmGuias.SG1.Col := 3;
         frmGuias.CalcTotales;
         FrmMArticulos.Close;

      end
      else
      if (_frmNuevaGuia) then begin

         // BY HSB
         if qSS_QARtactivo.AsInteger = 0 then begin

            ShowMessage('No se pueden agregar articulos inactivos!.');
            Exit;

         end;

         chkActivos.Visible := False;
         FormatSettings.ShortDateFormat := 'DD-MM-YYYY';

         s := 'SELECT unidad.ABREV FROM  articulo inner Join  conversion_unid  ON  articulo.ID_ARTICULO = conversion_unid.ID_ARTICULO '
            + 'Inner Join unidad ON conversion_unid.ID_UNID_COMPRA = unidad.ID_UNIDAD '
            + 'WHERE articulo.ID_ARTICULO  =  ' + qSS_QARtid_articulo.asString;

         PQueryADO(ModuloBD.qSS, s, 'o', '');

         abrev := '';

         if   not ModuloBD.qSS.Eof
         then abrev := ModuloBD.qSS.FieldByName('abrev').asString;

         elprecio := Format('%12.2f', [qSS_QARtultprecio.AsFloat]);

         if frmNuevaGuia.NuevoConBoton then begin

            if (Trim(frmNuevaGuia.SG1.Cells[0, 0]) = '') then begin

               frmNuevaGuia.SG1.Cells[0, 0] := qSS_QARtid_articulo.asString;
               frmNuevaGuia.SG1.Cells[1, 0] := qSS_QARtnombre.asString + ' [' + abrev + ']';
               frmNuevaGuia.SG1.Cells[2, 0] := '0.00';
               frmNuevaGuia.SG1.Cells[3, 0] := '0.00';
               frmNuevaGuia.SG1.Cells[4, 0] := '1';
               frmNuevaGuia.SG1.Cells[5, 0] := elprecio;
               frmNuevaGuia.SG1.Cells[9, 0] := qSS_QARtflete.asString;
               //frmNuevaGuia.SG1.Cells[12, 0] := DateToStr(Date() + qSS_QARtdias_vencimiento.AsInteger);
               frmNuevaGuia.SG1.Cells[12, 0] := '';

            end
            else begin

               frmNuevaGuia.SG1.RowCount := frmNuevaGuia.SG1.RowCount + 1;
               frmNuevaGuia.SG1.Cells[0, frmNuevaGuia.SG1.RowCount - 1] := qSS_QARtid_articulo.asString;
               frmNuevaGuia.SG1.Cells[1, frmNuevaGuia.SG1.RowCount - 1] := qSS_QARtnombre.asString + ' [' + abrev + ']';
               frmNuevaGuia.SG1.Cells[2, frmNuevaGuia.SG1.RowCount - 1] := '0.00';
               frmNuevaGuia.SG1.Cells[3, frmNuevaGuia.SG1.RowCount - 1] := '0.00';
               frmNuevaGuia.SG1.Cells[4, frmNuevaGuia.SG1.RowCount - 1] := '1';
               frmNuevaGuia.SG1.Cells[5, frmNuevaGuia.SG1.RowCount - 1] := elprecio;
               frmNuevaGuia.SG1.Cells[9, frmNuevaGuia.SG1.RowCount - 1] := qSS_QARtflete.asString;
               //frmNuevaGuia.SG1.Cells[12, frmNuevaGuia.SG1.RowCount - 1] := DateToStr(Date() + qSS_QARtdias_vencimiento.AsInteger);
               frmNuevaGuia.SG1.Cells[12, frmNuevaGuia.SG1.RowCount - 1] := '';

            end;

         end
         else begin

            frmNuevaGuia.SG1.Cells[0, frmNuevaGuia.SG1.Row] := qSS_QARtid_articulo.asString;
            frmNuevaGuia.SG1.Cells[1, frmNuevaGuia.SG1.Row] := qSS_QARtnombre.asString + ' [' + abrev + ']';
            frmNuevaGuia.SG1.Cells[2, frmNuevaGuia.SG1.Row] := '0.00';
            frmNuevaGuia.SG1.Cells[3, frmNuevaGuia.SG1.Row] := '0.00';
            frmNuevaGuia.SG1.Cells[4, frmNuevaGuia.SG1.Row] := '1';
            frmNuevaGuia.SG1.Cells[5, frmNuevaGuia.SG1.Row] := elprecio;
            frmNuevaGuia.SG1.Cells[9, frmNuevaGuia.SG1.Row] := qSS_QARtflete.asString;
            //frmNuevaGuia.SG1.Cells[12, frmNuevaGuia.SG1.Row] := DateToStr(Date() + qSS_QARtdias_vencimiento.AsInteger);
            frmNuevaGuia.SG1.Cells[12, frmNuevaGuia.SG1.Row] := '';

         end;

         frmNuevaGuia.SG1.Col := 3;

         frmNuevaGuia.CalcTotales;
         frmNuevaGuia.SG1.Col := 3;
         FrmMArticulos.Close;

      end
      else
      begin

         s := 'SELECT id_receta FROM articulo WHERE id_articulo = ' + qSS_QARt.FieldByName('id_articulo').asString;
         PQueryADO(ModuloBD.qSS_QLeerReceta, s, 'o', 'Consulta receta');

         if ModuloBD.qSS_QLeerReceta.FieldByName('id_receta').AsInteger <> 0 then begin

            FrmEArticulos.chkArticuloElaborado.Checked := True;
            FrmEArticulos.cbxRecetas.KeyValue := ModuloBD.qSS_QLeerReceta.FieldByName('id_receta').asString;
            FrmEArticulos.cbxRecetas.Enabled  := True;
            FrmEArticulos.cbxRecetas.Color    := clWindow;

         end
         else begin

            FrmEArticulos.chkArticuloElaborado.Checked := False;
            FrmEArticulos.cbxRecetas.Enabled := False;
            FrmEArticulos.cbxRecetas.Color   := clBtnFace;

         end;

         FrmEArticulos.showmodal;

      end;

      FrmEArticulos.destroy;

   end;

end;

procedure TFrmMArticulos.BtnSalirClick(Sender: TObject);
begin

   if   _frmGuias
   then frmGuias.articulos_salir := True;

   if   _frmNuevaGuia
   then frmNuevaGuia.articulos_salir := True;

   VALIDA_SINICIAL := True;

   Close;

end;

procedure TFrmMArticulos.FormShow(Sender: TObject);
begin
  inherited;

  // BY HSB
  if not qSS_QARt.Active then
    qSS_QARt.Active := True;

end;

procedure TFrmMArticulos.sgridKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin

  if (Key = VK_RETURN) then
    FrmMArticulos.sgridDblClick(Sender);

end;

procedure TFrmMArticulos.EPatronExit(Sender: TObject);
var
  s: string;
begin
  inherited;
end;

procedure TFrmMArticulos.RadioButton2Click(Sender: TObject);
begin
  inherited;
  EPatron.Text := '';
  chkActivosClick(Sender);
end;

procedure TFrmMArticulos.RadioButton1Click(Sender: TObject);
begin
  inherited;
  EPatron.Text := '';
  chkActivosClick(Sender);
end;

procedure TFrmMArticulos.EPatronChange(Sender: TObject);
var
  s: string;
begin
  inherited;
  // BY HSB se asigns valor a la variable searchhwere que se usa dentro de chkActivosClick(Sender)
  if EPatron.Text <> '' then
    searchhwere := EPatron.Text
  else
    searchhwere := '';

  chkActivosClick(Sender);

end;

procedure TFrmMArticulos.EPatronKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
    sgrid.setfocus;
end;

procedure TFrmMArticulos.Ayuda1Click(Sender: TObject);
begin
  Application.HelpJump('ejemplo');
end;

procedure TFrmMArticulos.chkActivosClick(Sender: TObject);
var
  s: string;
begin
  inherited;

  chkElaboradosClick(Sender);
  Exit;

  qSS_QARt.Close;

  If chkActivos.Checked = True then
  begin
    qSS_QARt.SQL.Clear;

    If RadioButton1.Checked then
      s := 'SELECT id_articulo, nombre, descripcion,precio,Impuesto1,Impuesto2,UltPrecio as ultprecio,activo,'
        + 'IIF(id_receta IS null, ''NO'', ''SI'') as Elaborado,IIF(activo=1 , ''SI'', ''NO'') as esactivo, flete,dias_vencimiento '
        + 'FROM articulo WHERE id_articulo LIKE' + quotedstr(searchhwere + '%')
        + ' and activo=1 ORDER BY id_articulo'
    else
      s := 'SELECT id_articulo, nombre, descripcion,precio,Impuesto1,Impuesto2,UltPrecio as ultprecio,activo,'
        + 'IIF(id_receta IS null, ''NO'', ''SI'') as Elaborado,IIF(activo=1 , ''SI'', ''NO'') as esactivo, flete,dias_vencimiento '
        + 'FROM articulo WHERE Nombre LIKE' + quotedstr(searchhwere + '%') +
        'activo=1 ORDER BY Nombre';

    qSS_QARt.SQL.Clear;
    qSS_QARt.SQL.Add(s);
    qSS_QARt.Open;
  end
  else
  begin
    If RadioButton1.Checked then
      s := 'SELECT id_articulo, nombre, descripcion,precio,Impuesto1,Impuesto2,UltPrecio as ultprecio,activo,'
        + 'IIF(id_receta IS null, ''NO'', ''SI'') as Elaborado,IIF(activo=1 , ''SI'', ''NO'') as esactivo, flete,dias_vencimiento '
        + 'FROM articulo WHERE id_articulo LIKE' + quotedstr(searchhwere + '%')
        + ' ORDER BY id_articulo'
    else
      s := 'SELECT id_articulo, nombre, descripcion,precio,Impuesto1,Impuesto2,UltPrecio as ultprecio,activo,'
        + 'IIF(id_receta IS null, ''NO'', ''SI'') as Elaborado,IIF(activo=1 , ''SI'', ''NO'') as esactivo, flete,dias_vencimiento '
        + 'FROM articulo WHERE Nombre LIKE' + quotedstr(searchhwere + '%') +
        ' ORDER BY Nombre';

    qSS_QARt.SQL.Clear;
    qSS_QARt.SQL.Add(s);
    qSS_QARt.Open;
  end;

end;

procedure TFrmMArticulos.chkElaboradosClick(Sender: TObject);
var
  s: string;
begin
  inherited;

  qSS_QARt.Close;

  // MUESTRA SOLO ELABORADOS
  If (chkElaborados.Checked = True) and (chkActivos.Checked = True) then
  begin
    If RadioButton1.Checked = True then
      s := 'select id_articulo, nombre, descripcion,precio,Impuesto1,Impuesto2,UltPrecio as ultprecio,activo,'
        + 'IIF(id_receta IS null, ''NO'', ''SI'') as Elaborado,IIF(activo=1 , ''SI'', ''NO'') as esactivo, flete,dias_vencimiento '
        + 'FROM articulo WHERE id_articulo LIKE' + quotedstr(searchhwere + '%')
        + ' and id_receta<>'''' ORDER BY id_articulo'
    else
      s := 'select id_articulo, nombre, descripcion,precio,Impuesto1,Impuesto2,UltPrecio as ultprecio,activo,'
        + 'IIF(id_receta IS null, ''NO'', ''SI'') as Elaborado,IIF(activo=1 , ''SI'', ''NO'') as esactivo, flete,dias_vencimiento '
        + 'FROM articulo WHERE nombre LIKE' + quotedstr(searchhwere + '%') +
        ' and id_receta<>'''' ORDER BY nombre';

    qSS_QARt.SQL.Clear;
    qSS_QARt.SQL.Add(s);
    qSS_QARt.Open;
  end;

  If (chkElaborados.Checked = True) and (chkActivos.Checked = False) then
  begin
    If RadioButton1.Checked = True then
      s := 'select id_articulo, nombre, descripcion,precio,Impuesto1,Impuesto2,UltPrecio as ultprecio,activo,'
        + 'IIF(id_receta IS null, ''NO'', ''SI'') as Elaborado,IIF(activo=1 , ''SI'', ''NO'') as esactivo, flete,dias_vencimiento '
        + 'FROM articulo WHERE id_articulo LIKE' + quotedstr(searchhwere + '%')
        + ' and activo=1 and id_receta<>'''' and id_artpadre is null ORDER BY id_articulo'
    else
      s := 'select id_articulo, nombre, descripcion,precio,Impuesto1,Impuesto2,UltPrecio as ultprecio,activo,'
        + 'IIF(id_receta IS null, ''NO'', ''SI'') as Elaborado,IIF(activo=1 , ''SI'', ''NO'') as esactivo, flete,dias_vencimiento '
        + 'FROM articulo WHERE nombre LIKE' + quotedstr(searchhwere + '%') +
        ' and activo=1 and id_receta<>'''' and id_artpadre is null ORDER BY nombre';

    qSS_QARt.SQL.Clear;
    qSS_QARt.SQL.Add(s);
    qSS_QARt.Open;
  end;

  if (chkElaborados.Checked = False) and (chkActivos.Checked = True) then
  begin
    If RadioButton1.Checked = True then
      s := 'select id_articulo, nombre, descripcion,precio,Impuesto1,Impuesto2,UltPrecio as ultprecio,activo,'
        + 'IIF(id_receta IS null, ''NO'', ''SI'') as Elaborado,IIF(activo=1 , ''SI'', ''NO'') as esactivo, flete,dias_vencimiento '
        + 'FROM articulo WHERE id_articulo LIKE' + quotedstr(searchhwere + '%')
        + ' ORDER BY id_articulo'

    else
      s := 'select id_articulo, nombre, descripcion,precio,Impuesto1,Impuesto2,UltPrecio as ultprecio,activo,'
        + 'IIF(id_receta IS null, ''NO'', ''SI'') as Elaborado,IIF(activo=1 , ''SI'', ''NO'') as esactivo, flete,dias_vencimiento '
        + 'FROM articulo WHERE nombre LIKE' + quotedstr(searchhwere + '%') +
        ' ORDER BY nombre';

    qSS_QARt.SQL.Clear;
    qSS_QARt.SQL.Add(s);
    qSS_QARt.Open;
  end;

  if (chkElaborados.Checked = False) and (chkActivos.Checked = False) then
  begin

    If RadioButton1.Checked = True then
      s := 'select id_articulo, nombre, descripcion,precio,Impuesto1,Impuesto2,UltPrecio as ultprecio,activo,'
        + 'IIF(id_receta IS null, ''NO'', ''SI'') as Elaborado,IIF(activo=1 , ''SI'', ''NO'') as esactivo, flete,dias_vencimiento '
        + 'FROM articulo WHERE id_articulo LIKE' + quotedstr(searchhwere + '%')
        + ' and activo=1 and id_artpadre is null ORDER BY id_articulo'

    else
      s := 'select id_articulo, nombre, descripcion,precio,Impuesto1,Impuesto2,UltPrecio as ultprecio,activo,'
        + 'IIF(id_receta IS null, ''NO'', ''SI'') as Elaborado,IIF(activo=1 , ''SI'', ''NO'') as esactivo, flete,dias_vencimiento '
        + 'FROM articulo WHERE nombre LIKE' + quotedstr(searchhwere + '%') +
        ' and activo=1 ORDER BY nombre';

    qSS_QARt.SQL.Clear;
    qSS_QARt.SQL.Add(s);
    qSS_QARt.Open;
  end;

end;

end.
