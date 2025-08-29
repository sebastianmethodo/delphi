unit UFrmSubRecetas;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Grids, Mask,DecGral,SndKey32, DBGrids, Db,  shared, Data.Win.ADODB,
  cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus,
  cxButtons;

type
  TFrmSubRecetas = class(TForm)
    Label3: TLabel;
    enombre: TEdit;
    Label4: TLabel;
    edescripcion: TEdit;
    SgIngredientes: TStringGrid;
    BtnAgregar: TcxButton;
    Unidad: TComboBox;
    BtnEliminar: TcxButton;
    Label1: TLabel;
    CostoTotal: TLabel;
    LblCosto: TLabel;
    LblCostoPorcion: TLabel;
    CostoPorcion: TLabel;
    EPorciones: TEdit;
    BtnAceptar: TcxButton;
    BtnSalir: TcxButton;
    CbUnidProd: TComboBox;
    LblUProd: TLabel;
    Label2: TLabel;
    Button2: TcxButton;
    Eunidad: TLabel;
    chkActivarCodigoBarra: TCheckBox;
    grpCodigoBarra: TGroupBox;
    lblCodigo: TLabel;
    txtCodigo: TEdit;
    btnEnter: TcxButton;
    chkIngresarCantidad: TCheckBox;
    GroupBox2: TGroupBox;
    tSSArticulo: TADOTable;
    tSSArticuloID_ARTICULO: TAutoIncField;
    tSSArticuloNOMBRE: TWideStringField;
    tSSArticuloprecio: TBCDField;
    tSSArticuloSINICIAL: TFloatField;
    tSSArticuloSMIN: TFloatField;
    tSSArticuloSMAX: TFloatField;
    tSSArticuloID_BODEGA: TIntegerField;
    tSSArticuloID_GRUPO: TIntegerField;
    tSSArticuloDESCRIPCION: TWideStringField;
    tSSArticuloSFINAL: TFloatField;
    tSSArticuloPERIODO: TIntegerField;
    tSSArticuloMARCA: TIntegerField;
    tSSArticuloIMPUESTO1: TFloatField;
    tSSArticuloIMPUESTO2: TFloatField;
    tSSArticuloactivo: TIntegerField;
    tSSArticuloULTPRECIO: TFloatField;
    tSSArticuloID_RECETA: TIntegerField;
    tSSArticulocostoini: TBCDField;
    tSSArticulocostoini_anterior: TBCDField;
    tSSArticuloid_artpadre: TIntegerField;
    tSSArticuloCODIGO_BARRA_UCOMPRA: TWideStringField;
    tSSArticuloCODIGO_BARRA_UINVENTARIO: TWideStringField;
    tSSArticuloDIAS_REFRIGERADO: TIntegerField;
    tSSArticuloDIAS_DESCONGELACION: TIntegerField;
    tSSArticuloDIAS_CONGELACION: TIntegerField;
    tSSArticuloDIAS_SECO: TIntegerField;
    tSSArticulocodigo_softland: TWideStringField;
    tSSArticuloflete: TBCDField;
    tSSArticuloTRANSFORMADO: TIntegerField;
    tSSArticuloreduce_imp: TIntegerField;
    tSSArticuloSUBIDA_CLOUD: TIntegerField;
    tSSArticuloELIMINADO: TIntegerField;
    tSSArticuloDIAS_VENCIMIENTO: TIntegerField;
    tSSArticuloFECHA_CREACION: TDateField;
    procedure BtnAgregarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure UnidadChange(Sender: TObject);
    procedure SgIngredientesSelectCell(Sender: TObject; Col, Row: Integer;
      var CanSelect: Boolean);
    procedure SgIngredientesKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure MePorcionesExit(Sender: TObject);
    procedure EPorcionesExit(Sender: TObject);
    procedure BtnEliminarClick(Sender: TObject);
    procedure BtnAceptarClick(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
    procedure EUnidadChange(Sender: TObject);
    procedure CbUnidProdChange(Sender: TObject);
    procedure EPrecioChange(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure enombreKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Button2Click(Sender: TObject);
    procedure EPorcionesKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure chkActivarCodigoBarraClick(Sender: TObject);
    procedure txtCodigoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure chkIngresarCantidadClick(Sender: TObject);
    procedure btnEnterClick(Sender: TObject);
    procedure enombreExit(Sender: TObject);
    function Text2BD(S:String):String;
    procedure edescripcionExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    SwOk:Boolean;
  end;
procedure ActualizaTotales;
function IngredientesValidos(SG:TStringGrid):boolean;

var
  FrmSubRecetas: TFrmSubRecetas;

implementation

uses Main, UFrmMArticulos, DmBD, UReceta, UFrmMrecetas, UFrmMSubRecetas, UFrmAyuda;

{$R *.DFM}


procedure TFrmSubRecetas.BtnAgregarClick(Sender: TObject);
begin
  if (sgingredientes.rows[sgingredientes.row].strings[0]<>'') then
   begin
      sgingredientes.rowcount:=sgingredientes.rowcount+1;
      sgingredientes.row:=sgingredientes.row+1;
      SgIngredientes.col:=0;
      SgIngredientes.SetFocus;
   end;
end;

procedure TFrmSubRecetas.FormActivate(Sender: TObject);
var sg:TStringList;
begin
 Sg := TStringList.Create;
  with sg do begin
        Add('Código');
        Add('Nombre');
        Add('Cantidad');
        Add('Unidad');
        Add('Total');
  end;
  sgingredientes.Rows[0]:=sg;
  sg.free;
  LlenarCombo(cbunidProd,'Unidad','Abrev');
  CbUnidProd.itemindex:=0;
  SwOk:=False;
  with ModuloBD.qSS do
    begin
    SQL.clear;
    SQL.Add('select id_unidad from Unidad where Abrev='''+CbUnidProd.text+'''');
    open;
    eunidad.caption:=Fieldbyname('id_unidad').asString;
    close;
    end;
end;

procedure TFrmSubRecetas.UnidadChange(Sender: TObject);
Var costo,imp1,imp2:real;
    CantReceta,PrecioArtIni,InvXCompra,RecetaXInv:Real;
    Entero:Integer;
    SwEntero,Sw2:Boolean;
    Largo:Integer;
    Cantidad:String;
    Numero,Code:Integer;
begin
  if sgingredientes.rows[sgingredientes.row].strings[2] = '' then
     exit; //Si no se ha ingresado cantidad
  Entero:=1;
  SwEntero:=True;
  Largo:=(Length(sgingredientes.rows[sgingredientes.row].strings[2]));
  while (Entero<=Largo) and SwEntero do
   begin
      Cantidad:=sgingredientes.rows[sgingredientes.row].strings[2][Entero];
      if (Cantidad <> '.') and (Cantidad <> ',') then
       begin
          Val(Cantidad,Numero,Code);
          if (Code <> 0) then
            SwEntero:=False
          else
            Inc(Entero);
       end
      else
        Inc(Entero);
   end;//while
   if SwEntero=False then
     begin
       ShowMessage('Ingrese sólo números');
       SgIngredientes.Col:=SgIngredientes.Col-1;
       sgingredientes.rows[sgingredientes.row].strings[2]:='';
       SgIngredientes.SetFocus;
     end
   else
    if (sgingredientes.rows[sgingredientes.row].strings[0] <> '')
        and (sgingredientes.rows[sgingredientes.row].strings[1] <> '') then
     begin
        CantReceta:=StrToFLoat(sgingredientes.rows[sgingredientes.row].strings[2]);
        with ModuloBD.qSS_QueryArt do
         begin
            sql.clear;
            sql.add(' select a.impuesto1,a.impuesto2,a.id_articulo, c.InvXCompra,c.RecetaXInv,c.invxutilizable, a.Precio from conversion_unid c, articulo a '
            + ' where a.Id_articulo=c.Id_articulo '
            + ' and a.id_articulo=' + sgingredientes.rows[sgingredientes.row].strings[0]
            );
            open;
            imp1:=Fieldbyname('impuesto1').AsFloat/100;
            imp2:=Fieldbyname('impuesto2').AsFloat/100;
            InvXCompra:=Fieldbyname('InvXCompra').AsFloat;
if USA_DESPERDICIO then
     if Fieldbyname('invxutilizable').AsFloat=0 Then
        RecetaXInv:=Fieldbyname('RecetaXInv').AsFloat
     Else
        RecetaXInv:=Fieldbyname('invxutilizable').AsFloat
Else
          RecetaXInv:=Fieldbyname('RecetaXInv').AsFloat;

            PrecioArtIni:=Fieldbyname('Precio').AsFloat;
            close;
            //costo:=(1+imp2)*CantReceta*(PrecioArtIni)/(RecetaXInv*InvXCompra);
            costo:=CantReceta*(PrecioArtIni)/(RecetaXInv);
            sgingredientes.rows[sgingredientes.row].strings[4]:=Format('%12.2f',[Costo]);
         end;
        ActualizaTotales;
        if chkActivarCodigoBarra.Checked then begin
            sgingredientes.rowcount:=sgingredientes.rowcount+1;
            sgingredientes.row:=sgingredientes.row+1;
            SgIngredientes.col:=4;
            txtCodigo.SetFocus;
        end
        else begin
            SgIngredientes.col:=2;
            BtnAgregar.SetFocus;
        end;

     end;
end;

procedure TFrmSubRecetas.sgingredientesSelectCell(Sender: TObject; Col,
  Row: Integer; var CanSelect: Boolean);
begin
  //if sgingredientes.rows[sgingredientes.row].strings[5]='' then
    case Col of
    0: sgingredientes.options:=[goEditing,goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine,goTabs];
    1: sgingredientes.options:=[goEditing,goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine,goTabs];
    2: sgingredientes.options:=[goEditing,goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine,goTabs];
    3: begin
          sgingredientes.options:=[goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine,goTabs];
          if SwOk then
            FrmSubRecetas.UnidadChange(Sender);
       end;
    else
       sgingredientes.options:=[goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine,goTabs];
    end;
end;

procedure TFrmSubRecetas.sgingredientesKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
  Sw:Boolean;
  SwSub:Boolean;
  Sw2:Boolean;
  Code,I:Integer;
  Entero,Largo,Numero:Integer;
  SwEntero:Boolean;
  Cantidad,s:String;
  float:extended;
  errorresul:integer;
begin
   SwOk:=False;
   Sw:=False;
   SwSub:=False;
   Sw2:=False;
   if  (Key in [VK_TAB]) then
    begin
       if (sgingredientes.col=0) and (sgingredientes.rows[sgingredientes.row].strings[0]<>'') then
            begin
               Val(sgingredientes.rows[sgingredientes.row].strings[0],I,Code);
               if Code <> 0 then
                 begin
                   ShowMessage('Código debe ser Numérico');
                   sgingredientes.Col:=4;
                   sgingredientes.rows[sgingredientes.row].strings[0]:='';
                 end
               else
                begin
                   tSSArticulo.Open;
                   tSSArticulo.First;
                   While (not tSSArticulo.Eof) and (Sw=False) do
                    begin
                       if (StrToInt(sgingredientes.rows[sgingredientes.row].strings[0])) = (tSSArticuloId_articulo.Value) then
                        begin
                          sgingredientes.rows[sgingredientes.row].strings[1]:=tSSArticulo.FieldValues['Nombre'];
                          Sw:=True;
                          SwOk:=True;
                        end
                       else
                         tSSArticulo.Next;
                    end;
                   if Sw=True then
                     begin
                       ModuloBD.qSS_QueryArt.sql.clear;
                       ModuloBD.qSS_QueryArt.sql.add('SELECT u.abrev'
                       +' FROM articulo a, conversion_unid cu, Unidad u'
                       +' WHERE a.nombre='''+sgingredientes.rows[sgingredientes.row].strings[1]+''' AND'
                       +' a.id_articulo=cu.id_articulo AND'
                       +' cu.id_unid_receta = u.id_unidad');

                       ModuloBD.qSS_QueryArt.open;
                       unidad.clear;
                       while not ModuloBD.qSS_QueryArt.eof do
                        begin
                         Unidad.items.add(ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').Asstring);
                         Unidad.text:=ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').Asstring;
                         sgingredientes.rows[sgingredientes.row].strings[3]:=ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').Asstring;
                         ModuloBD.qSS_QueryArt.Next;
                        end;
                       ModuloBD.qSS_QueryArt.Close;
                     end;//if sw=true
                   SgIngredientes.col:=1;
                   SgIngredientes.SetFocus;
                end;//else if code <> 0 then
            end;// if (sgingredientes.col=0) then
       if (sgingredientes.col=1) and (sgingredientes.rows[sgingredientes.row].strings[1] <> '') then
        begin
           s:='select id_articulo,nombre  from articulo a '
             +'where a.nombre=''' + sgingredientes.rows[sgingredientes.row].strings[1]+'''';
           PQueryADO(ModuloBD.qSS,s,'o','Edición Artículo');
           if not MOduloBd.qSS.eof then begin
             sgingredientes.rows[sgingredientes.row].strings[0]:=MOduloBd.qSS.fieldByName('id_articulo').asstring;
             sgingredientes.rows[sgingredientes.row].strings[1]:=MOduloBd.qSS.fieldByName('nombre').asstring;

             s:= 'select c.id_unid_receta from conversion_unid c, articulo a '
               + 'where a.Id_articulo=c.Id_articulo '
               + 'and a.id_articulo=' + sgingredientes.rows[sgingredientes.row].strings[0] ;
             PQueryADO(ModuloBD.qSS,s,'o','Edición Artículo');
             s:= 'select u.Abrev from Unidad u where u.Id_unidad ='
               + ModuloBD.qSS.fieldbyname('id_unid_receta').asString;
             PQueryADO(ModuloBD.qSSArt,s,'o','Edición Artículo');
             sgingredientes.rows[sgingredientes.row].strings[3]:=ModuloBD.qSSArt.FieldByName('Abrev').asstring;
             exit;
           end;

           if (Sw=False) then
            begin
              SgIngredientes.Cells[4,Sgingredientes.Row]:='';
              FrmMArticulos.Epatron.text:= sgingredientes.rows[sgingredientes.row].strings[1];
              FrmMArticulos.RadioButton2.Checked:=True;
              {Inhabilitando botones del MENU }

              // 14/09/2023
              VALIDA_SINICIAL := True;

              if CREACION_ARTICULOS_DOC=False then
              begin

                 FrmMArticulos.Nuevo.Enabled:=False;
                 FrmMArticulos.Editar.Enabled:=False;
                 FrmMArticulos.Borrar.Enabled:=False;
                 FrmMArticulos.Nuevo1.Enabled:=False;
                 FrmMArticulos.Editar1.Enabled:=False;
                 FrmMArticulos.Borrar1.Enabled:=False;

              end
              else if CREACION_ARTICULOS_DOC=true then
                begin

                 VALIDA_SINICIAL := False;
                 FrmMArticulos.Nuevo.Enabled:=True;
                 FrmMArticulos.Editar.Enabled:=False;
                 FrmMArticulos.Borrar.Enabled:=False;
                 FrmMArticulos.Nuevo1.Enabled:=True;
                 FrmMArticulos.Editar1.Enabled:=False;
                 FrmMArticulos.Borrar1.Enabled:=False;

                end;

              {------------------------------------}
              FrmMArticulos.ShowModal;
              FrmMArticulos.close;
            end;
           SgIngredientes.col:=1;
           SgIngredientes.SetFocus;
        end
       else
         if (sgingredientes.col=1) and (sgingredientes.rows[sgingredientes.row].strings[1] ='') then
          begin
            //SgIngredientes.Col:=0;
            SgIngredientes.Cells[4,Sgingredientes.Row]:='';
            FrmMArticulos.ShowModal;
            FrmMArticulos.close;

            if sgingredientes.rows[sgingredientes.row].strings[1]<>'' then
              begin
                SgIngredientes.Col:=1;
                 SwOk:=True;
              end
            else
            SgIngredientes.Col:=0;
            SgIngredientes.SetFocus;
          end;
       if (sgingredientes.col=2) and (sgingredientes.rows[sgingredientes.row].strings[2] <> '') then
        begin
          //Validando punto flotante
          Entero:=1;
          SwEntero:=True;
          Largo:=(Length(sgingredientes.rows[sgingredientes.row].strings[2]));
          while (Entero<=Largo) and SwEntero do
           begin
              Cantidad:=sgingredientes.rows[sgingredientes.row].strings[2][Entero];
              if (Cantidad <> '.') {and (Cantidad <> ',')} then
               begin
                  Val(Cantidad,Numero,Code);
                  if (Code <> 0) then
                    SwEntero:=False
                  else
                    Inc(Entero);
               end
              else
                Inc(Entero);
           end;//while
           if SwEntero=False then
             begin
               ShowMessage('Ingrese sólo números y sin coma');
               SgIngredientes.Col:=1;
               sgingredientes.rows[sgingredientes.row].strings[2]:='';
               SgIngredientes.SetFocus;
             end
           else
              if (SwEntero) and (sgingredientes.rows[sgingredientes.row].strings[0] <> '')
              and (sgingredientes.rows[sgingredientes.row].strings[1] <> '') then
                    UnidadChange(Sender)
            else
              if (sgingredientes.rows[sgingredientes.row].strings[0]= '') then
                begin
                  ShowMessage('Ingrese Código');
                  SgIngredientes.Col:=0;
                  SgIngredientes.SetFocus;
                end
              else
                if (sgingredientes.rows[sgingredientes.row].strings[1]= '') then
                  begin
                    ShowMessage('Ingrese Nombre');
                    SgIngredientes.Col:=0;
                    SgIngredientes.SetFocus;
                  end;
        end
       else
        // Validación para evitar el Floating Point - by Alex.
        val(sgingredientes.rows[sgingredientes.row].strings[2], float, ErrorResul);

        if (sgingredientes.col=2)and(ErrorResul <> 0) then
                begin
                   ShowMessage('Error, debe ingresar la cantidad ');
                   SgIngredientes.Col:=1;
                   SgIngredientes.SetFocus;
                end;

        if (sgingredientes.col=2)and(StrToFloat(sgingredientes.rows[sgingredientes.row].strings[2]) <= 0) then
                begin
                   ShowMessage('Error, la cantidad no puede ser menor o igual a cero');
                   SgIngredientes.Col:=1;
                   SgIngredientes.SetFocus;
                end;


        //------------ Fin validación

        if (sgingredientes.col=3) and (sgingredientes.rows[sgingredientes.row].strings[3]='') then
         begin
           ShowMessage('Ingrese Correctamente los Datos');
           sgingredientes.rows[sgingredientes.row].strings[0]:='';
           sgingredientes.rows[sgingredientes.row].strings[1]:='';
           sgingredientes.rows[sgingredientes.row].strings[2]:='';
           SgIngredientes.Col:=0;
           SgIngredientes.SetFocus;
         end;
        if (sgingredientes.col=2) and (sgingredientes.rows[sgingredientes.row].strings[3]='') then
         begin
           ShowMessage('Ingrese Correctamente los Datos');
           sgingredientes.rows[sgingredientes.row].strings[0]:='';
           sgingredientes.rows[sgingredientes.row].strings[1]:='';
           sgingredientes.rows[sgingredientes.row].strings[2]:='';
           SgIngredientes.Col:=0;
           SgIngredientes.SetFocus;
         end;
    end;//if ((Key in [VK_TAB]) then
end;

procedure ActualizaTotales;
var
 i,cod:integer;
 RCostoTotal, RCostoPorcion:Real;
 f:extended;
begin
  val(FrmSubRecetas.EPorciones.text,f,cod);
  If cod<>0 then begin
    showmessage('Porción inválida');
    FrmSubRecetas.EPorciones.SetFocus;
    exit;
  end;

  If StrToFloat(FrmSubRecetas.EPorciones.text)=0 then begin
    showmessage('Porción no puede ser Cero');
    FrmSubRecetas.EPorciones.SetFocus;
    exit;
  end;


  RCostoTotal:=0;
  for i:=1 to FrmSubRecetas.sgingredientes.rowcount-1 do
  begin
    if FrmSubRecetas.sgingredientes.rows[i].strings[4] <> '' then
       RCostoTotal:=RCostoTotal+StrToFloat(FrmSubRecetas.sgingredientes.rows[i].strings[4]);
  end;
  RCostoPorcion:=RCostoTotal/StrToFloat(FrmSubRecetas.EPorciones.text);
  FrmSubRecetas.CostoPorcion.caption:=Format('%12.2f',[RCostoPorcion]);
  FrmSubRecetas.CostoTotal.caption:=Format('%12.2f',[RCostoTotal]);
  //FrmSubRecetas.PorcCosto.caption:=Format('%6.2f',[RCostoTotal*100/StrToFloat(FrmSubRecetas.Eprecio.text)]);
end;

procedure TFrmSubRecetas.MePorcionesExit(Sender: TObject);
begin
  ActualizaTotales;
end;

procedure TFrmSubRecetas.EPorcionesExit(Sender: TObject);
begin
  ActualizaTotales;
end;

procedure TFrmSubRecetas.BtnEliminarClick(Sender: TObject);
var i:integer;
begin
    for i:= sgingredientes.row to sgingredientes.rowcount -1 do
     begin
          sgingredientes.rows[i]:=sgingredientes.rows[i+1];
     end;
    if SgIngredientes.RowCount > 2 then
        SgIngredientes.RowCount:=SgIngredientes.RowCount-1;
    ActualizaTotales;
    Sgingredientes.Col:=0;
    Sgingredientes.SetFocus;
end;

procedure TFrmSubRecetas.BtnAceptarClick(Sender: TObject);
var
   i,id_receta,Code:integer;
   l:Real;
   FCreacion,FModificacion:String;
begin

  SetFormats;
  FormatSettings.ShortDateFormat:='YYYY-MM-DD';
  FormatSettings.DateSeparator := '-';
  
  If trim(enombre.text)='' then begin
    showmessage('Debe especificar el nombre de la SubReceta.');
    exit;
  end;

  If trim(sgIngredientes.Cells[0,1])='' then begin
    showmessage('Debe especificar al menos un articulo.');
    exit;
  end;

  if EUnidad.caption = '' then
  begin
       showmessage('Elija unidad de producción');
       CbUnidProd.SetFocus
  end
  else
  begin
  for i:=1 to SgIngredientes.RowCount - 1 do
     begin
          if ((sgingredientes.Rows[i].strings[0]<>'') and (sgingredientes.Rows[i].strings[1]<>''))
          and ((sgingredientes.Rows[i].strings[2]<>'') and (sgingredientes.Rows[i].strings[3]<>''))
           then
             begin
                val(sgingredientes.Rows[i].strings[0],l,code);
                if code <> 0 then
                begin
                     showmessage('El código debe ser numérico');
                     exit;
                end;
             end;
     end;
     for i:=1 to SgIngredientes.RowCount - 1 do
     begin
          if ((sgingredientes.Rows[i].strings[0]<>'') and (sgingredientes.Rows[i].strings[1]<>''))
          and ((sgingredientes.Rows[i].strings[2]<>'') and (sgingredientes.Rows[i].strings[3]<>''))
           then
             begin
                val(sgingredientes.Rows[i].strings[2],l,code);
                if (code <> 0) then
                begin
                     showmessage('Existe error en Cantidad de Artículo, debe ser numérico y mayor que cero');
                     exit;
                end;
             end;
     end;

  FCreacion:=DateToStr(Date);
  FModificacion:=DateToStr(Date);
  if ((eNombre.text='')) then
    begin
      showmessage('Ingrese nombre Subreceta');
      enombre.setfocus;
      exit;
    end;
  if ((eporciones.text='') or (eporciones.text='0')) then
  begin
    showmessage('Ingrese Nº Porciones');
    eporciones.setfocus;
    exit;
  end;
  //VALIDA INGREDIENTES ANTES DE CONTINUAR
  if not IngredientesValidos(SGIngredientes) then exit;

  with ModuloBD.qSS do
  begin
  SQL.clear;
  SQL.Add('select nombre from Subreceta where upper(nombre)='''+UpperCase(enombre.text)+'''');
  open;
  if  not eof then
    begin
      showmessage('SubReceta existente');
      if FrmSubRecetas.Visible=true then
        enombre.setfocus;
    end
  else
    begin
    SQL.clear;
    SQL.Add('insert into Subreceta (nombre, descripcion,porciones,FCreacion,FModificacion, CostoPorcion,Precio,UnidProd) values ('''
                    +enombre.text+''','''+edescripcion.text+''','
                    +eporciones.text+','''
                    +FCreacion+''','''
                    +FModificacion+''','
                    +CostoPorcion.Caption+','
                    +'0,'
                    +EUnidad.caption+')');
    execsql;
    SQL.clear;
    Sql.add('select id_subreceta from subreceta where nombre='''+enombre.text+'''');
    open;
    Id_receta:=Fieldbyname('id_subreceta').asinteger;
    for i:=1 to sgingredientes.RowCount-1 do
    begin
       SQL.clear;
       if (sgingredientes.Rows[i].strings[1] <> '') then
       begin
          SQL.Add('insert into Subreceta_ingrediente(Id_subreceta,id_articulo,cantidad,unidad,costo) values ('
                        +IntToStr(Id_receta)+','
                        +sgingredientes.Rows[i].strings[0]+','
                        +sgingredientes.Rows[i].strings[2]+','''
                        +sgingredientes.Rows[i].strings[3]+''','
                        +sgingredientes.Rows[i].strings[4]
                        +')');
          execsql;
       end;//if
    end;//for
    close;
    end;
  end;

 frmSubRecetas.close;
 FrmMSubRecetas.FormActivate(sender);

end;
end;

procedure TFrmSubRecetas.BtnSalirClick(Sender: TObject);
begin
  FrmSubRecetas.close;
end;

procedure TFrmSubRecetas.EUnidadChange(Sender: TObject);
begin
if (eunidad.caption <> '') then
  with ModuloBD.qSS do
    begin
    SQL.clear;
    SQL.Add('select Abrev from Unidad where id_unidad='+eunidad.caption);
    open;
    CbUnidProd.itemindex:=CbUnidProd.items.indexof(Fieldbyname('Abrev').asString);
    end;
end;

procedure TFrmSubRecetas.CbUnidProdChange(Sender: TObject);
begin
  with ModuloBD.qSS do
    begin
    SQL.clear;
    SQL.Add('select id_unidad from Unidad where Abrev='''+CbUnidProd.text+'''');
    open;
    eunidad.caption:=Fieldbyname('id_unidad').asString;
    close;
    end;
end;

procedure TFrmSubRecetas.EPrecioChange(Sender: TObject);
begin
  ActualizaTotales;
end;

procedure TFrmSubRecetas.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) then SendKeys('{TAB}', false);
end;

procedure TFrmSubRecetas.enombreKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if (Key = VK_RETURN) then
    SendKeys('{TAB}', false);
end;

procedure TFrmSubRecetas.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
//  Action := caFree;
  _FrmSubRecetas:=false;
end;

procedure TFrmSubRecetas.Button2Click(Sender: TObject);
begin
//Application.HelpJump('subrecetas');
  Application.CreateForm(TFrmAyuda,FrmAyuda);
  FrmAyuda.ShowModal;
  FrmAyuda.Destroy;
end;

Function IngredientesValidos(SG:TStringGrid):boolean;
var i,Code,ID:integer;
begin
   IngredientesValidos:=true;
   for i:=1 to SG.RowCount-1 do begin
   if ((SG.Rows[i].strings[0]='') And
      (SG.Rows[i].strings[1]='') And
      (SG.Rows[i].strings[2]='') And
      (SG.Rows[i].strings[3]='') And
      (SG.Rows[i].strings[4]='')) then
      //Sg.RowCount:=Sg.RowCount-1
    else
   if ((SG.Rows[i].strings[0]='') or
      (SG.Rows[i].strings[1]='') or
      (SG.Rows[i].strings[2]='') or
      (SG.Rows[i].strings[3]='') or
      (SG.Rows[i].strings[4]='')) then begin
      Showmessage('Ingrediente: '+ SG.Rows[i].strings[0]
      +' con información incompleta');
      IngredientesValidos:=false;
      exit;
   end;

     if (SG.Rows[i].strings[0]<>'') then begin
         Val(SG.Rows[i].strings[0],ID,Code);
         if (Code=0) then begin
             with ModuloBD.qSS3 do begin
                 sql.clear;
                 sql.add('select nombre from articulo where id_articulo='
                   +IntToStr(ID));
                 open;
                 if not eof then begin
                   if (fieldbyname('nombre').asString<>
                     SG.Rows[i].strings[1]) then begin
                     showmessage('Código: '+IntToStr(ID)+' no coincide con Nombre: '
                        +SG.Rows[i].strings[1]);
                     IngredientesValidos:=false;
                   end;
                 end
                 else  begin
                   showmessage('No se pudo encontrar Articulo con Código: '+ IntToStr(ID));
                   IngredientesValidos:=false;
                 end;

             end;
         end;
     end;


   end;

end;

procedure TFrmSubRecetas.EPorcionesKeyPress(Sender: TObject;
  var Key: Char);
begin
  If not (key in ['0'..'9',chr(8),chr(46)]) then key:=chr(0);
end;

procedure TFrmSubRecetas.FormShow(Sender: TObject);
begin
  _FrmSubRecetas:=true;
end;

procedure TFrmSubRecetas.chkActivarCodigoBarraClick(Sender: TObject);
begin
  if chkActivarCodigoBarra.Checked=True then
  begin
    grpCodigoBarra.Enabled:=True;
    lblCodigo.Enabled:=True;
    txtCodigo.Enabled:=True;
    btnEnter.Enabled:=True;
    chkIngresarCantidad.Enabled:=True;
    txtCodigo.SetFocus;
  end
  else
  begin
    grpCodigoBarra.Enabled:=False;
    lblCodigo.Enabled:=False;
    txtCodigo.Enabled:=False;
    btnEnter.Enabled:=False;
    chkIngresarCantidad.Enabled:=False;
  end;
end;

procedure TFrmSubRecetas.txtCodigoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Ord(Key)=13 then
     btnEnterClick(Sender);
end;

procedure TFrmSubRecetas.chkIngresarCantidadClick(Sender: TObject);
begin
    txtCodigo.SetFocus;
end;

procedure TFrmSubRecetas.btnEnterClick(Sender: TObject);
var
  sql:string;
  cantidad:string;
  I,Code:integer;
  F:extended;
  NombreArticulo:string;
begin
  //BUSCAR EL CODIGO DE BARRA
  sql:='SELECT id_articulo, nombre FROM articulo '
      +'WHERE codigo_barra_ucompra='''+Trim(txtCodigo.Text)+'''';
  PQueryADO(ModuloBD.qSS_QBarra,sql,'o','Consulta código de barra');
  if ModuloBD.qSS_QBarra.Eof then
  begin
    Application.MessageBox('¡Código de barra no existe!','Error',MB_ICONERROR);
    cantidad:='';
    txtCodigo.Text:='';
    txtCodigo.SetFocus;
    Exit;
  end;

  //SI ES QUE HAY QUE INGRESAR CANTIDAD AL TIRO
  if chkIngresarCantidad.Checked=True then
  begin
    Code:=1;
    NombreArticulo:=ModuloBD.qSS_QBarra.FieldByName('nombre').AsString;
    while Code<>0 do
    begin
      cantidad:= InputBox('BackOffice', NombreArticulo+' - Ingrese cantidad : ', '');
      Val(Trim(cantidad), F, Code);
      //BOTON ESCAPE
      if cantidad='' then
      begin
        Code:=0;
        txtCodigo.Text:='';
        txtCodigo.SetFocus;
        Exit;
      end;
      //VALIDAR CANTIDAD
      if Code <> 0 then
        MessageDlg('¡Ingrese una cantidad válida!',mtError, [mbOk], 0);
    end;
  end;

  SGIngredientes.Row:=SGIngredientes.RowCount-1;
  SGIngredientes.Col:=0;
  SGIngredientes.Cells[SGIngredientes.Col,SGIngredientes.Row]:=ModuloBD.qSS_QBarra.FieldByName('id_articulo').AsString;
  SendKeys('{TAB}', false);
  SendKeys('{TAB}', false);



  if cantidad<>'' then
    SGIngredientes.Cells[2,SGIngredientes.Row]:=Trim(Cantidad)
  else
    SGIngredientes.Cells[2,SGIngredientes.Row]:='1';

  SGIngredientes.SetFocus;
  txtCodigo.Text:='';

end;

function TFrmSubRecetas.Text2BD(S:String):String;
var
  I,Largo:Integer;
  M:Char;
  Palabra:String;
begin
   Palabra:='';
   I:=1;
   Largo:=Length(S);
   while (I <= Largo) do
    begin
      M:=S[I];
      if ((((Ord(M)>=33) and (Ord(M)<=41) and (Ord(M)<>37)) or ((Ord(M)>=58) and (Ord(M)<=64))) or (((Ord(M)>=91) and (Ord(M)<=96)) or ((M='¿') or (M='¡'))) or
         (((Ord(M)>=123) and (Ord(M)<=163)) or ((Ord(M)>=166) and (Ord(M)<=208)))) or ((((Ord(M)>=210) and (Ord(M)<=240)) or ((Ord(M)>=242) and (Ord(M)<=254)))) then
        begin
           Palabra:=M+Palabra;
           Delete(S,I,1); //Borra del String S, la Posicion I un caracter
           Dec(Largo);  //Disminuye el Tamaño(Cifra) del String S
        end
       else
        Inc(I);
    end;
   Text2BD:=S;
end;

procedure TFrmSubRecetas.enombreExit(Sender: TObject);
begin
     Enombre.Text:=Trim(Text2BD(Enombre.Text));
end;

procedure TFrmSubRecetas.edescripcionExit(Sender: TObject);
begin
    edescripcion.Text:=Trim(Text2BD(edescripcion.Text));
end;

end.

