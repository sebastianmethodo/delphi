unit UFrmIngArt;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  CHILDWIN, StdCtrls, Buttons, DecGral, Grids, Db, shared,
  DBCtrls, jpeg, ExtCtrls, Data.Win.ADODB, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmArticulos = class(TMDIChild)
    GroupBox1: TGroupBox;
    EInvXCompra: TEdit;
    ERecetaXInv: TEdit;
    lbInvXCompra: TLabel;
    lbRecetaXInv: TLabel;
    Aceptar: TcxButton;
    GroupBox2: TGroupBox;
    UCompra: TLabel;
    UInventario: TLabel;
    UReceta: TLabel;
    GroupBox3: TGroupBox;
    ENombre: TEdit;
    Nombre: TLabel;
    Grupo: TLabel;
    Bodega: TLabel;
    GroupBox4: TGroupBox;
    Precio: TEdit;
    Label1: TLabel;
    LblPrecio: TLabel;
    sinicial: TEdit;
    smin: TEdit;
    sMax: TEdit;
    Inicial: TLabel;
    Min: TLabel;
    Max: TLabel;
    Edescripcion: TEdit;
    Descripcion: TLabel;
    lblstock: TLabel;
    GroupBox5: TGroupBox;
    SgRebaje: TStringGrid;
    CbBodegaR: TComboBox;
    Button2: TcxButton;
    GroupBox6: TGroupBox;
    impuesto1: TEdit;
    Impuesto2: TEdit;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    cbActivo: TCheckBox;
    cbx_grupo: TDBLookupComboBox;
    cbx_bodega: TDBLookupComboBox;
    DS_Grupo: TDataSource;
    DS_Bodega: TDataSource;
    cbx_compra: TDBLookupComboBox;
    cbx_inventario: TDBLookupComboBox;
    cbx_receta: TDBLookupComboBox;
    DSInventario: TDataSource;
    DSReceta: TDataSource;
    DSCompra: TDataSource;
    GroupBox7: TGroupBox;
    cbxRecetas: TDBLookupComboBox;
    DRecetas: TDataSource;
    chkArticuloElaborado: TCheckBox;
    chk_receta: TCheckBox;
    ArtPadre: TLabel;
    cbx_articulo: TDBLookupComboBox;
    DS_Articulo: TDataSource;
    Usa_artpadre: TCheckBox;
    Pn_CodBarraArt: TPanel;
    GroupBox8: TGroupBox;
    Lbl_compra: TLabel;
    Lbl_CodBarra1: TLabel;
    Txt_UCompraCodBarra: TEdit;
    Image1: TImage;
    Chk_CodBarra: TCheckBox;
    Lbl_UInv: TLabel;
    Lbl_CodBarra2: TLabel;
    Txt_UInventarioCodBarra: TEdit;
    Bt_AceptaCodBarra: TcxButton;
    Bt_CancelCodBarra: TcxButton;
    St_UCompra: TStaticText;
    St_UInventario: TStaticText;
    GroupBox9: TGroupBox;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    CheckBox1: TCheckBox;
    dias_conge: TEdit;
    dias_desconge: TEdit;
    dias_refrig: TEdit;
    Label13: TLabel;
    seco: TEdit;
    GroupBox10: TGroupBox;
    Cod_soft: TEdit;
    LblSoftland: TLabel;
    Edit1: TEdit;
    lbl_Flete: TLabel;
    lbl_fleteunoid: TLabel;
    UsaTransf: TCheckBox;
    DNinguno: TRadioButton;
    DCarnes: TRadioButton;
    DHarina: TRadioButton;
    Label14: TLabel;
    EInvXCompraUti: TEdit;
    XUtilizable1: TLabel;
    Label16: TLabel;
    DiasV: TEdit;
    Label17: TLabel;
    sCritico: TEdit;
    qSS_QGrupo: TADOQuery;
    qSS_QBodega: TADOQuery;
    qSS_QArticulo: TADOQuery;
    qSS_QCompra: TADOQuery;
    qSS_QReceta: TADOQuery;
    qSS_QInventario: TADOQuery;
    qSS_QRecetas: TADOQuery;
    tSSconv: TADOTable;
    tSSstock_bodega: TADOTable;
    tSSarticulos: TADOTable;
    tSSArticuloT: TADOTable;
    tSScingreso: TADOTable;
    tSScingresoID_ARTICULO: TIntegerField;
    tSScingresoID_CENTROINGRESO: TIntegerField;
    tSScingresoID_BODEGA: TIntegerField;
    tSScingresoSUBIDA_CLOUD: TIntegerField;
    tSSconvID_CONVERSION: TIntegerField;
    tSSconvID_ARTICULO: TIntegerField;
    tSSconvID_UNID_COMPRA: TIntegerField;
    tSSconvID_UNID_INVENTARIO: TIntegerField;
    tSSconvID_UNID_RECETA: TIntegerField;
    tSSconvINVXCOMPRA: TFloatField;
    tSSconvRECETAXINV: TFloatField;
    tSSconvprecio: TBCDField;
    tSSconvSUBIDA_CLOUD: TIntegerField;
    tSSconvINVXUTILIZABLE: TFloatField;
    tSSarticulosID_ARTICULO: TAutoIncField;
    tSSarticulosNOMBRE: TWideStringField;
    tSSarticulosprecio: TBCDField;
    tSSarticulosSINICIAL: TFloatField;
    tSSarticulosSMIN: TFloatField;
    tSSarticulosSMAX: TFloatField;
    tSSarticulosID_BODEGA: TIntegerField;
    tSSarticulosID_GRUPO: TIntegerField;
    tSSarticulosDESCRIPCION: TWideStringField;
    tSSarticulosSFINAL: TFloatField;
    tSSarticulosPERIODO: TIntegerField;
    tSSarticulosMARCA: TIntegerField;
    tSSarticulosIMPUESTO1: TFloatField;
    tSSarticulosIMPUESTO2: TFloatField;
    tSSarticulosactivo: TIntegerField;
    tSSarticulosULTPRECIO: TFloatField;
    tSSarticulosID_RECETA: TIntegerField;
    tSSarticuloscostoini: TBCDField;
    tSSarticuloscostoini_anterior: TBCDField;
    tSSarticulosid_artpadre: TIntegerField;
    tSSarticulosCODIGO_BARRA_UCOMPRA: TWideStringField;
    tSSarticulosCODIGO_BARRA_UINVENTARIO: TWideStringField;
    tSSarticulosDIAS_REFRIGERADO: TIntegerField;
    tSSarticulosDIAS_DESCONGELACION: TIntegerField;
    tSSarticulosDIAS_CONGELACION: TIntegerField;
    tSSarticulosDIAS_SECO: TIntegerField;
    tSSarticuloscodigo_softland: TWideStringField;
    tSSarticulosflete: TBCDField;
    tSSarticulosTRANSFORMADO: TIntegerField;
    tSSarticulosreduce_imp: TIntegerField;
    tSSarticulosSUBIDA_CLOUD: TIntegerField;
    tSSarticulosELIMINADO: TIntegerField;
    tSSarticulosDIAS_VENCIMIENTO: TIntegerField;
    tSSstock_bodegaID_BODEGA: TIntegerField;
    tSSstock_bodegaID_ARTICULO: TIntegerField;
    tSSstock_bodegacantidad: TBCDField;
    tSSstock_bodegaUNID: TWideStringField;
    tSSstock_bodegaNOMBRE: TWideStringField;
    tSSstock_bodegaSECUENCIA: TIntegerField;
    tSSstock_bodegaID_SUBRECETA: TIntegerField;
    tSSstock_bodegastockini: TBCDField;
    tSSstock_bodegacostoini: TBCDField;
    tSSstock_bodegaSUBIDA_CLOUD: TIntegerField;
    tSSstock_bodegaSMIN: TFloatField;
    tSSstock_bodegaSMAX: TFloatField;
    tSSstock_bodegaSQUIEBRE: TFloatField;
    tSSArticuloTID_ARTICULO: TAutoIncField;
    tSSArticuloTNOMBRE: TWideStringField;
    tSSArticuloTprecio: TBCDField;
    tSSArticuloTSINICIAL: TFloatField;
    tSSArticuloTSMIN: TFloatField;
    tSSArticuloTSMAX: TFloatField;
    tSSArticuloTID_BODEGA: TIntegerField;
    tSSArticuloTID_GRUPO: TIntegerField;
    tSSArticuloTDESCRIPCION: TWideStringField;
    tSSArticuloTSFINAL: TFloatField;
    tSSArticuloTPERIODO: TIntegerField;
    tSSArticuloTMARCA: TIntegerField;
    tSSArticuloTIMPUESTO1: TFloatField;
    tSSArticuloTIMPUESTO2: TFloatField;
    tSSArticuloTactivo: TIntegerField;
    tSSArticuloTULTPRECIO: TFloatField;
    tSSArticuloTID_RECETA: TIntegerField;
    tSSArticuloTcostoini: TBCDField;
    tSSArticuloTcostoini_anterior: TBCDField;
    tSSArticuloTid_artpadre: TIntegerField;
    tSSArticuloTCODIGO_BARRA_UCOMPRA: TWideStringField;
    tSSArticuloTCODIGO_BARRA_UINVENTARIO: TWideStringField;
    tSSArticuloTDIAS_REFRIGERADO: TIntegerField;
    tSSArticuloTDIAS_DESCONGELACION: TIntegerField;
    tSSArticuloTDIAS_CONGELACION: TIntegerField;
    tSSArticuloTDIAS_SECO: TIntegerField;
    tSSArticuloTcodigo_softland: TWideStringField;
    tSSArticuloTflete: TBCDField;
    tSSArticuloTTRANSFORMADO: TIntegerField;
    tSSArticuloTreduce_imp: TIntegerField;
    tSSArticuloTSUBIDA_CLOUD: TIntegerField;
    tSSArticuloTELIMINADO: TIntegerField;
    tSSArticuloTDIAS_VENCIMIENTO: TIntegerField;
    tSSarticulosfecha_creacion: TDateTimeField;
    rbotros: TRadioButton;
    tSSarticulosCENTRALIZADO: TIntegerField;
    tSSarticulosID_COMISION: TStringField;
    procedure CbUInventariooldChange(Sender: TObject);
    procedure CbURecetaoldChange(Sender: TObject);
    procedure VolverClick(Sender: TObject);
    procedure AceptarClick(Sender: TObject);
    procedure CbUcompraoldChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure SgRebajeSelectCell(Sender: TObject; Col, Row: Integer;
      var CanSelect: Boolean);
    procedure CbBodegaoldChange(Sender: TObject);
    procedure CbBodegaRChange(Sender: TObject);
    procedure PrecioExit(Sender: TObject);
    procedure ERecetaXInvKeyPress(Sender: TObject; var Key: Char);
    procedure EInvXCompraKeyPress(Sender: TObject; var Key: Char);
    procedure ERecetaXInvExit(Sender: TObject);
    procedure EInvXCompraExit(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure ENombreExit(Sender: TObject);
    procedure CbUCompraExit(Sender: TObject);
    procedure CbUInventarioExit(Sender: TObject);
    procedure CbURecetaExit(Sender: TObject);
    procedure Impuesto2Exit(Sender: TObject);
    procedure impuesto1Exit(Sender: TObject);
    procedure sinicialExit(Sender: TObject);
    procedure sminChange(Sender: TObject);
    procedure sMaxExit(Sender: TObject);
    procedure cbx_inventarioExit(Sender: TObject);
    procedure cbx_recetaExit(Sender: TObject);
    procedure cbx_bodegaExit(Sender: TObject);
    procedure chkArticuloElaboradoClick(Sender: TObject);
    procedure sminExit(Sender: TObject);
    procedure cbx_articuloExit(Sender: TObject);
    procedure Usa_artpadreClick(Sender: TObject);
    function Text2BD(S: String): String;
    procedure EdescripcionExit(Sender: TObject);
    procedure Bt_AceptaCodBarraClick(Sender: TObject);
    procedure Bt_CancelCodBarraClick(Sender: TObject);
    procedure Chk_CodBarraClick(Sender: TObject);
    procedure sinicialKeyPress(Sender: TObject; var Key: Char);
    procedure sminKeyPress(Sender: TObject; var Key: Char);
    procedure sMaxKeyPress(Sender: TObject; var Key: Char);
    procedure CheckBox1Click(Sender: TObject);
    procedure dias_congeKeyPress(Sender: TObject; var Key: Char);
    procedure dias_descongeKeyPress(Sender: TObject; var Key: Char);
    procedure dias_refrigKeyPress(Sender: TObject; var Key: Char);
    procedure secoKeyPress(Sender: TObject; var Key: Char);
    procedure Cod_softKeyPress(Sender: TObject; var Key: Char);
    procedure cbx_compraExit(Sender: TObject);
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
    procedure DNingunoClick(Sender: TObject);
    procedure DCarnesClick(Sender: TObject);
    procedure DHarinaClick(Sender: TObject);
    procedure EInvXCompraUtiKeyPress(Sender: TObject; var Key: Char);
    procedure EInvXCompraUtiExit(Sender: TObject);
    procedure sCriticoKeyPress(Sender: TObject; var Key: Char);
    procedure sCriticoExit(Sender: TObject);
    procedure PrecioKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure rbotrosClick(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
    iduinventario, iducompra, id_grupo, id_bodega, idureceta: Integer;
    procedure SetConvInventario;
    procedure SetConvReceta;
    Procedure SetRebajeInventario;
  end;

var
  FrmArticulos: TFrmArticulos;
  // UCompra,Uinventario,Ureceta:string;
  PrecioAnt: real;
  id_articulo, i, j, code, code1: Integer;
  id_periodo, w: string;

implementation

uses UFrmMArticulos, Main, UFrmMBodega, UFrmMGrupoArt, UFrmMUnidades,
  UFrmEArticulos, UFrmAyuda,
  FrmAlertaInvPausado, DmBD;

{$R *.DFM}

procedure TFrmArticulos.CbUInventariooldChange(Sender: TObject);
begin
  inherited;
  EInvXCompra.text := InputBox('Conversión', 'Cuantos ' + cbx_inventario.text +
    ' por ' + cbx_compra.text + ' ?', '');
  lbInvXCompra.caption := cbx_inventario.text + ' X ' + cbx_compra.text;
  lblstock.caption := cbx_inventario.text;
end;

procedure TFrmArticulos.CbURecetaoldChange(Sender: TObject);
begin
  inherited;
  ERecetaXInv.text := InputBox('Conversión', 'Cuantos ' + cbx_receta.text +
    ' por ' + cbx_inventario.text + ' ?', '');
  lbRecetaXInv.caption := cbx_receta.text + ' X ' + cbx_inventario.text;
end;

procedure TFrmArticulos.VolverClick(Sender: TObject);
begin
  inherited;
  FrmArticulos.ModalResult := 1;
  close;
end;

function TFrmArticulos.Text2BD(S: String): String;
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

procedure TFrmArticulos.AceptarClick(Sender: TObject);
var

  r, art_UltPrecio, art_Precio, art_CostoIni, art_stockini, art_stockbodega,
  PrecioDetMovArt, EditaImp2, EditaPrecio, CostoReceta : real;

  S, id_mov_cierre, ID_OPERADOR, Abrev_unidad, Abreviacion, BodegaCompra,
  ss, s2, s1 : string;

  id_turno, id_unidad_tmp, nuevo_id_receta : Integer;

begin

   if StrToFloat(sCritico.text) <= StrToFloat(smin.text) then begin

      ShowMessage('Stock Reposición debe ser mayor al Stock Minimo');
      sCritico.SetFocus;
      Exit;

   end;

   if StrToFloat(sCritico.text) >= StrToFloat(sMax.text) then begin

      ShowMessage('Stock Reposición debe ser Menor al Stock Maximo');
      sCritico.SetFocus;
      Exit;

   end;

   if USA_PAUSA_INVENTARIO then begin

      S := 'select cierre_iniciado from conf_sistema';
      ModuloBD.qSS_Qtransformacion.SQL.Clear;
      ModuloBD.qSS_Qtransformacion.SQL.Add(S);
      ModuloBD.qSS_Qtransformacion.Open;

      if ModuloBD.qSS_Qtransformacion.FieldByName('cierre_iniciado').AsInteger = 1 then begin

         Application.CreateForm(TUFrmAlertaInvPausado, UFrmAlertaInvPausado);
         UFrmAlertaInvPausado.ShowModal;
         UFrmAlertaInvPausado.Destroy;
         Exit;

      end;

   end;

   FormatSettings.ShortDateFormat := 'YYYY-MM-DD';
   FormatSettings.DateSeparator := '-';

   if   Edit1.text = ''
   then Edit1.text := '0';

   if   dias_refrig.text = ''
   then dias_refrig.text := '0';

   if   dias_conge.text = ''
   then dias_conge.text := '0';

   if   dias_desconge.text = ''
   then dias_desconge.text := '0';

   if   seco.text = ''
   then seco.text := '0';

   if (ENombre.text = '') then begin

      ShowMessage('Debe Ingresar nombre de Artículo');
      ENombre.SetFocus;
      Exit;

   end;

   if (cbx_grupo.text = '') then begin

      ShowMessage('Debe seleccionar grupo');
      cbx_grupo.SetFocus;
      Exit;

   end;

   if (cbx_bodega.text = '') then begin

      ShowMessage('Debe seleccionar bodega');
      cbx_bodega.SetFocus;
      Exit;

   end;

   if (cbx_compra.text = '') then begin

      ShowMessage('Debe seleccionar Unidad de Compra');
      cbx_compra.SetFocus;
      Exit;

   end;

   if (cbx_inventario.text = '') then begin

      ShowMessage('Debe seleccionar Unidad de Inventario');
      cbx_inventario.SetFocus;
      Exit;

   end;

   if (cbx_receta.text = '') then begin

      ShowMessage('Debe seleccionar Unidad de Receta');
      cbx_receta.SetFocus;
      Exit;

   end;

   val(sinicial.text, r, code);

   if code <> 0 then begin

      ShowMessage('Stock Inicial inválido');
      sinicial.enabled := true;
      sinicial.SetFocus;
      Exit;

   end;

   if (EInvXCompra.text = '') then begin

      ShowMessage('Debe especificar una Conversion Válida');
      EInvXCompra.enabled := true;
      EInvXCompra.SetFocus;
      Exit;

   end;

   val(EInvXCompra.text, r, code);

   if code <> 0 then begin

      ShowMessage('Debe especificar una Conversion Válida');
      EInvXCompra.enabled := true;
      EInvXCompra.SetFocus;
      Exit;

   end;

   if (ERecetaXInv.text = '') then begin

      ShowMessage('Debe especificar una Conversion Válida');
      ERecetaXInv.enabled := true;
      ERecetaXInv.SetFocus;
      Exit;

   end;

   val(ERecetaXInv.text, r, code);

   if code <> 0 then begin

      ShowMessage('Debe especificar una Conversion Válida');
      ERecetaXInv.enabled := true;
      ERecetaXInv.SetFocus;
      Exit;

   end;

   if StrToFloat(ERecetaXInv.text) <= 0 then begin

      ShowMessage('La conversión no puede ser cero ni negativa');
      ERecetaXInv.enabled := true;
      ERecetaXInv.SetFocus;
      Exit;

   end;

   if StrToFloat(EInvXCompra.text) <= 0 then begin

      ShowMessage('La conversión no puede ser cero ni negativa');
      EInvXCompra.enabled := true;
      EInvXCompra.SetFocus;
      Exit;

   end;

   for i := 1 to SgRebaje.rowcount - 2 do begin

      if trim(SgRebaje.Rows[i].Strings[0]) <> '' then begin

         if trim(SgRebaje.Rows[i].Strings[2]) = '' then begin

            ShowMessage('La bodega debe estar asociada a un Centro de Ingreso.');
            Exit;

         end;

      end;

   end;

   {
   w := ERecetaXInv.text;

   w[pos(',', w)] := '.';

   ERecetaXInv.text := w;

   w := EInvXCompra.text;

   w[pos(',', w)] := '.';

   EInvXCompra.text := w;
   }

   val(smin.text, r, code);

   val(sMax.text, r, code1);

   if (code <> 0) then begin

      ShowMessage('El valor de stock minimo debe ser numerico');
      smin.SetFocus;
      Exit;

   end;

   if (code1 <> 0) then begin

      ShowMessage('El valor de stock maximo debe ser numerico');
      sMax.SetFocus;
      Exit;

   end;

   if (StrToFloat(smin.text) >= StrToFloat(sMax.text)) then begin

      ShowMessage('El stock minimo debe ser menor que stock maximo');
      smin.SetFocus;
      Exit;

   end;

   val(Precio.text, r, code);

   if code <> 0 then begin

      ShowMessage('Precio debe ser numerico');
      Precio.SetFocus;
      Exit;

   end;

   with ModuloBD.qSS do begin

      if   (cbx_grupo.text = '') or (cbx_bodega.text = '') or (cbx_compra.text = '') or
           (cbx_inventario.text = '') or (cbx_receta.text = '') or (Precio.text = '')
      then ShowMessage('Debe indicar grupo, bodega, unidad de compra,'
                      +' precio, unidad de inventario y unidad de receta')
      else begin

         SQL.Clear;
         SQL.Add('select max(id_periodo) as id_periodo from periodo ');
         Open;

         id_periodo := FieldByName('id_periodo').AsString;

         close;

         tSSarticulos.Open;
         tSSarticulos.Append;
         tSSarticulosNOMBRE.Value := trim(ENombre.text);
         art_UltPrecio := StrToFloat(Precio.text);
         art_Precio := (StrToFloat(Precio.text) / StrToFloat(EInvXCompra.text)) * (((StrToFloat(Impuesto2.text)) / 100) + 1);
         PrecioDetMovArt := StrToFloat(Precio.text) / StrToFloat(EInvXCompra.text);
         art_CostoIni := (StrToFloat(Precio.text) / StrToFloat(EInvXCompra.text)) * (((StrToFloat(Impuesto2.text)) / 100) + 1);
         tSSarticulosULTPRECIO.Value := art_UltPrecio;
         tSSarticulosprecio.Value := art_Precio;
         tSSarticuloscostoini.Value := art_CostoIni;
         tSSarticulosID_BODEGA.Value := cbx_bodega.KeyValue;
         tSSarticulosID_GRUPO.Value := cbx_grupo.KeyValue;
         tSSarticulosSMIN.Value := StrToFloat(smin.text);
         tSSarticulosSMAX.Value := StrToFloat(sMax.text);
         art_stockini := StrToFloat(sinicial.text);
         tSSarticulosSINICIAL.Value := art_stockini;
         tSSarticulosPERIODO.Value := strtoint(id_periodo);
         tSSarticulosDESCRIPCION.Value := trim(Edescripcion.text);
         tSSarticulosIMPUESTO1.Value := StrToFloat(impuesto1.text);
         tSSarticulosIMPUESTO2.Value := StrToFloat(Impuesto2.text);
         tSSarticuloscodigo_softland.Value := Cod_soft.text;
         tSSarticulosflete.Value := StrToFloat(Edit1.text);
         tSSarticulosDIAS_REFRIGERADO.Value := strtoint(dias_conge.text);
         tSSarticulosDIAS_DESCONGELACION.Value := strtoint(dias_desconge.text);
         tSSarticulosDIAS_CONGELACION.Value := strtoint(dias_refrig.text);
         tSSarticulosDIAS_SECO.Value := strtoint(seco.text);
         tSSarticulosDIAS_VENCIMIENTO.Value := strtoint(DiasV.text);
         tSSarticulosfecha_creacion.AsDateTime := date;

         // campos para el centralizado. 06/09/2024
         tSSarticulosID_COMISION.Value  := ID_COMISION_CENTRALIZADO;
         tSSarticulosCENTRALIZADO.Value := 1;

         if   UsaTransf.Checked = true
         then tSSarticulosTRANSFORMADO.Value := 1
         else tSSarticulosTRANSFORMADO.Value := 0;

         if (cbxRecetas.text = '') or (cbxRecetas.KeyValue = 0) then begin

            chkArticuloElaborado.Checked := False;

         end
         else
         begin

            chkArticuloElaborado.Checked := true;
            tSSarticulosID_RECETA.Value := cbxRecetas.KeyValue;

         end;

         if   cbx_articulo.text <> ''
         then tSSarticulosid_artpadre.Value := cbx_articulo.KeyValue;

         if   (cbActivo.Checked)
         then tSSarticulosactivo.Value := 1
         else tSSarticulosactivo.Value := 0;

         if   (DCarnes.Checked)
         then tSSarticulosreduce_imp.Value := 1;

         if   (rbotros.Checked)
         then tSSarticulosreduce_imp.Value := 4;

         if   (DHarina.Checked)
         then tSSarticulosreduce_imp.Value := 2;

         if   (DNinguno.Checked)
         then tSSarticulosreduce_imp.Value := 0;

         if Chk_CodBarra.Checked then begin

            S := 'select id_articulo from articulo where codigo_barra_ucompra='+trim(Txt_UCompraCodBarra.text);
            PQueryADO(ModuloBD.qSS, S, 'o', 'buscando codigo berra ucompra');

            if   ModuloBD.qSS.Eof
            then tSSarticulosCODIGO_BARRA_UCOMPRA.Value := trim(Txt_UCompraCodBarra.text)
            else begin

               ShowMessage('Código de barra ya existe en la base de datos. (Unidad Compra)');
               Exit;

            end;

            S := 'select id_articulo from articulo where codigo_barra_uinventario='+trim(Txt_UInventarioCodBarra.text);
            PQueryADO(ModuloBD.qSS, S, 'o', 'buscando codigo berra ucompra');

            if   ModuloBD.qSS.Eof
            then tSSarticulosCODIGO_BARRA_UINVENTARIO.Value := trim(Txt_UInventarioCodBarra.text)
            else begin

               ShowMessage('Código de barra ya existe en la base de datos. (Unidad Inventario)');
               Exit;

            end;

         end;

         tSSarticulos.Post;

         // Operador Transaccion
         PQueryADO(ModuloBD.qSS3, 'select * from operador where login='''+mainform.login+'''', 'o', 'Operador que modifica ranchos dias');
         ID_OPERADOR := ModuloBD.qSS3.FieldByName('id_operador').AsString;

         id_turno := FnSelectTurno;

         s := 'insert into operador_transaccion (id_operador, login, id_tipo_registro, N_registro,'
             +'fecha, observacion, hora, turno, NUMERO_IP) values('
             + ID_OPERADOR + ','
             + QuotedStr(mainform.login) + ','
             + inttostr(33) + ','
             + tSSarticulosID_ARTICULO.AsString + ','
             + QuotedStr(Fechabd(date)) + ','
             + QuotedStr('Creacion de Articulo: '+tSSarticulosID_ARTICULO.AsString + ' ' + tSSarticulosNOMBRE.AsString ) + ','
             + QuotedStr(TimeToStr(time)) + ','
             + IntToStr(id_turno) + ','
             + '''' + IP + ''')';

         PQueryADO(ModuloBD.qSS3, s, 'e', 'Creacion de Articulo');

         tSSarticulos.close;

         SQL.Clear;
         SQL.Add('select id_articulo from articulo where nombre='''+trim(ENombre.text)+'''');
         Open;

         id_articulo := FieldByName('id_articulo').AsInteger;

         close;

         with ModuloBD.qSS_Qsecuencia do begin

           SQL.Clear;
           SQL.Add('Select max(secuencia) secuencia from stock_bodega where id_bodega='+inttostr(id_bodega));
           Open;

         end;

         s := 'Delete from stock_bodega where id_articulo='+inttostr(id_articulo)+' and id_bodega='+inttostr(cbx_bodega.KeyValue);
         PQueryADO(ModuloBD.qSS, s, 'e', 'Ingresando Articulo');

         tSSstock_bodega.Open;
         tSSstock_bodega.Append;
         tSSstock_bodegaNOMBRE.Value := ENombre.text;
         tSSstock_bodegaID_BODEGA.Value := cbx_bodega.KeyValue;
         tSSstock_bodegaID_ARTICULO.Value := id_articulo;
         tSSstock_bodegaUNID.Value := cbx_inventario.text;
         tSSstock_bodegacantidad.Value := StrToFloat(sinicial.text);
         tSSstock_bodegaSECUENCIA.Value := ModuloBD.qSS_Qsecuencia.FieldByName('secuencia').AsInteger + 1;

         // BY HSB
         tSSstock_bodegastockini.Value := 0;
         tSSstock_bodegacostoini.Value := art_Precio;

         tSSstock_bodegaSMIN.Value := StrToFloat(smin.text);
         tSSstock_bodegaSMAX.Value := StrToFloat(sMax.text);
         tSSstock_bodegaSQUIEBRE.Value := StrToFloat(sCritico.text);

         tSSstock_bodega.Post;
         tSSstock_bodega.close;

         ModuloBD.qSS_Qsecuencia.close;

         SQL.Clear;
         SQL.Add('select id_articulo from articulo where nombre=''' + trim(ENombre.text) + '''');
         Open;

         id_articulo := FieldByName('id_articulo').AsInteger;

         close;

         s := 'Delete from conversion_unid where id_articulo=''' + inttostr(id_articulo) + '''';
         PQueryADO(ModuloBD.qSS, S, 'e', 'Ingresando Articulo');

         tSSconv.Open;
         tSSconv.Append;
         tSSconvID_ARTICULO.Value := id_articulo;
         tSSconvID_UNID_COMPRA.Value := cbx_compra.KeyValue;
         tSSconvID_UNID_INVENTARIO.Value := cbx_inventario.KeyValue;
         tSSconvID_UNID_RECETA.Value := cbx_receta.KeyValue;
         tSSconvINVXCOMPRA.Value := StrToFloat(EInvXCompra.text);
         tSSconvRECETAXINV.Value := StrToFloat(ERecetaXInv.text);

         if   cbx_inventario.KeyValue <> cbx_receta.KeyValue
         then tSSconvINVXUTILIZABLE.Value := StrToFloat(ERecetaXInv.text)
         else tSSconvINVXUTILIZABLE.Value := StrToFloat(EInvXCompraUti.text);

         tSSconvprecio.Value := StrToFloat(Precio.text);

         tSSconv.Post;
         tSSconv.close;

         if chk_receta.Checked then begin

            CostoReceta := StrToFloat(Precio.text) / StrToFloat(EInvXCompra.text);
            CostoReceta := CostoReceta * (1 + (StrToFloat(Impuesto2.text) / 100));

            S := 'select max(id_receta) as maximo from receta';
            PQueryADO(ModuloBD.qSS, S, 'o', 'buscando maximo id_receta');

            nuevo_id_receta := ModuloBD.qSS.FieldByName('maximo').AsInteger + 1;

            S := 'insert into receta (id_receta,nombre,fcreacion,fmodificacion,' +
                 'porciones,costoporcion,precio,variacion_costo) values ('
                 + inttostr(nuevo_id_receta) + ','
                 +'''' + trim(ENombre.text) + ''','
                 +'''' + Fechabd(date) + ''','
                 +'''' + Fechabd(date) + ''',1,'
                 + FloatToStr(CostoReceta) + ','
                 + FloatToStr(CostoReceta) + ',0.10)';
            PQueryADO(ModuloBD.qSS, S, 'e', '');

            S := 'select abrev from unidad where id_unidad='+inttostr(cbx_receta.KeyValue);
            PQueryADO(ModuloBD.qSS, S, 'o', '');
            Abreviacion := ModuloBD.qSS.FieldByName('abrev').AsString;

            S := 'insert into receta_ingrediente (id_receta,id_articulo,cantidad,unidad,costo) values ('
                + inttostr(nuevo_id_receta) + ','
                + inttostr(id_articulo) + ',1,'
                + '''' + Abreviacion + ''','
                + FloatToStr(CostoReceta)
                + ')';
            PQueryADO(ModuloBD.qSS, S, 'e', '');

         end;

         S := 'delete from cingreso_bodega where id_articulo='+inttostr(id_articulo);
         PQueryADO(ModuloBD.qSS, S, 'e', 'borrando articulo en cingreso_bodega');

         for i := 1 to SgRebaje.rowcount - 2 do begin

            SQL.Clear;

            if   (SgRebaje.Rows[i].Strings[0] = '')
            then SgRebaje.Rows[i].Strings[0] := '1';

            if (SgRebaje.Rows[i].Strings[2] = '') then begin

               ShowMessage('Falta definir bodega para el centro ingreso: '+SgRebaje.Rows[i].Strings[1]);
               Exit;

            end;

            S := 'Insert into CIngreso_Bodega (id_bodega,id_articulo,id_centroIngreso) values ('
                + SgRebaje.Rows[i].Strings[2] + ','
                + inttostr(id_articulo) + ','
                + SgRebaje.Rows[i].Strings[0]
                + ')';
            PQueryADO(ModuloBD.qSS, S, 'e', '');

         end;

         S := 'select max(id_mov) as ultimo from movart where tipo = 0';
         PQueryADO(ModuloBD.qSS, S, 'o', 'buscando el ultimo cierre de periodo');

         if not ModuloBD.qSS.Eof then begin

            id_mov_cierre := ModuloBD.qSS.FieldByName('ultimo').AsString;

            if trim(id_mov_cierre) <> '' then begin

               S := 'select id_bodega, nombre from bodega order by id_bodega';
               PQueryADO(ModuloBD.qSS, S, 'o',
                 'buscando el ultimo cierre de periodo');

               art_stockbodega := art_stockini;
               BodegaCompra := inttostr(cbx_bodega.KeyValue);

               while not ModuloBD.qSS.Eof do begin

                  if   BodegaCompra <> ModuloBD.qSS.FieldByName('id_bodega').AsString
                  then art_stockbodega := 0
                  else art_stockbodega := art_stockini;

                  S := 'insert into detMovArt (id_mov, id_tipo, nmov, id_articulo, PrecioUnit, cant, enstock,id_bodega, id_bodOrigen,'
                      +'id_bodDestino, mov, saldo, debe, haber, total, CostoUnitAnt, StockAnt, costoUnit, id_centroingreso, BOrigen,'
                      +'Bdestino, id_comision, centralizado) '
                      +'values ('
                      + inttostr(strtoint(id_mov_cierre)) + ','
                      + inttostr(1) + ','
                      + inttostr(strtoint(id_mov_cierre)) + ','
                      + inttostr(id_articulo) + ','
                      + N2BD(PrecioDetMovArt) + ','
                      + Format('%12.2f', [art_stockbodega]) + ','
                      + N2BD(art_stockini) + ','
                      + ModuloBD.qSS.FieldByName('id_bodega').AsString + ','
                      + ModuloBD.qSS.FieldByName('id_bodega').AsString + ','
                      + inttostr(1) + ','
                      + inttostr(1) + ','
                      + Format('%12.2f', [art_stockbodega]) + ','
                      + Format('%12.2f', [0.0]) + ','
                      + Format('%12.2f', [0.0]) + ','
                      + Format('%12.2f', [art_stockbodega * art_Precio]) + ','
                      + Format('%12.2f', [art_Precio]) + ','
                      + Format('%12.2f', [art_stockini]) + ','
                      + Format('%12.2f', [art_Precio]) + ','
                      + inttostr(1) + ','''
                      + upperCASE(ModuloBD.qSS.FieldByName('nombre').AsString) + ''','
                      + '''CIERRE PERIODO'','
                      + '''' + ID_COMISION_CENTRALIZADO + ''','
                      + '1)';
                     PQueryADO(ModuloBD.qSS3, S, 'e', 'Transferencia: bodega Origen');

                  ModuloBD.qSS.next;

               end;

            end;

         end;

         FrmMArticulos.qSS_QARt.close;
         FrmMArticulos.qSS_QARt.Open;
         FrmMArticulos.show;
         FrmMArticulos.FormActivate(Sender);
         FrmMArticulos.qSS_QARt.filtered := False;
         FrmMArticulos.sgrid.SetFocus;

         ModalResult := 1;

      end;

   end;

   ss := 'select id_bodega, merma from Bodega where merma<>1 ';
   ModuloBD.qSS_QBode1.close;
   ModuloBD.qSS_QBode1.SQL.Clear;
   ModuloBD.qSS_QBode1.SQL.Add(ss);
   ModuloBD.qSS_QBode1.Open;

   while not ModuloBD.qSS_QBode1.Eof do begin

      s1 := 'delete from cingreso_bodega where id_articulo='+inttostr(id_articulo)
          + ' and id_bodega=' + ModuloBD.qSS_QBode1.FieldByName('id_bodega').AsString;
      ModuloBD.qSS_Qedita1.close;
      ModuloBD.qSS_Qedita1.SQL.Clear;
      ModuloBD.qSS_Qedita1.SQL.Add(s1);
      ModuloBD.qSS_Qedita1.ExecSQL;

      S := 'select id_centroingreso from centro_ingreso';
      ModuloBD.qSS_Qedita1.close;
      ModuloBD.qSS_Qedita1.SQL.Clear;
      ModuloBD.qSS_Qedita1.SQL.Add(S);
      ModuloBD.qSS_Qedita1.Open;

      while not ModuloBD.qSS_Qedita1.Eof do begin

         s2 := 'insert into cingreso_bodega (id_articulo,id_bodega,id_centroingreso) values ('
               + inttostr(id_articulo) + ','
               + ModuloBD.qSS_QBode1.FieldByName('id_bodega').AsString + ','
               + ModuloBD.qSS_Qedita1.FieldByName('id_centroingreso').AsString
               + ')';
         ModuloBD.qSS_QBode21.close;
         ModuloBD.qSS_QBode21.SQL.Clear;
         ModuloBD.qSS_QBode21.SQL.Add(s2);
         ModuloBD.qSS_QBode21.ExecSQL;

         ModuloBD.qSS_Qedita1.next;

      end;

      ModuloBD.qSS_QBode1.next;

   end;

end;

procedure TFrmArticulos.CbUcompraoldChange(Sender: TObject);
begin
  inherited;
  LblPrecio.caption := 'X ' + cbx_compra.text;
end;

procedure TFrmArticulos.FormCreate(Sender: TObject);
var
  StringList: TStringList;
begin
  inherited;

  DNinguno.Checked := true;

  IF USA_DESPERDICIO = False Then
  begin
    EInvXCompraUti.Visible := False;
    XUtilizable1.Visible := False;
    EInvXCompraUti.text := '0';
  end;
  If USA_FECHA_VENCIMIENTO = False Then
  Begin
    Label16.Visible := False;
    DiasV.Visible := False;
    DiasV.text := '0';
  End;

  if USA_FLETE = False then
  begin
    lbl_Flete.Visible := False;
    lbl_fleteunoid.Visible := False;
    Edit1.Visible := False;
  end;

  impuesto1.text := FloatToStr(gIVA);
  LlenarCombo(CbBodegaR, 'Bodega where id_bodega>0', 'Nombre');
  StringList := TStringList.create;
  with StringList do
  begin
    Add('ID');
    Add('Centro Ingreso');
    Add('ID');
    Add('Bodega Rebaje');
  end;
  SgRebaje.Rows[0] := StringList;
  StringList.free;
  with ModuloBD.qSS do
  begin
    SQL.Clear;
    SQL.Add('select * from Centro_ingreso order by id_centroIngreso');
    Open;
    while not Eof do
    begin
      SgRebaje.Rows[SgRebaje.rowcount - 1].Strings[0] :=
        FieldByName('id_centroIngreso').AsString;
      SgRebaje.Rows[SgRebaje.rowcount - 1].Strings[1] :=
        FieldByName('Nombre').AsString;
      If CbBodegaR.Items.Count > 0 then
      begin
        PQueryADO(ModuloBD.qSS2,
          'select id_Bodega,nombre from Bodega where nombre=''' +
          CbBodegaR.Items[0] + '''', 'o', 'Nuevo articulo');
        If not ModuloBD.qSS2.Eof then
        begin
          SgRebaje.Rows[SgRebaje.rowcount - 1].Strings[2] :=
            ModuloBD.qSS2.FieldByName('id_bodega').AsString;
          SgRebaje.Rows[SgRebaje.rowcount - 1].Strings[3] :=
            ModuloBD.qSS2.FieldByName('Nombre').AsString;
        end;
      end;
      SgRebaje.rowcount := SgRebaje.rowcount + 1;
      next;
    end;
    close;
  end;

  sMax.text := '2';
  smin.text := '0';
  sCritico.text := '1';

end;

procedure TFrmArticulos.FormShow(Sender: TObject);
begin
  inherited;

  // BY HSB
  if not qSS_QBodega.Active then
    qSS_QBodega.Active := true;
  if not qSS_QReceta.Active then
    qSS_QReceta.Active := true;
  if not qSS_QInventario.Active then
    qSS_QInventario.Active := true;
  if not qSS_QRecetas.Active then
    qSS_QRecetas.Active := true;
  if not qSS_QGrupo.Active then
    qSS_QGrupo.Active := true;
  if not qSS_QArticulo.Active then
    qSS_QArticulo.Active := true;
  if not qSS_QCompra.Active then
    qSS_QCompra.Active := true;

end;

procedure TFrmArticulos.SgRebajeSelectCell(Sender: TObject; Col, Row: Integer;
  var CanSelect: Boolean);
begin
  case Col of
    3:
      begin
        SgRebaje.options := [goediting];
        CbBodegaR.Visible := true;
      end;
  else
    begin
      CbBodegaR.Visible := False;
      SgRebaje.options := [];
    end;
  end;
end;

procedure TFrmArticulos.CbBodegaoldChange(Sender: TObject);
var
  i: Integer;
begin
  inherited;
  with ModuloBD.qSS do
  begin
    SQL.Clear;
    SQL.Add('select * from bodega where nombre=''' + cbx_bodega.text + '''');
    Open;
    for i := 1 to SgRebaje.rowcount - 2 do
    begin
      SgRebaje.Rows[i].Strings[2] := FieldByName('id_bodega').AsString;
      SgRebaje.Rows[i].Strings[3] := FieldByName('Nombre').AsString;
    end;
  end;
end;

procedure TFrmArticulos.CbBodegaRChange(Sender: TObject);
begin
  inherited;
  with ModuloBD.qSS do
  begin
    SQL.Clear;
    SQL.Add('select id_Bodega from Bodega where nombre=''' +
      CbBodegaR.text + '''');
    Open;
    SgRebaje.Rows[SgRebaje.Row].Strings[2] := FieldByName('id_bodega').AsString;
    SgRebaje.Col := 1;
    close;
  end;
  SgRebaje.Rows[SgRebaje.Row].Strings[3] := CbBodegaR.text;
end;

procedure TFrmArticulos.PrecioExit(Sender: TObject);
var
  code: Integer;
  r: real;
  decimales: Integer;
begin
  val(Precio.text, r, code);
  if code <> 0 then
    Precio.text := FloatToStr(PrecioAnt);
  if Precio.text = '0' then
    Precio.text := '1';
  Precio.text := Format('%12.' + inttostr(COSTO_DECIMALES) + 'f',
    [StrToFloat(Precio.text)])
end;

procedure TFrmArticulos.PrecioKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  If not(Key in ['0' .. '9', '.', chr(8), chr(46)]) then
    Key := chr(0);
end;

procedure TFrmArticulos.rbotrosClick(Sender: TObject);
begin
  inherited;
  if (rbotros.Checked) then
  begin
    DCarnes.Checked := False;
    DNinguno.Checked := False;
    DHarina.Checked:=False;
  end;

end;

procedure TFrmArticulos.sCriticoExit(Sender: TObject);
begin
  inherited;
  if trim(sCritico.text) = '' then
    sCritico.text := smin.text;

  if StrToFloat(sCritico.text) <= StrToFloat(smin.text) then
  Begin
    ShowMessage('Stock Reposición debe ser mayor al Stock Minimo');
  End;
  if StrToFloat(sCritico.text) >= StrToFloat(sMax.text) then
  Begin
    sCritico.text := FloatToStr(StrToFloat(sMax.text) - 1);
    ShowMessage('Stock Reposición debe ser Menor al Stock Maximo');
  End;

end;

procedure TFrmArticulos.sCriticoKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  If not(Key in ['0' .. '9', chr(8), chr(46)]) then
    Key := chr(0);
end;

procedure TFrmArticulos.secoKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if not(Key in ['0' .. '9', #8, #13]) then
  begin
    Key := #0;
    beep;
  end;
end;

procedure TFrmArticulos.ERecetaXInvKeyPress(Sender: TObject; var Key: Char);
var
  w: string;
begin
  If not(Key in ['0' .. '9', '.', chr(8)]) then
    Key := chr(0);

end;

procedure TFrmArticulos.EInvXCompraKeyPress(Sender: TObject; var Key: Char);
var
  w: string;
begin

  If not(Key in ['0' .. '9', '.', chr(8)]) then
    Key := chr(0);
end;

procedure TFrmArticulos.EInvXCompraUtiExit(Sender: TObject);
var
  w: string;
  r: real;
  code: Integer;
begin
  val(EInvXCompraUti.text, r, code);
  if code = 0 then
  begin
    w := EInvXCompraUti.text;
    w[pos(',', w)] := '.';
    EInvXCompraUti.text := w;
  end
  else
  begin
    ShowMessage('Conversión no válida');
    Exit;
  end;

  if trim(EInvXCompraUti.text) = '' then
    EInvXCompraUti.text := EInvXCompra.text;

  if StrToFloat(EInvXCompraUti.text) > StrToFloat(EInvXCompra.text) then
  Begin
    if MessageDlg('LA CANTIDAD UTILIZABLE ES' + chr(13) +
      'MAYOR A LA DE INVENTARIO ' + #13 + #13 + '¿ESTÁ CORRECTO?', mtCustom,
      [mbYes, mbNo], 0) = mrNo then
    begin
      EInvXCompraUti.SetFocus;
      Exit;
    end;
  End;
end;

procedure TFrmArticulos.EInvXCompraUtiKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  If not(Key in ['0' .. '9', '.', chr(8)]) then
    Key := chr(0);
end;

procedure TFrmArticulos.ERecetaXInvExit(Sender: TObject);
var
  w: string;
begin
  w := ERecetaXInv.text;
  w[pos(',', w)] := '.';
  ERecetaXInv.text := w;
  ERecetaXInv.text := Format('%12.' + inttostr(CANTIDAD_DECIMALES) + 'f',
    [StrToFloat(ERecetaXInv.text)]);
end;

procedure TFrmArticulos.EInvXCompraExit(Sender: TObject);
var
  w: string;
  r: real;
  code: Integer;
begin
  val(EInvXCompra.text, r, code);
  if code = 0 then
  begin
    w := EInvXCompra.text;
    w[pos(',', w)] := '.';
    EInvXCompra.text := w;
  end;
  EInvXCompra.text := Format('%12.' + inttostr(CANTIDAD_DECIMALES) + 'f',
    [StrToFloat(EInvXCompra.text)]);
end;

procedure TFrmArticulos.Button2Click(Sender: TObject);
begin
  Application.CreateForm(TFrmAyuda, FrmAyuda);
  FrmAyuda.ShowModal;
  FrmAyuda.Destroy;
end;

procedure TFrmArticulos.ENombreExit(Sender: TObject);
var
  Sw: Boolean;
  Nom: string;
begin
  ENombre.text := trim(Text2BD(ENombre.text));
  Sw := False;
  tSSArticuloT.Open;
  while (Not tSSArticuloT.Eof) and (Sw = False) do
  begin
    Nom := trim(tSSArticuloT.FieldValues['Nombre']);
    if trim(upperCASE(Nom)) = copy(trim(upperCASE(ENombre.text)), 1, 40) then
      Sw := true
    else
      tSSArticuloT.next;
  end;

  if Sw then
  begin
    ShowMessage('El nombre ''' + ENombre.text + ''' ya está siendo utilizado');
    ENombre.text := '';
    ENombre.SetFocus;
    Exit;
  end;
  tSSArticuloT.close;

end;

procedure TFrmArticulos.SetConvInventario;
begin
  EInvXCompra.text := InputBox('Conversión', 'Cuantos ' + cbx_inventario.text +
    ' por ' + cbx_compra.text + ' ?', '1');
  lbInvXCompra.caption := cbx_inventario.text + ' X ' + cbx_compra.text;
  lblstock.caption := cbx_inventario.text;
end;

procedure TFrmArticulos.SetConvReceta;
begin
  ERecetaXInv.text := InputBox('Conversión', 'Cuantos ' + cbx_receta.text +
    ' por ' + cbx_inventario.text + ' ?', '1');
  lbRecetaXInv.caption := cbx_receta.text + ' X ' + cbx_inventario.text;
end;

procedure TFrmArticulos.SetRebajeInventario;
var
  i: Integer;
begin
  with ModuloBD.qSS do
  begin
    SQL.Clear;
    SQL.Add('select * from bodega where nombre=''' + cbx_bodega.text + '''');
    Open;
    for i := 1 to SgRebaje.rowcount - 2 do
    begin
      SgRebaje.Rows[i].Strings[2] := FieldByName('id_bodega').AsString;
      SgRebaje.Rows[i].Strings[3] := FieldByName('Nombre').AsString;
    end;

  end;
end;

procedure TFrmArticulos.CbUCompraExit(Sender: TObject);
begin
  inherited;
  with ModuloBD.qSS do
  begin
    SQL.Clear;
    SQL.Add('select id_unidad from Unidad where nombre=''' +
      cbx_compra.text + '''');
    Open;
    if (RecordCount > 0) then
    begin
      iducompra := FieldByName('id_unidad').AsInteger;
      close;
    end
    else
    begin
      Application.CreateForm(TFrmMUnidades, FrmMUnidades);
      FrmMUnidades.EPatron.text := cbx_compra.text;
      FrmMUnidades.unidad := 1; // MARCA PARA DETERMINAR UNIDAD ORIGEN
      FrmMUnidades.RadioButton2.Checked := true;
      FrmMUnidades.ShowModal;
      FrmMUnidades.free;
    end;
  end;
  LblPrecio.caption := 'X ' + cbx_compra.text;
end;

procedure TFrmArticulos.CbUInventarioExit(Sender: TObject);
begin
  inherited;
  with ModuloBD.qSS do
  begin
    SQL.Clear;
    SQL.Add('select id_unidad from unidad where nombre=''' +
      cbx_inventario.text + '''');
    Open;

    if (RecordCount > 0) then
    begin
      iduinventario := FieldByName('id_unidad').AsInteger;
      close;
    end
    else
    begin
      Application.CreateForm(TFrmMUnidades, FrmMUnidades);
      FrmMUnidades.unidad := 2; // MARCA PRA DETERMINAR UNIDAD ORIGEN
      FrmMUnidades.EPatron.text := cbx_inventario.text;
      FrmMUnidades.ShowModal;
      FrmMUnidades.free;
    end;
  end;

end;

procedure TFrmArticulos.CbURecetaExit(Sender: TObject);
begin
  inherited;

  with ModuloBD.qSS do
  begin
    SQL.Clear;
    SQL.Add('select id_unidad from unidad where nombre=''' +
      cbx_receta.text + '''');
    Open;
    if (RecordCount > 0) then
    begin
      idureceta := FieldByName('id_unidad').AsInteger;
      close;
    end
    else
    begin
      Application.CreateForm(TFrmMUnidades, FrmMUnidades);
      FrmMUnidades.unidad := 3; // MARCA PRA DETERMINAR UNIDAD ORIGEN
      FrmMUnidades.EPatron.text := cbx_receta.text;
      FrmMUnidades.ShowModal;
      FrmMUnidades.free;
    end;
  end;
end;

procedure TFrmArticulos.Impuesto2Exit(Sender: TObject);
var
  code: Integer;
  i: real;
begin
  { Get text from TEdit control }
  val(Impuesto2.text, i, code);
  { Error during conversion to integer? }
  if code <> 0 then
  begin
    ShowMessage('Porcentaje incorrecto!');
    Impuesto2.text := '0';
    Impuesto2.SetFocus;
  end
  else if StrToFloat(Impuesto2.text) < 0 then
  begin
    ShowMessage('El impuesto no puede ser menor que cero');
    Impuesto2.text := '';
    Impuesto2.SetFocus;
    Exit;
  end;
end;

procedure TFrmArticulos.impuesto1Exit(Sender: TObject);
var
  code: Integer;
  i: real;
begin
  { Get text from TEdit control }
  val(impuesto1.text, i, code);
  { Error during conversion to integer? }
  if code <> 0 then
  begin
    ShowMessage('Porcentaje incorrecto!');
    impuesto1.text := '0';
    impuesto1.SetFocus;
  end
  else if StrToFloat(impuesto1.text) < 0 then
  begin
    ShowMessage('El impuesto no puede ser menor que cero');
    impuesto1.text := '';
    impuesto1.SetFocus;
    Exit;
  end;
end;

procedure TFrmArticulos.sinicialExit(Sender: TObject);
var
  code: Integer;
  i: real;
begin
  val(sinicial.text, i, code);
  if code <> 0 then
  begin
    ShowMessage('Debe ingresar sólo números');
    Exit;
  end;
  sinicial.text := Format('%12.' + inttostr(CANTIDAD_DECIMALES) + 'f',
    [StrToFloat(sinicial.text)]);
end;

procedure TFrmArticulos.sminChange(Sender: TObject);
var
  code: Integer;
  i: real;
begin

end;

procedure TFrmArticulos.sMaxExit(Sender: TObject);
var
  code: Integer;
  i: real;
Begin
  if StrToFloat(sMax.text) <= StrToFloat(smin.text) then
  Begin
    ShowMessage('Stock Máximo debe ser mayor al Stock Mínimo');
  End;

  if StrToFloat(sCritico.text) >= StrToFloat(sMax.text) then
  Begin
    ShowMessage('Stock Máximo debe ser mayor al Stock Reposición');
  End;

end;

procedure TFrmArticulos.cbx_inventarioExit(Sender: TObject);
var
  code: Integer;
  i: real;
begin
  EInvXCompra.text := InputBox('Conversión', '¿Cuantos ' + cbx_inventario.text +
    ' por ' + cbx_compra.text + '?', EInvXCompra.text);
  if EInvXCompra.text = '' then
  begin
    ShowMessage('Favor complete la pregunta');
    cbx_inventario.SetFocus;
    Exit;
  end
  else
  begin
    val(EInvXCompra.text, i, code);
    if code <> 0 then
    begin
      ShowMessage('Debe ingresar sólo números');
      EInvXCompra.text := '';
      cbx_inventario.SetFocus;
      Exit;
    end;
  end;

  lbInvXCompra.caption := cbx_inventario.text + ' X ' + cbx_compra.text;
  XUtilizable1.caption := ' Utilizable';
  lblstock.caption := cbx_inventario.text;
  EInvXCompra.text := Format('%12.' + inttostr(CANTIDAD_DECIMALES) + 'f',
    [StrToFloat(EInvXCompra.text)]);

  if EInvXCompraUti.text = '' then
    EInvXCompraUti.text := Format('%12.' + inttostr(CANTIDAD_DECIMALES) + 'f',
      [StrToFloat(EInvXCompra.text)]);

end;

procedure TFrmArticulos.cbx_recetaExit(Sender: TObject);
var
  code: Integer;
  i: real;
begin
  ERecetaXInv.text := InputBox('Conversión', '¿Cuantos ' + cbx_receta.text +
    ' por ' + cbx_inventario.text + '?', ERecetaXInv.text);
  if ERecetaXInv.text = '' then
  begin
    ShowMessage('Favor complete la pregunta');
    cbx_receta.SetFocus;
    Exit;
  end
  else
  begin
    val(ERecetaXInv.text, i, code);
    if code <> 0 then
    begin
      ShowMessage('Debe ingresar sólo números');
      ERecetaXInv.text := '';
      cbx_receta.SetFocus;
      Exit;
    end;
  end;

  lbRecetaXInv.caption := cbx_receta.text + ' X ' + cbx_inventario.text;
  ERecetaXInv.text := Format('%12.' + inttostr(CANTIDAD_DECIMALES) + 'f',
    [StrToFloat(ERecetaXInv.text)]);

  if trim(cbx_receta.text) <> trim(cbx_inventario.text) then
  Begin
    EInvXCompraUti.text := ERecetaXInv.text;
    EInvXCompraUti.enabled := False;
  End
  Else
  Begin
    EInvXCompraUti.text := ERecetaXInv.text;
    EInvXCompraUti.enabled := true;
  End;

end;

procedure TFrmArticulos.CheckBox1Click(Sender: TObject);
begin
  inherited;
  if CheckBox1.Checked = False then
  begin
    Label9.enabled := False;
    Label10.enabled := False;
    Label11.enabled := False;
    Label13.enabled := False;
    dias_conge.enabled := False;
    dias_desconge.enabled := False;
    dias_refrig.enabled := False;
    seco.enabled := False;
  end
  else
  begin
    Label9.enabled := true;
    Label10.enabled := true;
    Label11.enabled := true;
    Label13.enabled := true;
    dias_conge.enabled := true;
    dias_desconge.enabled := true;
    dias_refrig.enabled := true;
    seco.enabled := true;
  end;

end;

procedure TFrmArticulos.cbx_bodegaExit(Sender: TObject);
begin
  If cbx_bodega.KeyValue > 0 then
  begin
    SgRebaje.Rows[SgRebaje.Row].Strings[2] := cbx_bodega.KeyValue;
    SgRebaje.Rows[SgRebaje.Row].Strings[3] := cbx_bodega.text;
    SgRebaje.Col := 1;
  end;

end;

procedure TFrmArticulos.cbx_compraExit(Sender: TObject);
begin
  inherited;
  if cbx_compra.KeyValue > 0 then
    // lbl_fleteunoid.caption:=cbx_compra.Text;
end;

procedure TFrmArticulos.chkArticuloElaboradoClick(Sender: TObject);
begin
  inherited;
  if chkArticuloElaborado.Checked = False then
  begin
    cbxRecetas.KeyValue := 0;
    cbxRecetas.enabled := False;
    cbxRecetas.Color := clBtnFace;
  end
  else
  begin
    cbxRecetas.enabled := true;
    cbxRecetas.Color := clWhite;
  end;
end;

procedure TFrmArticulos.sminExit(Sender: TObject);
begin
  inherited;
  if StrToFloat(sCritico.text) <= StrToFloat(smin.text) then
  Begin
    ShowMessage('Stock Mínimo debe ser menor al Stock Reposición');
    smin.SetFocus;
  End;
  if StrToFloat(smin.text) >= StrToFloat(sMax.text) then
  Begin
    ShowMessage('Stock Mínimo debe ser Menor al Stock Maximo');
    smin.SetFocus;
  End;
end;

procedure TFrmArticulos.cbx_articuloExit(Sender: TObject);
var
  S, mensaje, NombreArt, NomArtPadre: string;
begin
  inherited;

  if trim(ENombre.text) = '' then
  begin
    ShowMessage('Debe seleccionar primero un artículo "hijo"');
    cbx_articulo.enabled := False;
    Usa_artpadre.Checked := False;
    Exit;
  end;

  // validaciones desde el formulario Edicion
  if (FrmEArticulos.LblId_Articulo.caption <> 'Id_articulo') or
    (FrmArticulos.cbx_articulo.text <> '') then
  begin
    NombreArt := FrmEArticulos.cbx_articulo.text;
    if NombreArt = '' then
    begin
      NombreArt := FrmArticulos.ENombre.text;
      NomArtPadre := FrmArticulos.cbx_articulo.text;
    end
    else
    begin
      NomArtPadre := NombreArt;
      NombreArt := FrmEArticulos.ENombre.text;
    end;

    // validando que el articulo no tenga ya un padre asociado
    S := 'select Id_ArtPadre from articulo where id_articulo = ' +
      FrmEArticulos.LblId_Articulo.caption;
    PQueryADO(ModuloBD.qSS, S, 'o', 'Buscando articulo padre si existe');
    if ModuloBD.qSS.FieldByName('Id_ArtPadre').AsString <> '' then
    begin
      ShowMessage('No se puede asociar este articulo, ya que posee un Padre.');
      FrmEArticulos.cbx_articulo.KeyValue :=
        ModuloBD.qSS.FieldByName('Id_ArtPadre').AsInteger;
      Exit;
    end
    else
    begin
      mensaje := 'El articulo ' + NombreArt + chr(13);
      mensaje := mensaje + 'heredará la conversión del Artículo ' + NomArtPadre
        + chr(13);
      if MessageDlg(mensaje + '¿Desea continuar?', mtConfirmation,
        [mbYes, mbNo], 0) = mrNo then
      begin
        FrmEArticulos.cbx_articulo.KeyValue := -1;
        FrmArticulos.cbx_articulo.KeyValue := -1;
        Exit;
      end;
    end;

  end;

  if cbx_articulo.text <> '' then
  begin
    S := 'select * from conversion_unid where id_articulo = ' +
      inttostr(cbx_articulo.KeyValue);
    PQueryADO(ModuloBD.qSS, S, 'o',
      'Buscando Conversion unidad del articulo Padre');
    cbx_compra.KeyValue := ModuloBD.qSS.FieldByName('id_unid_compra').AsInteger;
    cbx_inventario.KeyValue := ModuloBD.qSS.FieldByName('id_unid_inventario')
      .AsInteger;
    cbx_receta.KeyValue := ModuloBD.qSS.FieldByName('id_unid_receta').AsInteger;
    EInvXCompra.text := ModuloBD.qSS.FieldByName('InvXCompra').AsString;
    ERecetaXInv.text := ModuloBD.qSS.FieldByName('recetaxinv').AsString;
    cbx_compra.enabled := False;
    cbx_inventario.enabled := False;
    cbx_receta.enabled := False;
    S := 'select UltPrecio from articulo where id_articulo = ' +
      inttostr(cbx_articulo.KeyValue);
    PQueryADO(ModuloBD.qSS, S, 'o',
      'Buscando ultimo precio del articulo padre');
    sinicial.text := '0';
    sinicial.enabled := False;
    Precio.text := Format('%12.' + inttostr(COSTO_DECIMALES) + 'f',
      [ModuloBD.qSS.FieldByName('UltPrecio').asfloat]);
    Precio.enabled := False;
    smin.SetFocus;
  end;

end;

procedure TFrmArticulos.Usa_artpadreClick(Sender: TObject);
begin
  inherited;
  if Usa_artpadre.Checked then
    cbx_articulo.enabled := true
  else
  begin
    cbx_articulo.KeyValue := -1;
    cbx_articulo.enabled := False;
    cbx_compra.enabled := true;
    Precio.enabled := true;
    cbx_inventario.enabled := true;
    cbx_receta.enabled := true;

    cbx_compra.KeyValue := -1;
    cbx_inventario.KeyValue := -1;
    cbx_receta.KeyValue := -1;
    Precio.text := '1';
  end
end;

procedure TFrmArticulos.EdescripcionExit(Sender: TObject);
begin
  inherited;
  Edescripcion.text := trim(Text2BD(Edescripcion.text));
end;

procedure TFrmArticulos.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  IF NOT(Key in ['0' .. '9', #8, '.']) THEN
    Key := #0;

end;

procedure TFrmArticulos.Bt_AceptaCodBarraClick(Sender: TObject);
var
  S, IdArt: string;
begin
  inherited;
  if trim(Txt_UCompraCodBarra.text) = '' then
  begin
    ShowMessage('Debe ingresar el código de barra, para la UNIDAD DE COMPRA');
    Txt_UCompraCodBarra.SetFocus;
    Exit;
  end;

  if trim(Txt_UInventarioCodBarra.text) = '' then
  begin
    ShowMessage
      ('Debe ingresar el código de barra, para la UNIDAD DE INVENTARIO');
    Txt_UInventarioCodBarra.SetFocus;
    Exit;
  end;

  S := 'select id_articulo from articulo where codigo_barra_ucompra = ''' +
    trim(Txt_UCompraCodBarra.text) + '''';
  PQueryADO(ModuloBD.qSS, S, 'o', 'buscando codigo berra ucompra');
  IdArt := ModuloBD.qSS.FieldByName('id_articulo').AsString;
  if IdArt <> '' then
  begin
    if FrmMArticulos.Txt_Estado.text = 'Nuevo' then
    begin
      ShowMessage
        ('Código de barra ya existe en la base de datos. (Unidad Compra)');
      Txt_UCompraCodBarra.SetFocus;
      Exit;
    end
    else if IdArt <> FrmEArticulos.LblId_Articulo.caption then
    begin
      ShowMessage
        ('Código de barra ya existe en la base de datos. (Unidad Compra)');
      Txt_UCompraCodBarra.SetFocus;
      Exit;
    end;
  end;

  S := 'select id_articulo from articulo where codigo_barra_uinventario = ''' +
    trim(Txt_UInventarioCodBarra.text) + '''';
  PQueryADO(ModuloBD.qSS, S, 'o', 'buscando codigo berra ucompra');
  IdArt := ModuloBD.qSS.FieldByName('id_articulo').AsString;
  if IdArt <> '' then
  begin
    if FrmMArticulos.Txt_Estado.text = 'Nuevo' then
    begin
      ShowMessage
        ('Código de barra ya existe en la base de datos. (Unidad Inventario)');
      Txt_UInventarioCodBarra.SetFocus;
      Exit;
    end
    else if IdArt <> FrmEArticulos.LblId_Articulo.caption then
    begin
      ShowMessage
        ('Código de barra ya existe en la base de datos. (Unidad Inventario)');
      Txt_UInventarioCodBarra.SetFocus;
      Exit;
    end;
  end;

  Pn_CodBarraArt.Visible := False;
end;

procedure TFrmArticulos.Bt_CancelCodBarraClick(Sender: TObject);
begin
  inherited;

  if FrmEArticulos.bt_vercodbarra.Visible = False then
  begin
    St_UCompra.caption := '';
    St_UInventario.caption := '';
    Txt_UCompraCodBarra.text := '';
    Txt_UInventarioCodBarra.text := '';
    Chk_CodBarra.Checked := False;
  end;
  Pn_CodBarraArt.Visible := False;

end;

procedure TFrmArticulos.Chk_CodBarraClick(Sender: TObject);
begin
  inherited;
  if Chk_CodBarra.Checked then
  begin
    St_UCompra.caption := cbx_compra.text;
    St_UInventario.caption := cbx_inventario.text;
    Pn_CodBarraArt.Visible := true;
    Pn_CodBarraArt.BringToFront;
    Txt_UCompraCodBarra.SetFocus;
  end
  else
    Pn_CodBarraArt.Visible := False;
end;

procedure TFrmArticulos.Cod_softKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  IF NOT(Key in ['a' .. 'z', 'A' .. 'Z', '0' .. '9', '_', '-', '*', #8]) THEN
    Key := #0;

end;

procedure TFrmArticulos.DCarnesClick(Sender: TObject);
begin
  inherited;
  if (DCarnes.Checked) then
  begin
    DNinguno.Checked := False;
    DHarina.Checked := False;
    rbotros.Checked:=False;
  end;
end;

procedure TFrmArticulos.DHarinaClick(Sender: TObject);
begin
  inherited;
  if (DHarina.Checked) then
  begin
    DCarnes.Checked := False;
    DNinguno.Checked := False;
    rbotros.Checked:=False;
  end;
end;

procedure TFrmArticulos.dias_congeKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if not(Key in ['0' .. '9', #8, #13]) then
  begin
    Key := #0;
    beep;
  end;
end;

procedure TFrmArticulos.dias_descongeKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if not(Key in ['0' .. '9', #8, #13]) then
  begin
    Key := #0;
    beep;
  end;
end;

procedure TFrmArticulos.dias_refrigKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if not(Key in ['0' .. '9', #8, #13]) then
  begin
    Key := #0;
    beep;
  end;
end;

procedure TFrmArticulos.DNingunoClick(Sender: TObject);
begin
  inherited;
  if (DNinguno.Checked) then
  begin
    DCarnes.Checked := False;
    DHarina.Checked := False;
    rbotros.Checked:=False;
  end;
end;

procedure TFrmArticulos.sinicialKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  If not(Key in ['0' .. '9', chr(8), chr(46)]) then
    Key := chr(0);
end;

procedure TFrmArticulos.sminKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  If not(Key in ['0' .. '9', chr(8), chr(46)]) then
    Key := chr(0);
end;

procedure TFrmArticulos.sMaxKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  If not(Key in ['0' .. '9', chr(8), chr(46)]) then
    Key := chr(0);
end;

end.

