unit URecetaNotasPedido;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  CHILDWIN, Grids, StdCtrls, Buttons, Db, DBGrids, DBCtrls, DecGral,
  DmBD, math,
  ComCtrls, shared, Sndkey32, Data.Win.ADODB, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmRecetasNotasPedido = class(TForm)
    Aceptar: TcxButton;
    CostoPorcion: TLabel;
    LblCosto: TLabel;
    CostoTotal: TLabel;
    LblMargen: TLabel;
    Margen: TLabel;
    LblpCosto: TLabel;
    PorcCosto: TLabel;
    SgIngredientes: TStringGrid;
    Unidad: TComboBox;
    R_Volver: TcxButton;
    Label1: TLabel;
    Label7: TLabel;
    PrecioNeto: TLabel;
    GroupBox1: TGroupBox;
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
    qSS_Query1: TADOQuery;
    DataSource1: TDataSource;
    cbrecetas: TDBLookupComboBox;
    Label8: TLabel;
    Label9: TLabel;
    cantrecetas: TEdit;
    Memingredientes: TFDMemTable;
    Memingredientesanombre: TStringField;
    Memingredientesid_articulo: TIntegerField;
    Memingredientescantidad: TFloatField;
    Memingredientesunidad: TStringField;
    Memingredientescosto: TFloatField;
    Label10: TLabel;
    eddescrip: TEdit;
    GroupBox3: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    Label2: TLabel;
    LblPrecio: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    enombre: TEdit;
    edescripcion: TEdit;
    EPorciones: TEdit;
    Eprecio: TEdit;
    txtRendimiento: TEdit;
    Txt_PorcenVariacion: TEdit;
    Query3: TADOQuery;
    qSS_Query1id_receta: TIntegerField;
    qSS_Query1nombre: TWideStringField;
    procedure FormCreate(Sender: TObject);
    procedure CantidadChange(Sender: TObject);
    procedure AceptarClick(Sender: TObject);
    procedure SgIngredientesSelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure SgIngredientesKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure UnidadChange(Sender: TObject);
    procedure R_VolverClick(Sender: TObject);
    procedure EprecioChange(Sender: TObject);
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
    procedure txtCodigoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnEnterClick(Sender: TObject);
    procedure SgIngredientesKeyPress(Sender: TObject; var Key: Char);
    procedure enombreExit(Sender: TObject);
    function Text2BD(S: String): String;
    procedure edescripcionExit(Sender: TObject);
    procedure cantrecetasExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    SwOk: Boolean;
    si: TStringList;
    tipo: string;
    procedure R_ActualizaTotales;
    Procedure CambiaUnidad(id: string);
    Function FnIngRecetasOK(SG: TStringGrid): Boolean;
    procedure generarnotapedido;
    procedure traerreceta;
    function LastId: Integer;

  end;

var
  FrmRecetasNotasPedido: TFrmRecetasNotasPedido;
  CantReceta, Total: Double;
  GRow, GCol: Integer;
  ingrediente: TStrings;
  TotalReceta: real;
  aceptonp: Boolean;

implementation

uses Main, UFrmMArticulos, UFrmSolicituPedido, UFrmMSubRecetas;

{$R *.DFM}

procedure TFrmRecetasNotasPedido.FormCreate(Sender: TObject);
var
  StringList: TStrings;

begin

   StringList := TStringList.Create;

   with StringList do begin

      if   HABILITA_SUBRECETAS = True
      then Add('I/R')
      else Add('I');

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

procedure TFrmRecetasNotasPedido.CantidadChange(Sender: TObject);
begin
  FrmRecetasNotasPedido.Unidad.visible := True;
end;

procedure TFrmRecetasNotasPedido.cantrecetasExit(Sender: TObject);
begin
  traerreceta;

end;

procedure TFrmRecetasNotasPedido.AceptarClick(Sender: TObject);
var

   i, id_receta, rendimiento, chk_elab, rec_prod: Integer;
   S: string;
   lafecha:tdatetime;

begin

   for i := 1 to SgIngredientes.rowcount - 1 do begin

      if (SgIngredientes.Rows[i].strings[1] <> '') then begin

         if (SgIngredientes.Rows[i].strings[5] = '') then begin

            ShowMessage('El articulo "' + SgIngredientes.Rows[i].strings[1] + '-' + SgIngredientes.Rows[i].strings[2]
                      + '" tiene el costo en blanco. Verifiquelo');

            exit;

         end;

      end;

   end;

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

      ShowMessage('El % de rendimiento es aplicable ' + Chr(10) + 'sólo a un artículo ingrediente');

      exit;

   end;

   if   not FnIngRecetasOK(SgIngredientes)
   then exit;

   if MessageDlg('CONFIRMA GENERACION DE LA NOTA DE PEDIDO' + #13#13 + ' ¿ESTA SEGURO?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

      generarnotapedido;

      if aceptonp then begin

         S := 'select id_operador,id_perfil from operador where login=' + QuotedStr(mainform.login);

         Query3.close;
         Query3.sql.Clear;
         Query3.sql.Add(S);
         Query3.open;

         operador := Query3.FieldByName('id_operador').AsInteger;

         // BY HSB
         S := 'select codigo,valor,activo from parametro where codigo=248';

         ModuloBD.qSS_Query1.close;
         ModuloBD.qSS_Query1.sql.Clear;
         ModuloBD.qSS_Query1.sql.Add(S);
         ModuloBD.qSS_Query1.open;

         if ModuloBD.qSS_Query1.FieldByName('valor').AsInteger = 1 then begin

            S := 'select diafiscal from conf_sistema ';

            ModuloBD.qSS_Query1.close;
            ModuloBD.qSS_Query1.sql.Clear;
            ModuloBD.qSS_Query1.sql.Add(S);
            ModuloBD.qSS_Query1.open;

            lafecha:= ModuloBD.qSS_Query1.FieldByName('diafiscal').Asdatetime;

         end
         else begin

            lafecha := date;

         end;

         S := ' INSERT INTO recetas_notapedido (fecha,hora,id_receta,cantidad,id_notapedido,id_operador,descripcion) '
            + ' VALUES (' + QuotedStr(Fechabd(lafecha)) + ',' + QuotedStr(TimeToStr(time)) + ','
            + inttostr(cbrecetas.KeyValue) + ',' + trim(cantrecetas.Text)
            + ',' + inttostr(LastId) + ',' + inttostr(operador) + ',' + QuotedStr(eddescrip.Text) + ')';

         PQueryADO(ModuloBD.qSS, S, 'e', 'Insercion Receta NP');

      end;

   end;

   qSS_Articulo.close;

   tSSTUnidad.close;

   tSSSubReceta.close;

   ModuloBD.qSS_QueryArt.close;

   FrmRecetasNotasPedido.close;

end;

procedure TFrmRecetasNotasPedido.SgIngredientesSelectCell(Sender: TObject;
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
          FrmRecetasNotasPedido.UnidadChange(Sender);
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

procedure TFrmRecetasNotasPedido.SgIngredientesKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var

  Sw, SwSub, Sw2, SwEntero : boolean;

  Code, i, Entero, Largo, Numero, FilaActual, j, cont, errorresul : integer;

  Cantidad, S, valorTmp : string;

  float: extended;

  Cantidad2: real;

begin

   if not(HABILITA_SUBRECETAS) then begin

      if (UpperCase(SgIngredientes.Rows[SgIngredientes.row].strings[0]) = 'R') then begin

         SgIngredientes.Rows[SgIngredientes.row].strings[0] := 'I';

         exit;

      end;

   end;

   Sw    := False;
   SwSub := False;
   Sw2   := False;
   SwOk  := False;

   if (Key in [VK_TAB]) and (SgIngredientes.Col = 1) then begin

      FilaActual := SgIngredientes.row;

      cont := 0;

      for j := 1 to SgIngredientes.rowcount - 1 do

      if   (trim(SgIngredientes.Rows[FilaActual].strings[1]) = trim(SgIngredientes.Rows[j].strings[1])) and
           (UpperCase(SgIngredientes.Rows[j].strings[0]) = 'I')
      then cont := cont + 1;

      if cont > 1 then begin

         ShowMessage('Este Artículo ya fue ingresado en la receta.');

         exit;

      end;

      cont := 0;

      for j := 1 to SgIngredientes.rowcount - 1 do

      if   (trim(SgIngredientes.Rows[FilaActual].strings[1]) = trim(SgIngredientes.Rows[j].strings[1])) and
           (UpperCase(SgIngredientes.Rows[j].strings[0]) = 'R')
      then cont := cont + 1;

      if cont > 1 then begin

         ShowMessage('Esta Receta ya fue ingresada');

         exit;

      end;

   end;

   if (Key in [VK_TAB]) then begin

      if   (UpperCase(SgIngredientes.Rows[SgIngredientes.row].strings[0]) = 'I') and (Length(SgIngredientes.Rows[SgIngredientes.row].strings[0]) = 1) and
           (SgIngredientes.Col = 1) and (SgIngredientes.Rows[SgIngredientes.row].strings[1] <> '')
      then begin

         Val(SgIngredientes.Rows[SgIngredientes.row].strings[1], i, Code);

         if Code <> 0 then begin

            ShowMessage('Código debe ser Numérico');

            SgIngredientes.Col := 0;

            SgIngredientes.Rows[SgIngredientes.row].strings[1] := '';

         end
         else begin

            // BY HSB
            if articuloinactivo(SgIngredientes.Rows[SgIngredientes.row].strings[1]) then begin

               SgIngredientes.Rows[SgIngredientes.row].strings[2] := '';

               ShowMessage('El articulo esta inactivo!.');

               exit;

            end;

            qSS_Articulo.open;
            qSS_Articulo.First;

            while (not qSS_Articulo.eof) and (Sw = False) do begin

               if (strtoint(SgIngredientes.Rows[SgIngredientes.row].strings[1])) = (qSS_ArticuloID_ARTICULO.Value) then begin

                 SgIngredientes.Rows[SgIngredientes.row].strings[2] := qSS_Articulo.FieldValues['Nombre'];

                 Sw   := True;
                 SwOk := True;

               end
               else qSS_Articulo.Next;

            end;

            if Sw = True then begin

               ModuloBD.qSS_QueryArt.sql.Clear;

               S := 'select c.id_unid_receta from conversion_unid c, articulo a where a.Id_articulo=c.Id_articulo '
                  + 'and a.nombre=''' + SgIngredientes.Rows[SgIngredientes.row].strings[2] + '''';

               PQueryADO(ModuloBD.qSS, S, 'o', '');

               S := 'select u.Abrev from Unidad u where u.Id_unidad =' + ModuloBD.qSS.FieldByName('id_unid_receta').asString;

               PQueryADO(ModuloBD.qSS_QueryArt, S, 'o', '');

               FrmRecetasNotasPedido.Unidad.Clear;

               while not ModuloBD.qSS_QueryArt.eof do begin

                  FrmRecetasNotasPedido.Unidad.items.Add(ModuloBD.qSS_QueryArt.FieldByName('Abrev').asString);
                  FrmRecetasNotasPedido.Unidad.Text := ModuloBD.qSS_QueryArt.FieldByName('Abrev').asString;
                  SgIngredientes.Rows[SgIngredientes.row].strings[4] := ModuloBD.qSS_QueryArt.FieldByName('Abrev').asString;

                  ModuloBD.qSS_QueryArt.Next;

               end;

            end;

            SgIngredientes.Col := 2;

            SgIngredientes.SetFocus;

         end; // else if code <> 0 then

      end; // if (sgingredientes.col=1) then

      if   (UpperCase(SgIngredientes.Rows[SgIngredientes.row].strings[0]) = 'R') and (Length(SgIngredientes.Rows[SgIngredientes.row].strings[0]) = 1) and
           (SgIngredientes.Col = 1) and (SgIngredientes.Rows[SgIngredientes.row].strings[1] <> '')
      then begin

         Val(SgIngredientes.Rows[SgIngredientes.row].strings[1], i, Code);

         if Code <> 0 then begin

            ShowMessage('Código debe ser Numérico');

            SgIngredientes.Col := 0;

            SgIngredientes.Rows[SgIngredientes.row].strings[1] := '';

         end
         else begin

            tSSSubReceta.open;
            tSSSubReceta.First;

            while (not tSSSubReceta.eof) and (SwSub = False) do begin

               if (strtoint(SgIngredientes.Rows[SgIngredientes.row].strings[1])) = (tSSSubRecetaID_SUBRECETA.Value) then begin

                  SgIngredientes.Rows[SgIngredientes.row].strings[2] := tSSSubReceta.FieldValues['Nombre'];

                  SwSub := True;

                  SwOk := True;

               end
               else tSSSubReceta.Next;

            end;

            if SwSub = True then begin

               tSSTUnidad.open;

               tSSTUnidad.Edit;

               tSSTUnidad.First;

               while (not tSSTUnidad.eof) and (Sw2 = False) do

               if tSSTUnidadID_UNIDAD.Value = tSSSubRecetaUNIDPROD.Value then begin

                  SgIngredientes.Rows[SgIngredientes.row].strings[4] := tSSTUnidadABREV.Text;

                  Sw2 := True;

               end
               else tSSTUnidad.Next;

            end; // if sw=true

            SgIngredientes.Col := 2;
            SgIngredientes.SetFocus;

         end; // if code <> 0 then

      end; // if  (sgingredientes.col=1) then

      if (UpperCase(SgIngredientes.Rows[SgIngredientes.row].strings[0]) <> 'I') and (UpperCase(SgIngredientes.Rows[SgIngredientes.row].strings[0]) <> 'R') or
         (SgIngredientes.Rows[SgIngredientes.row].strings[0] = '') and (Length(SgIngredientes.Rows[SgIngredientes.row].strings[0]) > 1) and
         (SgIngredientes.Col = 0)
      then begin

         ShowMessage('Ingrese I(ingrediente) ó R(SubReceta) en Columna I/R');

         SgIngredientes.Rows[SgIngredientes.row].strings[0] := '';

         SgIngredientes.Col := 5;

         SgIngredientes.SetFocus;

      end;

      if (SgIngredientes.Col = 2) and (SgIngredientes.Rows[SgIngredientes.row].strings[2] <> '') then begin

         if (Sw = False) and (SgIngredientes.Rows[SgIngredientes.row].strings[0] = 'I') then begin

            FrmRecetasNotasPedido.SgIngredientes.cells[5, SgIngredientes.row] := '';
            FrmMArticulos.Epatron.Text := SgIngredientes.Rows[SgIngredientes.row].strings[2];

            FrmMArticulos.chkActivos.visible := False;
            FrmMArticulos.RadioButton2.Checked := True;

            VALIDA_SINICIAL := True;

            if not(CREACION_ARTICULOS_DOC) then begin

               FrmMArticulos.Nuevo.Enabled   := False;
               FrmMArticulos.Editar.Enabled  := False;
               FrmMArticulos.Borrar.Enabled  := False;
               FrmMArticulos.Nuevo1.Enabled  := False;
               FrmMArticulos.Editar1.Enabled := False;
               FrmMArticulos.Borrar1.Enabled := False;

            end
            else
            if CREACION_ARTICULOS_DOC then begin

               VALIDA_SINICIAL := False;

               FrmMArticulos.Nuevo.Enabled   := True;
               FrmMArticulos.Editar.Enabled  := False;
               FrmMArticulos.Borrar.Enabled  := False;
               FrmMArticulos.Nuevo1.Enabled  := True;
               FrmMArticulos.Editar1.Enabled := False;
               FrmMArticulos.Borrar1.Enabled := False;

            end;

            FrmMArticulos.ShowModal;
            FrmMArticulos.Epatron.Text := '';
            FrmMArticulos.close;

         end
         else
         if (SwSub = False) and (SgIngredientes.Rows[SgIngredientes.row].strings[0] = 'R') then begin

            FrmRecetasNotasPedido.SgIngredientes.cells[5, SgIngredientes.row] := '';
            Application.CreateForm(TFrmMSubRecetas, FrmMSubRecetas);

            FrmMSubRecetas.Epatron.Text := SgIngredientes.Rows[SgIngredientes.row].strings[2];
            FrmMSubRecetas.RadioButton2.Checked := True;
            FrmMSubRecetas.ShowModal;
            FrmMSubRecetas.Epatron.Text := '';
            FrmMSubRecetas.close;
            FrmMSubRecetas.destroy;

         end;

         SgIngredientes.Col := 2;
         SgIngredientes.SetFocus;

      end
      else
      if (SgIngredientes.Col = 2) and (SgIngredientes.Rows[SgIngredientes.row].strings[2] = '') then begin

         if (SgIngredientes.Col = 2) and (SgIngredientes.Rows[SgIngredientes.row].strings[0] = 'R') then begin

            FrmRecetasNotasPedido.SgIngredientes.cells[5, SgIngredientes.row] := '';
            Application.CreateForm(TFrmMSubRecetas, FrmMSubRecetas);
            FrmMSubRecetas.ShowModal;
            FrmMSubRecetas.close;
            FrmMSubRecetas.destroy;

         end
         else
         if (SgIngredientes.Col = 2) and (SgIngredientes.Rows[SgIngredientes.row].strings[0] = 'I') then begin

            FrmRecetasNotasPedido.SgIngredientes.cells[5, SgIngredientes.row] := '';
            FrmMArticulos.chkActivos.visible := False;
            FrmMArticulos.ShowModal;
            FrmMArticulos.close;

         end;

         if SgIngredientes.Rows[SgIngredientes.row].strings[2] <> '' then begin

            SgIngredientes.Col := 2;
            SwOk := True;

         end
         else SgIngredientes.Col := 1;

         SgIngredientes.SetFocus;

      end;

      if (SgIngredientes.Col = 3) and (SgIngredientes.Rows[SgIngredientes.row].strings[3] <> '') then begin

         valorTmp := StringReplace(SgIngredientes.Rows[SgIngredientes.row].strings[3], ',', '.', []);

         if   (valorTmp <> SgIngredientes.Rows[SgIngredientes.row].strings[3])
         then SgIngredientes.Rows[SgIngredientes.row].strings[3] := valorTmp;

         Entero := 1;
         SwEntero := True;
         Largo := (Length(SgIngredientes.Rows[SgIngredientes.row].strings[3]));

         while (Entero <= Largo) and SwEntero do begin

            Cantidad  := SgIngredientes.Rows[SgIngredientes.row].strings[3][Entero];
            Cantidad2 := StrToFloat(SgIngredientes.Rows[SgIngredientes.row].strings[3]);

            if (Cantidad2 <= 0) then begin

               ShowMessage('La cantidad debe ser mayor que cero');
               SgIngredientes.Col := SgIngredientes.Col - 1;
               SgIngredientes.Rows[SgIngredientes.row].strings[3] := '';
               exit;

            end;

            if (Cantidad <> '.') then begin

               Val(Cantidad, Numero, Code);

               if   (Code <> 0)
               then SwEntero := False
               else Inc(Entero);

            end
            else Inc(Entero);

         end; // while

         if SwEntero = False then begin

           ShowMessage('Ingrese sólo números y sin coma');
           SgIngredientes.Col := 2;
           SgIngredientes.Rows[SgIngredientes.row].strings[3] := '';
           SgIngredientes.SetFocus;

         end
         else
         if   (SwEntero) and (SgIngredientes.Rows[SgIngredientes.row].strings[0] <> '') and
              (SgIngredientes.Rows[SgIngredientes.row].strings[1] <> '') and
              (SgIngredientes.Rows[SgIngredientes.row].strings[2] <> '')
         then FrmRecetasNotasPedido.UnidadChange(Sender)
         else
         if (SgIngredientes.Rows[SgIngredientes.row].strings[0] = '') then begin

            ShowMessage('Ingrese I(Ingrediente) ó R(SubReceta)');
            SgIngredientes.Col := 0;
            SgIngredientes.SetFocus;

         end
         else
         if (SgIngredientes.Rows[SgIngredientes.row].strings[1] = '') then begin

            ShowMessage('Ingrese Código');
            SgIngredientes.Col := 0;
            SgIngredientes.SetFocus;

         end
         else
         if (SgIngredientes.Rows[SgIngredientes.row].strings[2] = '') then begin

            ShowMessage('Ingrese Nombre');
            SgIngredientes.Col := 1;
            SgIngredientes.SetFocus;

         end

      end
      else Val(SgIngredientes.Rows[SgIngredientes.row].strings[3], float, errorresul);

     if (SgIngredientes.Col = 3) and (errorresul <> 0) then begin

        ShowMessage('Error, debe ingresar la cantidad');

        SgIngredientes.Col := 2;

        SgIngredientes.SetFocus;

     end;

     if (SgIngredientes.Col = 3) and (StrToFloat(SgIngredientes.Rows[SgIngredientes.row].strings[3]) <= 0) then begin

        ShowMessage('Error, la cantidad no puede ser menor o igual a cero');

        SgIngredientes.Col := 2;

        SgIngredientes.SetFocus;

     end;

     if (SgIngredientes.Col = 4) and (SgIngredientes.Rows[SgIngredientes.row].strings[4] = '') then begin

        ShowMessage('Ingrese Correctamente los Datos');

        SgIngredientes.Rows[SgIngredientes.row].strings[0] := '';
        SgIngredientes.Rows[SgIngredientes.row].strings[1] := '';
        SgIngredientes.Rows[SgIngredientes.row].strings[2] := '';
        SgIngredientes.Rows[SgIngredientes.row].strings[3] := '';

        SgIngredientes.Col := 0;

        SgIngredientes.SetFocus;

     end;

     if (SgIngredientes.Col = 3) and (SgIngredientes.Rows[SgIngredientes.row].strings[4] = '') then begin

        ShowMessage('Ingrese Correctamente los Datos');

        SgIngredientes.Rows[SgIngredientes.row].strings[0] := '';
        SgIngredientes.Rows[SgIngredientes.row].strings[1] := '';
        SgIngredientes.Rows[SgIngredientes.row].strings[2] := '';
        SgIngredientes.Rows[SgIngredientes.row].strings[3] := '';

        SgIngredientes.Col := 0;

        SgIngredientes.SetFocus;

     end;

     if (SgIngredientes.Col = 5) then begin

       SgIngredientes.rowcount := SgIngredientes.rowcount + 1;
       SgIngredientes.row      := SgIngredientes.row + 1;

     end;

   end; // if ((Key in [VK_TAB]) then

end;

procedure TFrmRecetasNotasPedido.R_ActualizaTotales;
var
  i, cod: Integer;
  RCostoTotal, RCostoPorcion, Precio: real;
  PNeto: real;
begin

  RCostoTotal := 0;

  If trim(FrmRecetasNotasPedido.Eprecio.Text) <> '' then
    Precio := StrToFloat(FrmRecetasNotasPedido.Eprecio.Text)
  else
    Precio := 0;

  for i := 1 to FrmRecetasNotasPedido.SgIngredientes.rowcount - 1 do
  begin
    if FrmRecetasNotasPedido.SgIngredientes.Rows[i].strings[5] <> '' then
      RCostoTotal :=
        RoundTo(RCostoTotal + StrToFloat(FrmRecetasNotasPedido.SgIngredientes.
        Rows[i].strings[5]), -2);
  end;
  RCostoPorcion := RCostoTotal /
    StrToFloat(FrmRecetasNotasPedido.EPorciones.Text);
  FrmRecetasNotasPedido.CostoPorcion.Caption :=
    Format('%12.2f', [RCostoPorcion]);
  FrmRecetasNotasPedido.CostoTotal.Caption := Format('%12.2f', [RCostoTotal]);
  // frmRecetas.Margen.caption:=Format('%12.2f',[(Precio/((gIVA/100)+1))-RCostoTotal]);

  If (RCostoTotal > 0) and (Precio > 0) then
    // FrmRecetas.PorcCosto.caption:=Format('%6.2f',[RCostoTotal*100/((Precio/((gIVA/100)+1))-RCostoTotal)])
    FrmRecetasNotasPedido.PorcCosto.Caption :=
      Format('%12.2f', [100 - ((((Precio / ((gIVA / 100) + 1)) - RCostoTotal) *
      100) / (Precio / ((gIVA / 100) + 1)))])
  else
    FrmRecetasNotasPedido.PorcCosto.Caption := '0';

  // BY HSB
  PNeto := StrToFloat(Eprecio.Text);
  PNeto := PNeto / ((gIVA / 100) + 1);
  PrecioNeto.Caption := Format('%12.2f', [PNeto]);

  // BY HSB
  FrmRecetasNotasPedido.Margen.Caption :=
    Format('%12.2f', [PNeto - RCostoTotal]);

end;

procedure TFrmRecetasNotasPedido.UnidadChange(Sender: TObject);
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
        sql.Clear;
        sql.Add(' select a.impuesto1,a.impuesto2,a.id_articulo, c.InvXCompra,c.invxutilizable,c.RecetaXInv, a.Precio from conversion_unid c, articulo a '
          + ' where a.Id_articulo=c.Id_articulo ' + ' and a.id_articulo=' +
          SgIngredientes.Rows[SgIngredientes.row].strings[1]);
        open;
        imp1 := FieldByName('impuesto1').AsInteger / 100;
        imp2 := FieldByName('impuesto2').AsInteger / 100;

        if USA_DESPERDICIO then
          costo := CantReceta * FieldByName('Precio').AsFloat /
            (FieldByName('invxutilizable').AsFloat)
        Else
          costo := CantReceta * FieldByName('Precio').AsFloat /
            (FieldByName('RecetaXInv').AsFloat);

        SgIngredientes.Rows[SgIngredientes.row].strings[5] :=
          Format('%12.0f', [costo]);
        close;
      end;
    if (SgIngredientes.Rows[SgIngredientes.row].strings[0] = 'R') then
      with ModuloBD.qSS_QueryArt do
      begin
        sql.Clear;
        sql.Add(' select * from SubReceta where id_subreceta=' +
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
  end;
end;

procedure TFrmRecetasNotasPedido.R_VolverClick(Sender: TObject);
begin
  qSS_Articulo.close;
  tSSTUnidad.close;
  ModuloBD.qSS_QueryArt.close;
  close;
end;

procedure TFrmRecetasNotasPedido.EprecioChange(Sender: TObject);
begin

  if (FrmRecetasNotasPedido.EPorciones.Text <> '') then
    R_ActualizaTotales;

end;

Procedure TFrmRecetasNotasPedido.CambiaUnidad(id: string);
begin
  ModuloBD.qSS_QueryArt.sql.Clear;
  ShowMessage('select u.Abrev from Unidad u where u.Id_unidad in ' +
    ' (select c.id_unid_receta from conversion_unid c, articulo a ' +
    ' where a.Id_articulo=c.Id_articulo ' + ' and a.id_articulo=' + id +
    '      )');
  ModuloBD.qSS_QueryArt.sql.Add
    ('select u.Abrev from Unidad u where u.Id_unidad in ' +
    ' (select c.id_unid_receta from conversion_unid c, articulo a ' +
    ' where a.Id_articulo=c.Id_articulo ' + ' and a.id_articulo=' + id +
    '      )');
  ModuloBD.qSS_QueryArt.open;
  FrmRecetasNotasPedido.Unidad.Clear;
  while not ModuloBD.qSS_QueryArt.eof do
  begin
    FrmRecetasNotasPedido.Unidad.items.Add
      (ModuloBD.qSS_QueryArt.FieldByName('Abrev').asString);
    FrmRecetasNotasPedido.Unidad.Text := ModuloBD.qSS_QueryArt.FieldByName
      ('Abrev').asString;
    FrmRecetasNotasPedido.SgIngredientes.Rows
      [FrmRecetasNotasPedido.SgIngredientes.row].strings[4] :=
      ModuloBD.qSS_QueryArt.FieldByName('Abrev').asString;
    ModuloBD.qSS_QueryArt.Next;
  end;
end;

Function TFrmRecetasNotasPedido.FnIngRecetasOK(SG: TStringGrid): Boolean;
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
            sql.Clear;
            sql.Add('select nombre from articulo where id_articulo=' +
              inttostr(id));
            open;
            if not eof then
            begin
              if (FieldByName('nombre').asString <> SG.Rows[i].strings[2]) then
              begin
                ShowMessage('Código: ' + inttostr(id) +
                  ' no coincide con Nombre: ' + SG.Rows[i].strings[2]);
                FnIngRecetasOK := False;
              end;
            end
            else
            begin
              ShowMessage('No se pudo encontrar Articulo con Código: ' +
                inttostr(id));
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
            sql.Clear;
            sql.Add('select nombre from SubReceta where id_subreceta=' +
              inttostr(id));
            open;
            if not eof then
            begin
              if (FieldByName('nombre').asString <> SG.Rows[i].strings[2]) then
              begin
                ShowMessage('Código: ' + inttostr(id) +
                  ' no coincide con Nombre: ' + SG.Rows[i].strings[2]);
                FnIngRecetasOK := False;
              end;
            end
            else
            begin
              ShowMessage('No se pudo encontrar Articulo con Código: ' +
                inttostr(id));
              FnIngRecetasOK := False;
            end;
          end;
        end;
      end;
    end;
end;

procedure TFrmRecetasNotasPedido.SgIngredientesMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  SgIngredientes.Col := 0;
end;

procedure TFrmRecetasNotasPedido.FormShow(Sender: TObject);
begin

   _FrmRecetas := True;

   if   HABILITA_SUBRECETAS = True
   then SgIngredientes.cells[0, 0] := 'I/R'
   else SgIngredientes.cells[0, 0] := 'I';

   SgIngredientes.cells[1, 0] := 'Código';
   SgIngredientes.cells[2, 0] := 'Nombre';
   SgIngredientes.cells[3, 0] := 'Cantidad';
   SgIngredientes.cells[4, 0] := 'Unidad';
   SgIngredientes.cells[5, 0] := 'Costo';

   // BY HSB
   if   not qSS_Articulo.Active
   then qSS_Articulo.Active := True;

   if   not tSSSubReceta.Active
   then tSSSubReceta.Active := True;

   if   not tSSTUnidad.Active
   then tSSTUnidad.Active := True;

   si := TStringList.Create;

   qSS_Query1.close;

   qSS_Query1.open;

end;

procedure TFrmRecetasNotasPedido.generarnotapedido;
var
  i, ibodegacent, idunidinventario: Integer;
  S: string;
begin

  aceptonp := True;

  S := 'select * from bodega where nombre=' + QuotedStr('CENTRAL');

  ModuloBD.qSS_Q1.close;
  ModuloBD.qSS_Q1.sql.Clear;
  ModuloBD.qSS_Q1.sql.Add(S);
  ModuloBD.qSS_Q1.open;

  ibodegacent := ModuloBD.qSS_Q1.FieldByName('id_bodega').AsInteger;

  Application.CreateForm(TFrmSolicituPedido, FrmSolicituPedido);

  FrmSolicituPedido.Estado.Caption := 'Nueva';

  FrmSolicituPedido.bodegao.KeyValue := ibodegacent;

  FrmSolicituPedido.bodegad.KeyValue := 0;

  Memingredientes.Open;

  Memingredientes.First;

  i := 1;

  while not Memingredientes.eof do begin

    FrmSolicituPedido.detallenota.cells[0, i] := Memingredientes.FieldByName('id_articulo').asString;
    FrmSolicituPedido.detallenota.cells[1, i] := Memingredientes.FieldByName('anombre').asString;

    S := 'select RECETAXINV,ID_UNID_INVENTARIO from conversion_unid where ID_ARTICULO=' + QuotedStr(Memingredientes.FieldByName('id_articulo').asString);

    ModuloBD.qSS_Q1.close;
    ModuloBD.qSS_Q1.sql.Clear;
    ModuloBD.qSS_Q1.sql.Add(S);
    ModuloBD.qSS_Q1.open;

    FrmSolicituPedido.detallenota.cells[2, i] :=  formatfloat('0.000', (Memingredientes.FieldByName('cantidad').AsFloat / ModuloBD.qSS_Q1.FieldByName('RECETAXINV').AsFloat));

    idunidinventario := ModuloBD.qSS_Q1.FieldByName('ID_UNID_INVENTARIO').AsInteger;

    S := 'select nombre from unidad where id_unidad=' + inttostr(idunidinventario);

    ModuloBD.qSS_Q1.close;
    ModuloBD.qSS_Q1.sql.Clear;
    ModuloBD.qSS_Q1.sql.Add(S);
    ModuloBD.qSS_Q1.open;

    FrmSolicituPedido.detallenota.cells[3, i] := ModuloBD.qSS_Q1.FieldByName('nombre').asString;

    FrmSolicituPedido.QArticulos.Active := False;

    FrmSolicituPedido.QArticulos.sql.Text := 'select ar.id_articulo as id,ar.nombre as nombre,sb.cantidad as cantidad,un.nombre as unidad,ar.precio as costo '
                                           + 'from articulo ar, unidad un, conversion_unid cu,stock_bodega sb '
                                           + 'where ar.activo=1 and ar.id_articulo=cu.ID_ARTICULO and cu.ID_UNID_INVENTARIO=un.ID_UNIDAD '
                                           + 'and sb.id_bodega=' + inttostr(FrmSolicituPedido.bodegao.KeyValue)
                                           + ' and sb.ID_ARTICULO=ar.ID_ARTICULO and ar.id_articulo=' + QuotedStr(FrmSolicituPedido.detallenota.cells[0, i]);

    FrmSolicituPedido.QArticulos.Active := True;

    FrmSolicituPedido.detallenota.cells[4, i] := formatfloat('0.000', (FrmSolicituPedido.QArticulos.FieldByName('costo').AsFloat));

    Inc(i);

    Memingredientes.Next;

  end;

  if   FrmSolicituPedido.ShowModal = mrCancel
  then aceptonp := False;

end;

function TFrmRecetasNotasPedido.LastId: Integer;
begin
  Result := 0;
  ModuloBD.qSS1.close;
  ModuloBD.qSS1.sql.Text := 'select IDENT_CURRENT(' + QuotedStr('nota_pedido') + ') as lastid';
  ModuloBD.qSS1.open;
  Result := ModuloBD.qSS1.FieldByName('lastid').AsInteger;

end;

procedure TFrmRecetasNotasPedido.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if si <> nil then
    si.free;

  _FrmRecetas := False;
end;

procedure TFrmRecetasNotasPedido.EprecioExit(Sender: TObject);
Var
  PNeto: real;
begin
  if trim(FrmRecetasNotasPedido.Eprecio.Text) <> '' then
  Begin
    PNeto := StrToFloat(Eprecio.Text);
    PNeto := PNeto / ((gIVA / 100) + 1);
    PrecioNeto.Caption := Format('%12.2f', [PNeto]);
    R_ActualizaTotales;
  End;

end;

procedure TFrmRecetasNotasPedido.EPorcionesExit(Sender: TObject);
var
  i, cod: Integer;
begin
  Val(FrmRecetasNotasPedido.EPorciones.Text, i, cod);
  If cod <> 0 then
  begin
    ShowMessage('Porción inválida');
    FrmRecetasNotasPedido.EPorciones.SetFocus;
    exit;
  end;

  If strtoint(FrmRecetasNotasPedido.EPorciones.Text) = 0 then
  begin
    ShowMessage('Porción no puede ser Cero');
    FrmRecetasNotasPedido.EPorciones.SetFocus;
    exit;
  end;

  if (FrmRecetasNotasPedido.EPorciones.Text <> '') then
    R_ActualizaTotales;
end;

procedure TFrmRecetasNotasPedido.EprecioKeyPress(Sender: TObject;
  var Key: Char);
begin
  If not(Key in ['0' .. '9', Chr(8)]) then
    Key := Chr(0);
end;

procedure TFrmRecetasNotasPedido.EPorcionesKeyPress(Sender: TObject;
  var Key: Char);
begin
  If not(Key in ['0' .. '9', Chr(8), Chr(46)]) then
    Key := Chr(0);
end;

procedure TFrmRecetasNotasPedido.txtRendimientoKeyPress(Sender: TObject;
  var Key: Char);
begin
  If not(Key in ['0' .. '9', Chr(8), Chr(46)]) then
    Key := Chr(0);
end;

procedure TFrmRecetasNotasPedido.Txt_PorcenVariacionKeyPress(Sender: TObject;
  var Key: Char);
begin
  If not(Key in ['0' .. '9', Chr(8), Chr(46)]) then
    Key := Chr(0);
end;

procedure TFrmRecetasNotasPedido.traerreceta;
var

   receta: TStringList;
   i, Porciones, check, check_prod: Integer;
   TotalReceta: real;
   Simbolo: Char;
   CostoPromArt, TotalIng, CostoSubReceta, Cantidad, TotalSubReceta: real;
   S: string;
   StringList: TStrings;

begin

   inherited;

   SgIngredientes.Enabled := True;
   StringList := TStringList.Create;

   with StringList do begin

      if   HABILITA_SUBRECETAS
      then Add('I/R')
      else Add('I');

      Add('Código');
      Add('Nombre');
      Add('Cantidad');
      Add('Unidad');
      Add('Costo');

   end;

   SgIngredientes.Rows[0] := StringList;

   StringList.free;

   GCol     := 0;
   GRow     := 1;
   SwOk     := False;
   Habilita := True;

   Memingredientes.close;
   Memingredientes.open;

   Memingredientes.EmptyDataSet;

   TotalReceta := 0;

   with ModuloBD.qSS_QueryRec do begin

      // CARGA INGREDIENTES SIMPLES (ARTICULOS)
      close;
      sql.Clear;
      sql.Add('Select * From Receta Where Id_Receta=' + inttostr(cbrecetas.KeyValue));
      open;

      EPorciones.Text          := FieldByName('porciones').asString;
      Eprecio.Text             := FieldByName('precio').asString;
      edescripcion.Text        := FieldByName('descripcion').asString;
      check                    := FieldByName('stock').AsInteger;
      check_prod               := FieldByName('produccion').AsInteger;
      Txt_PorcenVariacion.Text := FloatToStr(FieldByName('variacion_costo').AsFloat * 100);

      close;

   end;

   enombre.Enabled             := False;
   EPorciones.Enabled          := False;
   Eprecio.Enabled             := False;
   edescripcion.Enabled        := False;
   txtRendimiento.Enabled      := False;
   Txt_PorcenVariacion.Enabled := False;

   with ModuloBD.qSS_QueryRec do begin

      // CARGA INGREDIENTES SIMPLES (ARTICULOS)
      sql.Clear;
      sql.Add('select a.precio as PCompra,i.id_subreceta id_subreceta,i.id_articulo as id_articulo, a.nombre as anombre, r.nombre as rnombre,'
            + 'r.descripcion as rdescripcion,r.id_receta, r.precio as precio,r.porciones as porciones,i.cantidad, i.costo,i.unidad, u.abrev as unid_abrev '
            + 'from unidad u, receta_ingrediente i, articulo a, receta r where i.Id_receta=' + inttostr(cbrecetas.KeyValue)
            + ' and i.Id_receta=r.Id_receta and i.estado=1 and i.id_articulo=a.id_articulo and u.abrev=i.unidad');

      open;

      i := 1;
      SgIngredientes.rowcount := 0;

      while not eof do begin

         EPorciones.Text   := FieldByName('porciones').asString;
         Eprecio.Text      := FieldByName('precio').asString;
         edescripcion.Text := FieldByName('rdescripcion').asString;
         CostoPromArt      := FnCostoPromArtRec(FieldByName('id_articulo').AsInteger);
         TotalIng          := RoundTo(CostoPromArt * FieldByName('cantidad').AsFloat, -2);
         TotalReceta       := TotalReceta + TotalIng;

         if   (FieldByName('id_articulo').asString <> '')
         then Simbolo := 'I'
         else Simbolo := 'R';

         receta := TStringList.Create;

         Memingredientes.Append;

         Memingredientesid_articulo.AsInteger := FieldByName('id_articulo').AsInteger;
         Memingredientesanombre.asString      := FieldByName('anombre').asString;
         Memingredientescantidad.AsFloat      := (FieldByName('cantidad').AsFloat * StrToFloat(cantrecetas.Text));
         Memingredientesunidad.asString       := FieldByName('unidad').asString;
         Memingredientescosto.AsFloat         := TotalIng * StrToFloat(cantrecetas.Text);

         Memingredientes.Post;

         with receta do begin

            Add(Simbolo);
            Add(FieldByName('id_articulo').asString);
            Add(FieldByName('anombre').asString);
            Add(formatfloat('0.00', (FieldByName('cantidad').AsFloat * StrToFloat(cantrecetas.Text))));
            Add(FieldByName('unidad').asString);
            Add(Format('%12.0f', [TotalIng * StrToFloat(cantrecetas.Text)]));

         end;

         SgIngredientes.Rows[i]  := receta;
         SgIngredientes.rowcount := SgIngredientes.rowcount + 1;
         SgIngredientes.row      := SgIngredientes.row + 1;
         CostoTotal.Caption      := Format('%12.0f', [TotalReceta * StrToFloat(cantrecetas.Text)]);

         receta.free;

         i := i + 1;

         Next;

      end;

      // SUBRECETAS
      sql.Clear;

      sql.Add('select i.id_subreceta id_subreceta, s.nombre as snombre, r.nombre as rnombre,r.descripcion as rdescripcion,r.id_receta, '
            + 'r.precio as precio,s.CostoPorcion, s.porciones as porciones,i.cantidad, i.costo,i.unidad, u.abrev as unid_abrev '
            + 'from unidad u, receta_ingrediente i, subreceta s, receta r where i.Id_receta=' + inttostr(cbrecetas.KeyValue)
            + ' and i.Id_receta=r.Id_receta and i.id_subreceta=s.id_subreceta and u.abrev=i.unidad');

      open;

      while not eof do begin

         Simbolo := 'R';

         CostoSubReceta := FnCostoSubSubReceta(FieldByName('id_subreceta').AsInteger);
         Cantidad       := FieldByName('Cantidad').AsFloat;
         Porciones      := FieldByName('porciones').AsInteger;
         TotalSubReceta := Cantidad * CostoSubReceta;
         TotalReceta    := TotalReceta + TotalSubReceta;

         Memingredientes.Append;

         Memingredientesid_articulo.AsInteger := FieldByName('id_subreceta').AsInteger;
         Memingredientesanombre.asString      := FieldByName('anombre').asString;
         Memingredientescantidad.AsFloat      := (FieldByName('cantidad').AsFloat * StrToFloat(cantrecetas.Text));
         Memingredientesunidad.asString       := FieldByName('unidad').asString;
         Memingredientescosto.AsFloat         := TotalSubReceta * StrToFloat(cantrecetas.Text);

         Memingredientes.Post;

         receta := TStringList.Create;

         with receta do begin

            Add(Simbolo);
            Add(FieldByName('id_subreceta').asString);
            Add(FieldByName('snombre').asString);
            Add(formatfloat('0.00', (FieldByName('cantidad').AsFloat * StrToFloat(cantrecetas.Text))));
            Add(FieldByName('unidad').asString);
            Add(Format('%12.2f', [TotalSubReceta * StrToFloat(cantrecetas.Text)]));

         end;

         SgIngredientes.Rows[i] := receta;

         SgIngredientes.rowcount := SgIngredientes.rowcount + 1;

         CostoTotal.Caption := Format('12.3f', [TotalReceta * StrToFloat(cantrecetas.Text)]);

         receta.free;

         i := i + 1;

         if   SgIngredientes.rowcount > 2
         then SgIngredientes.row := SgIngredientes.row + 1;

         Next;

      end; // while

      close;

      enombre.Text := qSS_Query1NOMBRE.asString;

   end;

   SgIngredientes.Enabled := False;

end;

procedure TFrmRecetasNotasPedido.txtCodigoKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Ord(Key) = 13 then
    btnEnterClick(Sender);
end;

procedure TFrmRecetasNotasPedido.btnEnterClick(Sender: TObject);
var
  sql: string;
  Cantidad: string;
  i, Code: Integer;
  F: extended;
  NombreArticulo: string;
begin
end;

procedure TFrmRecetasNotasPedido.SgIngredientesKeyPress(Sender: TObject;
  var Key: Char);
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

function TFrmRecetasNotasPedido.Text2BD(S: String): String;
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

procedure TFrmRecetasNotasPedido.enombreExit(Sender: TObject);
begin
  enombre.Text := trim(Text2BD(enombre.Text));
end;

procedure TFrmRecetasNotasPedido.edescripcionExit(Sender: TObject);
begin
  edescripcion.Text := trim(Text2BD(edescripcion.Text));
end;

end.
