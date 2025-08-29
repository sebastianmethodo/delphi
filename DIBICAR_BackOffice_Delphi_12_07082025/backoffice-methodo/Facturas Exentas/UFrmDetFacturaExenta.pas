unit UFrmDetFacturaExenta;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.DBCtrls, Vcl.ComCtrls, Vcl.StdCtrls,
  Vcl.Buttons, Data.DB, Data.Win.ADODB, Vcl.Grids, AdvObj, BaseGrid, AdvGrid,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, AdvUtil, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  ParaInsertarDetMovArt = record
    id_mov: string;
    id_tipo: string;
    nmov: string;
    id_articulo: string;
    preciounit: string;
    cant: string;
    enstock: string;
    id_bodorigen: string;
    id_boddestino: string;
    mov: string;
    saldo: string;
    debe: string;
    haber: string;
    total: string;
    costounitant: string;
    costounit: string;
    stockant: string;
    id_bodega: string;
    id_centroingreso: string;
    borigen: string;
    bdestino: string;
  end;

  ParaUpdatearStockBodega = record
    id_articulo: string;
    id_bodega: string;
    cantidad: string;
  end;

  NuevoEstiloEliminaLinea = record
    id_articulo: integer;
    id_mov: integer;
  end;

  TFrmDetFacturaExenta = class(TForm)
    DataSource1: TDataSource;
    Q_Clasificacion: TADOQuery;
    GroupBox3: TGroupBox;
    optPesos: TRadioButton;
    optPorcentaje: TRadioButton;
    txtRecargo: TEdit;
    optNada: TRadioButton;
    GroupBox2: TGroupBox;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    optDescuentoTotal: TRadioButton;
    optNinguno: TRadioButton;
    txtDescuentoTotal: TEdit;
    optPesosTotal: TRadioButton;
    txtPesosTotal: TEdit;
    grpCodigoBarra: TGroupBox;
    lblCodigo: TLabel;
    txtCodigo: TEdit;
    btnEnter: TcxButton;
    chkIngresarCantidad: TCheckBox;
    chkActivarCodigoBarra: TCheckBox;
    Imprimir: TcxButton;
    BElimina: TcxButton;
    GroupBox1: TGroupBox;
    label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label13: TLabel;
    Label17: TLabel;
    Label21: TLabel;
    Factura: TEdit;
    Prov: TEdit;
    CodProv: TEdit;
    Fecha: TDateTimePicker;
    Txt_Observacion: TEdit;
    Rut: TEdit;
    Dv: TEdit;
    eId_mov: TEdit;
    Fecha_Vcmto: TDateTimePicker;
    cbx_clasificacion: TDBLookupComboBox;
    Cancelar: TcxButton;
    Aceptar: TcxButton;
    LblTotal: TLabel;
    Label16: TLabel;
    Label3: TLabel;
    Label10: TLabel;
    LblSubtotal: TLabel;
    Label1: TLabel;
    SGIngredientes: TAdvStringGrid;
    Qprov: TADOQuery;
    Qprovid_proveedor: TAutoIncField;
    QprovRUT: TIntegerField;
    QprovDV: TWideStringField;
    QprovNOMBRE: TWideStringField;
    QprovGIRO: TWideStringField;
    QprovDIRECCION: TWideStringField;
    QprovCOMUNA: TWideStringField;
    QprovCIUDAD: TWideStringField;
    QprovTELEFONO_OP1: TWideStringField;
    QprovTELEFONO_OP2: TWideStringField;
    QprovFECHA_INGRESO: TWideStringField;
    QprovFECHA_MOD: TDateField;
    Qprovid_local: TIntegerField;
    QprovSUBIDA_CLOUD: TIntegerField;
    LblDesctos: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    LblRecargo: TLabel;
    Label12: TLabel;
    Label14: TLabel;
    Txt_id_facturaImprimir: TEdit;
    sgc: TAdvStringGrid;
    flag: TLabel;
    Grilla: TAdvStringGrid;
    memartborrar: TFDMemTable;
    memartborrarcodart: TStringField;
    memartborrarcant: TFloatField;
    fecha_valida: TDateTimePicker;
    procedure FormShow(Sender: TObject);
    procedure CancelarClick(Sender: TObject);
    procedure CodProvExit(Sender: TObject);
    procedure ProvExit(Sender: TObject);
    procedure optDescuentoTotalClick(Sender: TObject);
    procedure optPesosTotalClick(Sender: TObject);
    procedure optPesosClick(Sender: TObject);
    procedure optPorcentajeClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure SGIngredientesSelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure SGIngredientesKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure SGIngredientesKeyPress(Sender: TObject; var Key: Char);
    procedure BEliminaClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure txtDescuentoTotalKeyPress(Sender: TObject; var Key: Char);
    procedure txtPesosTotalKeyPress(Sender: TObject; var Key: Char);
    procedure txtDescuentoTotalExit(Sender: TObject);
    procedure txtPesosTotalExit(Sender: TObject);
    procedure optNingunoClick(Sender: TObject);
    procedure txtRecargoExit(Sender: TObject);
    procedure optNadaClick(Sender: TObject);
    procedure AceptarClick(Sender: TObject);
    procedure SGIngredientesGetEditMask(Sender: TObject; ACol, ARow: Integer;
      var Value: string);
    procedure FacturaKeyPress(Sender: TObject; var Key: Char);
    procedure CodProvKeyPress(Sender: TObject; var Key: Char);
    Function EsNuevo(id: string): Boolean;
    Function FnCantidadAnterior(id: integer; invxcompra: real): real;
    procedure ImprimirClick(Sender: TObject);
    procedure FacturaExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    tipo: string;
    function SeModificoDetalle(codigo, cantidad: string): Boolean;
  end;

var

  FrmDetFacturaExenta: TFrmDetFacturaExenta;
  vTotal: real;
  RowAnt: integer;
  FilPinta, ColPinta: integer;
  MANDA_A_ELIMINAR,ErrorFila: Boolean;
  DETMOVART: array [0 .. 500] of ParaInsertarDetMovArt;
  A_ELIMINAR: array [0 .. 500] of NuevoEstiloEliminaLinea;
  STOCKBODEGA: array [0 .. 500] of ParaUpdatearStockBodega;
  Cpp2, CostoPP, En_stock, NuevoCPP, StockRecalculado: real;

//Procedure ActTotales;
procedure SetProveedor;
procedure CalcTotales;

implementation

uses UFrmMProv, DmBD, UFrmMArticulos, Main, UFrmFacturaExenta, UFrmRptFacturaExenta, shared;

{$R *.dfm}

procedure SetProveedor;
var
  RutAux: String;
  vRut, dvRut: array [0 .. 9] of Char;
begin
  with FrmDetFacturaExenta do
  begin
    CodProv.Text := Qprov.FieldByName('id_proveedor').AsString;
    Prov.Text := Qprov.FieldByName('nombre').AsString;
    Rut.Text := Qprov.FieldByName('Rut').AsString;
    Rut.Enabled := True;
    Dv.Text := Qprov.FieldByName('dv').AsString;
  end;
end;


procedure CalcTotales;
var
  I:integer;
  SumaSubT,SumaDescto,SumaRecargo:real;
begin
  SumaSubT:=0;
  SumaDescto:=0;
  SumaRecargo:=0;
  with FrmDetFacturaExenta.SgIngredientes do begin
     for i := 1 to RowCount - 1 do begin
        if Cells[0, i] <> '' then begin
            if Cells[5, i] <> '' then
              SumaSubT:= SumaSubT+StrToFloatdef(Cells[5, i], 0);

            if Cells[7, i] <> '' then
              SumaDescto:= SumaDescto+StrToFloatdef(Cells[7, i], 0);

            if Cells[8, i] <> '' then
              SumaRecargo:= SumaRecargo+StrToFloatdef(Cells[8, i], 0);

        end;
     end;
  end;

  with FrmDetFacturaExenta do begin
        LblSubTotal.Caption := Format('%12.2m', [SumaSubT]);
        LblDesctos.Caption := Format('%12.2m', [SumaDescto]);
        LblRecargo.Caption := Format('%12.2m', [SumaRecargo]);
        LblTotal.Caption := Format('%12.2m', [SumaSubT-SumaDescto+SumaRecargo]);
  end;

end;

Function TFrmDetFacturaExenta.FnCantidadAnterior(id: integer; invxcompra: real): real;
var
  I: integer;
  CantAnt: real;
begin
  CantAnt := 0;
  For I := 1 to sgc.RowCount - 1 do
    if IntToStr(id) = Trim(sgc.Rows[I].strings[0]) then
    begin
      CantAnt := StrToFloatdef(sgc.Rows[I].strings[2], 0) * invxcompra;
    end;

  result := CantAnt;

end;

function TFrmDetFacturaExenta.SeModificoDetalle(codigo, cantidad: string): Boolean;
var
  j: integer;
begin
  result := False;
  for j := 1 to Grilla.RowCount - 1 do
    if Grilla.Rows[j].strings[0] = codigo then
      if Grilla.Rows[j].strings[2] <> cantidad then  begin
          result := True;
          break;
      end;
end;

Function TFrmDetFacturaExenta.EsNuevo(id: string): Boolean;
Var
  I, encontre: integer;
begin
  encontre := 0;
  For I := 1 to Grilla.RowCount - 1 do
    if Trim(id) = Trim(Grilla.Rows[I].strings[0]) then
      encontre := 1;

  if encontre = 1 then
    result := False
  else
    result := True;

end;

procedure TFrmDetFacturaExenta.txtRecargoExit(Sender: TObject);
var
  recargo: real;
  suma: real;
  conver: real;
  divi: real;
  aux: real;
  I: integer;
begin
  if txtRecargo.Text = '' then
    txtRecargo.Text := '0';


  if optPorcentaje.Checked = True then begin
      if strtoint(txtRecargo.Text) > 100 then begin
          showmessage(' El recargo no puede ser superior a 100 %');
          txtRecargo.Text := '0';
          exit;
      end;
  end;

  if txtRecargo.Text <> '' then
    for I := 1 to SgIngredientes.RowCount - 1 do
      if (SgIngredientes.Cells[2, I] <> '') and (SgIngredientes.Cells[3, I] <> '') then
          suma := suma + (StrToFloatdef(SgIngredientes.Cells[2, I], 0)*StrToFloatdef(SgIngredientes.Cells[3, I], 0));

  if (optPorcentaje.Checked = True) and (txtRecargo.Text <> '') then
     conver := (StrToFloatdef(txtRecargo.Text, 0) / 100) * suma
  else
     if (optPesos.Checked = True) and (txtRecargo.Text <> '') then
       conver := StrToFloatdef(txtRecargo.Text, 0)
     else
        if SgIngredientes.Cells[8, SgIngredientes.Row] <> '' then
          conver := StrToFloatdef(SgIngredientes.Cells[8, SgIngredientes.Row], 0);

  // DIVIDIR RECARGO / TOTAL
  if (txtRecargo.Text <> '') and (suma <> 0) then
    divi := conver / suma;

  if (SgIngredientes.Cells[8, SgIngredientes.Row] = '') and (txtRecargo.Text = '') then // dejar en cero si no escribió nada
    SgIngredientes.Cells[8, SgIngredientes.Row] := '0.00';

  // CARGAR RECARGO EN LA GRILLA
  if txtRecargo.Text <> '' then
    for I := 1 to SgIngredientes.RowCount - 1 do
      if (SgIngredientes.Cells[2, I] <> '') and (SgIngredientes.Cells[3, I] <> '') then
        SgIngredientes.Cells[8, I]:=Format('%12.2f', [(StrToFloatdef(SgIngredientes.Cells[2, I],0) * StrToFloatdef(SgIngredientes.Cells[3, I], 0)) * (divi)]);


  {Subtotal}
  for I := 1 to SgIngredientes.RowCount - 1 do
    if (SgIngredientes.Cells[5, I] <> '') and (SgIngredientes.Cells[7, I] <> '') then begin
        SgIngredientes.Cells[9, I] :=Format('%12.2f', [StrToFloatdef(SgIngredientes.Cells[5, I],0)
                                                       -StrToFloatdef(SgIngredientes.Cells[7, I],0)
                                                       +StrToFloatdef(SgIngredientes.Cells[8, I], 0)]);
    end;

  CalcTotales;
end;


procedure TFrmDetFacturaExenta.AceptarClick(Sender: TObject);
var

  i, j, code, Id_MovEdicion, IdMovFactura, fila, id_turno, id_mov, bodega_origen, bodega_destino, movimiento,
  id_centro_ingreso, TipoAnio, id_articulo, IdArtModificado, AnioInt : integer;

  s, IdArticulo, FechaVcmto, id_bodega, ID_FacturaTxt, FechaVcmtoValida, anio, mes, dia, IdOperador, IdCentroIngreso,
  vBDestino, DesctoPorcent, DesctoMonto, RecargoPorcent, RecargoMonto, bod_origen, bod_destino, IdComision,
  FechaStr : string;

  Precio, Cant, Descto, Recargo, PorceDescto, TotalFactura, TotalDescto, TotalRecargo, TotalFinalFact, EnStock, SaldoArt,
  CostoArt, CostoArtant, STockArtAnt, PUnitCompra, TSaldoartAnt, TSaldoart, cantunid, costoactual, cpp_anterior, precio_unit,
  cantidad_eliminada, Saldo_en_bodega, total_dma, stock_ant, cant_articulo, invxcompra, NuevaCantidad, cantanterior,
  En_Sotck : real;

  Editada,InserteEliminacion : Boolean;

  FechaFactura : TDateTime;

begin

   Aceptar.Enabled := False;

   if Factura.Text <= '' then begin

      showmessage('N° Factura no válido');
      Factura.SetFocus;
      Aceptar.Enabled := True;
      exit;

   end
   else begin

      val(Factura.Text, j, code);

      if code <> 0 then begin

         showmessage('N° Factura no válido');
         Factura.SetFocus;
         Aceptar.Enabled := True;
         exit;

      end

   end;

   if Rut.Text <= '' then begin

      showmessage('Rut no válido');
      Rut.SetFocus;
      Aceptar.Enabled := True;
      exit;

   end
   else begin

      val(Rut.Text, j, code);

      if code <> 0 then begin

         showmessage('Rut no válido');
         Rut.SetFocus;
         Aceptar.Enabled := True;
         exit;

      end;

      if Dv.Text <= '' then begin

         showmessage('Falta dígito verificador');
         Dv.SetFocus;
         Aceptar.Enabled := True;
         exit;

      end;

   end;

   if optDescuentoTotal.Checked then

   if txtDescuentoTotal.Text = '' then begin

      ShowMessage('Debe ingresar el número de porcentaje que aplicara al descuento.');
      Aceptar.Enabled := True;
      Exit;

   end;

   if optPesosTotal.Checked then

   if txtPesosTotal.Text = '' then begin

      ShowMessage('Debe ingresar el monto del porcentaje que aplicara al descuento.');
      Aceptar.Enabled := True;
      Exit;

   end;


   if   txtDescuentoTotal.Text <> ''
   then txtDescuentoTotal.OnExit(SENDER);

   if   txtPesosTotal.Text <> ''
   then txtPesosTotal.OnExit(SENDER);

   if   txtRecargo.Text <> ''
   then txtRecargo.OnExit(SENDER);

   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';
   FormatSettings.DateSeparator   := '-';

   LblSubTotal.Caption := StringReplace(LblSubTotal.Caption, ',', '', [rfReplaceAll]);
   LblSubTotal.Caption := StringReplace(LblSubTotal.Caption, '$', '', [rfReplaceAll]);
   LblSubTotal.Caption := Trim(LblSubTotal.Caption);

   LblDesctos.Caption := StringReplace(LblDesctos.Caption, ',', '', [rfReplaceAll]);
   LblDesctos.Caption := StringReplace(LblDesctos.Caption, '$', '', [rfReplaceAll]);
   LblDesctos.Caption := Trim(LblDesctos.Caption);

   LblRecargo.Caption := StringReplace(LblRecargo.Caption, ',', '', [rfReplaceAll]);
   LblRecargo.Caption := StringReplace(LblRecargo.Caption, '$', '', [rfReplaceAll]);
   LblRecargo.Caption := Trim(LblRecargo.Caption);

   TotalFactura:=StrToFloat(LblSubTotal.Caption);
   TotalDescto:=StrToFloat(LblDesctos.Caption);
   TotalRecargo:=StrToFloat(LblRecargo.Caption);

   TotalFinalFact:=TotalFactura-TotalDescto+TotalRecargo;


	VALOR_RESPUESTA := MessageDlg('EL TOTAL DEL DOCUMENTO ES $ ' + FloatToStr(TotalFinalFact) + #13 + #13 
										 + '¿ESTÁ CORRECTO?', mtCustom, [mbYes, mbNo], 0);

   if (VALOR_RESPUESTA <> 1) and (VALOR_RESPUESTA <> 6) then begin

      Aceptar.Enabled := True;
      Exit;

   end;

   for I := 1 to SgIngredientes.RowCount - 1 do begin

      if (SgIngredientes.Cells[0, I] <> '') and (SgIngredientes.Cells[1, I] <> '') then begin

         FormatSettings.ShortDateFormat := 'yyyy-mm-dd';
         FormatSettings.DateSeparator   := '-';

         if (SgIngredientes.Rows[I].strings[10] <> '') and (Trim(StringReplace(SgIngredientes.Rows[I].strings[10], '-', '', [rfReplaceAll])) <> '') then begin

            FechaStr := SgIngredientes.Rows[I].strings[10];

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

            SgIngredientes.Rows[I].strings[10] := Fechabd(fecha_valida.date);

         end

      end;

   end;

   if   not ModuloBD.bd_sqlserver.InTransaction
   then ModuloBD.bd_sqlserver.BeginTrans;

   try

      id_turno := FnSelectTurno;

      if   GetIP(Host, IP, Err)
      then IP := IP
      else IP := '';

      s := 'select id_operador from operador where upper(login)='''+UpperCase(mainform.login)+'''';

      if   not(PQueryADO(ModuloBD.qSS, s, 'o', ''))
      then Exit;

      IdOperador := ModuloBD.qSS.FieldByName('id_operador').AsString;

      if tipo = 'Nueva' then begin

         s := 'INSERT INTO operador_transaccion (ID_OPERADOR,LOGIN,ID_TIPO_REGISTRO,N_REGISTRO,'
             +'FECHA,OBSERVACION,HORA,turno,NUMERO_IP) VALUES ('
             +IdOperador+','
             +''''+mainform.login+''','
             +'1,'
             +''''+Factura.Text+''','
             +''''+Fechabd(date)+''','
             +'''INGRESO FACTURA EXENTA Nº '+Factura.Text+', Prov: '+CodProv.Text+''','
             +''''+TimeToStr(time)+''','
             +IntToStr(id_turno)+','
             +''''+IP+''')';

         if   not(PQueryADO(ModuloBD.qSS, s, 'e', ''))
         then Exit;

         if optDescuentoTotal.Checked then begin

            DesctoPorcent:=TxtDescuentoTotal.Text;
            DesctoMonto:='0';

         end
         else
         if optPesosTotal.Checked then begin

            DesctoPorcent:='0';
            DesctoMonto:=TxtPesosTotal.Text;

         end
         else begin

            DesctoPorcent:='0';
            DesctoMonto:='0';

         end;

         if optPesos.Checked then begin

            RecargoPorcent:='0';
            RecargoMonto:=TxtRecargo.Text;

         end
         else
         if optPorcentaje.Checked then begin

            RecargoPorcent:=TxtRecargo.Text;
            RecargoMonto:='0';

         end
         else begin

            RecargoPorcent:='0';
            RecargoMonto:='0';

         end;

         s := 'insert into factura (nfactura,id_proveedor,fecha,fecha_sistema,total,observacion,observacionusuario,id_mov,imp1,imp2,'
             +'desc_porcent,desc_monto,recargo_porcent,recargo_monto,fecha_vencimiento,id_clasificacioncompra,subida_cloud,exenta) '
             +' values ('
             +''''+Factura.Text+''','
             +CodProv.Text+','
             +''''+Fechabd(Fecha.date)+''','
             +''''+Fechabd(date)+''','
             +n2bd(TotalFactura)+','
             +'''SIN GUIA'','
             +''''+Txt_Observacion.Text+''','
             +'0,'
             +'0,'
             +'0,'
             +DesctoPorcent+','
             +DesctoMonto+','
             +RecargoPorcent+','
             +RecargoMonto+','
             +''''+Fechabd(Fecha_Vcmto.Date)+''','
             +IntToStr(cbx_clasificacion.KeyValue)+','
             +'0,1)';

         if   not(PQueryADO(ModuloBD.qSS1,s,'e',''))
         then Exit;

         s := 'SELECT SCOPE_IDENTITY() AS ultimo';

         if   not(PQueryADO(ModuloBD.qSS, s, 'o', 'Obteniendo ultimo ID_FACTURA'))
         then Exit;

         ID_FacturaTxt := ModuloBD.qSS.FieldByName('ultimo').AsString;

         Txt_id_facturaImprimir.Text := ID_FacturaTxt;

         Imprimir.Enabled := True;

         for i := 1 to SgIngredientes.RowCount-1 do

         if SgIngredientes.Rows[i].Strings[0] <> '' then begin

            IdArticulo  := SgIngredientes.Rows[i].Strings[0];
            Precio      := StrToFloat(SgIngredientes.Rows[i].Strings[3]);
            Cant        := StrToFloat(SgIngredientes.Rows[i].Strings[2]);
            PorceDescto := StrToFloat(SgIngredientes.Rows[i].Strings[6]);
            Descto      := StrToFloat(SgIngredientes.Rows[i].Strings[7]);
            Recargo     := StrToFloat(SgIngredientes.Rows[i].Strings[8]);

            val(Copy(SgIngredientes.Rows[I].strings[10], 1, 4), TipoAnio, code);

            if   code <> 0
            then FechaVcmto := trim(Copy(SgIngredientes.Rows[I].strings[10], 7, 4)) + '-' +
                               trim(Copy(SgIngredientes.Rows[I].strings[10], 4, 2)) + '-' +
                               trim(Copy(SgIngredientes.Rows[I].strings[10], 1, 2))
            else FechaVcmto := SgIngredientes.Rows[I].strings[10];

            if  (Trim(FechaVcmto) = '') or (trim(FechaVcmto) = '- -')
            or  (trim(FechaVcmto) = '--') then begin

               s := 'insert into detalle_factura (Id_factura,SUBIDA_CLOUD,id_articulo,cantidad,precio,Imp1,Imp2,'
                   +'DESC_MONTO,fleteunit,desc_porc,RECARGO_MONTO) '
                   +'values ('
                   +ID_FacturaTxt+','
                   +'0,'
                   +IdArticulo+','
                   +FloatToStr(Cant)+','
                   +n2bd(Precio)+','
                   +'0,'
                   +'0,'
                   +n2bd(Descto)+','
                   +'0,'
                   +n2bd(PorceDescto)+','
                   +n2bd(Recargo)+')';

            end
            else begin

               s := 'insert into detalle_factura (Id_factura,SUBIDA_CLOUD,id_articulo,cantidad,precio,Imp1,Imp2,'
                   +'DESC_MONTO,fleteunit,desc_porc,RECARGO_MONTO,fecha_vencimiento) '
                   +'values ('
                   +ID_FacturaTxt+','
                   +'0,'
                   +IdArticulo+','
                   +FloatToStr(Cant)+','
                   +n2bd(Precio)+','
                   +'0,'
                   +'0,'
                   +n2bd(Descto)+','
                   +'0,'
                   +n2bd(PorceDescto)+','
                   +n2bd(Recargo)+','
                   +QuotedStr(FechaVcmto)+')';

            end;

            if   not(PQueryADO(ModuloBD.qSS2,s,'e',''))
            then Exit;

         end;

         FormatSettings.ShortDateFormat := 'yyyy-mm-dd';
         FormatSettings.DateSeparator   := '-';

         s := 'insert into movart (tipo, fecha, descripcion, id_comision, centralizado) values ('
             +'97,'
             +''''+DateToStr(Fecha.date)+''','
             +'''Factura Nº '+Factura.Text+' Proveedor Nº '+CodProv.Text+''','
             +''''+ID_COMISION_CENTRALIZADO+''','
             +'1)';

         if   not(PQueryADO(ModuloBD.qSS2, s, 'e', ''))
         then Exit;

         s := 'SELECT SCOPE_IDENTITY() AS ultimo';

         if   not(PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt'))
         then Exit;

         id_mov := ModuloBD.qSS.FieldByName('ultimo').AsInteger;

         s := 'update factura set id_mov=' + IntToStr(id_mov) + ' where id_factura='+ID_FacturaTxt;

         if   not(PQueryADO(ModuloBD.qSS, s, 'e', ''))
         then Exit;

         for i := 1 to SgIngredientes.RowCount-1 do

         if SgIngredientes.Rows[i].Strings[0] <> '' then begin

            IdArticulo := SgIngredientes.Rows[i].Strings[0];

            s := 'select a.ID_BODEGA,c.invxcompra,c.recetaxinv '
                +'from articulo a inner join conversion_unid c on a.ID_ARTICULO=c.ID_articulo '
                +'where a.id_articulo='+IdArticulo;

            if   not(PQueryADO(ModuloBD.qSS, s, 'o', ''))
            then Exit;

            Id_Bodega := ModuloBD.qSS.FieldByName('id_bodega').AsString;
            Cant      := StrToFloat(SgIngredientes.Rows[i].Strings[2])*ModuloBD.qSS.FieldByName('invxcompra').AsFloat;

            s := 'select nombre from bodega where id_bodega='+Id_Bodega;

            if   not(PQueryADO(ModuloBD.qSS, s, 'o', ''))
            then Exit;

            vBDestino := ModuloBD.qSS.FieldByName('nombre').AsString;

            s := 'select id_centroIngreso from cingreso_bodega where id_articulo='+IdArticulo
                +' and id_bodega='+id_bodega;

            if   not(PQueryADO(ModuloBD.qSS, s, 'o', ''))
            then Exit;

            IdCentroIngreso:=ModuloBD.qSS.FieldByName('id_centroIngreso').AsString;

            SaldoArt     := FnSaldoArtBod(StrToInt(IdArticulo), StrToInt(id_bodega))+Cant;
            STockArtAnt  := FnSaldoArtBod(StrToInt(IdArticulo), StrToInt(id_bodega));
            CostoArtant  := FnCostoActualArt(StrToInt(IdArticulo));
            CostoArt     := CostoArtAnt;
            TSaldoartAnt := FnSaldoArt(StrToInt(IdArticulo));
            EnStock      := TSaldoartAnt + Cant;

            if   TSaldoartAnt < 0
            then TSaldoartAnt := 0;

            TSaldoart   := TSaldoartAnt + Cant;
            PUnitCompra := StrToFloatdef(SgIngredientes.Rows[I].strings[5], 0)
                           -StrToFloatdef(SgIngredientes.Rows[I].strings[7], 0)
                           +StrToFloatdef(SgIngredientes.Rows[I].strings[8], 0);
            PUnitCompra := PUnitCompra /  StrToFloatdef(SgIngredientes.Rows[I].strings[2], 0);

            s := 'select id_receta,cantidad,costo from receta_ingrediente where id_articulo='+IdArticulo;
            PQueryADO(ModuloBD.qSS4, s, 'o', '');

            while not ModuloBD.qSS4.Eof do begin

               s := 'select RECETAXINV from conversion_unid where id_articulo='+IdArticulo;
               PQueryADO(ModuloBD.qSS2, s, 'o', '');

               cantunid    := ModuloBD.qSS4.FieldByName('cantidad').AsFloat / ModuloBD.qSS2.FieldByName('RECETAXINV').AsFloat;
               costoactual := CostoArt * cantunid;

               ModuloBD.QryExecute.Close;
               ModuloBD.QryExecute.sql.Text := 'update receta_ingrediente set costo='+n2bd(costoactual)
                                              +' where id_articulo='+IdArticulo
                                              +' and id_receta='+IntToStr(ModuloBD.qSS4.FieldByName('id_receta').AsInteger);
               ModuloBD.QryExecute.ExecSQL;

               s := 'select sum(costo) as elcostoporcion from receta_ingrediente where id_receta='+IntToStr(ModuloBD.qSS4.FieldByName('id_receta').AsInteger);
               PQueryADO(ModuloBD.qSS2, s, 'o', '');

               ModuloBD.QryExecute.Close;
               ModuloBD.QryExecute.sql.Text := 'update receta set costoporcion='+n2bd(ModuloBD.qSS2.FieldByName('elcostoporcion').AsFloat)
                                              +' where id_receta='+IntToStr(ModuloBD.qSS4.FieldByName('id_receta').AsInteger);
               ModuloBD.QryExecute.ExecSQL;

               ModuloBD.qSS4.Next;

            end;

            s := 'insert into detMovArt (id_mov,id_tipo,nmov,id_articulo,PrecioUnit,cant,enstock,id_bodOrigen,'
                +'id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,CostoUnit,StockAnt,id_bodega,'
                +'id_centroingreso,borigen,bdestino,id_comision,centralizado)'
                +' values ('
                +IntToStr(id_mov)+','
                +'97,' {Factura exenta}
                +Factura.Text+','
                +IdArticulo+','
                +n2bd(PUnitCompra)+','
                +n2bd(Cant)+','
                +n2bd(EnStock)+','
                +'0,'
                +id_bodega+','
                +'1,'
                +Format('%12.2f', [SaldoArt])+','
                +n2bd(cant)+','
                +'0,'
                +Format('%12.2f', [SaldoArt * (CostoArt)])+','
                +Format('%12.2f', [CostoArtant])+','
                +Format('%12.2f', [CostoArt])+','
                +Format('%12.2f', [STockArtAnt])+','
                +id_bodega+','
                +IdCentroIngreso+','
                +'''[F] '+Prov.Text+''','
                +''''+vBDestino+''','
                +''''+ID_COMISION_CENTRALIZADO+''','
                +'1)';

            if   not(PQueryADO(ModuloBD.QryExecute, s, 'e', ''))
            then Exit;

            s := 'update stock_bodega set subida_cloud=0, cantidad=cantidad + '+FloatToStr(Cant)
                +' where id_articulo='+IdArticulo+' and id_bodega='+id_bodega;

            if   not(PQueryADO(ModuloBD.QryExecute, s, 'e', ''))
            then Exit;

            s := 'UPDATE ARTICULO SET ultprecio='+FloatToStr(StrToFloatdef(SgIngredientes.Rows[i].Strings[3],0))
                +', precio='+Format('%12.2f', [CostoArt])
                +', subida_cloud=0 WHERE id_articulo='+IdArticulo;

            if   not(PQueryADO(ModuloBD.QryExecute, s, 'e', ''))
            then Exit;

         end;

         if ID_FacturaTxt <> '' then begin

           s := 'update factura set id_comision='''+ID_COMISION_CENTRALIZADO+''', centralizado=1 where id_factura='+ID_FacturaTxt;

           if   not(PQueryADO(ModuloBD.qSS1, s, 'e', ''))
           then Exit;

           s := 'update detalle_factura set id_comision='''+ID_COMISION_CENTRALIZADO+''', centralizado=1 where id_factura='+ID_FacturaTxt;

           if   not(PQueryADO(ModuloBD.qSS1, s, 'e', ''))
           then Exit;

         end;

         if   ModuloBD.bd_sqlserver.InTransaction
         then ModuloBD.bd_sqlserver.CommitTrans;

         Imprimir.Click;

      end
      else begin

         Editada:=False;

         for i := 1 to SgIngredientes.RowCount-1 do

         if Trim(SgIngredientes.Cells[0, i]) <> '' then begin

            if   Trim(SgIngredientes.Cells[0, i]) <> Trim(SGC.Cells[0,i])
            then Editada:=True;

            if   Trim(SgIngredientes.Cells[1, i]) <> Trim(SGC.Cells[1,i])
            then Editada:=True;

            if   Trim(SgIngredientes.Cells[2, i]) <> Trim(SGC.Cells[2,i])
            then Editada:=True;

            if   Trim(SgIngredientes.Cells[3, i]) <> Trim(SGC.Cells[3,i])
            then Editada:=True;

            if   Trim(SgIngredientes.Cells[4, i]) <> Trim(SGC.Cells[4,i])
            then Editada:=True;

            if   Trim(SgIngredientes.Cells[5, i]) <> Trim(SGC.Cells[5,i])
            then Editada:=True;

            if   Trim(SgIngredientes.Cells[6, i]) <> Trim(SGC.Cells[6,i])
            then Editada:=True;

            if   Trim(SgIngredientes.Cells[7, i]) <> Trim(SGC.Cells[7,i])
            then Editada:=True;

            if   Trim(SgIngredientes.Cells[8, i]) <> Trim(SGC.Cells[8,i])
            then Editada:=True;

            if   Trim(SgIngredientes.Cells[9, i]) <> Trim(SGC.Cells[9,i])
            then Editada:=True;

            if   Trim(SgIngredientes.Cells[10, i]) <> Trim(SGC.Cells[10,i])
            then Editada:=True;

         end;

         if (Editada) or (flag.Caption<>'-1') then begin

            FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

            s := 'insert into movart (tipo,fecha,descripcion,id_comision,centralizado) values ('
                +'98,' //Factura exenta modificada
                +'''' + DateToStr(Fecha.date) + ''','
                +'''Edita Factura Nº ' + Factura.Text + ' Proveedor Nº ' + CodProv.Text + ''','
                +''''+ID_COMISION_CENTRALIZADO+''','
                +'1)';

            if   not(PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt'))
            then Exit;

            s := 'SELECT SCOPE_IDENTITY() AS ultimo';

            if   not(PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt'))
            then Exit;

            Id_MovEdicion      := ModuloBD.qSS.FieldByName('ultimo').AsInteger;
            InserteEliminacion := False;

            for i := 1 to SgIngredientes.RowCount-1 do

            if Trim(SgIngredientes.Cells[0, i]) <> '' then begin

               IdMovFactura := strtoint(eId_mov.Text);

               if (flag.Caption <> '-1') and Not(InserteEliminacion) then begin

                  for fila := 0 to strtoint(flag.Caption) - 1 do

                  if A_ELIMINAR[fila].id_articulo <> 0 then

                  if VerificaNotaAjuste(A_ELIMINAR[fila].id_articulo, IdMovFactura) then begin

                     s := 'update DetMovArt set borigen=concat(''[E]-'',borigen)'
                         +'where id_mov = ' + IntToStr(IdMovFactura)
                         +' and id_articulo = '+IntToStr(A_ELIMINAR[fila].id_articulo);
                     PQueryADO(ModuloBD.qSS_Q2, s, 'e', 'Linea en detmovart [E]');

                  end
                  else begin

                     // buscamos la linea a eliminar en DetMovArt
                     s := 'select preciounit,costounitant,cant,id_bodorigen,id_boddestino,id_centroingreso,'
                         +'borigen,bdestino,id_bodega,costounit,cant,enstock,saldo,stockant from detmovart '
                         +'where id_articulo = '+IntToStr(A_ELIMINAR[fila].id_articulo)
                         +' and id_mov = '+IntToStr(IdMovFactura);

                     if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'o',''))
                     then Exit;

                     precio_unit        := ModuloBD.qSS_Q2.FieldByName('preciounit').AsFloat;
                     cpp_anterior       := ModuloBD.qSS_Q2.FieldByName('costounitant').AsFloat;
                     cantidad_eliminada := ModuloBD.qSS_Q2.FieldByName('cant').AsFloat;
                     bodega_origen      := ModuloBD.qSS_Q2.FieldByName('id_bodorigen').AsInteger;
                     bodega_destino     := ModuloBD.qSS_Q2.FieldByName('id_boddestino').AsInteger;
                     id_centro_ingreso  := ModuloBD.qSS_Q2.FieldByName('id_centroingreso').AsInteger;
                     bod_origen         := ModuloBD.qSS_Q2.FieldByName('borigen').AsString;
                     bod_destino        := ModuloBD.qSS_Q2.FieldByName('bdestino').AsString;
                     id_bodega          := ModuloBD.qSS_Q2.FieldByName('id_bodega').AsString;

                     CostoPP  := ModuloBD.qSS_Q2.FieldByName('costounit').AsFloat;
                     CostoArt := ModuloBD.qSS_Q2.FieldByName('costounit').AsFloat;
                     En_stock := StockOculto(A_ELIMINAR[fila].id_articulo); // STOCK OCULTO

                     if   En_Stock = 0
                     then En_stock := ModuloBD.qSS_Q2.FieldByName('enstock').AsFloat - ModuloBD.qSS_Q2.FieldByName('Cant').AsFloat;

                     movimiento := -1;

                     Saldo_en_bodega := FnSaldoArtBod(A_ELIMINAR[fila].id_articulo,strtoint(id_bodega)) - cantidad_eliminada;

                     total_dma := cantidad_eliminada * CostoPP;

                     CostoArt := CostoPP;

                     CostoArtant := CostoArt;

                     stock_ant := Saldo_en_bodega;

                     // insercion en la demovart
                     s := 'insert into detMovArt (id_mov,id_tipo,nmov,id_articulo,PrecioUnit,cant,'
                        + 'enstock,id_bodOrigen,id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,'
                        + 'CostoUnit,StockAnt,id_bodega,id_centroingreso,borigen,bdestino,id_comision,'
                        + 'centralizado) '
                        + ' values ('
                        + IntToStr(Id_MovEdicion) + ','
                        + IntToStr(98) + ','
                        + Factura.Text + ','
                        + IntToStr(A_ELIMINAR[fila].id_articulo) + ','
                        + n2bd(precio_unit) + ','
                        + n2bd(cantidad_eliminada) + ','
                        + n2bd(En_stock) + ',' // enstock
                        + IntToStr(bodega_origen) + ','
                        + IntToStr(bodega_destino) + ','
                        + IntToStr(movimiento) + ','
                        + FloatToStr(Saldo_en_bodega) + ','
                        + '0,'
                        + n2bd(cantidad_eliminada) + ','
                        + Format('%12.2f', [total_dma]) + ',' // total
                        + Format('%12.2f', [cpp_anterior]) + ','
                        + Format('%12.2f', [CostoArt]) + ','
                        + Format('%12.2f', [stock_ant]) + ',' // StockAnt
                        + id_bodega + ','
                        + IntToStr(id_centro_ingreso) +',''[R]-Elim.Art #Fact: '
                        + Factura.Text + ''','''
                        + bod_destino + ''','
                        + ''''+ID_COMISION_CENTRALIZADO+''','
                        + '1)';

                     if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'e', ''))
                     then Exit;

                     // Actualizo el precio
                     s := 'update articulo set precio=' + Format('%12.2f', [CostoArt]) + ', subida_cloud=0 '
                         +' where id_articulo=' + IntToStr(A_ELIMINAR[fila].id_articulo);

                     if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'e', 'Actualiza valor del articulo'))
                     then Exit;

                     // Actualizar la bodega de compra
                     s := 'update stock_bodega set subida_cloud=0, cantidad=cantidad - '+ n2bd(cantidad_eliminada)
                        + ' where id_articulo = ' + IntToStr(A_ELIMINAR[fila].id_articulo)
                        + ' and id_bodega = ' + id_bodega;

                     if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'e', ''))
                     then Exit;

                     // Actualizo CPP_RECALCULADO y STOCK_TOTAL_OCULTO
                     s := 'update detmovart set cpp_recalculado = ' + Format('%12.2f', [CostoArt]) + ','
                         +' stock_total_oculto = ' + Format('%12.2f', [En_stock])
                         +' where id_mov = ' + IntToStr(Id_MovEdicion) + ' and id_articulo = '
                         +IntToStr(A_ELIMINAR[fila].id_articulo);

                     if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'e', ''))
                     then Exit;

                  end;

                  InserteEliminacion := True;

               end;

               if VerificaNotaAjuste(strtoint(SgIngredientes.Rows[I].strings[0]), IdMovFactura) then begin

                  s := 'update DetMovArt set borigen=concat(''[E]-'',borigen)'
                      +' where id_mov = ' + IntToStr(IdMovFactura)
                      +' and id_articulo = ' + SgIngredientes.Rows[I].strings[0];
                  PQueryADO(ModuloBD.qSS_Q2, s, 'e', 'Linea en detmovart [E]');

               end
               else
               if EsNuevo(SgIngredientes.Rows[I].strings[0]) then begin

                  IdArticulo := SgIngredientes.Rows[I].strings[0];

                  s := 'select a.ID_BODEGA,c.invxcompra,c.recetaxinv '
                      +'from articulo a inner join conversion_unid c on a.ID_ARTICULO=c.ID_articulo '
                      +'where a.id_articulo='+IdArticulo;

                  if   not(PQueryADO(ModuloBD.qSS, s, 'o', ''))
                  then Exit;

                  Id_Bodega  := ModuloBD.qSS.FieldByName('id_bodega').AsString;
                  invxcompra := ModuloBD.qSS.FieldByName('invxcompra').AsFloat;

                  s := 'select nombre from bodega where id_bodega='+Id_Bodega;

                  if   not(PQueryADO(ModuloBD.qSS, s, 'o', ''))
                  then Exit;

                  vBDestino := ModuloBD.qSS.FieldByName('nombre').AsString;

                  s := 'select id_centroIngreso from cingreso_bodega where id_articulo='+IdArticulo
                      +' and id_bodega='+id_bodega;

                  if   not(PQueryADO(ModuloBD.qSS, s, 'o', ''))
                  then Exit;

                  IdCentroIngreso := ModuloBD.qSS.FieldByName('id_centroIngreso').AsString;

                  id_articulo   := strtoint(SgIngredientes.Rows[I].strings[0]);
                  cant_articulo := StrToFloatdef(SgIngredientes.Rows[I].strings[2], 0) * invxcompra;
                  SaldoArt      := FnSaldoArtBod(id_articulo, strtoint(id_bodega)) + cant_articulo;
                  STockArtAnt   := FnSaldoArtBod(id_articulo, strtoint(id_bodega));
                  CostoArtant   := FnCostoActualArt(id_articulo);
                  CostoArt      := CostoArtAnt;
                  TSaldoartAnt  := FnSaldoArt(id_articulo);
                  EnStock       := TSaldoartAnt + cant_articulo;

                  if   TSaldoartAnt < 0
                  then TSaldoartAnt := 0;

                  TSaldoart := TSaldoartAnt + cant_articulo;

                  PUnitCompra := StrToFloatdef(SgIngredientes.Rows[I].strings[5], 0)
                                 -StrToFloatdef(SgIngredientes.Rows[I].strings[7], 0)
                                 +StrToFloatdef(SgIngredientes.Rows[I].strings[8], 0);
                  PUnitCompra := PUnitCompra /  StrToFloatdef(SgIngredientes.Rows[I].strings[2], 0);

                  s := 'insert into detMovArt (id_mov, id_tipo,nmov,id_articulo,PrecioUnit,cant,'
                     + 'enstock,id_bodOrigen,id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,'
                     + 'CostoUnit,StockAnt,id_bodega,id_centroingreso,borigen,bdestino,id_comision,'
                     + 'centralizado) values ('
                     + IntToStr(Id_MovEdicion) + ','
                     + IntToStr(98) + ','
                     + Factura.Text + ','
                     + IntToStr(id_articulo) + ','
                     + n2bd(PUnitCompra) + ','
                     + n2bd(cant_articulo) + ','
                     + n2bd(enstock) + ','
                     + '0,' + id_bodega + ','
                     + '1,' + Format('%12.2f', [SaldoArt]) + ','
                     + n2bd(cant_articulo) + ',' + '0,'
                     + Format('%12.2f', [SaldoArt * CostoArt]) + ','
                     + Format('%12.2f', [CostoArtant]) + ','
                     + Format('%12.2f', [CostoArt]) + ','
                     + Format('%12.2f', [STockArtAnt]) + ','
                     + id_bodega + ','
                     + IdCentroIngreso + ',''[R]-AgregaArt #Fact: ' + Factura.Text
                     + ''',''' + vBDestino + ''','
                     + '''' + ID_COMISION_CENTRALIZADO + ''','
                     + '1)';

                  if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'e', ''))
                  then Exit;

                  s := 'update stock_bodega set subida_cloud=0, cantidad=cantidad + ' + FloatToStr(cant_articulo)
                     + ' where id_articulo = ' + IntToStr(id_articulo)
                     + ' and id_bodega = ' + Id_Bodega;

                  if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'e', ''))
                  then Exit;

                  s := 'UPDATE ARTICULO SET ultprecio=' + FloatToStr(StrToFloatdef(SgIngredientes.Cells[3, I], 0))
                      +', precio=' + Format('%12.2f', [CostoArt]) + ', subida_cloud=0 '
                      +' WHERE id_articulo=' + IntToStr(id_articulo);

                  if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'e', ''))
                  then Exit;

               end
               else begin

                  IdArtModificado := strtoint(SgIngredientes.Rows[I].strings[0]);

                  s := 'select costounit, cant, enstock, saldo, stockant from detmovart where id_articulo='+IntToStr(IdArtModificado)
                      +' and id_mov='+eId_Mov.Text;

                  if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'o', ''))
                  then Exit;

                  CostoPP  := ModuloBD.qSS_Q2.FieldByName('costounit').AsFloat;
                  CostoArt := ModuloBD.qSS_Q2.FieldByName('costounit').AsFloat;
                  En_stock := StockOculto(IdArtModificado); // STOCK OCULTO

                  if   En_Stock = 0
                  then En_stock:=ModuloBD.qSS_Q2.FieldByName('enstock').AsFloat - ModuloBD.qSS_Q2.FieldByName('Cant').AsFloat;

                  s := 'select CU.invxcompra, A.impuesto2, A.id_bodega, A.id_artpadre, B.nombre, CI.id_centroingreso '
                     + ' from conversion_unid CU, articulo A, cingreso_bodega CI, bodega B '
                     + ' where CU.id_articulo = ' + IntToStr(IdArtModificado)
                     + ' and CU.id_articulo= A.id_articulo and CI.id_articulo = A.id_articulo and A.id_bodega=B.id_bodega '
                     + ' and A.id_bodega=CI.id_bodega';

                  if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'o', ''))
                  then Exit;

                  invxcompra      := ModuloBD.qSS_Q2.FieldByName('invxcompra').AsFloat;
                  vBDestino       := ModuloBD.qSS_Q2.FieldByName('nombre').AsString;
                  IdCentroIngreso := ModuloBD.qSS_Q2.FieldByName('id_centroingreso').AsString;
                  id_bodega       := ModuloBD.qSS_Q2.FieldByName('id_bodega').AsString;

                  NuevaCantidad := StrToFloatdef(SgIngredientes.Rows[I].strings[2], 0) * invxcompra;

                  PUnitCompra   := StrToFloatdef(SgIngredientes.Rows[I].strings[5], 0)
                                   -StrToFloatdef(SgIngredientes.Rows[I].strings[7], 0)
                                   +StrToFloatdef(SgIngredientes.Rows[I].strings[8], 0);

                  PUnitCompra := PUnitCompra /  StrToFloatdef(SgIngredientes.Rows[I].strings[2], 0);

                  NuevoCPP := CostoArt;
                  StockRecalculado := En_stock + NuevaCantidad;

                  CostoArtant := CostoPP;
                  STockArtAnt := FnSaldoArtBod(IdArtModificado, strtoint(id_bodega));
                  SaldoArt    := STockArtAnt - FnCantidadAnterior(IdArtModificado,invxcompra);

                  if SeMoDificodetalle(SgIngredientes.Rows[I].strings[0],SgIngredientes.Rows[I].strings[2]) then begin

                     cantanterior := 0;

                     for j := 1 to Grilla.RowCount - 1 do

                     if Grilla.Rows[j].strings[0] = SgIngredientes.Rows[I].strings[0] then

                     if Grilla.Rows[j].strings[2] <> SgIngredientes.Rows[I].strings[2] then begin

                        cantanterior := strtoint(Grilla.Rows[j].strings[2]);
                        break;

                     end;

                     if   SaldoArt = 0
                     then SaldoArt := NuevaCantidad
                     else SaldoArt := STockArtAnt - cantanterior + NuevaCantidad;

                     s := 'insert into detMovArt (id_mov, id_tipo,nmov,id_articulo,PrecioUnit,cant,enstock,'
                         +'id_bodOrigen,id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,CostoUnit,'
                         +'StockAnt,id_bodega,id_centroingreso,borigen,bdestino,id_comision,centralizado)'
                         + ' values ('
                         + IntToStr(Id_MovEdicion) + ','
                         + IntToStr(98) + ',' // EDICION DE LA FACTURA exenta
                         + Factura.Text + ',' // NUMERO DE LA FACTURA EDITADA
                         + IntToStr(IdArtModificado) + ','
                         + n2bd(PUnitCompra) + ','
                         + n2bd(NuevaCantidad) + ','
                         + n2bd(StockRecalculado) + ',' // enstock
                         + '0,' + id_bodega + ','
                         + '1,' + Format('%12.2f', [SaldoArt]) + ','
                         + n2bd(NuevaCantidad) + ','
                         + '0,'
                         + Format('%12.2f', [SaldoArt * NuevoCPP]) + ','
                         + Format('%12.2f', [CostoArtant]) + ','
                         + Format('%12.2f', [NuevoCPP]) + ','
                         + Format('%12.2f', [STockArtAnt]) + ','
                         + id_bodega + ','
                         + IdCentroIngreso + ',''[R]-EditaArt #Fact: ' + Factura.Text + ''','''
                         + vBDestino + ''','
                         + ''''+ID_COMISION_CENTRALIZADO+''','
                         + '1)';

                     if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'e', ''))
                     then Exit;

                     s := 'update articulo set precio=' + Format('%12.2f', [NuevoCPP])
                         +', ultprecio=' + SgIngredientes.Cells[3, I]
                         +', subida_cloud=0 '
                         +' where id_articulo=' + IntToStr(IdArtModificado);

                     if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'e', ''))
                     then Exit;

                     s := 'update stock_bodega set subida_cloud=0, cantidad=' + n2bd(SaldoArt)
                         +' where id_articulo = ' + IntToStr(IdArtModificado)
                         +' and id_bodega = ' + id_bodega;

                     if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'e', ''))
                     then Exit;

                     s := 'update detmovart set cpp_recalculado = ' + Format('%12.2f', [NuevoCPP]) + ','
                         +' stock_total_oculto = ' + Format('%12.2f', [StockRecalculado])
                         +' where id_mov = ' + IntToStr(Id_MovEdicion)
                         +' and id_articulo = ' + IntToStr(IdArtModificado);

                     if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'e', ''))
                     then Exit;

                  end
                  else begin

                     s := 'insert into detMovArt (id_mov, id_tipo,nmov,id_articulo,PrecioUnit,cant,enstock,id_bodOrigen,'
                         +'id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,CostoUnit,StockAnt,id_bodega,'
                         +'id_centroingreso,borigen,bdestino,id_comision,centralizado)'
                         + ' values ('
                         + IntToStr(Id_MovEdicion) + ','
                         + IntToStr(98) + ','
                         + Factura.Text + ','
                         + IntToStr(IdArtModificado) + ','
                         + n2bd(PUnitCompra) + ','
                         + n2bd(NuevaCantidad) + ','
                         + n2bd(StockRecalculado) + ','
                         + '0,' + id_bodega + ','
                         + '1,' + Format('%12.2f', [SaldoArt]) + ','
                         + n2bd(NuevaCantidad) + ','
                         + '0,' + Format('%12.2f', [SaldoArt]) + ','
                         + Format('%12.2f', [CostoArtant]) + ','
                         + Format('%12.2f', [NuevoCPP]) + ','
                         + Format('%12.2f', [STockArtAnt]) + ','
                         + id_bodega + ','
                         + IdCentroIngreso + ',''[R]-EditaArt #Fact: ' + Factura.Text + ''','''
                         + vBDestino + ''','
                         + ''''+ID_COMISION_CENTRALIZADO+''','
                         + '1)';

                     if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'e', ''))
                     then Exit;

                  end;

               end;

            end;

            id_turno := FnSelectTurno;

            if   GetIP(Host, IP, Err)
            then IP := IP
            else IP := '';

            s := 'insert into operador_transaccion (id_operador,login,id_tipo_registro,N_registro,fecha,'
                +'observacion,hora,turno,NUMERO_IP) values('
                + IdOperador + ','
                + '''' + mainform.login + ''','
                + IntToStr(98) + ',' // EDICION DE UNA FACTURA
                + Factura.Text + ','
                + '''' + Fechabd(date) + ''','
                + ''' EDITA la Factura N° ' + Factura.Text + ' del proveedor ' + Prov.Text + ''','
                + '''' + TimeToStr(time) + ''','
                + IntToStr(id_turno) + ','
                + '''' + IP + ''')';

            if   not(PQueryADO(ModuloBD.qSS_Q2, s, 'e', ''))
            then Exit;

         end;

         s := 'delete from detalle_factura where id_factura='+Txt_id_facturaImprimir.Text;

         if   not(PQueryADO(ModuloBD.QryExecute, s, 'e', ''))
         then Exit;

        FormatSettings.ShortDateFormat := 'dd-mm-yyyy';

         for i := 1 to SgIngredientes.RowCount-1 do

         if SgIngredientes.Rows[i].Strings[0] <> '' then begin

            IdArticulo  := SgIngredientes.Rows[i].Strings[0];
            Precio      := StrToFloat(SgIngredientes.Rows[i].Strings[3]);
            Cant        := StrToFloat(SgIngredientes.Rows[i].Strings[2]);
            PorceDescto := StrToFloat(SgIngredientes.Rows[i].Strings[6]);
            Descto      := StrToFloat(SgIngredientes.Rows[i].Strings[7]);
            Recargo     := StrToFloat(SgIngredientes.Rows[i].Strings[8]);
            FechaVcmto  := SgIngredientes.Rows[i].Strings[10];

            val(Copy(SgIngredientes.Rows[I].strings[10], 1, 4), TipoAnio, code);

            if   code <> 0
            then FechaVcmto := trim(Copy(SgIngredientes.Rows[I].strings[10], 7, 4)) + '-' +
                               trim(Copy(SgIngredientes.Rows[I].strings[10], 4, 2)) + '-' +
                               trim(Copy(SgIngredientes.Rows[I].strings[10], 1, 2))
            else FechaVcmto := SgIngredientes.Rows[I].strings[10];

            if  (Trim(FechaVcmto) = '') or (trim(FechaVcmto) = '- -')
            or  (trim(FechaVcmto) = '--') then begin

               s := 'insert into detalle_factura (Id_factura,SUBIDA_CLOUD,id_articulo,cantidad,precio,Imp1,Imp2,'
                   +'DESC_MONTO,fleteunit,desc_porc,RECARGO_MONTO) '
                   +'values ('
                   +Txt_id_facturaImprimir.Text+','
                   +'0,'
                   +IdArticulo+','
                   +FloatToStr(Cant)+','
                   +n2bd(Precio)+','
                   +'0,'
                   +'0,'
                   +n2bd(Descto)+','
                   +'0,'
                   +n2bd(PorceDescto)+','
                   +n2bd(Recargo)+')';

            end
            else begin

               s := 'insert into detalle_factura (Id_factura,SUBIDA_CLOUD,id_articulo,cantidad,precio,Imp1,Imp2,'
                   +'DESC_MONTO,fleteunit,desc_porc,RECARGO_MONTO,fecha_vencimiento) '
                   +'values ('
                   +Txt_id_facturaImprimir.Text+','
                   +'0,'
                   +IdArticulo+','
                   +FloatToStr(Cant)+','
                   +n2bd(Precio)+','
                   +'0,'
                   +'0,'
                   +n2bd(Descto)+','
                   +'0,'
                   +n2bd(PorceDescto)+','
                   +n2bd(Recargo)+','
                   +QuotedStr(FechaVcmto)+')';

            end;

            if   not(PQueryADO(ModuloBD.qSS2,s,'e',''))
            then Exit;

         end;

         FormatSettings.ShortDateFormat := 'dd-mm-yyyy';
         FormatSettings.DateSeparator   := '-';

         if optDescuentoTotal.Checked then begin

            DesctoPorcent:=TxtDescuentoTotal.Text;
            DesctoMonto:='0';

         end
         else
         if optPesosTotal.Checked then begin

            DesctoPorcent:='0';
            DesctoMonto:=TxtPesosTotal.Text;

         end
         else begin

            DesctoPorcent:='0';
            DesctoMonto:='0';

         end;

         if optPesos.Checked then begin

            RecargoPorcent:='0';
            RecargoMonto:=TxtRecargo.Text;

         end
         else
         if optPorcentaje.Checked then begin

            RecargoPorcent:=TxtRecargo.Text;
            RecargoMonto:='0';

         end
         else begin

            RecargoPorcent:='0';
            RecargoMonto:='0';

         end;

         FormatSettings.ShortDateFormat := 'yyyy-mm-dd';
         FormatSettings.DateSeparator   := '-';

         s := 'update factura set observacionusuario='''+Txt_Observacion.Text+''','
             +'fecha='''+DateToStr(Fecha.DateTime)+''','
             +'fecha_vencimiento='''+DateToStr(Fecha_Vcmto.DateTime)+''','
             +'id_clasificacioncompra='+IntToStr(cbx_clasificacion.KeyValue)
             +',desc_porcent='+DesctoPorcent
             +',desc_monto='+DesctoMonto
             +',recargo_porcent='+RecargoPorcent
             +',recargo_monto='+RecargoMonto
             +' where id_factura='+Txt_id_facturaImprimir.Text;

         if   not(PQueryADO(ModuloBD.QryExecute, s, 'e', ''))
         then Exit;

         s := 'update factura set id_comision='''+ID_COMISION_CENTRALIZADO+''', centralizado=1 where id_factura='+Txt_id_facturaImprimir.Text;

         if   not(PQueryADO(ModuloBD.qSS1, s, 'e', ''))
         then Exit;

         s := 'update detalle_factura set id_comision='''+ID_COMISION_CENTRALIZADO+''', centralizado=1 where id_factura='+Txt_id_facturaImprimir.Text;

         if   not(PQueryADO(ModuloBD.qSS1, s, 'e', ''))
         then Exit;

         if   ModuloBD.bd_sqlserver.InTransaction
         then ModuloBD.bd_sqlserver.CommitTrans;

         Imprimir.Click;

      end;

   except

      if ModuloBD.bd_sqlserver.InTransaction then begin
         ModuloBD.bd_sqlserver.RollbackTrans;
         showmessage('Error al grabar registro!');

      end;

   end;

   Aceptar.Enabled := True;
   UFrmFacturasExenta.qss_FactExe.Close;
   UFrmFacturasExenta.qss_FactExe.Open;

   Close;

end;

procedure TFrmDetFacturaExenta.BEliminaClick(Sender: TObject);
var

   squery, s, bod_origen, bod_destino, valor1, valor2, id_bodega, id_operador : string;

   I, id_articulo, id_mov, id_articulo_eliminado, id_mov_modificado, xidfac, bodega_origen, bodega_destino,
   movimiento, id_centro_ingreso, fila : integer;

   inv_x_compra, cpp_anterior, precio_unit, cantidad_eliminada, En_stock, Saldo_en_bodega, total_dma, stock_ant,
   Impuesto2, CostoArtant, CostoArt : real;

begin

   FilPinta := -1;
   ColPinta := -1;

   SgIngredientes.Repaint;

   xidfac := 0;

   if (tipo <> 'Editar') then begin

      for I := SgIngredientes.Row to SgIngredientes.RowCount - 1 do begin

         SgIngredientes.Rows[I] := SgIngredientes.Rows[I + 1];
         sgc.Rows[I] := sgc.Rows[I + 1];

      end;

      if SgIngredientes.RowCount > 2 then begin

         SgIngredientes.RowCount := SgIngredientes.RowCount - 1;
         sgc.RowCount := sgc.RowCount - 1;

      end;

      CalcTotales;

   end
   else begin

      if  ((SgIngredientes.Rows[SgIngredientes.Row].strings[0] <> '')
      and (SgIngredientes.Rows[SgIngredientes.Row].strings[1] <> ''))
      and ((SgIngredientes.Rows[SgIngredientes.Row].strings[2] <> '')
      and (SgIngredientes.Rows[SgIngredientes.Row].strings[3] <> ''))
      and ((SgIngredientes.Rows[SgIngredientes.Row].strings[4] <> '')
      and (SgIngredientes.Rows[SgIngredientes.Row].strings[5] <> '')) then begin
		
			VALOR_RESPUESTA := MessageDlg('¿Está seguro que quiere eliminar ' + SgIngredientes.Rows[SgIngredientes.Row].strings[1] + ' ?',
													mtConfirmation, [mbYes, mbNo], 0);
													
			if (VALOR_RESPUESTA = 1) or (VALOR_RESPUESTA = 6) then begin

				if not(EsNuevo(SgIngredientes.Rows[SgIngredientes.Row].strings[0])) then begin

					if   flag.Caption = '-1'
					then fila := 0
					else fila := strtoint(flag.Caption);

					A_ELIMINAR[fila].id_articulo:=strtoint(SgIngredientes.Rows[SgIngredientes.Row].strings[0]);

					A_ELIMINAR[fila].id_mov:=strtoint(eId_mov.Text);

					fila := fila + 1;

					flag.Caption := IntToStr(fila);

					// BY HSB
					if not memartborrar.Locate('codart', SgIngredientes.Rows[SgIngredientes.Row].strings[0], []) then begin

						memartborrar.append;
						memartborrarcodart.AsString := SgIngredientes.Rows[SgIngredientes.Row].strings[0];
						memartborrarcant.AsFloat := StrToFloatdef(SgIngredientes.Rows[SgIngredientes.Row].strings[2], 0);

						memartborrar.Post;

					end;

				end;

				for I := SgIngredientes.Row to SgIngredientes.RowCount - 1 do begin

					SgIngredientes.Rows[I] := SgIngredientes.Rows[I + 1];
					sgc.Rows[I] := sgc.Rows[I + 1];

				end;

				if SgIngredientes.RowCount > 2 then begin

					SgIngredientes.RowCount := SgIngredientes.RowCount - 1;
					sgc.RowCount := sgc.RowCount - 1;

				end;

				//ActTotales;
				CalcTotales;
				SgIngredientes.Col := 0;
				SgIngredientes.SetFocus;
				MANDA_A_ELIMINAR := False;

			end;
		
		end;
		
      if MANDA_A_ELIMINAR then begin

         for I := SgIngredientes.Row to SgIngredientes.RowCount - 1 do begin

            SgIngredientes.Rows[I] := SgIngredientes.Rows[I + 1];
            sgc.Rows[I] := sgc.Rows[I + 1];

         end;

         if SgIngredientes.RowCount > 2 then begin

            SgIngredientes.RowCount := SgIngredientes.RowCount - 1;
            sgc.RowCount := sgc.RowCount - 1;

         end;

         CalcTotales;

         MANDA_A_ELIMINAR := False;

      end;

   end;

   // DEJAR EN CERO TOTALES
   if SgIngredientes.RowCount = 2 then begin

      LblSubTotal.Caption := '0.00';
      LblDesctos.Caption  := '0.00';
      LblRecargo.Caption  := '0.00';
      LblTotal.Caption    := '0.00';

   end;

end;

procedure TFrmDetFacturaExenta.CancelarClick(Sender: TObject);
begin
    Close;
end;

procedure TFrmDetFacturaExenta.CodProvExit(Sender: TObject);
var
  code, I: integer;
begin

  if CodProv.Text <> '' then begin

    val(CodProv.Text, I, code);

    if (code <> 0) and (CodProv.Text <> '') then begin
      showmessage('Ingrese solo números');
      CodProv.SetFocus;
      exit;
    end
    else begin
           QProv.Close;
           Qprov.Filter := 'id_Proveedor='+CodProv.Text;
           QProv.Open;
           if (Qprov.RecordCount > 0) and (CodProv.Text <> '') then begin
                SetProveedor;
                Factura.SetFocus;
           end
           else begin
                 CodProv.Text:='';
                 Prov.Text:='';
                 Rut.Text:='';
                 DV.Text:='';
                 SgIngredientes.SetFocus;
           end;
    end;

  end;

end;

procedure TFrmDetFacturaExenta.CodProvKeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9', chr(8)]) then
    Key := chr(0);
end;

procedure TFrmDetFacturaExenta.FacturaExit(Sender: TObject);
var
   I, code : integer;
   s : string;
begin

   if Length(Factura.Text) > 30 then begin

      showmessage('Correlartivo no valido');
      Factura.Text := '';
      Factura.SetFocus;

   end;

   if Trim(Factura.Text) = '0' then begin

      showmessage('El número de Factura no puede ser 0');
      Factura.SetFocus;
      exit;

   end;

   if Trim(Factura.Text) = '' then begin

      showmessage('El número de Factura no es válido');
      Factura.SetFocus;
      exit;

   end;

   if Factura.Text <> '' then begin

      val(Factura.Text, I, code);

      if code = 0 then begin

         if (I < 0) then begin

            showmessage('Ingrese números mayores que cero');
            Factura.Text := '';
            exit;

         end
         else
         if CodProv.Text <> '' then begin

            s := 'Select * from factura where id_proveedor=' + CodProv.Text + ' and Nfactura=''' + Factura.Text + ''' ';
            PQueryADO(ModuloBD.qSS1,s,'o','');

            if (ModuloBD.qSS1.RecordCount > 0) and (Factura.Enabled = True) then begin

               showmessage('Número de factura ' + Factura.Text + ' para ' + Prov.Text
                          +' ' + chr(VK_RETURN) + ' ya ha sido ingresada');
               Factura.Clear;
               Factura.SetFocus;

            end
            else
            if (Factura.Text <> '') then begin

               s := 'Select * from facturahist where id_proveedor='+CodProv.Text
                   +' and Nfactura='''+Factura.Text+''' ';
               PQueryADO(ModuloBD.qSS1,s,'o','');

               if (ModuloBD.qSS1.RecordCount > 0) and (Factura.Enabled = True) then begin

                  showmessage('Factura se encuentra en los Registros Históricos');
                  Factura.Clear;
                  Factura.SetFocus;

               end

            end;

         end;

      end

   end;

end;

procedure TFrmDetFacturaExenta.FacturaKeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9', chr(8)]) then
    Key := chr(0);
end;

procedure TFrmDetFacturaExenta.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  _FrmFacturaExenta:=False;
end;

procedure TFrmDetFacturaExenta.FormCreate(Sender: TObject);
begin

   SGIngredientes.Cells[0,0]  := 'Código';
   SGIngredientes.Cells[1,0]  := 'Nombre';
   SGIngredientes.Cells[2,0]  := 'Cantidad';
   SGIngredientes.Cells[3,0]  := 'Precio Neto';
   SGIngredientes.Cells[4,0]  := 'Unidad';
   SGIngredientes.Cells[5,0]  := 'Sub Total';
   SGIngredientes.Cells[6,0]  := '% Desc.';
   SGIngredientes.Cells[7,0]  := 'Desc.$';
   SGIngredientes.Cells[8,0]  := 'Recargos';
   SGIngredientes.Cells[9,0]  := 'Total';
   SGIngredientes.Cells[10,0] := 'Vencimiento';

   SGIngredientes.ColWidths[0]  := 50;
   SGIngredientes.ColWidths[1]  := 200;
   SGIngredientes.ColWidths[2]  := 60;
   SGIngredientes.ColWidths[3]  := 70;
   SGIngredientes.ColWidths[4]  := 50;
   SGIngredientes.ColWidths[5]  := 80;
   SGIngredientes.ColWidths[6]  := 70;
   SGIngredientes.ColWidths[7]  := 70;
   SGIngredientes.ColWidths[8]  := 70;
   SGIngredientes.ColWidths[9]  := 80;
   SGIngredientes.ColWidths[10] := 100;

end;

procedure TFrmDetFacturaExenta.FormShow(Sender: TObject);
var
  s:string;
  Sg2, sg: TStringList;
  MaxFila,i:integer;
  SubTotal, Total:real;
begin

   _FrmFacturaExenta := True;

   memartborrar.Close;
   memartborrar.open;
   memartborrar.EmptyDataSet;

   q_Clasificacion.Active := True;
   Fecha.DateTime := Date;
   Fecha_Vcmto.DateTime := Date;
   ErrorFila := False;

   for i := 1 to SGIngredientes.RowCount-1
   do  SGIngredientes.Rows[i].Clear;

   SGIngredientes.RowCount := 2;

   for i := 1 to SGC.RowCount-1
   do  SGC.Rows[i].Clear;

   SGC.RowCount := 2;

   if tipo = 'Editar' then begin

      FrmDetFacturaExenta.Caption := 'Edición de facturas exentas';

      CodProv.Enabled := False;
      Prov.Enabled    := False;
      Rut.Enabled     := False;
      DV.Enabled      := False;
      factura.Enabled := False;
      fecha.Enabled   := False;

      Imprimir.Enabled := True;

      s := 'select f.id_factura, f.nfactura, f.id_proveedor, f.fecha, f.total, f.observacion, '
         + 'f.observacionusuario, f.id_mov, f.desc_monto, f.DESC_PORCENT, f.RECARGO_PORCENT, '
         + 'f.recargo_monto, f.fecha_vencimiento, f.id_clasificacioncompra, p.RUT, p.DV, p.NOMBRE '
         + 'from factura f inner join proveedor p on f.ID_PROVEEDOR=p.id_proveedor '
         + 'where f.id_factura='+Txt_Id_FacturaImprimir.Text;

      PQueryADO(ModuloBD.qSS1,s,'o','');

      CodProv.Text               := ModuloBD.qSS1.FieldByName('id_proveedor').AsString;
      Prov.Text                  := ModuloBD.qSS1.FieldByName('nombre').AsString;
      Rut.Text                   := ModuloBD.qSS1.FieldByName('rut').AsString;
      Dv.Text                    := ModuloBD.qSS1.FieldByName('dv').AsString;
      Factura.Text               := ModuloBD.qSS1.FieldByName('nfactura').AsString;
      eId_Mov.Text               := ModuloBD.qSS1.FieldByName('id_mov').AsString;
      Fecha.DateTime             := ModuloBD.qSS1.FieldByName('fecha').AsDateTime;
      Txt_Observacion.Text       := ModuloBD.qSS1.FieldByName('observacionusuario').AsString;
      Fecha_Vcmto.DateTime       := ModuloBD.qSS1.FieldByName('fecha_vencimiento').AsDateTime;
      cbx_clasificacion.KeyValue := ModuloBD.qSS1.FieldByName('id_clasificacioncompra').AsInteger;

      if ModuloBD.qSS1.FieldByName('recargo_monto').AsInteger > 0 then begin

         optpesos.Checked := True;
         TxtRecargo.Text  := ModuloBD.qSS1.FieldByName('recargo_monto').AsString;

      end;

      if ModuloBD.qSS1.FieldByName('desc_monto').AsInteger > 0 then begin

         optpesostotal.Checked := True;
         TxtPesosTotal.Text    := ModuloBD.qSS1.FieldByName('desc_monto').AsString;

      end;

      if ModuloBD.qSS1.FieldByName('RECARGO_PORCENT').AsInteger > 0 then begin

         optPorcentaje.Checked := True;
         TxtRecargo.Text       := ModuloBD.qSS1.FieldByName('recargo_porcent').AsString;

      end;

      if ModuloBD.qSS1.FieldByName('desc_porcent').AsInteger > 0 then begin

         optDescuentoTotal.Checked := True;
         txtDescuentoTotal.Text    := ModuloBD.qSS1.FieldByName('desc_porcent').AsString;

      end;

      s := 'select d.id_articulo,d.cantidad,d.precio,d.desc_monto,d.recargo_monto,d.desc_porc,'
         + 'convert(varchar,d.FECHA_VENCIMIENTO,105) as FECHA_VENCIMIENTO, a.NOMBRE,u.ABREV '
         + 'from detalle_factura d inner join articulo a on d.ID_ARTICULO=a.ID_ARTICULO '
         + 'inner join conversion_unid c on a.ID_ARTICULO=c.ID_ARTICULO '
         + 'inner join unidad u on c.ID_UNID_COMPRA=u.ID_UNIDAD '
         + 'where d.id_factura='+Txt_Id_FacturaImprimir.Text;

      PQueryADO(ModuloBD.qSS1,s,'o','');

      MaxFila:=1;

      while not(ModuloBD.qSS1.Eof) do begin

         Sg2 := TStringList.Create;

         with Sg2 do begin

            SubTotal := ModuloBD.qSS1.FieldByName('cantidad').AsFloat*ModuloBD.qSS1.FieldByName('precio').AsFloat;
            Total    := SubTotal-ModuloBD.qSS1.FieldByName('desc_monto').AsFloat+ModuloBD.qSS1.FieldByName('recargo_monto').AsFloat;

            Add(ModuloBD.qSS1.FieldByName('id_articulo').AsString);
            Add(ModuloBD.qSS1.FieldByName('nombre').AsString);
            Add(ModuloBD.qSS1.FieldByName('cantidad').AsString);
            Add(ModuloBD.qSS1.FieldByName('precio').AsString);
            Add(ModuloBD.qSS1.FieldByName('abrev').AsString);
            Add(Format('%12.2f', [SubTotal])); {subtotal}
            Add(ModuloBD.qSS1.FieldByName('desc_porc').AsString);
            Add(ModuloBD.qSS1.FieldByName('desc_monto').AsString);
            Add(ModuloBD.qSS1.FieldByName('recargo_monto').AsString);
            Add(Format('%12.2f', [Total])); {total}
            Add(ModuloBD.qSS1.FieldByName('fecha_vencimiento').AsString);

         end;

         SGIngredientes.Rows[MaxFila] := Sg2;
         SGIngredientes.RowCount      := SGIngredientes.RowCount+1;

         SGC.Rows[MaxFila] := Sg2;
         SGC.RowCount      := SGC.RowCount+1;

         Sg2.Free;
         MaxFila:=MaxFila+1;

         ModuloBD.qSS1.Next;

      end;

      CalcTotales;

   end
   else begin

      s := 'select id_clasificacioncompra, descripcion '
         + 'from clasificacion_compra where upper(descripcion)=''ALIMENTOS Y BEBIDAS''';

      PQueryADO(ModuloBD.qSS1,s,'o','');

      cbx_clasificacion.KeyValue  := ModuloBD.qSS1.FieldByName('id_clasificacioncompra').AsInteger;
      Imprimir.Enabled            := False;
      FrmDetFacturaExenta.Caption := 'Ingreso de facturas exentas';

   end;

   Grilla.RowCount := SgIngredientes.RowCount;

   for I := 0 to SgIngredientes.RowCount-1 do begin

      Grilla.Cells[0, I]  := SgIngredientes.Cells[0, I];
      Grilla.Cells[1, I]  := SgIngredientes.Cells[1, I];
      Grilla.Cells[2, I]  := SgIngredientes.Cells[2, I];
      Grilla.Cells[3, I]  := SgIngredientes.Cells[3, I];
      Grilla.Cells[4, I]  := SgIngredientes.Cells[4, I];
      Grilla.Cells[5, I]  := SgIngredientes.Cells[5, I];
      Grilla.Cells[6, I]  := SgIngredientes.Cells[6, I];
      Grilla.Cells[7, I]  := SgIngredientes.Cells[7, I];
      Grilla.Cells[8, I]  := SgIngredientes.Cells[8, I];
      Grilla.Cells[9, I]  := SgIngredientes.Cells[9, I];
      Grilla.Cells[10, I] := SgIngredientes.Cells[10, I];

   end;

end;


procedure TFrmDetFacturaExenta.ImprimirClick(Sender: TObject);
var
  s, dfechavenc: string;
begin

   if Trim(Txt_id_facturaImprimir.Text) <> '' then begin

      Application.CreateForm(TFrmRptFacturaExenta, FrmRptFacturaExenta);

      dfechavenc := formatdatetime('dd-mm-yyyy', Fecha_Vcmto.date);
      FrmRptFacturaExenta.rptfechavenc.Caption := 'Fecha Vencimiento: ' + dfechavenc;
      FrmRptFacturaExenta.qrlabelidcd.Caption := Trim(Txt_id_facturaImprimir.Text);

      s := 'SELECT p.Nombre Proveedor,f.OBSERVACION,f.OBSERVACIONUSUARIO, p.rut, p.dv, f.id_factura, f.total as total_neto, '
         + 'f.recargo_monto, f.nfactura,f.id_mov,f.fecha,f.fecha_sistema,f.pagado,f.tipopago, df.id_articulo, a.nombre, '
         + 'df.cantidad,df.Fecha_Vencimiento, df.precio Unitario,(df.precio*df.cantidad) Neto, (df.precio*df.cantidad) Total, '
         + 'df.desc_monto as Descuento, un.abrev as abrev, df.recargo_monto as Recargo '
         + 'FROM factura f, detalle_factura df, articulo a, proveedor p, unidad un,conversion_unid cu '
         + 'Where f.nfactura='+Factura.Text
         + ' and f.id_proveedor='+CodProv.Text
         + ' and cu.ID_UNID_COMPRA=un.ID_UNIDAD and a.id_articulo=cu.id_articulo and f.id_factura=df.id_factura '
         + 'and df.id_articulo=a.id_articulo and f.id_proveedor=p.id_proveedor';

      FrmRptFacturaExenta.ADOTable1.open;
      FrmRptFacturaExenta.Fecha.Caption := fechach(Fecha.date);

      FrmRptFacturaExenta.ADOQuery1.Close;
      FrmRptFacturaExenta.ADOQuery1.sql.Clear;
      FrmRptFacturaExenta.ADOQuery1.sql.Add(s);
      FrmRptFacturaExenta.ADOQuery1.open;

      FrmRptFacturaExenta.quickrep1.preview;

   end;

end;

procedure TFrmDetFacturaExenta.optDescuentoTotalClick(Sender: TObject);
begin

   txtDescuentoTotal.Enabled := True;
   txtDescuentoTotal.Color   := clWhite;
   txtDescuentoTotal.Text    := '';
   txtPesosTotal.Text        := '';

   txtPesosTotal.Color       := clBtnFace;
   txtPesosTotal.Enabled     := False;

end;

procedure TFrmDetFacturaExenta.optNadaClick(Sender: TObject);
var
  i:integer;
begin

   txtRecargo.Color   := clBtnFace;
   txtRecargo.Enabled := False;
   txtRecargo.Text    := '';

   for I := 1 to SgIngredientes.RowCount - 1 do

   if   (SgIngredientes.Cells[0, I] <> '') and (SgIngredientes.Cells[8, I] <> '')
   then SgIngredientes.Cells[8, I] := '0.00';

   for I := 1 to SgIngredientes.RowCount - 1 do

   if (SgIngredientes.Cells[5, I] <> '') and (SgIngredientes.Cells[7, I] <> '') then begin

      SgIngredientes.Cells[9, I] :=Format('%12.2f', [StrToFloatdef(SgIngredientes.Cells[5, I],0)
                                                    -StrToFloatdef(SgIngredientes.Cells[7, I],0)
                                                    +StrToFloatdef(SgIngredientes.Cells[8, I], 0)]);

   end;

   CalcTotales;

end;

procedure TFrmDetFacturaExenta.optNingunoClick(Sender: TObject);
var
  i:integer;
begin

   txtDescuentoTotal.Enabled := False;
   txtDescuentoTotal.Color   := clBtnFace;
   txtPesosTotal.Enabled     := False;
   txtPesosTotal.Color       := clBtnFace;
   txtDescuentoTotal.Text    := '';
   txtPesosTotal.Text        := '';

   for I := 1 to SgIngredientes.RowCount - 1 do begin

      if SgIngredientes.Cells[0, I] <> '' then begin

         SgIngredientes.Cells[6, I] := '0.00';
         SgIngredientes.Cells[7, I] := '0.00';

      end;

   end;

   for I := 1 to SgIngredientes.RowCount - 1 do

   if (SgIngredientes.Cells[5, I] <> '') and (SgIngredientes.Cells[7, I] <> '') then begin

      SgIngredientes.Cells[9, I] :=Format('%12.2f', [StrToFloatdef(SgIngredientes.Cells[5, I],0)
                                                    -StrToFloatdef(SgIngredientes.Cells[7, I],0)
                                                    +StrToFloatdef(SgIngredientes.Cells[8, I], 0)]);

   end;

   CalcTotales;

end;

procedure TFrmDetFacturaExenta.optPesosClick(Sender: TObject);
begin

   txtRecargo.Enabled := True;
   txtRecargo.Color   := clWhite;
   txtRecargo.SetFocus;

end;

procedure TFrmDetFacturaExenta.optPesosTotalClick(Sender: TObject);
begin

   txtPesosTotal.Enabled := True;
   txtPesosTotal.Color   := clWhite;

   txtDescuentoTotal.Text := '';
   txtPesosTotal.Text     := '';

   txtDescuentoTotal.Color   := clBtnFace;
   txtDescuentoTotal.Enabled := False;

end;

procedure TFrmDetFacturaExenta.optPorcentajeClick(Sender: TObject);
begin

   txtRecargo.Enabled := True;
   txtRecargo.Text    := '';
   txtRecargo.Color   := clWhite;
   txtRecargo.SetFocus;

end;

procedure TFrmDetFacturaExenta.ProvExit(Sender: TObject);
begin
  QProv.Close;
  Qprov.Filter := 'Nombre='+QuotedStr(Prov.Text);
  QProv.Open;
  // SI NOMBRE DE PROVEEDOR EXISTE Y ES UNICO
  if (Qprov.RecordCount = 1) then
  begin
    SetProveedor;
    Factura.SetFocus;
  end
  else
  begin
    // APLICO FILTRO AL ADM DE PROVEEDORES
    Application.CreateForm(TFormMProv, FormMProv);
    FormMProv.qSS_Qprov.Close;
    FormMProv.qSS_Qprov.Filter := 'Nombre='+QuotedStr(Prov.Text+'%');
    FormMProv.qSS_Qprov.open;
    if FormMProv.qSS_Qprov.RecordCount <= 0 then
      FormMProv.qSS_Qprov.Filter := '';

    FormMProv.ShowModal;
    SetProveedor;
    FormMProv.qSS_Qprov.Close;
    if (Prov.Text <> '') and (Rut.Text <> '') then
      Factura.SetFocus;
    FormMProv.Destroy;
  end;
end;

procedure TFrmDetFacturaExenta.SGIngredientesGetEditMask(Sender: TObject; ACol,
  ARow: Integer; var Value: string);
begin

   if   ACol = 10
   then Value := '##-##-####';

end;

procedure TFrmDetFacturaExenta.SGIngredientesKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
  code, Cont, FilaActual, j : integer;
  vTotal, aux, A, toflete, I, Valor,vSubtotal,Cero,PorCentDescto,TotalDescto : real;
  coma, s : string;
  Sw3 : Boolean;
  Alineacion : TAlignment;
begin

   Alineacion := taRightJustify;

   Sw3 := True;

   if CodProv.Text <= '' then begin

      showmessage('Elija un proveedor');
      SgIngredientes.Col := 1;
      CodProv.SetFocus;
      exit;

   end;

   if (Key in [VK_TAB]) and (SgIngredientes.Col = 0) then begin

      val(SgIngredientes.Rows[SgIngredientes.Row].strings[0], I, code);

      if (Code = 0) then begin // BUSCA POR CODIGO

         if articuloinactivo(SgIngredientes.Rows[SgIngredientes.Row].strings[0]) then begin

            SgIngredientes.Rows[SgIngredientes.Row].strings[0] := '';
            SgIngredientes.Rows[SgIngredientes.Row].strings[1] := '';
            showmessage('El articulo esta inactivo!.');
            exit;

         end;

         s := 'select a.nombre, a.ultprecio, c.id_unid_compra, u.ABREV, a.dias_vencimiento '
            + 'from articulo a inner join conversion_unid c on a.ID_ARTICULO=c.ID_ARTICULO '
            + 'inner join unidad u on c.ID_UNID_COMPRA=u.ID_UNIDAD '
            + 'where a.id_articulo='+SgIngredientes.Rows[SgIngredientes.Row].strings[0];

         PQueryADO(ModuloBD.qSS1,s,'o','');

         SgIngredientes.Rows[SgIngredientes.Row].strings[1] := ModuloBD.qSS1.FieldByName('nombre').AsString;

         if   SgIngredientes.Rows[SgIngredientes.Row].strings[2] = ''
         then SgIngredientes.Rows[SgIngredientes.Row].strings[2] := '1.00';

         SgIngredientes.Rows[SgIngredientes.Row].strings[3] := FormatFloat('0.00', ModuloBD.qSS1.FieldByName('ultprecio').AsFloat);
         SgIngredientes.Rows[SgIngredientes.Row].strings[4] := ModuloBD.qSS1.FieldByName('abrev').AsString;

         FormatSettings.ShortDateFormat := 'DD-MM-YYYY';

         //SgIngredientes.Rows[SgIngredientes.Row].strings[10] := DateToStr(Date() +  ModuloBD.qSS1.FieldByName('dias_vencimiento').AsInteger);
         SgIngredientes.Rows[SgIngredientes.Row].strings[10] := '';

         if (optDescuentoTotal.Checked) or (optPesosTotal.Checked) then begin

            optNinguno.Checked := True;
            CalcTotales;

         end;

         Sw3 := False;
         SGIngredientes.SetFocus;

      end;

      if   (Key in [VK_TAB])
      then SgIngredientes.Col := 1
      else SgIngredientes.Col := 2;

   end;

   if (Key in [VK_TAB]) and (SgIngredientes.Col = 1) and (sw3) then begin {BUSCA POR NOMBRE}

      if (SgIngredientes.Rows[SgIngredientes.Row].strings[1] <> '') then begin

         Application.CreateForm(TFrmMArticulos, FrmMArticulos);

         FrmMArticulos.EPatron.Text := SgIngredientes.Rows[SgIngredientes.Row].strings[1];

         if SgIngredientes.Row > 0 then begin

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

            FrmMArticulos.chkActivos.Visible := True;

            FrmMArticulos.ShowModal;

            FrmMArticulos.EPatron.Text := '';

            s := 'select a.nombre, a.ultprecio, c.id_unid_compra, u.ABREV, a.dias_vencimiento '
               + 'from articulo a inner join conversion_unid c on a.ID_ARTICULO=c.ID_ARTICULO '
               + 'inner join unidad u on c.ID_UNID_COMPRA=u.ID_UNIDAD '
               + 'where a.id_articulo='+SgIngredientes.Rows[SgIngredientes.Row].strings[0];

            PQueryADO(ModuloBD.qSS1,s,'o','');

            SgIngredientes.Rows[SgIngredientes.Row].strings[1] := ModuloBD.qSS1.FieldByName('nombre').AsString;

            if   SgIngredientes.Rows[SgIngredientes.Row].strings[2] = ''
            then SgIngredientes.Rows[SgIngredientes.Row].strings[2] := '1.00';

            SgIngredientes.Rows[SgIngredientes.Row].strings[3] := FormatFloat('0.00', ModuloBD.qSS1.FieldByName('ultprecio').AsFloat);
            SgIngredientes.Rows[SgIngredientes.Row].strings[4] := ModuloBD.qSS1.FieldByName('abrev').AsString;

            //fecha de vencimiento
            FormatSettings.ShortDateFormat := 'DD-MM-YYYY';

            //SgIngredientes.Rows[SgIngredientes.Row].strings[10] := DateToStr(Date() +  ModuloBD.qSS1.FieldByName('dias_vencimiento').AsInteger);
            SgIngredientes.Rows[SgIngredientes.Row].strings[10] := '';

            SGIngredientes.SetFocus;

         end;

      end
      else begin

         if   (SgIngredientes.Rows[SgIngredientes.Row].strings[0] = '')
         and  (SgIngredientes.Rows[SgIngredientes.Row].strings[1] = '')
         then SgIngredientes.Col:=SgIngredientes.Col-1;

      end;

   end;

   if (Key in [VK_TAB]) and (SgIngredientes.Col = 3) then begin

      if (SgIngredientes.Rows[SgIngredientes.Row].strings[0] = '')
      or (SgIngredientes.Rows[SgIngredientes.Row].strings[1] = '')
      or (SgIngredientes.Rows[SgIngredientes.Row].strings[2] = '') then begin

         ShowMessage('ERROR: Existe una o varias celdas sin información!.');
         ErrorFila:=True;
         Exit;

      end;

      vSubtotal := StrToFloat(SgIngredientes.Rows[SgIngredientes.Row].strings[2])*StrToFloat(SgIngredientes.Rows[SgIngredientes.Row].strings[3]);

      SgIngredientes.Rows[SgIngredientes.Row].strings[5] := FormatFloat('0.00', vSubtotal);

      Cero := 0;

      SgIngredientes.Rows[SgIngredientes.Row].strings[6] := FormatFloat('0.00', Cero);
      SgIngredientes.Rows[SgIngredientes.Row].strings[7] := FormatFloat('0.00', Cero);
      SgIngredientes.Rows[SgIngredientes.Row].strings[8] := FormatFloat('0.00', Cero);
      SgIngredientes.Rows[SgIngredientes.Row].strings[9] := FormatFloat('0.00', vSubtotal);

      if   (Key in [VK_TAB])
      then SgIngredientes.Col := 5;

   end;

   if (Key in [VK_TAB]) and (SgIngredientes.Col = 5) then begin

      if (SgIngredientes.Rows[SgIngredientes.Row].strings[0] = '')
      or (SgIngredientes.Rows[SgIngredientes.Row].strings[1] = '')
      or (SgIngredientes.Rows[SgIngredientes.Row].strings[2] = '') then begin

         ShowMessage('ERROR: Existe una o varias celdas sin información!.');
         ErrorFila:=True;
         Exit;

      end;

   end;

   if (Key in [VK_TAB]) and (SgIngredientes.Col = 7) then begin

      if (SgIngredientes.Rows[SgIngredientes.Row].strings[0] = '')
      or (SgIngredientes.Rows[SgIngredientes.Row].strings[1] = '')
      or (SgIngredientes.Rows[SgIngredientes.Row].strings[2] = '') then begin

         ShowMessage('ERROR: Existe una o varias celdas sin información!.');
         ErrorFila:=True;
         Exit;

      end;

   end;

   if (Key in [VK_TAB]) and (SgIngredientes.Col = 9) then begin

      if (SgIngredientes.Rows[SgIngredientes.Row].strings[0] = '')
      or (SgIngredientes.Rows[SgIngredientes.Row].strings[1] = '')
      or (SgIngredientes.Rows[SgIngredientes.Row].strings[2] = '') then begin

         ShowMessage('ERROR: Existe una o varias celdas sin información!.');
         ErrorFila:=True;
         Exit;

      end;

   end;

   if (Key in [VK_TAB]) and (SgIngredientes.Col = 6) then begin

      if (SgIngredientes.Rows[SgIngredientes.Row].strings[0] = '')
      or (SgIngredientes.Rows[SgIngredientes.Row].strings[1] = '')
      or (SgIngredientes.Rows[SgIngredientes.Row].strings[2] = '') then begin

         ShowMessage('ERROR: Existe una o varias celdas sin información!.');
         ErrorFila:=True;
         Exit;

      end;

      if SgIngredientes.Rows[SgIngredientes.Row].strings[6] <> '' then begin

         PorCentDescto := StrToFloat(SgIngredientes.Rows[SgIngredientes.Row].strings[6])/100;

         TotalDescto   := (StrToFloat(SgIngredientes.Rows[SgIngredientes.Row].strings[3])*PorCentDescto)*StrToFloat(SgIngredientes.Rows[SgIngredientes.Row].strings[2]);

         SgIngredientes.Rows[SgIngredientes.Row].strings[7] := FormatFloat('0.00', TotalDescto);

         vSubtotal := StrToFloat(SgIngredientes.Rows[SgIngredientes.Row].strings[5])-StrToFloat(SgIngredientes.Rows[SgIngredientes.Row].strings[7]);

         SgIngredientes.Rows[SgIngredientes.Row].strings[9] := FormatFloat('0.00', vSubtotal);

      end;

      CalcTotales;

   end;

   if (Key in [VK_TAB]) and (SgIngredientes.Col = 8) then begin

      if (SgIngredientes.Rows[SgIngredientes.Row].strings[0] = '')
      or (SgIngredientes.Rows[SgIngredientes.Row].strings[1] = '')
      or (SgIngredientes.Rows[SgIngredientes.Row].strings[2] = '') then begin

         ShowMessage('ERROR: Existe una o varias celdas sin información!.');
         ErrorFila:=True;
         Exit;

      end;

      if SgIngredientes.Rows[SgIngredientes.Row].strings[8] <> '' then begin

         vSubtotal := StrToFloat(SgIngredientes.Rows[SgIngredientes.Row].strings[5])
                     -StrToFloat(SgIngredientes.Rows[SgIngredientes.Row].strings[7])
                     +StrToFloat(SgIngredientes.Rows[SgIngredientes.Row].strings[8]);

         SgIngredientes.Rows[SgIngredientes.Row].strings[9]:=FormatFloat('0.00', vSubtotal);

      end;

      CalcTotales;

   end;

end;

procedure TFrmDetFacturaExenta.SGIngredientesKeyPress(Sender: TObject;
  var Key: Char);
var
  I, code, reduce: integer;
  Alineacion: TAlignment;
  suma, divi: real;
begin

   if   SgIngredientes.Row = 0
   then exit;

   Alineacion := taRightJustify;

   if   Key = chr(13)
   then Key := chr(0);

   if SgIngredientes.Col = 0 then begin

      if   not(Key in ['0' .. '9', chr(8)])
      then Key := chr(0);

   end
   else
   if SgIngredientes.Col = 2 then begin

      if   not(Key in ['0' .. '9', chr(8), '.'])
      then Key := chr(0);

   end
   else
   if SgIngredientes.Col = 3 then begin

      if   not(Key in ['0' .. '9', chr(8), '.'])
      then Key := chr(0);

   end
   else
   if SgIngredientes.Col = 4 then begin

      if   not(Key in ['0' .. '9', chr(8), chr(46)])
      then Key := chr(0);

   end
   else
   if SgIngredientes.Col = 5 then begin

      if   not(Key in ['0' .. '9', chr(8), chr(46)])
      then Key := chr(0);

   end
   else
   if SgIngredientes.Col = 6 then begin

      if   not(Key in ['0' .. '9', chr(8), chr(46)])
      then Key := chr(0);

   end
   else
   if SgIngredientes.Col = 7 then begin

      if   not(Key in ['0' .. '9', chr(8), chr(46)])
      then Key := chr(0);

   end
   else
   if SgIngredientes.Col = 8 then begin

      if   not(Key in ['0' .. '9', chr(8), chr(46)])
      then Key := chr(0);

   end
   else
   if SgIngredientes.Col = 9 then begin

      if   not(Key in ['0' .. '9', chr(8), chr(46)])
      then Key := chr(0);

   end;

   if (SgIngredientes.Col = 6) then begin

      if txtDescuentoTotal.Text <> '' then begin

         SgIngredientes.Cells[6, SgIngredientes.Row] := Trim(txtDescuentoTotal.Text);
         suma := 0;

         for I := 1 to SgIngredientes.RowCount - 1 do

         if (SgIngredientes.Cells[2, I] <> '') and (SgIngredientes.Cells[3, I] <> '') then begin

            suma:= suma + (StrToFloatdef(SgIngredientes.Cells[2, I], 0) * StrToFloatdef(SgIngredientes.Cells[3, I], 0));

            SgIngredientes.Cells[7, I] := Format('%12.2f', [StrToFloatdef(SgIngredientes.Cells[2, I],0) *
                                                            StrToFloatdef(SgIngredientes.Cells[3, I], 0) *
                                                           (StrToFloatdef(txtDescuentoTotal.Text, 0) / 100)]);

         end;

      end;

      if txtPesosTotal.Text <> '' then begin

         suma := 0;

         for I := 1 to SgIngredientes.RowCount - 1 do

         if   (SgIngredientes.Cells[2, I] <> '') and (SgIngredientes.Cells[3, I] <> '')
         then suma := suma + (StrToFloatdef(SgIngredientes.Cells[2, I], 0) * StrToFloatdef(SgIngredientes.Cells[3, I], 0));

         if   (suma <> 0)
         then divi := (StrToFloatdef(txtPesosTotal.Text, 0) * 100) / suma;

         for I := 1 to SgIngredientes.RowCount - 1 do

         if SgIngredientes.Cells[0, I] <> '' then begin

            SgIngredientes.Cells[6, I] := Format('%12.2f', [divi]);

            if   (SgIngredientes.Cells[2, I] <> '') and (SgIngredientes.Cells[3, I] <> '') and (SgIngredientes.Cells[6, I] <> '')
            then SgIngredientes.Cells[7, I]:=Format('%12.2f', [StrToFloatdef(SgIngredientes.Cells[5, I],0) * (divi / 100)]);

         end;

      end;

      if   (SgIngredientes.Cells[2, SgIngredientes.Row] = '0')
      or   (SgIngredientes.Cells[2, SgIngredientes.Row] = '0.00')
      or   (SgIngredientes.Cells[2, SgIngredientes.Row] = '0.')
      or   (SgIngredientes.Cells[2, SgIngredientes.Row] = '0.000')
      then SgIngredientes.Cells[2, SgIngredientes.Row] := '1';

      if   (SgIngredientes.Cells[3, SgIngredientes.Row] = '0')
      or   (SgIngredientes.Cells[3, SgIngredientes.Row] = '0.00')
      or   (SgIngredientes.Cells[3, SgIngredientes.Row] = '0.')
      or   (SgIngredientes.Cells[3, SgIngredientes.Row] = '0.000')
      then SgIngredientes.Cells[3, SgIngredientes.Row] := '1';

      if (txtDescuentoTotal.Text = '') and (txtPesosTotal.Text = '') and (Key = '') then begin

         if   SgIngredientes.Cells[6, SgIngredientes.Row] = ''
         then SgIngredientes.Cells[6, SgIngredientes.Row] := '0.00'
         else
         if   (SgIngredientes.Cells[2, SgIngredientes.Row] <> '')
         and  (SgIngredientes.Cells[3, SgIngredientes.Row] <> '')
         then SgIngredientes.Cells[7, SgIngredientes.Row] := Format('%12.2f',[
                                                             (StrToFloatdef(SgIngredientes.Cells[2, SgIngredientes.Row],0) *
                                                             StrToFloatdef(SgIngredientes.Cells[3, SgIngredientes.Row], 0)) *
                                                             StrToFloatdef(SgIngredientes.Cells[6, SgIngredientes.Row], 0) / 100]);

         if   SgIngredientes.Cells[7, SgIngredientes.Row] = ''
         then SgIngredientes.Cells[7, SgIngredientes.Row] := '0.00'
         else
         if   (SgIngredientes.Cells[2, SgIngredientes.Row] <> '')
         and  (SgIngredientes.Cells[3, SgIngredientes.Row] <> '')
         and  (Trim(SgIngredientes.Cells[2, SgIngredientes.Row]) <> '0.00')
         and  (Trim(SgIngredientes.Cells[3, SgIngredientes.Row]) <> '0.00')
         then SgIngredientes.Cells[6, SgIngredientes.Row] := Format('%12.2f',[(StrToFloatdef(SgIngredientes.Cells[7, SgIngredientes.Row], 0) * 100) /
                                                                              (StrToFloatdef(SgIngredientes.Cells[2, SgIngredientes.Row],0) *
                                                                               StrToFloatdef(SgIngredientes.Cells[3, SgIngredientes.Row], 0))]);

      end;

   end;

   if SgIngredientes.Col = 9 then begin

      if ((SgIngredientes.RowCount) = (SgIngredientes.Row + 1)) and (Not(ErrorFila)) then begin

         SgIngredientes.RowCount := SgIngredientes.RowCount + 1;
         SgIngredientes.Col := 0;
         SgIngredientes.Row := SgIngredientes.RowCount - 1;

         SgIngredientes.SetFocus;

         CalcTotales;

         SgIngredientes.Refresh;

         if   chkActivarCodigoBarra.Checked
         then txtCodigo.SetFocus;

      end;

   end;

end;

procedure TFrmDetFacturaExenta.SGIngredientesSelectCell(Sender: TObject; ACol,
  ARow: Integer; var CanSelect: Boolean);
var
  aux: real;
  I: integer;
  Alineacion: TAlignment;
begin

   Alineacion := taRightJustify;

   if (ARow = 0) then begin

      SgIngredientes.Options := SgIngredientes.Options - [goediting];
      exit;

   end;

   if   RowAnt = 0
   then RowAnt := 1;

   if tipo = 'Editar' then begin

      case ACol of

         0, 1:
         begin

            if   (SgIngredientes.Cells[ACol, ARow] <> '')
            then SgIngredientes.Options := [goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs]
            else SgIngredientes.Options := [goediting, goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];

         end

      else

         SgIngredientes.Options := [goediting, goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];

      end;

   end
   else begin

      case ACol of

         0: SgIngredientes.Options := [goediting, goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];
         1: SgIngredientes.Options := [goediting, goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];
         2: SgIngredientes.Options := [goediting, goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];
         3:
            if   CAMBIA_PRECIO
            then SgIngredientes.Options := [goediting, goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs]
            else SgIngredientes.Options := [goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];

         6: SgIngredientes.Options := [goediting, goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];
         7: SgIngredientes.Options := [goediting, goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];
         8: SgIngredientes.Options := [goediting, goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];
         10: SgIngredientes.Options := [goediting, goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];

      else

          SgIngredientes.Options := [goVertLine, goHorzLine, goFixedHorzLine, goFixedVertLine, goTabs];

      end;

   end;

   if  (ACol = 3) and (Trim(SgIngredientes.Cells[0, SgIngredientes.Row]) <> '')
   and (Trim(SgIngredientes.Cells[1, SgIngredientes.Row]) <> '')
   and (Trim(SgIngredientes.Cells[2, SgIngredientes.Row]) = '') then begin

      showmessage('Debe Ingresar una cantidad');
      SgIngredientes.SetFocus;
      SgIngredientes.Col := 1;
      exit;

   end;

end;

procedure TFrmDetFacturaExenta.txtDescuentoTotalExit(Sender: TObject);
var
  i:integer;
  suma:real;
begin

   if   txtDescuentoTotal.Text = ''
   then Exit;

   if strtoint(txtDescuentoTotal.Text) > 100 then begin

      showmessage('El descuento no puede ser superior a 100 %');
      txtDescuentoTotal.Text := '0';
      exit;

   end;

   if txtDescuentoTotal.Text <> '' then begin

      suma := 0;

      for I := 1 to SgIngredientes.RowCount - 1 do begin

         if (SgIngredientes.Cells[2, I] <> '') and (SgIngredientes.Cells[3, I] <> '') then begin

            SgIngredientes.Cells[6, I]:= Trim(txtDescuentoTotal.Text);
            suma := suma + (StrToFloatdef(SgIngredientes.Cells[2, I], 0) *
            StrToFloatdef(SgIngredientes.Cells[3, I], 0));

            // suma cantidad por precio
            SgIngredientes.Cells[7, I]:=Format('%12.2f', [StrToFloatdef(SgIngredientes.Cells[2, I],0)
                                                         *StrToFloatdef(SgIngredientes.Cells[3, I], 0)
                                                         *(StrToFloatdef(txtDescuentoTotal.Text, 0) / 100)]);

         end;

      end;

      for I := 1 to SgIngredientes.RowCount - 1 do

      if (SgIngredientes.Cells[5, I] <> '') and (SgIngredientes.Cells[7, I] <> '') then begin

         SgIngredientes.Cells[9, I] :=Format('%12.2f', [StrToFloatdef(SgIngredientes.Cells[5, I],0)
                                                       -StrToFloatdef(SgIngredientes.Cells[7, I],0)
                                                       +StrToFloatdef(SgIngredientes.Cells[8, I], 0)]);
      end;

   end;

   CalcTotales;

end;

procedure TFrmDetFacturaExenta.txtDescuentoTotalKeyPress(Sender: TObject;
  var Key: Char);
begin

   if not(Ord(Key) in [48 .. 57, 8]) then begin

      Key := chr(0);
      exit;

   end;

end;

procedure TFrmDetFacturaExenta.txtPesosTotalExit(Sender: TObject);
var
  divi,suma:real;
  i:integer;
begin

   if   txtPesosTotal.Text = ''
   then txtPesosTotal.Text := '0';

   if txtPesosTotal.Text <> '' then begin

      suma := 0;

      for I := 1 to SgIngredientes.RowCount - 1 do //suma total

      if   (SgIngredientes.Cells[2, I] <> '') and (SgIngredientes.Cells[3, I] <> '')
      then suma := suma + (StrToFloatdef(SgIngredientes.Cells[2, I], 0)*StrToFloatdef(SgIngredientes.Cells[3, I], 0));

      if   (suma <> 0)
      then divi := (StrToFloatdef(txtPesosTotal.Text, 0) * 100) / suma;

      for I := 1 to SgIngredientes.RowCount - 1 do begin

         if SgIngredientes.Cells[0, I] <> '' then begin

            SgIngredientes.Cells[6, I] := Format('%12.2f', [divi]);

            if   (SgIngredientes.Cells[2, I] <> '')
            and  (SgIngredientes.Cells[3, I] <> '')
            and  (SgIngredientes.Cells[6, I] <> '')
            then SgIngredientes.Cells[7, I]:=Format('%12.2f', [StrToFloatdef(SgIngredientes.Cells[5, I],0) * (divi / 100)]);

         end;

      end;

      for I := 1 to SgIngredientes.RowCount - 1 do

      if (SgIngredientes.Cells[5, I] <> '') and (SgIngredientes.Cells[7, I] <> '') then begin

         SgIngredientes.Cells[9, I] :=Format('%12.2f', [StrToFloatdef(SgIngredientes.Cells[5, I],0)
                                                       -StrToFloatdef(SgIngredientes.Cells[7, I],0)
                                                       +StrToFloatdef(SgIngredientes.Cells[8, I], 0)]);

      end;

   end;

   CalcTotales;

end;

procedure TFrmDetFacturaExenta.txtPesosTotalKeyPress(Sender: TObject;
  var Key: Char);
begin

   if not(Ord(Key) in [48 .. 57, 8]) then begin

      Key := chr(0);
      exit;

   end;

end;

end.
