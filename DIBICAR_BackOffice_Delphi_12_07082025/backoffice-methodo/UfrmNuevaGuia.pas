unit UfrmNuevaGuia;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, Buttons, Db, frmMGuiasSinOrden, strutils,
  ComCtrls, Sndkey32, DBCtrls, decgral, AdvObj, BaseGrid, AdvGrid, Vcl.ExtCtrls,
  ufrmutilitarios,
  Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  GuiaCloud = record
    id_articulo: string;
    cantidad: string;
  end;

  TfrmNuevaGuia = class(TForm)
    btn_Agrega: TcxButton;
    btn_Elimina: TcxButton;
    Label9: TLabel;
    btn_graba: TcxButton;
    Q1: TADOQuery;
    Button2: TcxButton;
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
    btnEnter: TcxButton;
    chkIngresarCantidad: TCheckBox;
    QBarra: TADOQuery;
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
    Qlee1: TADOQuery;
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
    Qbcompra: TADOQuery;
    cbx_bcompra: TDBLookupComboBox;
    Button1: TcxButton;
    SG1: TStringGrid;
    QlockFactura: TADOQuery;
    QShowFactura: TADOQuery;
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
    memrecetas: TFDMemTable;
    memrecetasidreceta: TIntegerField;
    memrecetascostoporcion: TFloatField;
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
    procedure SG1SelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);

  private
    { Private declarations }
    function ValidarNuevaGuia: Boolean;
    function PPP(id_articulo: Integer; enstock: real; preciounit: real;
      cant: real): real;
  public
    { Public declarations }
    NuevoConBoton: Boolean;
    articulos_salir: Boolean;
    function LogGuia(squery, detalle: string): Boolean;
    function LastId: Integer;
  end;

var

  frmNuevaGuia: TfrmNuevaGuia;
  Pasando: Boolean;
  FilPinta, ColPinta: Integer;
  GrillaCloud: Array [0 .. 500] of GuiaCloud;

implementation

uses DmBD, UFrmMArticulos, UFrmMProv, shared, Main, EasyCloud, UFrmRptGuiasD,
  FrmAlertaInvPausado;

{$R *.DFM}

var
  valido_tab, validomonto: Boolean;
  //USA_RECALCULO_COSTO: Boolean;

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
var
  s: string;
begin
  _FrmNuevaGuia := true;

  chk_bcompra.Checked := false;
  cbx_bcompra.Enabled := false;

  Pasando := true;

  Inicializa;

  modulobd.qSS.sql.clear;

  modulobd.qSS.sql.add
    ('SELECT max(cast(nguia as varchar)) as maxima FROM guia');

  modulobd.qSS.open;

  If (txt_guia_recepcionada.Visible = true) and
    (trim(txt_guia_recepcionada.text) <> '') then
  begin // carga datos de guia recepcionada por centralizador
    CargaDatos;
    TabulaGrilla;
  end;

  // CargaDatos;
  if not Qbcompra.Active then
  begin
    Qbcompra.Active := true;

  end;
  // BY HSB
  s := 'select codigo,valor,activo from parametro where codigo=248';
  modulobd.qSS_Query1.Close;
  modulobd.qSS_Query1.sql.clear;
  modulobd.qSS_Query1.sql.add(s);
  modulobd.qSS_Query1.open;

  if modulobd.qSS_Query1.FieldByName('valor').AsInteger = 1 then
  begin
    s := 'select diafiscal from conf_sistema ';
    modulobd.qSS_Query1.Close;
    modulobd.qSS_Query1.sql.clear;
    modulobd.qSS_Query1.sql.add(s);
    modulobd.qSS_Query1.open;

    cbx_fecha.date := modulobd.qSS_Query1.FieldByName('diafiscal').Asdatetime;

  end
  else
  begin
    cbx_fecha.date := date();
  end;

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
  Q1.sql.clear;
  Q1.sql.add
    (' SELECT d.ID_GUIA,d.ID_ARTICULO,d.CANTIDAD,d.PRECIO,d.CANTIDAD2,d.PRECIO2,a.Nombre, `DESC_MONTO`, `RECARGO`, `RECARGO_MONTO` '
    + ' FROM detalle_guia d,articulo a' + ' WHERE d.id_guia = ' +
    txt_id_guia_recepcionada.text + ' AND ' + ' a.id_articulo=d.id_articulo');
  Q1.open;

  SG1.rowcount := 0;
  Descto := '0.00';

  // ** RECUPERAR DESCUENTOS Y RECARGOS DE LA GUIA
  sql := 'SELECT desc_porcent, desc_monto, recargo_porcent, recargo_monto FROM guia WHERE id_guia = '
    + QuotedStr(txt_id_guia_recepcionada.text);
  PQueryADO(modulobd.qSS, sql, 'o', 'Consulta descuento y recargo');
  if (modulobd.qSS.FieldByName('desc_porcent').AsString <> '') then
  begin
    optDescuentoTotal.Checked := true;
    txtDescuentoTotal.text := modulobd.qSS.FieldByName('desc_porcent').AsString;
    Descto := modulobd.qSS.FieldByName('desc_porcent').AsString;
  end;
  if (modulobd.qSS.FieldByName('desc_monto').AsString <> '') then
  begin
    optPesosTotal.Checked := true;
    txtPesosTotal.text := modulobd.qSS.FieldByName('desc_monto').AsString;
  end;
  if (modulobd.qSS.FieldByName('recargo_porcent').AsString <> '') then
  begin
    optPorcentaje.Checked := true;
    txtRecargo.text := modulobd.qSS.FieldByName('recargo_porcent').AsString;
  end;
  if (modulobd.qSS.FieldByName('recargo_monto').AsString <> '') then
  begin
    optPesos.Checked := true;
    txtRecargo.text := modulobd.qSS.FieldByName('recargo_monto').AsString;
  end;
  // ** fin recuperar descuentos

  for I := 0 to 500 do
  begin
    GrillaCloud[I].id_articulo := '';
    GrillaCloud[I].cantidad := '';
  end;

  I := 0;
  While not Q1.Eof do
  begin
    SG1.Cells[0, SG1.rowcount - 1] :=
      trim(Q1.FieldByName('id_articulo').AsString);
    SG1.Cells[1, SG1.rowcount - 1] := trim(Q1.FieldByName('Nombre').AsString);
    SG1.Cells[2, SG1.rowcount - 1] :=
      Format('%12.2f', [Q1.FieldByName('Cantidad').asfloat]);
    SG1.Cells[3, SG1.rowcount - 1] :=
      Format('%12.2f', [Q1.FieldByName('Precio').asfloat]);
    SG1.Cells[4, SG1.rowcount - 1] :=
      Format('%12.2f', [Q1.FieldByName('Cantidad2').asfloat]);
    SG1.Cells[5, SG1.rowcount - 1] :=
      Format('%12.2f', [Q1.FieldByName('Precio2').asfloat]);
    SG1.Cells[6, SG1.rowcount - 1] := Descto;
    SG1.Cells[7, SG1.rowcount - 1] :=
      Format('%12.2f', [Q1.FieldByName('desc_monto').asfloat]);
    SG1.Cells[8, SG1.rowcount - 1] :=
      Format('%12.2f', [Q1.FieldByName('recargo_monto').asfloat]);

    If (Q1.FieldByName('Cantidad').asfloat <> 0) or
      (Q1.FieldByName('Precio').asfloat <> 0) then
    begin
      // SG1.iseditable(0,sg1.RowCount-1):=false;
      // SG1.iseditable(1,sg1.RowCount-1):=false;
      // SG1.EditCell[1,SG1.rowcount-1]:=false;
    end
    else
    begin
      // SG1.iseditable(0,sg1.RowCount-1):=true;
      // SG1.iseditable(1,sg1.RowCount-1):=true;
      // SG1.EditCell[0,SG1.rowcount-1]:=true;
      // SG1.EditCell[1,SG1.rowcount-1]:=true;
    end;

    GrillaCloud[I].id_articulo := trim(Q1.FieldByName('id_articulo').AsString);
    GrillaCloud[I].cantidad :=
      trim(Format('%12.2f', [Q1.FieldByName('Cantidad2').asfloat]));

     if moduloBd.qSS_Q1.FieldByName('Fecha_vencimiento').IsNull then
     begin

       SG1.Cells[12, SG1.rowcount - 1] := '';

     end
     else
     begin

       SG1.Cells[12, SG1.rowcount - 1] := formatdatetime('dd-mm-yyyy',
         moduloBd.qSS_Q1.fieldbyname('Fecha_vencimiento').Asdatetime);

     end;


    Q1.Next;
    I := I + 1;
    If not Q1.Eof then
      SG1.rowcount := SG1.rowcount + 1;

  end;

  Q1.sql.clear;
  Q1.sql.add
    (' SELECT p.id_proveedor, p.nombre, p.rut, p.dv, g.fecha, g.id_mov FROM  guia g left join proveedor p on (g.id_proveedor=p.id_proveedor) '
    + ' WHERE g.id_guia = ' + txt_id_guia_recepcionada.text + '  ' + ' ');
  Q1.open;

  If not Q1.Eof then
  begin
    txt_codigo.text := Q1.FieldByName('id_proveedor').AsString;
    txt_nombre.text := Q1.FieldByName('nombre').AsString;
    txt_rut.text := Q1.FieldByName('rut').AsString;
    txt_dv.text := Q1.FieldByName('dv').AsString;
    cbx_fecha.date := Q1.FieldByName('fecha').Asdatetime;
    // eid_mov.text:=Q1.fieldbyname('id_mov').asstring;
  end;

  CalcTotales;

  // ------- copiar en sg2 el contenido de sg1
 // Application.ProcessMessages;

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
  recargo_total, total_neto, total_iva, total_ila, Ttotal, totflete, fleteg,
    descg, pdescg: real;
  sql, s: string;

begin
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
      Q1.Close;
      Q1.sql.clear;
      Q1.sql.add(s);
      Q1.open;

      if SG1.Cells[6, J] = '' then
        SG1.Cells[7, J] := '0'
      Else
      begin
        // BY HSB
        if not optNinguno.Checked then
        begin

          SG1.Cells[7, J] := Format('%12.2f',
            [((StrToFloatdef(SG1.Cells[4, J], 0) * StrToFloatdef(SG1.Cells[5,
            J], 0)) / 100) * StrToFloatdef(SG1.Cells[6, J], 0)]);

        end;
      end;
      if SG1.Cells[7, J] = '' then
        desc := 0.00
      Else
        desc := StrToFloatdef(SG1.Cells[7, J], 0);

      suma := 0.00;
      if (trim(txtRecargo.text) <> '') and (optPesos.Checked) then
      begin
        for I := 0 to SG1.rowcount - 1 do
        begin
          if (SG1.Cells[4, I] <> '') and (SG1.Cells[0, I] <> '') then
          begin
            cantidad := StrToFloatdef(SG1.Cells[4, I], 0);

            if trim(SG1.Cells[5, I]) = '' then
              precio := 0.00
            Else
              precio := StrToFloatdef(SG1.Cells[5, I], 0);

            suma := suma + (cantidad * precio);
          end;
        end; // Fin FOR

        recargo_total := StrToFloatdef(txtRecargo.text, 0) / suma;
        for I := 0 to SG1.rowcount - 1 do
          if (SG1.Cells[4, I] <> '') and (SG1.Cells[5, I] <> '') then
            SG1.Cells[8, I] :=
              Format('%12.2f',
              [(StrToFloatdef(SG1.Cells[4, I], 0) * StrToFloatdef(SG1.Cells[5,
              I], 0)) * (recargo_total)]);
      end; // FIN if

      if (trim(txtRecargo.text) <> '') and (optPorcentaje.Checked) then
      begin
        recargo_total := StrToFloatdef(txtRecargo.text, 0) / 100;
        for I := 0 to SG1.rowcount - 1 do
          if (SG1.Cells[2, I] <> '') and (SG1.Cells[3, I] <> '') then
            SG1.Cells[8, I] :=
              Format('%12.2f',
              [(StrToFloatdef(SG1.Cells[4, I], 0) * StrToFloatdef(SG1.Cells[5,
              I], 0)) * (recargo_total)]);
      end; // Fin IF

      if SG1.Cells[8, J] <> '' then
        recargo := StrToFloatdef(SG1.Cells[8, J], 0)
      Else
        recargo := 0.00;

      impuesto := Q1.FieldByName('impuesto1').asfloat / 100;
      impuesto2 := Q1.FieldByName('impuesto2').asfloat / 100;

      if trim(SG1.Cells[5, J]) = '' then
        SG1.Cells[5, J] := '0.0';

      if trim(SG1.Cells[10, J]) = '' then
        SG1.Cells[10, J] := '0.0';

      /// CANTIDAD * PRECIO MENOS DESCUENTO
      SubTotal := (StrToFloatdef(SG1.Cells[4, J], 0) *
        StrToFloatdef(SG1.Cells[5, J], 0)) - desc;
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
      totflete := totflete + StrToFloatdef(SG1.Cells[10, J], 0);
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

function TfrmNuevaGuia.LastId: Integer;
begin
  result := 0;
  modulobd.qSS1.Close;
  modulobd.qSS1.sql.text := 'select IDENT_CURRENT(' + QuotedStr('guia') +
    ') as lastid';
  modulobd.qSS1.open;
  result := modulobd.qSS1.FieldByName('lastid').AsInteger;

end;

function TfrmNuevaGuia.LogGuia(squery, detalle: string): Boolean;
Var
  ArchLog: TextFile;
  NombreLog: String;
begin

  NombreLog := ExtractFilePath(ParamStr(0)) + 'LogGUIA.txt';
  AssignFile(ArchLog, NombreLog);
{$I-}
  append(ArchLog);
{$I+}
  if IOResult <> 0 then
    Rewrite(ArchLog);

  Writeln(ArchLog, DateToStr(date) + ' - ' + TimeToStr(time));
  Writeln(ArchLog, detalle);

  Writeln(ArchLog, squery);

  Writeln(ArchLog,
    '--------------------------------------------------------------------------------------');
  CloseFile(ArchLog);

end;

// ******************************************************************//
{ procedure TfrmNuevaGuia.BorraCeldas;
  var i:integer;
  begin
  For i:=0 to SG1.rowcount-1 do
  SG1.Rows[i].clear;

  SG1.RowCount:=0;
  end; }
// ******************************************************************//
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

   if  (trim(SG1.Cells[2, SG1.row]) = '0.00')
   and (trim(SG1.Cells[3, SG1.row]) = '0.00')
   or (trim(SG1.Cells[0, SG1.row]) = '') then begin

      for I := SG1.row to SG1.rowcount - 1
      do  SG1.Rows[I] := SG1.Rows[I + 1];

      if   SG1.rowcount > 1
      then SG1.rowcount := SG1.rowcount - 1;

   end;

   if (SG1.rowcount = 1) and (SG1.Cells[0, 1] = '') then begin

      lblT.Caption      := '0';
      lbl_total.Caption := '0.00';
      lblImp1.Caption   := '0.00';
      lblImp2.Caption   := '0.00';
      lblTotal.Caption  := '0.00';

   end;

   CalcTotales;

end;

// ****************************************************************************//
function TfrmNuevaGuia.ValidarNuevaGuia: Boolean;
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
      If (trim(SG1.Cells[4, I]) = '') or (StrToFloatdef(SG1.Cells[4, I], 0) = 0)
      then
      begin
        // Showmessage('Campo en blanco, ingrese algun valor.');
        showmessage('El campo debe ser mayor que cero'); // Alejandra
        SG1.row := I;
        SG1.col := 4;
        SG1.SetFocus;
        exit;
      end;

      If (trim(SG1.Cells[5, I]) = '') or (StrToFloatdef(SG1.Cells[5, I], 0) = 0)
      then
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

   I, id_guia, id_mov, id_articulo, fila, id_turno, KeyLocal, AnioInt : integer;

   id_operador, aux5, aux, aux6, s, DescuentoPorcentaje, DescuentoPesos, RecargoPorcentaje, RecargoPesos,
   desc, reca, id_guia_origen, Id_articulo_padre, ID_GuiaTxt, BodegaMerma, dfechavenc, IdDid, DetalleDid,
   RespDID, IdLocal, NombreLocal, RutLocal, IdOrden, Fecha_venc, dia, mes, anno, sCANTIDAD, sPRECIO,
   sCANTIDAD2, sPRECIO2, sDESC_MONTO, sfleteunit, sdesc_porc, sRECARGO_MONTO, IdComision, FechaStr : string;

   aux2, aux3, aux4, invxcompra, suma, resu, precioPonderado, saldoArt, stockartant, cant_articulo, costoArt,
   TSaldoartAntCostoArtAnt, TSaldoartAnt, CostoArtAnt, PUnitCompra, TSaldoArt, vaimp1, vaimp2, imp1, imp2,
   impuesto_temporal, CantDidArt, TotalDid, ValorFlete, CPPflete, cantunid, costoactual : real;

   todobien, sqlOK, ExisteDid: Boolean;

   Ws_Did, WS_RecibeGuia: webServicePortType;

   fecha_valida: TDateTimePicker;

begin

   memrecetas.Close;
   memrecetas.open;
   memrecetas.EmptyDataSet;

   if Length(trim(txt_nguia.Text)) > 20 then begin

      ShowMessage('El numero de guia no puede ser mayor a 20 digitos');

      exit;

   end;

   if USA_PAUSA_INVENTARIO then begin

      s := 'select cierre_iniciado from conf_sistema';
      modulobd.qSS_Qtransformacion.Close;
      modulobd.qSS_Qtransformacion.sql.clear;
      modulobd.qSS_Qtransformacion.sql.add(s);
      modulobd.qSS_Qtransformacion.open;

      if modulobd.qSS_Qtransformacion.FieldByName('cierre_iniciado').AsInteger = 1 then begin

         Application.CreateForm(TUFrmAlertaInvPausado, UFrmAlertaInvPausado);
         UFrmAlertaInvPausado.ShowModal;
         UFrmAlertaInvPausado.Destroy;

         exit;

      end;

   end;

   frmMGuiaSinOrden.buscador.text := '';

   CalcTotales;

   if validomonto = true then begin

      showmessage('Error en el descuento');
      btn_graba.Enabled := true;
      validomonto := false;

      exit;

   end;

   if   not ValidarNuevaGuia
   then exit;

    // codigo agregado por notepad++

    VALOR_RESPUESTA := MessageDlg('EL ACTUAL DOCUMENTO ESTA VALORIZADO EN:' + #13#13 + ' $' +
            lblTotal.Caption + '. ¿ESTA CORRECTO?', mtConfirmation, [mbYes, mbNo], 0);

    if (VALOR_RESPUESTA <> 1) and (VALOR_RESPUESTA <> 6) then begin

       Exit;

    end;

   USA_RECALCULO_COSTO := true;

   if trim(txt_nguia.text) <> '' then begin

      s := 'select nguia from guia where id_proveedor = ' + trim(txt_codigo.text)
         + ' and nguia = ' + trim(txt_nguia.text)
         + ' and id_guiacentralizador is NULL';

      if   not(PQueryADO(modulobd.qSS, s, 'o', 'Consultando Nº guia si existe'))
      then Exit;

      if not modulobd.qSS.Eof then begin

        showmessage('El número de Guia ya existe para este proveedor, favor cambielo');
        txt_nguia.text := '';
        txt_nguia.SetFocus;
        exit;

      end;

   end;

   if trim(txt_nguia.text) = '' then begin

      showmessage('Debe ingresar número de Guia, favor ingresar');
      exit;

   end;

   if chk_bcompra.Checked then begin

      if trim(cbx_bcompra.text) = '' then begin

         showmessage('Bodega de Compra inválida');
         cbx_bcompra.SetFocus;
         exit;

      end;

   end;

   if (optDescuentoTotal.Checked = true) and (txtDescuentoTotal.text = '') then begin

      showmessage('¡Complete descuento total!');
      txtDescuentoTotal.SetFocus;
      exit;

   end;

   if (optPesosTotal.Checked = true) and (txtPesosTotal.text = '') then begin

      showmessage('¡Complete pesos total!');
      txtPesosTotal.SetFocus;
      exit;

   end;

   Pasando := false;

   for I := 0 to SG1.rowcount - 1 do begin

      if   ((SG1.Cells[6, I] = '')
      or   (SG1.Cells[7, I] = '')
      or   (SG1.Cells[8, I] = '')
      or   (SG1.Cells[11, I] = ''))
      and  (SG1.Cells[0, I] <> '')
      then begin

         showmessage('¡Complete los datos de los artículos!');
         exit;

      end;

   end;

   if chk_bcompra.Checked then begin

     if   Application.messagebox(pchar('¿ESTA SEGURO USAR LA BODEGA DE COMPRA ' + cbx_bcompra.text + '?'), 'CONFIRME', MB_OKCANCEL) = ID_CANCEL
     then exit;

   end;

   ModuloBD.bd_sqlserver.BeginTrans;

   try

      lbl_total.Caption := StringReplace(lbl_total.Caption, ',', '', [rfReplaceAll]);
      lbl_total.Caption := StringReplace(lbl_total.Caption, '$', '', [rfReplaceAll]);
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

      DescuentoPorcentaje := txtDescuentoTotal.text;
      DescuentoPesos := txtPesosTotal.text;

      if   optPorcentaje.Checked
      then RecargoPorcentaje := txtRecargo.text
      else RecargoPorcentaje := '';

      if   optPesos.Checked
      then RecargoPesos := txtRecargo.text
      else RecargoPesos := '';

      if   (trim(txt_guia_recepcionada.text) <> '') and (txt_guia_recepcionada.Visible = true)
      then id_guia_origen := txt_id_guia_original.text
      else id_guia_origen := '';

      for I := 0 to SG1.rowcount - 1 do begin

         if trim(SG1.Cells[0, I]) <> '' then

         for fila := I + 1 to SG1.rowcount - 1 do begin

            if trim(SG1.Cells[0, fila]) <> '' then

            if   (StrToInt(SG1.Cells[0, I]) = StrToInt(SG1.Cells[0, fila]))
            then exit;


         end;

      end;

      if txt_id_guia_original.text = '' then begin

         if txt_nguia.text = '' then begin

            showmessage('Existe un problema al guardar la Guia');
            exit;

         end;

         FormatSettings.DateSeparator   := '-';
         FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

         s := 'INSERT INTO guia (NGUIA, FECHA, ESTADO, id_proveedor, id_mov, ESTADO2, Fecha_sistema, DESC_PORCENT,'
            + 'DESC_MONTO, RECARGO_PORCENT, RECARGO_MONTO, fletetotal, ID_GUIA_ORIGEN) '
            + 'VALUES ('
            + '''' + txt_nguia.text + ''','
            + '''' + DateToStr(cbx_fecha.date) +''','
            + '''S'','
            + '''' + txt_codigo.text + ''','
            + ' null,'
            + '''1'','
            + '''' + DateToStr(date) + ''','
            + StrOKOrNull(DescuentoPorcentaje) + ','
            + StrOKOrNull(DescuentoPesos) +','
            + StrOKOrNull(RecargoPorcentaje) + ','
            + StrOKOrNull(RecargoPesos) +','
            + TFlete.Caption + ','
            + StrOKOrNull(id_guia_origen)
            + ')';

         LogGuia(s, 'Proceso: Inserta en Guia');

         if   not(PQueryADO(Q1, s, 'e', 'Ingresando guía sin orden'))
         then Exit;

         s := 'SELECT SCOPE_IDENTITY() AS ultimo';

         if   not(PQueryADO(modulobd.qSS, s, 'o', 'Obteniendo ultimo ID_GUIA'))
         then Exit;

         ID_GuiaTxt := modulobd.qSS.FieldByName('ultimo').AsString;

         if (trim(txt_guia_recepcionada.text) <> '') and (txt_guia_recepcionada.Visible = true) then begin

            if   not(PQueryADO(Q1, 'DELETE FROM guia WHERE id_guia = ' + QuotedStr(txt_id_guia_recepcionada.text), 'e', ''))
            then Exit;

            if not(PQueryADO(Q1, 'DELETE FROM detalle_guia WHERE id_guia = ' + QuotedStr(txt_id_guia_recepcionada.text), 'e', ''))
            then Exit;

         end;

         if   not(PQueryADO(Q1, 'DELETE FROM detalle_guia WHERE id_guia=' + QuotedStr(ID_GuiaTxt), 'e', ''))
         then Exit;

         for I := 0 to SG1.rowcount - 1 do

         if trim(SG1.Cells[0, I]) <> '' then begin

            if   trim(SG1.Cells[7, I]) <> '0.00'
            then desc := SG1.Cells[7, I]
            else desc := '0';

            if   trim(SG1.Cells[8, I]) <> '0.00'
            then reca := SG1.Cells[8, I]
            else reca := '0';

            FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

            if (SG1.Rows[I].strings[12] <> '') and (Trim(StringReplace(SG1.Rows[I].strings[12], '-', '', [rfReplaceAll])) <> '') then begin

               FechaStr := SG1.Rows[I].strings[12];

               if TryStrToInt(Copy(FechaStr, 1, 4), AnioInt) and (AnioInt > 1900) and (AnioInt < 2100) then begin

                  // Formato: YYYY-MM-DD
                  anno := Copy(FechaStr, 1, 4);
                  Mes  := Copy(FechaStr, 6, 2);
                  Dia  := Copy(FechaStr, 9, 2);

               end
               else begin

                  // Formato: DD-MM-YYYY
                  Dia  := Copy(FechaStr, 1, 2);
                  Mes  := Copy(FechaStr, 4, 2);
                  anno := Copy(FechaStr, 7, 4);

               end;


               fecha_valida := TDateTimePicker.Create(nil);

               fecha_valida.date := StrToDate(anno + '-' + mes + '-' + dia);

               SG1.Rows[I].strings[12] := Fechabd(fecha_valida.date);

               fecha_valida.free;

               Fecha_venc := anno + '-' + mes + '-' + dia;

            end;

            if   SG1.Cells[2, I] = ''
            then sCANTIDAD := '0'
            else sCANTIDAD := AnsiReplaceStr(SG1.Cells[2, I], ',', '.');

            if   SG1.Cells[3, I] = ''
            then sPRECIO := '0'
            else sPRECIO := AnsiReplaceStr(SG1.Cells[3, I], ',', '.');

            if   SG1.Cells[4, I] = ''
            then sCANTIDAD2 := '0'
            else sCANTIDAD2 := AnsiReplaceStr(SG1.Cells[4, I], ',', '.');

            if   SG1.Cells[5, I] = ''
            then sPRECIO2 := '0'
            else sPRECIO2 := AnsiReplaceStr(SG1.Cells[5, I], ',', '.');

            if   SG1.Cells[7, I] = ''
            then sDESC_MONTO := '0'
            else sDESC_MONTO := AnsiReplaceStr(SG1.Cells[7, I], ',', '.');

            if   SG1.Cells[9, I] = ''
            then sfleteunit := '0'
            else sfleteunit := AnsiReplaceStr(SG1.Cells[9, I], ',', '.');

            if   SG1.Cells[6, I] = ''
            then sdesc_porc := '0'
            else sdesc_porc := AnsiReplaceStr(SG1.Cells[6, I], ',', '.');

            if   SG1.Cells[8, I] = ''
            then sRECARGO_MONTO := '0'
            else sRECARGO_MONTO := AnsiReplaceStr(SG1.Cells[8, I], ',', '.');

            s := 'select codigo,valor,activo from parametro where codigo=248';

            modulobd.qSS_Query1.Close;
            modulobd.qSS_Query1.sql.clear;
            modulobd.qSS_Query1.sql.add(s);
            modulobd.qSS_Query1.open;

{
            FormatSettings.ShortDateFormat := 'YYYY-MM-DD';

            Fecha_venc := SG1.rows[i].strings[12];

            dia        := copy(Fecha_venc, 1, 2);
            mes        := copy(Fecha_venc, 4, 2);
            anno       := copy(Fecha_venc, 7, 4);
            Fecha_venc := trim(anno) + '-' + trim(mes) + '-' + trim(dia);
}

           if  (trim(Fecha_venc) = '') or (trim(Fecha_venc) = '- -')
           or  (trim(Fecha_venc) = '--') then
            s := 'INSERT INTO detalle_guia (ID_GUIA, ID_ARTICULO, CANTIDAD, PRECIO, CANTIDAD2, PRECIO2, DESC_MONTO,'
               + 'fleteunit, desc_porc, RECARGO_MONTO) '
               + ' VALUES ('
               + ID_GuiaTxt + ','
               + SG1.Cells[0, I] + ','
               + sCANTIDAD + ','
               + sPRECIO + ','
               + sCANTIDAD2 + ','
               + sPRECIO2 + ','
               + sDESC_MONTO + ','
               + sfleteunit + ','
               + sdesc_porc + ','
               + sRECARGO_MONTO +')'

           else
            s := 'INSERT INTO detalle_guia (ID_GUIA, ID_ARTICULO, CANTIDAD, PRECIO, CANTIDAD2, PRECIO2, DESC_MONTO,'
               + 'fleteunit, desc_porc, RECARGO_MONTO, fecha_vencimiento) '
               + ' VALUES ('
               + ID_GuiaTxt + ','
               + SG1.Cells[0, I] + ','
               + sCANTIDAD + ','
               + sPRECIO + ','
               + sCANTIDAD2 + ','
               + sPRECIO2 + ','
               + sDESC_MONTO + ','
               + sfleteunit + ','
               + sdesc_porc + ','
               + sRECARGO_MONTO + ','
               + '''' + Fecha_venc + ''')';

            // BY HSB
            LogGuia(s, 'Proceso: Inserta en Detalle_Guia');

            if   not(PQueryADO(Q1, s, 'e', 'Ingresando guía sin orden'))
            then Exit;

         end;

      end
      else ID_GuiaTxt := txt_id_guia_recepcionada.text;

      if   chk_bcompra.Checked
      then aux := ' BODEGA COMPRA: (' + IntToStr(cbx_bcompra.keyvalue) + ') '
      else aux := '';

      if   not(PQueryADO(Q1, 'select id_operador from operador where login = ' + QuotedStr(mainform.login), 'o', ''))
      then Exit;

      id_operador := Q1.FieldByName('id_operador').AsString;

      id_turno := FnSelectTurno;

      if   GetIP(Host, IP, Err)
      then IP := IP
      else IP := '';

      FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

      s := 'insert into operador_transaccion (id_operador, login, id_tipo_registro, N_registro, fecha, observacion, hora,'
         + 'turno, NUMERO_IP) values('
         + id_operador + ','
         + '''' + mainform.login + ''','
         + IntToStr(4) + ','
         + txt_nguia.text + ','
         + '''' + DateToStr(date) + ''','
         + '''' + 'Ingresó la guia guia N° ' + txt_nguia.text + ' sin Orden asociada del proveedor ' + txt_nombre.text + '. ' + aux + ''','
         + '''' + TimeToStr(time) + ''','
         + IntToStr(id_turno) + ','
         + '''' + IP + ''')';

      if   not(PQueryADO(modulobd.qSS_Q1, s, 'e', ''))
      then Exit;

      s := 'insert into movart (tipo, fecha, descripcion, id_comision, centralizado) values ('
         + '4,'
         + '''' + DateToStr(cbx_fecha.date) + ''','
         + '''Ingresa Guia nº ' + txt_nguia.text + ' Proveedor nº ' + txt_codigo.text + ''','
         + ''''+ID_COMISION_CENTRALIZADO + ''','
         + '1)';

      if   not(PQueryADO(modulobd.qSS, s, 'e', ''))
      then Exit;

      s := 'SELECT SCOPE_IDENTITY() AS ultimo';

      if   not(PQueryADO(modulobd.qSS, s, 'o', ''))
      then Exit;

      id_mov := modulobd.qSS.FieldByName('ultimo').AsInteger;

      s := 'select id_bodega from bodega where merma = 1';

      if   not(PQueryADO(modulobd.qSS, s, 'o', ''))
      then Exit;

      if   modulobd.qSS.RecordCount > 0
      then BodegaMerma := modulobd.qSS.FieldByName('id_bodega').AsString
      else BodegaMerma := '0';

      s := 'update guia set id_mov=' + IntToStr(id_mov) + ' where id_guia= ' + ID_GuiaTxt;

      if   not(PQueryADO(Q1, s, 'e', ''))
      then Exit;

      insertofolioinventario := false;

      repeat

        modulobd.qSS_Query1.Close;

        s := 'insert into folio_inventario (ID_DOCUMENTO, ID_MOV, ID_TIPO_REGISTRO, DESCRIPCION, FECHA) values ('
           + ID_GuiaTxt + ','
           + IntToStr(id_mov) + ','
           + '4,'
           + QuotedStr('Guia SIN ORDEN') + ','
           + QuotedStr(DateToStr(cbx_fecha.date))
           + ')';

        modulobd.qSS_Query1.sql.text := s;
        modulobd.qSS_Query1.ExecSQL;

        modulobd.qryexecute.Close;
        modulobd.qryexecute.sql.text := 'select ID_DOCUMENTO from folio_inventario where ID_DOCUMENTO=' + ID_GuiaTxt;
        modulobd.qryexecute.open;

        if   modulobd.qryexecute.recordcount > 0
        then insertofolioinventario := true;

      until insertofolioinventario;

      ExisteDid := false;

      if txt_id_guia_original.text <> '' then begin

         for I := 0 to SG1.rowcount - 1 do

         if trim(SG1.Cells[0, I]) <> '' then begin

            if   trim(SG1.Cells[0, I]) <> GrillaCloud[I].id_articulo
            then ExisteDid := true;

            if   trim(SG1.Cells[4, I]) <> GrillaCloud[I].cantidad
            then ExisteDid := true;

         end;

      end;

      for I := 0 to SG1.rowcount - 1 do begin

         if trim(SG1.Cells[0, I]) <> '' then begin

            s := 'select id_bodega, precio, id_ArtPadre from articulo WHERE id_articulo = ' + SG1.Cells[0, I];

            if   not(PQueryADO(Q1, s, 'o', ''))
            then Exit;

            aux               := Q1.FieldByName('id_bodega').AsString;
            Id_articulo_padre := Q1.FieldByName('id_ArtPadre').AsString;

            if   chk_bcompra.Checked
            then aux := IntToStr(cbx_bcompra.keyvalue);

            if   not(PQueryADO(Q1, 'select nombre from bodega WHERE id_bodega = ' + aux, 'o', ''))
            then Exit;

            if   Q1.RecordCount = 0
            then aux6 := 'No existe Bodega = ' + aux
            else aux6 := Q1.FieldByName('nombre').AsString;

            s := 'select sum(cantidad) as lasuma from stock_bodega WHERE id_articulo=' + SG1.Cells[0, I] + ' and id_bodega = ' + aux;

            if   not(PQueryADO(Q1, s, 'o', ''))
            then Exit;

            aux2 := Q1.FieldByName('lasuma').asfloat;

            s := 'select sum(cantidad) as lasuma from stock_bodega WHERE id_articulo = ' + SG1.Cells[0, I] + ' and id_bodega <> ' + BodegaMerma;

            if   not(PQueryADO(Q1, s, 'o', ''))
            then Exit;

            aux3 := Q1.FieldByName('lasuma').asfloat;

            s := 'select id_centroingreso from cingreso_bodega WHERE id_articulo = ' + SG1.Cells[0, I] + ' and id_bodega = ' + aux;

            if   not(PQueryADO(Q1, s, 'o', ''))
            then Exit;

            aux5 := Q1.FieldByName('id_centroingreso').AsString;

            s := 'select invxcompra from conversion_unid where id_articulo = ' + SG1.Cells[0, I];

            if   not(PQueryADO(Q1, s , 'o', 'Ingresando guia sin orden'))
            then Exit;

            invxcompra := Q1.FieldByName('invxcompra').asfloat;

            CPPflete := StrToFloatdef(Q1.FieldByName('invxcompra').AsString, 0);

            ValorFlete := StrToFloatdef(SG1.Rows[I].strings[9], 0) * StrToFloatdef(SG1.Rows[I].strings[4], 0);

            if   invxcompra = 0
            then invxcompra := 1;

            id_articulo   := StrToInt(SG1.Rows[I].strings[0]);
            cant_articulo := StrToFloatdef(SG1.Rows[I].strings[4], 0) * invxcompra;
            stockartant   := FnSaldoArtBodid_mov(id_articulo, StrToInt(aux), id_mov);

            if   stockartant = 0
            then stockartant := FnSaldoArtBod(id_articulo, StrToInt(aux));

            saldoArt     := stockartant + cant_articulo;
            CostoArtAnt  := FnCostoActualArtid_mov(id_articulo, id_mov);
            TSaldoartAnt := FnSaldoArtid_mov(id_articulo, id_mov);

            imp1 := 0;
            imp2 := 0;

            s := 'select impuesto1, impuesto2 from articulo where id_articulo = ' + IntToStr(id_articulo);

            if   not(PQueryADO(modulobd.qSS, s, 'o', ''))
            then Exit;

            if modulobd.qSS.recordcount <> 0 then begin

               imp1 := modulobd.qSS.FieldByName('impuesto1').asfloat / 100;
               imp2 := modulobd.qSS.FieldByName('impuesto2').asfloat / 100;

            end;

            if   TSaldoartAnt < 0
            then TSaldoartAnt := 0;

            TSaldoArt := TSaldoartAnt + cant_articulo;

            PUnitCompra := StrToFloatdef(SG1.Rows[I].strings[4], 0) * StrToFloatdef(SG1.Rows[I].strings[5], 0);

            PUnitCompra := (PUnitCompra - StrToFloatdef(SG1.Rows[I].strings[7], 0)) +
                           (StrToFloatdef(SG1.Rows[I].strings[8], 0) / (1 + imp2));

            impuesto_temporal := (StrToFloatdef(SG1.Rows[I].strings[4], 0) * StrToFloatdef(SG1.Rows[I].strings[5], 0)) -
                                 StrToFloatdef(SG1.Rows[I].strings[7], 0);

            impuesto_temporal := impuesto_temporal * imp2;

            ValorFlete := ValorFlete / (1 + imp2);

            PUnitCompra := (PUnitCompra + ValorFlete) / StrToFloatdef(SG1.Rows[I].strings[4], 1);

            PUnitCompra := PUnitCompra / invxcompra;

            case TIPOCOSTEO OF

               CLIFO: costoArt := PUnitCompra;
               CPP:   costoArt := CalculaCPP(id_articulo, cant_articulo, PUnitCompra);
               CPM: begin

                  if   TSaldoArt > 0
                  then costoArt := (TSaldoartAnt * CostoArtAnt + cant_articulo * (PUnitCompra + (PUnitCompra * imp2))) / TSaldoArt
                  else costoArt := (TSaldoartAnt * CostoArtAnt + cant_articulo * (PUnitCompra + (PUnitCompra * imp2))) / 1;

               end;

            else

               if   TSaldoArt > 0
               then costoArt := (TSaldoartAnt * CostoArtAnt + cant_articulo * (PUnitCompra + (PUnitCompra * imp2))) / TSaldoArt
               else costoArt := (TSaldoartAnt * CostoArtAnt + cant_articulo * (PUnitCompra + (PUnitCompra * imp2))) / 1;

            end;

            if   costoArt = 0
            then costoArt := StrToFloatdef(SG1.Cells[5, I], 0);

            saldoArt := stockartant + cant_articulo;

            if   USAR_ULTPRECIO
            then precioPonderado := PUnitCompra / invxcompra
            else begin

               precioPonderado := PUnitCompra / invxcompra;

               precioPonderado := PPP(StrToInt(SG1.Cells[0, I]), aux3 + StrToFloatdef(SG1.Cells[4, I], 0) * invxcompra, precioPonderado, StrToFloatdef(SG1.Cells[4, I], 0) * invxcompra);

            end;

            if   precioPonderado = 0
            then precioPonderado := ROUND(PUnitCompra);

            s := 'select top 1 costounit from detmovart where id_articulo = ' + IntToStr(id_articulo) + ' ORDER BY id_detmovart DESC';

            if   not(PQueryADO(Q1, s, 'o', ''))
            then Exit;

            aux4 := Q1.FieldByName('costounit').asfloat;

            if   aux4 = 0
            then aux4 := precioPonderado;

            Qlee1.sql.clear;
            Qlee1.sql.add('select id_bodega,impuesto1,impuesto2 from articulo where id_articulo = ' + SG1.Rows[I].strings[0]);
            Qlee1.open;

            vaimp1 := ((Qlee1.FieldByName('impuesto1').asfloat) / 100);
            vaimp2 := ((Qlee1.FieldByName('impuesto2').asfloat) / 100);

            s := 'select id_receta,cantidad,costo from receta_ingrediente where id_articulo = ' + SG1.Cells[0, I];
            modulobd.qSS4.sql.clear;
            modulobd.qSS4.sql.add(s);
            modulobd.qSS4.open;

            modulobd.qSS4.first;

            while not modulobd.qSS4.Eof do begin

               s := 'select RECETAXINV from conversion_unid where id_articulo = ' + SG1.Cells[0, I];
               modulobd.qSS2.sql.clear;
               modulobd.qSS2.sql.add(s);
               modulobd.qSS2.open;

               cantunid := modulobd.qSS4.FieldByName('cantidad').asfloat / modulobd.qSS2.FieldByName('RECETAXINV').asfloat;

               costoactual := costoArt * cantunid;

               modulobd.qryexecute.Close;
               modulobd.qryexecute.sql.text := 'update receta_ingrediente set costo=' + N2BD(costoactual)
                                             + ' where id_articulo=' + SG1.Cells[0, I]
                                             + ' and id_receta=' + IntToStr(modulobd.qSS4.FieldByName('id_receta').AsInteger);
               modulobd.qryexecute.ExecSQL;

               s := 'select sum(costo) as elcostoporcion from receta_ingrediente where id_receta = ' + IntToStr(modulobd.qSS4.FieldByName('id_receta').AsInteger);
               modulobd.qSS2.sql.clear;
               modulobd.qSS2.sql.add(s);
               modulobd.qSS2.open;

               modulobd.qryexecute.Close;
               modulobd.qryexecute.sql.text := 'update receta set costoporcion=' + N2BD(modulobd.qSS2.FieldByName('elcostoporcion').asfloat)
                                             + ' where id_receta=' + IntToStr(modulobd.qSS4.FieldByName('id_receta').AsInteger);
               modulobd.qryexecute.ExecSQL;

               modulobd.qSS4.Next;

            end;

            s := 'insert into detmovart (ID_mov, id_tipo, nmov, ID_articulo, PrecioUnit, Cant, enStock, ID_bodOrigen, ID_bodDestino,'
               + 'Mov, saldo, debe, haber, Total, CostoUnitAnt, StockAnt, id_bodega, costounit, id_centroingreso, borigen, bdestino) '
               + ' values ('
               + IntToStr(id_mov) + ','
               + IntToStr(TMA_GUIA) + ','
               + txt_nguia.text + ','
               + SG1.Cells[0, I] + ','
               + N2BD(PUnitCompra) + ','
               + Format('%12.2f', [StrToFloatdef(SG1.Cells[4, I], 0) * invxcompra]) + ','
               + Format('%12.2f', [aux3 + StrToFloatdef(SG1.Cells[4, I], 0) * invxcompra]) + ','
               + '0,'
               + aux + ','
               + '1,'
               + Format('%12.2f', [aux2 + StrToFloatdef(SG1.Cells[4, I], 0) * invxcompra]) + ','
               + Format('%12.2f', [StrToFloatdef(SG1.Cells[4, I], 0) * invxcompra]) + ','
               + '0,'
               + Format('%f', [saldoArt * costoArt]) + ','
               + Format('%12.2f', [aux4]) + ','
               + Format('%12.2f', [aux3]) + ','
               + aux + ','
               + Format('%12.2f', [costoArt]) + ','
               + aux5 + ','
               + '''' + '[G] ' + txt_nombre.text + ''','
               + '''' + aux6 + ''')';

            LogGuia(s, 'Proceso: Insertar Detmovart');

            if   not(PQueryADO(Q1, s, 'e', 'Ingresando guia sin orden'))
            then Exit;

            AgregaAStockBodegaBodega(SG1.Cells[0, I], StrToFloatdef(SG1.Cells[4, I], 0) * invxcompra, aux);

            if   (Id_articulo_padre <> '') and (Id_articulo_padre <> '0')
            then RecalculaArtGenerico(SG1.Cells[0, I], Id_articulo_padre);

            s := 'update articulo set precio=' + N2BD(costoArt) + ', ultprecio=' +  SG1.Rows[I].strings[5] + ', subida_cloud=0 where id_articulo=' + IntToStr(id_articulo);

            if   not(PQueryADO(modulobd.qSS3, s, 'e', ''))
            then Exit;

         end;

      end;

      if txt_id_guia_original.text <> '' then begin

         s := 'UPDATE guia SET  estadocentralizador=''A'', estado2=1 WHERE id_guia=' + ID_GuiaTxt;

         if   not(PQueryADO(Q1, s, 'e', ''))
         then Exit;

         s := 'select id_orden from guia where id_guia='+txt_id_guia_recepcionada.text;

         if   not(PQueryADO(Q1, s, 'o', ''))
         then Exit;

         IdOrden := Q1.FieldByName('id_orden').AsString;

         if IdOrden <> '' then begin

           s := 'UPDATE orden SET guia=''E'' where id_orden=' + IdOrden;

           if   not(PQueryADO(Q1, s, 'e', ''))
           then Exit;

         end;

      end;

      FormatSettings.DateSeparator   := '-';
      FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

      s := 'UPDATE guia SET fecha_sistema = ''' + DateToStr(date) + ''','
         + 'id_comision = ''' + ID_COMISION_CENTRALIZADO + ''','
         + 'centralizado = 1 '
         + 'WHERE id_guia = ' + ID_GuiaTxt;

      if   not(PQueryADO(Q1, s, 'e', ''))
      then Exit;

      s := 'update detalle_guia set id_comision = ''' + ID_COMISION_CENTRALIZADO + ''', centralizado=1 where id_guia = ' + ID_GuiaTxt;

      if   not(PQueryADO(Q1, s, 'e', ''))
      then Exit;

      s := 'update detmovart set id_comision = ''' + ID_COMISION_CENTRALIZADO + ''', centralizado=1 where id_mov = ' + IntToStr(id_mov);

      if   not(PQueryADO(Q1, s, 'e', ''))
      then Exit;


      ModuloBD.bd_sqlserver.CommitTrans;

      s := 'SELECT gu.id_guia, gu.nguia, pr.nombre, gu.id_proveedor, pr.rut,pr.dv, gu.fecha, dg.id_articulo, ar.nombre'
         + ',dg.desc_monto,dg.recargo_monto, dg.cantidad2,dg.Fecha_Vencimiento, dg.precio2,(dg.cantidad2*dg.precio2) as total,'
         + 'dg.fleteunit as flete,gu.fletetotal as totalf,'
         + '((dg.cantidad2*dg.precio2)-dg.desc_monto)*(ar.IMPUESTO2/100) as Ila,'
         + '((dg.cantidad2*(dg.precio2+dg.fleteunit))+dg.recargo_monto-dg.desc_monto)*(ar.IMPUESTO1/100) as Iva '
         + ' FROM articulo ar,detalle_guia dg,guia gu, proveedor pr where pr.id_proveedor=gu.id_proveedor and '
         + ' pr.nombre=''' + txt_nombre.text + '''' + ' and gu.nguia = ' +  txt_nguia.text + ' and dg.id_guia=gu.id_guia and ar.id_articulo=dg.id_articulo ';

      Application.CreateForm(TFrmRptGuiasD, FrmRptGuiasD);

      if not(USA_FLETE) then begin

         FrmRptGuiasD.QRLabel14.Enabled := false;
         FrmRptGuiasD.QRLabel13.Enabled := false;
         FrmRptGuiasD.QRDBText16.Enabled := false;
         FrmRptGuiasD.QRExpr4.Enabled := false;
         FrmRptGuiasD.QRLabel15.Enabled := false;
         FrmRptGuiasD.QRExpr2.Enabled := false;

      end;


      FrmRptGuiasD.qrlabelidcd.Caption := ID_GuiaTxt;

      FrmRptGuiasD.ADOQuery1.Close;
      FrmRptGuiasD.ADOQuery1.sql.clear;
      FrmRptGuiasD.ADOQuery1.sql.add(s);
      FrmRptGuiasD.ADOQuery1.open;
      FrmRptGuiasD.ADOTable1.open;
      FrmRptGuiasD.quickrep1.preview;
      FrmRptGuiasD.free;

   except

      if ModuloBD.bd_sqlserver.InTransaction then begin

         ShowMessage('ADVERTENCIA: No se logro insertar la informaciòn en la base de datos.'
                     +chr(13)
                     +'Por favor, intente nuevamente.');

         ModuloBD.bd_sqlserver.RollbackTrans;

      end;

   end;

   frmMGuiaSinOrden.FormShow(Sender);

   USA_RECALCULO_COSTO := true;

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

  PQueryADO(modulobd.qSS, sql, 'o', 'Consulta detmovart');

  if (modulobd.qSS.recordcount = 1) then
  begin
    Q2 := cant;
    P2 := preciounit;
    Q1 := modulobd.qSS.FieldByName('enstock').asfloat;
    P1 := modulobd.qSS.FieldByName('costounit').asfloat;
  end
  else if (modulobd.qSS.recordcount = 0) then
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
begin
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
    + QuotedStr(DateToStr(date)) + ',' +
    QuotedStr('Traspaso de A.Hijo Guía#' + txt_nguia.text + 'A.Padre ' +
    Id_Art_Padre) + ')';
  PQueryADO(modulobd.qSS, s, 'e', 'Generando Movimiento en MovArt');

  s := 'select last_insert_id() as ultimo';
  PQueryADO(modulobd.qSS, s, 'o', 'Generando Movimiento en MovArt');
  id_mov := modulobd.qSS.FieldByName('ultimo').AsInteger;
  // ------------------------------------------------

  s := 'select id_bodega, cantidad from stock_bodega where id_articulo = ' +
    Id_Art_Hijo + ' and cantidad > 0';
  PQueryADO(modulobd.qSS, s, 'o', 'buscando bodegas donde este el art. hijo');
  while not modulobd.qSS.Eof do
  begin
    Cant_a_Transferir := modulobd.qSS.FieldByName('cantidad').AsString;
    id_bodega_Tmp := modulobd.qSS.FieldByName('id_bodega').AsString;

    // Nombre Bodega Tmp
    s := 'select nombre from bodega where id_bodega = ' + id_bodega_Tmp;
    PQueryADO(modulobd.qSS3, s, 'o', 'Nombre Bodega');
    Nombre_Bodega := modulobd.qSS3.FieldByName('nombre').AsString;

    // Calculos Art.Hijo
    // Costo_Articulo
    squery := 'select max(id_mov) as maximo from detmovart where id_articulo=' +
      QuotedStr(Id_Art_Hijo);
    PQueryADO(modulobd.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    If trim(modulobd.qSS3.FieldByName('maximo').AsString) <> '' then
    begin
      squery := 'select CostoUnit from detmovart where id_mov=' +
        QuotedStr(trim(modulobd.qSS3.FieldByName('maximo').AsString)) +
        ' and id_articulo = ' + QuotedStr(Id_Art_Hijo);
      PQueryADO(modulobd.qSS3, squery, 'o',
        'Edición Artículo:seleccionando max secuencia');
      if (modulobd.qSS3.FieldByName('CostoUnit').asfloat <> 0) then
        Costo_Art := modulobd.qSS3.FieldByName('CostoUnit').AsString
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
    PQueryADO(modulobd.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    if not(modulobd.qSS3.Eof) then
      Saldo_Art := modulobd.qSS3.FieldByName('saldo').AsString
    else
      Saldo_Art := '0';

    // Saldo total en bodegas
    squery := 'select sum(cantidad) as saldo from  Stock_bodega where id_articulo= '
      + Id_Art_Hijo;
    PQueryADO(modulobd.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    if not(modulobd.qSS3.Eof) then
      Saldo_en_bodegas := modulobd.qSS3.FieldByName('saldo').AsString
    else
      Saldo_en_bodegas := '0';

    // variables para DetMovArt
    Stock_ArtAnt := Saldo_Art;
    Saldo_Art := FloatToStr
      ((StrToFloatdef(Saldo_Art, 0) - StrToFloatdef(Cant_a_Transferir, 0)));
    Costo_ArtAnt := Costo_Art;
    PUnitCompra := Costo_Art;
    en_stock := FloatToStr(StrToFloatdef(Saldo_en_bodegas, 0) -
      StrToFloatdef(Stock_ArtAnt, 0));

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
      + Format('%12.2f', [StrToFloatdef(Saldo_Art, 0) * StrToFloatdef(Costo_Art,
      0)]) + ',' + Format('%12.2f', [StrToFloatdef(Costo_ArtAnt, 0)]) + ',' +
      Format('%12.2f', [StrToFloatdef(Stock_ArtAnt, 0)]) + ',' +
      Format('%12.2f', [StrToFloatdef(Costo_Art, 0)]) +
      ',1,"[G] TRANSF.ART.GENERICO","' + Nombre_Bodega + '")';
    PQueryADO(modulobd.qSS3, squery, 'e', 'Transferencia: bodega Origen');
    // Fin DetMovArt

    LogGuia(s, 'Proceso: Insertar Detmovart');

    // Actualizamos Stock en Stock_bodega del Art.Hijo
    s := 'update stock_bodega set subida_cloud=0, cantidad = ' + Saldo_Art +
      ' where id_articulo = ' + Id_Art_Hijo + ' and id_bodega = ' +
      id_bodega_Tmp;
    PQueryADO(modulobd.qSS3, s, 'e',
      'updateando los stock bodega del articulo hijo');

    // -------------------------------------------------------------------------------

    // Calculos Art.Padre
    // updateo los stock bodega del Art.Padre
    s := 'select id_bodega from articulo where id_articulo = ' + Id_Art_Padre;
    PQueryADO(modulobd.qSS3, s, 'o', 'buscando bodega compra articulo padre');
    Id_Bodega_Compra := modulobd.qSS3.FieldByName('id_bodega').AsString;
    // Bodega compra Art.Padre

    // Nombre Bodega Compra
    s := 'select nombre from bodega where id_bodega = ' + Id_Bodega_Compra;
    PQueryADO(modulobd.qSS3, s, 'o', 'Nombre Bodega');
    Nombre_Bodega := modulobd.qSS3.FieldByName('nombre').AsString;

    // Costo_Articulo
    squery := 'select max(id_mov) as maximo from detmovart where id_articulo=' +
      QuotedStr(Id_Art_Padre);
    PQueryADO(modulobd.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    If trim(modulobd.qSS3.FieldByName('maximo').AsString) <> '' then
    begin
      squery := 'select CostoUnit from detmovart where id_mov=' +
        QuotedStr(trim(modulobd.qSS3.FieldByName('maximo').AsString)) +
        ' and id_articulo = ' + QuotedStr(Id_Art_Padre);
      PQueryADO(modulobd.qSS3, squery, 'o',
        'Edición Artículo:seleccionando max secuencia');
      if (modulobd.qSS3.FieldByName('CostoUnit').asfloat <> 0) then
        Costo_Art := modulobd.qSS3.FieldByName('CostoUnit').AsString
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
    PQueryADO(modulobd.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    if not(modulobd.qSS3.Eof) then
      Saldo_Art := modulobd.qSS3.FieldByName('saldo').AsString
    else
      Saldo_Art := '0';

    // Saldo total en bodegas
    squery := 'select sum(cantidad) as saldo from  Stock_bodega where id_articulo= '
      + Id_Art_Padre;
    PQueryADO(modulobd.qSS3, squery, 'o',
      'Edición Artículo:seleccionando max secuencia');
    if not(modulobd.qSS3.Eof) then
      Saldo_en_bodegas := modulobd.qSS3.FieldByName('saldo').AsString
    else
      Saldo_en_bodegas := '0';

    // variables para DetMovArt
    Stock_ArtAnt := Saldo_Art;
    Saldo_Art := FloatToStr
      ((StrToFloatdef(Saldo_Art, 0) + StrToFloatdef(Cant_a_Transferir, 0)));
    Costo_ArtAnt := Costo_Art;
    PUnitCompra := Costo_Art;
    en_stock := FloatToStr(StrToFloatdef(Saldo_en_bodegas, 0) +
      StrToFloatdef(Cant_a_Transferir, 0));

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
      + Format('%12.2f', [StrToFloatdef(Saldo_Art, 0) * StrToFloatdef(Costo_Art,
      0)]) + ',' + Format('%12.2f', [StrToFloatdef(Costo_ArtAnt, 0)]) + ',' +
      Format('%12.2f', [StrToFloatdef(Stock_ArtAnt, 0)]) + ',' +
      Format('%12.2f', [StrToFloatdef(Costo_Art, 0)]) +
      ',1,"[G] TRANSF.ART.GENERICO","' + Nombre_Bodega + '")';

    LogGuia(s, 'Proceso: Insertar Detmovart');

    PQueryADO(modulobd.qSS3, squery, 'e', 'Transferencia: bodega Origen');
    // Fin DetMovArt

    // Actualizamos los Stock en Art.Padre
    s := 'update stock_bodega set subida_cloud=0, cantidad=cantidad + ' +
      Cant_a_Transferir + ' where id_articulo = ' + Id_Art_Padre +
      ' and id_bodega = ' + Id_Bodega_Compra;
    PQueryADO(modulobd.qSS3, s, 'e', 'actualizando bodega compra Art.Padre');

    modulobd.qSS.Next;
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
  lafecha: TDateTime;
begin
  if (Key in [VK_TAB]) then
    valido_tab := true
  else
    valido_tab := false;

  FormatSettings.ShortDateFormat := 'DD-MM-YYYY';

  // BY HSB
  s := 'select codigo,valor,activo from parametro where codigo=248';
  modulobd.qSS_Query1.Close;
  modulobd.qSS_Query1.sql.clear;
  modulobd.qSS_Query1.sql.add(s);
  modulobd.qSS_Query1.open;

  if modulobd.qSS_Query1.FieldByName('valor').AsInteger = 1 then
  begin
    s := 'select diafiscal from conf_sistema ';
    modulobd.qSS_Query1.Close;
    modulobd.qSS_Query1.sql.clear;
    modulobd.qSS_Query1.sql.add(s);
    modulobd.qSS_Query1.open;

    lafecha := modulobd.qSS_Query1.FieldByName('diafiscal').Asdatetime;

  end
  else
  begin
    lafecha := date();
  end;

  If (SG1.col = 0) and (Key in [VK_TAB]) then
  begin

    // BY HSB
    if articuloinactivo(SG1.Cells[0, SG1.row]) then
    begin
      SG1.Cells[1, SG1.row] := '';
      showmessage('El articulo esta inactivo!.');
      exit;
    end;

    Q1.sql.clear;
    s := ' SELECT' +
      ' articulo.flete,articulo.id_articulo,articulo.nombre,articulo.precio,articulo.ultprecio, unidad.ABREV,articulo.dias_vencimiento '
      + ' FROM articulo' +
      ' Inner Join conversion_unid ON articulo.ID_ARTICULO = conversion_unid.ID_ARTICULO'
      + ' Inner Join unidad ON conversion_unid.ID_UNID_COMPRA = unidad.ID_UNIDAD'
      + ' WHERE' + ' articulo.ID_ARTICULO =  ' + QuotedStr(SG1.Cells[0, SG1.row]
      ) + ' and articulo.activo=1 ';

    Q1.sql.add(s);
    Q1.open;
    IdArtIngresado := '';
    If not Q1.Eof then
    begin
      IdArtIngresado := Q1.FieldByName('id_articulo').AsString;
      SG1.Cells[0, SG1.row] := Q1.FieldByName('id_articulo').AsString;
      SG1.Cells[1, SG1.row] := Q1.FieldByName('nombre').AsString + ' [' +
        Q1.FieldByName('abrev').AsString + ']';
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
        SG1.Cells[9, SG1.row] := Q1.FieldByName('flete').AsString;

      {
      if SG1.Cells[12, SG1.row] = '' then
        SG1.Cells[12, SG1.row] :=
          DateToStr(lafecha + Q1.FieldByName('Dias_vencimiento').AsInteger)
      Else
        SG1.Cells[12, SG1.row] :=
          DateToStr(lafecha + Q1.FieldByName('Dias_vencimiento').AsInteger);
      }
      SG1.Cells[12, SG1.row] := '';

      SG1.Cells[10, SG1.row] := FloatToStr(Q1.FieldByName('flete').AsInteger *
        StrToFloatdef(SG1.Cells[4, SG1.row], 0));

      SG1.Cells[5, SG1.row] :=
        Format('%12.2f', [Q1.FieldByName('ultprecio').asfloat]);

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
    Qlee1.sql.clear;
    Qlee1.sql.add
      ('SELECT id_articulo,nombre,precio,ultprecio,flete,dias_vencimiento FROM articulo WHERE nombre='
      + QuotedStr(SG1.Cells[1, SG1.row]));
    Qlee1.open;
    If Qlee1.recordcount = 1 then
    begin
      IdArtIngresado := Qlee1.FieldByName('id_articulo').AsString;
      SG1.Cells[0, SG1.row] := Qlee1.FieldByName('id_articulo').AsString;
      SG1.Cells[1, SG1.row] := Qlee1.FieldByName('nombre').AsString;
      //SG1.Cells[12, SG1.row] := DateToStr(date() + Qlee1.FieldByName('dias_vencimiento').AsInteger);
      SG1.Cells[12, SG1.row] := '';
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
        SG1.Cells[9, SG1.row] := Qlee1.FieldByName('flete').AsString;

      SG1.Cells[10, SG1.row] := FloatToStr(Qlee1.FieldByName('flete').AsInteger
        * StrToFloatdef(SG1.Cells[4, SG1.row], 0));
      SG1.Cells[5, SG1.row] :=
        Format('%12.2f', [Qlee1.FieldByName('ultprecio').asfloat]);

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

        // 14/09/2023
        VALIDA_SINICIAL := True;

        if CREACION_ARTICULOS_DOC = false then
        begin

          FrmMArticulos.Nuevo.Enabled := false;
          // FrmMArticulos.Editar.Eabled := false;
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
        FrmMArticulos.EPatron.text := SG1.Cells[1, SG1.row];
        FrmMArticulos.ShowModal;
        IdArtIngresado := FrmMArticulos.qSS_QARtid_articulo.AsString;
      end;
    end;

  end;

  // BY HSB para que no deje ingresar si ya existe el articulo por nombre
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
          Q1.Close;
          Q1.sql.clear;
          Q1.sql.add(s);
          Q1.open;
          //SG1.Rows[SG1.row].strings[13] := DateToStr(lafecha + Q1.FieldByName('DIAS_VENCIMIENTO').AsInteger);
          SG1.Rows[SG1.row].strings[13] := '';

        end;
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
            suma := suma + (StrToFloatdef(SG1.Cells[4, I], 0) *
              StrToFloatdef(SG1.Cells[5, I], 0)); // suma cantidad por precio
            // BY HSB
            if not optNinguno.Checked then
            begin
              SG1.Cells[7, I] :=
                Format('%12.2f', [StrToFloatdef(SG1.Cells[4, I],
                0) * StrToFloatdef(SG1.Cells[5, I], 0) *
                (StrToFloatdef(txtDescuentoTotal.text, 0) / 100)]);
            end;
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
            suma := suma + (StrToFloatdef(SG1.Cells[4, I], 0) *
              StrToFloatdef(SG1.Cells[5, I], 0));
        // suma total cantidad por precio

        if (suma <> 0) then
          divi := StrToFloatdef(FormatFloat('0.00',
            StrToFloatdef(txtPesosTotal.text, 0) * 100 / suma), 0);
        // porcentaje

        for I := 0 to SG1.rowcount - 1 do // colocar % y $ por item
          if SG1.Cells[0, I] <> '' then
          begin
            SG1.Cells[6, I] := Format('%12.2f', [divi]); // %
            if (SG1.Cells[4, I] <> '') and (SG1.Cells[5, I] <> '') and
              (SG1.Cells[6, I] <> '') then
              // BY HSB
              if not optNinguno.Checked then
              begin

                SG1.Cells[7, I] :=
                  Format('%12.2f',
                  [(StrToFloatdef(SG1.Cells[4, I],
                  0) * StrToFloatdef(SG1.Cells[5, I], 0)) * (divi / 100)]); // $
              end;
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
            [(StrToFloatdef(SG1.Cells[4, SG1.row],
            0) * StrToFloatdef(SG1.Cells[5, SG1.row], 0)) *
            StrToFloatdef(SG1.Cells[6, SG1.row], 0) / 100]); // $

        if SG1.Cells[7, SG1.row] = '' then
          SG1.Cells[7, SG1.row] := '0.00'
        else if (SG1.Cells[4, SG1.row] <> '') and (SG1.Cells[5, SG1.row] <> '')
          and (trim(SG1.Cells[4, SG1.row]) <> '0.00') and
          (trim(SG1.Cells[5, SG1.row]) <> '0.00') then
          SG1.Cells[6, SG1.row] :=
            Format('%12.2f', [(StrToFloatdef(SG1.Cells[7, SG1.row], 0) * 100) /
            (StrToFloatdef(SG1.Cells[4, SG1.row],
            0) * StrToFloatdef(SG1.Cells[5, SG1.row], 0))]); // %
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
        if (StrToFloatdef(SG1.Cells[4, SG1.row], 0) <= 0) or
          (StrToFloatdef(SG1.Cells[5, SG1.row], 0) <= 0) then
        begin
          showmessage('Cantidad debe ser mayor que cero');
          exit;
        end;
        // fin Alejandra
        SG1.Cells[6, SG1.row] :=
          Format('%12.2f', [(StrToFloatdef(SG1.Cells[7, SG1.row], 0) * 100) /
          (StrToFloatdef(SG1.Cells[4, SG1.row], 0) * StrToFloatdef(SG1.Cells[5,
          SG1.row], 0))]); // %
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
          suma := suma + (StrToFloatdef(SG1.Cells[4, I], 0) *
            StrToFloatdef(SG1.Cells[5, I], 0)); // suma cantidad por precio

    // CONVERSION PORCENTAJE A Nº
    if optPorcentaje.Checked = true then
      conver := (StrToFloatdef(txtRecargo.text, 0) / 100) * suma
    else if optPesos.Checked = true then // no hay conversion, sólo asignación
      conver := StrToFloatdef(txtRecargo.text, 0)
    else if SG1.Cells[8, SG1.row] <> '' then
      conver := StrToFloatdef(SG1.Cells[8, SG1.row], 0);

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
            [(StrToFloatdef(SG1.Cells[4, I], 0) * StrToFloatdef(SG1.Cells[5, I],
            0)) * (divi)]);

    // SUBTOTAL
    for I := 0 to SG1.rowcount - 1 do
    begin
      SubTotal := 0;
      if (SG1.Cells[4, I] <> '') and (SG1.Cells[5, I] <> '') and
        (SG1.Cells[7, I] <> '') and (SG1.Cells[8, I] <> '') then
      begin
        SubTotal := (StrToFloatdef(SG1.Cells[4, I], 0) *
          StrToFloatdef(SG1.Cells[5, I], 0)) - StrToFloatdef(SG1.Cells[7, I], 0)
          + StrToFloatdef(SG1.Cells[8, I], 0);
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
        sql := 'select impuesto1,impuesto2,flete from articulo where id_articulo='
          + QuotedStr(trim(SG1.Cells[0, I])) + ' and activo=1';
        PQueryADO(modulobd.qSS, sql, 'o',
          'Consulta imp1 e imp2 de tabla articulo');
        if modulobd.qSS.recordcount <> 0 then
        begin
          try
            cant := StrToFloatdef(SG1.Cells[4, I], 0);

          except
            cant := 0;
          end;

          try
            punit := StrToFloatdef(SG1.Cells[5, I], 0);
          except
            punit := 0;
          end;

          try
            desc := StrToFloatdef(SG1.Cells[7, I], 0);
          except
            desc := 0;
          end;
          try
            recargog := StrToFloatdef(SG1.Cells[8, I], 0);
          except
            recargog := 0;
          end;

          imp1 := modulobd.qSS.FieldByName('impuesto1').asfloat / 100;
          imp2 := modulobd.qSS.FieldByName('impuesto2').asfloat / 100;
          sumaimp1 := sumaimp1 + (((cant * punit) - desc + recargog) * imp1);
          sumaimp2 := sumaimp2 + (((cant * punit) - desc) * imp2);
        end;

      end;

   // Application.ProcessMessages;
    // ********************** COLOCAR SUBTOTAL
    suma := 0;
    for I := 0 to SG1.rowcount - 1 do
      if (SG1.Cells[11, I] <> '') then
        suma := suma + StrToFloatdef(SG1.Cells[11, I], 0);

    for I := 0 to SG1.rowcount - 1 do
      if (SG1.Cells[10, I] <> '') then
        fletetot := fletetot + StrToFloatdef(SG1.Cells[10, I], 0);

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
      SubTotal := (StrToFloatdef(SG1.Cells[4, I], 0) *
        StrToFloatdef(SG1.Cells[5, I], 0)) - StrToFloatdef(SG1.Cells[7, I], 0) +
        StrToFloatdef(SG1.Cells[8, I], 0);
      SG1.Cells[11, I] := Format('%12.2f', [SubTotal]);
    end;
  end;

  suma := 0;
  for I := 0 to SG1.rowcount - 1 do
    if (SG1.Cells[11, I] <> '') then
      suma := suma + StrToFloatdef(SG1.Cells[11, I], 0);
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
  USA_RECALCULO_COSTO := false;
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
    Q1.sql.clear;
    Q1.sql.add
      ('SELECT id_proveedor,nombre,rut,dv FROM proveedor WHERE id_proveedor=' +
      txt_codigo.text);
    Q1.open;

    if not Q1.Eof then
    begin
      txt_codigo.text := Q1.FieldByName('id_proveedor').AsString;
      txt_nombre.text := Q1.FieldByName('nombre').AsString;
      txt_rut.text := Q1.FieldByName('rut').AsString;
      txt_dv.text := Q1.FieldByName('dv').AsString;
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
    Q1.sql.clear;
    Q1.sql.add('SELECT id_proveedor, nombre,rut,dv FROM proveedor WHERE nombre='
      + QuotedStr(txt_nombre.text));
    Q1.open;

    if not Q1.Eof then
    begin
      txt_codigo.text := Q1.FieldByName('id_proveedor').AsString;
      txt_nombre.text := Q1.FieldByName('nombre').AsString;
      txt_rut.text := Q1.FieldByName('rut').AsString;
      txt_dv.text := Q1.FieldByName('dv').AsString;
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
procedure TfrmNuevaGuia.SG1SelectCell(Sender: TObject; ACol, ARow: Integer;
  var CanSelect: Boolean);
begin

  case ACol of
    7:
      SG1.options := [goEditing, goVertLine, goHorzLine, goFixedHorzLine,
        goFixedVertLine, goTabs];
  end;

end;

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
    Q1.Close;
    Q1.sql.clear;
    Q1.sql.add(s);
    Q1.open;

    impuesto := Q1.FieldByName('impuesto1').asfloat / 100;
    impuesto2 := Q1.FieldByName('impuesto2').asfloat / 100;
    // TOTAL FLETE
    if trim(SG1.Cells[10, SG1.row]) = '' then
      fleteg := 0;

    if trim(SG1.Cells[8, SG1.row]) = '' then
      recargo := 0
    Else
      recargo := StrToFloatdef(SG1.Cells[8, SG1.row], 0);

    if (trim(SG1.Cells[9, SG1.row]) <> '') And
      (trim(SG1.Cells[4, SG1.row]) <> '') then
      SG1.Cells[10, SG1.row] :=
        Format('%12.2f', [(StrToFloatdef(SG1.Cells[9, SG1.row],
        0) * StrToFloatdef(SG1.Cells[4, SG1.row], 0))])
    Else
      SG1.Cells[10, SG1.row] := '0.0';

    if (SG1.col = 6) and (trim(SG1.Cells[6, SG1.row]) <> '') and
      (trim(SG1.Cells[4, SG1.row]) <> '') and (trim(SG1.Cells[5, SG1.row]) <> '')
    then
    begin
      descg := ((StrToFloatdef(SG1.Cells[4, SG1.row], 0) *
        StrToFloatdef(SG1.Cells[5, SG1.row], 0)) / 100) *
        StrToFloatdef(SG1.Cells[6, SG1.row], 0);
      SG1.Cells[7, SG1.row] := Format('%12.2f', [(descg)]);
    end;

    if (SG1.col = 7) and (trim(SG1.Cells[7, SG1.row]) <> '') and
      (trim(SG1.Cells[4, SG1.row]) <> '') and (trim(SG1.Cells[5, SG1.row]) <> '')
    then
    begin
      descg := (StrToFloatdef(SG1.Cells[7, SG1.row], 0) /
        (StrToFloatdef(SG1.Cells[4, SG1.row], 0) * StrToFloatdef(SG1.Cells[5,
        SG1.row], 0))) * 100;
      SG1.Cells[6, SG1.row] := Format('%12.2f', [(descg)]);
    end;

    suma := 0.00;
    if (trim(txtRecargo.text) <> '') and (optPesos.Checked) then
    begin
      for I := 0 to SG1.rowcount - 1 do
      begin
        if (SG1.Cells[4, I] <> '') and (SG1.Cells[0, I] <> '') then
        begin
          cantidad := StrToFloatdef(SG1.Cells[4, I], 0);

          if trim(SG1.Cells[5, I]) = '' then
            precio := 0.00
          Else
            precio := StrToFloatdef(SG1.Cells[5, I], 0);

          suma := suma + (cantidad * precio);
        end;
      end; // Fin FOR

      recargo_total := StrToFloatdef(txtRecargo.text, 0) / suma;
      for I := 1 to SG1.rowcount - 1 do
        if (SG1.Cells[4, I] <> '') and (SG1.Cells[5, I] <> '') then
          SG1.Cells[8, I] := Format('%12.2f',
            [(StrToFloatdef(SG1.Cells[5, I], 0) * StrToFloatdef(SG1.Cells[4, I],
            0)) * (recargo_total)]);
    end; // FIN if

    if (trim(txtRecargo.text) <> '') and (optPorcentaje.Checked) then
    begin
      recargo_total := StrToFloatdef(txtRecargo.text, 0) / 100;
      for I := 1 to SG1.rowcount - 1 do
        if (SG1.Cells[2, I] <> '') and (SG1.Cells[3, I] <> '') then
          SG1.Cells[8, I] := Format('%12.2f',
            [(StrToFloatdef(SG1.Cells[2, I], 0) * StrToFloatdef(SG1.Cells[3, I],
            0)) * (recargo_total)]);
    end; // Fin IF

    {
      Comentado, porque no mostraba bien el calculo
      09/11/2020
      by A.N.
    }
    {
      if (Trim(SG1.Cells[4,SG1.Row])<>'') and (Trim(SG1.Cells[5,SG1.Row])<>'')  then
      SubTotal:=((StrToFloat(SG1.Cells[4,SG1.Row])*StrToFloat(SG1.Cells[5,SG1.Row]))+recargo)-Desc
      Else
      SubTotal:=0;

      SG1.Cells[11,SG1.Row]:=Format('%12.2f',[(SubTotal)]);
    }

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
        Q1.Close;
        Q1.sql.clear;
        Q1.sql.add(s);
        Q1.open;

        if SG1.Cells[6, J] = '' then
          SG1.Cells[7, J] := '0'
        Else
        begin

          // BY HSB
          if not optNinguno.Checked then
          begin

            SG1.Cells[7, J] :=
              Format('%12.2f',
              [((StrToFloatdef(SG1.Cells[4, J], 0) * StrToFloatdef(SG1.Cells[5,
              J], 0)) / 100) * StrToFloatdef(SG1.Cells[6, J], 0)]);

          end;
        end;
        if SG1.Cells[7, J] = '' then
          desc := 0.00
        Else
        begin
          if (StrToFloatdef(SG1.Cells[4, J], 0) = 0) or
            (StrToFloatdef(SG1.Cells[5, J], 0) = 0) then
            desc := 0
          else
          begin
            desc := (StrToFloatdef(SG1.Cells[7, J], 0) /
              (StrToFloatdef(SG1.Cells[4, J], 0) * StrToFloatdef(SG1.Cells[5,
              J], 0))) * 100;
          end;
        end;

        suma := 0.00;
        if (trim(txtRecargo.text) <> '') and (optPesos.Checked) then
        begin
          for I := 0 to SG1.rowcount - 1 do
          begin
            if (SG1.Cells[4, I] <> '') and (SG1.Cells[0, I] <> '') then
            begin
              cantidad := StrToFloatdef(SG1.Cells[4, I], 0);

              if trim(SG1.Cells[5, I]) = '' then
                precio := 0.00
              Else
                precio := StrToFloat(SG1.Cells[5, I]);

              suma := suma + (cantidad * precio);
            end;
          end; // Fin FOR

          recargo_total := StrToFloatdef(txtRecargo.text, 0) / suma;
          for I := 0 to SG1.rowcount - 1 do
            if (SG1.Cells[4, I] <> '') and (SG1.Cells[5, I] <> '') then
              SG1.Cells[8, I] :=
                Format('%12.2f',
                [(StrToFloatdef(SG1.Cells[4, I], 0) * StrToFloatdef(SG1.Cells[5,
                I], 0)) * (recargo_total)]);
        end; // FIN if

        if (trim(txtRecargo.text) <> '') and (optPorcentaje.Checked) then
        begin
          recargo_total := StrToFloatdef(txtRecargo.text, 0) / 100;
          for I := 0 to SG1.rowcount - 1 do
            if (SG1.Cells[2, I] <> '') and (SG1.Cells[3, I] <> '') then
              SG1.Cells[8, I] :=
                Format('%12.2f',
                [(StrToFloatdef(SG1.Cells[4, I], 0) * StrToFloatdef(SG1.Cells[5,
                I], 0)) * (recargo_total)]);
        end; // Fin IF

        if SG1.Cells[8, J] <> '' then
          recargo := StrToFloatdef(SG1.Cells[8, J], 0)
        Else
          recargo := 0.00;

        impuesto := Q1.FieldByName('impuesto1').AsInteger / 100;
        impuesto2 := Q1.FieldByName('impuesto2').AsInteger / 100;

        if trim(SG1.Cells[5, J]) = '' then
          SG1.Cells[5, J] := '0.0';

        if trim(SG1.Cells[10, J]) = '' then
          SG1.Cells[10, J] := '0.0';

        /// CANTIDAD * PRECIO MENOS DESCUENTO
        SubTotal := (StrToFloatdef(SG1.Cells[4, J], 0) *
          StrToFloatdef(SG1.Cells[5, J], 0)) - desc;
        Iva := (SubTotal + StrToFloatdef(SG1.Cells[10, J], 0) + recargo)
          * impuesto;
        ila := SubTotal * impuesto2;
        /// TOTAl (PRECIO+DESCUENTO) + RECARGO
        {
          Comentado, porque no mostraba bien el calculo
          09/11/2020
          by A.N.
        }
        // SG1.Cells[11,J]:=Format('%12.2f',[(SubTotal+StrToFloat(SG1.Cells[10,J]))]);

        total_neto := (total_neto + StrToFloatdef(SG1.Cells[5, J], 0) +
          recargo) - desc;
        TFlete := TFlete + StrToFloatdef(SG1.Cells[10, J], 0);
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
    'WHERE codigo_barra_ucompra=' + QuotedStr(trim(txtCodigo.text));
  PQueryADO(QBarra, sql, 'o', 'Consulta código de barra');
  if QBarra.Eof then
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
    NombreArticulo := QBarra.FieldByName('nombre').AsString;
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
  SG1.Cells[SG1.col, SG1.row] := QBarra.FieldByName('id_articulo').AsString;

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
  //Application.ProcessMessages;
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
var
  I: Integer;
begin
  txtDescuentoTotal.Enabled := true;
  txtDescuentoTotal.Color := clWhite;
  txtDescuentoTotal.text := '0';
  txtPesosTotal.text := '';

  txtPesosTotal.Color := clBtnFace;
  txtPesosTotal.Enabled := false;

  for I := 0 to SG1.rowcount - 1 do
    if SG1.Cells[0, I] <> '' then
    begin
      SG1.Cells[6, I] := '0.00';
      SG1.Cells[7, I] := '0.00';
    end;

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
var
  I: Integer;
begin
  txtPesosTotal.Enabled := true;
  txtPesosTotal.Color := clWhite;
  txtPesosTotal.text := '0';
  txtDescuentoTotal.text := '';

  txtDescuentoTotal.Color := clBtnFace;
  txtDescuentoTotal.Enabled := false;

  for I := 0 to SG1.rowcount - 1 do
    if SG1.Cells[0, I] <> '' then
    begin
      SG1.Cells[6, I] := '0.00';
      SG1.Cells[7, I] := '0.00';
    end;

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

  if StrToInt(txtDescuentoTotal.text) > 100 then
  begin
    Application.Title := 'Advertencia';
    showmessage(' El descuento no puede ser superior a 100 %');
    txtDescuentoTotal.text := '0';
    exit;
  end;

  {
    Reproceso la grilla
    27/10/2020
    by A.N.
  }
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

procedure TfrmNuevaGuia.txtPesosTotalExit(Sender: TObject);
var
  I, J: Integer;

begin
  if txtPesosTotal.text = '' then
    txtPesosTotal.text := '0';

  {
    Reproceso la grilla
    27/10/2020
    by A.N.
  }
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
    s := 'Select * from guiahist where id_proveedor = ' + trim(txt_codigo.text)
      + ' and nguia = ' + trim(txt_nguia.text);
    PQueryADO(modulobd.qSS, s, 'o', 'Consultando Nº historico guia si existe');

    if not modulobd.qSS.Eof then
    begin
      showmessage('En Nro de Guia se encuentra en los Registros Históricos');
      txt_nguia.text := '';
      txt_nguia.SetFocus;
    end;

    s := 'select nguia from guia where id_proveedor = ' + trim(txt_codigo.text)
      + ' and nguia = ' + trim(txt_nguia.text) +
      ' and id_guiacentralizador is NULL';
    PQueryADO(modulobd.qSS, s, 'o', 'Consultando Nº guia si existe');
    if not modulobd.qSS.Eof then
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
    PQueryADO(Q1, s, 'o', 'ID_LOCAL OC: WebService');
    IdLocal := Q1.FieldByName('id_local').AsString;
    NombreLocal := Q1.FieldByName('nombre').AsString;
    RutLocal := Q1.FieldByName('rut').AsString;

    KeyLocal := NumOrga(UpperCase(IdLocal + NombreLocal + RutLocal));

    WS_EstadoGuia := GetwebServicePortType();
    WS_EstadoGuia.RecibeEstadoGuia(IntToStr(KeyLocal),
      txt_id_guia_original.text, IdLocal, '5');

    s := 'select id_orden from guia where id_guia=' +
      txt_id_guia_recepcionada.text;
    PQueryADO(Q1, s, 'o', '');
    IdOrden := Q1.FieldByName('id_orden').AsString;

    s := 'delete from guia where id_guia=' + txt_id_guia_recepcionada.text;
    PQueryADO(Q1, s, 'e', 'Eliminando Guia X Rechazo EC');

    s := 'delete from detalle_guia where id_guia=' +
      txt_id_guia_recepcionada.text;
    PQueryADO(Q1, s, 'e', 'Eliminando Detalle_Guia X Rechazo EC');

    if IdOrden <> '' then
    begin
      s := 'UPDATE orden SET guia=' + QuotedStr('E') + ' where id_orden='
        + IdOrden;
      PQueryADO(Q1, s, 'e', '');
    end;

    frmMGuiaSinOrden.FormShow(Sender);
    Close;
  end;
end;

end.
