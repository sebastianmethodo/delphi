unit UfrmNuevaGuia;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, Buttons, Db, DBTables, frmMGuiasSinOrden,
  ComCtrls, Sndkey32, DBCtrls, decgral, AdvObj, BaseGrid, AdvGrid, Vcl.ExtCtrls,
  ufrmutilitarios,
  Data.Win.ADODB;

type
  GuiaCloud = record
    id_articulo: string;
    cantidad: string;
  end;

  TfrmNuevaGuia = class(TForm)
    btn_Agrega: TBitBtn;
    btn_Elimina: TBitBtn;
    Label9: TLabel;
    btn_graba: TButton;
    Button2: TButton;
    GroupBox1: TGroupBox;
    Label11: TLabel;
    txt_codigo: TEdit;
    Label12: TLabel;
    txt_nombre: TEdit;
    Label13: TLabel;
    txt_rut: TEdit;
    txt_dv: TEdit;
    Label14: TLabel;
    txt_nguia: TEdit;
    Label1: TLabel;
    cbx_fecha: TDateTimePicker;
    Label10: TLabel;
    grpCodigoBarra: TGroupBox;
    chkActivarCodigoBarra: TCheckBox;
    lblCodigo: TLabel;
    txtCodigo: TEdit;
    btnEnter: TBitBtn;
    chkIngresarCantidad: TCheckBox;
    GroupBox2: TGroupBox;
    optDescuentoTotal: TRadioButton;
    optNinguno: TRadioButton;
    txtDescuentoTotal: TEdit;
    lblT: TLabel;
    Label18: TLabel;
    optPesosTotal: TRadioButton;
    Label19: TLabel;
    txtPesosTotal: TEdit;
    Label20: TLabel;
    GroupBox3: TGroupBox;
    optPesos: TRadioButton;
    optPorcentaje: TRadioButton;
    txtRecargo: TEdit;
    optNada: TRadioButton;
    Label21: TLabel;
    Label23: TLabel;
    Label25: TLabel;
    lbl_total: TLabel;
    lblImp1: TLabel;
    lblImp2: TLabel;
    lblTotal: TLabel;
    Label22: TLabel;
    Label24: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    txt_guia_recepcionada: TEdit;
    lbl_guia_recepcionada: TLabel;
    txt_id_guia_recepcionada: TEdit;
    txt_id_guia_original: TEdit;
    Label28: TLabel;
    chk_bcompra: TCheckBox;
    Label6: TLabel;
    Label7: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label15: TLabel;
    Label8: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    DS_bcompra: TDataSource;
    cbx_bcompra: TDBLookupComboBox;
    Button1: TButton;
    SG1: TStringGrid;
    Panel1: TPanel;
    Label29: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    TFlete: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    DataLocales: TDataSource;
    GroupBox4: TGroupBox;
    Label30: TLabel;
    qSS_qBCompra: TADOQuery;
    qSS_qBCompraid_bodega: TIntegerField;
    qSS_qBCompranombre: TWideStringField;
    procedure FormShow(Sender: TObject);
    procedure Inicializa;
    procedure BorraCeldas;
    procedure btn_AgregaClick(Sender: TObject);
    procedure btn_EliminaClick(Sender: TObject);
    procedure CalcTotales;
    procedure btn_grabaClick(Sender: TObject);
    procedure txt_nguiaKeyPress(Sender: TObject; var Key: Char);
    procedure SG1AfterEdit(Sender: TObject; col, row: Integer);
    procedure SG1KeyPress(Sender: TObject; var Key: Char);
    procedure Button2Click(Sender: TObject);
    procedure txt_codigoKeyPress(Sender: TObject; var Key: Char);
    procedure txt_codigoExit(Sender: TObject);
    procedure txt_nombreExit(Sender: TObject);
    procedure SG1SetEditText(Sender: TObject; ACol, ARow: Integer;
      const Value: String);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure chkActivarCodigoBarraClick(Sender: TObject);
    procedure btnEnterClick(Sender: TObject);
    procedure txtCodigoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure chkIngresarCantidadClick(Sender: TObject);
    procedure optDescuentoTotalClick(Sender: TObject);
    procedure optDescuentoIndividualClick(Sender: TObject);
    procedure optNingunoClick(Sender: TObject);
    procedure optPesosClick(Sender: TObject);
    procedure optPorcentajeClick(Sender: TObject);
    procedure optNadaClick(Sender: TObject);
    procedure txtDescuentoTotalKeyPress(Sender: TObject; var Key: Char);
    procedure optPesosTotalClick(Sender: TObject);
    procedure CargaDatos;
    procedure txtDescuentoTotalExit(Sender: TObject);
    procedure txtPesosTotalExit(Sender: TObject);
    procedure txtRecargoExit(Sender: TObject);
    procedure chk_bcompraClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    Procedure RecalculaArtGenerico(Const Id_Art_Hijo: string;
      Id_Art_Padre: string);
    procedure txt_nguiaExit(Sender: TObject);
    procedure SG1DrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect;
      State: TGridDrawState);
    procedure TabulaGrilla;
    procedure Button1Click(Sender: TObject);
    procedure SG1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure optDescuentoTotalExit(Sender: TObject);
    procedure SG1GetEditMask(Sender: TObject; ACol, ARow: Integer;
      var Value: string);
    procedure SG1Click(Sender: TObject);

  private
    { Private declarations }
    function ValidarNuevaGuia: boolean;
    function PPP(id_articulo: Integer; enstock: real; preciounit: real;
      cant: real): real;
  public
    { Public declarations }
    NuevoConBoton: boolean;
    articulos_salir: boolean;
  end;

var

  frmNuevaGuia: TfrmNuevaGuia;
  Pasando: boolean;
  FilPinta, ColPinta: Integer;
  GrillaCloud: Array [0 .. 500] of GuiaCloud;

implementation

uses DmBD, UFrmMArticulos, UFrmMProv, shared, Main, EasyCloud, UFrmRptGuiasD,
  FrmAlertaInvPausado;

{$R *.DFM}

var
  valido_tab, validomonto: boolean;

function NumOrga(NEnc: String): Integer;
var
  I, Num: Integer;
begin
  Num := 0;
  for I := 1 to Length(NEnc) do
    Num := Num + Ord(NEnc[I]);
  NumOrga := Num;
end;

// ******************************************************************//
procedure TfrmNuevaGuia.FormShow(Sender: TObject);
begin
  _FrmNuevaGuia := true;

  chk_bcompra.Checked := false;
  cbx_bcompra.Enabled := false;
  Pasando := true;
  Inicializa;
  ModuloBD.qSS.sql.clear;
  ModuloBD.qSS.sql.add
    ('SELECT max(cast(nguia as varchar)) as maxima FROM guia');
  ModuloBD.qSS.open;

  If (txt_guia_recepcionada.Visible = true) and
    (trim(txt_guia_recepcionada.text) <> '') then
  begin // carga datos de guia recepcionada por centralizador
    CargaDatos;
    TabulaGrilla;
  end;

  // CargaDatos;

  cbx_fecha.date := date();
  txt_codigo.SetFocus;

end;
// ******************************************************************//

procedure TfrmNuevaGuia.BorraCeldas;
var
  I: Integer;
begin
  For I := 0 to SG1.rowcount - 1 do
    SG1.Rows[I].clear;

  SG1.rowcount := 0;
end;

procedure TfrmNuevaGuia.CargaDatos;
var
  I: Integer;
  sql: string;
  Descto: string;
begin
  BorraCeldas;
  ModuloBD.qSS_Q1.sql.clear;
  ModuloBD.qSS_Q1.sql.add
    (' SELECT d.ID_GUIA,d.ID_ARTICULO,d.CANTIDAD,d.PRECIO,d.CANTIDAD2,d.PRECIO2,a.Nombre, `DESC_MONTO`, `RECARGO`, `RECARGO_MONTO` '
    + ' FROM detalle_guia d,articulo a' + ' WHERE d.id_guia = ' +
    txt_id_guia_recepcionada.text + ' AND ' + ' a.id_articulo=d.id_articulo');
  ModuloBD.qSS_Q1.open;

  SG1.rowcount := 0;
  Descto := '0.00';

  // ** RECUPERAR DESCUENTOS Y RECARGOS DE LA GUIA
  sql := 'SELECT desc_porcent, desc_monto, recargo_porcent, recargo_monto FROM guia WHERE id_guia = '''
    + txt_id_guia_recepcionada.text + '''';
  PQueryADO(ModuloBD.qSS, sql, 'o', 'Consulta descuento y recargo');
  if (ModuloBD.qSS.FieldByName('desc_porcent').AsString <> '') then
  begin
    optDescuentoTotal.Checked := true;
    txtDescuentoTotal.text := ModuloBD.qSS.FieldByName('desc_porcent').AsString;
    Descto := ModuloBD.qSS.FieldByName('desc_porcent').AsString;
  end;
  if (ModuloBD.qSS.FieldByName('desc_monto').AsString <> '') then
  begin
    optPesosTotal.Checked := true;
    txtPesosTotal.text := ModuloBD.qSS.FieldByName('desc_monto').AsString;
  end;
  if (ModuloBD.qSS.FieldByName('recargo_porcent').AsString <> '') then
  begin
    optPorcentaje.Checked := true;
    txtRecargo.text := ModuloBD.qSS.FieldByName('recargo_porcent').AsString;
  end;
  if (ModuloBD.qSS.FieldByName('recargo_monto').AsString <> '') then
  begin
    optPesos.Checked := true;
    txtRecargo.text := ModuloBD.qSS.FieldByName('recargo_monto').AsString;
  end;
  // ** fin recuperar descuentos

  for I := 0 to 500 do
  begin
    GrillaCloud[I].id_articulo := '';
    GrillaCloud[I].cantidad := '';
  end;

  I := 0;
  While not ModuloBD.qSS_Q1.Eof do
  begin
    SG1.Cells[0, SG1.rowcount - 1] :=
      trim(ModuloBD.qSS_Q1.FieldByName('id_articulo').AsString);
    SG1.Cells[1, SG1.rowcount - 1] :=
      trim(ModuloBD.qSS_Q1.FieldByName('Nombre').AsString);
    SG1.Cells[2, SG1.rowcount - 1] :=
      Format('%12.2f', [ModuloBD.qSS_Q1.FieldByName('Cantidad').asfloat]);
    SG1.Cells[3, SG1.rowcount - 1] :=
      Format('%12.2f', [ModuloBD.qSS_Q1.FieldByName('Precio').asfloat]);
    SG1.Cells[4, SG1.rowcount - 1] :=
      Format('%12.2f', [ModuloBD.qSS_Q1.FieldByName('Cantidad2').asfloat]);
    SG1.Cells[5, SG1.rowcount - 1] :=
      Format('%12.2f', [ModuloBD.qSS_Q1.FieldByName('Precio2').asfloat]);
    SG1.Cells[6, SG1.rowcount - 1] := Descto;
    SG1.Cells[7, SG1.rowcount - 1] :=
      Format('%12.2f', [ModuloBD.qSS_Q1.FieldByName('desc_monto').asfloat]);
    SG1.Cells[8, SG1.rowcount - 1] :=
      Format('%12.2f', [ModuloBD.qSS_Q1.FieldByName('recargo_monto').asfloat]);

    If (ModuloBD.qSS_Q1.FieldByName('Cantidad').asfloat <> 0) or
      (ModuloBD.qSS_Q1.FieldByName('Precio').asfloat <> 0) then
    begin

    end
    else
    begin
    end;

    GrillaCloud[I].id_articulo :=
      trim(ModuloBD.qSS_Q1.FieldByName('id_articulo').AsString);
    GrillaCloud[I].cantidad :=
      trim(Format('%12.2f', [ModuloBD.qSS_Q1.FieldByName('Cantidad2')
      .asfloat]));

    ModuloBD.qSS_Q1.Next;
    I := I + 1;
    If not ModuloBD.qSS_Q1.Eof then
      SG1.rowcount := SG1.rowcount + 1;

  end;

  ModuloBD.qSS_Q1.sql.clear;
  ModuloBD.qSS_Q1.sql.add
    (' SELECT p.id_proveedor, p.nombre, p.rut, p.dv, g.fecha, g.id_mov FROM  guia g left join proveedor p on (g.id_proveedor=p.id_proveedor) '
    + ' WHERE g.id_guia = ' + txt_id_guia_recepcionada.text + '  ' + ' ');
  ModuloBD.qSS_Q1.open;

  If not ModuloBD.qSS_Q1.Eof then
  begin
    txt_codigo.text := ModuloBD.qSS_Q1.FieldByName('id_proveedor').AsString;
    txt_nombre.text := ModuloBD.qSS_Q1.FieldByName('nombre').AsString;
    txt_rut.text := ModuloBD.qSS_Q1.FieldByName('rut').AsString;
    txt_dv.text := ModuloBD.qSS_Q1.FieldByName('dv').AsString;
    cbx_fecha.date := ModuloBD.qSS_Q1.FieldByName('fecha').asdatetime;
  end;

  CalcTotales;

  // ------- copiar en sg2 el contenido de sg1
  Application.ProcessMessages;

end;

procedure TfrmNuevaGuia.TabulaGrilla;
var
  I: Integer;
begin

  for I := 1 to SG1.rowcount do
  begin
    SG1.Refresh;
    if (SG1.Cells[0, I] <> '') then
    begin
      SendKeys('{TAB}', false);
      SG1.Cells[0, I];
      SendKeys('{TAB}', false);
      SG1.Cells[1, I];
      SendKeys('{TAB}', false);
      SG1.Cells[2, I];
      SendKeys('{TAB}', false);
      SG1.Cells[3, I];
      SendKeys('{TAB}', false);
      SG1.Cells[4, I];
      SendKeys('{TAB}', false);
      SG1.Cells[5, I];
      SendKeys('{TAB}', false);
      SG1.Cells[6, I];
      SendKeys('{TAB}', false);
      SG1.Cells[7, I];
      SendKeys('{TAB}', false);
      SG1.Cells[8, I];
      SendKeys('{TAB}', false);
      SG1.Cells[9, I];
      SendKeys('{TAB}', false);
      SG1.Cells[10, I];
    end;
    SG1.Refresh;
  end;
end;

procedure TfrmNuevaGuia.CalcTotales;
var
  J, I: Integer;
  total: real;
  suma, resu: real;
  porcentaje: string;
  ila, Iva, cantidad, precio, FleteU, sumaimp1, sumaimp2, impuesto, SubTotal,
    recargo, impuesto2, cant, punit, desc, fleteT: real;
  Desc_total, recargo_total, total_neto, total_iva, total_ila, Ttotal, totflete,
    fleteg, descg, pdescg: real;
  sql, s: string;

begin
  { Iva := 0.0;
    ila := 0.0;
    SubTotal := 0.0;
    J := 0;

    for J := 0 to SG1.rowcount - 1 do
    begin
    if (SG1.Cells[0, J] <> '') and (SG1.Cells[4, J] <> '') and
    (SG1.Cells[5, J] <> '') then
    begin

    // BY HSB
    if SG1.Cells[6, J] = '' then
    SG1.Cells[6, J] := '0.00';
    if SG1.Cells[7, J] = '' then
    SG1.Cells[7, J] := '0.00';
    if SG1.Cells[8, J] = '' then
    SG1.Cells[8, J] := '0.00';

    s := 'Select impuesto1,impuesto2,flete from articulo where id_articulo=' +
    SG1.Cells[0, J];
    ModuloBD.qSS_Q1.Close;
    ModuloBD.qSS_Q1.sql.clear;
    ModuloBD.qSS_Q1.sql.add(s);
    ModuloBD.qSS_Q1.open;

    if SG1.Cells[6, J] = '' then
    SG1.Cells[7, J] := '0'
    Else
    SG1.Cells[7, J] := Format('%12.2f',
    [((StrToFloat(SG1.Cells[4, J]) * StrToFloat(SG1.Cells[5, J])) / 100) *
    StrToFloat(SG1.Cells[6, J])]);

    if SG1.Cells[7, J] = '' then
    desc := 0.00
    Else
    desc := StrToFloat(SG1.Cells[7, J]);

    suma := 0.00;

    // BY HSB calculo desc en $
    if (trim(txtPesosTotal.text) <> '') and (optPesosTotal.Checked) then
    begin
    for I := 0 to SG1.rowcount - 1 do
    begin
    if (SG1.Cells[4, I] <> '') and (SG1.Cells[0, I] <> '') then
    begin
    cantidad := StrToFloat(SG1.Cells[4, I]);

    if trim(SG1.Cells[5, I]) = '' then
    precio := 0.00
    Else
    precio := StrToFloat(SG1.Cells[5, I]);

    suma := suma + (cantidad * precio);
    end;
    end; // Fin FOR

    Desc_total := StrToFloat(txtPesosTotal.text) / suma;
    for I := 0 to SG1.rowcount - 1 do
    if (SG1.Cells[4, I] <> '') and (SG1.Cells[5, I] <> '') then
    SG1.Cells[7, I] :=
    Format('%12.2f',
    [(StrToFloat(SG1.Cells[4, I]) * StrToFloat(SG1.Cells[5, I])) *
    (Desc_total)]);

    if SG1.Cells[7, J] <> '' then
    desc := StrToFloat(SG1.Cells[7, J])
    Else
    desc := 0.00;
    end; // FIN if
    /// /////////////////////////////////////////////////////////////////////////////////

    // BY HSB calculo desc por %
    if (trim(txtDescuentoTotal.text) <> '') and (optDescuentoTotal.Checked)
    then
    begin
    for I := 0 to SG1.rowcount - 1 do
    begin
    SG1.Cells[6, I] := Format('%12.2f',
    [StrToFloat(txtDescuentoTotal.text)]);

    Desc_total := StrToFloat(txtDescuentoTotal.text) / 100;
    // for I := 0 to SG1.rowcount - 1 do
    // if (SG1.Cells[2, I] <> '') and (SG1.Cells[3, I] <> '') then
    if (SG1.Cells[4, I] <> '') and (SG1.Cells[5, I] <> '') then
    SG1.Cells[7, I] :=
    Format('%12.2f',
    [(StrToFloat(SG1.Cells[4, I]) * StrToFloat(SG1.Cells[5, I])) *
    (Desc_total)]);

    end;

    if SG1.Cells[7, j] <> '' then
    desc := StrToFloat(SG1.Cells[7, j])
    Else
    desc := 0.00;
    end; // Fin IF

    /// ///////////////////////////////////////////////////////////////////////////////////
    if (trim(txtRecargo.text) <> '') and (optPesos.Checked) then
    begin
    for I := 0 to SG1.rowcount - 1 do
    begin
    if (SG1.Cells[4, I] <> '') and (SG1.Cells[0, I] <> '') then
    begin
    cantidad := StrToFloat(SG1.Cells[4, I]);

    if trim(SG1.Cells[5, I]) = '' then
    precio := 0.00
    Else
    precio := StrToFloat(SG1.Cells[5, I]);

    suma := suma + (cantidad * precio);
    end;
    end; // Fin FOR

    recargo_total := StrToFloat(txtRecargo.text) / suma;
    for I := 0 to SG1.rowcount - 1 do
    if (SG1.Cells[4, I] <> '') and (SG1.Cells[5, I] <> '') then
    SG1.Cells[8, I] :=
    Format('%12.2f',
    [(StrToFloat(SG1.Cells[4, I]) * StrToFloat(SG1.Cells[5, I])) *
    (recargo_total)]);
    end; // FIN if

    if (trim(txtRecargo.text) <> '') and (optPorcentaje.Checked) then
    begin
    recargo_total := StrToFloat(txtRecargo.text) / 100;
    for I := 0 to SG1.rowcount - 1 do
    if (SG1.Cells[2, I] <> '') and (SG1.Cells[3, I] <> '') then
    SG1.Cells[8, I] :=
    Format('%12.2f',
    [(StrToFloat(SG1.Cells[4, I]) * StrToFloat(SG1.Cells[5, I])) *
    (recargo_total)]);
    end; // Fin IF

    if SG1.Cells[8, J] <> '' then
    recargo := StrToFloat(SG1.Cells[8, J])
    Else
    recargo := 0.00;

    impuesto := ModuloBD.qSS_Q1.FieldByName('impuesto1').asfloat / 100;
    impuesto2 := ModuloBD.qSS_Q1.FieldByName('impuesto2').asfloat / 100;

    if trim(SG1.Cells[5, J]) = '' then
    SG1.Cells[5, J] := '0.0';

    if trim(SG1.Cells[10, J]) = '' then
    SG1.Cells[10, J] := '0.0';

    /// CANTIDAD * PRECIO MENOS DESCUENTO
    SubTotal := (StrToFloat(SG1.Cells[4, J]) * StrToFloat(SG1.Cells[5,
    J])) - desc;
    Iva := (SubTotal + recargo + StrToFloat(SG1.Cells[10, J])) * impuesto;
    ila := (SubTotal) * impuesto2;
    /// TOTAl (PRECIO+DESCUENTO) + RECARGO

    // BY HSB
    SG1.Cells[11, J] := Format('%12.2f', [(SubTotal + recargo)]);

    //      SG1.Cells[11, J] := Format('%12.2f',
    //        [(SubTotal + StrToFloat(SG1.Cells[10, J]))]);

    total_neto := total_neto + SubTotal + recargo;
    total_iva := total_iva + Iva;
    total_ila := total_ila + ila;
    totflete := totflete + StrToFloat(SG1.Cells[10, J]);
    Ttotal := total_neto + total_iva + total_ila + totflete;

    end;
    end;
    lblT.Caption := Format('%12.2f', [total_neto]);
    lbl_total.Caption := Format('%12.2m', [total_neto]);
    TFlete.Caption := Format('%12.2m', [totflete]);
    lblImp1.Caption := Format('%12.2m', [total_iva]);
    lblImp2.Caption := Format('%12.2m', [total_ila]);
    lblTotal.Caption := Format('%12.2m',
    [total_neto + total_iva + total_ila + totflete]); }

  Iva := 0.0;
  ila := 0.0;
  SubTotal := 0.0;
  J := 0;

  for J := 0 to SG1.rowcount - 1 do
  begin

    if (SG1.Cells[0, J] <> '') and (SG1.Cells[4, J] <> '') and
      (SG1.Cells[5, J] <> '') then
    begin

      s := 'Select impuesto1,impuesto2,flete from articulo where id_articulo=' +
        SG1.Cells[0, J];
      ModuloBD.qSS_Q1.Close;
      ModuloBD.qSS_Q1.sql.clear;
      ModuloBD.qSS_Q1.sql.add(s);
      ModuloBD.qSS_Q1.open;

      if SG1.Cells[6, J] = '' then
        SG1.Cells[7, J] := '0'
      Else
        SG1.Cells[7, J] := Format('%12.2f',
          [((StrToFloat(SG1.Cells[4, J]) * StrToFloat(SG1.Cells[5, J])) / 100) *
          StrToFloat(SG1.Cells[6, J])]);

      if SG1.Cells[7, J] = '' then
        desc := 0.00
      Else
        desc := StrToFloat(SG1.Cells[7, J]);

      suma := 0.00;
      if (trim(txtRecargo.text) <> '') and (optPesos.Checked) then
      begin
        for I := 0 to SG1.rowcount - 1 do
        begin
          if (SG1.Cells[4, I] <> '') and (SG1.Cells[0, I] <> '') then
          begin
            cantidad := StrToFloat(SG1.Cells[4, I]);

            if trim(SG1.Cells[5, I]) = '' then
              precio := 0.00
            Else
              precio := StrToFloat(SG1.Cells[5, I]);

            suma := suma + (cantidad * precio);
          end;
        end; // Fin FOR

        recargo_total := StrToFloat(txtRecargo.text) / suma;
        for I := 0 to SG1.rowcount - 1 do
          if (SG1.Cells[4, I] <> '') and (SG1.Cells[5, I] <> '') then
            SG1.Cells[8, I] :=
              Format('%12.2f',
              [(StrToFloat(SG1.Cells[4, I]) * StrToFloat(SG1.Cells[5, I])) *
              (recargo_total)]);
      end; // FIN if

      if (trim(txtRecargo.text) <> '') and (optPorcentaje.Checked) then
      begin
        recargo_total := StrToFloat(txtRecargo.text) / 100;
        for I := 0 to SG1.rowcount - 1 do
          if (SG1.Cells[2, I] <> '') and (SG1.Cells[3, I] <> '') then
            SG1.Cells[8, I] :=
              Format('%12.2f',
              [(StrToFloat(SG1.Cells[4, I]) * StrToFloat(SG1.Cells[5, I])) *
              (recargo_total)]);
      end; // Fin IF

      if SG1.Cells[8, J] <> '' then
        recargo := StrToFloat(SG1.Cells[8, J])
      Else
        recargo := 0.00;

      impuesto := ModuloBD.qSS_Q1.FieldByName('impuesto1').asfloat / 100;
      impuesto2 := ModuloBD.qSS_Q1.FieldByName('impuesto2').asfloat / 100;

      if trim(SG1.Cells[5, J]) = '' then
        SG1.Cells[5, J] := '0.0';

      if trim(SG1.Cells[10, J]) = '' then
        SG1.Cells[10, J] := '0.0';

      /// CANTIDAD * PRECIO MENOS DESCUENTO
      SubTotal := (StrToFloat(SG1.Cells[4, J]) * StrToFloat(SG1.Cells[5,
        J])) - desc;
      Iva := (SubTotal + recargo + StrToFloat(SG1.Cells[10, J])) * impuesto;
      ila := (SubTotal) * impuesto2;
      /// TOTAl (PRECIO+DESCUENTO) + RECARGO
      {
        Comentado, porque no mostraba bien el calculo
        09/11/2020
        by A.N.
      }
      // SG1.Cells[11,J]:=Format('%12.2f',[(SubTotal+StrToFloat(SG1.Cells[10,J]))]);

      total_neto := total_neto + SubTotal + recargo;
      total_iva := total_iva + Iva;
      total_ila := total_ila + ila;
      totflete := totflete + StrToFloat(SG1.Cells[10, J]);
      Ttotal := total_neto + total_iva + total_ila + totflete;

    end;
  end;
  lblT.Caption := Format('%12.2f', [total_neto]);
  lbl_total.Caption := Format('%12.2m', [total_neto]);
  TFlete.Caption := Format('%12.2m', [totflete]);
  lblImp1.Caption := Format('%12.2m', [total_iva]);
  lblImp2.Caption := Format('%12.2m', [total_ila]);
  lblTotal.Caption := Format('%12.2m',
    [total_neto + total_iva + total_ila + totflete]);

end;

procedure TfrmNuevaGuia.Inicializa;
begin

  SG1.ColWidths[0] := 40;
  SG1.ColWidths[1] := 310;
  SG1.ColWidths[2] := -1;
  SG1.ColWidths[3] := -1;
  SG1.ColWidths[4] := 60;
  SG1.ColWidths[5] := 60;
  SG1.ColWidths[6] := 60;
  SG1.ColWidths[7] := 60;
  SG1.ColWidths[8] := 60;

  if USA_FLETE = true then
  begin
    SG1.ColWidths[9] := 60;
    SG1.ColWidths[10] := 60;
  end
  else
  begin
    Label3.Visible := false;
    Label5.Visible := false;
    Label8.Left := 672;
    SG1.ColWidths[9] := -1;
    SG1.ColWidths[10] := -1;
    Label30.Left := 735;
  end;
  SG1.ColWidths[11] := 80;

  BorraCeldas;
end;

procedure TfrmNuevaGuia.btn_AgregaClick(Sender: TObject);
begin

  NuevoConBoton := true;
  Application.CreateForm(TFrmMArticulos, FrmMArticulos);
  FrmMArticulos.chkActivos.Visible := false;
  FrmMArticulos.ShowModal;
end;

// ****************************************************************************//
procedure TfrmNuevaGuia.btn_EliminaClick(Sender: TObject);
var
  I: Integer;
begin

  FilPinta := -1;
  ColPinta := -1;
  SG1.Repaint;

  If (trim(SG1.Cells[2, SG1.row]) = '0.00') and
    (trim(SG1.Cells[3, SG1.row]) = '0.00') or (trim(SG1.Cells[0, SG1.row]) = '')
  then
  begin
    for I := SG1.row to SG1.rowcount - 1 do
      SG1.Rows[I] := SG1.Rows[I + 1];
    if SG1.rowcount > 1 then
      SG1.rowcount := SG1.rowcount - 1;
  end;

  // SI ES LA ULTIMA FILA Y NO TIENE NADA DEJAMOS EN CERO EL TOTAL
  if (SG1.rowcount = 1) and (SG1.Cells[0, 1] = '') then
  begin
    lblT.Caption := '0';
    // primero los dejamos en cero por si se está eliminando filas
    lbl_total.Caption := '0.00';
    lblImp1.Caption := '0.00';
    lblImp2.Caption := '0.00';
    lblTotal.Caption := '0.00';
  end;
  CalcTotales;

end;

// ****************************************************************************//
function TfrmNuevaGuia.ValidarNuevaGuia: boolean;
var
  I: Integer;
begin
  result := false;
  If (trim(txt_codigo.text) = '') or (trim(txt_nombre.text) = '') then
  begin
    showmessage('Falta el proveedor');
    txt_codigo.text := '';
    txt_nombre.text := '';
    txt_codigo.SetFocus;
    exit;
  end;

  If (trim(txt_nguia.text) = '') then
  begin
    showmessage('Falta el Nº de Guia');
    txt_nguia.SetFocus;
    exit;
  end;

  If (trim(SG1.Cells[0, 0]) = '') then
  begin
    showmessage('No se han indicado articulos.');
    SG1.row := 0;
    SG1.col := 0;
    SG1.SetFocus;
    exit;
  end;

  For I := 0 to SG1.rowcount - 1 do
  begin
    If trim(SG1.Cells[0, I]) <> '' then
    begin
      If (trim(SG1.Cells[4, I]) = '') or (StrToFloat(SG1.Cells[4, I]) = 0) then
      begin
        // Showmessage('Campo en blanco, ingrese algun valor.');
        showmessage('El campo debe ser mayor que cero'); // Alejandra
        SG1.row := I;
        SG1.col := 4;
        SG1.SetFocus;
        exit;
      end;

      If (trim(SG1.Cells[5, I]) = '') or (StrToFloat(SG1.Cells[5, I]) = 0) then
      begin
        // Showmessage('Campo en blanco, ingrese algun valor.');
        showmessage('El campo debe ser mayor que cero'); // Alejandra
        SG1.row := I;
        SG1.col := 5;
        SG1.SetFocus;
        exit;
      end;
    end;
  end;

  result := true;
end;

// ****************************************************************************//
procedure TfrmNuevaGuia.btn_grabaClick(Sender: TObject);
var
  I, id_guia, id_mov: Integer;
  id_operador, aux5, aux, aux6, s: string;
  aux2, aux3, aux4, invxcompra: real;
  suma, resu: real;
  DescuentoPorcentaje, DescuentoPesos, RecargoPorcentaje, RecargoPesos: string;
  desc, reca: string;
  precioPonderado: real;
  saldoArt, stockartant, cant_articulo, costoArt, TSaldoartAntCostoArtAnt,
    TSaldoartAnt, CostoArtAnt, PUnitCompra, TSaldoArt: real;
  id_articulo: Integer;
  vaimp1, vaimp2, imp1, imp2, impuesto_temporal: real;
  id_guia_origen, Id_articulo_padre, ID_GuiaTxt: string;
  todobien, sqlOK, ExisteDid: boolean;
  fila: Integer;
  BodegaMerma: string;
  id_turno: Integer;
  IdDid, DetalleDid, RespDID: string;
  CantDidArt, TotalDid, ValorFlete, CPPflete: real;
  Ws_Did, WS_RecibeGuia: webServicePortType;
  IdLocal, NombreLocal, RutLocal, IdOrden: string;
  KeyLocal: Integer;
  Fecha_venc, dia, mes, anno: String;
begin

  if USA_PAUSA_INVENTARIO then
  Begin
    s := 'select cierre_iniciado from conf_sistema';
    ModuloBD.qSS_Qtransformacion.Close;
    ModuloBD.qSS_Qtransformacion.sql.clear;
    ModuloBD.qSS_Qtransformacion.sql.add(s);
    ModuloBD.qSS_Qtransformacion.open;

    if ModuloBD.qSS_Qtransformacion.FieldByName('cierre_iniciado').AsInteger = 1
    then
    begin
      Application.CreateForm(TUFrmAlertaInvPausado, UFrmAlertaInvPausado);
      UFrmAlertaInvPausado.ShowModal;
      UFrmAlertaInvPausado.Destroy;
      exit;
    end;
  End;
  frmMGuiaSinOrden.buscador.text := '';

  // TabulaGrilla;
  CalcTotales;
  sqlOK := true; // ----------alejandra commit

  if validomonto = true then
  begin
    showmessage('Error en el descuento');
    btn_graba.Enabled := true;
    validomonto := false;
    exit;
  end;

  If not ValidarNuevaGuia then
    exit;

  if MessageDlg('EL ACTUAL DOCUMENTO ESTA VALORIZADO EN:' + #13#13 + ' $' +
    lblTotal.Caption + '. ¿ESTA CORRECTO?', mtConfirmation, [mbYes, mbNo], 0) = mrNo
  then
    exit;

  // Validación número de guía
  if trim(txt_nguia.text) <> '' then
  begin
    s := 'select nguia from guia where id_proveedor = ' + trim(txt_codigo.text)
      + ' and nguia = ' + trim(txt_nguia.text) +
      ' and id_guiacentralizador is NULL';
    PQueryADO(ModuloBD.qSS, s, 'o', 'Consultando Nº guia si existe');
    if not ModuloBD.qSS.Eof then
    begin
      showmessage
        ('El número de Guia ya existe para este proveedor, favor cambielo');
      txt_nguia.text := '';
      txt_nguia.SetFocus;
      exit;
    end;
  end;
  if trim(txt_nguia.text) = '' then
  begin
    showmessage('Debe ingresar número de Guia, favor ingresar');
    exit;
  end;

  // -------------------------

  if chk_bcompra.Checked then
  begin
    if trim(cbx_bcompra.text) = '' then
    begin
      showmessage('Bodega de Compra inválida');
      cbx_bcompra.SetFocus;
      exit;
    end;

  end;

  if (optDescuentoTotal.Checked = true) and (txtDescuentoTotal.text = '') then
  begin
    showmessage('¡Complete descuento total!');
    txtDescuentoTotal.SetFocus;
    exit;
  end;

  if (optPesosTotal.Checked = true) and (txtPesosTotal.text = '') then
  begin
    showmessage('¡Complete pesos total!');
    txtPesosTotal.SetFocus;
    exit;
  end;
  Pasando := false;
  for I := 0 to SG1.rowcount - 1 do
  begin
    if ((SG1.Cells[6, I] = '') or (SG1.Cells[7, I] = '') or
      (SG1.Cells[8, I] = '') or (SG1.Cells[11, I] = '')) and
      (SG1.Cells[0, I] <> '') then
    begin
      showmessage('¡Complete los datos de los artículos!');
      exit;
    end;
  end;

  if chk_bcompra.Checked then
  begin
    if Application.messagebox(pchar('¿ESTA SEGURO USAR LA BODEGA DE COMPRA ' +
      cbx_bcompra.text + '?'), 'CONFIRME', MB_OKCANCEL) = ID_CANCEL then
      exit;
  end;

  Application.ProcessMessages;

  // Limpia los caption
  lbl_total.Caption := StringReplace(lbl_total.Caption, ',', '',
    [rfReplaceAll]);
  lbl_total.Caption := StringReplace(lbl_total.Caption, '$', '',
    [rfReplaceAll]);
  lbl_total.Caption := trim(lbl_total.Caption);

  TFlete.Caption := StringReplace(TFlete.Caption, ',', '', [rfReplaceAll]);
  TFlete.Caption := StringReplace(TFlete.Caption, '$', '', [rfReplaceAll]);
  TFlete.Caption := trim(TFlete.Caption);

  lblImp1.Caption := StringReplace(lblImp1.Caption, ',', '', [rfReplaceAll]);
  lblImp1.Caption := StringReplace(lblImp1.Caption, '$', '', [rfReplaceAll]);
  lblImp1.Caption := trim(lblImp1.Caption);

  lblImp2.Caption := StringReplace(lblImp2.Caption, ',', '', [rfReplaceAll]);
  lblImp2.Caption := StringReplace(lblImp2.Caption, '$', '', [rfReplaceAll]);
  lblImp2.Caption := trim(lblImp2.Caption);

  lblTotal.Caption := StringReplace(lblTotal.Caption, ',', '', [rfReplaceAll]);
  lblTotal.Caption := StringReplace(lblTotal.Caption, '$', '', [rfReplaceAll]);
  lblTotal.Caption := trim(lblTotal.Caption);
  // ------------------

  DescuentoPorcentaje := txtDescuentoTotal.text;
  DescuentoPesos := txtPesosTotal.text;
  if optPorcentaje.Checked = true then
    RecargoPorcentaje := txtRecargo.text
  else
    RecargoPorcentaje := '';

  if optPesos.Checked = true then
    RecargoPesos := txtRecargo.text
  else
    RecargoPesos := '';

  If (trim(txt_guia_recepcionada.text) <> '') and
    (txt_guia_recepcionada.Visible = true) then
    id_guia_origen := txt_id_guia_original.text
  else
    id_guia_origen := '';

  // Validación para impedir doble entrada de un articulo en la grilla
  for I := 0 to SG1.rowcount - 1 do
  begin
    // Showmessage(SG1.Cells[0,i]);
    if trim(SG1.Cells[0, I]) <> '' then
      for fila := I + 1 to SG1.rowcount - 1 do
      begin
        // Showmessage(SG1.Cells[0,fila]);
        if trim(SG1.Cells[0, fila]) <> '' then
          if (StrToInt(SG1.Cells[0, I]) = StrToInt(SG1.Cells[0, fila])) then
          begin
            exit;
          end;
      end;
  end;

  if txt_id_guia_original.text = '' then
  begin

    { PQueryADO(ModuloBD.qSS_Q1,'begin','e','transac guia'); }

    // GRABAR EN TABLA GUIA
    if FnExistenGuias > 0 then
    begin
      NuevoId := false;
      s := 'INSERT INTO guia (' +
        ' NGUIA,FECHA,ESTADO,id_proveedor,id_mov,ESTADO2,Fecha_sistema,DESC_PORCENT,'
        + ' DESC_MONTO,RECARGO_PORCENT,RECARGO_MONTO,fletetotal,ID_GUIA_ORIGEN) VALUES ('
        + ' ''' + txt_nguia.text + ''',' + ' ''' + fechabd(cbx_fecha.date) +
        ''',' + ' ''S'',' + ' ''' + txt_codigo.text + ''',' + ' null,' +
        ' ''1'',' + ' ''' + fechabd(date) + ''',' +
        StrOKOrNull(DescuentoPorcentaje) + ',' + StrOKOrNull(DescuentoPesos) +
        ',' + StrOKOrNull(RecargoPorcentaje) + ',' + StrOKOrNull(RecargoPesos) +
        ',' + TFlete.Caption + ',' + StrOKOrNull(id_guia_origen) + ')';
    end
    else
    begin
      NuevoId := true;

      if txt_nguia.text = '' then
      begin
        Application.Title := 'Advertencia';
        showmessage('Existe un problema al guardar la Guia');
        exit;
      end;

      s := 'INSERT INTO guia (NGUIA,FECHA,ESTADO,id_proveedor,id_mov,ESTADO2,Fecha_sistema,DESC_PORCENT,'
        + ' DESC_MONTO,RECARGO_PORCENT,RECARGO_MONTO,fletetotal,ID_GUIA_ORIGEN) VALUES ('
        + ' ''' + txt_nguia.text + ''',' + ' ''' + fechabd(cbx_fecha.date) +
        ''',' + ' ''S'',' + ' ''' + txt_codigo.text + ''',' + ' null,' +
        ' ''1'',' + ' ''' + fechabd(date) + ''',' +
        StrOKOrNull(DescuentoPorcentaje) + ',' + StrOKOrNull(DescuentoPesos) +
        ',' + StrOKOrNull(RecargoPorcentaje) + ',' + StrOKOrNull(RecargoPesos) +
        ',' + TFlete.Caption + ',' + StrOKOrNull(id_guia_origen) + ')';
    end;

    sqlOK := PQueryADO(ModuloBD.qSS_Q1, s, 'e', 'Ingresando guía sin orden');
    // ------- alejandra commit

    // Obteniendo ID_GUIA....
    s := 'SELECT @@IDENTITY AS ultimo';
    PQueryADO(ModuloBD.qSS, s, 'o', 'Obteniendo ultimo ID_GUIA');
    ID_GuiaTxt := ModuloBD.qSS.FieldByName('ultimo').AsString;

    If (trim(txt_guia_recepcionada.text) <> '') and
      (txt_guia_recepcionada.Visible = true) then
    begin
      sqlOK := PQueryADO(ModuloBD.qSS_Q1, 'DELETE FROM guia WHERE id_guia=''' +
        txt_id_guia_recepcionada.text + '''', 'e', 'borrando guia original');
      sqlOK := PQueryADO(ModuloBD.qSS_Q1,
        'DELETE FROM detalle_guia WHERE id_guia=''' +
        txt_id_guia_recepcionada.text + '''', 'e', 'borrando guia original');
    end;

    sqlOK := PQueryADO(ModuloBD.qSS_Q1,
      'DELETE FROM detalle_guia WHERE id_guia=''' + ID_GuiaTxt + '''', 'e',
      'Ingresando guia sin orden');

    // GRABAR EN DETALLE_GUIA
    For I := 0 to SG1.rowcount - 1 do
      if trim(SG1.Cells[0, I]) <> '' then
      begin
        if (trim(SG1.Cells[7, I]) <> '0.00') then
          desc := SG1.Cells[7, I]
        else
          desc := '0';

        if (trim(SG1.Cells[8, I]) <> '0.00') then
          reca := SG1.Cells[8, I]
        else
          reca := '0';

        FormatSettings.ShortDateFormat := 'YYYY-MM-DD';
        Fecha_venc := SG1.Rows[I].strings[12];
        dia := copy(Fecha_venc, 1, 2);
        mes := copy(Fecha_venc, 4, 2);
        anno := copy(Fecha_venc, 7, 4);
        Fecha_venc := anno + '-' + mes + '-' + dia;

        s := 'INSERT INTO detalle_guia (ID_GUIA,ID_ARTICULO,CANTIDAD,PRECIO,CANTIDAD2,PRECIO2,DESC_MONTO,'
          + 'fleteunit,desc_porc,RECARGO_MONTO,fecha_vencimiento) ' +
          ' VALUES (' + '''' + ID_GuiaTxt + ''',' + '''' + SG1.Cells[0, I] +
          ''',' + '''' + SG1.Cells[2, I] + ''',' + '''' + SG1.Cells[3, I] +
          ''',' + '''' + SG1.Cells[4, I] + ''',' + '''' + SG1.Cells[5, I] +
          ''',' + '''' + SG1.Cells[7, I] + ''',' + '''' + SG1.Cells[9, I] +
          ''',' + '''' + SG1.Cells[6, I] + ''',' + '''' + SG1.Cells[8, I] +
          ''',''' + Fecha_venc + ''')';
        sqlOK := PQueryADO(ModuloBD.qSS_Q1, s, 'e',
          'Ingresando guía sin orden');
      end;
  end
  else
  begin // GUIA DESDE EASYCLOUD
    ID_GuiaTxt := txt_id_guia_recepcionada.text;

  end;

  if chk_bcompra.Checked then
    aux := ' BODEGA COMPRA: (' + IntToStr(cbx_bcompra.keyvalue) + ') '
  else
    aux := '';

  PQueryADO(ModuloBD.qSS_Q1, 'select * from operador where login = ''' +
    mainform.login + '''', 'o', 'Ingresando guia sin orden');
  id_operador := ModuloBD.qSS_Q1.FieldByName('id_operador').AsString;
  id_turno := FnSelectTurno;
  if GetIP(Host, IP, Err) then
    IP := IP
  ELSE
    IP := '';

  PQueryADO(ModuloBD.qSS_Q1, 'insert into operador_transaccion' +
    ' (id_operador,login,id_tipo_registro,N_registro,fecha,observacion,hora,turno,NUMERO_IP)'
    + ' values(' + id_operador + ',' + #39 + mainform.login + #39 + ',' +
    IntToStr(4) + ',' + txt_nguia.text + ',' + #39 + fechabd(date) + #39 + ',' +
    #39 + 'Ingresó la guia guia N° ' + txt_nguia.text + ' sin Orden asociada' +
    ' del proveedor ' + txt_nombre.text + '. ' + aux + #39 + ',' + #39 +
    TimeToStr(time) + #39 + ',' + IntToStr(id_turno) + ',' + '''' + IP + ''')',
    'e', 'Ingresando guia sin orden');

  // Nuevo estilo para obtener el ID_MOV. 23/12/2008
  // By Alex.
  FormatSettings.ShortDateFormat := 'YYYY-MM-DD';
  s := 'insert into movart (tipo,fecha,descripcion) values (' + '4,' + '''' +
    DateToStr(date) + ''',' + '''Ingresa Guia nº ' + txt_nguia.text +
    ' Proveedor nº ' + txt_codigo.text + ''')';
  PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt');

  s := 'SELECT @@IDENTITY AS ultimo';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt');
  id_mov := ModuloBD.qSS.FieldByName('ultimo').AsInteger;
  // ------------------------------------------------

  // Obtengo la ID_BODEGA de merma
  s := 'select id_bodega from bodega where merma = 1';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando bodega de mermas');
  if Not ModuloBD.qSS.Eof then
    BodegaMerma := ModuloBD.qSS.FieldByName('id_bodega').AsString
  else
    BodegaMerma := '0';
  // ----------------------------

  s := 'update guia set id_mov=' + IntToStr(id_mov) + ' where id_guia= ' +
    ID_GuiaTxt;
  PQueryADO(ModuloBD.qSS_Q1, s, 'e', '');

  // Verificar DID
  ExisteDid := false;
  if txt_id_guia_original.text <> '' then
  begin
    for I := 0 to SG1.rowcount - 1 do
      if trim(SG1.Cells[0, I]) <> '' then
      begin
        if trim(SG1.Cells[0, I]) <> GrillaCloud[I].id_articulo then
          ExisteDid := true;

        if trim(SG1.Cells[4, I]) <> GrillaCloud[I].cantidad then
          ExisteDid := true;

      end;

    if ExisteDid then
    begin
      // Id_local
      s := 'select id_local,nombre,rut from conf_sistema';
      PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando IDLOCAL');
      IdLocal := ModuloBD.qSS.FieldByName('id_local').AsString;
      NombreLocal := ModuloBD.qSS.FieldByName('nombre').AsString;
      RutLocal := ModuloBD.qSS.FieldByName('rut').AsString;

      KeyLocal := NumOrga(UpperCase(IdLocal + NombreLocal + RutLocal));

      s := 'insert into did (id_guiacentralizador,id_guia,fecha) values (' +
        txt_id_guia_original.text + ',' + ID_GuiaTxt + ',' + '''' +
        fechabd(date) + ''')';
      PQueryADO(ModuloBD.qSS, s, 'e', 'Generando DID');

      s := 'SELECT @@IDENTITY AS ultimo';
      PQueryADO(ModuloBD.qSS, s, 'o', 'Obteniendo ultimo ID_DID');
      IdDid := ModuloBD.qSS.FieldByName('ultimo').AsString;

      DetalleDid := '';
      TotalDid := 0;
      for I := 0 to SG1.rowcount - 1 do
        if (trim(SG1.Cells[0, I]) <> '') then
          if (trim(SG1.Cells[0, I]) = GrillaCloud[I].id_articulo) and
            (trim(SG1.Cells[4, I]) <> GrillaCloud[I].cantidad) then
          begin
            CantDidArt := StrToFloat(GrillaCloud[I].cantidad) -
              StrToFloat(SG1.Cells[4, I]);

            TotalDid := TotalDid + (CantDidArt * StrToFloat(SG1.Cells[5, I]));

            // Genero Detalle DID
            s := 'insert into detalle_did (id_did, id_articulo,cantidad,preciounit) values ('
              + IdDid + ',' + trim(SG1.Cells[0, I]) + ',' +
              Format('%12.2f', [CantDidArt]) + ',' +
              trim(SG1.Cells[5, I]) + ')';
            PQueryADO(ModuloBD.qSS, s, 'e', 'Generando DETALLE_DID');

            DetalleDid := DetalleDid + trim(SG1.Cells[0, I]) + '|' +
              trim(Format('%12.2f', [CantDidArt])) + '|' +
              trim(SG1.Cells[5, I]) + '|';
          end;

      DetalleDid := copy(DetalleDid, 1, Length(DetalleDid) - 1);

      Ws_Did := GetwebServicePortType();
      RespDID := Ws_Did.RecibeDID(IntToStr(KeyLocal), IdLocal, IdDid, '0',
        ID_GuiaTxt, fechabd(date), FloatToStr(TotalDid), '0',
        txt_id_guia_original.text);

      if RespDID = 'NOK' then
        showmessage('No se logro insertar la cabecera del DID en EasyCloud');

      RespDID := Ws_Did.RecibeDetalleDID(IntToStr(KeyLocal), IdLocal, IdDid,
        DetalleDid);

      if RespDID = 'NOK' then
        showmessage('No se logro insertar el detalle del DID en EasyCloud');

      s := 'UPDATE did SET total=' + Format('%12.2f', [TotalDid]) +
        ' WHERE id_did=' + IdDid;
      PQueryADO(ModuloBD.qSS, s, 'e', '');
    end;
  end;

  For I := 0 to SG1.rowcount - 1 do
  begin
    If trim(SG1.Cells[0, I]) <> '' then
    begin
      PQueryADO(ModuloBD.qSS_Q1,
        'select id_bodega,precio,id_ArtPadre from articulo WHERE id_articulo='''
        + SG1.Cells[0, I] + '''', 'o', 'Ingresando guia sin orden');
      aux := ModuloBD.qSS_Q1.FieldByName('id_bodega').AsString;
      Id_articulo_padre := ModuloBD.qSS_Q1.FieldByName('id_ArtPadre').AsString;

      // combo box de bodega de compra:  ------------
      if chk_bcompra.Checked then
      begin
        aux := IntToStr(cbx_bcompra.keyvalue);
      end;
      // ---------------------------------------------

      PQueryADO(ModuloBD.qSS_Q1, 'select nombre from bodega WHERE id_bodega='''
        + aux + '''', 'o', 'Ingresando guia sin orden');
      If ModuloBD.qSS_Q1.Eof then
        aux6 := 'No existe Bodega = ' + aux
      else
        aux6 := ModuloBD.qSS_Q1.FieldByName('nombre').AsString;

      PQueryADO(ModuloBD.qSS_Q1,
        'select sum(cantidad) as lasuma from stock_bodega WHERE id_articulo='''
        + SG1.Cells[0, I] + ''' and id_bodega=''' + aux + '''', 'o',
        'Ingresando guia sin orden');
      aux2 := ModuloBD.qSS_Q1.FieldByName('lasuma').asfloat; // stock en bodega

      PQueryADO(ModuloBD.qSS_Q1,
        'select sum(cantidad) as lasuma from stock_bodega ' +
        ' WHERE id_articulo=''' + SG1.Cells[0, I] + '''' + ' and id_bodega <> '
        + BodegaMerma, 'o', 'Ingresando');
      aux3 := ModuloBD.qSS_Q1.FieldByName('lasuma').asfloat;
      // suma de todas las bodegas

      PQueryADO(ModuloBD.qSS_Q1,
        'select id_centroingreso from cingreso_bodega WHERE id_articulo=''' +
        SG1.Cells[0, I] + ''' and id_bodega=''' + aux + '''', 'o',
        'Ingresando guia sin orden');
      aux5 := ModuloBD.qSS_Q1.FieldByName('id_centroingreso').AsString;

      // --------------------------------------------

      PQueryADO(ModuloBD.qSS_Q1,
        'select invxcompra from conversion_unid where id_articulo =''' +
        SG1.Cells[0, I] + '''', 'o', 'Ingresando guia sin orden');
      invxcompra := ModuloBD.qSS_Q1.FieldByName('invxcompra').asfloat;

      CPPflete := StrToFloat(ModuloBD.qSS_Q1.FieldByName('invxcompra')
        .AsString);
      // ValorFlete:=StrToFloat(sg1.Rows[i].strings[9])/CPPflete;
      ValorFlete := StrToFloat(SG1.Rows[I].strings[9]) *
        StrToFloat(SG1.Rows[I].strings[4]);
      If invxcompra = 0 then
        invxcompra := 1;

      id_articulo := StrToInt(SG1.Rows[I].strings[0]);
      cant_articulo := StrToFloat(SG1.Rows[I].strings[4]) * invxcompra;
      stockartant := FnSaldoArtBodid_mov(id_articulo, StrToInt(aux), id_mov);

      if stockartant = 0 then
        stockartant := FnSaldoArtBod(id_articulo, StrToInt(aux));

      saldoArt := stockartant + cant_articulo;
      CostoArtAnt := FnCostoActualArtid_mov(id_articulo, id_mov);
      TSaldoartAnt := FnSaldoArtid_mov(id_articulo, id_mov);

      imp1 := 0;
      imp2 := 0;
      s := 'select impuesto1,impuesto2 from articulo where id_articulo=''' +
        IntToStr(id_articulo) + '''';
      PQueryADO(ModuloBD.qSS, s, 'o', 'Consulta imp1 e imp2 de tabla articulo');
      if ModuloBD.qSS.RecordCount <> 0 then
      begin
        imp1 := ModuloBD.qSS.FieldByName('impuesto1').asfloat / 100;
        imp2 := ModuloBD.qSS.FieldByName('impuesto2').asfloat / 100;
      end;

      if (TSaldoartAnt < 0) then
        TSaldoartAnt := 0;

      TSaldoArt := TSaldoartAnt + cant_articulo;

      PUnitCompra := StrToFloat(SG1.Rows[I].strings[4]) *
        StrToFloat(SG1.Rows[I].strings[5]);
      PUnitCompra := (PUnitCompra - StrToFloat(SG1.Rows[I].strings[7])) +
        (StrToFloat(SG1.Rows[I].strings[8]) / (1 + imp2));

      impuesto_temporal := (StrToFloat(SG1.Rows[I].strings[4]) *
        StrToFloat(SG1.Rows[I].strings[5])) -
        StrToFloat(SG1.Rows[I].strings[7]);
      impuesto_temporal := impuesto_temporal * imp2;
      // PUnitCompra:=PunitCompra + impuesto_temporal;

      try
        // PUnitCompra:=(PunitCompra+ValorFlete);
        ValorFlete := ValorFlete / (1 + imp2);
        PUnitCompra := (PUnitCompra + ValorFlete) /
          StrToFloat(SG1.Rows[I].strings[4]);
      except
        PUnitCompra := PUnitCompra / 1;
      end;

      // PUnitCompra:=PunitCompra / (1 + imp2);

      try
        PUnitCompra := PUnitCompra / invxcompra;
      except
        PUnitCompra := PUnitCompra / 1;
      end;

      case TIPOCOSTEO OF
        CLIFO:
          costoArt := PUnitCompra;
        CPP:
          costoArt := CalculaCPP(id_articulo, cant_articulo, PUnitCompra);
        CPM:
          try
            costoArt := (TSaldoartAnt * CostoArtAnt + cant_articulo *
              (PUnitCompra + (PUnitCompra * imp2))) / TSaldoArt;
          except
            costoArt := (TSaldoartAnt * CostoArtAnt + cant_articulo *
              (PUnitCompra + (PUnitCompra * imp2))) / 1;
          end;

      else
        try
          costoArt := (TSaldoartAnt * CostoArtAnt + cant_articulo *
            (PUnitCompra + (PUnitCompra * imp2))) / TSaldoArt;
        except
          costoArt := (TSaldoartAnt * CostoArtAnt + cant_articulo *
            (PUnitCompra + (PUnitCompra * imp2))) / 1;
        end;
      end;

      if costoArt = 0 then
        costoArt := StrToFloat(SG1.Cells[5, I]);

      saldoArt := stockartant + cant_articulo;

      // PRECIO PROMEDIO PONDERADO
      If USAR_ULTPRECIO then
        // precioPonderado:=(StrToFloat(SG1.Cells[9,i]) / StrToFloat(SG1.Cells[4,i]))/invxcompra
        try
          precioPonderado := PUnitCompra / invxcompra;
        except
          precioPonderado := PUnitCompra;
        end
      else
      begin // ppp
        // precioPonderado:=ppp(StrToInt(SG1.Cells[0,i]),aux3+StrToFloat(SG1.Cells[4,i])*invxcompra,(StrToFloat(SG1.Cells[9,i]) / StrToFloat(SG1.Cells[4,i])) / invxcompra,StrToFloat(SG1.Cells[4,i])*invxcompra);
        try
          precioPonderado := PUnitCompra / invxcompra;
        except
          precioPonderado := PUnitCompra / 1;
        end;
        precioPonderado := PPP(StrToInt(SG1.Cells[0, I]),
          aux3 + StrToFloat(SG1.Cells[4, I]) * invxcompra, precioPonderado,
          StrToFloat(SG1.Cells[4, I]) * invxcompra);
      end;
      if precioPonderado = 0 then
        // precioPonderado:=ROUND(StrToFloat(SG1.Cells[9,i]) / StrToFloat(SG1.Cells[4,i]));
        precioPonderado := ROUND(PUnitCompra);

      PQueryADO(ModuloBD.qSS_Q1,
        'select top 1 costounit from detmovart where id_articulo=''' +
        IntToStr(id_articulo) + '''' + ' ORDER BY id_detmovart DESC', 'o',
        'Consulta costo unitario anterior');
      aux4 := ModuloBD.qSS_Q1.FieldByName('costounit').asfloat;

      if aux4 = 0 then
        aux4 := precioPonderado;

      ModuloBD.qSS_Qlee1.sql.clear;
      ModuloBD.qSS_Qlee1.sql.add
        ('select id_bodega,impuesto1,impuesto2 from articulo where id_articulo = '''
        + SG1.Rows[I].strings[0] + '''');
      ModuloBD.qSS_Qlee1.open;

      vaimp1 := ((ModuloBD.qSS_Qlee1.FieldByName('impuesto1').asfloat) / 100);
      vaimp2 := ((ModuloBD.qSS_Qlee1.FieldByName('impuesto2').asfloat) / 100);

      s := 'insert into detmovart' +
        ' (ID_mov,id_tipo,nmov,ID_articulo,PrecioUnit,Cant,enStock,ID_bodOrigen,ID_bodDestino,'
        + ' Mov,saldo,debe,haber,Total,CostoUnitAnt,StockAnt,id_bodega,costounit,id_centroingreso,borigen,bdestino)'
        + ' values (' + IntToStr(id_mov) + ',' + IntToStr(TMA_GUIA) + ',' +
        txt_nguia.text + ',' + SG1.Cells[0, I] + ',' + n2bd(PUnitCompra) + ',' +
        Format('%12.2f', [StrToFloat(SG1.Cells[4, I]) * invxcompra]) + ',' +
        Format('%12.2f', [aux3 + StrToFloat(SG1.Cells[4, I]) * invxcompra]) +
        ',' // enstock
        + '0,' + aux + ',' + '1,' + Format('%12.2f',
        [aux2 + StrToFloat(SG1.Cells[4, I]) * invxcompra]) + ',' +
        Format('%12.2f', [StrToFloat(SG1.Cells[4, I]) * invxcompra]) + ',' +
        '0,' + Format('%f', [saldoArt * costoArt]) + ',' +
        Format('%12.2f', [aux4]) + ',' + Format('%12.2f', [aux3]) + ',' + aux +
        ',' + Format('%12.2f', [costoArt]) + ',' // costounit
        + aux5 + ',' + '''' + txt_nombre.text + ' [G]' + ''',' + '''' +
        aux6 + ''')';
      PQueryADO(ModuloBD.qSS_Q1, s, 'e', 'Ingresando guia sin orden');

      AgregaAStockBodegaBodega(SG1.Cells[0, I], StrToFloat(SG1.Cells[4, I]) *
        invxcompra, aux);

      if (Id_articulo_padre <> '') and (Id_articulo_padre <> '0') then
        RecalculaArtGenerico(SG1.Cells[0, I], Id_articulo_padre);

      s := 'update articulo set precio=' + n2bd(costoArt) + ',ultprecio=' +
        SG1.Rows[I].strings[5] + ', subida_cloud=0 ' + ' where id_articulo=' +
        IntToStr(id_articulo);
      PQueryADO(ModuloBD.qSS3, s, 'e',
        'FormEOrd: ingresando detalle movimientos articulos');
    end;
  end;

  // Actualizar grilla de articulos si existe DID
  if ExisteDid then
  begin
    sqlOK := PQueryADO(ModuloBD.qSS_Q1,
      'DELETE FROM detalle_guia WHERE id_guia=''' + ID_GuiaTxt + '''', 'e', '');
    For I := 0 to SG1.rowcount - 1 do
      if trim(SG1.Cells[0, I]) <> '' then
      begin
        s := 'INSERT INTO detalle_guia (ID_GUIA,ID_ARTICULO,CANTIDAD,PRECIO,CANTIDAD2,PRECIO2,DESC_MONTO,'
          + 'fleteunit,desc_prod,RECARGO_MONTO,fecha_vecimiento) ' + ' VALUES ('
          + '''' + ID_GuiaTxt + ''',' + '''' + SG1.Cells[0, I] + ''',' + '''' +
          SG1.Cells[2, I] + ''',' + '''' + SG1.Cells[3, I] + ''',' + '''' +
          SG1.Cells[4, I] + ''',' + '''' + SG1.Cells[5, I] + ''',' + '''' +
          SG1.Cells[7, I] + ''',' + '''' + SG1.Cells[9, I] + ''',' + '''' +
          SG1.Cells[6, I] + ''',' + '''' + SG1.Cells[8, I] + ''',''' +
          SG1.Rows[I].strings[12] + ''')';
        sqlOK := PQueryADO(ModuloBD.qSS_Q1, s, 'e',
          'Ingresando guía sin orden');
      end;
  end;

  // Actualizar estadocentralizador y estado2 de la GUIA si existe id_guiacentralizador
  if txt_id_guia_original.text <> '' then
  begin
    s := 'UPDATE guia SET  estadocentralizador=''A'',estado2=1 WHERE id_guia=' +
      ID_GuiaTxt;
    sqlOK := PQueryADO(ModuloBD.qSS_Q1, s, 'e', '');

    // Falta agregar el campo KEY
    s := 'select id_local,nombre,rut from conf_sistema';
    PQueryADO(ModuloBD.qSS, s, 'o', 'ID_LOCAL OC: WebService');
    IdLocal := ModuloBD.qSS.FieldByName('id_local').AsString;
    NombreLocal := ModuloBD.qSS.FieldByName('nombre').AsString;
    RutLocal := ModuloBD.qSS.FieldByName('rut').AsString;

    KeyLocal := NumOrga(UpperCase(IdLocal + NombreLocal + RutLocal));

    WS_RecibeGuia := GetwebServicePortType();
    WS_RecibeGuia.RecibeEstadoGuia(IntToStr(KeyLocal),
      txt_id_guia_original.text, IdLocal, '2');

    s := 'select id_orden from guia where id_guia=' +
      txt_id_guia_recepcionada.text;
    PQueryADO(ModuloBD.qSS_Q1, s, 'o', '');
    IdOrden := ModuloBD.qSS_Q1.FieldByName('id_orden').AsString;

    if IdOrden <> '' then
    begin
      s := 'UPDATE orden SET guia=''E'' where id_orden=' + IdOrden;
      PQueryADO(ModuloBD.qSS_Q1, s, 'e', '');
    end;
  end;

  s := 'UPDATE guia SET fecha_sistema=''' + fechabd(date) + ''' WHERE id_guia='
    + ID_GuiaTxt;
  sqlOK := PQueryADO(ModuloBD.qSS_Q1, s, 'e', '');

  if sqlOK then // ------------- alejandra    commit
    // PQueryADO(ModuloBD.qSS_Q1,'commit','e','transac guia')
  else
  begin
    PQueryADO(ModuloBD.qSS_Q1, 'rollback', 'e', 'transac guia');
    frmNuevaGuia.Close;
    showmessage
      ('No fue posible realizar la operacion. Favor intentar nuevamente.');
    exit;
  end;

  /// /////////////////////////////////////////////////////////////////////////////////
  /// Imprimo las guias nuevas
  ///

  s := 'SELECT gu.id_guia, gu.nguia, pr.nombre, gu.id_proveedor, pr.rut,pr.dv, gu.fecha, dg.id_articulo, ar.nombre'
    + ',dg.desc_monto,dg.recargo_monto, dg.cantidad2, dg.precio2,(dg.cantidad2*dg.precio2) as total,'
    + 'dg.fleteunit as flete,gu.fletetotal as totalf,' +
    '((dg.cantidad2*dg.precio2)-dg.desc_monto)*(ar.IMPUESTO2/100) as Ila,' +
    '((dg.cantidad2*(dg.precio2+dg.fleteunit))+dg.recargo_monto-dg.desc_monto)*(ar.IMPUESTO1/100) as Iva '
    + ' FROM articulo ar,detalle_guia dg,guia gu, proveedor pr where pr.id_proveedor=gu.id_proveedor and '
    + ' pr.nombre=''' + txt_nombre.text + '''' + ' and gu.nguia=''' +
    txt_nguia.text +
    ''' and dg.id_guia=gu.id_guia and ar.id_articulo=dg.id_articulo ';

  Application.CreateForm(TFrmRptGuiasD, FrmRptGuiasD);
  if USA_FLETE = false then
  begin
    FrmRptGuiasD.QRLabel14.Enabled := false;
    FrmRptGuiasD.QRLabel13.Enabled := false;
    FrmRptGuiasD.QRDBText16.Enabled := false;
    FrmRptGuiasD.QRExpr4.Enabled := false;
    FrmRptGuiasD.QRLabel15.Enabled := false;
    FrmRptGuiasD.QRExpr2.Enabled := false;
  end;

  FrmRptGuiasD.ADOQuery1.Close;
  FrmRptGuiasD.ADOQuery1.sql.clear;
  FrmRptGuiasD.ADOQuery1.sql.add(s);
  FrmRptGuiasD.ADOQuery1.open;
  FrmRptGuiasD.ADOTable1.open;
  FrmRptGuiasD.quickrep1.preview;

  frmMGuiaSinOrden.FormShow(Sender);

  for I := 1 to SG1.rowcount - 1 do
  begin
    if SG1.Cells[0, I] <> '' then
      Actualizareceta(trim(SG1.Cells[0, I]));
  end;

  Close;

end;

// ****************************************************************************//
function TfrmNuevaGuia.PPP(id_articulo: Integer; enstock: real;
  preciounit: real; cant: real): real;
var
  Q1, Q2, P1, P2, PT: real;
  sql: string;
begin
  // *****************************************************************//
  // FUNCION QUE CALCULA EL PRECIO PROMEDIO PONDERADO DE UN ARTICULO  //
  // *****************************************************************//
  // PT  = (Q1 * P1) + (Q2 * P2)                    //
  // PPP = PT / (Q1+Q2)                             //
  // ** Q1 = DETMOVART --> campo enStock    --> buscar el penúltimo  //
  // ** P1 = DETMOVART --> campo costoUnit --> buscar el penúltimo  //
  // ** Q2 = DETMOVART --> campo cantidad   --> buscar el último     //
  // ** P2 = DETMOVART --> campo precioUnit --> buscar el último     //
  // *****************************************************************//

  // ****************** Q1,P1,Q2,P2
  sql := 'SELECT top 1 enstock,costounit FROM detmovart WHERE id_articulo=''' +
    IntToStr(id_articulo) + '''' + ' ORDER BY id_detmovart DESC';

  PQueryADO(ModuloBD.qSS, sql, 'o', 'Consulta detmovart');

  if (ModuloBD.qSS.RecordCount = 1) then
  begin
    Q2 := cant;
    P2 := preciounit;
    Q1 := ModuloBD.qSS.FieldByName('enstock').asfloat;
    P1 := ModuloBD.qSS.FieldByName('costounit').asfloat;
  end
  else if (ModuloBD.qSS.RecordCount = 0) then
  begin
    result := 0;
    exit;
  end;

  PT := ((Q1 * P1) + (Q2 * P2));
  if (Q1 + Q2) = 0 then
    result := P1
  Else
    result := ((PT) / (Q1 + Q2));

end;

// ****************************************************************************//
procedure TfrmNuevaGuia.txt_nguiaKeyPress(Sender: TObject; var Key: Char);
begin

  If not(Key in ['0' .. '9', chr(8)]) then
    Key := chr(0);
end;

// ****************************************************************************//
procedure TfrmNuevaGuia.SG1AfterEdit(Sender: TObject; col, row: Integer);
begin
  // CalcularRecargos;
  // CalcTotales;
end;

procedure TfrmNuevaGuia.SG1Click(Sender: TObject);
Var
  Id, ila, Iva, ult_precio, s, ucompra, ureceta: String;
  utilizable, cantidad: real;
begin
  if USA_DESPERDICIO = true then
  Begin
    if (SG1.row >= 0) and (SG1.Rows[SG1.row].strings[0] <> '') then
    Begin
      s := 'select id_Articulo,impuesto1,impuesto2,precio from articulo where id_articulo='
        + SG1.Rows[SG1.row].strings[0];
      PQueryADO(ModuloBD.qSS_Q1, s, 'o', 'ID_LOCAL OC: WebService');

      ila := ModuloBD.qSS_Q1.FieldByName('impuesto2').AsString;
      Iva := ModuloBD.qSS_Q1.FieldByName('impuesto1').AsString;
      ult_precio := ModuloBD.qSS_Q1.FieldByName('precio').AsString;
      Id := ModuloBD.qSS_Q1.FieldByName('id_articulo').AsString;

      s := 'select cu.INVXUTILIZABLE as usa,u.ABREV as unid,' +
        'u2.NOMBRE as compra,u3.nombre as receta ' +
        'from conversion_unid cu,unidad u,unidad u2, unidad u3 ' +
        'where cu.ID_UNID_INVENTARIO=u.ID_UNIDAD and cu.ID_UNID_COMPRA=u2.ID_UNIDAD '
        + 'and cu.ID_UNID_RECETA=u3.ID_UNIDAD ' + 'and cu.id_articulo=' +
        SG1.Rows[SG1.row].strings[0];
      PQueryADO(ModuloBD.qSS_Q1, s, 'o', 'ID_LOCAL OC: WebService');
      if trim(SG1.Rows[SG1.row].strings[4]) = '' then
        cantidad := 0
      Else
        cantidad := StrToFloat(SG1.Rows[SG1.row].strings[4]);

      utilizable := ModuloBD.qSS_Q1.FieldByName('usa').asfloat * cantidad;
      ucompra := ModuloBD.qSS_Q1.FieldByName('compra').AsString;
      ureceta := ModuloBD.qSS_Q1.FieldByName('receta').AsString;
      SG1.ShowHint := true;
      SG1.Hint := 'Articulo : ' + Id + chr(13) + 'Costo : ' + ult_precio +
        chr(13) + 'Iva : ' + Iva + chr(13) + 'Ila : ' + ila + chr(13) +
        'Unidad Inv : ' + ModuloBD.qSS_Q1.FieldByName('unid').AsString + chr(13)
        + 'Utilizable : ' + FloatToStr(utilizable) + chr(13) + 'Unid. Compra : '
        + ucompra + chr(13) + 'Unid. Receta : ' + ureceta;
    End;
  End;
end;
// ****************************************************************************//

// Proceso que Actualiza Articulo Generico
Procedure TfrmNuevaGuia.RecalculaArtGenerico(Const Id_Art_Hijo: string;
  Id_Art_Padre: string);
var
  s, Cant_a_Transferir, id_bodega_Tmp, squery, Costo_ArtAnt: string;
  Costo_Art, Saldo_Art, Saldo_en_bodegas, Stock_ArtAnt: string;
  PUnitCompra, en_stock, Nombre_Bodega, Id_Bodega_Compra: string;
  id_mov: Integer;
begin
  // ---
  // Nuevo estilo para obtener el ID_MOV. 23/12/2008
  // By Alex.
  FormatSettings.ShortDateFormat := 'YYYY-MM-DD';
  s := 'insert into movart (tipo,fecha,descripcion) values (' + '29,'
  // Transformación de Articulo Generico
    + '''' + DateToStr(date) + ''',' + '''Traspaso de A.Hijo Guía#' +
    txt_nguia.text + 'A.Padre ' + Id_Art_Padre + ''')';
  PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt');

  s := 'SELECT @@IDENTITY AS ultimo';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt');
  id_mov := ModuloBD.qSS.FieldByName('ultimo').AsInteger;
  // ------------------------------------------------

  s := 'select id_bodega, cantidad from stock_bodega where id_articulo = ' +
    Id_Art_Hijo + ' and cantidad > 0';
  PQueryADO(ModuloBD.qSS, s, 'o', 'buscando bodegas donde este el art. hijo');
  while not ModuloBD.qSS.Eof do
  begin
    Cant_a_Transferir := ModuloBD.qSS.FieldByName('cantidad').AsString;
    id_bodega_Tmp := ModuloBD.qSS.FieldByName('id_bodega').AsString;

    // Nombre Bodega Tmp
    s := 'select nombre from bodega where id_bodega = ' + id_bodega_Tmp;
    PQueryADO(ModuloBD.qSS3, s, 'o', 'Nombre Bodega');
    Nombre_Bodega := ModuloBD.qSS3.FieldByName('nombre').AsString;

    // Calculos Art.Hijo
    // Costo_Articulo
    squery := 'select max(id_mov) as maximo from detmovart where id_articulo='''
      + Id_Art_Hijo + '''';
    PQueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    If trim(ModuloBD.qSS3.FieldByName('maximo').AsString) <> '' then
    begin
      squery := 'select CostoUnit from detmovart where id_mov=''' +
        trim(ModuloBD.qSS3.FieldByName('maximo').AsString) +
        ''' and id_articulo = ''' + Id_Art_Hijo + '''';
      PQueryADO(ModuloBD.qSS3, squery, 'o',
        'Edición Artículo:seleccionando max secuencia');
      if (ModuloBD.qSS3.FieldByName('CostoUnit').asfloat <> 0) then
        Costo_Art := ModuloBD.qSS3.FieldByName('CostoUnit').AsString
      else
        Costo_Art := '0';
    end
    else
    begin
      Costo_Art := '0';
    end;
    // Saldo_actual en bodega
    Saldo_Art := '0';
    squery := 'select cantidad as saldo from  Stock_bodega where id_articulo= '
      + Id_Art_Hijo + ' and id_bodega=' + id_bodega_Tmp;
    PQueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    if not(ModuloBD.qSS3.Eof) then
      Saldo_Art := ModuloBD.qSS3.FieldByName('saldo').AsString
    else
      Saldo_Art := '0';

    // Saldo total en bodegas
    squery := 'select sum(cantidad) as saldo from  Stock_bodega where id_articulo= '
      + Id_Art_Hijo;
    PQueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    if not(ModuloBD.qSS3.Eof) then
      Saldo_en_bodegas := ModuloBD.qSS3.FieldByName('saldo').AsString
    else
      Saldo_en_bodegas := '0';

    // variables para DetMovArt
    Stock_ArtAnt := Saldo_Art;
    Saldo_Art := FloatToStr
      ((StrToFloat(Saldo_Art) - StrToFloat(Cant_a_Transferir)));
    Costo_ArtAnt := Costo_Art;
    PUnitCompra := Costo_Art;
    en_stock := FloatToStr(StrToFloat(Saldo_en_bodegas) -
      StrToFloat(Stock_ArtAnt));

    // Inserto en DetMovArt - Art.Hijo (-)
    squery := 'insert into detMovArt (id_mov,id_tipo,nmov,id_articulo,PrecioUnit,cant,'
      + 'enstock,id_bodega,id_bodOrigen,id_bodDestino,mov,saldo,debe,haber,total,'
      + 'CostoUnitAnt,StockAnt,costoUnit,id_centroINgreso,borigen,bdestino)' +
      ' values (' + IntToStr(id_mov) + ',' + '29,'
    // Transformación de Articulo Generico
      + IntToStr(id_mov) + ',' + Id_Art_Hijo + ',' + PUnitCompra + ',' +
      Cant_a_Transferir + ',' + en_stock + ',' // enstock
      + id_bodega_Tmp + ',' + id_bodega_Tmp + ',' + id_bodega_Tmp + ',' + '-1,'
      + Saldo_Art + ',' + '0,' // DEBE
      + Cant_a_Transferir + ',' // HABER
      + Format('%12.2f', [StrToFloat(Saldo_Art) * StrToFloat(Costo_Art)]) + ','
      + Format('%12.2f', [StrToFloat(Costo_ArtAnt)]) + ',' +
      Format('%12.2f', [StrToFloat(Stock_ArtAnt)]) + ',' +
      Format('%12.2f', [StrToFloat(Costo_Art)]) +
      ',1,''TRANSF.ART.GENERICO'',''' + Nombre_Bodega + ''')';
    PQueryADO(ModuloBD.qSS3, squery, 'e', 'Transferencia: bodega Origen');
    // Fin DetMovArt

    // Actualizamos Stock en Stock_bodega del Art.Hijo
    s := 'update stock_bodega set subida_cloud=0, cantidad = ' + Saldo_Art +
      ' where id_articulo = ' + Id_Art_Hijo + ' and id_bodega = ' +
      id_bodega_Tmp;
    PQueryADO(ModuloBD.qSS3, s, 'e',
      'updateando los stock bodega del articulo hijo');

    // -------------------------------------------------------------------------------

    // Calculos Art.Padre
    // updateo los stock bodega del Art.Padre
    s := 'select id_bodega from articulo where id_articulo = ' + Id_Art_Padre;
    PQueryADO(ModuloBD.qSS3, s, 'o', 'buscando bodega compra articulo padre');
    Id_Bodega_Compra := ModuloBD.qSS3.FieldByName('id_bodega').AsString;
    // Bodega compra Art.Padre

    // Nombre Bodega Compra
    s := 'select nombre from bodega where id_bodega = ' + Id_Bodega_Compra;
    PQueryADO(ModuloBD.qSS3, s, 'o', 'Nombre Bodega');
    Nombre_Bodega := ModuloBD.qSS3.FieldByName('nombre').AsString;

    // Costo_Articulo
    squery := 'select max(id_mov) as maximo from detmovart where id_articulo='''
      + Id_Art_Padre + '''';
    PQueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    If trim(ModuloBD.qSS3.FieldByName('maximo').AsString) <> '' then
    begin
      squery := 'select CostoUnit from detmovart where id_mov=''' +
        trim(ModuloBD.qSS3.FieldByName('maximo').AsString) +
        ''' and id_articulo = ''' + Id_Art_Padre + '''';
      PQueryADO(ModuloBD.qSS3, squery, 'o',
        'Edición Artículo:seleccionando max secuencia');
      if (ModuloBD.qSS3.FieldByName('CostoUnit').asfloat <> 0) then
        Costo_Art := ModuloBD.qSS3.FieldByName('CostoUnit').AsString
      else
        Costo_Art := '0';
    end
    else
    begin
      Costo_Art := '0';
    end;
    // Saldo_actual en bodega
    Saldo_Art := '0';
    squery := 'select cantidad as saldo from  Stock_bodega where id_articulo= '
      + Id_Art_Padre + ' and id_bodega=' + Id_Bodega_Compra;
    PQueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    if not(ModuloBD.qSS3.Eof) then
      Saldo_Art := ModuloBD.qSS3.FieldByName('saldo').AsString
    else
      Saldo_Art := '0';

    // Saldo total en bodegas
    squery := 'select sum(cantidad) as saldo from  Stock_bodega where id_articulo= '
      + Id_Art_Padre;
    PQueryADO(ModuloBD.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    if not(ModuloBD.qSS3.Eof) then
      Saldo_en_bodegas := ModuloBD.qSS3.FieldByName('saldo').AsString
    else
      Saldo_en_bodegas := '0';

    // variables para DetMovArt
    Stock_ArtAnt := Saldo_Art;
    Saldo_Art := FloatToStr
      ((StrToFloat(Saldo_Art) + StrToFloat(Cant_a_Transferir)));
    Costo_ArtAnt := Costo_Art;
    PUnitCompra := Costo_Art;
    en_stock := FloatToStr(StrToFloat(Saldo_en_bodegas) +
      StrToFloat(Cant_a_Transferir));

    // Inserto en DetMovArt - Art.Padre (+)
    squery := 'insert into detMovArt (id_mov,id_tipo,nmov,id_articulo,PrecioUnit,cant,'
      + 'enstock,id_bodega,id_bodOrigen,id_bodDestino,mov,saldo,debe,haber,total,'
      + 'CostoUnitAnt,StockAnt,costoUnit,id_centroINgreso,borigen,bdestino)' +
      ' values (' + IntToStr(id_mov) + ',' + '29,'
    // Transformación de Articulo Generico
      + IntToStr(id_mov) + ',' + Id_Art_Padre + ',' + PUnitCompra + ',' +
      Cant_a_Transferir + ',' + en_stock + ',' // enstock
      + Id_Bodega_Compra + ',' + Id_Bodega_Compra + ',' + Id_Bodega_Compra + ','
      + '1,' + Saldo_Art + ',' + Cant_a_Transferir + ',' // DEBE
      + '0,' // HABER
      + Format('%12.2f', [StrToFloat(Saldo_Art) * StrToFloat(Costo_Art)]) + ','
      + Format('%12.2f', [StrToFloat(Costo_ArtAnt)]) + ',' +
      Format('%12.2f', [StrToFloat(Stock_ArtAnt)]) + ',' +
      Format('%12.2f', [StrToFloat(Costo_Art)]) +
      ',1,''TRANSF.ART.GENERICO'',''' + Nombre_Bodega + ''')';
    PQueryADO(ModuloBD.qSS3, squery, 'e', 'Transferencia: bodega Origen');
    // Fin DetMovArt

    // Actualizamos los Stock en Art.Padre
    s := 'update stock_bodega set subida_cloud=0, cantidad=cantidad + ' +
      Cant_a_Transferir + ' where id_articulo = ' + Id_Art_Padre +
      ' and id_bodega = ' + Id_Bodega_Compra;
    PQueryADO(ModuloBD.qSS3, s, 'e', 'actualizando bodega compra Art.Padre');

    ModuloBD.qSS.Next;
  end;

  // ----
end;

// REVISAR ESTE PROCESO... AQUI PUEDE PRODUCIRSE EL FLOATING POINT by Alex.
procedure TfrmNuevaGuia.SG1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  I: Integer;
  s: String;
  CuentaArticulos: Integer;
  IdArtIngresado: string;
begin
  // if (Key in [VK_TAB]) then
  // valido_tab := true
  // else
  // valido_tab := false;
  //
  // FormatSettings.ShortDateFormat := 'DD-MM-YYYY';
  //
  // If (SG1.col = 0) and (Key in [VK_TAB]) then
  // begin
  // ModuloBD.qSS_Q1.sql.clear;
  // s := ' SELECT' +
  // ' articulo.flete,articulo.id_articulo,articulo.nombre,articulo.precio,articulo.ultprecio, unidad.ABREV,articulo.dias_vencimiento '
  // + ' FROM articulo' +
  // ' Inner Join conversion_unid ON articulo.ID_ARTICULO = conversion_unid.ID_ARTICULO'
  // + ' Inner Join unidad ON conversion_unid.ID_UNID_COMPRA = unidad.ID_UNIDAD'
  // + ' WHERE' + ' articulo.ID_ARTICULO =  ' + Quotedstr(SG1.Cells[0, SG1.row]
  // ) + ' and articulo.activo=1 ';
  //
  // ModuloBD.qSS_Q1.sql.add(s);
  // ModuloBD.qSS_Q1.open;
  //
  // If not ModuloBD.qSS_Q1.Eof then
  // begin
  // SG1.Cells[0, SG1.row] := ModuloBD.qSS_Q1.FieldByName
  // ('id_articulo').AsString;
  // SG1.Cells[1, SG1.row] := ModuloBD.qSS_Q1.FieldByName('nombre').AsString +
  // ' [' + ModuloBD.qSS_Q1.FieldByName('abrev').AsString + ']';
  // SG1.Cells[2, SG1.row] := '0.00';
  // SG1.Cells[3, SG1.row] := '0.00';
  // SG1.Cells[4, SG1.row] := '1';
  //
  // if USA_FLETE = false then
  // SG1.Cells[9, SG1.row] := '0.00'
  // else
  // SG1.Cells[9, SG1.row] := ModuloBD.qSS_Q1.FieldByName('flete').AsString;
  //
  // if SG1.Cells[12, SG1.row] = '' then
  // SG1.Cells[12, SG1.row] :=
  // DateToStr(date() + ModuloBD.qSS_Q1.FieldByName('Dias_vencimiento')
  // .AsInteger)
  // Else
  // SG1.Cells[12, SG1.row] :=
  // DateToStr(date() + ModuloBD.qSS_Q1.FieldByName('Dias_vencimiento')
  // .AsInteger);
  //
  // SG1.Cells[10, SG1.row] := FormatFloat('0.00',
  // ModuloBD.qSS_Q1.FieldByName('flete').AsInteger * StrToFloat(SG1.Cells[4,
  // SG1.row]));
  // // If USAR_ULTPRECIO then
  // SG1.Cells[5, SG1.row] := FormatFloat('0.00',
  // ModuloBD.qSS_Q1.FieldByName('ultprecio').asfloat);
  // // else
  // // SG1.Cells[5,arow]:=Q1.FieldByName('precio').asstring;
  //
  // end;
  // end;
  //
  // If (SG1.col = 1) and (Key in [VK_TAB]) and (SG1.Cells[0, SG1.row] = '') then
  // begin
  // ModuloBD.qSS_Qlee1.sql.clear;
  // ModuloBD.qSS_Qlee1.sql.add
  // ('SELECT id_articulo,nombre,precio,ultprecio,flete,dias_vencimiento FROM articulo WHERE nombre='''
  // + SG1.Cells[1, SG1.row] + '''');
  // s := 'SELECT id_articulo,nombre,precio,ultprecio,flete,dias_vencimiento FROM articulo WHERE nombre='''
  // + SG1.Cells[1, SG1.row] + '''';
  // ModuloBD.qSS_Qlee1.open;
  //
  // If ModuloBD.qSS_Qlee1.RecordCount = 1 then
  // begin
  // SG1.Cells[0, SG1.row] := ModuloBD.qSS_Qlee1.FieldByName
  // ('id_articulo').AsString;
  // SG1.Cells[1, SG1.row] := ModuloBD.qSS_Qlee1.FieldByName('nombre')
  // .AsString;
  // SG1.Cells[12, SG1.row] :=
  // DateToStr(date() + ModuloBD.qSS_Qlee1.FieldByName('dias_vencimiento')
  // .AsInteger);
  // SG1.Cells[2, SG1.row] := '0.00';
  // SG1.Cells[3, SG1.row] := '0.00';
  // SG1.Cells[4, SG1.row] := '1';
  //
  // if USA_FLETE = false then
  // SG1.Cells[9, SG1.row] := '0.00'
  // else
  // SG1.Cells[9, SG1.row] := ModuloBD.qSS_Qlee1.FieldByName
  // ('flete').AsString;
  //
  // SG1.Cells[10, SG1.row] := FormatFloat('0.00',
  // ModuloBD.qSS_Qlee1.FieldByName('flete').AsInteger *
  // StrToFloat(SG1.Cells[4, SG1.row]));
  // SG1.Cells[5, SG1.row] := FormatFloat('0.00',
  // ModuloBD.qSS_Qlee1.FieldByName('ultprecio').asfloat);
  //
  // end
  // else
  // begin
  // Application.CreateForm(TFrmMArticulos, FrmMArticulos);
  // { Inhabilitando botones del MENU }
  //
  // if CREACION_ARTICULOS_DOC = false then
  // begin
  // FrmMArticulos.Nuevo.Enabled := false;
  // FrmMArticulos.Editar.Enabled := false;
  // FrmMArticulos.Borrar.Enabled := false;
  // FrmMArticulos.Nuevo1.Enabled := false;
  // FrmMArticulos.Editar1.Enabled := false;
  // FrmMArticulos.Borrar1.Enabled := false;
  // end
  // else if CREACION_ARTICULOS_DOC = true then
  // begin
  // FrmMArticulos.Nuevo.Enabled := true;
  // FrmMArticulos.Editar.Enabled := false;
  // FrmMArticulos.Borrar.Enabled := false;
  // FrmMArticulos.Nuevo1.Enabled := true;
  // FrmMArticulos.Editar1.Enabled := false;
  // FrmMArticulos.Borrar1.Enabled := false;
  // end;
  // { ------------------------------------ }
  // FrmMArticulos.EPatron.text := SG1.Cells[1, SG1.row];
  // FrmMArticulos.ShowModal;
  // end;
  // end;
  //
  // // VALIDO FECHA DE VENCIMEINTO
  // if (Key in [VK_TAB]) and ((SG1.col = 13)) then
  // Begin
  //
  // if (SG1.Rows[SG1.row].strings[0] <> '') and
  // (SG1.Rows[SG1.row].strings[0] <> '') then
  // begin
  // try
  // strtodate(SG1.Rows[SG1.row].strings[13]);
  // Except
  // Begin
  // s := 'select DIAS_VENCIMIENTO from articulo where id_articulo=' +
  // SG1.Rows[SG1.row].strings[0];
  // ModuloBD.qSS_Q1.Close;
  // ModuloBD.qSS_Q1.sql.clear;
  // ModuloBD.qSS_Q1.sql.add(s);
  // ModuloBD.qSS_Q1.open;
  // SG1.Rows[SG1.row].strings[13] :=
  // DateToStr(date() + ModuloBD.qSS_Q1.FieldByName('DIAS_VENCIMIENTO')
  // .AsInteger);
  // End;
  // end;
  // end;
  // End;

  if (Key in [VK_TAB]) then
    valido_tab := true
  else
    valido_tab := false;

  FormatSettings.ShortDateFormat := 'DD-MM-YYYY';

  If (SG1.col = 0) and (Key in [VK_TAB]) then
  begin
    ModuloBD.qSS_Q1.sql.clear;
    s := ' SELECT' +
      ' articulo.flete,articulo.id_articulo,articulo.nombre,articulo.precio,articulo.ultprecio, unidad.ABREV,articulo.dias_vencimiento '
      + ' FROM articulo' +
      ' Inner Join conversion_unid ON articulo.ID_ARTICULO = conversion_unid.ID_ARTICULO'
      + ' Inner Join unidad ON conversion_unid.ID_UNID_COMPRA = unidad.ID_UNIDAD'
      + ' WHERE' + ' articulo.ID_ARTICULO =  ' + Quotedstr(SG1.Cells[0, SG1.row]
      ) + ' and articulo.activo=1 ';

    ModuloBD.qSS_Q1.sql.add(s);
    ModuloBD.qSS_Q1.open;
    IdArtIngresado := '';
    If not ModuloBD.qSS_Q1.Eof then
    begin
      IdArtIngresado := ModuloBD.qSS_Q1.FieldByName('id_articulo').AsString;
      SG1.Cells[0, SG1.row] := ModuloBD.qSS_Q1.FieldByName
        ('id_articulo').AsString;
      SG1.Cells[1, SG1.row] := ModuloBD.qSS_Q1.FieldByName('nombre').AsString +
        ' [' + ModuloBD.qSS_Q1.FieldByName('abrev').AsString + ']';
      SG1.Cells[2, SG1.row] := '0.00';
      SG1.Cells[3, SG1.row] := '0.00';
      {
        Aqui le asigna un 1... eso esta malo
        05/11/2020
        by A.N.
      }
      if SG1.Cells[4, SG1.row] = '' then
        SG1.Cells[4, SG1.row] := '1';

      if USA_FLETE = false then
        SG1.Cells[9, SG1.row] := '0.00'
      else
        SG1.Cells[9, SG1.row] := ModuloBD.qSS_Q1.FieldByName('flete').AsString;

      if SG1.Cells[12, SG1.row] = '' then
        SG1.Cells[12, SG1.row] :=
          DateToStr(date() + ModuloBD.qSS_Q1.FieldByName('Dias_vencimiento')
          .AsInteger)
      Else
        SG1.Cells[12, SG1.row] :=
          DateToStr(date() + ModuloBD.qSS_Q1.FieldByName('Dias_vencimiento')
          .AsInteger);

      SG1.Cells[10, SG1.row] := FloatToStr(ModuloBD.qSS_Q1.FieldByName('flete')
        .AsInteger * StrToFloat(SG1.Cells[4, SG1.row]));

      SG1.Cells[5, SG1.row] :=
        Format('%12.2f', [ModuloBD.qSS_Q1.FieldByName('ultprecio').asfloat]);

      {
        Para colocar el foco, en la columna de cantidades
        09/11/2020
        by A.N.
      }
      SG1.col := 3;
    end;
    {
      Aqui validar, que el articulo no haya sido ingresado
      12/11/2020
      by A.N.
    }
    CuentaArticulos := 0;
    for I := 0 to SG1.rowcount - 1 do
      if SG1.Cells[0, I] = IdArtIngresado then
        CuentaArticulos := CuentaArticulos + 1;

    if CuentaArticulos > 1 then
    begin
      showmessage('El artículo recien ingresado, ya existe en la lista!');
      SG1.Cells[0, SG1.rowcount - 1] := '';
      SG1.Cells[1, SG1.rowcount - 1] := '';
      SG1.Cells[2, SG1.rowcount - 1] := '';
      SG1.Cells[3, SG1.rowcount - 1] := '';
      SG1.Cells[4, SG1.rowcount - 1] := '';
      SG1.Cells[5, SG1.rowcount - 1] := '';
      SG1.Cells[6, SG1.rowcount - 1] := '';
      SG1.Cells[7, SG1.rowcount - 1] := '';
      SG1.Cells[8, SG1.rowcount - 1] := '';
      SG1.Cells[9, SG1.rowcount - 1] := '';
      SG1.Cells[10, SG1.rowcount - 1] := '';
      SG1.Cells[11, SG1.rowcount - 1] := '';
      SG1.Cells[12, SG1.rowcount - 1] := '';
      exit;
    end;

    CalcTotales; { SOLO PARA PROBAR }
  end;

  If (SG1.col = 1) and (Key in [VK_TAB]) and (SG1.Cells[0, SG1.row] = '') then
  begin
    ModuloBD.qSS_Qlee1.sql.clear;
    ModuloBD.qSS_Qlee1.sql.add
      ('SELECT id_articulo,nombre,precio,ultprecio,flete,dias_vencimiento FROM articulo WHERE nombre='''
      + SG1.Cells[1, SG1.row] + '''');
    ModuloBD.qSS_Qlee1.open;
    If ModuloBD.qSS_Qlee1.RecordCount = 1 then
    begin
      IdArtIngresado := ModuloBD.qSS_Qlee1.FieldByName('id_articulo').AsString;
      SG1.Cells[0, SG1.row] := ModuloBD.qSS_Qlee1.FieldByName
        ('id_articulo').AsString;
      SG1.Cells[1, SG1.row] := ModuloBD.qSS_Qlee1.FieldByName('nombre')
        .AsString;
      SG1.Cells[12, SG1.row] :=
        DateToStr(date() + ModuloBD.qSS_Qlee1.FieldByName('dias_vencimiento')
        .AsInteger);
      SG1.Cells[2, SG1.row] := '0.00';
      SG1.Cells[3, SG1.row] := '0.00';
      {
        Aqui le asigna un 1... eso esta malo
        05/11/2020
        by A.N.
      }
      if SG1.Cells[4, SG1.row] = '' then
        SG1.Cells[4, SG1.row] := '1';

      if USA_FLETE = false then
        SG1.Cells[9, SG1.row] := '0.00'
      else
        SG1.Cells[9, SG1.row] := ModuloBD.qSS_Qlee1.FieldByName
          ('flete').AsString;

      SG1.Cells[10, SG1.row] :=
        FloatToStr(ModuloBD.qSS_Qlee1.FieldByName('flete').AsInteger *
        StrToFloat(SG1.Cells[4, SG1.row]));
      SG1.Cells[5, SG1.row] :=
        Format('%12.2f', [ModuloBD.qSS_Qlee1.FieldByName('ultprecio').asfloat]);

      {
        Deja el foco en la columna de cantidad
      }
      SG1.col := 3;

      {
        Aqui validar, que el articulo no haya sido ingresado
        12/11/2020
        by A.N.
      }
      CuentaArticulos := 0;
      for I := 0 to SG1.rowcount - 1 do
        if SG1.Cells[0, I] = IdArtIngresado then
          CuentaArticulos := CuentaArticulos + 1;

      if CuentaArticulos > 1 then
      begin
        showmessage('El artículo recien ingresado, ya existe en la lista!');
        SG1.Cells[0, SG1.rowcount - 1] := '';
        SG1.Cells[1, SG1.rowcount - 1] := '';
        SG1.Cells[2, SG1.rowcount - 1] := '';
        SG1.Cells[3, SG1.rowcount - 1] := '';
        SG1.Cells[4, SG1.rowcount - 1] := '';
        SG1.Cells[5, SG1.rowcount - 1] := '';
        SG1.Cells[6, SG1.rowcount - 1] := '';
        SG1.Cells[7, SG1.rowcount - 1] := '';
        SG1.Cells[8, SG1.rowcount - 1] := '';
        SG1.Cells[9, SG1.rowcount - 1] := '';
        SG1.Cells[10, SG1.rowcount - 1] := '';
        SG1.Cells[11, SG1.rowcount - 1] := '';
        SG1.Cells[12, SG1.rowcount - 1] := '';
        exit;
      end;
      CalcTotales; { SOLO PARA PROBAR }
    end
    else
    begin
      if SG1.Cells[1, SG1.row] <> '' then
      begin
        Application.CreateForm(TFrmMArticulos, FrmMArticulos);
        { Inhabilitando botones del MENU }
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
          FrmMArticulos.Nuevo.Enabled := true;
          FrmMArticulos.Editar.Enabled := false;
          FrmMArticulos.Borrar.Enabled := false;
          FrmMArticulos.Nuevo1.Enabled := true;
          FrmMArticulos.Editar1.Enabled := false;
          FrmMArticulos.Borrar1.Enabled := false;
        end;
        { ------------------------------------ }
        FrmMArticulos.EPatron.text := SG1.Cells[1, SG1.row];
        FrmMArticulos.ShowModal;
      end;
    end;

  end;

  // VALIDO FECHA DE VENCIMEINTO
  if (Key in [VK_TAB]) and ((SG1.col = 13)) then
  Begin

    if (SG1.Rows[SG1.row].strings[0] <> '') and
      (SG1.Rows[SG1.row].strings[0] <> '') then
    begin
      try
        strtodate(SG1.Rows[SG1.row].strings[13]);
      Except
        Begin
          s := 'select DIAS_VENCIMIENTO from articulo where id_articulo=' +
            SG1.Rows[SG1.row].strings[0];
          ModuloBD.qSS_Q1.Close;
          ModuloBD.qSS_Q1.sql.clear;
          ModuloBD.qSS_Q1.sql.add(s);
          ModuloBD.qSS_Q1.open;
          SG1.Rows[SG1.row].strings[13] :=
            DateToStr(date() + ModuloBD.qSS_Q1.FieldByName('DIAS_VENCIMIENTO')
            .AsInteger);
        End;
      end;
    end;
  End;
end;

procedure TfrmNuevaGuia.SG1KeyPress(Sender: TObject; var Key: Char);
var
  I, Code: Integer;
  porcentaje: string;
  recargo: real;
  suma: real;
  conver: real;
  divi: real;
  sql: string;
  imp1, imp2: real;
  sumaimp1, sumaimp2, cant, punit, desc, fletetot, recargog: real;
  SubTotal: real;
begin
  //
  // If Key = chr(13) then
  // Key := chr(0);
  //
  // If SG1.col = 0 then
  // begin
  // If not(Key in ['0' .. '9', chr(8)]) then
  // Key := chr(0);
  // end
  // else if SG1.col = 4 then
  // begin
  // If not(Key in ['0' .. '9', chr(8), chr(46)]) then
  // Key := chr(0);
  // end
  // else if SG1.col = 5 then
  // begin
  // If not(Key in ['0' .. '9', chr(8), chr(46)]) then
  // Key := chr(0);
  // end
  // else if SG1.col = 6 then
  // begin
  // If not(Key in ['0' .. '9', chr(8), chr(46)]) then
  // Key := chr(0);
  // end
  // else if SG1.col = 7 then
  // begin
  // If not(Key in ['0' .. '9', chr(8), chr(46)]) then
  // Key := chr(0);
  // end
  // else if SG1.col = 8 then
  // begin
  // If not(Key in ['0' .. '9', chr(8), chr(46)]) then
  // Key := chr(0);
  // end
  // else if SG1.col = 12 then
  // begin
  // If not(Key in ['0' .. '9', chr(8), chr(46)]) then
  // Key := chr(0);
  // end;
  //
  // if SG1.Cells[0, SG1.row] = '' then
  // Begin
  // SG1.Cells[0, SG1.row] := '';
  // End;
  //
  // if SG1.Cells[0, SG1.row] <> '' then
  // begin
  // // **********************NO DEBE INGRESAR CANTIDADES 0 (CERO)
  // if (SG1.col = 5) and ((SG1.Cells[4, SG1.row] = '0') or
  // (SG1.Cells[4, SG1.row] = '0.00') or (SG1.Cells[4, SG1.row] = '')) then
  // begin
  // showmessage('Ingrese sólo números mayores a Cero');
  // SG1.Cells[4, SG1.row] := '';
  // SG1.col := 4;
  // exit;
  // end;
  // // **********************NO DEBE INGRESAR PRECIOS 0 (CERO)
  // if (SG1.col = 6) and ((SG1.Cells[5, SG1.row] = '0') or
  // (SG1.Cells[5, SG1.row] = '0.00') or (SG1.Cells[5, SG1.row] = '')) then
  // begin
  // showmessage('Ingrese sólo números mayores a Cero');
  // SG1.Cells[5, SG1.row] := '';
  // SG1.col := 5;
  // exit;
  // end;
  //
  // // ********************** DESCUENTOS
  // if (SG1.col = 7) then
  // begin
  // // HAY DESCUENTO % TOTAL
  // if txtDescuentoTotal.text <> '' then
  // begin
  //
  // SG1.Cells[6, SG1.row] := trim(txtDescuentoTotal.text);
  // suma := 0;
  // for I := 0 to SG1.rowcount - 1 do
  // if (SG1.Cells[4, I] <> '') and (SG1.Cells[5, I] <> '') then
  // begin
  // suma := suma + (StrToFloat(SG1.Cells[4, I]) *
  // StrToFloat(SG1.Cells[5, I])); // suma cantidad por precio
  // SG1.Cells[7, I] :=
  // Format('%12.2f',
  // [StrToFloat(SG1.Cells[4, I]) * StrToFloat(SG1.Cells[5, I]) *
  // (StrToFloat(txtDescuentoTotal.text) / 100)]);
  // end;
  // end;
  // // HAY DESCUENTO $ TOTAL
  // if txtPesosTotal.text <> '' then
  // begin
  //
  // suma := 0;
  // for I := 0 to SG1.rowcount - 1 do // suma total
  // if (SG1.Cells[4, I] <> '') and (SG1.Cells[5, I] <> '') then
  // suma := suma + (StrToFloat(SG1.Cells[4, I]) *
  // StrToFloat(SG1.Cells[5, I])); // suma total cantidad por precio
  //
  // if (suma <> 0) then
  // divi := (StrToFloat(txtPesosTotal.text) * 100) / suma; // porcentaje
  //
  // for I := 0 to SG1.rowcount - 1 do // colocar % y $ por item
  // if SG1.Cells[0, I] <> '' then
  // begin
  // SG1.Cells[6, I] := Format('%12.2f', [divi]); // %
  // if (SG1.Cells[4, I] <> '') and (SG1.Cells[5, I] <> '') and
  // (SG1.Cells[6, I] <> '') then
  // SG1.Cells[7, I] :=
  // Format('%12.2f',
  // [(StrToFloat(SG1.Cells[4, I]) * StrToFloat(SG1.Cells[5, I])) *
  // (divi / 100)]); // $
  // end;
  // end;
  // // NO HAY DESCUENTO O HAY DESCUENTO INDIVIDUAL
  // if (txtDescuentoTotal.text = '') and (txtPesosTotal.text = '') and
  // (Key = '') then
  // begin
  //
  // if SG1.Cells[6, SG1.row] = '' then
  // SG1.Cells[6, SG1.row] := '0.00'
  // else if (SG1.Cells[4, SG1.row] <> '') and (SG1.Cells[5, SG1.row] <> '')
  // then
  // SG1.Cells[7, SG1.row] :=
  // Format('%12.2f',
  // [(StrToFloat(SG1.Cells[4, SG1.row]) * StrToFloat(SG1.Cells[5,
  // SG1.row])) * StrToFloat(SG1.Cells[6, SG1.row]) / 100]); // $
  //
  // if SG1.Cells[7, SG1.row] = '' then
  // SG1.Cells[7, SG1.row] := '0.00'
  // else if (SG1.Cells[4, SG1.row] <> '') and (SG1.Cells[5, SG1.row] <> '')
  // and (trim(SG1.Cells[4, SG1.row]) <> '0.00') and
  // (trim(SG1.Cells[5, SG1.row]) <> '0.00') then
  // SG1.Cells[6, SG1.row] :=
  // Format('%12.2f', [(StrToFloat(SG1.Cells[7, SG1.row]) * 100) /
  // (StrToFloat(SG1.Cells[4, SG1.row]) * StrToFloat(SG1.Cells[5,
  // SG1.row]))]); // %
  // end;
  // end;
  //
  // // DESCUENTO INDIVIDUAL (COLOCAR % CUANDO ESTA EN LA COLUMNA 8)
  // if (SG1.Cells[5, SG1.row] = '0') or (SG1.Cells[5, SG1.row] = '0.00') or
  // (SG1.Cells[5, SG1.row] = '0.') or (SG1.Cells[5, SG1.row] = '0.000') then
  // SG1.Cells[5, SG1.row] := '';
  //
  // if SG1.col = 8 then
  // if SG1.Cells[7, SG1.row] = '' then
  // SG1.Cells[7, SG1.row] := '0.00'
  // else if (SG1.Cells[4, SG1.row] <> '') and (SG1.Cells[5, SG1.row] <> '')
  // and (SG1.Cells[7, SG1.row] <> '') and
  // (trim(SG1.Cells[4, SG1.row]) <> '0.00') and
  // (trim(SG1.Cells[5, SG1.row]) <> '0.00') then
  // begin
  // // inicio Alejandra
  // if (StrToFloat(SG1.Cells[4, SG1.row]) <= 0) or
  // (StrToFloat(SG1.Cells[5, SG1.row]) <= 0) then
  // begin
  // showmessage('Cantidad debe ser mayor que cero');
  // exit;
  // end;
  // // fin Alejandra
  // SG1.Cells[6, SG1.row] :=
  // Format('%12.2f', [(StrToFloat(SG1.Cells[7, SG1.row]) * 100) /
  // (StrToFloat(SG1.Cells[4, SG1.row]) * StrToFloat(SG1.Cells[5,
  // SG1.row]))]); // %
  // end;
  //
  // end;
  //
  // // ********************** RECARGOS   Y SUBTOTAL
  // if (SG1.col = 10) then
  // begin
  // // CalcTotales;
  // if SG1.Cells[0, SG1.row] = '' then
  // begin
  // // ShowMessage('Debe indicar un artículo');
  // SG1.col := 0;
  // exit;
  // end;
  //
  // if txtRecargo.text <> '' then
  // for I := 0 to SG1.rowcount - 1 do
  // if (SG1.Cells[4, I] <> '') and (SG1.Cells[5, I] <> '') then
  // suma := suma + (StrToFloat(SG1.Cells[4, I]) * StrToFloat(SG1.Cells[5,
  // I])); // suma cantidad por precio
  //
  // // CONVERSION PORCENTAJE A Nº
  // if optPorcentaje.Checked = true then
  // conver := (StrToFloat(txtRecargo.text) / 100) * suma
  // else if optPesos.Checked = true then // no hay conversion, sólo asignación
  // conver := StrToFloat(txtRecargo.text)
  // else if SG1.Cells[8, SG1.row] <> '' then
  // conver := StrToFloat(SG1.Cells[8, SG1.row]);
  //
  // // DIVIDIR RECARGO / TOTAL
  // if (txtRecargo.text <> '') and (suma <> 0) then
  // divi := conver / suma;
  //
  // if (SG1.Cells[8, SG1.row] = '') and (txtRecargo.text = '') then
  // // dejar en cero si no escribió nada
  // SG1.Cells[8, SG1.row] := '0.00';
  //
  // // CARGAR RECARGO EN LA GRILLA
  // if txtRecargo.text <> '' then
  // for I := 0 to SG1.rowcount - 1 do
  // if (SG1.Cells[4, I] <> '') and (SG1.Cells[5, I] <> '') then
  // SG1.Cells[8, I] := Format('%12.2f',
  // [(StrToFloat(SG1.Cells[4, I]) * StrToFloat(SG1.Cells[5, I]))
  // * (divi)]);
  //
  // // SUBTOTAL
  // for I := 0 to SG1.rowcount - 1 do
  // if (SG1.Cells[4, I] <> '') and (SG1.Cells[5, I] <> '') and
  // (SG1.Cells[7, I] <> '') and (SG1.Cells[8, I] <> '') then
  // SG1.Cells[11, I] := Format('%12.2f',
  // [(StrToFloat(SG1.Cells[4, I]) * StrToFloat(SG1.Cells[5, I])) -
  // StrToFloat(SG1.Cells[7, I]) + StrToFloat(SG1.Cells[8, I])]);
  // end;
  //
  // if (Pasando = true) and (SG1.col = 9) then
  // begin
  // // ********************* COLOCAR IMPUESTOS Y TOTAL
  //
  // sumaimp1 := 0;
  // sumaimp2 := 0;
  // for I := 0 to SG1.rowcount - 1 do
  // if (SG1.Cells[0, I] <> '') and (SG1.Cells[11, I] <> '') then
  // begin
  // sql := 'select impuesto1,impuesto2,flete from articulo where id_articulo='''
  // + trim(SG1.Cells[0, I]) + ''' and activo=1';
  // PQueryADO(ModuloBD.qSS, sql, 'o',
  // 'Consulta imp1 e imp2 de tabla articulo');
  // if ModuloBD.qSS.RecordCount <> 0 then
  // begin
  // try
  // cant := StrToFloat(SG1.Cells[4, I]);
  //
  // except
  // cant := 0;
  // end;
  //
  // try
  // punit := StrToFloat(SG1.Cells[5, I]);
  // except
  // punit := 0;
  // end;
  //
  // try
  // desc := StrToFloat(SG1.Cells[7, I]);
  // except
  // desc := 0;
  // end;
  // try
  // recargog := StrToFloat(SG1.Cells[8, I]);
  // except
  // recargog := 0;
  // end;
  //
  // imp1 := ModuloBD.qSS.FieldByName('impuesto1').asfloat / 100;
  // imp2 := ModuloBD.qSS.FieldByName('impuesto2').asfloat / 100;
  // sumaimp1 := sumaimp1 + (((cant * punit) - desc + recargog) * imp1);
  // sumaimp2 := sumaimp2 + (((cant * punit) - desc) * imp2);
  // end;
  //
  // end;
  //
  // Application.ProcessMessages;
  // // ********************** COLOCAR SUBTOTAL
  // suma := 0;
  // for I := 0 to SG1.rowcount - 1 do
  // if (SG1.Cells[11, I] <> '') then
  // suma := suma + StrToFloat(SG1.Cells[11, I]);
  //
  // for I := 0 to SG1.rowcount - 1 do
  // if (SG1.Cells[10, I] <> '') then
  // fletetot := fletetot + StrToFloat(SG1.Cells[10, I]);
  //
  // // lblT.Caption:=Format('%12.2f',[suma]);
  // lbl_total.Caption := Format('%12.2m', [suma]);
  // TFlete.Caption := Format('%12.2m', [fletetot]);
  // lblImp1.Caption := Format('%12.2m', [sumaimp1]);
  // lblImp2.Caption := Format('%12.2m', [sumaimp2]);
  // lblTotal.Caption := Format('%12.2m', [suma + sumaimp1 + sumaimp2]);
  // // ** FIN COLOCAR IMPUESTOS Y TOTALES
  // end;
  //
  // // ********************** COLOCAR SUBTOTAL
  // suma := 0;
  // for I := 0 to SG1.rowcount - 1 do
  // if (SG1.Cells[11, I] <> '') then
  // suma := suma + StrToFloat(SG1.Cells[11, I]);
  // lblT.Caption := Format('%6.2f', [suma]);
  // lbl_total.Caption := Format('%12.2m', [suma]);
  //
  // I := SG1.rowcount;
  // if (SG1.col = 9) and (valido_tab = true) then
  // begin
  // SG1.rowcount := SG1.rowcount + 1;
  // end;
  // // if (SG1.Col=10) and (valido_tab=True) then
  // CalcTotales;

  If Key = chr(13) then
    Key := chr(0);

  If SG1.col = 0 then
  begin
    If not(Key in ['0' .. '9', chr(8)]) then
      Key := chr(0);
  end
  else if SG1.col = 4 then
  begin
    If not(Key in ['0' .. '9', chr(8), chr(46)]) then
      Key := chr(0);
  end
  else if SG1.col = 5 then
  begin
    If not(Key in ['0' .. '9', chr(8), chr(46)]) then
      Key := chr(0);
  end
  else if SG1.col = 6 then
  begin
    If not(Key in ['0' .. '9', chr(8), chr(46)]) then
      Key := chr(0);
  end
  else if SG1.col = 7 then
  begin
    If not(Key in ['0' .. '9', chr(8), chr(46)]) then
      Key := chr(0);
  end
  else if SG1.col = 8 then
  begin
    If not(Key in ['0' .. '9', chr(8), chr(46)]) then
      Key := chr(0);
  end
  else if SG1.col = 12 then
  begin
    If not(Key in ['0' .. '9', chr(8), chr(46)]) then
      Key := chr(0);
  end;

  if SG1.Cells[0, SG1.row] = '' then
  Begin
    SG1.Cells[0, SG1.row] := '';
  End;

    if SG1.Cells[0, SG1.row] <> '' then
  begin
    // **********************NO DEBE INGRESAR CANTIDADES 0 (CERO)
    if (SG1.col = 5) and ((SG1.Cells[4, SG1.row] = '0') or
      (SG1.Cells[4, SG1.row] = '0.00') or (SG1.Cells[4, SG1.row] = '')) then
    begin
      showmessage('Ingrese sólo números mayores a Cero');
      SG1.Cells[4, SG1.row] := '';
      SG1.col := 4;
      exit;
    end;
    // **********************NO DEBE INGRESAR PRECIOS 0 (CERO)
    if (SG1.col = 6) and ((SG1.Cells[5, SG1.row] = '0') or
      (SG1.Cells[5, SG1.row] = '0.00') or (SG1.Cells[5, SG1.row] = '')) then
    begin
      showmessage('Ingrese sólo números mayores a Cero');
      SG1.Cells[5, SG1.row] := '';
      SG1.col := 5;
      exit;
    end;

    // ********************** DESCUENTOS
    if (SG1.col = 7) then
    begin
      // HAY DESCUENTO % TOTAL
      if txtDescuentoTotal.text <> '' then
      begin
        {
          SG1.Rowenabled[6]:=False;
          SG1.Rowenabled[7]:=False;
        }
        for I := 0 to SG1.rowcount - 1 do
          if SG1.Cells[0, I] <> '' then
            SG1.Cells[6, I] := trim(txtDescuentoTotal.text);

        suma := 0;
        for I := 0 to SG1.rowcount - 1 do
          if (SG1.Cells[4, I] <> '') and (SG1.Cells[5, I] <> '') then
          begin
            suma := suma + (StrToFloat(SG1.Cells[4, I]) *
              StrToFloat(SG1.Cells[5, I])); // suma cantidad por precio
            SG1.Cells[7, I] :=
              Format('%12.2f',
              [StrToFloat(SG1.Cells[4, I]) * StrToFloat(SG1.Cells[5, I]) *
              (StrToFloat(txtDescuentoTotal.text) / 100)]);
          end;
      end;
      // HAY DESCUENTO $ TOTAL
      if txtPesosTotal.text <> '' then
      begin
        {
          SG1.rowenabled[6]:=False;
          SG1.rowenabled[7]:=False;
        }
        suma := 0;
        for I := 0 to SG1.rowcount - 1 do // suma total
          if (SG1.Cells[4, I] <> '') and (SG1.Cells[5, I] <> '') then
            suma := suma + (StrToFloat(SG1.Cells[4, I]) *
              StrToFloat(SG1.Cells[5, I])); // suma total cantidad por precio

        if (suma <> 0) then
          divi := StrToFloat(FormatFloat('0.00', StrToFloat(txtPesosTotal.text)
            * 100 / suma)); // porcentaje

        for I := 0 to SG1.rowcount - 1 do // colocar % y $ por item
          if SG1.Cells[0, I] <> '' then
          begin
            SG1.Cells[6, I] := Format('%12.2f', [divi]); // %
            if (SG1.Cells[4, I] <> '') and (SG1.Cells[5, I] <> '') and
              (SG1.Cells[6, I] <> '') then
              SG1.Cells[7, I] :=
                Format('%12.2f',
                [(StrToFloat(SG1.Cells[4, I]) * StrToFloat(SG1.Cells[5, I])) *
                (divi / 100)]); // $
          end;
      end;
      // NO HAY DESCUENTO O HAY DESCUENTO INDIVIDUAL
      if (txtDescuentoTotal.text = '') and (txtPesosTotal.text = '') and
        (Key = '') then
      begin
        {
          SG1.rowenabled[6]:=True;
          SG1.rowenabled[7]:=True;
        }

        if SG1.Cells[6, SG1.row] = '' then
          SG1.Cells[6, SG1.row] := '0.00'
        else if (SG1.Cells[4, SG1.row] <> '') and (SG1.Cells[5, SG1.row] <> '')
        then
          SG1.Cells[7, SG1.row] :=
            Format('%12.2f',
            [(StrToFloat(SG1.Cells[4, SG1.row]) * StrToFloat(SG1.Cells[5,
            SG1.row])) * StrToFloat(SG1.Cells[6, SG1.row]) / 100]); // $

        if SG1.Cells[7, SG1.row] = '' then
          SG1.Cells[7, SG1.row] := '0.00'
        else if (SG1.Cells[4, SG1.row] <> '') and (SG1.Cells[5, SG1.row] <> '')
          and (trim(SG1.Cells[4, SG1.row]) <> '0.00') and
          (trim(SG1.Cells[5, SG1.row]) <> '0.00') then
          SG1.Cells[6, SG1.row] :=
            Format('%12.2f', [(StrToFloat(SG1.Cells[7, SG1.row]) * 100) /
            (StrToFloat(SG1.Cells[4, SG1.row]) * StrToFloat(SG1.Cells[5,
            SG1.row]))]); // %
      end;
    end;

    // DESCUENTO INDIVIDUAL (COLOCAR % CUANDO ESTA EN LA COLUMNA 8)
    if (SG1.Cells[5, SG1.row] = '0') or (SG1.Cells[5, SG1.row] = '0.00') or
      (SG1.Cells[5, SG1.row] = '0.') or (SG1.Cells[5, SG1.row] = '0.000') then
      SG1.Cells[5, SG1.row] := '';

    if SG1.col = 8 then
      if SG1.Cells[7, SG1.row] = '' then
        SG1.Cells[7, SG1.row] := '0.00'
      else if (SG1.Cells[4, SG1.row] <> '') and (SG1.Cells[5, SG1.row] <> '')
        and (SG1.Cells[7, SG1.row] <> '') and
        (trim(SG1.Cells[4, SG1.row]) <> '0.00') and
        (trim(SG1.Cells[5, SG1.row]) <> '0.00') then
      begin
        // inicio Alejandra
        if (StrToFloat(SG1.Cells[4, SG1.row]) <= 0) or
          (StrToFloat(SG1.Cells[5, SG1.row]) <= 0) then
        begin
          showmessage('Cantidad debe ser mayor que cero');
          exit;
        end;
        // fin Alejandra
        SG1.Cells[6, SG1.row] :=
          Format('%12.2f', [(StrToFloat(SG1.Cells[7, SG1.row]) * 100) /
          (StrToFloat(SG1.Cells[4, SG1.row]) * StrToFloat(SG1.Cells[5,
          SG1.row]))]); // %
      end;

  end;

  // ********************** RECARGOS   Y SUBTOTAL
  {
    if txtRecargo.Text<>'' then //activa o desactiva columna recargos
    SG1.rowenabled[8]:=False
    else
    SG1.rowenabled[8]:=True;
  }
  if (SG1.col = 10) then
  begin
    // CalcTotales;
    if SG1.Cells[0, SG1.row] = '' then
    begin
      // ShowMessage('Debe indicar un artículo');
      SG1.col := 0;
      exit;
    end;

    if txtRecargo.text <> '' then
      for I := 0 to SG1.rowcount - 1 do
        if (SG1.Cells[4, I] <> '') and (SG1.Cells[5, I] <> '') then
          suma := suma + (StrToFloat(SG1.Cells[4, I]) * StrToFloat(SG1.Cells[5,
            I])); // suma cantidad por precio

    // CONVERSION PORCENTAJE A Nº
    if optPorcentaje.Checked = true then
      conver := (StrToFloat(txtRecargo.text) / 100) * suma
    else if optPesos.Checked = true then // no hay conversion, sólo asignación
      conver := StrToFloat(txtRecargo.text)
    else if SG1.Cells[8, SG1.row] <> '' then
      conver := StrToFloat(SG1.Cells[8, SG1.row]);

    // DIVIDIR RECARGO / TOTAL
    if (txtRecargo.text <> '') and (suma <> 0) then
      divi := conver / suma;

    if (SG1.Cells[8, SG1.row] = '') and (txtRecargo.text = '') then
      // dejar en cero si no escribió nada
      SG1.Cells[8, SG1.row] := '0.00';

    // CARGAR RECARGO EN LA GRILLA
    if txtRecargo.text <> '' then
      for I := 0 to SG1.rowcount - 1 do
        if (SG1.Cells[4, I] <> '') and (SG1.Cells[5, I] <> '') then
          SG1.Cells[8, I] := Format('%12.2f',
            [(StrToFloat(SG1.Cells[4, I]) * StrToFloat(SG1.Cells[5, I]))
            * (divi)]);

    // SUBTOTAL
    for I := 0 to SG1.rowcount - 1 do
    begin
      SubTotal := 0;
      if (SG1.Cells[4, I] <> '') and (SG1.Cells[5, I] <> '') and
        (SG1.Cells[7, I] <> '') and (SG1.Cells[8, I] <> '') then
      begin
        SubTotal := (StrToFloat(SG1.Cells[4, I]) * StrToFloat(SG1.Cells[5, I]))
          - StrToFloat(SG1.Cells[7, I]) + StrToFloat(SG1.Cells[8, I]);
        SG1.Cells[11, I] := Format('%12.2f', [SubTotal]);
      end;
    end;
  end;

  if (Pasando = true) and (SG1.col = 9) then
  begin
    // ********************* COLOCAR IMPUESTOS Y TOTAL
    sumaimp1 := 0;
    sumaimp2 := 0;
    for I := 0 to SG1.rowcount - 1 do
      if (SG1.Cells[0, I] <> '') and (SG1.Cells[11, I] <> '') then
      begin
        sql := 'select impuesto1,impuesto2,flete from articulo where id_articulo='''
          + trim(SG1.Cells[0, I]) + ''' and activo=1';
        PQueryADO(ModuloBD.qSS, sql, 'o',
          'Consulta imp1 e imp2 de tabla articulo');

        if ModuloBD.qSS.RecordCount <> 0 then
        begin
          try
            cant := StrToFloat(SG1.Cells[4, I]);

          except
            cant := 0;
          end;

          try
            punit := StrToFloat(SG1.Cells[5, I]);
          except
            punit := 0;
          end;

          try
            desc := StrToFloat(SG1.Cells[7, I]);
          except
            desc := 0;
          end;
          try
            recargog := StrToFloat(SG1.Cells[8, I]);
          except
            recargog := 0;
          end;

          imp1 := ModuloBD.qSS.FieldByName('impuesto1').asfloat / 100;
          imp2 := ModuloBD.qSS.FieldByName('impuesto2').asfloat / 100;
          sumaimp1 := sumaimp1 + (((cant * punit) - desc + recargog) * imp1);
          sumaimp2 := sumaimp2 + (((cant * punit) - desc) * imp2);
        end;

      end;

    Application.ProcessMessages;
    // ********************** COLOCAR SUBTOTAL
    suma := 0;
    for I := 0 to SG1.rowcount - 1 do
      if (SG1.Cells[11, I] <> '') then
        suma := suma + StrToFloat(SG1.Cells[11, I]);

    for I := 0 to SG1.rowcount - 1 do
      if (SG1.Cells[10, I] <> '') then
        fletetot := fletetot + StrToFloat(SG1.Cells[10, I]);

    // lblT.Caption:=Format('%12.2f',[suma]);
    lbl_total.Caption := Format('%12.2m', [suma]);
    TFlete.Caption := Format('%12.2m', [fletetot]);
    lblImp1.Caption := Format('%12.2m', [sumaimp1]);
    lblImp2.Caption := Format('%12.2m', [sumaimp2]);
    lblTotal.Caption := Format('%12.2m', [suma + sumaimp1 + sumaimp2]);
    // ** FIN COLOCAR IMPUESTOS Y TOTALES
  end;

  // ********************** COLOCAR SUBTOTAL
  {
    Parche
    09/11/2020
    by A.N.
  }
  for I := 0 to SG1.rowcount - 1 do
  begin
    SubTotal := 0;
    if (SG1.Cells[4, I] <> '') and (SG1.Cells[5, I] <> '') and
      (SG1.Cells[7, I] <> '') and (SG1.Cells[8, I] <> '') then
    begin
      SubTotal := (StrToFloat(SG1.Cells[4, I]) * StrToFloat(SG1.Cells[5, I])) -
        StrToFloat(SG1.Cells[7, I]) + StrToFloat(SG1.Cells[8, I]);
      SG1.Cells[11, I] := Format('%12.2f', [SubTotal]);
    end;
  end;

  suma := 0;
  for I := 0 to SG1.rowcount - 1 do
    if (SG1.Cells[11, I] <> '') then
      suma := suma + StrToFloat(SG1.Cells[11, I]);
  lblT.Caption := Format('%6.2f', [suma]);
  lbl_total.Caption := Format('%12.2m', [suma]);

  {
    SOLO AGREGAR UNA FILA NUEVA, si es que la ultima tiene informacion
    12/11/2020
    by A.N.
  }
  I := SG1.rowcount;
  if (SG1.col = 9) and (valido_tab = true) then
    if SG1.Cells[0, I - 1] <> '' then
      SG1.rowcount := SG1.rowcount + 1;

  CalcTotales;

end;
// ****************************************************************************//

// ****************************************************************************//
procedure TfrmNuevaGuia.Button2Click(Sender: TObject);
begin
  frmMGuiaSinOrden.buscador.text := '';
  Close;
end;

// ****************************************************************************//
procedure TfrmNuevaGuia.txt_codigoKeyPress(Sender: TObject; var Key: Char);
begin
  If not(Key in ['0' .. '9', chr(8)]) then
    Key := chr(0);
end;

// ****************************************************************************//
procedure TfrmNuevaGuia.txt_codigoExit(Sender: TObject);
begin
  If txt_codigo.text <> '' then
  begin
    ModuloBD.qSS_Q1.sql.clear;
    ModuloBD.qSS_Q1.sql.add
      ('SELECT id_proveedor,nombre,rut,dv FROM proveedor WHERE id_proveedor=' +
      txt_codigo.text);
    ModuloBD.qSS_Q1.open;

    if not ModuloBD.qSS_Q1.Eof then
    begin
      txt_codigo.text := ModuloBD.qSS_Q1.FieldByName('id_proveedor').AsString;
      txt_nombre.text := ModuloBD.qSS_Q1.FieldByName('nombre').AsString;
      txt_rut.text := ModuloBD.qSS_Q1.FieldByName('rut').AsString;
      txt_dv.text := ModuloBD.qSS_Q1.FieldByName('dv').AsString;
    end
    else
    begin
      Application.CreateForm(TFormMProv, FormMProv);
      FormMProv.ShowModal;
      FormMProv.Destroy;
    end;
  end;

end;

// ****************************************************************************//
procedure TfrmNuevaGuia.txt_nombreExit(Sender: TObject);
begin
  If txt_nombre.text <> '' then
  begin
    ModuloBD.qSS_Q1.sql.clear;
    ModuloBD.qSS_Q1.sql.add
      ('SELECT id_proveedor, nombre,rut,dv FROM proveedor WHERE nombre=''' +
      txt_nombre.text + '''');
    ModuloBD.qSS_Q1.open;

    if not ModuloBD.qSS_Q1.Eof then
    begin
      txt_codigo.text := ModuloBD.qSS_Q1.FieldByName('id_proveedor').AsString;
      txt_nombre.text := ModuloBD.qSS_Q1.FieldByName('nombre').AsString;
      txt_rut.text := ModuloBD.qSS_Q1.FieldByName('rut').AsString;
      txt_dv.text := ModuloBD.qSS_Q1.FieldByName('dv').AsString;
    end
    else
    begin
      Application.CreateForm(TFormMProv, FormMProv);
      FormMProv.Ebus.text := txt_nombre.text;
      FormMProv.ShowModal;
      FormMProv.Destroy;
    end;
  end;
end;

// ****************************************************************************//
procedure TfrmNuevaGuia.SG1SetEditText(Sender: TObject; ACol, ARow: Integer;
  const Value: String);
var
  s: string;
  Cont, J, FilaActual: Integer;
  impuesto, impuesto2, SubTotal, recargo, desc, ila, Iva, cantidad, precio,
    suma, FleteU, recargo_total, total_neto, total_iva, total_ila, Ttotal,
    TFlete, fleteg, descg, pdescg: real;
  I: Integer;
begin

  /// /////////////////////////////////////////////////////////////////////////////////////////////////////////
  /// NUEVO CALCULO DE GRILLA
  ///

  total_neto := 0.00;
  total_iva := 0.00;
  total_ila := 0.00;
  Ttotal := 0.00;

  if (SG1.col = 4) and (SG1.Cells[1, SG1.row] <> '') and
    (SG1.Cells[0, SG1.row] <> '') or (SG1.col = 5) and
    (SG1.Cells[1, SG1.row] <> '') and (SG1.Cells[0, SG1.row] <> '') or
    (SG1.col = 6) and (SG1.Cells[1, SG1.row] <> '') and
    (SG1.Cells[0, SG1.row] <> '') or (SG1.col = 8) and
    (SG1.Cells[1, SG1.row] <> '') and (SG1.Cells[0, SG1.row] <> '') or
    (SG1.col = 7) and (SG1.Cells[1, SG1.row] <> '') and
    (SG1.Cells[0, SG1.row] <> '') or (SG1.col = 9) and
    (SG1.Cells[1, SG1.row] <> '') and (SG1.Cells[0, SG1.row] <> '') then
  begin
    s := 'Select impuesto1,impuesto2,flete from articulo where id_articulo=' +
      SG1.Cells[0, SG1.row];
    ModuloBD.qSS_Q1.Close;
    ModuloBD.qSS_Q1.sql.clear;
    ModuloBD.qSS_Q1.sql.add(s);
    ModuloBD.qSS_Q1.open;

    impuesto := ModuloBD.qSS_Q1.FieldByName('impuesto1').asfloat / 100;
    impuesto2 := ModuloBD.qSS_Q1.FieldByName('impuesto2').asfloat / 100;
    // TOTAL FLETE
    if trim(SG1.Cells[10, SG1.row]) = '' then
      fleteg := 0;

    if trim(SG1.Cells[8, SG1.row]) = '' then
      recargo := 0
    Else
      recargo := StrToFloat(SG1.Cells[8, SG1.row]);

    if (trim(SG1.Cells[9, SG1.row]) <> '') And
      (trim(SG1.Cells[4, SG1.row]) <> '') then
      SG1.Cells[10, SG1.row] :=
        Format('%12.2f',
        [(StrToFloat(SG1.Cells[9, SG1.row]) * StrToFloat(SG1.Cells[4,
        SG1.row]))])
    Else
      SG1.Cells[10, SG1.row] := '0.0';

    if (SG1.col = 6) and (trim(SG1.Cells[6, SG1.row]) <> '') and
      (trim(SG1.Cells[4, SG1.row]) <> '') and (trim(SG1.Cells[5, SG1.row]) <> '')
    then
    begin
      descg := ((StrToFloat(SG1.Cells[4, SG1.row]) * StrToFloat(SG1.Cells[5,
        SG1.row])) / 100) * StrToFloat(SG1.Cells[6, SG1.row]);
      SG1.Cells[7, SG1.row] := Format('%12.2f', [(descg)]);
    end;

    if (SG1.col = 7) and (trim(SG1.Cells[7, SG1.row]) <> '') and
      (trim(SG1.Cells[4, SG1.row]) <> '') and (trim(SG1.Cells[5, SG1.row]) <> '')
    then
    begin
      descg := (StrToFloat(SG1.Cells[7, SG1.row]) /
        (StrToFloat(SG1.Cells[4, SG1.row]) * StrToFloat(SG1.Cells[5,
        SG1.row]))) * 100;
      SG1.Cells[6, SG1.row] := Format('%12.2f', [(descg)]);
    end;

    suma := 0.00;
    if (trim(txtRecargo.text) <> '') and (optPesos.Checked) then
    begin
      for I := 0 to SG1.rowcount - 1 do
      begin
        if (SG1.Cells[4, I] <> '') and (SG1.Cells[0, I] <> '') then
        begin
          cantidad := StrToFloat(SG1.Cells[4, I]);

          if trim(SG1.Cells[5, I]) = '' then
            precio := 0.00
          Else
            precio := StrToFloat(SG1.Cells[5, I]);

          suma := suma + (cantidad * precio);
        end;
      end; // Fin FOR

      recargo_total := StrToFloat(txtRecargo.text) / suma;
      for I := 1 to SG1.rowcount - 1 do
        if (SG1.Cells[4, I] <> '') and (SG1.Cells[5, I] <> '') then
          SG1.Cells[8, I] := Format('%12.2f',
            [(StrToFloat(SG1.Cells[5, I]) * StrToFloat(SG1.Cells[4, I])) *
            (recargo_total)]);
    end; // FIN if

    if (trim(txtRecargo.text) <> '') and (optPorcentaje.Checked) then
    begin
      recargo_total := StrToFloat(txtRecargo.text) / 100;
      for I := 1 to SG1.rowcount - 1 do
        if (SG1.Cells[2, I] <> '') and (SG1.Cells[3, I] <> '') then
          SG1.Cells[8, I] := Format('%12.2f',
            [(StrToFloat(SG1.Cells[2, I]) * StrToFloat(SG1.Cells[3, I])) *
            (recargo_total)]);
    end; // Fin IF

    if (trim(SG1.Cells[4, SG1.row]) <> '') and
      (trim(SG1.Cells[5, SG1.row]) <> '') then
      SubTotal := ((StrToFloat(SG1.Cells[4, SG1.row]) * StrToFloat(SG1.Cells[5,
        SG1.row])) + recargo) - desc
    Else
      SubTotal := 0;

    SG1.Cells[11, SG1.row] := Format('%12.2f', [(SubTotal)]);

    Iva := 0.0;
    ila := 0.0;
    J := 0;

    for J := 0 to SG1.rowcount - 1 do
    begin
      if (SG1.Cells[0, J] <> '') and (SG1.Cells[4, J] <> '') and
        (SG1.Cells[5, J] <> '') then
      begin

        s := 'Select impuesto1,impuesto2,flete from articulo where id_articulo='
          + SG1.Cells[0, J];
        ModuloBD.qSS_Q1.Close;
        ModuloBD.qSS_Q1.sql.clear;
        ModuloBD.qSS_Q1.sql.add(s);
        ModuloBD.qSS_Q1.open;

        if SG1.Cells[6, J] = '' then
          SG1.Cells[7, J] := '0'
        Else
          SG1.Cells[7, J] := Format('%12.2f',
            [((StrToFloat(SG1.Cells[4, J]) * StrToFloat(SG1.Cells[5, J])) / 100)
            * StrToFloat(SG1.Cells[6, J])]);

        if SG1.Cells[7, J] = '' then
          desc := 0.00
        Else
          desc := (StrToFloat(SG1.Cells[7, J]) / (StrToFloat(SG1.Cells[4, J]) *
            StrToFloat(SG1.Cells[5, J]))) * 100;

        suma := 0.00;
        if (trim(txtRecargo.text) <> '') and (optPesos.Checked) then
        begin
          for I := 0 to SG1.rowcount - 1 do
          begin
            if (SG1.Cells[4, I] <> '') and (SG1.Cells[0, I] <> '') then
            begin
              cantidad := StrToFloat(SG1.Cells[4, I]);

              if trim(SG1.Cells[5, I]) = '' then
                precio := 0.00
              Else
                precio := StrToFloat(SG1.Cells[5, I]);

              suma := suma + (cantidad * precio);
            end;
          end; // Fin FOR

          recargo_total := StrToFloat(txtRecargo.text) / suma;
          for I := 0 to SG1.rowcount - 1 do
            if (SG1.Cells[4, I] <> '') and (SG1.Cells[5, I] <> '') then
              SG1.Cells[8, I] :=
                Format('%12.2f',
                [(StrToFloat(SG1.Cells[4, I]) * StrToFloat(SG1.Cells[5, I])) *
                (recargo_total)]);
        end; // FIN if

        if (trim(txtRecargo.text) <> '') and (optPorcentaje.Checked) then
        begin
          recargo_total := StrToFloat(txtRecargo.text) / 100;
          for I := 0 to SG1.rowcount - 1 do
            if (SG1.Cells[2, I] <> '') and (SG1.Cells[3, I] <> '') then
              SG1.Cells[8, I] :=
                Format('%12.2f',
                [(StrToFloat(SG1.Cells[4, I]) * StrToFloat(SG1.Cells[5, I])) *
                (recargo_total)]);
        end; // Fin IF

        if SG1.Cells[8, J] <> '' then
          recargo := StrToFloat(SG1.Cells[8, J])
        Else
          recargo := 0.00;

        impuesto := ModuloBD.qSS_Q1.FieldByName('impuesto1').AsInteger / 100;
        impuesto2 := ModuloBD.qSS_Q1.FieldByName('impuesto2').AsInteger / 100;

        if trim(SG1.Cells[5, J]) = '' then
          SG1.Cells[5, J] := '0.0';

        if trim(SG1.Cells[10, J]) = '' then
          SG1.Cells[10, J] := '0.0';

        /// CANTIDAD * PRECIO MENOS DESCUENTO
        SubTotal := (StrToFloat(SG1.Cells[4, J]) * StrToFloat(SG1.Cells[5,
          J])) - desc;
        Iva := (SubTotal + StrToFloat(SG1.Cells[10, J]) + recargo) * impuesto;
        ila := SubTotal * impuesto2;
        /// TOTAl (PRECIO+DESCUENTO) + RECARGO
        SG1.Cells[11, J] := Format('%12.2f',
          [(SubTotal + StrToFloat(SG1.Cells[10, J]))]);

        total_neto := (total_neto + StrToFloat(SG1.Cells[5, J]) +
          recargo) - desc;
        TFlete := TFlete + StrToFloat(SG1.Cells[10, J]);
        Ttotal := total_neto + total_iva + total_ila + TFlete;

      end;
    end;
  end;
  CalcTotales;
end;

// ****************************************************************************//
procedure TfrmNuevaGuia.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  _FrmNuevaGuia := false;
end;

// ****************************************************************************//
procedure TfrmNuevaGuia.chkActivarCodigoBarraClick(Sender: TObject);
var
  J: Integer;
begin
  if chkActivarCodigoBarra.Checked = true then
  begin
    grpCodigoBarra.Enabled := true;
    lblCodigo.Enabled := true;
    txtCodigo.Enabled := true;
    btnEnter.Enabled := true;
    chkIngresarCantidad.Enabled := true;
    txtCodigo.SetFocus;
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

// ****************************************************************************//
procedure TfrmNuevaGuia.btnEnterClick(Sender: TObject);
var
  sql: string;
  cantidad: string;
  I, Code: Integer;
  F: extended;
  NombreArticulo: string;
begin
  if txtCodigo.text = '' then
  begin
    txtCodigo.SetFocus;
    exit;
  end;

  // BUSCAR EL CODIGO DE BARRA
  sql := 'SELECT id_articulo, nombre FROM articulo ' +
    'WHERE codigo_barra_ucompra=''' + trim(txtCodigo.text) + '''';
  PQueryADO(ModuloBD.qSS_QBarra, sql, 'o', 'Consulta código de barra');
  if ModuloBD.qSS_QBarra.Eof then
  begin
    Application.messagebox('¡Código de barra no existe!', 'Error',
      MB_ICONERROR);
    cantidad := '';
    txtCodigo.text := '';
    txtCodigo.SetFocus;
    exit;
  end;

  // SI ES QUE HAY QUE INGRESAR CANTIDAD AL TIRO
  if chkIngresarCantidad.Checked = true then
  begin
    Code := 1;
    NombreArticulo := ModuloBD.qSS_QBarra.FieldByName('nombre').AsString;
    while Code <> 0 do
    begin
      cantidad := InputBox('BackOffice',
        NombreArticulo + ' - Ingrese cantidad : ', '');
      Val(trim(cantidad), F, Code);
      // BOTON ESCAPE
      if cantidad = '' then
      begin
        Code := 0;
        txtCodigo.text := '';
        txtCodigo.SetFocus;
        exit;
      end;
      // VALIDAR CANTIDAD
      if Code <> 0 then
        MessageDlg('¡Ingrese una cantidad válida!', mtError, [mbOk], 0);
    end;
  end;

  SG1.row := SG1.rowcount - 1;
  SG1.col := 0;
  SG1.Cells[SG1.col, SG1.row] := ModuloBD.qSS_QBarra.FieldByName
    ('id_articulo').AsString;

  SG1.SetFocus;
  SG1SetEditText(Sender, SG1.col, SG1.row, '.');

  if cantidad <> '' then
    SG1.Cells[4, SG1.row] := trim(cantidad);

  // RELLENAR CASILLAS NUEVAS
  SG1.Cells[6, SG1.row] := '0.00';
  SG1.Cells[7, SG1.row] := '0.00';
  SG1.Cells[8, SG1.row] := '0.00';

  TabulaGrilla;

  CalcTotales;
  Application.ProcessMessages;
  txtCodigo.text := '';
  txtCodigo.SetFocus;

end;

// ****************************************************************************//
procedure TfrmNuevaGuia.txtCodigoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Ord(Key) = 13 then
  begin
    btnEnterClick(Sender);
    txtCodigo.text := '';
    txtCodigo.SetFocus;
  end;
end;

// ****************************************************************************//
procedure TfrmNuevaGuia.chkIngresarCantidadClick(Sender: TObject);
begin
  txtCodigo.SetFocus;
end;

// ****************************************************************************//
procedure TfrmNuevaGuia.optDescuentoTotalClick(Sender: TObject);
begin
  txtDescuentoTotal.Enabled := true;
  txtDescuentoTotal.Color := clWhite;
  txtDescuentoTotal.text := '0';
  txtPesosTotal.text := '';

  txtPesosTotal.Color := clBtnFace;
  txtPesosTotal.Enabled := false;

  CalcTotales;
  txtDescuentoTotal.SetFocus;

end;

procedure TfrmNuevaGuia.optDescuentoTotalExit(Sender: TObject);
begin

end;

// ****************************************************************************//
procedure TfrmNuevaGuia.optDescuentoIndividualClick(Sender: TObject);
begin
  txtDescuentoTotal.Enabled := false;
  txtDescuentoTotal.Color := clBtnFace;
  txtPesosTotal.Enabled := false;
  txtPesosTotal.Color := clBtnFace;
end;

// ****************************************************************************//
procedure TfrmNuevaGuia.optNingunoClick(Sender: TObject);
var
  I: Integer;
begin
  txtDescuentoTotal.Enabled := false;
  txtDescuentoTotal.Color := clBtnFace;
  txtPesosTotal.Enabled := false;
  txtPesosTotal.Color := clBtnFace;
  txtDescuentoTotal.text := '';
  txtPesosTotal.text := '';

  for I := 0 to SG1.rowcount - 1 do
  begin
    if SG1.Cells[0, I] <> '' then
    begin
      SG1.Cells[6, I] := '0.00';
      SG1.Cells[7, I] := '0.00';
    end;
  end;

  CalcTotales;
end;

// ****************************************************************************//
procedure TfrmNuevaGuia.optPesosClick(Sender: TObject);
begin
  txtRecargo.Enabled := true;
  txtRecargo.Color := clWhite;
  txtRecargo.SetFocus;
  CalcTotales;
  // btnCalcularClick(Sender);
end;

// ****************************************************************************//
procedure TfrmNuevaGuia.optPorcentajeClick(Sender: TObject);
begin
  // btnCalcularClick(Sender);

  txtRecargo.Enabled := true;
  txtRecargo.Color := clWhite;
  txtRecargo.SetFocus;
  CalcTotales;
end;

// ****************************************************************************//
procedure TfrmNuevaGuia.optNadaClick(Sender: TObject);
var
  I: Integer;
begin
  txtRecargo.Color := clBtnFace;
  txtRecargo.Enabled := false;
  txtRecargo.text := '';
  for I := 0 to SG1.rowcount - 1 do
    if SG1.Cells[0, I] <> '' then
      SG1.Cells[8, I] := '0.00';

  CalcTotales;
end;

// ****************************************************************************//
procedure TfrmNuevaGuia.txtDescuentoTotalKeyPress(Sender: TObject;
  var Key: Char);
var
  I, Code: Integer;
begin
  if (Ord(Key) in [13]) then
  begin
    CalcTotales;
    exit;
  end;

  if not(Ord(Key) in [48 .. 57, 8]) then
  begin
    Key := chr(0);
    exit;
  end;
end;

// ****************************************************************************//
procedure TfrmNuevaGuia.optPesosTotalClick(Sender: TObject);
begin
  txtPesosTotal.Enabled := true;
  txtPesosTotal.Color := clWhite;
  txtPesosTotal.text := '0';
  txtDescuentoTotal.text := '';

  txtDescuentoTotal.Color := clBtnFace;
  txtDescuentoTotal.Enabled := false;

  CalcTotales;

  txtPesosTotal.SetFocus;
end;

// ****************************************************************************//
procedure TfrmNuevaGuia.txtDescuentoTotalExit(Sender: TObject);
var
  I: Integer;
begin
  if txtDescuentoTotal.text = '' then
    txtDescuentoTotal.text := '0';

  if optDescuentoTotal.Checked = true then
  begin
    if StrToInt(txtDescuentoTotal.text) > 100 then
    begin
      Application.Title := 'Advertencia';
      showmessage(' El descuento no puede ser superior a 100 %');
      txtDescuentoTotal.text := '0';
      exit;
    end;

  end;
  for I := 0 to SG1.rowcount - 1 do
    if SG1.Rows[I].strings[0] <> '' then
    begin
      SG1.row := I;
      SG1.col := 0;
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
      SendKeys('{TAB}', false);
      SendKeys('{TAB}', false);
      SendKeys('{TAB}', false);
      SendKeys('{TAB}', false);
      SendKeys('{TAB}', false);
    end;

  // TabulaGrilla;

  CalcTotales;
end;

procedure TfrmNuevaGuia.txtPesosTotalExit(Sender: TObject);
begin
  if txtPesosTotal.text = '' then
    txtPesosTotal.text := '0';

  SG1.SetFocus;
  SG1.row := 0;
  SG1.col := 0;

  // TabulaGrilla;
  CalcTotales;

end;

procedure TfrmNuevaGuia.txtRecargoExit(Sender: TObject);
var
  I: Integer;
begin

  if txtRecargo.text = '' then
    txtRecargo.text := '0';

  if optPorcentaje.Checked = true then
  begin
    if StrToInt(txtRecargo.text) > 100 then
    begin
      Application.Title := 'Advertencia';
      showmessage(' El recargo no puede ser superior a 100 %');
      txtRecargo.text := '0';
      exit;
    end;

  end;
  // SG1.SetFocus;
  // SG1.row := 0;
  // SG1.col := 0;
  for I := 0 to SG1.rowcount - 1 do
    if SG1.Rows[I].strings[0] <> '' then
    begin
      SG1.row := I;
      SG1.col := 0;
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
      SendKeys('{TAB}', false);
      SendKeys('{TAB}', false);
      SendKeys('{TAB}', false);
      SendKeys('{TAB}', false);
      SendKeys('{TAB}', false);

    end;
  CalcTotales;
end;

procedure TfrmNuevaGuia.chk_bcompraClick(Sender: TObject);
begin
  if chk_bcompra.Checked then
    cbx_bcompra.Enabled := true
  else
    cbx_bcompra.Enabled := false;
end;

procedure TfrmNuevaGuia.FormActivate(Sender: TObject);
begin
  FilPinta := -1;
  ColPinta := -1;

  if USA_BODEGA_COMPRA then
  begin
    cbx_bcompra.Visible := true;
    chk_bcompra.Visible := true;
    Label28.Visible := true;
  end
  else
  begin
    cbx_bcompra.Visible := false;
    chk_bcompra.Visible := false;
    Label28.Visible := false;
  end;

  If USA_FECHA_VENCIMIENTO = false Then
  Begin
    SG1.ColWidths[12] := -1;
    Label30.Visible := false;
  End;

  if USA_FLETE = false then
  Begin

  End;

end;

procedure TfrmNuevaGuia.txt_nguiaExit(Sender: TObject);
var
  s: string;
begin
  if trim(txt_nguia.text) = '0' then
  begin
    showmessage('El número de Guia no puede ser 0');
    txt_nguia.SetFocus;
    exit;
  end;

  if (trim(txt_nguia.text) = '') and (txt_codigo.text = '') then
  begin
    showmessage('El número de Guia no Valido');
    txt_nguia.SetFocus;
    exit;
  end;

  if trim(txt_nguia.text) <> '' then
  begin
    s := 'select nguia from guia where id_proveedor = ' + trim(txt_codigo.text)
      + ' and nguia = ' + trim(txt_nguia.text) +
      ' and id_guiacentralizador is NULL';
    PQueryADO(ModuloBD.qSS, s, 'o', 'Consultando Nº guia si existe');
    if not ModuloBD.qSS.Eof then
    begin
      showmessage
        ('El número de Guia ya existe para este proveedor, favor cambielo');
      txt_nguia.text := '';
      txt_nguia.SetFocus;
    end;
  end;
end;

procedure TfrmNuevaGuia.SG1DrawCell(Sender: TObject; ACol, ARow: Integer;
  Rect: TRect; State: TGridDrawState);
begin
  if (ARow = FilPinta) then
  begin
    SG1.Canvas.Brush.Color := ClRed;
    SG1.Canvas.FillRect(SG1.CellRect(ACol, FilPinta));
  end;
end;

procedure TfrmNuevaGuia.SG1GetEditMask(Sender: TObject; ACol, ARow: Integer;
  var Value: string);
begin
  if ACol = 12 then
    Value := '##-##-####';
end;

procedure TfrmNuevaGuia.Button1Click(Sender: TObject);
Var
  s, IdLocal: string;
  WS_EstadoGuia: webServicePortType;
  I, KeyLocal: Integer;
  NombreLocal, RutLocal: string;
  IdOrden: string;
begin
  if NOT(USA_WEBSERVICE) then
  begin
    showmessage('Esta función solo esta habilitada para usar con EasyCloud');
    exit;
  end;

  if MessageDlg
    ('¿Está seguro que quiere RECHAZAR la guia enviada de EasyCloud?',
    mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    FormatSettings.ShortDateFormat := 'YYYY-MM-DD';
    s := 'select id_local,nombre,rut from conf_sistema';
    PQueryADO(ModuloBD.qSS_Q1, s, 'o', 'ID_LOCAL OC: WebService');
    IdLocal := ModuloBD.qSS_Q1.FieldByName('id_local').AsString;
    NombreLocal := ModuloBD.qSS_Q1.FieldByName('nombre').AsString;
    RutLocal := ModuloBD.qSS_Q1.FieldByName('rut').AsString;

    KeyLocal := NumOrga(UpperCase(IdLocal + NombreLocal + RutLocal));

    WS_EstadoGuia := GetwebServicePortType();
    WS_EstadoGuia.RecibeEstadoGuia(IntToStr(KeyLocal),
      txt_id_guia_original.text, IdLocal, '5');

    s := 'select id_orden from guia where id_guia=' +
      txt_id_guia_recepcionada.text;
    PQueryADO(ModuloBD.qSS_Q1, s, 'o', '');
    IdOrden := ModuloBD.qSS_Q1.FieldByName('id_orden').AsString;

    s := 'delete from guia where id_guia=' + txt_id_guia_recepcionada.text;
    PQueryADO(ModuloBD.qSS_Q1, s, 'e', 'Eliminando Guia X Rechazo EC');

    s := 'delete from detalle_guia where id_guia=' +
      txt_id_guia_recepcionada.text;
    PQueryADO(ModuloBD.qSS_Q1, s, 'e', 'Eliminando Detalle_Guia X Rechazo EC');

    if IdOrden <> '' then
    begin
      s := 'UPDATE orden SET guia=''E'' where id_orden=' + IdOrden;
      PQueryADO(ModuloBD.qSS_Q1, s, 'e', '');
    end;

    frmMGuiaSinOrden.FormShow(Sender);
    Close;
  end;
end;

end.
