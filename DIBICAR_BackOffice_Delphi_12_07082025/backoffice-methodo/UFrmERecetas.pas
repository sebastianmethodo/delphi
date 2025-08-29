unit UFrmERecetas;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  CHILDWIN, Grids, StdCtrls, Buttons, Db, DBGrids, DBCtrls, DecGral,
  DMBD, math,
  ComCtrls, SHARED, Sndkey32, Data.Win.ADODB, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmERecetas = class(TForm)
    EAceptar: TcxButton;
    Id_receta: TEdit;
    idr: TLabel;
    Eprecio: TEdit;
    Label5: TLabel;
    Label6: TLabel;
    SgIngredientes: TStringGrid;
    BtnAgregar: TcxButton;
    Button2: TcxButton;
    ER_Volver: TcxButton;
    CostoPorcion: TLabel;
    Label1: TLabel;
    lblCosto: TLabel;
    CostoTotal: TLabel;
    LblMargen: TLabel;
    Label4: TLabel;
    PorcCosto: TLabel;
    Margen: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Enombre: TEdit;
    EPorciones: TEdit;
    edescripcion: TEdit;
    Unidad: TComboBox;
    Label7: TLabel;
    txtRendimiento: TEdit;
    Label8: TLabel;
    Txt_PorcenVariacion: TEdit;
    chkActivarCodigoBarra: TCheckBox;
    grpCodigoBarra: TGroupBox;
    lblCodigo: TLabel;
    txtCodigo: TEdit;
    btnEnter: TcxButton;
    chkIngresarCantidad: TCheckBox;
    chk_stock: TCheckBox;
    Chk_produccion: TCheckBox;
    PrecioNeto: TLabel;
    Label9: TLabel;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    tSSSubReceta: TADOTable;
    tSSTUnidad: TADOTable;
    tSSSubRecetaID_SUBRECETA: TAutoIncField;
    tSSSubRecetaNOMBRE: TWideStringField;
    tSSSubRecetaDESCRIPCION: TWideStringField;
    tSSSubRecetaFCREACION: TDateField;
    tSSSubRecetaFMODIFICACION: TDateField;
    tSSSubRecetaporciones: TBCDField;
    tSSSubRecetaCOSTOPORCION: TFloatField;
    tSSSubRecetaUNIDPROD: TIntegerField;
    tSSSubRecetaPRECIO: TFloatField;
    tSSSubRecetaSUBIDA_CLOUD: TIntegerField;
    tSSSubRecetaELIMINADO: TIntegerField;
    tSSTUnidadID_UNIDAD: TIntegerField;
    tSSTUnidadNOMBRE: TWideStringField;
    tSSTUnidadABREV: TWideStringField;
    tSSTUnidadSUBIDA_CLOUD: TIntegerField;
    tSSTUnidadELIMINADO: TIntegerField;
    chk_receta_rancho: TCheckBox;
    procedure EAceptarClick(Sender: TObject);
    procedure UnidadChange(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure EPorcionesChange(Sender: TObject);

    procedure SgIngredientesKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure EprecioExit(Sender: TObject);
    procedure BtnAgregarClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure EPorcionesExit(Sender: TObject);
    procedure ER_VolverClick(Sender: TObject);
    procedure SgIngredientesMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure SgIngredientesSelectCell(Sender: TObject; Col, Row: Integer;
      var CanSelect: Boolean);
    procedure EprecioKeyPress(Sender: TObject; var Key: Char);
    procedure EPorcionesKeyPress(Sender: TObject; var Key: Char);
    procedure txtRendimientoKeyPress(Sender: TObject; var Key: Char);
    procedure chkActivarCodigoBarraClick(Sender: TObject);
    procedure txtCodigoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnEnterClick(Sender: TObject);
    procedure chkIngresarCantidadClick(Sender: TObject);
    procedure SgIngredientesKeyPress(Sender: TObject; var Key: Char);
    procedure EnombreExit(Sender: TObject);
    function Text2BD(S: String): String;
    procedure edescripcionExit(Sender: TObject);
  private
    { Private declarations }
  public
    SwOk: Boolean;
    si: TStringList;
    procedure ER_ActualizaTotales;
    Function FnIngRecetasOK(SG: TStringGrid): Boolean;

    { Public declarations }
  end;

var
  FrmERecetas: TFrmERecetas;

implementation

uses Main, UFrmMSubRecetas, UFrmMrecetas, UFrmMArticulos, UReceta;

var
  FrmRecetas: TFrmRecetas;
  CantReceta, Total: Double;
  GRow, GCol: Integer;
  ingrediente: TStrings;
  TotalReceta: real;

{$R *.DFM}

Function TFrmERecetas.FnIngRecetasOK(SG: TStringGrid): Boolean;
var
  i, Code, ID: Integer;
begin
  FnIngRecetasOK := true;
  for i := 1 to SG.RowCount - 1 do
    if (Trim(SG.Rows[i].strings[0]) <> '') and
      (Trim(SG.Rows[i].strings[1]) <> '') then
    begin
      if (SG.Rows[i].strings[0] = 'I') then
      begin
        Val(SG.Rows[i].strings[1], ID, Code);
        if (Code = 0) then
        begin
          with ModuloBD.qSS3 do
          begin
            sql.clear;
            sql.add('select nombre from articulo where id_articulo=' +
              IntToStr(ID));
            open;
            if not eof then
            begin
              if (fieldbyname('nombre').asString <> SG.Rows[i].strings[2]) then
              begin
                showmessage('Código: ' + IntToStr(ID) +
                  ' no coincide con Nombre: ' + SG.Rows[i].strings[2]);
                FnIngRecetasOK := false;
              end;
            end
            else
            begin
              showmessage('No se pudo encontrar Articulo con Código: ' +
                IntToStr(ID));
              FnIngRecetasOK := false;
            end;
          end;
        end;
      end;
      if (SG.Rows[i].strings[0] = 'R') then
      begin
        Val(SG.Rows[i].strings[1], ID, Code);
        if (Code = 0) then
        begin
          with ModuloBD.qSS3 do
          begin
            sql.clear;
            sql.add('select nombre from SubReceta where id_subreceta=' +
              IntToStr(ID));
            open;
            if not eof then
            begin
              if (fieldbyname('nombre').asString <> SG.Rows[i].strings[2]) then
              begin
                showmessage('Código: ' + IntToStr(ID) +
                  ' no coincide con Nombre: ' + SG.Rows[i].strings[2]);
                FnIngRecetasOK := false;
              end;
            end
            else
            begin
              showmessage('No se pudo encontrar Articulo con Código: ' +
                IntToStr(ID));
              FnIngRecetasOK := false;
            end;
          end;
        end;
      end;
    end;
end;

procedure TFrmERecetas.EAceptarClick(Sender: TObject);
var

  i, Id_receta, chk_elab, chk_producc: Integer;
  S, receta_rancho: string;

begin

   for i := 1 to SgIngredientes.rowcount - 1 do begin

      if (SgIngredientes.Rows[i].strings[1] <> '') then begin

         if (SgIngredientes.Rows[i].strings[5] = '') then begin

            ShowMessage('El articulo "'+SgIngredientes.Rows[i].strings[1]+'-'+SgIngredientes.Rows[i].strings[2]+'" tiene el costo en blanco. Verifiquelo');
            exit;

         end;

      end;

   end;

   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';
   FormatSettings.DateSeparator   := '-';

   if Trim(FrmERecetas.Id_receta.text) = '' then begin

      showmessage('Falta el ID de receta.');
      FrmERecetas.Id_receta.setfocus;
      exit;

   end;

   if   chk_stock.Checked
   then chk_elab := 1
   else chk_elab := 0;

   if   Chk_produccion.Checked
   then chk_producc := 1
   else chk_producc := 0;

   if   chk_receta_rancho.Checked
   then receta_rancho := '1'
   else receta_rancho := '0';

   if Trim(Enombre.text) = '' then begin

      showmessage('Indique el nombre de la receta.');
      FrmERecetas.Enombre.setfocus;
      exit;

   end;

   if Trim(FrmERecetas.EPorciones.text) = '' then begin

      showmessage('Falta el numero de porciones.');
      FrmERecetas.EPorciones.text := '1';
      FrmERecetas.EPorciones.setfocus;
      exit;

   end;

   if Trim(FrmERecetas.Eprecio.text) = '' then begin

      showmessage('Debe indicar el Precio.');
      FrmERecetas.Eprecio.setfocus;
      exit;

   end;

   S := 'INSERT INTO operador_transaccion (ID_OPERADOR, LOGIN, ID_TIPO_REGISTRO, FECHA, OBSERVACION, HORA) VALUES ('
       + IntToStr(operador) + ','
       + '''' + MainForm.Login + ''','
       + '999,'
       + '''' + fechabd(date) + ''','
       + '''Receta (Antes Edicion): ' + FrmERecetas.Id_receta.text + '-' + Trim(Enombre.text) + ' Articulos: ' + si.text + ''','
       + '''' + TimeToStr(time) + ''')';

   PQueryADO(ModuloBD.qSS, S, 'e', 'Edicion de Receta');

   with ModuloBD.qSS do begin

      Id_receta := StrToInt(FrmERecetas.Id_receta.text);

      if   not FnIngRecetasOK(SgIngredientes)
      then exit;

      sql.clear;
      sql.add('delete from receta_ingrediente where estado=1 and id_receta='+IntToStr(Id_receta));
      execsql;

      sql.clear;
      sql.add('update receta set fmodificacion=''' + fechabd(date) + ''','
             +'Nombre=''' + StringReplace(Trim(Enombre.text), chr(34), '', [rfReplaceAll]) + ''','
             +'Descripcion=''' + StringReplace(Trim(edescripcion.text), chr(34), '', [rfReplaceAll]) + ''','
             +'CostoPorcion=' + CostoPorcion.Caption + ','
             +'Porciones=' + EPorciones.text + ','
             +'Precio=' + Eprecio.text + ','
             +'Subida_cloud= 0,'
             +'stock=' + IntToStr(chk_elab) + ','
             +'produccion=' + IntToStr(chk_producc) + ','
             +'variacion_costo= ' + Format('%12.2f', [StrToFloat(Txt_PorcenVariacion.text) / 100]) + ','
             +'id_comision=''' + ID_COMISION_CENTRALIZADO + ''','
             +'centralizado=2, '
             +'receta_rancho=' + receta_rancho
             +' where Id_receta=''' + IntToStr(Id_receta) + '''');
      execsql;

      si.clear;

      for i := 1 to SgIngredientes.RowCount - 1 do begin

         sql.clear;

         if (SgIngredientes.Rows[i].strings[1] <> '') then begin

            if   (SgIngredientes.Rows[i].strings[0] = 'I')
            then sql.add('insert into receta_ingrediente(Id_receta, id_articulo, cantidad, unidad, costo, id_comision, centralizado) values ('
                        + IntToStr(Id_receta) + ','
                        + SgIngredientes.Rows[i].strings[1] + ','
                        + SgIngredientes.Rows[i].strings[3] + ','
                        + '''' + SgIngredientes.Rows[i].strings[4] + ''','
                        + SgIngredientes.Rows[i].strings[5] + ','
                        + '''' + ID_COMISION_CENTRALIZADO + ''','
                        + '2)'
                        )

            else sql.add('insert into receta_ingrediente(Id_receta, id_subreceta, cantidad, unidad, costo, id_comision, centralizado) values ('
                        + IntToStr(Id_receta) + ','
                        + SgIngredientes.Rows[i].strings[1] + ','
                        + SgIngredientes.Rows[i].strings[3] + ','
                        + '''' + SgIngredientes.Rows[i].strings[4] + ''','
                        + SgIngredientes.Rows[i].strings[5] + ','
                        + '''' + ID_COMISION_CENTRALIZADO + ''','
                        + '2)'
                        );

            execsql;

            si.add('Cod.Art:' + SgIngredientes.Rows[i].strings[1] + ' Cant:' + SgIngredientes.Rows[i].strings[3] + '/');

         end;

      end;

      S := 'INSERT INTO operador_transaccion (ID_OPERADOR, LOGIN, ID_TIPO_REGISTRO, FECHA, OBSERVACION, HORA) VALUES ('
          + IntToStr(operador) + ','
          + '''' + MainForm.Login + ''','
          + '999,'
          + '''' + fechabd(date) + ''','
          + '''Receta (Despues Edicion): ' + IntToStr(Id_receta) + '-' + Trim(Enombre.text) + ' ' + si.text + ''','
          + '''' + TimeToStr(time) + ''')';

      PQueryADO(ModuloBD.qSS, S, 'e', 'Edicion de Receta');

      close;

      Modalresult := 1;

      FrmMRecetas.qSS_Query1.active := false;
      FrmMRecetas.qSS_Query1.active := true;

   end;

end;

procedure TFrmERecetas.ER_ActualizaTotales;
var
  i: Integer;
  RCostoTotal, RCostoPorcion, Precio: real;
  PNeto: real;
begin
  RCostoTotal := 0;

  If Trim(FrmERecetas.Eprecio.text) <> '' then
    Precio := StrToFloat(FrmERecetas.Eprecio.text)
  else
    Precio := 0;

  for i := 1 to FrmERecetas.SgIngredientes.RowCount - 1 do
  begin
    if FrmERecetas.SgIngredientes.Rows[i].strings[5] <> '' then
      RCostoTotal :=Roundto( RCostoTotal + StrToFloat(FrmERecetas.SgIngredientes.Rows[i]
        .strings[5]),-2);
  end;

  RCostoPorcion := RCostoTotal / StrToFloat(FrmERecetas.EPorciones.text);
  FrmERecetas.CostoPorcion.Caption := Format('%12.2f', [RCostoPorcion]);
  FrmERecetas.CostoTotal.Caption := Format('%12.0f', [RCostoTotal]);
  // frmERecetas.Margen.caption:=Format('%12.2f',[(Precio/((gIVA/100)+1))-RCostoTotal]);

  If (RCostoTotal > 0) and (Precio > 0) then
    // FrmeRecetas.PorcCosto.caption:=Format('%6.2f',[RCostoTotal*100/((Precio/((gIVA/100)+1))-RCostoTotal)])
    FrmERecetas.PorcCosto.Caption :=
      Format('%12.2f', [100 - ((((Precio / ((gIVA / 100) + 1)) - RCostoTotal) *
      100) / (Precio / ((gIVA / 100) + 1)))])
  else
    FrmERecetas.PorcCosto.Caption := '0';

  PNeto := StrToFloat(Eprecio.text);
  PNeto := PNeto / ((gIVA / 100) + 1);
  PrecioNeto.Caption := Format('%12.2f', [PNeto]);

  // BY HSB
  FrmERecetas.Margen.Caption := Format('%12.2f', [PNeto - RCostoTotal]);

end;

procedure TFrmERecetas.UnidadChange(Sender: TObject);

Var
  costo: real;
  CantReceta, imp1, imp2: real;
  Entero: Integer;
  SwEntero: Boolean;
  Largo: Integer;
  Cantidad: String;
  Numero, Code: Integer;
begin
  if SgIngredientes.Rows[SgIngredientes.Row].strings[3] = '' then
    exit; // Si no se ha ingresado cantidad
  Entero := 1;
  SwEntero := true;
  Largo := (Length(SgIngredientes.Rows[SgIngredientes.Row].strings[3]));
  while (Entero <= Largo) and SwEntero do
  begin
    Cantidad := SgIngredientes.Rows[SgIngredientes.Row].strings[3][Entero];
    if (Cantidad <> '.') { and (Cantidad <> ',') } then
    begin
      Val(Cantidad, Numero, Code);
      if (Code <> 0) then
        SwEntero := false
      else
        Inc(Entero);
    end
    else
      Inc(Entero);
  end;
  if SwEntero = false then
  begin
    showmessage('Ingrese sólo números');
    SgIngredientes.Col := SgIngredientes.Col - 1;
    SgIngredientes.Rows[SgIngredientes.Row].strings[3] := '';
    SgIngredientes.setfocus;
  end
  else if (SgIngredientes.Rows[SgIngredientes.Row].strings[0] <> '') and
    (SgIngredientes.Rows[SgIngredientes.Row].strings[1] <> '') and
    (SgIngredientes.Rows[SgIngredientes.Row].strings[2] <> '') then
  begin
    CantReceta := StrToFloat(SgIngredientes.Rows[SgIngredientes.Row]
      .strings[3]);
    if (SgIngredientes.Rows[SgIngredientes.Row].strings[0] = 'I') then
      with ModuloBD.qSS_QueryArt do
      begin
        sql.clear;
        sql.add(' select a.impuesto1,a.impuesto2,a.id_articulo, c.InvXCompra,c.RecetaXInv,c.invxutilizable, a.Precio from conversion_unid c, articulo a '
          + ' where a.Id_articulo=c.Id_articulo ' + ' and a.id_articulo=' +
          SgIngredientes.Rows[SgIngredientes.Row].strings[1]);
        open;
        // Agrego artículo a la receta
        imp1 := fieldbyname('impuesto1').asInteger / 100;
        imp2 := fieldbyname('impuesto2').asInteger / 100;
        { TODO : Costo Neto Receta }
        // costo:=(1+imp2)*CantReceta*Fieldbyname('Precio').AsFloat/(Fieldbyname('RecetaXInv').AsFloat*Fieldbyname('InvXCompra').AsFloat);
        // costo:=CantReceta*Fieldbyname('Precio').AsFloat/(Fieldbyname('RecetaXInv').AsFloat);
        if USA_DESPERDICIO then
          costo := CantReceta * fieldbyname('Precio').AsFloat /
            (fieldbyname('invxutilizable').AsFloat)
        Else
          costo := CantReceta * fieldbyname('Precio').AsFloat /
            (fieldbyname('RecetaXInv').AsFloat);


           // BY HSB modificado 28/04/2022
            if costo=0 then begin
              ShowMessage('El costo esta en 0. verifiquelo!');
              SgIngredientes.Rows[SgIngredientes.row].strings[1]:='';
              SgIngredientes.Rows[SgIngredientes.row].strings[2]:='';
              SgIngredientes.Rows[SgIngredientes.row].strings[3]:='';
              SgIngredientes.Rows[SgIngredientes.row].strings[4]:='';
              SgIngredientes.Rows[SgIngredientes.row].strings[5]:='';

              SgIngredientes.Col := 0;
              exit;
            end;

        SgIngredientes.Rows[SgIngredientes.Row].strings[5] :=
          Format('%12.2f', [costo]);
        // sgingredientes.rowcount:=sgingredientes.rowcount+1;
        close;
      end;
    if (SgIngredientes.Rows[SgIngredientes.Row].strings[0] = 'R') then
      with ModuloBD.qSS_QueryArt do
      begin
        sql.clear;
        sql.add(' select * from SubReceta where id_subreceta=' +
          SgIngredientes.Rows[SgIngredientes.Row].strings[1]);
        open;
        // Agrego artículo a la receta
        costo := CantReceta * FnCostoSubSubReceta
          (StrToInt(SgIngredientes.Rows[SgIngredientes.Row].strings[1]));
        SgIngredientes.Rows[SgIngredientes.Row].strings[5] :=
          Format('%12.2f', [costo]);
        close;
      end;
    ER_ActualizaTotales;
    SgIngredientes.Col := 3;
    BtnAgregar.setfocus;
  end;

end;

procedure TFrmERecetas.FormActivate(Sender: TObject);
var
  i: Integer;
begin
  if Trim(FrmERecetas.Eprecio.text) <> '' then
    ER_ActualizaTotales;

end;

procedure TFrmERecetas.EPorcionesChange(Sender: TObject);
begin
  if Trim(FrmERecetas.Eprecio.text) <> '' then
    ER_ActualizaTotales;
end;

procedure TFrmERecetas.SgIngredientesKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Sw: Boolean;
  SwSub: Boolean;
  Sw2: Boolean;
  Code, i: Integer;
  Entero, Largo, Numero, FilaActual, j, cont: Integer;
  SwEntero: Boolean;
  Cantidad, S: String;
  float: extended;
  errorresul: Integer;
  Inserto: Boolean;
begin
  // VALIDO EL REINGRESO DE RECETAS O INGREDIENTES
  if (Key in [VK_TAB]) and (SgIngredientes.Col = 1) then
  Begin
    FilaActual := SgIngredientes.Row;
    cont := 0;
    For j := 1 to SgIngredientes.RowCount - 1 do
      if (Trim(SgIngredientes.Rows[FilaActual].strings[1])
        = Trim(SgIngredientes.Rows[j].strings[1])) and
        (Uppercase(SgIngredientes.Rows[j].strings[0]) = 'I') then
        cont := cont + 1;

    if cont > 1 then
    begin

      showmessage('Este Artículo ya fue ingresado la receta');
      Button2Click(Sender);
      exit;
    end;
    cont := 0;
    For j := 1 to SgIngredientes.RowCount - 1 do
      if (Trim(SgIngredientes.Rows[FilaActual].strings[1])
        = Trim(SgIngredientes.Rows[j].strings[1])) and
        (Uppercase(SgIngredientes.Rows[j].strings[0]) = 'R') then
        cont := cont + 1;

    if cont > 1 then
    begin

      showmessage('Esta Receta ya fue ingresada');
      Button2Click(Sender);
      exit;
    end;
  End;

  if HABILITA_SUBRECETAS = false then
  begin
    if (Uppercase(SgIngredientes.Rows[SgIngredientes.Row].strings[0]) = 'R')
    then
    begin
      SgIngredientes.Rows[SgIngredientes.Row].strings[0] := 'I';
      exit;
    end;
  end;

  Application.CreateForm(TFrmMSubRecetas, FrmMSubRecetas);
  Sw := false;
  SwSub := false;
  Sw2 := false;
  SwOk := false;
  if (Key in [VK_TAB]) then
  begin
    if (Uppercase(SgIngredientes.Rows[SgIngredientes.Row].strings[0]) = 'I') and
      (Length(SgIngredientes.Rows[SgIngredientes.Row].strings[0]) = 1) and
      (SgIngredientes.Col = 1) and
      (SgIngredientes.Rows[SgIngredientes.Row].strings[1] <> '') then
    begin
      Val(SgIngredientes.Rows[SgIngredientes.Row].strings[1], i, Code);
      if Code <> 0 then
      begin
        showmessage('Código debe ser Numérico');
        SgIngredientes.Col := 0;
        SgIngredientes.Rows[SgIngredientes.Row].strings[1] := '';
      end
      else
      begin
        S := 'select id_articulo,nombre  from articulo a ' + ' where' +
          ' a.activo=1 and a.id_articulo=' + SgIngredientes.Rows
          [SgIngredientes.Row].strings[1];
        PQueryADO(ModuloBD.qSS, S, 'o',
          'Edición Artículo:seleccionando max secuencia');
        if not ModuloBD.qSS.eof then
        begin
          SgIngredientes.Rows[SgIngredientes.Row].strings[2] :=
            ModuloBD.qSS.fieldbyname('nombre').asString;
          Sw := true;
          SwOk := true;
        end;
        if Sw = true then
        begin
          ModuloBD.qSS_QueryArt.sql.clear;
          S := 'select c.id_unid_receta from conversion_unid c, articulo a ' +
            ' where a.Id_articulo=c.Id_articulo ' + ' and a.id_articulo=' +
            SgIngredientes.Rows[SgIngredientes.Row].strings[1];
          PQueryADO(ModuloBD.qSS, S, 'o',
            'Edición Artículo:seleccionando max secuencia');
          S := 'select u.Abrev from Unidad u where u.Id_unidad =' +
            ModuloBD.qSS.fieldbyname('id_unid_receta').asString;
          PQueryADO(ModuloBD.qSSArt, S, 'o',
            'Edición Artículo:seleccionando max secuencia');

          ModuloBD.qSSArt.open;
          FrmERecetas.Unidad.clear;
          while not ModuloBD.qSSArt.eof do
          begin
            FrmERecetas.Unidad.items.add(ModuloBD.qSSArt.fieldbyname('Abrev')
              .asString);
            FrmERecetas.Unidad.text := ModuloBD.qSSArt.fieldbyname
              ('Abrev').asString;
            SgIngredientes.Rows[SgIngredientes.Row].strings[4] :=
              ModuloBD.qSSArt.fieldbyname('Abrev').asString;
            ModuloBD.qSSArt.Next;
          end;
        end; // if sw=true
        SgIngredientes.Col := 2;
        SgIngredientes.setfocus;
      end; // else if code <> 0 then
    end; // if (sgingredientes.col=1) then
    if (Uppercase(SgIngredientes.Rows[SgIngredientes.Row].strings[0]) = 'R') and
      (Length(SgIngredientes.Rows[SgIngredientes.Row].strings[0]) = 1) and
      (SgIngredientes.Col = 1) and
      (SgIngredientes.Rows[SgIngredientes.Row].strings[1] <> '') then
    begin
      Val(SgIngredientes.Rows[SgIngredientes.Row].strings[1], i, Code);
      if Code <> 0 then
      begin
        showmessage('Código debe ser Numérico');
        SgIngredientes.Col := 0;
        SgIngredientes.Rows[SgIngredientes.Row].strings[1] := '';
      end
      else
      begin
        tSSSubReceta.open;
        tSSSubReceta.First;
        While (not tSSSubReceta.eof) and (SwSub = false) do
        begin
          if (StrToInt(SgIngredientes.Rows[SgIngredientes.Row].strings[1]))
            = (tSSSubRecetaID_SUBRECETA.Value) then
          begin
            SgIngredientes.Rows[SgIngredientes.Row].strings[2] :=
              tSSSubReceta.FieldValues['Nombre'];
            SwSub := true;
            SwOk := true;
          end
          else
            tSSSubReceta.Next;
        end;
        if SwSub = true then
        begin
          tSSTUnidad.open;
          tSSTUnidad.Edit;
          tSSTUnidad.First;
          While (not tSSTUnidad.eof) and (Sw2 = false) do
            if tSSTUnidadID_UNIDAD.Value = tSSSubRecetaUNIDPROD.Value then
            begin
              SgIngredientes.Rows[SgIngredientes.Row].strings[4] :=
                tSSTUnidadABREV.text;
              Sw2 := true;
            end
            else
              tSSTUnidad.Next;
        end; // if sw=true
        SgIngredientes.Col := 2;
        SgIngredientes.setfocus;
      end; // if code <> 0 then
    end; // if  (sgingredientes.col=1) then
    // VALIDACION DE ERRORES DE INGRESO
    if (Uppercase(SgIngredientes.Rows[SgIngredientes.Row].strings[0]) <> 'I')
      and (Uppercase(SgIngredientes.Rows[SgIngredientes.Row].strings[0]) <> 'R')
      or (SgIngredientes.Rows[SgIngredientes.Row].strings[0] = '') and
      (Length(SgIngredientes.Rows[SgIngredientes.Row].strings[0]) > 1) and
      (SgIngredientes.Col = 0) then
    begin
      showmessage('Ingrese I(ingrediente) ó R(SubReceta) en Columna I/R');
      SgIngredientes.Rows[SgIngredientes.Row].strings[0] := '';
      SgIngredientes.Col := 5;
      SgIngredientes.setfocus;
    end;
    if (SgIngredientes.Col = 2) and
      (SgIngredientes.Rows[SgIngredientes.Row].strings[2] <> '') then
    begin
      if (Sw = false) and (SgIngredientes.Rows[SgIngredientes.Row].strings[0]
        = 'I') then
      begin

        Application.CreateForm(TFrmMArticulos, FrmMArticulos);

        FrmERecetas.SgIngredientes.cells[5, SgIngredientes.Row] := '';
        FrmMArticulos.Epatron.text := SgIngredientes.Rows[SgIngredientes.Row]
          .strings[2];
        FrmMArticulos.chkActivos.Visible := false;
        FrmMArticulos.RadioButton2.Checked := true;

        { Inhabilitando botones del MENU }


        // 14/09/2023
        VALIDA_SINICIAL := True;

        if CREACION_ARTICULOS_DOC = false then
        begin

          FrmMArticulos.Nuevo.Enabled := false;
          FrmMArticulos.Editar.Enabled := false;
          FrmMArticulos.Borrar.Enabled := false;
          FrmMArticulos.Nuevo1.Enabled := false;
          FrmMArticulos.Editar1.Enabled := false;
          FrmMArticulos.Borrar1.Enabled := false;

        end
        else if CREACION_ARTICULOS_DOC = true then
        begin

          VALIDA_SINICIAL := False;
          FrmMArticulos.Nuevo.Enabled := true;
          FrmMArticulos.Editar.Enabled := false;
          FrmMArticulos.Borrar.Enabled := false;
          FrmMArticulos.Nuevo1.Enabled := true;
          FrmMArticulos.Editar1.Enabled := false;
          FrmMArticulos.Borrar1.Enabled := false;

        end;

        { ------------------------------------ }

        FrmMArticulos.ShowModal;
        FrmMArticulos.Epatron.text := '';
        FrmMArticulos.close;

      end
      else if (SwSub = false) and
        (SgIngredientes.Rows[SgIngredientes.Row].strings[0] = 'R') then
      begin
        FrmERecetas.SgIngredientes.cells[5, SgIngredientes.Row] := '';
        FrmMSubRecetas.Epatron.text := SgIngredientes.Rows[SgIngredientes.Row]
          .strings[2];
        FrmMSubRecetas.RadioButton2.Checked := true;
        FrmMSubRecetas.ShowModal;
        FrmMSubRecetas.Epatron.text := '';
        // SgIngredientes.RowCount:=SgIngredientes.RowCount-1;
      end;
      SgIngredientes.Col := 2;
      SgIngredientes.setfocus;
    end
    else if (SgIngredientes.Col = 2) and
      (SgIngredientes.Rows[SgIngredientes.Row].strings[2] = '') then
    begin
      // ShowMessage('Ingrese Nombre');
      // SgIngredientes.Col:=1;
      if (SgIngredientes.Col = 2) and
        (SgIngredientes.Rows[SgIngredientes.Row].strings[0] = 'R') then
      begin
        FrmERecetas.SgIngredientes.cells[5, SgIngredientes.Row] := '';
        FrmMSubRecetas.ShowModal;
        // if sgingredientes.rows[sgingredientes.row].strings[2]<>'' then
        // SgIngredientes.RowCount:=SgIngredientes.RowCount-1;
      end
      else if (SgIngredientes.Col = 2) and
        (SgIngredientes.Rows[SgIngredientes.Row].strings[0] = 'I') then
      begin
        FrmERecetas.SgIngredientes.cells[5, SgIngredientes.Row] := '';
        FrmMArticulos.chkActivos.Visible := false;
        FrmMArticulos.ShowModal;
      end;
      if SgIngredientes.Rows[SgIngredientes.Row].strings[2] <> '' then
      begin
        SgIngredientes.Col := 2;
        SwOk := true;
      end
      else
        SgIngredientes.Col := 1;
      SgIngredientes.setfocus;
    end;
    if (SgIngredientes.Col = 3) and
      (SgIngredientes.Rows[SgIngredientes.Row].strings[3] <> '') then
    begin
      // Validando punto flotante
      Entero := 1;
      SwEntero := true;
      Largo := (Length(SgIngredientes.Rows[SgIngredientes.Row].strings[3]));
      while (Entero <= Largo) and SwEntero do
      begin
        Cantidad := SgIngredientes.Rows[SgIngredientes.Row].strings[3][Entero];
        if (Cantidad <> '.') { and (Cantidad <> ',') } then
        begin
          Val(Cantidad, Numero, Code);
          if (Code <> 0) then
            SwEntero := false
          else
            Inc(Entero);
        end
        else
          Inc(Entero);
      end; // while
      if SwEntero = false then
      begin
        showmessage('Ingrese sólo números y sin coma');
        SgIngredientes.Col := 2;
        SgIngredientes.Rows[SgIngredientes.Row].strings[3] := '';
        SgIngredientes.setfocus;
      end
      else if (SwEntero) and (SgIngredientes.Rows[SgIngredientes.Row].strings[0]
        <> '') and (SgIngredientes.Rows[SgIngredientes.Row].strings[1] <> '')
        and (SgIngredientes.Rows[SgIngredientes.Row].strings[2] <> '') then
        FrmERecetas.UnidadChange(Sender)
      else if (SgIngredientes.Rows[SgIngredientes.Row].strings[0] = '') then
      begin
        showmessage('Ingrese I(Ingrediente) ó R(SubReceta)');
        SgIngredientes.Col := 0;
        SgIngredientes.setfocus;
      end
      else if (SgIngredientes.Rows[SgIngredientes.Row].strings[1] = '') then
      begin
        showmessage('Ingrese Código');
        SgIngredientes.Col := 0;
        SgIngredientes.setfocus;
      end
      else if (SgIngredientes.Rows[SgIngredientes.Row].strings[2] = '') then
      begin
        showmessage('Ingrese Nombre');
        SgIngredientes.Col := 1;
        SgIngredientes.setfocus;
      end
    end
    else
      Val(SgIngredientes.Rows[SgIngredientes.Row].strings[3], float,
        errorresul);

    if (SgIngredientes.Col = 3) and (errorresul <> 0) then
    begin
      showmessage('Error, debe ingresar la cantidad.');
      SgIngredientes.Col := 2;
      SgIngredientes.setfocus;
    end;

    if (SgIngredientes.Col = 3) and
      (StrToFloat(SgIngredientes.Rows[SgIngredientes.Row].strings[3]) <= 0) then
    begin
      showmessage('Error');
      SgIngredientes.Col := 2;
      SgIngredientes.setfocus;
    end;

    if (SgIngredientes.Col = 4) and
      (SgIngredientes.Rows[SgIngredientes.Row].strings[4] = '') then
    begin
      showmessage('Ingrese Correctamente los Datos');
      SgIngredientes.Rows[SgIngredientes.Row].strings[0] := '';
      SgIngredientes.Rows[SgIngredientes.Row].strings[1] := '';
      SgIngredientes.Rows[SgIngredientes.Row].strings[2] := '';
      SgIngredientes.Rows[SgIngredientes.Row].strings[3] := '';
      SgIngredientes.Col := 0;
      SgIngredientes.setfocus;
    end;
    if (SgIngredientes.Col = 3) and
      (SgIngredientes.Rows[SgIngredientes.Row].strings[4] = '') then
    begin
      showmessage('Ingrese Correctamente los Datos');
      SgIngredientes.Rows[SgIngredientes.Row].strings[0] := '';
      SgIngredientes.Rows[SgIngredientes.Row].strings[1] := '';
      SgIngredientes.Rows[SgIngredientes.Row].strings[2] := '';
      SgIngredientes.Rows[SgIngredientes.Row].strings[3] := '';
      SgIngredientes.Col := 0;
      SgIngredientes.setfocus;
    end;

    if (SgIngredientes.Col = 3) and (chkActivarCodigoBarra.Checked) then
    begin
      SgIngredientes.RowCount := SgIngredientes.RowCount + 1;
      SgIngredientes.Row := SgIngredientes.Row + 1;
      SgIngredientes.Col := 5;
      txtCodigo.setfocus;
    end;

  end; // if ((Key in [VK_TAB]) then

end;

procedure TFrmERecetas.FormShow(Sender: TObject);
var
  i: Integer;
begin
  _FrmERecetas := true;
  if HABILITA_SUBRECETAS = true then
    SgIngredientes.cells[0, 0] := 'I/R'
  Else
    SgIngredientes.cells[0, 0] := 'I';

  SgIngredientes.cells[1, 0] := 'Código';
  SgIngredientes.cells[2, 0] := 'Nombre';
  SgIngredientes.cells[3, 0] := 'Cantidad';
  SgIngredientes.cells[4, 0] := 'Unidad';
  SgIngredientes.cells[5, 0] := 'Costo';

  if not tSSTUnidad.active then
    tSSTUnidad.active := true;

  if not tSSSubReceta.active then
    tSSSubReceta.active := true;

  si := TStringList.Create;

  for i := 1 to SgIngredientes.RowCount - 1 do
  begin
    if SgIngredientes.Rows[i].strings[1] <> '' then
      si.add('Cod.Art:' + SgIngredientes.Rows[i].strings[1] + ' Cant:' +
        SgIngredientes.Rows[i].strings[3] + '/');

  end;

end;

procedure TFrmERecetas.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if si <> nil then
    si.free;

  _FrmERecetas := false;
end;

procedure TFrmERecetas.EprecioExit(Sender: TObject);
Var
  PNeto: real;
begin
  if Trim(FrmERecetas.Eprecio.text) <> '' then
  begin
    Begin
      PNeto := StrToFloat(Eprecio.text);
      PNeto := PNeto / ((gIVA / 100) + 1);
      PrecioNeto.Caption := Format('%12.2f', [PNeto]);
      ER_ActualizaTotales;
    End;
  end;
end;

procedure TFrmERecetas.BtnAgregarClick(Sender: TObject);
begin
  if (SgIngredientes.Rows[SgIngredientes.Row].strings[0] = 'R') or
    (SgIngredientes.Rows[SgIngredientes.Row].strings[0] = 'I') then
  begin
    SgIngredientes.RowCount := SgIngredientes.RowCount + 1;
    SgIngredientes.Row := SgIngredientes.Row + 1;
    SgIngredientes.Col := 0;
    SgIngredientes.setfocus;
  end;

end;

procedure TFrmERecetas.Button2Click(Sender: TObject);
Var
  i: Integer;
begin
  { if SgIngredientes.Cells[0,SgIngredientes.row]='' then
    exit; }
  for i := SgIngredientes.Row to SgIngredientes.RowCount - 1 do
    SgIngredientes.Rows[i] := SgIngredientes.Rows[i + 1];
  if SgIngredientes.RowCount > 2 then
    SgIngredientes.RowCount := SgIngredientes.RowCount - 1;
  ER_ActualizaTotales;
  SgIngredientes.Col := 0;
  SgIngredientes.setfocus;

end;

procedure TFrmERecetas.EPorcionesExit(Sender: TObject);
begin
  if Trim(FrmERecetas.Eprecio.text) <> '' then
    ER_ActualizaTotales;
end;

procedure TFrmERecetas.ER_VolverClick(Sender: TObject);
begin
  FrmERecetas.close;

end;

procedure TFrmERecetas.SgIngredientesMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  SgIngredientes.Col := 0;
end;

procedure TFrmERecetas.SgIngredientesSelectCell(Sender: TObject;
  Col, Row: Integer; var CanSelect: Boolean);
begin
  // if sgingredientes.rows[sgingredientes.row].strings[5]='' then
  case Col of
    0:
      begin
        SgIngredientes.Rows[SgIngredientes.Row].strings[0] :=
          Uppercase(SgIngredientes.Rows[SgIngredientes.Row].strings[0]);
        SgIngredientes.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      end;
    1:
      begin
        SgIngredientes.Rows[SgIngredientes.Row].strings[0] :=
          Uppercase(SgIngredientes.Rows[SgIngredientes.Row].strings[0]);
        SgIngredientes.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      end;
    2:
      begin
        SgIngredientes.Rows[SgIngredientes.Row].strings[0] :=
          Uppercase(SgIngredientes.Rows[SgIngredientes.Row].strings[0]);
        SgIngredientes.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      end;
    3:
      begin
        SgIngredientes.Rows[SgIngredientes.Row].strings[0] :=
          Uppercase(SgIngredientes.Rows[SgIngredientes.Row].strings[0]);
        SgIngredientes.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      end;
    4:
      begin
        SgIngredientes.Rows[SgIngredientes.Row].strings[0] :=
          Uppercase(SgIngredientes.Rows[SgIngredientes.Row].strings[0]);
        SgIngredientes.options := [goVertLine, goHorzLine, goFixedHorzLine,
          goFixedVertLine, goTabs];
        if SwOk then
          FrmERecetas.UnidadChange(Sender);

      end;
  else
    begin
      SgIngredientes.Rows[SgIngredientes.Row].strings[0] :=
        Uppercase(SgIngredientes.Rows[SgIngredientes.Row].strings[0]);
      SgIngredientes.options := [goVertLine, goHorzLine, goFixedHorzLine,
        goFixedVertLine, goTabs];
    end;
  end; // case

  if (SgIngredientes.Col = 5) and (chkActivarCodigoBarra.Checked) then
    txtCodigo.setfocus;

end;

procedure TFrmERecetas.EprecioKeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9', chr(8)]) then
    Key := chr(0);
end;

procedure TFrmERecetas.EPorcionesKeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9', chr(8), chr(46)]) then
    Key := chr(0);
end;

procedure TFrmERecetas.txtRendimientoKeyPress(Sender: TObject; var Key: Char);
begin
  if not(Key in ['0' .. '9', #8]) then
  begin
    Key := #0;
  end;
end;

procedure TFrmERecetas.chkActivarCodigoBarraClick(Sender: TObject);
begin
  if chkActivarCodigoBarra.Checked = true then
  begin
    grpCodigoBarra.Enabled := true;
    lblCodigo.Enabled := true;
    txtCodigo.Enabled := true;
    btnEnter.Enabled := true;
    chkIngresarCantidad.Enabled := true;
    txtCodigo.setfocus;
  end
  else
  begin
    grpCodigoBarra.Enabled := false;
    lblCodigo.Enabled := false;
    txtCodigo.Enabled := false;
    btnEnter.Enabled := false;
    chkIngresarCantidad.Enabled := false;
  end;
end;

procedure TFrmERecetas.txtCodigoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Ord(Key) = 13 then
    btnEnterClick(Sender);
end;

procedure TFrmERecetas.btnEnterClick(Sender: TObject);
var
  sql: string;
  Cantidad: string;
  i, Code: Integer;
  F: extended;
  NombreArticulo: string;
begin
  // BUSCAR EL CODIGO DE BARRA
  sql := 'SELECT id_articulo, nombre FROM articulo ' +
    'WHERE codigo_barra_ucompra=''' + Trim(txtCodigo.text) + '''';
  PQueryADO(ModuloBD.qSS_QBarra, sql, 'o', 'Consulta código de barra');
  if ModuloBD.qSS_QBarra.eof then
  begin
    Application.MessageBox('¡Código de barra no existe!', 'Error',
      MB_ICONERROR);
    Cantidad := '';
    txtCodigo.text := '';
    txtCodigo.setfocus;
    exit;
  end;

  // SI ES QUE HAY QUE INGRESAR CANTIDAD AL TIRO
  if chkIngresarCantidad.Checked = true then
  begin
    Code := 1;
    NombreArticulo := ModuloBD.qSS_QBarra.fieldbyname('nombre').asString;
    while Code <> 0 do
    begin
      Cantidad := InputBox('BackOffice',
        NombreArticulo + ' - Ingrese cantidad : ', '');
      Val(Trim(Cantidad), F, Code);
      // BOTON ESCAPE
      if Cantidad = '' then
      begin
        Code := 0;
        txtCodigo.text := '';
        txtCodigo.setfocus;
        exit;
      end;
      // VALIDAR CANTIDAD
      if Code <> 0 then
        MessageDlg('¡Ingrese una cantidad válida!', mtError, [mbOk], 0);
    end;
  end;

  SgIngredientes.Row := SgIngredientes.RowCount - 1;
  SgIngredientes.Col := 0;
  SgIngredientes.cells[SgIngredientes.Col, SgIngredientes.Row] := 'I';
  SgIngredientes.cells[1, SgIngredientes.Row] := ModuloBD.qSS_QBarra.fieldbyname
    ('id_articulo').asString;
  SendKeys('{TAB}', false);
  SendKeys('{TAB}', false);
  SendKeys('{TAB}', false);

  if Cantidad <> '' then
    SgIngredientes.cells[3, SgIngredientes.Row] := Trim(Cantidad)
  else
    SgIngredientes.cells[3, SgIngredientes.Row] := '1';

  SgIngredientes.setfocus;

  txtCodigo.text := '';

end;

procedure TFrmERecetas.chkIngresarCantidadClick(Sender: TObject);
begin
  txtCodigo.setfocus;
end;

procedure TFrmERecetas.SgIngredientesKeyPress(Sender: TObject; var Key: Char);
begin
  If Key = chr(13) then
    Key := chr(0);

  If SgIngredientes.Col = 3 then
  begin
    If not(Key in ['0' .. '9', chr(8), chr(46)]) then
      Key := chr(0);
  end;
  if (SgIngredientes.Col = 0) and (HABILITA_SUBRECETAS = true) then
  begin
    If SgIngredientes.Col = 0 then
    begin
      If not(Key in ['i', 'I', 'r', 'R', chr(8), chr(46)]) then
        Key := chr(0);
    end;
  end;

  if (SgIngredientes.Col = 0) and (HABILITA_SUBRECETAS = false) then
  begin
    If SgIngredientes.Col = 0 then
    begin
      If not(Key in ['i', 'I', chr(8), chr(46)]) then
        Key := chr(0);
    end;
  end;

end;

function TFrmERecetas.Text2BD(S: String): String;
var
  i, Largo: Integer;
  M: Char;
  Palabra: String;
begin
  Palabra := '';
  i := 1;
  Largo := Length(S);
  while (i <= Largo) do
  begin
    M := S[i];
    if ((((Ord(M) >= 33) and (Ord(M) <= 41) and (Ord(M) <> 37)) or
      ((Ord(M) >= 58) and (Ord(M) <= 64))) or
      (((Ord(M) >= 91) and (Ord(M) <= 96)) or ((M = '¿') or (M = '¡'))) or
      (((Ord(M) >= 123) and (Ord(M) <= 163)) or ((Ord(M) >= 166) and
      (Ord(M) <= 208)))) or
      ((((Ord(M) >= 210) and (Ord(M) <= 240)) or ((Ord(M) >= 242) and
      (Ord(M) <= 254)))) then
    begin
      Palabra := M + Palabra;
      Delete(S, i, 1); // Borra del String S, la Posicion I un caracter
      Dec(Largo); // Disminuye el Tamaño(Cifra) del String S
    end
    else
      Inc(i);
  end;

  Text2BD := S;
end;

procedure TFrmERecetas.EnombreExit(Sender: TObject);
begin
  Enombre.text := Trim(Text2BD(Enombre.text));
end;

procedure TFrmERecetas.edescripcionExit(Sender: TObject);
begin
  edescripcion.text := Trim(Text2BD(edescripcion.text));
end;

end.
