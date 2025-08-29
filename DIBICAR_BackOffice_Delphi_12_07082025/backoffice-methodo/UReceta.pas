unit UReceta;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  CHILDWIN, Grids, StdCtrls, Buttons, Db, DBGrids, DBCtrls, DecGral,
  DmBD, math,
  ComCtrls, shared, Sndkey32, Data.Win.ADODB, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmRecetas = class(TForm)
    Aceptar: TcxButton;
    Button1: TcxButton;
    enombre: TEdit;
    Label3: TLabel;
    Label4: TLabel;
    edescripcion: TEdit;
    EPorciones: TEdit;
    Label2: TLabel;
    LblPrecio: TLabel;
    CostoPorcion: TLabel;
    LblCosto: TLabel;
    CostoTotal: TLabel;
    LblMargen: TLabel;
    Margen: TLabel;
    LblpCosto: TLabel;
    PorcCosto: TLabel;
    SgIngredientes: TStringGrid;
    Unidad: TComboBox;
    BtnAgregar: TcxButton;
    Eprecio: TEdit;
    R_Volver: TcxButton;
    Label1: TLabel;
    txtRendimiento: TEdit;
    Label5: TLabel;
    Label6: TLabel;
    Txt_PorcenVariacion: TEdit;
    chkActivarCodigoBarra: TCheckBox;
    grpCodigoBarra: TGroupBox;
    lblCodigo: TLabel;
    txtCodigo: TEdit;
    btnEnter: TcxButton;
    chkIngresarCantidad: TCheckBox;
    chk_stock: TCheckBox;
    chk_productiva: TCheckBox;
    Label7: TLabel;
    PrecioNeto: TLabel;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    qSS_Articulo: TADOQuery;
    tSSSubReceta: TADOTable;
    tSSTUnidad: TADOTable;
    qSS_ArticuloID_ARTICULO: TAutoIncField;
    qSS_ArticuloNOMBRE: TWideStringField;
    qSS_Articuloprecio: TBCDField;
    qSS_ArticuloSINICIAL: TFloatField;
    qSS_ArticuloSMIN: TFloatField;
    qSS_ArticuloSMAX: TFloatField;
    qSS_ArticuloID_BODEGA: TIntegerField;
    qSS_ArticuloID_GRUPO: TIntegerField;
    qSS_ArticuloDESCRIPCION: TWideStringField;
    qSS_ArticuloSFINAL: TFloatField;
    qSS_ArticuloPERIODO: TIntegerField;
    qSS_ArticuloMARCA: TIntegerField;
    qSS_ArticuloIMPUESTO1: TFloatField;
    qSS_ArticuloIMPUESTO2: TFloatField;
    qSS_Articuloactivo: TIntegerField;
    qSS_ArticuloULTPRECIO: TFloatField;
    qSS_ArticuloID_RECETA: TIntegerField;
    qSS_Articulocostoini: TBCDField;
    qSS_Articulocostoini_anterior: TBCDField;
    qSS_Articuloid_artpadre: TIntegerField;
    qSS_ArticuloCODIGO_BARRA_UCOMPRA: TWideStringField;
    qSS_ArticuloCODIGO_BARRA_UINVENTARIO: TWideStringField;
    qSS_ArticuloDIAS_REFRIGERADO: TIntegerField;
    qSS_ArticuloDIAS_DESCONGELACION: TIntegerField;
    qSS_ArticuloDIAS_CONGELACION: TIntegerField;
    qSS_ArticuloDIAS_SECO: TIntegerField;
    qSS_Articulocodigo_softland: TWideStringField;
    qSS_Articuloflete: TBCDField;
    qSS_ArticuloTRANSFORMADO: TIntegerField;
    qSS_Articuloreduce_imp: TIntegerField;
    qSS_ArticuloSUBIDA_CLOUD: TIntegerField;
    qSS_ArticuloELIMINADO: TIntegerField;
    qSS_ArticuloDIAS_VENCIMIENTO: TIntegerField;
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
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure CantidadChange(Sender: TObject);
    procedure AceptarClick(Sender: TObject);
    procedure SgIngredientesSelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure SgIngredientesKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure UnidadChange(Sender: TObject);
    procedure R_VolverClick(Sender: TObject);
    procedure EprecioChange(Sender: TObject);
    procedure BtnAgregarClick(Sender: TObject);
    procedure SgIngredientesMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure EprecioExit(Sender: TObject);
    procedure EPorcionesExit(Sender: TObject);
    procedure EprecioKeyPress(Sender: TObject; var Key: Char);
    procedure EPorcionesKeyPress(Sender: TObject; var Key: Char);
    procedure txtRendimientoKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_PorcenVariacionKeyPress(Sender: TObject; var Key: Char);
    procedure chkActivarCodigoBarraClick(Sender: TObject);
    procedure chkIngresarCantidadClick(Sender: TObject);
    procedure txtCodigoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnEnterClick(Sender: TObject);
    procedure SgIngredientesKeyPress(Sender: TObject; var Key: Char);
    procedure enombreExit(Sender: TObject);
    function Text2BD(S: String): String;
    procedure edescripcionExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    SwOk: Boolean;
    si: TStringList;
    procedure R_ActualizaTotales;
    Procedure CambiaUnidad(id: string);
    Function FnIngRecetasOK(SG: TStringGrid): Boolean;
  end;

var
  FrmRecetas: TFrmRecetas;
  CantReceta, Total: Double;
  GRow, GCol: Integer;
  ingrediente: TStrings;
  TotalReceta: real;

implementation

uses Main, UFrmMrecetas, UFrmMArticulos, UFrmMSubRecetas;

{$R *.DFM}

procedure TFrmRecetas.FormCreate(Sender: TObject);
var
  StringList: TStrings;

begin
  StringList := TStringList.Create;
  with StringList do
  begin
    if HABILITA_SUBRECETAS = True then
      Add('I/R')
    Else
      Add('I');
    Add('Código');
    Add('Nombre');
    Add('Cantidad');
    Add('Unidad');
    Add('Costo');
  end;

  SgIngredientes.Rows[0] := StringList;
  StringList.free;
  GCol := 0;
  GRow := 1;
  SwOk := False;
end;

procedure TFrmRecetas.Button1Click(Sender: TObject);
Var
  i: Integer;
begin
  for i := SgIngredientes.row to SgIngredientes.rowcount - 1 do
    SgIngredientes.Rows[i] := SgIngredientes.Rows[i + 1];
  if SgIngredientes.rowcount > 2 then
    SgIngredientes.rowcount := SgIngredientes.rowcount - 1;
  R_ActualizaTotales;
  SgIngredientes.Col := 0;
  SgIngredientes.SetFocus;
end;

procedure TFrmRecetas.CantidadChange(Sender: TObject);
begin
  FrmRecetas.Unidad.visible := True;
end;

procedure TFrmRecetas.AceptarClick(Sender: TObject);
var

  i, id_receta, rendimiento, chk_elab, rec_prod : Integer;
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

   if   chk_stock.Checked
   then chk_elab := 1
   else chk_elab := 0;

   if   chk_productiva.Checked
   then rec_prod := 1
   else rec_prod := 0;

   if   chk_receta_rancho.Checked
   then receta_rancho := '1'
   else receta_rancho := '0';


   if trim(enombre.Text) = '' then begin

      ShowMessage('Debe ingresar un nombre de receta');
      enombre.SetFocus;
      exit;

   end;

   if trim(Txt_PorcenVariacion.Text) = '' then begin

      ShowMessage('Favor, complete el % de variación para la receta.');
      exit;

   end;

   rendimiento := strtoint(trim(txtRendimiento.Text));

   if (rendimiento > 100) then begin

      ShowMessage('El rendimiento no puede ser mayor a 100');
      exit;

   end;

   if ((SgIngredientes.rowcount > 2) and (rendimiento <> 100)) then begin

      ShowMessage('El % de rendimiento es aplicable ' + Chr(10)
                 +'sólo a un artículo ingrediente');
      exit;

   end;

   if   not FnIngRecetasOK(SgIngredientes)
   then exit;

   for i := 1 to SgIngredientes.rowcount - 1
   do  si.Add('Cod.Art:' + SgIngredientes.Rows[i].strings[1] + ' Cant:' + SgIngredientes.Rows[i].strings[3] + '/');

   with ModuloBD.qSS do begin

      SQL.clear;
      SQL.Add('select nombre from receta where upper(nombre)=''' + UpperCase(enombre.Text) + '''');
      open;

      if not eof then begin

         ShowMessage('Receta existente');

         if   FrmRecetas.visible = True
         then enombre.SetFocus;

      end
      else begin

         FormatSettings.ShortDateFormat := 'yyyy-mm-dd';
         FormatSettings.DateSeparator   := '-';

         SQL.clear;
         SQL.Add('select max(id_receta) maxreceta from receta');
         open;

         id_receta := Fieldbyname('maxreceta').asinteger + 1;

         SQL.clear;
         SQL.Add('insert into receta (id_receta,nombre, descripcion, precio, porciones, Fcreacion, '
                +'FModificacion, CostoPorcion, stock, produccion, subida_cloud, variacion_costo,'
                +'id_comision, centralizado, receta_rancho) values ('
                + IntToStr(id_receta) + ','
                + '''' + enombre.Text + ''','
                + '''' + edescripcion.Text + ''','
                + Eprecio.Text + ','
                + EPorciones.Text + ','
                + '''' + Fechabd(Date) + ''','
                + '''' + Fechabd(Date) + ''','
                + '''' + CostoPorcion.Caption + ''','
                + IntToStr(chk_elab) + ','
                + IntToStr(rec_prod) + ','
                + '0,'
                + Format('%12.2f', [StrToFloat(Txt_PorcenVariacion.Text) / 100]) + ','
                + '''' + ID_COMISION_CENTRALIZADO + ''','
                + '1,'
                + receta_rancho + ')'
                );

         execsql;

         SQL.clear;
         SQL.Add('select id_receta from receta where nombre=''' + enombre.Text + '''');
         open;

         for i := 1 to SgIngredientes.rowcount - 1 do begin

            SQL.clear;

            if (SgIngredientes.Rows[i].strings[1] <> '') then begin

               if   (SgIngredientes.Rows[i].strings[0] = 'I')
               then SQL.Add('insert into receta_ingrediente(Id_receta, id_articulo, cantidad, unidad, costo, id_comision, centralizado) values ('
                           + IntToStr(id_receta) + ','
                           + SgIngredientes.Rows[i].strings[1] + ','
                           + SgIngredientes.Rows[i].strings[3] + ','
                           + '''' + SgIngredientes.Rows[i].strings[4] + ''','
                           + SgIngredientes.Rows[i].strings[5] + ','
                           + '''' + ID_COMISION_CENTRALIZADO + ''','
                           + '1)'
                           )

               else SQL.Add('insert into receta_ingrediente(Id_receta, id_subreceta, cantidad, unidad, costo, id_comision, centralizado) values ('
                           + IntToStr(id_receta) + ','
                           + SgIngredientes.Rows[i].strings[1] + ','
                           + SgIngredientes.Rows[i].strings[3] + ','
                           + '''' + SgIngredientes.Rows[i].strings[4] + ''','
                           + SgIngredientes.Rows[i].strings[5] + ','
                           + '''' + ID_COMISION_CENTRALIZADO + ''','
                           + '1)'
                           );

               execsql;

            end;

         end;

         S := 'INSERT INTO operador_transaccion (ID_OPERADOR, LOGIN, ID_TIPO_REGISTRO, FECHA, OBSERVACION, HORA) VALUES ('
             + IntToStr(operador) + ','
             + '''' + MainForm.Login + ''','
             + '999,'
             + '''' + Fechabd(Date) + ''','
             + '''Insercion Receta: ' + IntToStr(id_receta) + '-' + trim(enombre.Text) + ' ' + si.Text + ''','
             + '''' + TimeToStr(time) + ''')';
         PQueryADO(ModuloBD.qSS, S, 'e', 'Insercion Receta');

         close;

      end;

   end;



   qSS_Articulo.close;
   tSSTUnidad.close;
   tSSSubReceta.close;
   ModuloBD.qSS_QueryArt.close;

   FrmMrecetas.qSS_Query1.close;
   FrmMrecetas.qSS_Query1.open;

   FrmRecetas.close;

end;

procedure TFrmRecetas.SgIngredientesSelectCell(Sender: TObject;
  ACol, ARow: Integer; var CanSelect: Boolean);
begin
  case ACol of
    0:
      begin
        SgIngredientes.Rows[SgIngredientes.row].strings[0] :=
          UpperCase(SgIngredientes.Rows[SgIngredientes.row].strings[0]);
        SgIngredientes.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      end;
    1:
      begin
        SgIngredientes.Rows[SgIngredientes.row].strings[0] :=
          UpperCase(SgIngredientes.Rows[SgIngredientes.row].strings[0]);
        SgIngredientes.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      end;
    2:
      begin
        SgIngredientes.Rows[SgIngredientes.row].strings[0] :=
          UpperCase(SgIngredientes.Rows[SgIngredientes.row].strings[0]);
        SgIngredientes.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      end;
    3:
      begin
        SgIngredientes.Rows[SgIngredientes.row].strings[0] :=
          UpperCase(SgIngredientes.Rows[SgIngredientes.row].strings[0]);
        SgIngredientes.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      end;
    4:
      begin
        SgIngredientes.Rows[SgIngredientes.row].strings[0] :=
          UpperCase(SgIngredientes.Rows[SgIngredientes.row].strings[0]);
        SgIngredientes.options := [goVertLine, goHorzLine, goFixedHorzLine,
          goFixedVertLine, goTabs];
        if SwOk then
          FrmRecetas.UnidadChange(Sender);
      end;
  else
    begin
      SgIngredientes.Rows[SgIngredientes.row].strings[0] :=
        UpperCase(SgIngredientes.Rows[SgIngredientes.row].strings[0]);
      SgIngredientes.options := [goVertLine, goHorzLine, goFixedHorzLine,
        goFixedVertLine, goTabs];
    end;
  end; // case
end;

procedure TFrmRecetas.SgIngredientesKeyDown(Sender: TObject; var Key: Word;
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
  // inicio Alejandra
  Cantidad2: real;
  valorTmp: String;
  // fin Alejandra
begin

  if HABILITA_SUBRECETAS = False then
  begin
    if (UpperCase(SgIngredientes.Rows[SgIngredientes.row].strings[0]) = 'R')
    then
    begin
      SgIngredientes.Rows[SgIngredientes.row].strings[0] := 'I';
      exit;
    end;
  end;

  Sw := False;
  SwSub := False;
  Sw2 := False;
  SwOk := False;
  if (Key in [VK_TAB]) and (SgIngredientes.Col = 1) then
  Begin
    FilaActual := SgIngredientes.row;
    cont := 0;
    For j := 1 to SgIngredientes.rowcount - 1 do
      if (trim(SgIngredientes.Rows[FilaActual].strings[1])
        = trim(SgIngredientes.Rows[j].strings[1])) and
        (UpperCase(SgIngredientes.Rows[j].strings[0]) = 'I') then
        cont := cont + 1;

    if cont > 1 then
    begin

      ShowMessage('Este Artículo ya fue ingresado en la receta.');
      Button1Click(Sender);
      exit;
    end;
    cont := 0;
    For j := 1 to SgIngredientes.rowcount - 1 do
      if (trim(SgIngredientes.Rows[FilaActual].strings[1])
        = trim(SgIngredientes.Rows[j].strings[1])) and
        (UpperCase(SgIngredientes.Rows[j].strings[0]) = 'R') then
        cont := cont + 1;

    if cont > 1 then
    begin
      ShowMessage('Esta Receta ya fue ingresada');
      Button1Click(Sender);
      exit;
    end;
  End;
  if (Key in [VK_TAB]) then
  begin
    if (UpperCase(SgIngredientes.Rows[SgIngredientes.row].strings[0]) = 'I') and
      (Length(SgIngredientes.Rows[SgIngredientes.row].strings[0]) = 1) and
      (SgIngredientes.Col = 1) and
      (SgIngredientes.Rows[SgIngredientes.row].strings[1] <> '') then
    begin
      Val(SgIngredientes.Rows[SgIngredientes.row].strings[1], i, Code);
      if Code <> 0 then
      begin
        ShowMessage('Código debe ser Numérico');
        SgIngredientes.Col := 0;
        SgIngredientes.Rows[SgIngredientes.row].strings[1] := '';
      end
      else
      begin
           // BY HSB
      if articuloinactivo(SgIngredientes.Rows[SgIngredientes.row].strings[1]) then
      begin
        SgIngredientes.Rows[SgIngredientes.row].strings[2]:='';
        showmessage('El articulo esta inactivo!.');
        exit;
      end;


        qSS_Articulo.open;
        qSS_Articulo.First;
        While (not qSS_Articulo.eof) and (Sw = False) do
        begin
          if (strtoint(SgIngredientes.Rows[SgIngredientes.row].strings[1]))
            = (qSS_ArticuloID_ARTICULO.Value) then
          begin
            SgIngredientes.Rows[SgIngredientes.row].strings[2] :=
              qSS_Articulo.FieldValues['Nombre'];
            Sw := True;
            SwOk := True;
          end
          else
            qSS_Articulo.Next;
        end;
        if Sw = True then // encontre articulo
        begin
          ModuloBD.qSS_QueryArt.SQL.clear;
          S := 'select c.id_unid_receta from conversion_unid c, articulo a ' +
            ' where a.Id_articulo=c.Id_articulo ' + ' and a.nombre=''' +
            SgIngredientes.Rows[SgIngredientes.row].strings[2] + '''';
          PQueryADO(ModuloBD.qSS, S, 'o',
            'Edición Artículo:seleccionando max secuencia');
          S := 'select u.Abrev from Unidad u where u.Id_unidad =' +
            ModuloBD.qSS.Fieldbyname('id_unid_receta').asString;
          PQueryADO(ModuloBD.qSS_QueryArt, S, 'o',
            'Edición Artículo:seleccionando max secuencia');
          FrmRecetas.Unidad.clear;
          while not ModuloBD.qSS_QueryArt.eof do
          begin
            FrmRecetas.Unidad.items.Add
              (ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').asString);
            FrmRecetas.Unidad.Text := ModuloBD.qSS_QueryArt.Fieldbyname
              ('Abrev').asString;
            SgIngredientes.Rows[SgIngredientes.row].strings[4] :=
              ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').asString;
            ModuloBD.qSS_QueryArt.Next;
          end;
        end; // if sw=true
        SgIngredientes.Col := 2;
        SgIngredientes.SetFocus;
      end; // else if code <> 0 then
    end; // if (sgingredientes.col=1) then

    if HABILITA_SUBRECETAS = False then
    begin

    end;

    if (UpperCase(SgIngredientes.Rows[SgIngredientes.row].strings[0]) = 'R') and
      (Length(SgIngredientes.Rows[SgIngredientes.row].strings[0]) = 1) and
      (SgIngredientes.Col = 1) and
      (SgIngredientes.Rows[SgIngredientes.row].strings[1] <> '') then
    begin
      Val(SgIngredientes.Rows[SgIngredientes.row].strings[1], i, Code);
      if Code <> 0 then
      begin
        ShowMessage('Código debe ser Numérico');
        SgIngredientes.Col := 0;
        SgIngredientes.Rows[SgIngredientes.row].strings[1] := '';
      end
      else
      begin
        tSSSubReceta.open;
        tSSSubReceta.First;
        While (not tSSSubReceta.eof) and (SwSub = False) do
        begin
          if (strtoint(SgIngredientes.Rows[SgIngredientes.row].strings[1]))
            = (tSSSubRecetaID_SUBRECETA.Value) then
          begin
            SgIngredientes.Rows[SgIngredientes.row].strings[2] :=
              tSSSubReceta.FieldValues['Nombre'];
            SwSub := True;
            SwOk := True;
          end
          else
            tSSSubReceta.Next;
        end;
        if SwSub = True then
        begin
          tSSTUnidad.open;
          tSSTUnidad.Edit;
          tSSTUnidad.First;
          While (not tSSTUnidad.eof) and (Sw2 = False) do
            if tSSTUnidadID_UNIDAD.Value = tSSSubRecetaUNIDPROD.Value then
            begin
              SgIngredientes.Rows[SgIngredientes.row].strings[4] :=
                tSSTUnidadABREV.Text;
              Sw2 := True;
            end
            else
              tSSTUnidad.Next;
        end; // if sw=true
        SgIngredientes.Col := 2;
        SgIngredientes.SetFocus;
      end; // if code <> 0 then
    end; // if  (sgingredientes.col=1) then
    if (UpperCase(SgIngredientes.Rows[SgIngredientes.row].strings[0]) <> 'I')
      and (UpperCase(SgIngredientes.Rows[SgIngredientes.row].strings[0]) <> 'R')
      or (SgIngredientes.Rows[SgIngredientes.row].strings[0] = '') and
      (Length(SgIngredientes.Rows[SgIngredientes.row].strings[0]) > 1) and
      (SgIngredientes.Col = 0) then
    begin
      ShowMessage('Ingrese I(ingrediente) ó R(SubReceta) en Columna I/R');
      SgIngredientes.Rows[SgIngredientes.row].strings[0] := '';
      SgIngredientes.Col := 5;
      SgIngredientes.SetFocus;
    end;
    if (SgIngredientes.Col = 2) and
      (SgIngredientes.Rows[SgIngredientes.row].strings[2] <> '') then
    begin
      if (Sw = False) and (SgIngredientes.Rows[SgIngredientes.row].strings[0]
        = 'I') then
      begin

        Application.CreateForm(TFrmMArticulos, FrmMArticulos);

        FrmRecetas.SgIngredientes.cells[5, SgIngredientes.row] := '';
        FrmMArticulos.Epatron.Text := SgIngredientes.Rows[SgIngredientes.row]
          .strings[2];
        FrmMArticulos.chkActivos.visible := False;
        FrmMArticulos.RadioButton2.Checked := True;

        { Inhabilitando botones del MENU }

        // 14/09/2023
        VALIDA_SINICIAL := True;

        if CREACION_ARTICULOS_DOC = False then
        begin

          FrmMArticulos.Nuevo.Enabled := False;
          FrmMArticulos.Editar.Enabled := False;
          FrmMArticulos.Borrar.Enabled := False;
          FrmMArticulos.Nuevo1.Enabled := False;
          FrmMArticulos.Editar1.Enabled := False;
          FrmMArticulos.Borrar1.Enabled := False;

        end
        else if CREACION_ARTICULOS_DOC = True then
        begin

          VALIDA_SINICIAL := False;
          FrmMArticulos.Nuevo.Enabled := True;
          FrmMArticulos.Editar.Enabled := False;
          FrmMArticulos.Borrar.Enabled := False;
          FrmMArticulos.Nuevo1.Enabled := True;
          FrmMArticulos.Editar1.Enabled := False;
          FrmMArticulos.Borrar1.Enabled := False;

        end;

        { ------------------------------------ }

        FrmMArticulos.ShowModal;
        FrmMArticulos.Epatron.Text := '';
        FrmMArticulos.close;
      end
      else if (SwSub = False) and
        (SgIngredientes.Rows[SgIngredientes.row].strings[0] = 'R') then
      begin
        FrmRecetas.SgIngredientes.cells[5, SgIngredientes.row] := '';
        Application.CreateForm(TFrmMSubRecetas, FrmMSubRecetas);
        FrmMSubRecetas.Epatron.Text := SgIngredientes.Rows[SgIngredientes.row]
          .strings[2];
        FrmMSubRecetas.RadioButton2.Checked := True;
        FrmMSubRecetas.ShowModal;
        FrmMSubRecetas.Epatron.Text := '';
        FrmMSubRecetas.close;
        FrmMSubRecetas.destroy;
      end;
      SgIngredientes.Col := 2;
      SgIngredientes.SetFocus;
    end
    else if (SgIngredientes.Col = 2) and
      (SgIngredientes.Rows[SgIngredientes.row].strings[2] = '') then
    begin
      if (SgIngredientes.Col = 2) and
        (SgIngredientes.Rows[SgIngredientes.row].strings[0] = 'R') then
      begin
        FrmRecetas.SgIngredientes.cells[5, SgIngredientes.row] := '';
        Application.CreateForm(TFrmMSubRecetas, FrmMSubRecetas);
        FrmMSubRecetas.ShowModal;
        FrmMSubRecetas.close;
        FrmMSubRecetas.destroy;
      end
      else if (SgIngredientes.Col = 2) and
        (SgIngredientes.Rows[SgIngredientes.row].strings[0] = 'I') then
      begin
        FrmRecetas.SgIngredientes.cells[5, SgIngredientes.row] := '';
        FrmMArticulos.chkActivos.visible := False;
        FrmMArticulos.ShowModal;
        FrmMArticulos.close;
      end;
      if SgIngredientes.Rows[SgIngredientes.row].strings[2] <> '' then
      begin
        SgIngredientes.Col := 2;
        SwOk := True;
      end
      else
        SgIngredientes.Col := 1;
      SgIngredientes.SetFocus;
    end;
    if (SgIngredientes.Col = 3) and
      (SgIngredientes.Rows[SgIngredientes.row].strings[3] <> '') then
    begin
      valorTmp := StringReplace(SgIngredientes.Rows[SgIngredientes.row].strings
        [3], ',', '.', []);
      if (valorTmp <> SgIngredientes.Rows[SgIngredientes.row].strings[3]) then
      begin
        SgIngredientes.Rows[SgIngredientes.row].strings[3] := valorTmp;
      end;
      Entero := 1;
      SwEntero := True;
      Largo := (Length(SgIngredientes.Rows[SgIngredientes.row].strings[3]));
      while (Entero <= Largo) and SwEntero do
      begin
        Cantidad := SgIngredientes.Rows[SgIngredientes.row].strings[3][Entero];
        Cantidad2 := StrToFloat(SgIngredientes.Rows[SgIngredientes.row]
          .strings[3]);
        if (Cantidad2 <= 0) then
        begin
          ShowMessage('La cantidad debe ser mayor que cero');
          SgIngredientes.Col := SgIngredientes.Col - 1;
          SgIngredientes.Rows[SgIngredientes.row].strings[3] := '';
          exit;
        end;
        if (Cantidad <> '.') then
        begin
          Val(Cantidad, Numero, Code);
          if (Code <> 0) then
            SwEntero := False
          else
            Inc(Entero);
        end
        else
          Inc(Entero);
      end; // while
      if SwEntero = False then
      begin
        ShowMessage('Ingrese sólo números y sin coma');
        SgIngredientes.Col := 2;
        SgIngredientes.Rows[SgIngredientes.row].strings[3] := '';
        SgIngredientes.SetFocus;
      end
      else if (SwEntero) and (SgIngredientes.Rows[SgIngredientes.row].strings[0]
        <> '') and (SgIngredientes.Rows[SgIngredientes.row].strings[1] <> '')
        and (SgIngredientes.Rows[SgIngredientes.row].strings[2] <> '') then
        FrmRecetas.UnidadChange(Sender)
      else if (SgIngredientes.Rows[SgIngredientes.row].strings[0] = '') then
      begin
        ShowMessage('Ingrese I(Ingrediente) ó R(SubReceta)');
        SgIngredientes.Col := 0;
        SgIngredientes.SetFocus;
      end
      else if (SgIngredientes.Rows[SgIngredientes.row].strings[1] = '') then
      begin
        ShowMessage('Ingrese Código');
        SgIngredientes.Col := 0;
        SgIngredientes.SetFocus;
      end
      else if (SgIngredientes.Rows[SgIngredientes.row].strings[2] = '') then
      begin
        ShowMessage('Ingrese Nombre');
        SgIngredientes.Col := 1;
        SgIngredientes.SetFocus;
      end
    end
    else
      Val(SgIngredientes.Rows[SgIngredientes.row].strings[3], float,
        errorresul);

    if (SgIngredientes.Col = 3) and (errorresul <> 0) then
    begin
      ShowMessage('Error, debe ingresar la cantidad');
      SgIngredientes.Col := 2;
      SgIngredientes.SetFocus;
    end;

    if (SgIngredientes.Col = 3) and
      (StrToFloat(SgIngredientes.Rows[SgIngredientes.row].strings[3]) <= 0) then
    begin
      ShowMessage('Error, la cantidad no puede ser menor o igual a cero');
      SgIngredientes.Col := 2;
      SgIngredientes.SetFocus;
    end;
    if (SgIngredientes.Col = 4) and
      (SgIngredientes.Rows[SgIngredientes.row].strings[4] = '') then
    begin
      ShowMessage('Ingrese Correctamente los Datos');
      SgIngredientes.Rows[SgIngredientes.row].strings[0] := '';
      SgIngredientes.Rows[SgIngredientes.row].strings[1] := '';
      SgIngredientes.Rows[SgIngredientes.row].strings[2] := '';
      SgIngredientes.Rows[SgIngredientes.row].strings[3] := '';
      SgIngredientes.Col := 0;
      SgIngredientes.SetFocus;
    end;

    if (SgIngredientes.Col = 3) and
      (SgIngredientes.Rows[SgIngredientes.row].strings[4] = '') then
    begin
      ShowMessage('Ingrese Correctamente los Datos');
      SgIngredientes.Rows[SgIngredientes.row].strings[0] := '';
      SgIngredientes.Rows[SgIngredientes.row].strings[1] := '';
      SgIngredientes.Rows[SgIngredientes.row].strings[2] := '';
      SgIngredientes.Rows[SgIngredientes.row].strings[3] := '';
      SgIngredientes.Col := 0;
      SgIngredientes.SetFocus;
    end;

    if (SgIngredientes.Col = 5) and (chkActivarCodigoBarra.Checked) then
    begin
      SgIngredientes.rowcount := SgIngredientes.rowcount + 1;
      SgIngredientes.row := SgIngredientes.row + 1;
      // SGIngredientes.Col:=5;
      txtCodigo.SetFocus;
    end;

  end; // if ((Key in [VK_TAB]) then

end;

procedure TFrmRecetas.R_ActualizaTotales;
var
  i, cod: Integer;
  RCostoTotal, RCostoPorcion, Precio: real;
  PNeto: real;
begin

  RCostoTotal := 0;

  If trim(FrmRecetas.Eprecio.Text) <> '' then
    Precio := StrToFloat(FrmRecetas.Eprecio.Text)
  else
    Precio := 0;

  for i := 1 to FrmRecetas.SgIngredientes.rowcount - 1 do
  begin
    if FrmRecetas.SgIngredientes.Rows[i].strings[5] <> '' then
      RCostoTotal :=
        RoundTo(RCostoTotal + StrToFloat(FrmRecetas.SgIngredientes.Rows[i]
        .strings[5]), -2);
  end;
  RCostoPorcion := RCostoTotal / StrToFloat(FrmRecetas.EPorciones.Text);
  FrmRecetas.CostoPorcion.Caption := Format('%12.2f', [RCostoPorcion]);
  FrmRecetas.CostoTotal.Caption := Format('%12.2f', [RCostoTotal]);
  // frmRecetas.Margen.caption:=Format('%12.2f',[(Precio/((gIVA/100)+1))-RCostoTotal]);

  If (RCostoTotal > 0) and (Precio > 0) then
    // FrmRecetas.PorcCosto.caption:=Format('%6.2f',[RCostoTotal*100/((Precio/((gIVA/100)+1))-RCostoTotal)])
    FrmRecetas.PorcCosto.Caption :=
      Format('%12.2f', [100 - ((((Precio / ((gIVA / 100) + 1)) - RCostoTotal) *
      100) / (Precio / ((gIVA / 100) + 1)))])
  else
    FrmRecetas.PorcCosto.Caption := '0';

  // BY HSB
  PNeto := StrToFloat(Eprecio.Text);
  PNeto := PNeto / ((gIVA / 100) + 1);
  PrecioNeto.Caption := Format('%12.2f', [PNeto]);

  // BY HSB
  FrmRecetas.Margen.Caption := Format('%12.2f', [PNeto - RCostoTotal]);

end;

procedure TFrmRecetas.UnidadChange(Sender: TObject);
Var
  costo: real;
  CantReceta, imp1, imp2: real;
  Entero: Integer;
  SwEntero: Boolean;
  Largo: Integer;
  Cantidad: String;
  Numero, Code: Integer;
begin
  if SgIngredientes.Rows[SgIngredientes.row].strings[3] = '' then
    exit; // Si no se ha ingresado cantidad
  Entero := 1;
  SwEntero := True;
  Largo := (Length(SgIngredientes.Rows[SgIngredientes.row].strings[3]));
  while (Entero <= Largo) and SwEntero do
  begin
    Cantidad := SgIngredientes.Rows[SgIngredientes.row].strings[3][Entero];
    if (Cantidad <> '.') { and (Cantidad <> ',') } then
    begin
      Val(Cantidad, Numero, Code);
      if (Code <> 0) then
        SwEntero := False
      else
        Inc(Entero);
    end
    else
      Inc(Entero);
  end;
  if SwEntero = False then
  begin
    ShowMessage('Ingrese sólo números');
    SgIngredientes.Col := SgIngredientes.Col - 1;
    SgIngredientes.Rows[SgIngredientes.row].strings[3] := '';
    SgIngredientes.SetFocus;
  end
  else if (SgIngredientes.Rows[SgIngredientes.row].strings[0] <> '') and
    (SgIngredientes.Rows[SgIngredientes.row].strings[1] <> '') and
    (SgIngredientes.Rows[SgIngredientes.row].strings[2] <> '') then
  begin
    CantReceta := StrToFloat(SgIngredientes.Rows[SgIngredientes.row]
      .strings[3]);
    if (SgIngredientes.Rows[SgIngredientes.row].strings[0] = 'I') then
      with ModuloBD.qSS_QueryArt do
      begin
        SQL.clear;
        SQL.Add(' select a.impuesto1,a.impuesto2,a.id_articulo, c.InvXCompra,c.invxutilizable,c.RecetaXInv, a.Precio from conversion_unid c, articulo a '
          + ' where a.Id_articulo=c.Id_articulo ' + ' and a.id_articulo=' +
          SgIngredientes.Rows[SgIngredientes.row].strings[1]);
        open;
        imp1 := Fieldbyname('impuesto1').asinteger / 100;
        imp2 := Fieldbyname('impuesto2').asinteger / 100;

        if USA_DESPERDICIO then
          costo := CantReceta * Fieldbyname('Precio').AsFloat /
            (Fieldbyname('invxutilizable').AsFloat)
        Else
          costo := CantReceta * Fieldbyname('Precio').AsFloat /
            (Fieldbyname('RecetaXInv').AsFloat);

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


        SgIngredientes.Rows[SgIngredientes.row].strings[5] :=
          Format('%12.0f', [costo]);
        close;
      end;
    if (SgIngredientes.Rows[SgIngredientes.row].strings[0] = 'R') then
      with ModuloBD.qSS_QueryArt do
      begin
        SQL.clear;
        SQL.Add(' select * from SubReceta where id_subreceta=' +
          SgIngredientes.Rows[SgIngredientes.row].strings[1]);
        open;
        costo := CantReceta * FnCostoSubSubReceta
          (strtoint(SgIngredientes.Rows[SgIngredientes.row].strings[1]));
        SgIngredientes.Rows[SgIngredientes.row].strings[5] :=
          Format('%12.0f', [costo]);
        close;
      end;
    R_ActualizaTotales;
    SgIngredientes.Col := 3;
    BtnAgregar.SetFocus;
  end;
end;

procedure TFrmRecetas.R_VolverClick(Sender: TObject);
begin
  qSS_Articulo.close;
  tSSTUnidad.close;
  ModuloBD.qSS_QueryArt.close;
  FrmRecetas.close;
end;

procedure TFrmRecetas.EprecioChange(Sender: TObject);
begin

  if (FrmRecetas.EPorciones.Text <> '') then
    R_ActualizaTotales;

end;

procedure TFrmRecetas.BtnAgregarClick(Sender: TObject);
var
  rendimiento: Integer;
begin
  rendimiento := strtoint(trim(txtRendimiento.Text));
  if ((SgIngredientes.rowcount > 2) and (rendimiento <> 100)) then
  begin
    ShowMessage('El % de rendimiento es sólo aplicable a un artículo');
    exit;
  end;

  if (SgIngredientes.Rows[SgIngredientes.row].strings[0] = 'R') or
    (SgIngredientes.Rows[SgIngredientes.row].strings[0] = 'I') then
  begin
    SgIngredientes.rowcount := SgIngredientes.rowcount + 1;
    SgIngredientes.row := SgIngredientes.row + 1;
    SgIngredientes.Col := 0;
    SgIngredientes.SetFocus;
  end;
end;

Procedure TFrmRecetas.CambiaUnidad(id: string);
begin
  ModuloBD.qSS_QueryArt.SQL.clear;
  ShowMessage('select u.Abrev from Unidad u where u.Id_unidad in ' +
    ' (select c.id_unid_receta from conversion_unid c, articulo a ' +
    ' where a.Id_articulo=c.Id_articulo ' + ' and a.id_articulo=' + id +
    '      )');
  ModuloBD.qSS_QueryArt.SQL.Add
    ('select u.Abrev from Unidad u where u.Id_unidad in ' +
    ' (select c.id_unid_receta from conversion_unid c, articulo a ' +
    ' where a.Id_articulo=c.Id_articulo ' + ' and a.id_articulo=' + id +
    '      )');
  ModuloBD.qSS_QueryArt.open;
  FrmRecetas.Unidad.clear;
  while not ModuloBD.qSS_QueryArt.eof do
  begin
    FrmRecetas.Unidad.items.Add(ModuloBD.qSS_QueryArt.Fieldbyname('Abrev')
      .asString);
    FrmRecetas.Unidad.Text := ModuloBD.qSS_QueryArt.Fieldbyname
      ('Abrev').asString;
    FrmRecetas.SgIngredientes.Rows[FrmRecetas.SgIngredientes.row].strings[4] :=
      ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').asString;
    ModuloBD.qSS_QueryArt.Next;
  end;
end;

Function TFrmRecetas.FnIngRecetasOK(SG: TStringGrid): Boolean;
var
  i, Code, id: Integer;
begin
  FnIngRecetasOK := True;
  for i := 1 to SG.rowcount - 1 do
    if (trim(SG.Rows[i].strings[0]) <> '') and
      (trim(SG.Rows[i].strings[1]) <> '') then
    begin
      if (SG.Rows[i].strings[0] = 'I') then
      begin
        Val(SG.Rows[i].strings[1], id, Code);
        if (Code = 0) then
        begin
          with ModuloBD.qSS3 do
          begin
            SQL.clear;
            SQL.Add('select nombre from articulo where id_articulo=' +
              IntToStr(id));
            open;
            if not eof then
            begin
              if (Fieldbyname('nombre').asString <> SG.Rows[i].strings[2]) then
              begin
                ShowMessage('Código: ' + IntToStr(id) +
                  ' no coincide con Nombre: ' + SG.Rows[i].strings[2]);
                FnIngRecetasOK := False;
              end;
            end
            else
            begin
              ShowMessage('No se pudo encontrar Articulo con Código: ' +
                IntToStr(id));
              FnIngRecetasOK := False;
            end;
          end;
        end;
      end;
      if (SG.Rows[i].strings[0] = 'R') then
      begin
        Val(SG.Rows[i].strings[1], id, Code);
        if (Code = 0) then
        begin
          with ModuloBD.qSS3 do
          begin
            SQL.clear;
            SQL.Add('select nombre from SubReceta where id_subreceta=' +
              IntToStr(id));
            open;
            if not eof then
            begin
              if (Fieldbyname('nombre').asString <> SG.Rows[i].strings[2]) then
              begin
                ShowMessage('Código: ' + IntToStr(id) +
                  ' no coincide con Nombre: ' + SG.Rows[i].strings[2]);
                FnIngRecetasOK := False;
              end;
            end
            else
            begin
              ShowMessage('No se pudo encontrar Articulo con Código: ' +
                IntToStr(id));
              FnIngRecetasOK := False;
            end;
          end;
        end;
      end;
    end;
end;

procedure TFrmRecetas.SgIngredientesMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  SgIngredientes.Col := 0;
end;

procedure TFrmRecetas.FormShow(Sender: TObject);
begin
  _FrmRecetas := True;

  // BY HSB
  if not qSS_Articulo.Active then
    qSS_Articulo.Active := True;
  if not tSSSubReceta.Active then
    tSSSubReceta.Active := True;
  if not tSSTUnidad.Active then
    tSSTUnidad.Active := True;

  si := TStringList.Create;

end;

procedure TFrmRecetas.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if si <> nil then
    si.free;

  _FrmRecetas := False;
end;

procedure TFrmRecetas.EprecioExit(Sender: TObject);
Var
  PNeto: real;
begin
  if trim(FrmRecetas.Eprecio.Text) <> '' then
  Begin
    PNeto := StrToFloat(Eprecio.Text);
    PNeto := PNeto / ((gIVA / 100) + 1);
    PrecioNeto.Caption := Format('%12.2f', [PNeto]);
    R_ActualizaTotales;
  End;

end;

procedure TFrmRecetas.EPorcionesExit(Sender: TObject);
var
  i, cod: Integer;
begin
  Val(FrmRecetas.EPorciones.Text, i, cod);
  If cod <> 0 then
  begin
    ShowMessage('Porción inválida');
    FrmRecetas.EPorciones.SetFocus;
    exit;
  end;

  If strtoint(FrmRecetas.EPorciones.Text) = 0 then
  begin
    ShowMessage('Porción no puede ser Cero');
    FrmRecetas.EPorciones.SetFocus;
    exit;
  end;

  if (FrmRecetas.EPorciones.Text <> '') then
    R_ActualizaTotales;
end;

procedure TFrmRecetas.EprecioKeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9', Chr(8)]) then
    Key := Chr(0);
end;

procedure TFrmRecetas.EPorcionesKeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9', Chr(8), Chr(46)]) then
    Key := Chr(0);
end;

procedure TFrmRecetas.txtRendimientoKeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9', Chr(8), Chr(46)]) then
    Key := Chr(0);
end;

procedure TFrmRecetas.Txt_PorcenVariacionKeyPress(Sender: TObject;
  var Key: Char);
begin
  If not(Key in ['0' .. '9', Chr(8), Chr(46)]) then
    Key := Chr(0);
end;

procedure TFrmRecetas.chkActivarCodigoBarraClick(Sender: TObject);
begin
  if chkActivarCodigoBarra.Checked = True then
  begin
    grpCodigoBarra.Enabled := True;
    lblCodigo.Enabled := True;
    txtCodigo.Enabled := True;
    btnEnter.Enabled := True;
    chkIngresarCantidad.Enabled := True;
    txtCodigo.SetFocus;
  end
  else
  begin
    grpCodigoBarra.Enabled := False;
    lblCodigo.Enabled := False;
    txtCodigo.Enabled := False;
    btnEnter.Enabled := False;
    chkIngresarCantidad.Enabled := False;
  end;
end;

procedure TFrmRecetas.chkIngresarCantidadClick(Sender: TObject);
begin
  txtCodigo.SetFocus;
end;

procedure TFrmRecetas.txtCodigoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Ord(Key) = 13 then
    btnEnterClick(Sender);
end;

procedure TFrmRecetas.btnEnterClick(Sender: TObject);
var
  SQL: string;
  Cantidad: string;
  i, Code: Integer;
  F: extended;
  NombreArticulo: string;
begin
  // BUSCAR EL CODIGO DE BARRA
  SQL := 'SELECT id_articulo, nombre FROM articulo ' +
    'WHERE codigo_barra_ucompra=''' + trim(txtCodigo.Text) + '''';
  PQueryADO(ModuloBD.qSS_QBarra, SQL, 'o', 'Consulta código de barra');
  if ModuloBD.qSS_QBarra.eof then
  begin
    Application.MessageBox('¡Código de barra no existe!', 'Error',
      MB_ICONERROR);
    Cantidad := '';
    txtCodigo.Text := '';
    txtCodigo.SetFocus;
    exit;
  end;

  // SI ES QUE HAY QUE INGRESAR CANTIDAD AL TIRO
  if chkIngresarCantidad.Checked = True then
  begin
    Code := 1;
    NombreArticulo := ModuloBD.qSS_QBarra.Fieldbyname('nombre').asString;
    while Code <> 0 do
    begin
      Cantidad := InputBox('BackOffice',
        NombreArticulo + ' - Ingrese cantidad : ', '');
      Val(trim(Cantidad), F, Code);
      // BOTON ESCAPE
      if Cantidad = '' then
      begin
        Code := 0;
        txtCodigo.Text := '';
        txtCodigo.SetFocus;
        exit;
      end;
      // VALIDAR CANTIDAD
      if Code <> 0 then
        MessageDlg('¡Ingrese una cantidad válida!', mtError, [mbOk], 0);
    end;
  end;

  SgIngredientes.row := SgIngredientes.rowcount - 1;
  SgIngredientes.Col := 0;
  SgIngredientes.cells[SgIngredientes.Col, SgIngredientes.row] := 'I';
  SgIngredientes.cells[1, SgIngredientes.row] := ModuloBD.qSS_QBarra.Fieldbyname
    ('id_articulo').asString;
  SendKeys('{TAB}', False);
  SendKeys('{TAB}', False);
  SendKeys('{TAB}', False);
  SendKeys('{TAB}', False);
  SendKeys('{TAB}', False);
  SendKeys('{TAB}', False);

  if Cantidad <> '' then
    SgIngredientes.cells[3, SgIngredientes.row] := trim(Cantidad)
  else
    SgIngredientes.cells[3, SgIngredientes.row] := '1';

  SgIngredientes.SetFocus;
  txtCodigo.Text := '';
end;

procedure TFrmRecetas.SgIngredientesKeyPress(Sender: TObject; var Key: Char);
begin
  If Key = Chr(13) then
    Key := Chr(0);

  If SgIngredientes.Col = 3 then
  begin
    If not(Key in ['0' .. '9', Chr(8), Chr(46)]) then
      Key := Chr(0);
  end;

  if (SgIngredientes.Col = 0) and (HABILITA_SUBRECETAS = True) then
  begin
    If SgIngredientes.Col = 0 then
    begin
      If not(Key in ['i', 'I', 'r', 'R', Chr(8), Chr(46)]) then
        Key := Chr(0);
    end;
  end;

  if (SgIngredientes.Col = 0) and (HABILITA_SUBRECETAS = False) then
  begin
    If SgIngredientes.Col = 0 then
    begin
      If not(Key in ['i', 'I', Chr(8), Chr(46)]) then
        Key := Chr(0);
    end;
  end;

end;

function TFrmRecetas.Text2BD(S: String): String;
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

procedure TFrmRecetas.enombreExit(Sender: TObject);
begin
  enombre.Text := trim(Text2BD(enombre.Text));
end;

procedure TFrmRecetas.edescripcionExit(Sender: TObject);
begin
  edescripcion.Text := trim(Text2BD(edescripcion.Text));
end;

end.
