unit UFrmMArtProd;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UFrmMtpl, Menus, Grids, StdCtrls, Buttons, ExtCtrls, Db, DBTables,shared,
  DBGrids, Data.Win.ADODB;

type
  TFrmMArtProd = class(TFrmMtpl)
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
    qSS_QARtUltPrecio: TFloatField;
    qSS_QARtactivo: TIntegerField;
    qSS_QARtElaborado: TStringField;
    procedure NuevoClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure sgridDblClick(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
    procedure sgridKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure EPatronExit(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure EPatronChange(Sender: TObject);
    procedure EPatronKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Ayuda1Click(Sender: TObject);
    procedure QARtCalcFields(DataSet: TDataSet);
    procedure chkActivosClick(Sender: TObject);
    procedure chkElaboradosClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMArtProd: TFrmMArtProd;
   Habilita:Boolean;
implementation

uses UFrmIngArt, DmBD, UFrmEArticulos, UFrmSubRecetas, UReceta,
  UFrmERecetas, UFrmESubRecetas, UFrmNFacturaSG, UFormArticulo1,
  UFormcompraarticulo, UFormCotizacion,UFormAGProductos, UFrmMProv,
  UFormActualizaProv,UFormPro,UFormEProv, UFrmConsumodirecto,
  UFrmNotaAjuste,UGuias, UfrmNuevaGuia, Main, UFormAcOrden1, UFormAcOrden,
  UFrmIngArtProd;

{$R *.DFM}
Procedure ValidaConexion;
var
s:String;
Begin
 s:='select conex_cloud from conf_sistema';
   ModuloBD.qSS_Q3.Close;
   ModuloBD.qSS_Q3.SQL.Clear;
   ModuloBD.qSS_Q3.SQL.Add(s);
   ModuloBD.qSS_Q3.Open;

 if ModuloBD.qSS_Q3.FieldByName('conex_cloud').AsInteger=1 then
  begin
    Application.Title:='Aviso';
    ShowMessage('Conexión cloud reestablecida'+chr(13)+'Debe crear los ARTÍCULOS desde la Web.');
    Habilita:=False;
  end;
End;

procedure TFrmMArtProd.NuevoClick(Sender: TObject);
begin
Habilita:=True;
ValidaConexion;

if Habilita=False then
  Exit;

  Application.Createform(TFrmIngArtProd,FrmIngArtProd);
  FrmIngArtProd.ShowModal;
end;

procedure TFrmMArtProd.FormActivate(Sender: TObject);
begin

  FrmMArtProd.Caption:='Administrador de Articulos / Productos';
  chkActivos.Checked:=false;
  chkActivosClick(sender);

  if EPatron.Text = '' then qSS_QArt.filtered:=false;

  FrmMArtprod.sgrid.Refresh;
  FrmMArtprod.sgrid.setfocus;
  FrmMArtprod.qSS_Qart.close;
  FrmMArtprod.qSS_Qart.open;
end;

procedure TFrmMArtProd.BorrarClick(Sender: TObject);
begin

 if qSS_qart.recordcount=0 then
 begin
   Application.MessageBox('¡Primero debe seleccionar el artículo!','Error',
   MB_OK+MB_ICONEXCLAMATION);
   Exit;
 end;

 with ModuloBD.qSS do
 begin
      sql.Clear;
      sql.Add('Select * from detalle_factura where id_articulo ='
      + FrmMArtprod.sgrid.fields[0].asString);
      open;
      if recordcount > 0 then
      begin
         showmessage('Articulo presente en Facturas');
         exit
      end;
      close;


      sql.Clear;
      sql.Add('Select * from detalle_orden where id_articulo ='
      + FrmMArtprod.sgrid.fields[0].asString);
      open;
      if recordcount > 0 then
      begin
         showmessage('Articulo presente en Ordenes');
         exit
      end;
      close;
      sql.Clear;
      sql.Add('Select * from detalle_transferencia where id_articulo ='
      + FrmMArtprod.sgrid.fields[0].asString);
      open;
      if recordcount > 0 then
      begin
         showmessage('Articulo presente en Transferecias');
         exit
      end;
      close;
      sql.Clear;
      sql.Add('Select * from det_transferhist where id_articulo ='
      + FrmMArtprod.sgrid.fields[0].asString);
      open;
      if recordcount > 0 then
      begin
         showmessage('Articulo presente en Transferecias');
         exit
      end;
      close;

      sql.Clear;
      sql.Add('Select * from detalle_cotizacion where id_articulo ='
      + FrmMArtprod.sgrid.fields[0].asString);
      open;
      if recordcount > 0 then
      begin
         showmessage('Articulo presente en Cotizaciones');
         exit
      end;
      close;

      sql.Clear;
      sql.Add('Select * from detalle_facturahist where id_articulo ='
      + FrmMArtprod.sgrid.fields[0].asString);
      open;
      if recordcount > 0 then
      begin
         showmessage('Articulo presente en Facturas Históricas');
         exit
      end;
      close;
      sql.Clear;
      sql.Add('Select * from detalle_ordenhist where id_articulo ='
      + FrmMArtprod.sgrid.fields[0].asString);
      open;
      if recordcount > 0 then
      begin
         showmessage('Articulo presente en Ordenes Históricas');
         exit
      end;
      close;
      sql.Clear;
      sql.Add('Select * from receta_ingrediente where id_articulo ='
      + FrmMArtprod.sgrid.fields[0].asString);
      open;
      if recordcount > 0 then
      begin
         showmessage('Articulo presente en Recetas');
         exit
      end;
      close;
      sql.Clear;
      sql.Add('Select * from Subreceta_ingrediente where id_articulo ='
      + FrmMArtprod.sgrid.fields[0].asString);
      open;
      if recordcount > 0 then
      begin
         showmessage('Articulo presente en Sub Recetas');
         exit
      end;
      close;
 end;
 if MessageDlg('Las recetas que incluyan este artículo se modificarán.  Desea Continuar?',
       mtWarning, [mbYes, mbNo], 0) = mrYes then
 with ModuloBD.qSS do
  begin
     SQL.clear;
     SQL.Add('delete from articulo where id_articulo='''
         +FrmMArtprod.sgrid.fields[0].asString+'''');
     execsql;
     SQL.clear;
     SQL.Add('delete from conversion_unid where id_articulo='''
         +FrmMArtprod.sgrid.fields[0].asString+'''');
     execsql;
     SQL.clear;
     SQL.Add('delete from stock_bodega where id_articulo='''
         +FrmMArtprod.sgrid.fields[0].asString+'''');
     execsql;
     SQL.clear;
     SQL.Add('delete from Cingreso_bodega where id_articulo='''
         +FrmMArtprod.sgrid.fields[0].asString+'''');
     execsql;
     //close;
  end;
  FrmMArtprod.FormActivate(sender);
  qSS_QArt.filtered:=false;


end;

procedure TFrmMArtProd.sgridDblClick(Sender: TObject);
var s:string;
    invxcompra:real;
    elprecio, abrev,id_proveedor:string;
    i:integer;
begin

Habilita:=True;
ValidaConexion;

if Habilita=False then
  Exit;

  if qSS_qart.recordcount=0 then
  begin
   Application.MessageBox('¡Primero debe seleccionar el artículo!','Error',
   MB_OK+MB_ICONEXCLAMATION);
   Exit;
  end;

  Application.CreateForm(TFrmEArticulos,FrmEArticulos);
  Txt_Estado.Text:='Edicion';

//---------------------------------------------
  if _FormArticulo1 then begin
    with FormArticulo1 do begin
          id_proveedor:=FormcompraArticulo.Prov.text;
          if marca.text = '2' then
              id_proveedor:=FormAcOrden1.codigo.text;

          if marca.Text = '3' then
              id_proveedor:=FormAcOrden.codigo.text;


          s:='select id_articulo from artprov where id_articulo = '+qSS_QARtId_articulo.AsString
                +' and id_proveedor = '+id_proveedor;
          ModuloBD.qSS_QInserta.Close;
          ModuloBD.qSS_QInserta.SQL.Clear;
          ModuloBD.qSS_QInserta.SQL.Add(s);
          ModuloBD.qSS_QInserta.Open;
          if ModuloBD.qSS_QInserta.FieldByName('id_articulo').AsString <> '' then
              ShowMessage('Este artículo ya se encuentra asociado al proveedor')
          else begin
                    ModuloBD.qSS_Qinserta.sql.Clear;
                    ModuloBD.qSS_Qinserta.sql.Add('insert into artprov(id_articulo,id_proveedor,precio)'
                                      + 'values(' + qSS_QARtId_articulo.AsString + ','
                                      + id_proveedor + ','
                                      + qSS_QARtUltPrecio.AsString + ')');
                    ModuloBD.qSS_Qinserta.sql.text;
                    ModuloBD.qSS_Qinserta.ExecSQL;
          end;
    end;
    FrmMArtprod.Close;

//-----------------------------------------------
  end else if _FrmnFacturaSG then begin
    FrmnFacturaSG.SgIngredientes.Rows[FrmnFacturaSG.SgIngredientes.Row].strings[0]:=qSS_QARtId_articulo.AsString;
    FrmnFacturaSG.SgIngredientes.Rows[FrmnFacturaSG.SgIngredientes.Row].strings[1]:=qSS_QARtNombre.AsString;

   if CAMBIA_PRECIO then begin
        FrmnFacturaSG.SgIngredientes.Rows[FrmnFacturaSG.SgIngredientes.Row].strings[3]:=qSS_QARtUltPrecio.AsString;
        FrmnFacturaSg.Precio:=qSS_QARtUltPrecio.AsFloat;
   end
   else begin
           s:='select max(id_orden) as ultima_orden from orden where id_proveedor = '+FrmnFacturaSG.CodProv.Text;
           PQueryADO(ModuloBD.qSS,s,'o','buscando ultima OC');
           if Not ModuloBD.qSS.Eof then begin
               s:='select precio from detalle_orden where id_orden = '+ModuloBD.qSS.FieldByName('ultima_orden').asstring
                   +' and id_articulo = '+qSS_QARtId_articulo.AsString;
               PQueryADO(ModuloBD.qSS,s,'o','buscando ultima precio');
               if Not ModuloBD.qSS.Eof then begin
                     FrmnFacturaSG.SgIngredientes.Rows[FrmnFacturaSG.SgIngredientes.Row].strings[3]:=ModuloBD.qSS.FieldbyName('precio').asstring;
                     FrmnFacturaSg.Precio:=ModuloBD.qSS.FieldbyName('precio').AsFloat;
               end
               else begin
                     FrmnFacturaSG.SgIngredientes.Rows[FrmnFacturaSG.SgIngredientes.Row].strings[3]:=qSS_QARtUltPrecio.AsString;
                     FrmnFacturaSg.Precio:=qSS_QARtUltPrecio.AsFloat;
               end;
           end
           else begin
                  FrmnFacturaSG.SgIngredientes.Rows[FrmnFacturaSG.SgIngredientes.Row].strings[3]:=qSS_QARtUltPrecio.AsString;
                  FrmnFacturaSg.Precio:=qSS_QARtUltPrecio.AsFloat;
           end;
   end;
    FrmnFacturaSG.Sw:=True;
    FrmnFacturaSG.qSS_qlee.close;
    FrmnFacturaSG.qSS_qlee.Parameters[0].Value:=qSS_QARtId_articulo.AsInteger;
    FrmnFacturaSG.qSS_qlee.open;
    FrmnFacturaSG.SgIngredientes.Rows[FrmnFacturaSG.SgIngredientes.Row].strings[4]:=FrmnFacturaSG.qSS_Qleenombre.AsString;
    FrmnFacturaSG.qSS_qart.close;
    FrmnFacturaSG.qSS_qart.open;
    FrmnFacturaSG.Imp1:=qSS_QARtImpuesto1.AsFloat;
    FrmnFacturaSG.Imp2:=qSS_QARtImpuesto2.AsFloat;
    FrmnFacturaSG.SgIngredientes.Col:=1;

    FrmMArtprod.Close;

//-------------------------------------------------
  end else if (_FrmSubRecetas) then begin
    with FrmSubRecetas do begin
      FrmSubRecetas.sgingredientes.Cells[0,FrmSubRecetas.sgingredientes.row]:=sgrid.fields[0].asString;
      FrmSubRecetas.sgingredientes.Cells[1,FrmSubRecetas.sgingredientes.row]:=sgrid.fields[1].asString;

      ModuloBD.qSS_QueryArt.sql.clear;
      s:= ' select c.id_unid_receta from conversion_unid c, articulo a '
        + ' where a.Id_articulo=c.Id_articulo '
        + ' and a.id_articulo=' + sgrid.fields[0].asString ;
      PQueryADO(ModuloBD.qSS,s,'o','Edición Artículo:seleccionando max secuencia');
      s:='select u.Abrev from Unidad u where u.Id_unidad='+ModuloBD.qSS.fieldbyname('id_unid_receta').asString;
      ModuloBD.qSS_QueryArt.sql.add(s);

      ModuloBD.qSS_QueryArt.open;
      unidad.clear;

      while not ModuloBD.qSS_QueryArt.eof do begin
        Unidad.items.add(ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').Asstring);
        Unidad.text:=ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').Asstring;
        sgingredientes.rows[sgingredientes.row].strings[3]:=
        ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').Asstring;

        ModuloBD.qSS_QueryArt.Next;
      end;
    end;
    FrmMArtprod.close;

//-------------------------------------------
  end else if (_FrmESubRecetas) then begin
    with FrmESubRecetas do begin
      sgingredientes.rows[sgingredientes.row].strings[0]:=sgrid.fields[0].asString;
      sgingredientes.rows[sgingredientes.row].strings[1]:=sgrid.fields[1].asString;
      ModuloBD.qSS_QueryArt.sql.clear;
      s:= ' select c.id_unid_receta from conversion_unid c, articulo a '
        + ' where a.Id_articulo=c.Id_articulo '
        + ' and a.id_articulo=' + sgrid.fields[0].asString ;
      PQueryADO(ModuloBD.qSS,s,'o','Edición Artículo:seleccionando max secuencia');
      s:='select u.Abrev from Unidad u where u.Id_unidad='+ModuloBD.qSS.fieldbyname('id_unid_receta').asString;
      ModuloBD.qSS_QueryArt.sql.add(s);
      ModuloBD.qSS_QueryArt.open;
      unidad.clear;
      while not ModuloBD.qSS_QueryArt.eof do begin
        Unidad.items.add(ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').Asstring);
        Unidad.text:=ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').Asstring;
        sgingredientes.rows[sgingredientes.row].strings[3]:=ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').Asstring;
        ModuloBD.qSS_QueryArt.Next;
      end;
    end;
    FrmMArtprod.close;
//------------------------------------------------
  end else if (_FrmRecetas) then begin
    with FrmRecetas do begin
      FrmRecetas.sgingredientes.rows[FrmRecetas.sgingredientes.row].strings[1]:=sgrid.fields[0].asString;
      FrmRecetas.sgingredientes.rows[FrmRecetas.sgingredientes.row].strings[2]:=sgrid.fields[1].asString;
      if (FrmRecetas.sgingredientes.rows[sgingredientes.row].strings[0]='I') then begin
        ModuloBD.qSS_QueryArt.sql.clear;
        s:= ' select c.id_unid_receta from conversion_unid c, articulo a '
          + ' where a.Id_articulo=c.Id_articulo '
          + ' and a.id_articulo=' + sgrid.fields[0].asString ;
        PQueryADO(ModuloBD.qSS,s,'o','Edición Artículo:seleccionando max secuencia');
        s:='select u.Abrev from Unidad u where u.Id_unidad='+ModuloBD.qSS.fieldbyname('id_unid_receta').asString;
        ModuloBD.qSS_QueryArt.sql.add(s);

        ModuloBD.qSS_QueryArt.open;
        unidad.clear;

        while not ModuloBD.qSS_QueryArt.eof do begin
          Unidad.items.add(ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').Asstring);
          Unidad.text:=ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').Asstring;
          FrmRecetas.sgingredientes.rows[FrmRecetas.sgingredientes.row].strings[4]:=ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').Asstring;
          ModuloBD.qSS_QueryArt.Next;
        end;

        FrmRecetas.sgingredientes.Col:=3;
        FrmRecetas.sgingredientes.SetFocus;
      end;

      if (FrmRecetas.sgingredientes.rows[FrmRecetas.sgingredientes.row].strings[0]='R') then begin
        ModuloBD.qSS_QueryArt.sql.clear;
        s:= 'select UnidProd from SubReceta'
          + ' where id_subreceta= '
          + sgrid.fields[0].asString;
        PQueryADO(ModuloBD.qSS,s,'o','Edición Artículo:seleccionando max secuencia');
        s:='select u.Abrev from Unidad u where u.Id_unidad='+ModuloBD.qSS.fieldbyname('unidprod').asString;
        ModuloBD.qSS_QueryArt.sql.add(s);

        ModuloBD.qSS_QueryArt.open;
        unidad.clear;

        while not ModuloBD.qSS_QueryArt.eof do begin
          Unidad.items.add(ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').Asstring);
          Unidad.text:=ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').Asstring;
          FrmRecetas.sgingredientes.rows[FrmRecetas.sgingredientes.row].strings[4]:=ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').Asstring;

          ModuloBD.qSS_QueryArt.Next;
        end;
      end;
    end;
    FrmRecetas.SwOk:=True;
    FrmMArtprod.close;

 //---------------------------------------------
  end else if (_FrmERecetas) then begin
    with FrmERecetas do begin
      FrmERecetas.sgingredientes.rows[FrmERecetas.sgingredientes.row].strings[1]:=sgrid.fields[0].asString;
      FrmERecetas.sgingredientes.rows[FrmERecetas.sgingredientes.row].strings[2]:=sgrid.fields[1].asString;
      if (FrmERecetas.sgingredientes.rows[FrmERecetas.sgingredientes.row].strings[0]='I') then begin
        ModuloBD.qSS_QueryArt.sql.clear;
        s:= ' select c.id_unid_receta from conversion_unid c, articulo a '
          + ' where a.Id_articulo=c.Id_articulo '
          + ' and a.id_articulo=' + sgrid.fields[0].asString ;
        PQueryADO(ModuloBD.qSS,s,'o','Edición Artículo:seleccionando max secuencia');
        s:='select u.Abrev from Unidad u where u.Id_unidad='+
        ModuloBD.qSS.fieldbyname('id_unid_receta').asString;
        ModuloBD.qSS_QueryArt.sql.add(s);
        ModuloBD.qSS_QueryArt.open;
        unidad.clear;

        while not ModuloBD.qSS_QueryArt.eof do begin
          Unidad.items.add(ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').Asstring);
          Unidad.text:=ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').Asstring;
          FrmERecetas.sgingredientes.rows[FrmERecetas.sgingredientes.row].strings[4]:=ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').Asstring;

          ModuloBD.qSS_QueryArt.Next;
        end;
      end;
    end;
    FrmMArtprod.close;
//----------------------------------------------
  end else if _FormAGProductos then begin
    with FormAGProductos do begin
       s:='select id_articulo from artprov where id_articulo = '+FrmMArtprod.qSS_QARtId_articulo.AsString
            +' and id_proveedor = '+FormActualizaProv.Id;
       ModuloBD.qSS_QProducto.Close;
       ModuloBD.qSS_QProducto.SQL.Clear;
       ModuloBD.qSS_QProducto.SQL.Add(s);
       ModuloBD.qSS_QProducto.Open;

       If ModuloBD.qSS_QProducto.FieldByName('id_articulo').AsString <> '' then
            ShowMessage('Este artículo ya fue asociado')
       else begin
                 ModuloBD.qSS_QProducto.Close;
                 ModuloBD.qSS_QProducto.sql.Clear;
                 ModuloBD.qSS_QProducto.sql.Add('insert into artprov(id_articulo,id_proveedor,precio)'
                                    + 'values(' + FrmMArtprod.qSS_QARtId_articulo.AsString + ','
                                    + FormActualizaProv.Id + ','
                                    + FrmMArtprod.qSS_QARtULTPRECIO.AsString + ')');
                 ModuloBD.qSS_QProducto.ExecSQL;
       end;
       ModuloBD.qSS_QProducto.Close;
    end;
    FrmMArtprod.Close;
//-------------------------------------------------
  end else if _FormProd then begin
    with FormProd do begin
      ModuloBD.qSS_QProducto.Close;
      ModuloBD.qSS_QProducto.sql.Clear;
      ModuloBD.qSS_QProducto.sql.Add('insert into artprov(id_articulo,id_proveedor,precio)'
        + 'values(' + FrmMArtprod.qSS_QARtId_articulo.AsString + ','
        + FormEProv.Id_Prov + ','
        + FrmMArtprod.qSS_QARtULTPRECIO.AsString + ')');
      ModuloBD.qSS_QProducto.ExecSQL;
      ModuloBD.qSS_QProducto.Close;
    end;
    FrmMArtprod.Close;

//-----------------------------------------------
  end else begin if (_FrmConsumoDirecto) then begin
    with FrmConsumoDirecto do begin
      sgingredientes.rows[sgingredientes.row].strings[1]:=sgrid.fields[0].asString;
      sgingredientes.rows[sgingredientes.row].strings[2]:=sgrid.fields[1].asString;

      if (sgingredientes.rows[sgingredientes.row].strings[0]='I') then begin
        s:= ' (select c.id_unid_inventario from conversion_unid c, articulo a '
          + ' where a.Id_articulo=c.Id_articulo '
          + ' and a.nombre="' + sgrid.fields[1].asString +'"      )';
        PQueryADO(ModuloBD.qSS,s,'o','Edición Artículo:seleccionando max secuencia');

        ModuloBD.qSS_QueryArt.sql.clear;
        ModuloBD.qSS_QueryArt.sql.add('select u.Abrev from Unidad u where u.Id_unidad = '
          + modulobd.qSS.fieldbyname('id_unid_inventario').asString);
        ModuloBD.qSS_QueryArt.open;
        unidad.clear;
        while not ModuloBD.qSS_QueryArt.eof do begin
          Unidad.items.add(ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').Asstring);
          Unidad.text:=ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').Asstring;
          sgingredientes.rows[sgingredientes.row].strings[4]:=
          ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').Asstring;
          ModuloBD.qSS_QueryArt.Next;
        end;
      end;
    end;

    FrmMArtprod.close;

 //-------------------------------------------------------
  end else if (_FrmNotaajuste) then begin
    with FrmNotaAjuste do begin
      SgIngredientes.Rows[SgIngredientes.Row].strings[0]:=qSS_QARtId_articulo.AsString;
      SgIngredientes.Rows[SgIngredientes.Row].strings[1]:=qSS_QARtNombre.AsString;

      //si es credito cantidad, precio, debito use unid compra
      If (TipoNotaAjuste=NOTA_CREDITO) or  (TipoNotaAjuste=NOTA_DEBITO)then begin
          SgIngredientes.rows[SgIngredientes.Row].strings[3]:=Format('%12.2f',[qSS_QARtUltPrecio.Asfloat]);
      end else begin   // sino, use la unid de inventario
        s:='select invxcompra from articulo,conversion_unid where articulo.id_articulo='+qSS_QARtId_articulo.AsString+' and articulo.id_articulo=conversion_unid.id_articulo';
        PQueryADO(MODULOBD.qSS,s,'o','NotaAjusteArt');
        If not MODULOBD.qSS.eof then
          invxcompra:=ModuloBD.qSS.fieldbyname('invxcompra').asfloat
        else
          invxcompra:=StrToFloat('1.0');
        SgIngredientes.rows[SgIngredientes.Row].strings[3]:=Format('%12.2f',[qSS_QARtPrecio.AsFloat]);//Ultimo PPP. 25/04/2008. Alex
        PRECIO_ORIGINAL[SgIngredientes.Row].id_prod:=qSS_QARtId_articulo.AsString;
        PRECIO_ORIGINAL[SgIngredientes.Row].Precio:=Format('%12.2f',[qSS_QARtPrecio.AsFloat]);
     end;

      Sw:=True;

       //si es credito cantidad, precio, debito use unid compra
      If (TipoNotaAjuste=NOTA_CREDITO) or  (TipoNotaAjuste=NOTA_DEBITO)then begin
        ModuloBD.qSS_Qlee.close;
        ModuloBD.qSS_Qlee.SQL.Clear;
        ModuloBD.qSS_Qlee.SQL.add('select * from conversion_unid c,unidad u '
        +' where c.id_articulo='+qSS_QARtId_articulo.AsString+' and id_unid_compra=id_unidad'); //id es un parametro
        ModuloBD.qSS_Qlee.Open;
      end else begin  // sino, use la unid de inventario
        ModuloBD.qSS_Qlee.close;
        ModuloBD.qSS_Qlee.SQL.Clear;
        ModuloBD.qSS_Qlee.SQL.add('select * from conversion_unid c,unidad u '
          +' where c.id_articulo='+qSS_QARtId_articulo.AsString+' and id_unid_inventario=id_unidad'); //id es un parametro
        ModuloBD.qSS_Qlee.Open;
      end;

      SgIngredientes.Rows[SgIngredientes.Row].strings[4]:=Qleenombre.AsString;
      qSS_qart.close;
      qSS_qart.open;
      SgIngredientes.Col:=1;
      Imp1:=qSS_QARtImpuesto1.AsFloat;
      Imp2:=qSS_QARtImpuesto2.AsFloat;
      Precio:=qSS_QARtUltPrecio.AsFloat;
    end;

    FrmMArtprod.Close;
//---------------------------------------------------
  end else if (_frmGuias) then begin
      elprecio:=Format('%12.2f',[qSS_QARtUltPrecio.AsFloat]);

    If frmGuias.NuevoConBoton then begin

      s:=' SELECT'
       +' `unidad`.`ABREV`'
       +' FROM `articulo`'
       +' Inner Join `conversion_unid` ON `articulo`.`ID_ARTICULO` = `conversion_unid`.`ID_ARTICULO`'
       +' Inner Join `unidad` ON `conversion_unid`.`ID_UNID_COMPRA` = `unidad`.`ID_UNIDAD`'
       +' WHERE'
       +' `articulo`.`ID_ARTICULO` = '+qSS_QARtId_articulo.AsString;
      PQueryADO(ModuloBD.qSS,s,'o','Edición Artículo:seleccionando max secuencia');

      abrev:='';
      If not ModuloBD.qSS.eof then begin
        abrev:= ModuloBD.qSS.fieldbyname('abrev').asstring;
      end;


      If (trim(frmGuias.SG1.cells[0,0])='') then begin
        frmGuias.SG1.cells[0,0]:=qSS_QARtId_articulo.AsString;
        frmGuias.SG1.cells[1,0]:=qSS_QARtNombre.AsString+' ['+abrev+']';
        frmGuias.SG1.cells[2,0]:='0.00';
        frmGuias.SG1.cells[3,0]:='0.00';
        frmGuias.SG1.cells[4,0]:='1';
        frmGuias.SG1.cells[5,0]:=elprecio;
      end else begin
        frmGuias.SG1.col:=0;
        for i:=0 to frmGuias.SG1.RowCount-1 do begin
          frmGuias.SG1.Row:=i;
        end;

        If (trim(frmGuias.SG1.cells[0,frmGuias.SG1.Row])<>'') then begin
          frmGuias.SG1.RowCount:=frmGuias.SG1.RowCount+1;
          frmGuias.SG1.row:=frmGuias.SG1.RowCount-1;
        end;
        frmGuias.SG1.cells[0,frmGuias.SG1.RowCount-1]:=qSS_QARtId_articulo.AsString;
        frmGuias.SG1.cells[1,frmGuias.SG1.RowCount-1]:=qSS_QARtNombre.AsString+' ['+abrev+']';
        frmGuias.SG1.cells[2,frmGuias.SG1.RowCount-1]:='0.00';
        frmGuias.SG1.cells[3,frmGuias.SG1.RowCount-1]:='0.00';
        frmGuias.SG1.cells[4,frmGuias.SG1.RowCount-1]:='1';
        frmGuias.SG1.cells[5,frmGuias.SG1.RowCount-1]:=elprecio;
      end;
    end else begin
        frmGuias.SG1.cells[0,frmGuias.SG1.row]:=qSS_QARtId_articulo.AsString;
        frmGuias.SG1.cells[1,frmGuias.SG1.row]:=qSS_QARtNombre.AsString+' ['+abrev+']';
        frmGuias.SG1.cells[2,frmGuias.SG1.row]:='0.00';
        frmGuias.SG1.cells[3,frmGuias.SG1.row]:='0.00';
        frmGuias.SG1.cells[4,frmGuias.SG1.row]:='1';
        frmGuias.SG1.cells[5,frmGuias.SG1.row]:=elprecio;
    end;
//-------------------------------------------------------
    frmGuias.SG1.Col:=4;
    frmGuias.CalcTotales;
    frmguias.SG1.Col:=5;
    FrmMArtprod.Close;

  end else if (_frmNuevaGuia) then begin
      s:=' SELECT'
       +' `unidad`.`ABREV`'
       +' FROM `articulo`'
       +' Inner Join `conversion_unid` ON `articulo`.`ID_ARTICULO` = `conversion_unid`.`ID_ARTICULO`'
       +' Inner Join `unidad` ON `conversion_unid`.`ID_UNID_COMPRA` = `unidad`.`ID_UNIDAD`'
       +' WHERE'
       +' `articulo`.`ID_ARTICULO` =  '''+qSS_QARtId_articulo.AsString+'''';
      PQueryADO(ModuloBD.qSS,s,'o','Edición Artículo:seleccionando max secuencia');

      abrev:='';
      If not ModuloBD.qSS.eof then begin
        abrev:= ModuloBD.qSS.fieldbyname('abrev').asstring;
      end;

      elprecio:=Format('%12.2f',[qSS_QARtUltPrecio.AsFloat]);

    If frmNuevaGuia.NuevoConBoton then begin
      If (trim(frmNuevaGuia.SG1.cells[0,0])='') then begin
        frmNuevaGuia.SG1.cells[0,0]:=qSS_QARtId_articulo.AsString;
        frmNuevaGuia.SG1.cells[1,0]:=qSS_QARtNombre.AsString+' ['+abrev+']';
        frmNuevaGuia.SG1.cells[2,0]:='0.00';
        frmNuevaGuia.SG1.cells[3,0]:='0.00';
        frmNuevaGuia.SG1.cells[4,0]:='1';
        frmNuevaGuia.SG1.cells[5,0]:=elprecio;
      end else begin
        frmNuevaGuia.SG1.RowCount:=frmNuevaGuia.SG1.RowCount+1;
        frmNuevaGuia.SG1.cells[0,frmNuevaGuia.SG1.RowCount-1]:=qSS_QARtId_articulo.AsString;
        frmNuevaGuia.SG1.cells[1,frmNuevaGuia.SG1.RowCount-1]:=qSS_QARtNombre.AsString+' ['+abrev+']';
        frmNuevaGuia.SG1.cells[2,frmNuevaGuia.SG1.RowCount-1]:='0.00';
        frmNuevaGuia.SG1.cells[3,frmNuevaGuia.SG1.RowCount-1]:='0.00';
        frmNuevaGuia.SG1.cells[4,frmNuevaGuia.SG1.RowCount-1]:='1';
        frmNuevaGuia.SG1.cells[5,frmNuevaGuia.SG1.RowCount-1]:=elprecio;
      end;
    end else begin
        frmNuevaGuia.SG1.cells[0,frmNuevaGuia.SG1.row]:=qSS_QARtId_articulo.AsString;
        frmNuevaGuia.SG1.cells[1,frmNuevaGuia.SG1.row]:=qSS_QARtNombre.AsString+' ['+abrev+']';
        frmNuevaGuia.SG1.cells[2,frmNuevaGuia.SG1.row]:='0.00';
        frmNuevaGuia.SG1.cells[3,frmNuevaGuia.SG1.row]:='0.00';
        frmNuevaGuia.SG1.cells[4,frmNuevaGuia.SG1.row]:='1';
        frmNuevaGuia.SG1.cells[5,frmNuevaGuia.SG1.row]:=elprecio;
    end;

    frmNuevaGuia.SG1.Col:=4;

    frmNuevaGuia.CalcTotales;
    frmNuevaGuia.SG1.Col:=4;
    FrmMArtprod.Close;

  end
  else begin
    s:='SELECT id_receta FROM articulo WHERE id_articulo='+qSS_QART.FieldByName('id_articulo').AsString;
    PQueryADO(ModuloBD.qSS_QLeerReceta,s,'o','Consulta receta');
    if ModuloBD.qSS_QLeerReceta.fieldbyname('id_receta').asinteger <> 0 then
      begin
        FrmEArticulos.chkArticuloElaborado.Checked:=True;
        //FrmEArticulos.cbxRecetas.KeyValue:=FrmEArticulos.QLeerReceta.FieldByName('id_receta').AsString;
        FrmEArticulos.cbxRecetas.Enabled:=True;
        FrmEArticulos.cbxRecetas.Color:=clWindow;
      end
      else begin
        FrmEArticulos.chkArticuloElaborado.Checked:=False;
        FrmEArticulos.cbxRecetas.Enabled:=False;
        FrmEArticulos.cbxRecetas.Color:=clBtnFace;
      end;
      FrmEArticulos.showmodal;
  end;

  FrmEArticulos.destroy;
end;

end;

procedure TFrmMArtProd.BtnSalirClick(Sender: TObject);
begin

   If _frmGuias then frmGuias.articulos_salir:=true;
   If _frmNuevaGuia then frmNuevaGuia.articulos_salir:=true;

   close;
end;

procedure TFrmMArtProd.sgridKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin

  if (Key = VK_RETURN) then
      FrmMArtprod.sgridDblClick(sender);

end;

procedure TFrmMArtProd.EPatronExit(Sender: TObject);
begin
  inherited;
  if EPatron.text <> '' then
  begin
    qSS_QArt.filtered:=true;
    qSS_QArt.filter:='Nombre='+#39+EPatron.text+'*'+#39;
  end
  else
    qSS_QArt.filtered:=false;
end;

procedure TFrmMArtProd.RadioButton2Click(Sender: TObject);
begin
  inherited;
  chkActivosClick(sender);
end;

procedure TFrmMArtProd.RadioButton1Click(Sender: TObject);
begin
  inherited;
  chkActivosClick(sender);
end;

procedure TFrmMArtProd.EPatronChange(Sender: TObject);
var
  s:string;
begin
  inherited;
  s:='SELECT id_articulo, nombre, descripcion,precio,Impuesto1,Impuesto2,UltPrecio,activo,'
        +' CASE WHEN ID_RECETA = NULL THEN ''NO'' ELSE ''SI'' END as Elaborado '
        +' FROM articulo WHERE id_artpadre is null AND nombre LIKE ''%'+EPatron.text+'%'' '
        +' ORDER BY nombre';
  qSS_QArt.SQL.Clear;
  qSS_QArt.SQL.Add(s);
  qSS_QArt.Open;
  sgrid.Refresh;
end;

procedure TFrmMArtProd.EPatronKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
if (Key = VK_RETURN) then
     sgrid.SetFocus;
end;

procedure TFrmMArtProd.Ayuda1Click(Sender: TObject);
begin
Application.HelpJump('ejemplo');
end;

procedure TFrmMArtProd.QARtCalcFields(DataSet: TDataSet);
begin
  inherited;
end;
//****************************************************************************//
procedure TFrmMArtProd.chkActivosClick(Sender: TObject);
begin
  inherited;

  chkElaboradosClick(Sender);
  Exit;

  qSS_Qart.close;

  If chkActivos.checked = true then begin
    qSS_QArt.sql.Clear;

    If RadioButton1.Checked then
      qSS_QArt.SQL.add('select id_articulo, nombre, descripcion,precio,Impuesto1,Impuesto2,UltPrecio,activo, '
    +'CASE WHEN ID_RECETA = NULL THEN ''NO'' ELSE ''SI'' END as Elaborado '
      +'FROM articulo order by id_articulo')
    else
      qSS_QArt.SQL.add('select id_articulo, nombre, descripcion,precio,Impuesto1,Impuesto2,UltPrecio,activo, '
      +'CASE WHEN ID_RECETA = NULL THEN ''NO'' ELSE ''SI'' END as Elaborado '
      +'FROM articulo order by Nombre');

    qSS_QArt.open;
  end
  else begin
    qSS_QArt.sql.Clear;

    If RadioButton1.Checked then
      qSS_QArt.SQL.add('select id_articulo, nombre, descripcion,precio,Impuesto1,Impuesto2,UltPrecio,activo, '
     +'CASE WHEN ID_RECETA = NULL THEN ''NO'' ELSE ''SI'' END as Elaborado '
      +'FROM articulo where activo=1 and id_artpadre is null order by id_articulo')
    else
      qSS_QArt.SQL.add('select id_articulo, nombre, descripcion,precio,Impuesto1,Impuesto2,UltPrecio,activo, '
      +'CASE WHEN ID_RECETA = NULL THEN ''NO'' ELSE ''SI'' END as Elaborado '
      +'FROM articulo where activo=1 and id_artpadre is null order by Nombre');

    qSS_QArt.open;
  end;

end;
//****************************************************************************//
procedure TFrmMArtProd.chkElaboradosClick(Sender: TObject);
begin
  inherited;

  qSS_Qart.close;

  //MUESTRA SOLO ELABORADOS Y
  If (chkElaborados.checked = True) and (chkActivos.checked = True) then
  begin
    qSS_QArt.sql.Clear;

    If RadioButton1.Checked=True then
      qSS_QArt.SQL.add('select id_articulo, nombre, descripcion,precio,Impuesto1,Impuesto2,UltPrecio,activo, '
      +'CASE WHEN ID_RECETA = NULL THEN ''NO'' ELSE ''SI'' END as Elaborado '
      +'FROM articulo '
      +'WHERE id_receta<>'''' and id_artpadre is null '
      +'ORDER BY id_articulo')
    else
      qSS_QArt.SQL.add('select id_articulo, nombre, descripcion,precio,Impuesto1,Impuesto2,UltPrecio,activo, '
      +'CASE WHEN ID_RECETA = NULL THEN ''NO'' ELSE ''SI'' END as Elaborado '
      +'FROM articulo '
      +'WHERE id_receta<>'''' and id_artpadre is null '
      +'ORDER BY nombre');

    qSS_QArt.open;
  end;

  If (chkElaborados.checked = True) and (chkActivos.checked = False) then
  begin
    qSS_QArt.sql.Clear;

    If RadioButton1.Checked=True then
      qSS_QArt.SQL.add('select id_articulo, nombre, descripcion,precio,Impuesto1,Impuesto2,UltPrecio,activo, '
      +'CASE WHEN ID_RECETA = NULL THEN ''NO'' ELSE ''SI'' END as Elaborado '
      +'FROM articulo '
      +'WHERE activo=1 and id_receta<>"" and id_artpadre is null '
      +'ORDER BY id_articulo')
    else
      qSS_QArt.SQL.add('select id_articulo, nombre, descripcion,precio,Impuesto1,Impuesto2,UltPrecio,activo, '
      +'CASE WHEN ID_RECETA = NULL THEN ''NO'' ELSE ''SI'' END as Elaborado '
      +'FROM articulo '
      +'WHERE activo=1 and id_receta<>'''' and id_artpadre is null '
      +'ORDER BY nombre');

    qSS_QArt.open;
  end;

  //*******//

  If (chkElaborados.checked = False) and (chkActivos.checked = True) then
  begin
    qSS_QArt.sql.Clear;

    If RadioButton1.Checked=True then
      qSS_QArt.SQL.add('select id_articulo, nombre, descripcion,precio,Impuesto1,Impuesto2,UltPrecio,activo, '
      +'CASE WHEN ID_RECETA = NULL THEN ''NO'' ELSE ''SI'' END as Elaborado '
      +'FROM articulo '
      +'ORDER BY id_articulo')
    else
      qSS_QArt.SQL.add('select id_articulo, nombre, descripcion,precio,Impuesto1,Impuesto2,UltPrecio,activo, '
      +'CASE WHEN ID_RECETA = NULL THEN ''NO'' ELSE ''SI'' END as Elaborado '
      +'FROM articulo '
      +'ORDER BY nombre');

    qSS_QArt.open;
  end;

  If (chkElaborados.checked = False) and (chkActivos.checked = False) then
  begin
    qSS_QArt.sql.Clear;

    If RadioButton1.Checked=True then
      qSS_QArt.SQL.add('select id_articulo, nombre, descripcion,precio,Impuesto1,Impuesto2,UltPrecio,activo, '
      +'CASE WHEN ID_RECETA = NULL THEN ''NO'' ELSE ''SI'' END as Elaborado '
      +'FROM articulo '
      +'WHERE activo=1 and id_artpadre is null '
      +'ORDER BY id_articulo')
    else
      qSS_QArt.SQL.add('select id_articulo, nombre, descripcion,precio,Impuesto1,Impuesto2,UltPrecio,activo, '
      +'CASE WHEN ID_RECETA = NULL THEN ''NO'' ELSE ''SI'' END as Elaborado '
      +'FROM articulo '
      +'WHERE activo=1 and id_artpadre is null '
      +'ORDER BY nombre');

    qSS_QArt.open;
  end;

end;
//****************************************************************************//
end.
