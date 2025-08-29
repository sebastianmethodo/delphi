unit UFormcompraarticulo;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, StdCtrls, Db, Mask, DBGrids, ComCtrls, shared, Sndkey32, Buttons, Vcl.ExtCtrls, Data.Win.ADODB,
  cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFormcompraarticulo = class(TForm)
    SgIngredientes: TStringGrid;
    Aceptar: TcxButton;
    Cancelar: TcxButton;
    GroupBox1: TGroupBox;
    orden: TEdit;
    Prov: TEdit;
    label2: TLabel;
    Label1: TLabel;
    Borrar: TcxButton;
    Label3: TLabel;
    Label4: TLabel;
    Nombre: TEdit;
    LTotal: TLabel;
    Fecha: TDateTimePicker;
    Label5: TLabel;
    Rut: TEdit;
    Label6: TLabel;
    Dv: TEdit;
    Label9: TLabel;
    Observacion: TEdit;
    LTotalCompra: TLabel;
    Label7: TLabel;
    Button1: TcxButton;
    Label8: TLabel;
    chk_externo: TCheckBox;
    txt_ext_nombre: TEdit;
    txt_ext_dire: TEdit;
    txt_ext_fono: TEdit;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    grpCodigoBarra: TGroupBox;
    lblCodigo: TLabel;
    txtCodigo: TEdit;
    btnEnter: TcxButton;
    chkIngresarCantidad: TCheckBox;
    chkActivarCodigoBarra: TCheckBox;
    Panel1: TPanel;
    Label22: TLabel;
    Label13: TLabel;
    Observacion2: TEdit;
    qSS_Qprov: TADOQuery;
    qSS_Qart: TADOQuery;
    qSS_Qartprov: TADOQuery;
    qSS_Qartprov1: TADOQuery;
    qSS_Qinserta: TADOQuery;
    qSS_Qlee: TADOQuery;
    qSS_Articulo: TADOQuery;
    tSSArticulo_ex: TADOTable;
    tSSArticulo_exID_ARTICULO: TAutoIncField;
    tSSArticulo_exNOMBRE: TWideStringField;
    tSSArticulo_exprecio: TBCDField;
    tSSArticulo_exSINICIAL: TFloatField;
    tSSArticulo_exSMIN: TFloatField;
    tSSArticulo_exSMAX: TFloatField;
    tSSArticulo_exID_BODEGA: TIntegerField;
    tSSArticulo_exID_GRUPO: TIntegerField;
    tSSArticulo_exDESCRIPCION: TWideStringField;
    tSSArticulo_exSFINAL: TFloatField;
    tSSArticulo_exPERIODO: TIntegerField;
    tSSArticulo_exMARCA: TIntegerField;
    tSSArticulo_exIMPUESTO1: TFloatField;
    tSSArticulo_exIMPUESTO2: TFloatField;
    tSSArticulo_exactivo: TIntegerField;
    tSSArticulo_exULTPRECIO: TFloatField;
    tSSArticulo_exID_RECETA: TIntegerField;
    tSSArticulo_excostoini: TBCDField;
    tSSArticulo_excostoini_anterior: TBCDField;
    tSSArticulo_exid_artpadre: TIntegerField;
    tSSArticulo_exCODIGO_BARRA_UCOMPRA: TWideStringField;
    tSSArticulo_exCODIGO_BARRA_UINVENTARIO: TWideStringField;
    tSSArticulo_exDIAS_REFRIGERADO: TIntegerField;
    tSSArticulo_exDIAS_DESCONGELACION: TIntegerField;
    tSSArticulo_exDIAS_CONGELACION: TIntegerField;
    tSSArticulo_exDIAS_SECO: TIntegerField;
    tSSArticulo_excodigo_softland: TWideStringField;
    tSSArticulo_exflete: TBCDField;
    tSSArticulo_exTRANSFORMADO: TIntegerField;
    tSSArticulo_exreduce_imp: TIntegerField;
    tSSArticulo_exSUBIDA_CLOUD: TIntegerField;
    tSSArticulo_exELIMINADO: TIntegerField;
    tSSArticulo_exDIAS_VENCIMIENTO: TIntegerField;
    qSS_QartprovID_tabla: TAutoIncField;
    qSS_QartprovID_PROVEEDOR: TIntegerField;
    qSS_QartprovID_ARTICULO: TIntegerField;
    qSS_QartprovPRECIO: TFloatField;
    qSS_QartprovCANTIDAD: TWideStringField;
    qSS_QartprovUnidad_compra: TWideStringField;
    qSS_QartprovSUBIDA_CLOUD: TIntegerField;
    qSS_Qprovid_proveedor: TAutoIncField;
    qSS_QprovRUT: TIntegerField;
    qSS_QprovDV: TWideStringField;
    qSS_QprovNOMBRE: TWideStringField;
    qSS_QprovGIRO: TWideStringField;
    qSS_QprovDIRECCION: TWideStringField;
    qSS_QprovCOMUNA: TWideStringField;
    qSS_QprovCIUDAD: TWideStringField;
    qSS_QprovTELEFONO_OP1: TWideStringField;
    qSS_QprovTELEFONO_OP2: TWideStringField;
    qSS_QprovFECHA_INGRESO: TWideStringField;
    qSS_QprovFECHA_MOD: TDateField;
    qSS_Qprovid_local: TIntegerField;
    qSS_QprovSUBIDA_CLOUD: TIntegerField;
    qSS_QinsertaID_ORDEN: TIntegerField;
    qSS_QinsertaNORDEN: TIntegerField;
    qSS_QinsertaID_PROVEEDOR: TIntegerField;
    qSS_QinsertaFECHA_CREACION: TDateField;
    qSS_QinsertaESTADO: TWideStringField;
    qSS_QinsertaFECHA_MODIFICACION: TDateField;
    qSS_QinsertaID_OPERADOR: TIntegerField;
    qSS_QinsertaTOTAL_ORDEN: TFloatField;
    qSS_QinsertaGUIA: TWideStringField;
    qSS_Qinsertaobservacion: TWideStringField;
    qSS_QinsertaEXTERNA: TIntegerField;
    qSS_QinsertaEXT_NOMBRE: TWideStringField;
    qSS_QinsertaEXT_DIRECCION: TWideStringField;
    qSS_QinsertaEXT_FONO: TWideStringField;
    qSS_QinsertaFACTURA: TWideStringField;
    qSS_Qinsertaobservacion2: TWideStringField;
    qSS_QleeID_CONVERSION: TIntegerField;
    qSS_QleeID_ARTICULO: TIntegerField;
    qSS_QleeID_UNID_COMPRA: TIntegerField;
    qSS_QleeID_UNID_INVENTARIO: TIntegerField;
    qSS_QleeID_UNID_RECETA: TIntegerField;
    qSS_QleeINVXCOMPRA: TFloatField;
    qSS_QleeRECETAXINV: TFloatField;
    qSS_Qleeprecio: TBCDField;
    qSS_QleeSUBIDA_CLOUD: TIntegerField;
    qSS_QleeINVXUTILIZABLE: TFloatField;
    qSS_QleeID_UNIDAD: TIntegerField;
    qSS_QleeNOMBRE: TWideStringField;
    qSS_QleeABREV: TWideStringField;
    qSS_QleeSUBIDA_CLOUD_1: TIntegerField;
    qSS_QleeELIMINADO: TIntegerField;
    qSS_QleeID_ARTICULO_1: TAutoIncField;
    qSS_QleeNOMBRE_1: TWideStringField;
    qSS_Qleeprecio_1: TBCDField;
    qSS_QleeSINICIAL: TFloatField;
    qSS_QleeSMIN: TFloatField;
    qSS_QleeSMAX: TFloatField;
    qSS_QleeID_BODEGA: TIntegerField;
    qSS_QleeID_GRUPO: TIntegerField;
    qSS_QleeDESCRIPCION: TWideStringField;
    qSS_QleeSFINAL: TFloatField;
    qSS_QleePERIODO: TIntegerField;
    qSS_QleeMARCA: TIntegerField;
    qSS_QleeIMPUESTO1: TFloatField;
    qSS_QleeIMPUESTO2: TFloatField;
    qSS_Qleeactivo: TIntegerField;
    qSS_QleeULTPRECIO: TFloatField;
    qSS_QleeID_RECETA: TIntegerField;
    qSS_Qleecostoini: TBCDField;
    qSS_Qleecostoini_anterior: TBCDField;
    qSS_Qleeid_artpadre: TIntegerField;
    qSS_QleeCODIGO_BARRA_UCOMPRA: TWideStringField;
    qSS_QleeCODIGO_BARRA_UINVENTARIO: TWideStringField;
    qSS_QleeDIAS_REFRIGERADO: TIntegerField;
    qSS_QleeDIAS_DESCONGELACION: TIntegerField;
    qSS_QleeDIAS_CONGELACION: TIntegerField;
    qSS_QleeDIAS_SECO: TIntegerField;
    qSS_Qleecodigo_softland: TWideStringField;
    qSS_Qleeflete: TBCDField;
    qSS_QleeTRANSFORMADO: TIntegerField;
    qSS_Qleereduce_imp: TIntegerField;
    qSS_QleeSUBIDA_CLOUD_2: TIntegerField;
    qSS_QleeELIMINADO_1: TIntegerField;
    qSS_QleeDIAS_VENCIMIENTO: TIntegerField;
    qSS_QleeID_BODEGA_1: TIntegerField;
    qSS_QleeID_ARTICULO_2: TIntegerField;
    qSS_Qleecantidad: TBCDField;
    qSS_QleeUNID: TWideStringField;
    qSS_QleeNOMBRE_2: TWideStringField;
    qSS_QleeSECUENCIA: TIntegerField;
    qSS_QleeID_SUBRECETA: TIntegerField;
    qSS_Qleestockini: TBCDField;
    qSS_Qleecostoini_1: TBCDField;
    qSS_QleeSUBIDA_CLOUD_3: TIntegerField;
    qSS_QleeSMIN_1: TFloatField;
    qSS_QleeSMAX_1: TFloatField;
    qSS_QleeSQUIEBRE: TFloatField;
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
    qSS_Qartnombre: TWideStringField;
    qSS_Qartcantidad: TBCDField;
    qSS_Qartdescripcion: TWideStringField;
    qSS_Qartultprecio: TFloatField;
    qSS_Qartimpuesto1: TFloatField;
    qSS_Qartimpuesto2: TFloatField;
    qSS_Qartcodigo_barra_ucompra: TWideStringField;
    qSS_Qartcodigo_barra_uinventario: TWideStringField;
    qSS_Qartrut: TIntegerField;
    qSS_Qartdv: TWideStringField;
    qSS_QartNOMPROVEEDOR: TWideStringField;
    qSS_Qartgiro: TWideStringField;
    qSS_Qartdireccion: TWideStringField;
    qSS_Qartcomuna: TWideStringField;
    qSS_Qartciudad: TWideStringField;
    qSS_Qarttelefono_op1: TWideStringField;
    qSS_Qarttelefono_op2: TWideStringField;
    qSS_Qartid_tabla: TAutoIncField;
    qSS_Qartid_proveedor: TIntegerField;
    qSS_Qartid_articulo: TIntegerField;
    qSS_Qartprecio: TFloatField;
    qSS_Qartprov1ID_ARTICULO: TAutoIncField;
    qSS_Qartprov1NOMBRE: TWideStringField;
    qSS_Qartprov1precio: TBCDField;
    qSS_Qartprov1SINICIAL: TFloatField;
    qSS_Qartprov1SMIN: TFloatField;
    qSS_Qartprov1SMAX: TFloatField;
    qSS_Qartprov1ID_BODEGA: TIntegerField;
    qSS_Qartprov1ID_GRUPO: TIntegerField;
    qSS_Qartprov1DESCRIPCION: TWideStringField;
    qSS_Qartprov1SFINAL: TFloatField;
    qSS_Qartprov1PERIODO: TIntegerField;
    qSS_Qartprov1MARCA: TIntegerField;
    qSS_Qartprov1IMPUESTO1: TFloatField;
    qSS_Qartprov1IMPUESTO2: TFloatField;
    qSS_Qartprov1activo: TIntegerField;
    qSS_Qartprov1ULTPRECIO: TFloatField;
    qSS_Qartprov1ID_RECETA: TIntegerField;
    qSS_Qartprov1costoini: TBCDField;
    qSS_Qartprov1costoini_anterior: TBCDField;
    qSS_Qartprov1id_artpadre: TIntegerField;
    qSS_Qartprov1CODIGO_BARRA_UCOMPRA: TWideStringField;
    qSS_Qartprov1CODIGO_BARRA_UINVENTARIO: TWideStringField;
    qSS_Qartprov1DIAS_REFRIGERADO: TIntegerField;
    qSS_Qartprov1DIAS_DESCONGELACION: TIntegerField;
    qSS_Qartprov1DIAS_CONGELACION: TIntegerField;
    qSS_Qartprov1DIAS_SECO: TIntegerField;
    qSS_Qartprov1codigo_softland: TWideStringField;
    qSS_Qartprov1flete: TBCDField;
    qSS_Qartprov1TRANSFORMADO: TIntegerField;
    qSS_Qartprov1reduce_imp: TIntegerField;
    qSS_Qartprov1SUBIDA_CLOUD: TIntegerField;
    qSS_Qartprov1ELIMINADO: TIntegerField;
    qSS_Qartprov1DIAS_VENCIMIENTO: TIntegerField;
    fecha_valida: TDateTimePicker;
    procedure FormActivate(Sender: TObject);
    procedure SgIngredientesExit(Sender: TObject);
    procedure SgIngredientesKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure SgIngredientesSelectCell(Sender: TObject; Col, Row: Integer;
      var CanSelect: Boolean);
    procedure SgIngredientesColumnMoved(Sender: TObject;
      FromIndex, ToIndex: Integer);
    procedure AceptarClick(Sender: TObject);
    procedure ProvEnter(Sender: TObject);
    procedure CancelarClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure NombreExit(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure SetExterno(habilitar: Boolean);
    procedure SgIngredientesDrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure chkActivarCodigoBarraClick(Sender: TObject);
    procedure chkIngresarCantidadClick(Sender: TObject);
    procedure btnEnterClick(Sender: TObject);
    procedure txtCodigoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Tabula;
    procedure SgIngredientesGetEditMask(Sender: TObject; ACol, ARow: LongInt;
      var Value: string);
  private
    { Private declarations }
  public
    { Public declarations }
    Sw2: Boolean;
    function LogOrdenCompra(squery: string): Boolean;
  end;

var
  FilPinta, ColPinta: Integer;
  Formcompraarticulo: TFormcompraarticulo;
procedure SetProveedor;

Procedure ActTotales;

implementation

uses UFormOrdencompra, UFormArticulo, UFormArticulo1, UFormOrdencompra1,
  UFrmPrintOC, UFrmMProv, MAIN, UFrmAyuda, EasyCloud, DmBD;

{$R *.DFM}

function NumOrga(NEnc: String): Integer;
var
  I, Num: Integer;
begin

   Num := 0;

   for I := 1 to Length(NEnc)
   do  Num := Num + Ord(NEnc[I]);

   NumOrga := Num;

end;

procedure TFormcompraarticulo.Tabula;
Var
  I: Integer;
begin

   for I := 1 to SgIngredientes.RowCount do begin

      if (SgIngredientes.Cells[1, I] <> '') then begin

         SendKeys('{TAB}', false);
         SendKeys('{TAB}', false);
         SendKeys('{TAB}', false);
         SendKeys('{TAB}', false);
         SendKeys('{TAB}', false);
         SendKeys('{TAB}', false);
         SendKeys('{TAB}', false);
         SendKeys('{TAB}', false);
         SendKeys('{TAB}', false);
         SendKeys('{TAB}', false);
         SendKeys('{TAB}', false);
         SendKeys('{TAB}', false);
         SendKeys('{TAB}', false);
         SendKeys('{TAB}', false);

      end;

   end;

end;

procedure TFormcompraarticulo.FormActivate(Sender: TObject);
var
  sg: TStringList;
  coma, s: string;
  I, code: Integer;
begin

   FilPinta := -1;
   ColPinta := -1;
   Sw2 := false;

   // BY HSB
   s := 'select codigo,valor,activo from parametro where codigo=248';

   ModuloBD.qSS_Query1.Close;
   ModuloBD.qSS_Query1.SQL.Clear;
   ModuloBD.qSS_Query1.SQL.add(s);
   ModuloBD.qSS_Query1.Open;

   if ModuloBD.qSS_Query1.FieldByName('valor').AsInteger = 1 then begin

      s := 'select diafiscal from conf_sistema ';

      ModuloBD.qSS_Query1.Close;
      ModuloBD.qSS_Query1.SQL.Clear;
      ModuloBD.qSS_Query1.SQL.add(s);
      ModuloBD.qSS_Query1.Open;

      Fecha.date := ModuloBD.qSS_Query1.FieldByName('diafiscal').Asdatetime;

   end
   else Fecha.date := date;

   for I := 1 to SgIngredientes.RowCount
   do  SgIngredientes.Rows[1].Clear;

   coma := char(39);

   qSS_Qinserta.SQL.Clear;
   qSS_Qinserta.SQL.add('delete from orden where id_proveedor is null');
   qSS_Qinserta.ExecSQL;

   qSS_Qinserta.SQL.Clear;
   qSS_Qinserta.SQL.add('select * from orden order by id_orden');
   qSS_Qinserta.Open;

   qSS_Qinserta.Last;

   val(qSS_QinsertaID_ORDEN.AsString, I, code);

   if code <> 0 then begin

      qSS_Qinserta.SQL.Clear;
      qSS_Qinserta.SQL.add('select * from ordenhist order by id_orden');
      qSS_Qinserta.Open;

      qSS_Qinserta.Last;

      if   qSS_Qinserta.RecordCount = 0
      then I := 1
      else I := qSS_QinsertaID_ORDEN.AsInteger + 1;

   end
   else I := I + 1;

   sg := TStringList.Create;

   with sg do begin

      add('Código');
      add('Nombre');
      add('Cantidad');
      add('Unidad Compra');
      add('Precio');
      add('Total');
      add('Bod. Compra');
      add('Fecha Vencimiento');

   end;

   SgIngredientes.Rows[0] := sg;

   sg.free;

   Prov.SetFocus;

   qSS_Qprov.Filter     := '';
   Rut.text             := '';
   Dv.text              := '';
   Observacion.text     := '';
   SgIngredientes.Col   := 0;
   LTotalCompra.Caption := '0';

   qSS_Qprov.Close;
   qSS_Qprov.Open;

   Sw2 := false;

   SetExterno(false);

end;

function TFormcompraarticulo.LogOrdenCompra(squery: string): Boolean;
Var
  ArchLog: TextFile;
  NombreLog: String;
begin

   NombreLog := ExtractFilePath(ParamStr(0)) + 'LogDETALLE_ORDENCOMPRA.txt';
   AssignFile(ArchLog, NombreLog);
   {$I-}
   append(ArchLog);
   {$I+}

   if   IOResult <> 0
   then Rewrite(ArchLog);

   Writeln(ArchLog, DateToStr(date) + ' - ' + TimeToStr(time));
   Writeln(ArchLog, 'Proceso: Inserta en Detalle_Orden Compra');

   Writeln(ArchLog, squery);

   Writeln(ArchLog, '--------------------------------------------------------------------------------------');
   CloseFile(ArchLog);

end;

procedure TFormcompraarticulo.SetExterno(habilitar: Boolean);
begin

   if habilitar then begin

     txt_ext_nombre.enabled := true;
     txt_ext_dire.enabled := true;
     txt_ext_fono.enabled := true;

     txt_ext_nombre.color := clwhite;
     txt_ext_dire.color := clwhite;
     txt_ext_fono.color := clwhite;

   end
   else begin

     txt_ext_nombre.enabled := false;
     txt_ext_dire.enabled := false;
     txt_ext_fono.enabled := false;

     txt_ext_nombre.color := clSilver;
     txt_ext_dire.color := clSilver;
     txt_ext_fono.color := clSilver;

     txt_ext_nombre.text := '';
     txt_ext_dire.text := '';
     txt_ext_fono.text := '';

   end;

end;

procedure TFormcompraarticulo.SgIngredientesExit(Sender: TObject);
var

  I: Integer;
begin
  I := SgIngredientes.RowCount;
  SgIngredientes.RowCount := I + 1;
end;

procedure TFormcompraarticulo.SgIngredientesGetEditMask(Sender: TObject; ACol,
  ARow: LongInt; var Value: string);
begin

  if   ACol = 7
  then Value := '##-##-####';

end;

procedure TFormcompraarticulo.SgIngredientesKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
  I, j, code: Integer;
  unidad, coma: string;
  A, aux, Total: Real;
  Sw: Boolean;
  Cont, FilaActual: Integer;
begin

   aux := 0;
   Sw  := true;

   if Prov.text <= '' then begin

      showmessage('Elija un proveedor');
      SgIngredientes.Rows[SgIngredientes.Row].Clear;
      SgIngredientes.Col := 0;
      Prov.SetFocus;
      exit;

   end;

   coma := char(39);

   if (Key in [VK_TAB]) and (SgIngredientes.Col = 0) then begin

      val(SgIngredientes.Rows[SgIngredientes.Row].strings[0], I, code);
      if (code = 0) then begin

         // BY HSB
         if articuloinactivo(SgIngredientes.Rows[SgIngredientes.Row].strings[0]) then begin

            SgIngredientes.Rows[SgIngredientes.Row].strings[1] := '';
            showmessage('El articulo esta inactivo!.');
            exit;

         end;

         qSS_Articulo.Open;
         qSS_Articulo.First;

         while not(qSS_Articulo.Eof) and Sw do begin

            if qSS_ArticuloID_ARTICULO.AsString = SgIngredientes.Rows[SgIngredientes.Row].strings[0] then begin

               SgIngredientes.Rows[SgIngredientes.Row].strings[0] := qSS_ArticuloID_ARTICULO.AsString;
               SgIngredientes.Rows[SgIngredientes.Row].strings[1] := qSS_ArticuloNOMBRE.AsString;

               ModuloBD.qSS_qlee1.SQL.Clear;
               ModuloBD.qSS_qlee1.SQL.add('select * from artprov where id_proveedor = ' + Prov.text
                                        + ' and id_articulo =' + SgIngredientes.Rows[SgIngredientes.Row].strings[0]);
               ModuloBD.qSS_qlee1.Open;

               SgIngredientes.Rows[SgIngredientes.Row].strings[4] := FormatFloat('0.00', qSS_ArticuloULTPRECIO.AsFloat);
               SgIngredientes.Rows[SgIngredientes.Row].strings[4] := FormatFloat('0.00', ModuloBD.qSS_qlee1.FieldByName('Precio').AsFloat);

               if   trim(SgIngredientes.Rows[SgIngredientes.Row].strings[4]) = ''
               then SgIngredientes.Rows[SgIngredientes.Row].strings[4] := '0';

               qSS_Qlee.Close;
               qSS_Qlee.Parameters[0].Value := qSS_ArticuloID_ARTICULO.AsInteger;
               qSS_Qlee.Open;

               SgIngredientes.Rows[SgIngredientes.Row].strings[3] := qSS_QleeNOMBRE.AsString;
               SgIngredientes.Rows[SgIngredientes.Row].strings[6] := qSS_Qleecantidad.AsString;

                FormatSettings.ShortDateFormat := 'DD-MM-YYYY';
                SgIngredientes.Rows[SgIngredientes.Row].strings[14] :='';

               SgIngredientes.Col := 2;

               Sw  := false;
               Sw2 := true;

            end
            else qSS_Articulo.Next;

         end;

         if (Sw = false) then begin

            ModuloBD.qSS_qlee1.SQL.Clear;
            ModuloBD.qSS_qlee1.SQL.add('select * from artprov where id_proveedor = ' + Prov.text
                                     + ' and id_articulo =' + SgIngredientes.Rows[SgIngredientes.Row].strings[0]);
            ModuloBD.qSS_qlee1.Open;

            if   SgIngredientes.Rows[SgIngredientes.Row].strings[4] = ''
            then SgIngredientes.Rows[SgIngredientes.Row].strings[4] := ModuloBD.qSS_qlee1.FieldByName('precio').AsString;

            ModuloBD.qSS_qlee1.SQL.Clear;
            ModuloBD.qSS_qlee1.SQL.add('select  * from artprov a, conversion_unid b where a.id_articulo = ' + SgIngredientes.Rows[SgIngredientes.Row].strings[0]
                                     + ' and a.id_articulo = b.id_articulo and id_proveedor<> ' + Prov.text + ' and a.precio * b.invxcompra < '
                                     + SgIngredientes.Rows[SgIngredientes.Row].strings[4]);
            ModuloBD.qSS_qlee1.Open;

            if (ModuloBD.qSS_qlee1.RecordCount > 0) and (SgIngredientes.Rows[SgIngredientes.Row].strings[2] = '') then

            if MessageDlg('Existen proveedores con menor precio ¿Seguro desea comprar?',
            mtConfirmation, [mbYes, mbNo], 0) = mrno then begin

               SgIngredientes.Rows[SgIngredientes.Row].Clear;
               SgIngredientes.Col := 0;

            end;

            Sw := true;

         end
         else begin

            Sw2 := false;

            FormArticulo1.EPatron.text := SgIngredientes.Rows[SgIngredientes.Row].strings[0];

            FormArticulo1.tbusqueda := 'COD';

            FormArticulo1.DPro.dataset.Close;
            FormArticulo1.DPro.dataset := qSS_Qart;
            FormArticulo1.DPro.dataset.Open;

            FormArticulo1.ShowModal;

            if Sw2 then begin

               ModuloBD.qSS_qlee1.SQL.Clear;
               ModuloBD.qSS_qlee1.SQL.add('select * from artprov where id_proveedor = ' + Prov.text
                                        + ' and id_articulo =' + SgIngredientes.Rows[SgIngredientes.Row].strings[0]);
               ModuloBD.qSS_qlee1.Open;

               SgIngredientes.Rows[SgIngredientes.Row].strings[4] := FormatFloat('0.00', ModuloBD.qSS_qlee1.FieldByName('precio').AsFloat);

               if SgIngredientes.Rows[SgIngredientes.Row].strings[4] = '' then begin

                  SgIngredientes.Rows[SgIngredientes.Row].strings[4] := FormatFloat('0.00', ModuloBD.qSS_qlee1.FieldByName('precio').AsFloat);

               end;

               ModuloBD.qSS_qlee1.SQL.Clear;
               ModuloBD.qSS_qlee1.SQL.add('select  * from artprov a, conversion_unid b where a.id_articulo = ' + SgIngredientes.Rows[SgIngredientes.Row].strings[0]
                                        + ' and a.id_articulo = b.id_articulo and a.precio * b.invxcompra < ' + SgIngredientes.Rows[SgIngredientes.Row].strings[4]);
               ModuloBD.qSS_qlee1.Open;

               if (ModuloBD.qSS_qlee1.RecordCount > 0) and (SgIngredientes.Rows[SgIngredientes.Row].strings[2] = '') then begin

                  VALOR_RESPUESTA := MessageDlg('Existen proveedores con menor precio ¿Seguro desea comprar?', mtConfirmation, [mbYes, mbNo], 0);

                  if (VALOR_RESPUESTA <> 1) and (VALOR_RESPUESTA <> 6) then begin

                     SgIngredientes.Rows[SgIngredientes.Row].Clear;
                     SgIngredientes.Col := 0;

                  end;


               end;

            end;

         end;

         if   (Key in [VK_TAB])
         then SgIngredientes.Col := 1
         else SgIngredientes.Col := 2;

      end
      else
      if (code <> 0) and (SgIngredientes.Rows[SgIngredientes.Row].strings[0] <> '') then begin

         showmessage('Debe ingresar valor numérico');
         SgIngredientes.Rows[SgIngredientes.Row].strings[0] := '';
         SgIngredientes.Col := 0;
         exit;

      end;

      qSS_Articulo.Close;

      Cont := 0;
      FilaActual := SgIngredientes.Row;

      for j := 1 to SgIngredientes.RowCount - 1 do

      if   trim(SgIngredientes.Rows[FilaActual].strings[0]) = trim(SgIngredientes.Rows[j].strings[0])
      then Cont := Cont + 1;

      if Cont > 1 then begin

        showmessage('Este Artículo, ya fue ingresado en el' + chr(13) +
                    'detalle de la orden de compra. Favor Corriga el problema' + chr(13) +
                    'eliminando la fila resaltada');

         Borrar.click;
         exit;

      end;

   end;

   Sw := true;

   if (Key in [VK_TAB]) and (SgIngredientes.Col = 1) then begin

      if (SgIngredientes.Rows[SgIngredientes.Row].strings[1] <> '') then begin

         qSS_Articulo.Open;
         qSS_Articulo.First;

         while (not qSS_Articulo.Eof) and Sw do begin

            if UpperCase(qSS_ArticuloNOMBRE.AsString) = UpperCase(SgIngredientes.Rows[SgIngredientes.Row].strings[1]) then begin

               SgIngredientes.Rows[SgIngredientes.Row].strings[0] := qSS_ArticuloID_ARTICULO.AsString;
               SgIngredientes.Rows[SgIngredientes.Row].strings[1] := qSS_ArticuloNOMBRE.AsString;

               if   SgIngredientes.Rows[SgIngredientes.Row].strings[4] = ''
               then SgIngredientes.Rows[SgIngredientes.Row].strings[4] := qSS_Articulo.FieldByName('ultPrecio').AsString;

               If   trim(SgIngredientes.Rows[SgIngredientes.Row].strings[4]) = ''
               then SgIngredientes.Rows[SgIngredientes.Row].strings[4] := '0';

               qSS_Qlee.Close;
               qSS_Qlee.Parameters[0].Value := qSS_ArticuloID_ARTICULO.AsInteger;
               qSS_Qlee.Open;

               SgIngredientes.Rows[SgIngredientes.Row].strings[3] := qSS_QleeNOMBRE.AsString;

               SgIngredientes.Col := 2;

               Sw := false;

               Sw2 := true;

            end
            else qSS_Articulo.Next;

         end;

         if (Sw = false) then begin

            ModuloBD.qSS_qlee1.SQL.Clear;
            ModuloBD.qSS_qlee1.SQL.add('select * from artprov where id_proveedor = ' + Prov.text
                                     + ' and id_articulo =' + SgIngredientes.Rows[SgIngredientes.Row].strings[0]);
            ModuloBD.qSS_qlee1.Open;

            if SgIngredientes.Rows[SgIngredientes.Row].strings[4] = '' then begin

               SgIngredientes.Rows[SgIngredientes.Row].strings[4] := ModuloBD.qSS_qlee1.FieldByName('precio').AsString;

            end;

            ModuloBD.qSS_qlee1.SQL.Clear;
            ModuloBD.qSS_qlee1.SQL.add('select  * from artprov a, conversion_unid b where a.id_articulo = ' + SgIngredientes.Rows[SgIngredientes.Row].strings[0]
                                     + ' and a.id_articulo = b.id_articulo and id_proveedor <> ' + Prov.text
                                     + ' and a.precio * b.invxcompra < ' + SgIngredientes.Rows[SgIngredientes.Row].strings[4]);
            ModuloBD.qSS_qlee1.Open;

            if (ModuloBD.qSS_qlee1.RecordCount > 0) and (SgIngredientes.Rows[SgIngredientes.Row].strings[2] = '') then begin

               VALOR_RESPUESTA := MessageDlg('Existen proveedores con menor precio ¿Seguro desea comprar?', mtConfirmation, [mbYes, mbNo], 0);

               if (VALOR_RESPUESTA <> 1) and (VALOR_RESPUESTA <> 6) then begin

                  SgIngredientes.Rows[SgIngredientes.Row].Clear;
                  SgIngredientes.Col := 0;

               end;

            end;

            Sw := true;

         end
         else begin

            if   FormArticulo1 = nil
            then Application.CreateForm(TFormArticulo1, FormArticulo1);


            // aqui se debe mostrar toda la lista disponible, segun requerimiento de Esteban 21/07/2025

            //FormArticulo1.EPatron.text := SgIngredientes.Rows[SgIngredientes.Row].strings[1];
            FormArticulo1.EPatron.text := '';
            FormArticulo1.tbusqueda := 'NOM';

            // BY HSB
            FormArticulo1.DPro.dataset := Formcompraarticulo.qSS_Qlee;
            FormArticulo1.DPro.dataset.Close;
            FormArticulo1.DPro.dataset := qSS_Qart;
            FormArticulo1.DPro.dataset.Open;

            FormArticulo1.ShowModal;

            if Sw2 then begin

               SgIngredientes.Rows[SgIngredientes.Row].strings[4] := FormatFloat('0.00', Formcompraarticulo.qSS_Qartultprecio.AsFloat);

               ModuloBD.qSS_qlee1.SQL.Clear;
               ModuloBD.qSS_qlee1.SQL.add('select * from artprov where id_proveedor = ' + Prov.text
                                        + ' and id_articulo =' + SgIngredientes.Rows[SgIngredientes.Row].strings[0]);
               ModuloBD.qSS_qlee1.Open;

               SgIngredientes.Rows[SgIngredientes.Row].strings[4] := FormatFloat('0.00', ModuloBD.qSS_qlee1.FieldByName('precio').AsFloat);

               if SgIngredientes.Rows[SgIngredientes.Row].strings[4] = '' then begin

                  SgIngredientes.Rows[SgIngredientes.Row].strings[4] :=FormatFloat('0.00', ModuloBD.qSS_qlee1.FieldByName('precio').AsFloat);

               end;

               ModuloBD.qSS_qlee1.SQL.Clear;
               ModuloBD.qSS_qlee1.SQL.add('select * from artprov a, conversion_unid b where a.id_articulo = ' + SgIngredientes.Rows[SgIngredientes.Row].strings[0]
                                        + ' and a.id_articulo = b.id_articulo and id_proveedor <> ' + Prov.text + ' and a.precio * b.invxcompra < '
                                        + SgIngredientes.Rows[SgIngredientes.Row].strings[4]);
               ModuloBD.qSS_qlee1.Open;

               if (ModuloBD.qSS_qlee1.RecordCount > 0) and (SgIngredientes.Rows[SgIngredientes.Row].strings[2] = '') then begin

                  VALOR_RESPUESTA := MessageDlg('Existen proveedores con menor precio ¿Seguro desea comprar?', mtConfirmation, [mbYes, mbNo], 0);

                  if (VALOR_RESPUESTA <> 1) and (VALOR_RESPUESTA <> 6) then begin

                     SgIngredientes.Rows[SgIngredientes.Row].Clear;
                     SgIngredientes.Col := 0;

                  end;

               end;

            end;

         end;

         if   (Key in [VK_TAB])
         then SgIngredientes.Col := 1
         else SgIngredientes.Col := 2;

      end;

      qSS_Articulo.Close;

      Cont := 0;
      FilaActual := SgIngredientes.Row;

      For j := 1 to SgIngredientes.RowCount - 1 do

      if   trim(SgIngredientes.Rows[FilaActual].strings[0]) = trim(SgIngredientes.Rows[j].strings[0])
      then Cont := Cont + 1;

      if Cont > 1 then begin

         showmessage('Este Artículo, ya fue ingresado en el' + chr(13) +
                     'detalle de la orden de compra. Favor Corriga el problema' + chr(13) +
                     'eliminando la fila resaltada');

         Borrar.SetFocus;

         FilPinta := SgIngredientes.Row; // Fila a pinta en ROJO x Error

         ColPinta := 0;

         Borrar.click;

         exit;

      end;

   end;

   if (Key in [VK_TAB]) and (SgIngredientes.Col = 2) and (SgIngredientes.Rows[SgIngredientes.Row].strings[1] <> '') then begin

      val(SgIngredientes.Rows[SgIngredientes.Row].strings[2], A, code);

      if (code <> 0) or (A <= 0) then begin

        showmessage('Debe Ingresar un valor Numérico, y Mayor que Cero');
        SgIngredientes.Rows[SgIngredientes.Row].strings[2] := '';
        SgIngredientes.Col := 1;
        exit;

      end
      else
      if   (Key in [VK_TAB])
      then SgIngredientes.Col := 3
      else SgIngredientes.Col := 4;

   end;

   if (Key in [VK_TAB]) and (SgIngredientes.Col = 4) then begin

      val(SgIngredientes.Rows[SgIngredientes.Row].strings[4], A, code);

      if (code <> 0) or (A < 0) then begin

        showmessage('Debe Ingresar un valor Numérico, y Mayor que Cero');
        SgIngredientes.Rows[SgIngredientes.Row].strings[4] := '';
        SgIngredientes.Col := 3;
        exit;

      end
      else
      if   (Key in [VK_TAB])
      then SgIngredientes.Col := 4
      else SgIngredientes.Col := 5;

   end;

   if   ((Key in [VK_TAB]) and (SgIngredientes.Col = 1)) and (Sw2 = false)
   then SgIngredientes.Col := SgIngredientes.Col - 1;

   if   ((Key in [VK_TAB]) and (SgIngredientes.Col = 2)) and (Sw2 = false)
   then SgIngredientes.Col := SgIngredientes.Col - 1;

   if  ((Key in [VK_TAB]) and (SgIngredientes.Rows[SgIngredientes.Row].strings[4] <> ''))
   and ((SgIngredientes.Rows[SgIngredientes.Row].strings[2] <> '')
   and (SgIngredientes.Rows[SgIngredientes.Row].strings[3] <> '')) then begin

      Sw2 := false;
      qSS_Qlee.Close;
      qSS_Qlee.Parameters[0].Value := strtoint(SgIngredientes.Rows[SgIngredientes.Row].strings[0]);
      qSS_Qlee.Open;

      SgIngredientes.Rows[SgIngredientes.Row].strings[3] := qSS_QleeNOMBRE.AsString;

      if (SgIngredientes.Rows[SgIngredientes.Row].strings[2] <> '') then begin

         val(SgIngredientes.Rows[SgIngredientes.Row].strings[2], A, code);

         if   code = 0
         then aux := A;

      end;

      Total := strtofloat(SgIngredientes.Rows[SgIngredientes.Row].strings[4]);
      SgIngredientes.Rows[SgIngredientes.Row].strings[5] := FormatFloat('0.00', Total * aux);

      LTotalCompra.Caption := FloatTostr(strtofloat(LTotalCompra.Caption) + (Total * aux));

      if   SgIngredientes.Rows[SgIngredientes.RowCount - 1].strings[4] <> ''
      then SgIngredientes.RowCount := SgIngredientes.RowCount + 1;

      SgIngredientes.Col := 6;

   end
   else
   if   (Key in [VK_TAB]) and (SgIngredientes.Col = 5) and (Sw2 = false)
   and  (SgIngredientes.Rows[SgIngredientes.Row].strings[4] = '')
   then SgIngredientes.Col := SgIngredientes.Col - 1;

   if   ((Key in [VK_TAB]) and (SgIngredientes.Rows[SgIngredientes.Row].strings[2] <> ''))
   and  ((SgIngredientes.Rows[SgIngredientes.Row].strings[3] <> '')
   and  (SgIngredientes.Rows[SgIngredientes.Row].strings[4] <> ''))
   then ActTotales;

   if (Key in [VK_TAB]) and (SgIngredientes.Col = 6) then begin

//      FormatSettings.ShortDateFormat := 'DD-MM-YYYY';

//      SgIngredientes.Rows[SgIngredientes.Row].strings[7]:=DateToStr(DATE);

//      SgIngredientes.Col := 7;

   end;

   if   chkActivarCodigoBarra.Checked
   then txtCodigo.SetFocus;

end;

procedure TFormcompraarticulo.SgIngredientesSelectCell(Sender: TObject;
  Col, Row: Integer; var CanSelect: Boolean);
begin
  case Col of
    0:
      SgIngredientes.options := [goEditing, goVertLine, goHorzLine,
        goFixedHorzLine, goFixedVertLine, goTabs];
    1:
      SgIngredientes.options := [goEditing, goVertLine, goHorzLine,
        goFixedHorzLine, goFixedVertLine, goTabs];
    2:
      SgIngredientes.options := [goEditing, goVertLine, goHorzLine,
        goFixedHorzLine, goFixedVertLine, goTabs];
    4:
      SgIngredientes.options := [goEditing, goVertLine, goHorzLine,
        goFixedHorzLine, goFixedVertLine, goTabs];
    7:
      SgIngredientes.options := [goEditing, goVertLine, goHorzLine,
        goFixedHorzLine, goFixedVertLine, goTabs];
  else
    SgIngredientes.options := [goVertLine, goHorzLine, goFixedHorzLine,
      goFixedVertLine, goTabs];
  end;
end;

procedure TFormcompraarticulo.SgIngredientesColumnMoved(Sender: TObject;
  FromIndex, ToIndex: Integer);
var
  I: Integer;
begin
  I := SgIngredientes.RowCount;
  SgIngredientes.RowCount := I + 1;
end;

procedure TFormcompraarticulo.AceptarClick(Sender: TObject);
var

   I, code, fila, id_turno, KeyLocal, Paginas, AnioInt : integer;

   Total, l, ss : real;

   SS1: double;

   coma, id_operador, s, IdLocal, IdOrden, NmroOrden, IdProveedor, FechaCreacionOrden, DetalleOrden, FechaModificacionOrden,
   EstadoOrden, TotalOrden, ObservacionOrden, IdOperador, GuiaOrden, FacturaOrden, Resultado, Externa, NombreLocal,
   RutLocal, ob1, ob2, FechaStr, anio, mes, dia : String;

   WS_OC: webServicePortType;

begin

   ob1 := IntToStr(Length(Observacion.text));
   ob2 := IntToStr(Length(Observacion2.text));

   if strtoint(ob2) > strtoint(ob1) then begin

      ob1 := Observacion.text;
      ob2 := Observacion2.text;
      Observacion.text := ob2;
      Observacion2.text := ob1;

   end;

   for I := 1 to SgIngredientes.RowCount do begin

      if SgIngredientes.Rows[I].strings[0] <> '' then begin

         try

            SS := strtofloat(SgIngredientes.Rows[I].strings[2]);

         Except

            showmessage('La cantidad del artículo debe ser numérico');
            SgIngredientes.Rows[I].strings[2] := '1';
            exit;

         end;

      end;

   end;

   for I := 1 to SgIngredientes.RowCount do begin

      if SgIngredientes.Rows[I].strings[0] <> '' then begin

         try

            SS1 := strtofloat(SgIngredientes.Rows[I].strings[5]);

         Except

            showmessage('Existe un error en el calculo');
            exit;

         end;

      end;

   end;

   for I := 1 to SgIngredientes.RowCount - 1 do begin

      if SgIngredientes.Rows[I].strings[0] <> '' then begin

         if strtofloat(SgIngredientes.Rows[I].strings[2]) <= 0 then begin

            showmessage('La cantidad debe ser mayor a Cero');
            exit;

         end;

         if strtofloat(SgIngredientes.Rows[I].strings[4]) <= 0 then begin

            showmessage('La precio debe ser mayor a Cero');
            exit;

         end;

      end;

   end;

   Total := 0;
   coma  := char(39);

   for I := 1 to SgIngredientes.RowCount - 2 do begin

      val(SgIngredientes.Rows[I].strings[0], l, code);

      if code <> 0 then begin

         showmessage('El código de artículo debe ser numérico');
         exit;

      end;

   end;

   for I := 1 to SgIngredientes.RowCount - 2 do begin

      val(SgIngredientes.Rows[I].strings[2], l, code);

      if code <> 0 then begin

         showmessage('Existe error en Cantidad de Artículo, debe ser numérico');
         exit;

      end;

   end;

   // Validación para impedir doble entrada de un articulo en la grilla
   for I := 1 to SgIngredientes.RowCount - 1 do begin

      if trim(SgIngredientes.Rows[I].strings[0]) <> '' then

      for fila := I + 1 to SgIngredientes.RowCount - 1 do begin

         if trim(SgIngredientes.Rows[fila].strings[0]) <> '' then

         if (strtoint(SgIngredientes.Rows[I].strings[0]) = strtoint(SgIngredientes.Rows[fila].strings[0])) then begin

            showmessage('Se ha encontrado un error. Existe un articulo que tiene' + chr(13)
                      + 'DOBLE entrada en el detalle de la Orden de Compra (' + SgIngredientes.Rows[I].strings[1] + ')' + chr(13)
                      + 'Favor corriga el problema.');
             exit;

         end;

      end;

      FormatSettings.ShortDateFormat := 'yyyy-mm-dd';
      FormatSettings.DateSeparator   := '-';

      if (SgIngredientes.Rows[I].strings[7] <> '') and (Trim(StringReplace(SgIngredientes.Rows[I].strings[7], '-', '', [rfReplaceAll])) <> '') then begin

         FechaStr := SgIngredientes.Rows[I].strings[7];

         if TryStrToInt(Copy(FechaStr, 1, 4), AnioInt) and (AnioInt > 1900) and (AnioInt < 2100) then begin

            // Formato: YYYY-MM-DD
            Anio := Copy(FechaStr, 1, 4);
            Mes  := Copy(FechaStr, 6, 2);
            Dia  := Copy(FechaStr, 9, 2);

         end
         else begin

            // Formato: DD-MM-YYYY
            Dia  := Copy(FechaStr, 1, 2);
            Mes  := Copy(FechaStr, 4, 2);
            Anio := Copy(FechaStr, 7, 4);

         end;

         fecha_valida.date := StrToDate(anio + '-' + mes + '-' + dia);

         SgIngredientes.Rows[I].strings[7] := Fechabd(fecha_valida.date);

      end

   end;

   if   chk_externo.Checked
   then Externa := '1'
   else Externa := '0';

   ModuloBD.qSS_qlee1.Close;
   ModuloBD.qSS_qlee1.SQL.Clear;
   ModuloBD.qSS_qlee1.SQL.add('select max(id_orden)  max1 from orden ');
   ModuloBD.qSS_qlee1.Open;

   if   ModuloBD.qSS_qlee1.FieldByName('max1').AsInteger > I - 1
   then I := ModuloBD.qSS_qlee1.FieldByName('max1').AsInteger + 1;

   qSS_Qinserta.SQL.Clear;
   qSS_Qinserta.SQL.add('Insert into orden(id_orden,Norden) values(' + IntToStr(I) + ',' + IntToStr(I) + ')');
   qSS_Qinserta.ExecSQL;

   orden.text    := IntToStr(I);
   orden.enabled := false;

   // BY HSB FOLIO_INVENTARIO
   insertofolioinventario := false;

   repeat

      ModuloBD.qSS_Query1.Close;

      s := 'insert into folio_inventario (ID_DOCUMENTO,ID_MOV,ID_TIPO_REGISTRO,DESCRIPCION,FECHA) values ('
         + IntToStr(I) + ','
         + '0' + ','
         + '89,'
         + QuotedStr('Orden de Compra') + ','
         + QuotedStr(fechabd(Fecha.date))
         + ')';

      ModuloBD.qSS_Query1.SQL.text := s;

      ModuloBD.qSS_Query1.ExecSQL;

      ModuloBD.qryexecute.Close;
      ModuloBD.qryexecute.SQL.text := 'select ID_DOCUMENTO from folio_inventario where ID_DOCUMENTO=' + IntToStr(I);
      ModuloBD.qryexecute.Open;

      if   ModuloBD.qryexecute.RecordCount > 0
      then insertofolioinventario := true;

   until insertofolioinventario;

   // Actualizo Articulos para proveedor
   for I := 1 to SgIngredientes.RowCount - 2 do begin

      ModuloBD.qSS_qlee1.Close;
      ModuloBD.qSS_qlee1.SQL.Clear;
      ModuloBD.qSS_qlee1.SQL.add('select id_proveedor, id_articulo from ArtProv where id_proveedor = ' + Prov.text + ' and id_articulo = ' + SgIngredientes.Rows[I].strings[0]);
      ModuloBD.qSS_qlee1.Open;

      if ModuloBD.qSS_qlee1.Eof then begin

         ModuloBD.qSS_Q1.Close;
         ModuloBD.qSS_Q1.SQL.Clear;
         ModuloBD.qSS_Q1.SQL.add('Insert into ArtProv (Id_proveedor,Id_articulo,Precio) values ('
                               + Prov.text + ','
                               + SgIngredientes.Rows[I].strings[0] + ','
                               + SgIngredientes.Rows[I].strings[4] + ')'
                               );
         ModuloBD.qSS_Q1.ExecSQL;

      end
      else begin

         ModuloBD.qSS_Q1.Close;
         ModuloBD.qSS_Q1.SQL.Clear;
         ModuloBD.qSS_Q1.SQL.add('Update ArtProv set Precio=' + SgIngredientes.Rows[I].strings[4]
                               + ' where id_proveedor = ' + Prov.text + ' and id_articulo = ' + SgIngredientes.Rows[I].strings[0]);
         ModuloBD.qSS_Q1.ExecSQL;

      end;

   end;

   for I := 1 to SgIngredientes.RowCount - 2 do begin

      formatsettings.ShortDateFormat := 'YYYY-MM-DD';

      ModuloBD.qSS_qlee1.SQL.Clear;
      ModuloBD.qSS_qlee1.SQL.add('update orden set id_proveedor=' + Prov.text + ', estado = ''N'', fecha_creacion = ''' + DateToStr(Fecha.date) + ''', '
                               + 'Observacion = ''' + Observacion.text + ''', Observacion2 = ''' + Observacion2.text + ''' where id_orden=' + orden.text);

      if Prov.text = '' then begin

         showmessage('Elija un proveedor');
         Prov.SetFocus;
         exit;

      end
      else ModuloBD.qSS_qlee1.ExecSQL;

      if SgIngredientes.Rows[I].strings[7] = '' then begin

         ModuloBD.qSS_qlee1.SQL.Clear;
         ModuloBD.qSS_qlee1.SQL.add('Insert into Detalle_orden (id_orden, id_articulo, cantidad, precio) values( '
                                   + orden.text + ','
                                   + SgIngredientes.Rows[I].strings[0] + ','
                                   + SgIngredientes.Rows[I].strings[2] + ','
                                   + SgIngredientes.Rows[I].strings[4] + ')'
                                   )

      end
      else begin

         ModuloBD.qSS_qlee1.SQL.Clear;
         ModuloBD.qSS_qlee1.SQL.add('Insert into Detalle_orden (id_orden, id_articulo, cantidad, precio, fecha_vencimiento) values( '
                                   + orden.text + ','
                                   + SgIngredientes.Rows[I].strings[0] + ','
                                   + SgIngredientes.Rows[I].strings[2] + ','
                                   + SgIngredientes.Rows[I].strings[4] + ','
                                   + '''' + SgIngredientes.Rows[I].strings[7] + ''')'
                                   );

      end;

      if SgIngredientes.Rows[I].strings[0] > '' then begin

        ModuloBD.qSS_qlee1.ExecSQL;

        Total := Total + strtofloat(SgIngredientes.Rows[I].strings[5]);

      end;

      SgIngredientes.Rows[I].Clear;

   end;

   ModuloBD.qSS_qlee1.SQL.Clear;
   ModuloBD.qSS_qlee1.SQL.add('update orden set total_orden =' + FloatTostr(Total) + ' where id_orden = ' + orden.text);
   ModuloBD.qSS_qlee1.ExecSQL;

   if chk_externo.Checked then begin

      ModuloBD.qSS_qlee1.SQL.Clear;
      ModuloBD.qSS_qlee1.SQL.add('update orden set externa=1, ext_nombre=''' + txt_ext_nombre.text + ''', ext_direccion=''' + txt_ext_dire.text + ''','
                               + ' ext_fono=''' + txt_ext_fono.text + ''' '
                               + ' where id_orden = ' + orden.text);
      ModuloBD.qSS_qlee1.ExecSQL;

   end
   else begin

      ModuloBD.qSS_qlee1.SQL.Clear;
      ModuloBD.qSS_qlee1.SQL.add('update orden set externa=0, ext_nombre=null, ext_direccion=null, ext_fono=null where id_orden = ' + orden.text);
      ModuloBD.qSS_qlee1.ExecSQL;

   end;

   modalresult := 1;

   ModuloBD.qSS_qlee1.SQL.Clear;
   ModuloBD.qSS_qlee1.SQL.add('select id_operador from operador where login = ''' + mainform.login + '''');
   ModuloBD.qSS_qlee1.Open;

   id_operador := ModuloBD.qSS_qlee1.FieldByName('id_operador').AsString;

   formatsettings.ShortDateFormat := 'YYYY-MM-DD';
   id_turno := FnSelectTurno;

   if   GetIP(Host, IP, Err)
   then IP := IP
   else IP := '';

   ModuloBD.qSS_qlee1.SQL.Clear;
   ModuloBD.qSS_qlee1.SQL.add('insert into operador_transaccion (id_operador, login, id_tipo_registro, N_registro, fecha, '
                            + 'observacion, hora, turno, NUMERO_IP) values('
                            + id_operador + ','
                            + '''' + mainform.login + ''','
                            + IntToStr(1) + ','
                            + orden.text + ','
                            + '''' + DateToStr(date) + ''','
                            + '''' + ' Genero la orden de compra N° ' + orden.text + ' del proveedor ' +  Nombre.text + ''','
                            + '''' + TimeToStr(time) + ''','
                            + IntToStr(id_turno) + ','
                            + '''' + IP + ''')'
                            );
   ModuloBD.qSS_qlee1.ExecSQL;

   s := 'update orden set id_operador=' + id_operador + ' where id_orden=' + orden.text;
   PQueryADO(ModuloBD.qSS_Q1, s, 'e', 'Update orden (id_operador)');


   Application.CreateForm(TFrmPrintOC, FrmPrintOC);

   FrmPrintOC.qSS_QueryOC.Close;
   FrmPrintOC.qSS_QueryOC.Parameters[0].Value := strtoint(orden.text);
   FrmPrintOC.impues2.Close;
   FrmPrintOC.impues2.SQL.Clear;
   FrmPrintOC.impues2.SQL.add('Select o.id_orden, SUM((a.Impuesto2)*od.precio*od.cantidad) As MontoImp2, SUM((a.Impuesto1)*od.precio*od.cantidad) As MontoImp1 '
                            + 'From orden o, detalle_orden od, articulo a '
                            + 'Where o.id_orden=' + (orden.text)
                            + ' And o.id_orden=od.id_orden And od.id_articulo=a.id_articulo group by o.id_orden');
   FrmPrintOC.impues2.Open;

   FrmPrintOC.qSS_QueryOC.Open;

   FrmPrintOC.tSSTable1.Open;

   FrmPrintOC.QuickRep1.Prepare;

   Paginas := FrmPrintOC.QuickRep1.QRPrinter.PageCount;

   FrmPrintOC.cantidad_pagina.Caption := ' de ' + IntToStr(Paginas) + ' Pag.';

   FrmPrintOC.qrlabelidcd.Caption :=orden.text;

   FrmPrintOC.QuickRep1.Preview;

   FrmPrintOC.tSSTable1.Close;

   FrmPrintOC.QuickRep1.free;

   FrmPrintOC.free;

   SgIngredientes.RowCount := 2;

   Prov.Clear;
   Nombre.Clear;
   orden.Clear;

   qSS_Qinserta.SQL.Clear;
   qSS_Qinserta.SQL.add('delete from orden where id_proveedor is null');
   qSS_Qinserta.ExecSQL;

   formordencompra1.qSS_qcompra.Close;
   formordencompra1.qSS_qcompra.Open;

   qSS_Qprov.Filter := '';

   Close;

end;

procedure TFormcompraarticulo.ProvEnter(Sender: TObject);
var
  coma: string;
  I, code: Integer;
begin

   coma := char(39);
   val(Prov.text, I, code);

   // VALIDANDO CODIGO DE PROVEEDOR
   if code = 0 then begin

      qSS_Qprov.SQL.Clear;
      qSS_Qprov.SQL.add('Select * from proveedor where id_proveedor =' + IntToStr(I));
      qSS_Qprov.Open;

      if (qSS_Qprov.RecordCount <= 0) or (Prov.text = '') then begin

         Application.CreateForm(TFormMProv, FormMProv);

         FormMProv.marca.text := '1';

         FormMProv.qSS_Qprov.Close;
         FormMProv.qSS_Qprov.Open;

         FormMProv.ShowModal;

         FormMProv.Destroy;

         qSS_Qprov.SQL.Clear;
         qSS_Qprov.SQL.add('Select * from proveedor where id_proveedor =' + Prov.text);
         qSS_Qprov.Open;

         // BY HSB
         qSS_Qart.Close;
         qSS_Qart.SQL.text := 'select a.nombre,st.cantidad, a.descripcion, a.ultprecio, a.impuesto1, a.impuesto2, a.codigo_barra_ucompra, a.codigo_barra_uinventario,'
                            + 'p.rut, p.dv, p.nombre as NOMPROVEEDOR, p.giro, p.direccion, p.comuna, p.ciudad, p.telefono_op1, p.telefono_op2, ap.id_tabla, '
                            + 'ap.id_proveedor, ap.id_articulo, ap.precio '
                            + 'from articulo a, proveedor p,artprov ap,stock_bodega st '
                            + 'where p.id_proveedor=' + Prov.text
                            + ' and a.ID_BODEGA=st.ID_BODEGA and a.id_Articulo=st.ID_ARTICULO and p.id_proveedor=ap.id_proveedor and ap.id_articulo=a.id_articulo and a.activo=1 '
                            + 'order by a.nombre asc';
         qSS_Qart.Open;

         SetProveedor;

         SgIngredientes.SetFocus;

         qSS_Articulo.Close;
         qSS_Articulo.SQL.Clear;
         qSS_Articulo.SQL.add('SELECT * FROM articulo a, artprov b WHERE a.activo=1 and b.id_Proveedor=' + Prov.text + ' AND a.id_articulo=b.id_articulo');
         qSS_Articulo.Open;

      end
      else begin

         Nombre.text := qSS_QprovNOMBRE.AsString;
         qSS_Qart.Close;

         // BY HSB
         qSS_Qart.SQL.text := 'select a.nombre,st.cantidad, a.descripcion, a.ultprecio, a.impuesto1, a.impuesto2, a.codigo_barra_ucompra, a.codigo_barra_uinventario, '
                            + 'p.rut, p.dv, p.nombre as NOMPROVEEDOR, p.giro, p.direccion, p.comuna, p.ciudad, p.telefono_op1, p.telefono_op2, ap.id_tabla, '
                            + 'ap.id_proveedor, ap.id_articulo, ap.precio '
                            + 'from articulo a, proveedor p,artprov ap,stock_bodega st '
                            + 'where p.nombre LIKE ' + QuotedStr(Nombre.text + '%')
                            + ' and a.ID_BODEGA=st.ID_BODEGA and a.id_Articulo=st.ID_ARTICULO and p.id_proveedor=ap.id_proveedor and ap.id_articulo=a.id_articulo and a.activo=1 '
                            + 'order by a.nombre asc';
         qSS_Qart.Open;

         SetProveedor;

         SgIngredientes.SetFocus;

         qSS_Articulo.Close;
         qSS_Articulo.SQL.Clear;
         qSS_Articulo.SQL.add('SELECT * FROM articulo a, artprov b WHERE a.activo=1 and b.id_Proveedor=' + Prov.text + ' AND a.id_articulo=b.id_articulo');
         qSS_Articulo.Open;

      end;

   end
   else
   if (code <> 0) and (Prov.text <> '') then begin

      showmessage('Codigo debe ser un Número');
      Prov.Clear;
      Prov.SetFocus;

   end;

end;

procedure TFormcompraarticulo.CancelarClick(Sender: TObject);
var
  coma: string;
  I: Integer;
begin

  coma := char(39);
  Prov.Clear;
  Nombre.Clear;
  modalresult := 1;
  orden.Clear;
  for I := 1 to SgIngredientes.RowCount - 2 do
  begin
    SgIngredientes.Rows[I].Clear;
  end;
  SgIngredientes.Rows[1].Clear;
  qSS_Qprov.Filter := '';
  SgIngredientes.RowCount := 2;
  qSS_Qprov.Close;
  qSS_Qinserta.Close;
  qSS_Qartprov.Close;
  qSS_Qartprov1.Close;
  ModuloBD.qSS_qlee1.Close;
  qSS_Qlee.Close;
  qSS_Qart.Close;
end;

procedure TFormcompraarticulo.BorrarClick(Sender: TObject);
var
  I: Integer;
begin

   FilPinta := -1;
   ColPinta := -1;

   SgIngredientes.Repaint;

   for I := SgIngredientes.Row to SgIngredientes.RowCount - 1
   do  SgIngredientes.Rows[I] := SgIngredientes.Rows[I + 1];

   if   SgIngredientes.RowCount > 2
   then SgIngredientes.RowCount := SgIngredientes.RowCount - 1;

   ActTotales;

   SgIngredientes.Col := 0;

   SgIngredientes.SetFocus;

end;

procedure TFormcompraarticulo.NombreExit(Sender: TObject);
var
  coma: string;
begin

   if Nombre.text > '' then begin

      qSS_Qprov.Filter := 'nombre=''' + Nombre.text + '''';
      Prov.text := qSS_Qprovid_proveedor.AsString;

      if qSS_Qprov.RecordCount > 0 then begin

         qSS_Qart.Close;
         qSS_Qart.SQL.text := 'select a.nombre,st.cantidad, a.descripcion, a.ultprecio, a.impuesto1, a.impuesto2, a.codigo_barra_ucompra, a.codigo_barra_uinventario, '
                            + 'p.rut, p.dv, p.nombre as NOMPROVEEDOR, p.giro, p.direccion, p.comuna, p.ciudad, p.telefono_op1, p.telefono_op2, '
                            + 'ap.id_tabla, ap.id_proveedor, ap.id_articulo, ap.precio '
                            + 'from articulo a, proveedor p,artprov ap,stock_bodega st '
                            + 'where p.id_proveedor=' + qSS_Qprovid_proveedor.AsString
                            + ' and a.ID_BODEGA=st.ID_BODEGA and a.id_Articulo=st.ID_ARTICULO and p.id_proveedor=ap.id_proveedor and ap.id_articulo=a.id_articulo and a.activo=1 '
                            + 'order by a.nombre asc ';
         qSS_Qart.Open;

         Rut.text := qSS_QprovRUT.AsString;
         Dv.text  := qSS_QprovDV.AsString;

         Observacion.SetFocus;

      end
      else begin

         Application.CreateForm(TFormMProv, FormMProv);

         FormMProv.marca.text := '1';
         FormMProv.ebus.text  := Nombre.text;

         FormMProv.ShowModal;
         FormMProv.Destroy;

         if (Prov.text <> '') then begin

            qSS_Qart.Close;
            qSS_Qart.SQL.text := 'select a.nombre,st.cantidad, a.descripcion, a.ultprecio, a.impuesto1, a.impuesto2, a.codigo_barra_ucompra, a.codigo_barra_uinventario, '
                               + 'p.rut, p.dv, p.nombre as NOMPROVEEDOR, p.giro, p.direccion, p.comuna, p.ciudad, p.telefono_op1, p.telefono_op2, '
                               + 'ap.id_tabla, ap.id_proveedor, ap.id_articulo, ap.precio '
                               + 'from articulo a, proveedor p,artprov ap,stock_bodega st '
                               + 'where p.id_proveedor=' + Prov.text
                               + ' and a.ID_BODEGA=st.ID_BODEGA and a.id_Articulo=st.ID_ARTICULO and p.id_proveedor=ap.id_proveedor '
                               + 'and ap.id_articulo=a.id_articulo and a.activo=1 '
                               + 'order by a.nombre asc';

            qSS_Qart.Open;

         end;

      end;

   end;

end;

procedure SetProveedor;
var
  RutAux: String;
  vRut, dvRut: array [0 .. 9] of char;
begin

  with Formcompraarticulo do
  begin
    Prov.text := qSS_Qprov.FieldByName('id_proveedor').AsString;
    Nombre.text := qSS_Qprov.FieldByName('nombre').AsString;
    Rut.text := qSS_Qprov.FieldByName('Rut').AsString;
    Dv.text := qSS_QprovDV.AsString;
    Dv.enabled := false;
    Rut.enabled := false;
  end;

end;

procedure TFormcompraarticulo.Button1Click(Sender: TObject);
begin
  // Application.HelpJump('orden_de_compra');
  Application.CreateForm(TFrmAyuda, FrmAyuda);
  FrmAyuda.ShowModal;
  FrmAyuda.Destroy;
end;

Procedure ActTotales;
var
  I: Integer;
  Total: Real;
begin
  Total := 0;
  with Formcompraarticulo.SgIngredientes do
  begin
    for I := 1 to RowCount - 1 do
      if Cells[5, I] <> '' then
        Total := Total + strtofloat(Cells[5, I]);
    Formcompraarticulo.LTotalCompra.Caption := FloatTostr(Total);
  end;
end;

procedure TFormcompraarticulo.SgIngredientesDrawCell(Sender: TObject;
  ACol, ARow: Integer; Rect: TRect; State: TGridDrawState);
begin

   if (ARow = FilPinta) then begin

      SgIngredientes.Canvas.Brush.color := ClRed;
      SgIngredientes.Canvas.FillRect(SgIngredientes.CellRect(ACol, FilPinta));

   end;

end;

procedure TFormcompraarticulo.chkActivarCodigoBarraClick(Sender: TObject);
begin
  if chkActivarCodigoBarra.Checked = true then
  begin
    grpCodigoBarra.enabled := true;
    lblCodigo.enabled := true;
    txtCodigo.enabled := true;
    btnEnter.enabled := true;
    chkIngresarCantidad.enabled := true;
    txtCodigo.SetFocus;
  end
  else
  begin
    grpCodigoBarra.enabled := false;
    lblCodigo.enabled := false;
    txtCodigo.enabled := false;
    btnEnter.enabled := false;
    chkIngresarCantidad.enabled := false;
  end;
end;

procedure TFormcompraarticulo.chkIngresarCantidadClick(Sender: TObject);
begin
  txtCodigo.SetFocus;
end;

procedure TFormcompraarticulo.btnEnterClick(Sender: TObject);
var
  SQL: string;
  cantidad: string;
  I, code: Integer;
  F: extended;
  NombreArticulo: string;
begin

   if Prov.text = '' then begin

      Application.MessageBox('¡Ingrese código de proveedor!', 'Error', MB_ICONERROR);
      Prov.SetFocus;
      exit;

   end;

   if Nombre.text = '' then begin

      Application.MessageBox('¡Ingrese nombre de proveedor!', 'Error', MB_ICONERROR);
      Nombre.SetFocus;
      exit;

   end;

   if Rut.text = '' then begin

      Application.MessageBox('¡Ingrese rut de proveedor!', 'Error', MB_ICONERROR);
      Rut.SetFocus;
      exit;

   end;

   if Dv.text = '' then begin

      Application.MessageBox('¡Ingrese dígito verificador!', 'Error', MB_ICONERROR);
      Dv.SetFocus;
      exit;

   end;

   if txtCodigo.text = '' then begin

      txtCodigo.SetFocus;
      exit;

   end;

   // BUSCAR EL CODIGO DE BARRA
   SQL := 'SELECT id_articulo, nombre FROM articulo WHERE codigo_barra_ucompra=''' + trim(txtCodigo.text) + '''';
   PQueryADO(ModuloBD.qSS_QBarra, SQL, 'o', 'Consulta código de barra');

   if ModuloBD.qSS_QBarra.Eof then begin

      Application.MessageBox('¡Código de barra no existe!', 'Error', MB_ICONERROR);
      cantidad := '';
      txtCodigo.text := '';
      txtCodigo.SetFocus;
      exit;

   end;

   // SI ES QUE HAY QUE INGRESAR CANTIDAD AL TIRO
   if chkIngresarCantidad.Checked = true then begin

      code := 1;
      NombreArticulo := ModuloBD.qSS_QBarra.FieldByName('nombre').AsString;

      while code <> 0 do begin

         cantidad := InputBox('BackOffice', NombreArticulo + ' - Ingrese cantidad : ', '');
         val(trim(cantidad), F, code);

         // BOTON ESCAPE
         if cantidad = '' then begin

            code := 0;
            txtCodigo.text := '';
            txtCodigo.SetFocus;
            exit;

         end;

         // VALIDAR CANTIDAD
         if   code <> 0
         then MessageDlg('¡Ingrese una cantidad válida!', mtError, [mbOk], 0);

      end;

   end;

   SgIngredientes.Row := SgIngredientes.RowCount - 1;
   SgIngredientes.Col := 0;
   SgIngredientes.Cells[SgIngredientes.Col, SgIngredientes.Row] := ModuloBD.qSS_QBarra.FieldByName('id_articulo').AsString;

   SendKeys('{TAB}', false);

   if   cantidad <> ''
   then SgIngredientes.Cells[2, SgIngredientes.Row] := trim(cantidad)
   else SgIngredientes.Cells[2, SgIngredientes.Row] := '1';

   SgIngredientes.SetFocus;
   txtCodigo.text := '';

end;

procedure TFormcompraarticulo.txtCodigoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin

  if Ord(Key) = 13 then
    btnEnterClick(Sender);

end;

end.
