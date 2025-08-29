unit UfrmFactProv;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBCtrls, StdCtrls, ComCtrls, Grids, shared, ExtCtrls, Menus,
  Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, cxButtons;

type

  LlenaArregloPagaFactura = record
    id_proveedor: string;
    Total: string;
  end;

  TFrmFactProv = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    GroupBox3: TGroupBox;
    chk_proveedor: TCheckBox;
    chk_pagado: TCheckBox;
    chk_fechaingreso: TCheckBox;
    hasta: TDateTimePicker;
    desde: TDateTimePicker;
    cbx_pagado: TComboBox;
    cbx_proveedor: TDBLookupComboBox;
    DataSource1: TDataSource;
    Button1: TcxButton;
    Button2: TcxButton;
    factura: TStringGrid;
    Button3: TcxButton;
    neto: TLabel;
    DBLookupComboBox2: TDBLookupComboBox;
    DataSource2: TDataSource;
    chk_tipopago: TCheckBox;
    cbx_tipopago: TComboBox;
    lImp1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    imp1: TLabel;
    imp2: TLabel;
    ltotal: TLabel;
    chk_coment: TCheckBox;
    txt_coment: TEdit;
    Panel1: TPanel;
    GroupBox2: TGroupBox;
    Grabar: TcxButton;
    b_cancela: TcxButton;
    Label5: TLabel;
    txt_nomproveedor: TEdit;
    Label6: TLabel;
    cmb_formapago: TComboBox;
    Label7: TLabel;
    cmb_estado: TComboBox;
    Label8: TLabel;
    txt_comentario: TEdit;
    txt_idfactura: TEdit;
    Label9: TLabel;
    txt_numfactura: TEdit;
    Label10: TLabel;
    txt_fechafactura: TEdit;
    Label11: TLabel;
    txt_montofactura: TEdit;
    PopupMenu1: TPopupMenu;
    PagoAdministrativo1: TMenuItem;
    Pagoporcajachica1: TMenuItem;
    Button5: TcxButton;
    Label2: TLabel;
    Label12: TLabel;
    chk_fechavcmto: TCheckBox;
    Label13: TLabel;
    Label14: TLabel;
    desde_vcmto: TDateTimePicker;
    hasta_vcmto: TDateTimePicker;
    banco: TEdit;
    Label15: TLabel;
    cuenta: TEdit;
    Label16: TLabel;
    fecha_pago: TDateTimePicker;
    Label17: TLabel;
    PagoFacturas: TcxButton;
    transferencia: TEdit;
    Label18: TLabel;
    GridTmp: TStringGrid;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    Label19: TLabel;
    RadioButton3: TRadioButton;
    Bfactura: TEdit;
    Label20: TLabel;
    Label21: TLabel;
    Lbl_Flete: TLabel;
    qSS_Query2: TADOQuery;
    qSS_Query1: TADOQuery;
    qSS_prov: TADOQuery;
    qSS_Query1ID_FACTURA: TAutoIncField;
    qSS_Query1NFACTURA: TWideStringField;
    qSS_Query1ID_PROVEEDOR: TIntegerField;
    qSS_Query1FECHA: TDateField;
    qSS_Query1TOTAL: TFloatField;
    qSS_Query1OBSERVACION: TWideStringField;
    qSS_Query1OBSERVACIONUSUARIO: TWideStringField;
    qSS_Query1IMP1: TFloatField;
    qSS_Query1IMP2: TFloatField;
    qSS_Query1PAGADO: TIntegerField;
    qSS_Query1COMENTARIO: TWideStringField;
    qSS_Query1tipopago: TWideStringField;
    qSS_Query1ID_MOV: TIntegerField;
    qSS_Query1Fecha_Sistema: TDateField;
    qSS_Query1DESC_PORCENT: TIntegerField;
    qSS_Query1desc_monto: TBCDField;
    qSS_Query1RECARGO_PORCENT: TIntegerField;
    qSS_Query1recargo_monto: TBCDField;
    qSS_Query1FECHA_VENCIMIENTO: TDateField;
    qSS_Query1ID_CLASIFICACIONCOMPRA: TIntegerField;
    qSS_Query1ID_ORDEN: TIntegerField;
    qSS_Query1ID_FACTURACENTRALIZADOR: TIntegerField;
    qSS_Query1ESTADOCENTRALIZADOR: TWideStringField;
    qSS_Query1SUBIDA_CLOUD: TIntegerField;
    qSS_Query1banco: TWideStringField;
    qSS_Query1numero_cuenta: TWideStringField;
    qSS_Query1numero_documento: TWideStringField;
    qSS_Query1fecha_pago: TDateField;
    qSS_Query1totalflete: TBCDField;
    qSS_Query1reduce_imp: TIntegerField;
    qSS_Query1id_proveedor_1: TAutoIncField;
    qSS_Query1RUT: TIntegerField;
    qSS_Query1DV: TWideStringField;
    qSS_Query1NOMBRE: TWideStringField;
    qSS_Query1GIRO: TWideStringField;
    qSS_Query1DIRECCION: TWideStringField;
    qSS_Query1COMUNA: TWideStringField;
    qSS_Query1CIUDAD: TWideStringField;
    qSS_Query1TELEFONO_OP1: TWideStringField;
    qSS_Query1TELEFONO_OP2: TWideStringField;
    qSS_Query1FECHA_INGRESO: TWideStringField;
    qSS_Query1FECHA_MOD: TDateField;
    qSS_Query1id_local: TIntegerField;
    qSS_Query1SUBIDA_CLOUD_1: TIntegerField;
    qSS_Query2valor1: TFloatField;
    qSS_Query2ID_TIPOPAGO: TIntegerField;
    qSS_Query2nombre: TWideStringField;
    qSS_Query2DESCRIPCION: TWideStringField;
    qSS_Query2VALOR: TFloatField;
    qSS_Query2PRIORIDAD: TIntegerField;
    qSS_Query2FACTOR: TSmallintField;
    qSS_Query2ID_PROPINA: TIntegerField;
    qSS_Query2ID_FISCAL: TIntegerField;
    qSS_Query2TRIBUTA_DOBLE: TIntegerField;
    qSS_Query2PAGA_PROPINA: TIntegerField;
    qSS_Query2PROPINA_LIBRE: TIntegerField;
    qSS_Query2FACTOR_EXTRA: TIntegerField;
    qSS_Query2SUBIDA_CLOUD: TIntegerField;
    qSS_Query2ELIMINADO: TIntegerField;
    qSS_Query2IMPRIME_COMENTARIO: TIntegerField;
    qSS_Query2USA_API_FUNCIONARIOS: TIntegerField;
    qSS_provid_proveedor: TAutoIncField;
    qSS_provRUT: TIntegerField;
    qSS_provDV: TWideStringField;
    qSS_provNOMBRE: TWideStringField;
    qSS_provGIRO: TWideStringField;
    qSS_provDIRECCION: TWideStringField;
    qSS_provCOMUNA: TWideStringField;
    qSS_provCIUDAD: TWideStringField;
    qSS_provTELEFONO_OP1: TWideStringField;
    qSS_provTELEFONO_OP2: TWideStringField;
    qSS_provFECHA_INGRESO: TWideStringField;
    qSS_provFECHA_MOD: TDateField;
    qSS_provid_local: TIntegerField;
    qSS_provSUBIDA_CLOUD: TIntegerField;
    Btnimpirmir: TcxButton;
    procedure Button1Click(Sender: TObject);
    procedure chk_proveedorClick(Sender: TObject);
    procedure chk_pagadoClick(Sender: TObject);
    procedure chk_fechaingresoClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure llenaStrGrid;
    procedure llenaStrGridfiltro;
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure chk_tipopagoClick(Sender: TObject);
    procedure chk_comentClick(Sender: TObject);
    procedure txt_comentChange(Sender: TObject);
    procedure facturaDblClick(Sender: TObject);
    procedure b_cancelaClick(Sender: TObject);
    procedure GrabarClick(Sender: TObject);
    procedure PagoAdministrativo1Click(Sender: TObject);
    procedure Pagoporcajachica1Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure cmb_formapagoClick(Sender: TObject);
    procedure cbx_proveedorClick(Sender: TObject);
    procedure cbx_pagadoClick(Sender: TObject);
    procedure cbx_tipopagoClick(Sender: TObject);
    procedure chk_fechavcmtoClick(Sender: TObject);
    procedure hastaCloseUp(Sender: TObject);
    procedure hasta_vcmtoCloseUp(Sender: TObject);
    procedure PagoFacturasClick(Sender: TObject);
    procedure RadioButton3Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure BfacturaChange(Sender: TObject);
    procedure BtnimpirmirClick(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
    PAGA_FACTURA: Array [0 .. 500] of LlenaArregloPagaFactura;

  end;

var
  FrmFactProv: TFrmFactProv;
  fprov, ftipopago, festado, ffecha, fcoment, FechaVcmto: string;

implementation

uses UFrmRptComprobanteEgreso, DmBD;

{$R *.DFM}

procedure TFrmFactProv.BfacturaChange(Sender: TObject);
begin
  RadioButton1.Checked := True;
  RadioButton2.Checked := False;
  RadioButton2.Checked := False;
  llenaStrGridfiltro;
end;

procedure TFrmFactProv.BtnimpirmirClick(Sender: TObject);
var
  s: string;
begin

  Application.CreateForm(TFrmRptComEgreso, FrmRptComEgreso);
  s := 'select PF.id_factura, PF.id_proveedor, PF.total_a_pagar, PF.estado, P.nombre, P.rut, P.dv, F.nfactura, F.fecha_vencimiento,'
    + 'F.banco,F.TIPOPAGO,F.numero_cuenta,F.numero_documento,F.fecha_pago, CASE WHEN F.pagado=1 THEN ''Pagada'' ELSE ''Impago'' END ,F.COMENTARIO '
    + 'from paga_factura PF, proveedor P, factura F where PF.id_factura = F.id_factura and PF.id_proveedor = P.id_proveedor UNION ALL '
    + 'select PF.id_factura, PF.id_proveedor, PF.total_a_pagar, PF.estado, P.nombre, P.rut, P.dv, FH.nfactura,FH.fecha_vencimiento,'
    + 'FH.banco,FH.TIPOPAGO,FH.numero_cuenta,FH.numero_documento,FH.fecha_pago,CASE WHEN FH.pagado=1 THEN ''Pagada'' ELSE ''Impago'' END ,FH.COMENTARIO '
    + 'from paga_factura PF, proveedor P,facturahist FH where PF.id_factura = FH.id_factura and PF.id_proveedor = P.id_proveedor '
    + ' and PF.id_factura=' + txt_numfactura.Text + ' order by id_proveedor';

  FrmRptComEgreso.qSS_Q1.close;
  FrmRptComEgreso.qSS_Q1.sql.Clear;
  FrmRptComEgreso.qSS_Q1.sql.Add(s);
  FrmRptComEgreso.qSS_Q1.open;
  FormatSettings.DateSeparator := '-';
  FormatSettings.shortdateformat := 'DD-MM-YYYY';
  FrmRptComEgreso.QRLabel2.Caption := 'Fecha: ' + dateToStr(Date);
  FrmRptComEgreso.RPT1.Preview;
  FrmRptComEgreso.Destroy;
end;

procedure TFrmFactProv.Button1Click(Sender: TObject);
begin
  close;
end;

procedure TFrmFactProv.chk_proveedorClick(Sender: TObject);
var
  index, sql: string;
  i: integer;
begin
  index := cbx_proveedor.ListField;

  if chk_proveedor.Checked then
  begin
    cbx_proveedor.Enabled := True
  end
  else
  begin
    cbx_proveedor.Enabled := False;
    cbx_proveedor.KeyValue := -1;
    fprov := '';
    for i := 0 to GridTmp.RowCount do
    begin
      GridTmp.Rows[i].Clear;
    end;
    llenaStrGridfiltro;
  end;
end;

procedure TFrmFactProv.chk_pagadoClick(Sender: TObject);
var
  sql: string;
  i: integer;
begin
  if chk_pagado.Checked then
  begin
    cbx_pagado.Enabled := True
  end
  else
  begin
    festado := '';
    cbx_pagado.Enabled := False;
    cbx_pagado.ItemIndex := -1;
    for i := 0 to GridTmp.RowCount do
    begin
      GridTmp.Rows[i].Clear;
    end;
    llenaStrGridfiltro;
  end;
end;

procedure TFrmFactProv.chk_fechaingresoClick(Sender: TObject);
var
  sql: string;
  i: integer;
begin
  if chk_fechaingreso.Checked then
  begin
    desde.Enabled := True;
    hasta.Enabled := True;
  end
  else
  begin
    desde.Enabled := False;
    hasta.Enabled := False;
    ffecha := '';
    for i := 0 to GridTmp.RowCount do
    begin
      GridTmp.Rows[i].Clear;
    end;
    llenaStrGridfiltro;
  end;
end;

procedure TFrmFactProv.FormCreate(Sender: TObject);
var
  sql: string;
begin
  fprov := '';
  festado := '';
  ffecha := '';
  fcoment := '';
  fecha_pago.Date := now();
  desde.Date := Date;
  hasta.Date := Date;
  desde_vcmto.DateTime := Date;
  hasta_vcmto.DateTime := Date;
  FechaVcmto := '';
  chk_coment.Checked := False;
  llenaStrGrid;
end;

procedure TFrmFactProv.llenaStrGrid;
var
  i: integer;
  Total, subtotal, vimp1, vimp2: real;
  sql, s: string;
  total_neto, total_impuesto1, total_impuesto2, flete: real;
begin

  for i := 1 to 250 - 1 do
    factura.Rows[i].Clear;

  sql := 'select * from factura f, proveedor p where f.id_proveedor=p.id_proveedor '
    + fprov + ffecha + festado + ftipopago + fcoment + FechaVcmto +
    ' order by f.fecha,p.nombre';
  ModuloBD.qSS_Query1.sql.Clear;
  ModuloBD.qSS_Query1.sql.Add(sql);
  ModuloBD.qSS_Query1.open;
  factura.RowCount := 2;
  factura.Cells[0, 0] := 'ID';
  factura.Cells[1, 0] := 'Nº Fact';
  factura.Cells[2, 0] := 'Fecha';
  factura.Cells[3, 0] := 'Proveedor';
  factura.Cells[4, 0] := 'Monto Bruto';
  factura.Cells[5, 0] := 'Pagado';
  factura.Cells[6, 0] := 'Fecha Vencimiento';
  factura.Cells[7, 0] := 'Periodo';
  factura.Cells[8, 0] := 'Tipo Pago';
  factura.Cells[9, 0] := 'Comentario';
  factura.Cells[10, 0] := 'Banco';
  factura.Cells[11, 0] := 'Nro. Cuenta';
  factura.Cells[12, 0] := 'Doc/Nro. Transferencia';
  factura.Cells[13, 0] := 'Fecha Pago';

  factura.Cells[0, 1] := '';
  factura.Cells[1, 1] := '';
  factura.Cells[2, 1] := '';
  factura.Cells[3, 1] := '';
  factura.Cells[4, 1] := '';
  factura.Cells[5, 1] := '';
  factura.Cells[6, 1] := '';
  factura.Cells[7, 1] := '';
  factura.Cells[8, 1] := '';
  factura.Cells[9, 1] := '';
  factura.Cells[10, 1] := '';
  factura.Cells[11, 1] := '';
  factura.Cells[12, 1] := '';
  factura.Cells[13, 1] := '';
  i := 1;
  Total := 0;
  while (not ModuloBD.qSS_Query1.eof) do
  begin
    factura.Cells[0, i] := ModuloBD.qSS_Query1.fieldbyname
      ('id_factura').AsString;
    factura.Cells[1, i] := ModuloBD.qSS_Query1.fieldbyname('Nfactura').AsString;
    FormatSettings.shortdateformat := 'dd-mm-yyyy';
    factura.Cells[2, i] := FormatDateTime('dd-mm-yyyy',
      ModuloBD.qSS_Query1.fieldbyname('fecha').AsDateTime);
    factura.Cells[3, i] := ModuloBD.qSS_Query1.fieldbyname('nombre').AsString;
    subtotal := round(ModuloBD.qSS_Query1.fieldbyname('total').Asfloat +
      ModuloBD.qSS_Query1.fieldbyname('imp1').Asfloat +
      ModuloBD.qSS_Query1.fieldbyname('imp2').Asfloat +
      ModuloBD.qSS_Query1.fieldbyname('totalflete').Asfloat);
    subtotal := round(subtotal - ModuloBD.qSS_Query1.fieldbyname('desc_monto')
      .Asfloat + ModuloBD.qSS_Query1.fieldbyname('recargo_monto').Asfloat);
    factura.Cells[4, i] := format('%12.2f', [subtotal]);
    factura.Cells[5, i] := ModuloBD.qSS_Query1.fieldbyname('pagado').AsString;
    if (ModuloBD.qSS_Query1.fieldbyname('pagado').AsInteger = 1) then
      factura.Cells[5, i] := 'SI'
    else
      factura.Cells[5, i] := 'NO';
    factura.Cells[6, i] := ModuloBD.qSS_Query1.fieldbyname
      ('fecha_vencimiento').AsString;
    factura.Cells[8, i] := ModuloBD.qSS_Query1.fieldbyname('tipopago').AsString;
    factura.Cells[9, i] := ModuloBD.qSS_Query1.fieldbyname
      ('comentario').AsString;
    factura.Cells[10, i] := ModuloBD.qSS_Query1.fieldbyname('banco').AsString;
    factura.Cells[11, i] := ModuloBD.qSS_Query1.fieldbyname
      ('numero_cuenta').AsString;
    factura.Cells[12, i] := ModuloBD.qSS_Query1.fieldbyname
      ('numero_documento').AsString;
    factura.Cells[13, i] := FormatDateTime('dd-mm-yyyy',
      ModuloBD.qSS_Query1.fieldbyname('fecha_pago').AsDateTime);

    factura.Cells[7, i] := 'Actual';
    Total := Total + round(ModuloBD.qSS_Query1.fieldbyname('total').Asfloat +
      ModuloBD.qSS_Query1.fieldbyname('imp1').Asfloat +
      ModuloBD.qSS_Query1.fieldbyname('imp2').Asfloat);
    factura.RowCount := factura.RowCount + 1;
    i := i + 1;
    ModuloBD.qSS_Query1.Next;
  end;
  ModuloBD.qSS_Query1.close;

  sql := 'select * from facturahist f, proveedor p where f.id_proveedor=p.id_proveedor '
    + fprov + ffecha + festado + ftipopago + fcoment + FechaVcmto +
    ' order by fecha,p.nombre';
  ModuloBD.qSS_Query1.sql.Clear;
  ModuloBD.qSS_Query1.sql.Add(sql);
  ModuloBD.qSS_Query1.open;
  while (not ModuloBD.qSS_Query1.eof) do
  begin
    factura.Cells[0, i] := ModuloBD.qSS_Query1.fieldbyname
      ('id_factura').AsString;
    factura.Cells[1, i] := ModuloBD.qSS_Query1.fieldbyname('Nfactura').AsString;
    FormatSettings.shortdateformat := 'dd-mm-yyyy';
    factura.Cells[2, i] := FormatDateTime('dd-mm-yyyy',
      ModuloBD.qSS_Query1.fieldbyname('fecha').AsDateTime);
    FormatSettings.shortdateformat := 'mm/dd/yyyy';
    factura.Cells[3, i] := ModuloBD.qSS_Query1.fieldbyname('nombre').AsString;
    subtotal := ModuloBD.qSS_Query1.fieldbyname('total').Asfloat +
      ModuloBD.qSS_Query1.fieldbyname('imp1').Asfloat +
      ModuloBD.qSS_Query1.fieldbyname('imp2').Asfloat;
    subtotal := round(subtotal - ModuloBD.qSS_Query1.fieldbyname('desc_monto')
      .Asfloat + ModuloBD.qSS_Query1.fieldbyname('recargo_monto').Asfloat);
    factura.Cells[4, i] := format('%12.2f', [subtotal]);
    factura.Cells[5, i] := ModuloBD.qSS_Query1.fieldbyname('pagado').AsString;
    if (ModuloBD.qSS_Query1.fieldbyname('pagado').AsInteger = 1) then
      factura.Cells[5, i] := 'SI'
    else
      factura.Cells[5, i] := 'NO';
    factura.Cells[6, i] := ModuloBD.qSS_Query1.fieldbyname
      ('fecha_vencimiento').AsString;
    factura.Cells[8, i] := ModuloBD.qSS_Query1.fieldbyname('tipopago').AsString;
    factura.Cells[9, i] := ModuloBD.qSS_Query1.fieldbyname
      ('comentario').AsString;
    factura.Cells[10, i] := ModuloBD.qSS_Query1.fieldbyname('banco').AsString;
    factura.Cells[11, i] := ModuloBD.qSS_Query1.fieldbyname
      ('numero_cuenta').AsString;
    factura.Cells[12, i] := ModuloBD.qSS_Query1.fieldbyname
      ('numero_documento').AsString;
    factura.Cells[13, i] := FormatDateTime('dd-mm-yyyy',
      ModuloBD.qSS_Query1.fieldbyname('fecha_pago').AsDateTime);

    factura.Cells[7, i] := 'Historico';
    Total := Total + ModuloBD.qSS_Query1.fieldbyname('total').Asfloat;
    vimp1 := vimp1 + round(ModuloBD.qSS_Query1.fieldbyname('imp1').Asfloat);
    vimp2 := vimp2 + round(ModuloBD.qSS_Query1.fieldbyname('imp2').Asfloat);
    factura.RowCount := factura.RowCount + 1;
    i := i + 1;
    ModuloBD.qSS_Query1.Next;
  end;
  ModuloBD.qSS_Query1.close;

  total_neto := 0;
  total_impuesto1 := 0;
  total_impuesto2 := 0;

  s := 'select sum(total)  -  sum(desc_monto) + sum(recargo_monto) as total_neto, '
    + 'sum(imp1) as total_impuesto1,sum(totalflete) as total_flete, sum(imp2) as total_impuesto2 from factura';
  ModuloBD.qSS_Query1.sql.Clear;
  ModuloBD.qSS_Query1.sql.Add(s);
  ModuloBD.qSS_Query1.open;
  if not ModuloBD.qSS_Query1.eof then
  begin
    total_neto := ModuloBD.qSS_Query1.fieldbyname('total_neto').Asfloat;
    total_impuesto1 := ModuloBD.qSS_Query1.fieldbyname
      ('total_impuesto1').Asfloat;
    total_impuesto2 := ModuloBD.qSS_Query1.fieldbyname
      ('total_impuesto2').Asfloat;
    flete := ModuloBD.qSS_Query1.fieldbyname('total_flete').Asfloat + flete;
  end;
  ModuloBD.qSS_Query1.close;

  s := 'select sum(total) - sum(desc_monto) + sum(recargo_monto) as total_netohist, '
    + 'sum(imp1) as total_impuesto1hist,sum(totalflete) as total_flete,sum(imp2) as total_impuesto2hist from facturahist';
  ModuloBD.qSS_Query1.sql.Clear;
  ModuloBD.qSS_Query1.sql.Add(s);
  ModuloBD.qSS_Query1.open;
  if not ModuloBD.qSS_Query1.eof then
  begin
    total_neto := ModuloBD.qSS_Query1.fieldbyname('total_netohist').Asfloat +
      total_neto;
    total_impuesto1 := ModuloBD.qSS_Query1.fieldbyname('total_impuesto1hist')
      .Asfloat + total_impuesto1;
    total_impuesto2 := ModuloBD.qSS_Query1.fieldbyname('total_impuesto2hist')
      .Asfloat + total_impuesto2;
    flete := ModuloBD.qSS_Query1.fieldbyname('total_flete').Asfloat + flete;
  end;
  ModuloBD.qSS_Query1.close;

  neto.Caption := '$ ' + format('%12.0m', [total_neto]);
  imp1.Caption := '$ ' + format('%12.0m', [total_impuesto1]);
  imp2.Caption := '$ ' + format('%12.0m', [total_impuesto2]);
  Lbl_Flete.Caption := '$ ' + format('%12.0m', [flete]);
  ltotal.Caption := '$ ' + format('%12.0m',
    [total_neto + total_impuesto1 + total_impuesto2 + flete]);

  if (factura.RowCount > 2) then
    factura.RowCount := factura.RowCount - 1;

  factura.ColWidths[0] := -1;
end;

procedure TFrmFactProv.llenaStrGridfiltro;
var
  i: integer;
  Total, subtotal, vimp1, vimp2: real;
  sql, s: string;
  total_neto, total_impuesto1, total_impuesto2, total_flete: real;
begin
  FormatSettings.shortdateformat := 'dd-mm-yyyy';
  for i := 1 to 250 - 1 do
    factura.Rows[i].Clear;

  if (RadioButton2.Checked = True) or (RadioButton1.Checked = True) then
  begin
    sql := 'select * from factura f, proveedor p ' +
      'where f.id_proveedor=p.id_proveedor ' + fprov + ffecha + festado +
      ftipopago + fcoment + FechaVcmto + ' and f.Nfactura like ''%' +
      Bfactura.Text + '%'' ' + 'order by f.fecha,p.nombre';
    ModuloBD.qSS_Query1.sql.Clear;
    ModuloBD.qSS_Query1.sql.Add(sql);
    ModuloBD.qSS_Query1.open;
    factura.RowCount := 2;
    factura.Cells[0, 0] := 'ID';
    factura.Cells[1, 0] := 'Nº Fact';
    factura.Cells[2, 0] := 'Fecha';
    factura.Cells[3, 0] := 'Proveedor';
    factura.Cells[4, 0] := 'Monto Bruto';
    factura.Cells[5, 0] := 'Pagado';
    factura.Cells[6, 0] := 'Fecha Vencimiento';
    factura.Cells[7, 0] := 'Periodo';
    factura.Cells[8, 0] := 'Tipo Pago';
    factura.Cells[9, 0] := 'Comentario';
    factura.Cells[0, 1] := '';
    factura.Cells[1, 1] := '';
    factura.Cells[2, 1] := '';
    factura.Cells[3, 1] := '';
    factura.Cells[4, 1] := '';
    factura.Cells[5, 1] := '';
    factura.Cells[6, 1] := '';
    factura.Cells[7, 1] := '';
    factura.Cells[8, 1] := '';
    factura.Cells[9, 1] := '';
    i := 1;
    Total := 0;
    while (not ModuloBD.qSS_Query1.eof) do
    begin
      factura.Cells[0, i] := ModuloBD.qSS_Query1.fieldbyname
        ('id_factura').AsString;
      factura.Cells[1, i] := ModuloBD.qSS_Query1.fieldbyname
        ('Nfactura').AsString;
      FormatSettings.shortdateformat := 'dd-mm-yyyy';
      factura.Cells[2, i] := ModuloBD.qSS_Query1.fieldbyname('fecha').AsString;
      factura.Cells[3, i] := ModuloBD.qSS_Query1.fieldbyname('nombre').AsString;
      subtotal := round(ModuloBD.qSS_Query1.fieldbyname('total').Asfloat +
        ModuloBD.qSS_Query1.fieldbyname('imp1').Asfloat +
        ModuloBD.qSS_Query1.fieldbyname('imp2').Asfloat +
        ModuloBD.qSS_Query1.fieldbyname('totalflete').Asfloat);
      subtotal := round(subtotal - ModuloBD.qSS_Query1.fieldbyname('desc_monto')
        .Asfloat + ModuloBD.qSS_Query1.fieldbyname('recargo_monto').Asfloat);
      factura.Cells[4, i] := format('%12.2f', [subtotal]);
      factura.Cells[5, i] := ModuloBD.qSS_Query1.fieldbyname('pagado').AsString;
      if (ModuloBD.qSS_Query1.fieldbyname('pagado').AsInteger = 1) then
        factura.Cells[5, i] := 'SI'
      else
        factura.Cells[5, i] := 'NO';
      factura.Cells[6, i] := ModuloBD.qSS_Query1.fieldbyname
        ('fecha_vencimiento').AsString;
      factura.Cells[8, i] := ModuloBD.qSS_Query1.fieldbyname
        ('tipopago').AsString;
      factura.Cells[9, i] := ModuloBD.qSS_Query1.fieldbyname
        ('comentario').AsString;
      factura.Cells[7, i] := 'Actual';
      Total := Total + round(ModuloBD.qSS_Query1.fieldbyname('total').Asfloat +
        ModuloBD.qSS_Query1.fieldbyname('imp1').Asfloat +
        ModuloBD.qSS_Query1.fieldbyname('imp2').Asfloat +
        ModuloBD.qSS_Query1.fieldbyname('totalflete').Asfloat);
      factura.RowCount := factura.RowCount + 1;
      i := i + 1;
      ModuloBD.qSS_Query1.Next;
    end;
    ModuloBD.qSS_Query1.close;
  end;
  if (RadioButton3.Checked = True) or (RadioButton1.Checked = True) then
  begin

    if (RadioButton2.Checked = False) and (RadioButton1.Checked = False) then
      i := 1;

    sql := 'select * from facturahist f, proveedor p where f.id_proveedor=p.id_proveedor '
      + fprov + ffecha + festado + ftipopago + fcoment + FechaVcmto +
      ' and f.Nfactura like ''%' + Bfactura.Text + '%'' ' +
      ' order by fecha,p.nombre';
    ModuloBD.qSS_Query1.sql.Clear;
    ModuloBD.qSS_Query1.sql.Add(sql);
    ModuloBD.qSS_Query1.open;
    while (not ModuloBD.qSS_Query1.eof) do
    begin
      factura.Cells[0, i] := ModuloBD.qSS_Query1.fieldbyname
        ('id_factura').AsString;
      factura.Cells[1, i] := ModuloBD.qSS_Query1.fieldbyname
        ('Nfactura').AsString;
      FormatSettings.shortdateformat := 'dd-mm-yyyy';
      factura.Cells[2, i] := ModuloBD.qSS_Query1.fieldbyname('fecha').AsString;
      FormatSettings.shortdateformat := 'mm/dd/yyyy';
      factura.Cells[3, i] := ModuloBD.qSS_Query1.fieldbyname('nombre').AsString;
      subtotal := ModuloBD.qSS_Query1.fieldbyname('total').Asfloat +
        ModuloBD.qSS_Query1.fieldbyname('imp1').Asfloat +
        ModuloBD.qSS_Query1.fieldbyname('imp2').Asfloat +
        ModuloBD.qSS_Query1.fieldbyname('totalflete').Asfloat;
      subtotal := round(subtotal - ModuloBD.qSS_Query1.fieldbyname('desc_monto')
        .Asfloat + ModuloBD.qSS_Query1.fieldbyname('recargo_monto').Asfloat);
      factura.Cells[4, i] := format('%12.2f', [subtotal]);
      factura.Cells[5, i] := ModuloBD.qSS_Query1.fieldbyname('pagado').AsString;
      if (ModuloBD.qSS_Query1.fieldbyname('pagado').AsInteger = 1) then
        factura.Cells[5, i] := 'SI'
      else
        factura.Cells[5, i] := 'NO';
      factura.Cells[6, i] := ModuloBD.qSS_Query1.fieldbyname
        ('fecha_vencimiento').AsString;
      factura.Cells[8, i] := ModuloBD.qSS_Query1.fieldbyname
        ('tipopago').AsString;
      factura.Cells[9, i] := ModuloBD.qSS_Query1.fieldbyname
        ('comentario').AsString;

      factura.Cells[7, i] := 'Historico';
      Total := Total + ModuloBD.qSS_Query1.fieldbyname('total').Asfloat;
      vimp1 := vimp1 + round(ModuloBD.qSS_Query1.fieldbyname('imp1').Asfloat);
      vimp2 := vimp2 + round(ModuloBD.qSS_Query1.fieldbyname('imp2').Asfloat);
      factura.RowCount := factura.RowCount + 1;
      i := i + 1;
      ModuloBD.qSS_Query1.Next;
    end;
    ModuloBD.qSS_Query1.close;
  end;

  total_neto := 0;
  total_impuesto1 := 0;
  total_impuesto2 := 0;
  total_flete := 0;

  s := 'select sum(total)  -  sum(desc_monto) + sum(recargo_monto) as total_neto, '
    + 'sum(imp1) as total_impuesto1, sum(imp2) as total_impuesto2,sum(totalflete) as fletet from factura';
  ModuloBD.qSS_Query1.sql.Clear;
  ModuloBD.qSS_Query1.sql.Add(s);
  ModuloBD.qSS_Query1.open;
  if not ModuloBD.qSS_Query1.eof then
  begin
    total_neto := ModuloBD.qSS_Query1.fieldbyname('total_neto').Asfloat;
    total_impuesto1 := ModuloBD.qSS_Query1.fieldbyname
      ('total_impuesto1').Asfloat;
    total_impuesto2 := ModuloBD.qSS_Query1.fieldbyname
      ('total_impuesto2').Asfloat;
    total_flete := ModuloBD.qSS_Query1.fieldbyname('fletet').Asfloat;
  end;
  ModuloBD.qSS_Query1.close;

  s := 'select sum(total) - sum(desc_monto) + sum(recargo_monto) as total_netohist, '
    + 'sum(imp1) as total_impuesto1hist, sum(imp2) as total_impuesto2hist,sum(totalflete) as fletet from facturahist';
  ModuloBD.qSS_Query1.sql.Clear;
  ModuloBD.qSS_Query1.sql.Add(s);
  ModuloBD.qSS_Query1.open;
  if not ModuloBD.qSS_Query1.eof then
  begin
    total_neto := ModuloBD.qSS_Query1.fieldbyname('total_netohist').Asfloat +
      total_neto;
    total_impuesto1 := ModuloBD.qSS_Query1.fieldbyname('total_impuesto1hist')
      .Asfloat + total_impuesto1;
    total_impuesto2 := ModuloBD.qSS_Query1.fieldbyname('total_impuesto2hist')
      .Asfloat + total_impuesto2;
    total_flete := ModuloBD.qSS_Query1.fieldbyname('fletet').Asfloat +
      total_flete;
  end;
  ModuloBD.qSS_Query1.close;

  neto.Caption := '$ ' + format('%12.0m', [total_neto]);
  imp1.Caption := '$ ' + format('%12.0m', [total_impuesto1]);
  imp2.Caption := '$ ' + format('%12.0m', [total_impuesto2]);
  Lbl_Flete.Caption := '$ ' + format('%12.0m', [total_flete]);
  ltotal.Caption := '$ ' + format('%12.0m',
    [total_neto + total_impuesto1 + total_impuesto2 + total_flete]);

  if (factura.RowCount > 2) then
    factura.RowCount := factura.RowCount - 1;

  factura.ColWidths[0] := -1;
end;

Function FindProveedor(var id_fact: string): string;
var
  s: string;
begin

end;

procedure TFrmFactProv.Button2Click(Sender: TObject);
var
  sql, coment, id_factura, Numero_Facturas, id_articulo: string;
  i, Fila, j: integer;
  fila_grilla: TStringList;
  Cant_articulo: real;
  s: string;
begin

  for i := 0 to GridTmp.RowCount do
  begin
    GridTmp.Rows[i].Clear;
  end;
  GridTmp.RowCount := 2;
  Numero_Facturas := '';
  For i := factura.Selection.Top to factura.Selection.Bottom do
  begin
    id_factura := factura.Cells[0, i];
    if Trim(Numero_Facturas) = '' then
      Numero_Facturas := ' ' + factura.Cells[1, i]
    else
      Numero_Facturas := Numero_Facturas + ', ' + factura.Cells[1, i];

    if factura.Cells[7, i] = 'Historico' then
      s := 'Select id_proveedor from facturahist where id_factura =' +
        id_factura
    else
      s := 'Select id_proveedor from factura where id_factura =' + id_factura;

    ModuloBD.qSS_Query1.close;
    ModuloBD.qSS_Query1.sql.Clear;
    ModuloBD.qSS_Query1.sql.Add(s);
    ModuloBD.qSS_Query1.open;
    fila_grilla := TStringList.Create;
    with fila_grilla do
    begin
      Add(id_factura);
      Add(ModuloBD.qSS_Query1.fieldbyname('id_proveedor').AsString);
      Add(factura.Rows[i].strings[4]);
      Add(factura.Rows[i].strings[7]);
      Add(factura.Rows[i].strings[5]);
    end;
    GridTmp.Rows[GridTmp.RowCount - 1] := fila_grilla;
    fila_grilla.free;
    GridTmp.RowCount := GridTmp.RowCount + 1;
  end;

  // if (MessageDlg('¿Esta seguro de Pagar la Factura Nº'+factura.Cells[1,factura.Selection.Top]+'?',
  if (MessageDlg('¿Esta seguro de Pagar la Factura Nº' + Numero_Facturas + '?',
    mtConfirmation, [mbYes, mbNo], 0) = mrNo) then
    exit;

  ModuloBD.qSS_Query1.close;
  ModuloBD.qSS_Query1.sql.Clear;
  ModuloBD.qSS_Query1.sql.Add('Delete from paga_factura');
  // Borro tabla temporal, que permite sacar el ticket impreso
  ModuloBD.qSS_Query1.ExecSQL;

  for i := 1 to GridTmp.RowCount - 2 do
  begin
    s := 'Insert into paga_factura (id_factura,id_proveedor,total_a_pagar,estado) '
      + 'values (' + GridTmp.Rows[i].strings[0] + ',' + GridTmp.Rows[i].strings
      [1] + ',' + GridTmp.Rows[i].strings[2] + ',''' + GridTmp.Rows[i].strings
      [3] + ''')';
    ModuloBD.qSS_Query1.close;
    ModuloBD.qSS_Query1.sql.Clear;
    ModuloBD.qSS_Query1.sql.Add(s);

    If Trim(GridTmp.Rows[i].strings[4]) = 'NO' then
    begin
      ModuloBD.qSS_Query1.ExecSQL; // Inserto en tabla Temporal

      if Trim(GridTmp.Rows[i].strings[3]) = 'Historico' then
      begin
        s := 'select F.nfactura, P.rut,P.dv,P.nombre ' + 'from facturahist F, '
          + 'proveedor P ' + 'where F.id_factura = ' + GridTmp.Rows[i].strings
          [0] + ' and F.id_proveedor = P.id_proveedor ';
      end
      else
      begin
        s := 'select F.nfactura, P.rut,P.dv,P.nombre ' + 'from factura F, ' +
          'proveedor P ' + 'where F.id_factura = ' + GridTmp.Rows[i].strings[0]
          + ' and F.id_proveedor = P.id_proveedor ';
      end;
      ModuloBD.qSS_Query1.close;
      ModuloBD.qSS_Query1.sql.Clear;
      ModuloBD.qSS_Query1.sql.Add(s);
      ModuloBD.qSS_Query1.open;

      coment := InputBox('Ingrese Comentario',
        'Fac# ' + ModuloBD.qSS_Query1.fieldbyname('nfactura').AsString +
        ' Prov. ' + ModuloBD.qSS_Query1.fieldbyname('nombre').AsString, '');

      if Trim(GridTmp.Rows[i].strings[3]) = 'Historico' then
      begin // Facturas historicas
        sql := 'update facturahist  set pagado=1,' +
          'tipopago=''A'',comentario=''' + coment + ''' where id_factura=' +
          GridTmp.Rows[i].strings[0];
      end
      else
      begin // Facturas OnLine
        sql := 'update factura  set pagado=1,' + 'tipopago=''A'',comentario='''
          + coment + ''' where id_factura=' + GridTmp.Rows[i].strings[0];
      end;

      ModuloBD.qSS_Query1.close;
      ModuloBD.qSS_Query1.sql.Clear;
      ModuloBD.qSS_Query1.sql.Add(sql);
      ModuloBD.qSS_Query1.ExecSQL;
      llenaStrGrid;
    end;
  end;

  Button5.Click;

  txt_nomproveedor.Text := '';
  txt_montofactura.Text := '';
  cmb_formapago.ItemIndex := -1;
  cmb_estado.ItemIndex := -1;
  banco.Text := '';
  cuenta.Text := '';
  transferencia.Text := '';
  txt_comentario.Text := '';

end;

procedure TFrmFactProv.Button3Click(Sender: TObject);
var
  sql, coment, id_factura, Numero_Facturas, id_articulo: string;
  i, Fila, j: integer;
  fila_grilla: TStringList;
  Cant_articulo: real;
  s: string;
begin

  for i := 0 to GridTmp.RowCount do
  begin
    GridTmp.Rows[i].Clear;
  end;
  GridTmp.RowCount := 2;
  Numero_Facturas := '';
  For i := factura.Selection.Top to factura.Selection.Bottom do
  begin
    id_factura := factura.Cells[0, i];
    if Trim(Numero_Facturas) = '' then
      Numero_Facturas := ' ' + factura.Cells[1, i]
    else
      Numero_Facturas := Numero_Facturas + ', ' + factura.Cells[1, i];

    if factura.Cells[7, i] = 'Historico' then
      s := 'Select id_proveedor from facturahist where id_factura =' +
        id_factura
    else
      s := 'Select id_proveedor from factura where id_factura =' + id_factura;

    ModuloBD.qSS_Query1.close;
    ModuloBD.qSS_Query1.sql.Clear;
    ModuloBD.qSS_Query1.sql.Add(s);
    ModuloBD.qSS_Query1.open;
    fila_grilla := TStringList.Create;
    with fila_grilla do
    begin
      Add(id_factura);
      Add(ModuloBD.qSS_Query1.fieldbyname('id_proveedor').AsString);
      Add(factura.Rows[i].strings[4]);
      Add(factura.Rows[i].strings[7]);
      Add(factura.Rows[i].strings[5]);
    end;
    GridTmp.Rows[GridTmp.RowCount - 1] := fila_grilla;
    fila_grilla.free;
    GridTmp.RowCount := GridTmp.RowCount + 1;
  end;

  // if (MessageDlg('¿Esta seguro de Pagar la Factura Nº'+factura.Cells[1,factura.Selection.Top]+'?',
  if (MessageDlg('¿Esta seguro de Pagar la Factura Nº' + Numero_Facturas + '?',
    mtConfirmation, [mbYes, mbNo], 0) = mrNo) then
    exit;

  ModuloBD.qSS_Query1.close;
  ModuloBD.qSS_Query1.sql.Clear;
  ModuloBD.qSS_Query1.sql.Add('Delete from paga_factura');
  // Borro tabla temporal, que permite sacar el ticket impreso
  ModuloBD.qSS_Query1.ExecSQL;

  for i := 1 to GridTmp.RowCount - 2 do
  begin
    s := 'Insert into paga_factura (id_factura,id_proveedor,total_a_pagar,estado) '
      + 'values (' + GridTmp.Rows[i].strings[0] + ',' + GridTmp.Rows[i].strings
      [1] + ',' + GridTmp.Rows[i].strings[2] + ',''' + GridTmp.Rows[i].strings
      [3] + ''')';
    ModuloBD.qSS_Query1.close;
    ModuloBD.qSS_Query1.sql.Clear;
    ModuloBD.qSS_Query1.sql.Add(s);

    If Trim(GridTmp.Rows[i].strings[4]) = 'NO' then
    begin
      ModuloBD.qSS_Query1.ExecSQL; // Inserto en tabla Temporal

      if Trim(GridTmp.Rows[i].strings[3]) = 'Historico' then
      begin
        s := 'select F.nfactura, P.rut,P.dv,P.nombre ' + 'from facturahist F, '
          + 'proveedor P ' + 'where F.id_factura = ' + GridTmp.Rows[i].strings
          [0] + ' and F.id_proveedor = P.id_proveedor ';
      end
      else
      begin
        s := 'select F.nfactura, P.rut,P.dv,P.nombre ' + 'from factura F, ' +
          'proveedor P ' + 'where F.id_factura = ' + GridTmp.Rows[i].strings[0]
          + ' and F.id_proveedor = P.id_proveedor ';
      end;
      ModuloBD.qSS_Query1.close;
      ModuloBD.qSS_Query1.sql.Clear;
      ModuloBD.qSS_Query1.sql.Add(s);
      ModuloBD.qSS_Query1.open;

      // coment:= 'Efectivo';

      if Trim(GridTmp.Rows[i].strings[3]) = 'Historico' then
      begin // Facturas historicas
        sql := 'update facturahist  set pagado=1,' +
          'tipopago=''C'',comentario=''' + coment + ''' where id_factura=' +
          GridTmp.Rows[i].strings[0];
      end
      else
      begin // Facturas OnLine
        sql := 'update factura  set pagado=1,' + 'tipopago=''C'',comentario='''
          + coment + ''' where id_factura=' + GridTmp.Rows[i].strings[0];
      end;

      ModuloBD.qSS_Query1.close;
      ModuloBD.qSS_Query1.sql.Clear;
      ModuloBD.qSS_Query1.sql.Add(sql);
      ModuloBD.qSS_Query1.ExecSQL;
      llenaStrGrid;
    end;
  end;

  Button5.Click;
  txt_nomproveedor.Text := '';
  txt_montofactura.Text := '';
  cmb_formapago.ItemIndex := -1;
  cmb_estado.ItemIndex := -1;
  banco.Text := '';
  cuenta.Text := '';
  transferencia.Text := '';
  txt_comentario.Text := '';

end;

procedure TFrmFactProv.chk_tipopagoClick(Sender: TObject);
var
  i: integer;
begin
  if chk_tipopago.Checked then
  begin
    cbx_tipopago.Enabled := True
  end
  else
  begin
    cbx_tipopago.Enabled := False;
    cbx_tipopago.ItemIndex := -1;
    ftipopago := '';
    for i := 0 to GridTmp.RowCount do
    begin
      GridTmp.Rows[i].Clear;
    end;
    llenaStrGridfiltro;
  end;
end;

procedure TFrmFactProv.chk_comentClick(Sender: TObject);
var
  s: string;
begin
  if chk_coment.Checked then
  begin
    txt_coment.Enabled := True;
    txt_coment.SetFocus;
  end
  else
  begin
    txt_coment.Text := '';
    txt_coment.Enabled := False;
    fcoment := '';
  end;

end;

procedure TFrmFactProv.txt_comentChange(Sender: TObject);
begin
  fcoment := ' and f.comentario like ''%' + txt_coment.Text + '%''';
  llenaStrGridfiltro;
end;

procedure TFrmFactProv.facturaDblClick(Sender: TObject);
var
  s: string;
  i: integer;
begin
  // BY HSB
  s := 'select codigo,valor,activo from parametro where codigo=245';
  ModuloBD.qSS1.close;
  ModuloBD.qSS1.sql.Clear;
  ModuloBD.qSS1.sql.Add(s);
  ModuloBD.qSS1.open;

  if ModuloBD.qSS1.fieldbyname('valor').AsInteger = 1 then
  begin
    if factura.Cells[5, factura.Selection.Top] = 'SI' then
    begin
      Application.Title := 'Aviso';
      ShowMessage('Factura ya fue pagada');
      exit;
    end;

  end;

  Panel1.Visible := True;
  Panel1.BringToFront;
  txt_idfactura.Text := factura.Cells[0, factura.Selection.Top];
  txt_numfactura.Text := factura.Cells[1, factura.Selection.Top];
  txt_fechafactura.Text := factura.Cells[2, factura.Selection.Top];
  txt_nomproveedor.Text := factura.Cells[3, factura.Selection.Top];
  txt_montofactura.Text := factura.Cells[4, factura.Selection.Top];

  { if factura.Cells[8, factura.Selection.Top] = 'A' then
    cmb_formapago.ItemIndex := 0;
    if factura.Cells[8, factura.Selection.Top] = 'C' then
    cmb_formapago.ItemIndex := 1;
    if factura.Cells[8, factura.Selection.Top] = '' then
    cmb_formapago.ItemIndex := -1; }

  cmb_formapago.ItemIndex := cmb_formapago.Items.IndexOf
    (factura.Cells[8, factura.Selection.Top]);

  FormatSettings.shortdateformat := 'dd-mm-yyyy';

  banco.Text := factura.Cells[10, factura.Selection.Top];
  cuenta.Text := factura.Cells[12, factura.Selection.Top];
  transferencia.Text := factura.Cells[12, factura.Selection.Top];

  if factura.Cells[13, factura.Selection.Top] = '30-12-1899' then
    fecha_pago.Date := Date
  else
    fecha_pago.Date := StrToDate(factura.Cells[13, factura.Selection.Top]);

  if factura.Cells[5, factura.Selection.Top] = 'SI' then
    cmb_estado.ItemIndex := 0
  else
    cmb_estado.ItemIndex := 1;
  txt_comentario.Text := factura.Cells[9, factura.Selection.Top];
end;

procedure TFrmFactProv.b_cancelaClick(Sender: TObject);
begin
  txt_nomproveedor.Text := '';
  txt_montofactura.Text := '';
  cmb_formapago.ItemIndex := -1;
  cmb_estado.ItemIndex := -1;
  banco.Text := '';
  cuenta.Text := '';
  transferencia.Text := '';
  txt_comentario.Text := '';

  Panel1.Visible := False;
end;

procedure TFrmFactProv.GrabarClick(Sender: TObject);
var
  s, f_pago: string;
  fecha_actual: Tdate;
  pagada, total_facturapro, i: integer;
  fpago, banco_sel, cuenta_sel, transferencia_sel, estado, idproveedor,
    total_factura, id_factura, fechapago: string;
begin
  // validaciones

  fecha_actual := Date();

  if fecha_actual > fecha_pago.Date then
  begin
    ShowMessage('La Fecha de Pago debe ser igual ' + CHR(VK_RETURN) +
      'o superior a la fecha actual');
    fecha_pago.Date := Date();
    exit;
  end;

  banco_sel := banco.Text;
  cuenta_sel := cuenta.Text;
  transferencia_sel := transferencia.Text;
  fpago := cmb_formapago.Text;
  estado := IntToStr(cmb_estado.ItemIndex);
  fechapago := dateToStr(fecha_pago.Date);

  if (fpago = 'Cheque') or (fpago = 'Tarjeta Debito') or
    (fpago = 'Tarjeta Credito') then
  begin
    if (banco_sel = '') or (transferencia_sel = '') or (cuenta_sel = '') then
    begin
      ShowMessage('Debe Completar los campos solicitados ' + CHR(VK_RETURN) +
        CHR(VK_RETURN) + ' Banco' + CHR(VK_RETURN) + ' Cuenta' + CHR(VK_RETURN)
        + ' N° Documento/Transaferencia' + CHR(VK_RETURN));
      exit;
    end;
  end;

  if estado = '0' then
    pagada := 1
  else
    pagada := 0;

  if banco_sel = '' then
    banco_sel := 'S/B';
  if cuenta_sel = '' then
    cuenta_sel := 'S/N';
  if transferencia_sel = '' then
    transferencia_sel := 'S/D';

  if fpago = '' then
  begin
    ShowMessage('Debe seleccionar forma de pago');
    exit;
  end;

  if GridTmp.Cells[1, 2] = '' then
  begin
    if factura.Cells[7, factura.Selection.Top] = 'Historico' then
    begin
      s := 'Select id_proveedor,sum(imp1+imp2+total+totalflete) as total from facturahist where id_factura ='
        + txt_idfactura.Text + ' group by id_proveedor';
    end
    else
    begin
      s := 'Select id_proveedor,sum(imp1+imp2+total+totalflete) as total from factura where id_factura ='
        + txt_idfactura.Text + ' group by id_proveedor';
    end;
    // BY HSB
    ModuloBD.qSS_Query1.close;
    ModuloBD.qSS_Query1.sql.Clear;
    ModuloBD.qSS_Query1.sql.Add(s);
    ModuloBD.qSS_Query1.open;

    idproveedor := ModuloBD.qSS_Query1.fieldbyname('id_proveedor').AsString;
    total_facturapro := ModuloBD.qSS_Query1.fieldbyname('total').AsInteger;

    if (MessageDlg('¿Esta seguro de Pagar la Factura?', mtConfirmation,
      [mbYes, mbNo], 0) = mrNo) then
      exit;

    // BY HSB
    s := 'select codigo,valor,activo from parametro where codigo=245';
    ModuloBD.qSS1.close;
    ModuloBD.qSS1.sql.Clear;
    ModuloBD.qSS1.sql.Add(s);
    ModuloBD.qSS1.open;

    if ModuloBD.qSS1.fieldbyname('valor').AsInteger = 1 then
    begin

      pagada := 1;

    end;

    Bfactura.Text := '';
    llenaStrGridfiltro;

    if (factura.Cells[7, factura.Selection.Top] = 'Historico') then
    begin // facturas historicas
      s := 'update facturahist set pagado=' + IntToStr(pagada) + ', tipopago='''
        + fpago + ''',fecha_pago=''' + fechapago + ''',' + 'comentario=''' +
        txt_comentario.Text + ''',banco=''' + banco_sel + ''',numero_cuenta='''
        + cuenta_sel + ''',numero_documento=''' + transferencia_sel + '''' +
        ' where id_factura in(' + txt_idfactura.Text + ')';
      ModuloBD.qSS_Query1.sql.Clear;
      ModuloBD.qSS_Query1.sql.Add(s);
      ModuloBD.qSS_Query1.ExecSQL;
    end
    else
    begin // facturas on-line
      s := 'update factura set pagado=' + IntToStr(pagada) + ', tipopago=''' +
        fpago + ''',fecha_pago=''' + fechapago + ''',' + 'comentario=''' +
        txt_comentario.Text + ''',banco=''' + banco_sel + ''',numero_cuenta='''
        + cuenta_sel + ''',numero_documento=''' + transferencia_sel + '''' +
        ' where id_factura in(' + txt_idfactura.Text + ')';
      ModuloBD.qSS_Query1.sql.Clear;
      ModuloBD.qSS_Query1.sql.Add(s);
      ModuloBD.qSS_Query1.ExecSQL;
    end;

    ModuloBD.qSS_Query1.close;
    ModuloBD.qSS_Query1.sql.Clear;
    ModuloBD.qSS_Query1.sql.Add('Delete from paga_factura');
    // Borro tabla temporal, que permite sacar el ticket impreso
    ModuloBD.qSS_Query1.ExecSQL;

    { s := 'Insert into paga_factura (id_factura,id_proveedor,total_a_pagar,estado) '
      + 'values (' + txt_idfactura.Text + ',' + idproveedor + ',' +
      IntToStr(total_facturapro) + ',''' + factura.Cells
      [7, factura.Selection.Top] + ''')'; }

    // BY HSB
    s := 'Insert into paga_factura (id_factura,id_proveedor,total_a_pagar,estado) '
      + 'values (' + txt_idfactura.Text + ',' + idproveedor + ',' +
      IntToStr(total_facturapro) + ',''' + cmb_estado.Text + ''')';
    ModuloBD.qSS_Query1.close;
    ModuloBD.qSS_Query1.sql.Clear;
    ModuloBD.qSS_Query1.sql.Add(s);
    ModuloBD.qSS_Query1.ExecSQL;
  end
  else
  begin

    ModuloBD.qSS_Query1.close;
    ModuloBD.qSS_Query1.sql.Clear;
    ModuloBD.qSS_Query1.sql.Add('Delete from paga_factura');
    // Borro tabla temporal, que permite sacar el ticket impreso
    ModuloBD.qSS_Query1.ExecSQL;

    for i := 1 to GridTmp.RowCount do
    begin
      id_factura := GridTmp.Cells[0, i];
      idproveedor := GridTmp.Cells[1, i];
      if id_factura <> '' then
      begin

        if (GridTmp.Cells[3, i] = 'Historico') then
        begin // facturas historicas
          s := 'update facturahist set pagado=' + IntToStr(pagada) +
            ', tipopago=''' + fpago + ''',' + 'comentario=''' +
            txt_comentario.Text + ''',banco=''' + banco_sel +
            ''',numero_cuenta=''' + cuenta_sel + ''',numero_documento=''' +
            transferencia_sel + '''' + ' where id_factura in(' + GridTmp.Cells
            [0, i] + ')';
          ModuloBD.qSS_Query1.sql.Clear;
          ModuloBD.qSS_Query1.sql.Add(s);
          ModuloBD.qSS_Query1.ExecSQL;
        end
        else
        begin // facturas on-line
          s := 'update factura set pagado=' + IntToStr(pagada) + ', tipopago='''
            + fpago + ''',' + 'comentario=''' + txt_comentario.Text +
            ''',banco=''' + banco_sel + ''',numero_cuenta=''' + cuenta_sel +
            ''',numero_documento=''' + transferencia_sel + '''' +
            ' where id_factura in(' + GridTmp.Cells[0, i] + ')';
          ModuloBD.qSS_Query1.sql.Clear;
          ModuloBD.qSS_Query1.sql.Add(s);
          ModuloBD.qSS_Query1.ExecSQL;
        end;

        s := 'Insert into paga_factura (id_factura,id_proveedor,total_a_pagar,estado) '
          + 'values (' + GridTmp.Cells[0, i] + ',' + idproveedor + ',''' +
          GridTmp.Cells[2, i] + ''',''' + GridTmp.Cells[3, i] + ''')';

        ModuloBD.qSS_Query1.close;
        ModuloBD.qSS_Query1.sql.Clear;
        ModuloBD.qSS_Query1.sql.Add(s);
        ModuloBD.qSS_Query1.ExecSQL;
      end;
    end;
  end;

  txt_nomproveedor.Text := '';
  txt_montofactura.Text := '';
  cmb_formapago.ItemIndex := -1;

  Panel1.Visible := False;
  llenaStrGrid;
  Button5.Click;
  txt_nomproveedor.Text := '';
  txt_montofactura.Text := '';
  cmb_formapago.ItemIndex := -1;
  cmb_estado.ItemIndex := -1;
  banco.Text := '';
  cuenta.Text := '';
  transferencia.Text := '';
  txt_comentario.Text := '';

  for i := 0 to GridTmp.RowCount do
  begin
    GridTmp.Rows[i].Clear;
  end;

end;

procedure TFrmFactProv.PagoAdministrativo1Click(Sender: TObject);
begin
  Button2.Click;
end;

procedure TFrmFactProv.PagoFacturasClick(Sender: TObject);
var
  sql, coment, id_factura, id_facturanew, id_facturatmp, Numero_Facturas,
    id_articulo: string;
  i, Fila, j, x: integer;
  fila_grilla: TStringList;
  Cant_articulo: real;
  sumafacturas: double;
  s: string;
begin
  banco.Text := '';
  cuenta.Text := '';
  transferencia.Text := '';
  txt_comentario.Text := '';

  for i := 0 to GridTmp.RowCount do
  begin
    GridTmp.Rows[i].Clear;
  end;
  GridTmp.RowCount := 2;
  Numero_Facturas := '';
  txt_nomproveedor.Text := factura.Cells[3, factura.Selection.Top];
  For i := factura.Selection.Top to factura.Selection.Bottom do
  begin
    id_factura := factura.Cells[0, i];
    txt_idfactura.Text := factura.Cells[0, i];

    if Trim(Numero_Facturas) = '' then
      Numero_Facturas := ' ' + factura.Cells[1, i]
    else
      Numero_Facturas := Numero_Facturas + ', ' + factura.Cells[1, i];

    if factura.Cells[7, i] = 'Historico' then
      s := 'Select id_proveedor from facturahist where id_factura =' +
        id_factura
    else
      s := 'Select id_proveedor from factura where id_factura =' + id_factura;

    ModuloBD.qSS_Query1.close;
    ModuloBD.qSS_Query1.sql.Clear;
    ModuloBD.qSS_Query1.sql.Add(s);
    ModuloBD.qSS_Query1.open;
    fila_grilla := TStringList.Create;
    with fila_grilla do
    begin
      Add(id_factura);
      Add(ModuloBD.qSS_Query1.fieldbyname('id_proveedor').AsString);
      Add(factura.Rows[i].strings[4]);
      Add(factura.Rows[i].strings[7]);
      Add(factura.Rows[i].strings[5]);
    end;
    GridTmp.Rows[GridTmp.RowCount - 1] := fila_grilla;
    fila_grilla.free;
    GridTmp.RowCount := GridTmp.RowCount + 1;
  end;
  /// //////////////////////////
  /// Agrego validacion para no pagar facturas de distintos proveedores
  /// DR 2018-04-11
  sumafacturas := 0;
  id_facturatmp := GridTmp.Cells[1, 1];
  sumafacturas := sumafacturas + StrtoFloat(GridTmp.Cells[2, 1]);

  For i := 2 to GridTmp.RowCount do
  begin
    id_facturanew := GridTmp.Cells[1, i];

    if (id_facturanew <> '') and (id_facturatmp <> '') then
    begin
      sumafacturas := sumafacturas + StrtoFloat(GridTmp.Cells[2, i]);
      if id_facturatmp <> id_facturanew then
      begin
        ShowMessage('Debe seleccionar facturas del mismo proveedor');
        exit;
      end;
    end;
  end;
  txt_numfactura.Text := Numero_Facturas;
  txt_montofactura.Text := floatToStr(sumafacturas);
  Panel1.Visible := True;
  Panel1.BringToFront;
end;

procedure TFrmFactProv.Pagoporcajachica1Click(Sender: TObject);
begin
  Button3.Click;
end;

procedure TFrmFactProv.RadioButton1Click(Sender: TObject);
var
  i: integer;
begin
  llenaStrGridfiltro;
end;

procedure TFrmFactProv.RadioButton2Click(Sender: TObject);
var
  i: integer;
  sql, s: string;
  Total, subtotal, vimp1, vimp2: real;
  total_neto, total_impuesto1, total_impuesto2: real;
begin
  llenaStrGridfiltro;

end;

procedure TFrmFactProv.RadioButton3Click(Sender: TObject);
var
  sql: string;
  i: integer;
  Total, subtotal, vimp1, vimp2: real;
  total_neto, total_impuesto1, total_impuesto2: real;
begin
  llenaStrGridfiltro;
end;

procedure TFrmFactProv.Button5Click(Sender: TObject);
var
  s: string;
begin

  Application.CreateForm(TFrmRptComEgreso, FrmRptComEgreso);
  s := 'select PF.id_factura, PF.id_proveedor, PF.total_a_pagar, PF.estado, P.nombre, P.rut, P.dv, F.nfactura, F.fecha_vencimiento,'
    + 'F.banco,F.TIPOPAGO,F.numero_cuenta,F.numero_documento,F.fecha_pago, CASE WHEN F.pagado=1 THEN ''Pagada'' ELSE ''Impago'' END ,F.COMENTARIO '
    + 'from paga_factura PF, proveedor P, factura F where PF.id_factura = F.id_factura and PF.id_proveedor = P.id_proveedor UNION ALL '
    + 'select PF.id_factura, PF.id_proveedor, PF.total_a_pagar, PF.estado, P.nombre, P.rut, P.dv, FH.nfactura,FH.fecha_vencimiento,'
    + 'FH.banco,FH.TIPOPAGO,FH.numero_cuenta,FH.numero_documento,FH.fecha_pago,CASE WHEN FH.pagado=1 THEN ''Pagada'' ELSE ''Impago'' END ,FH.COMENTARIO '
    + 'from paga_factura PF, proveedor P,facturahist FH where PF.id_factura = FH.id_factura and PF.id_proveedor = P.id_proveedor '
    + 'order by id_proveedor';

  FrmRptComEgreso.qSS_Q1.close;
  FrmRptComEgreso.qSS_Q1.sql.Clear;
  FrmRptComEgreso.qSS_Q1.sql.Add(s);
  FrmRptComEgreso.qSS_Q1.open;
  FormatSettings.DateSeparator := '-';
  FormatSettings.shortdateformat := 'YYYY-MM-DD';
  FrmRptComEgreso.QRLabel2.Caption := 'Fecha: ' + dateToStr(Date);
  FrmRptComEgreso.RPT1.Preview;
  FrmRptComEgreso.Destroy;

end;

procedure TFrmFactProv.cmb_formapagoClick(Sender: TObject);
begin
  if cmb_formapago.Text = 'Caja Chica' then
    txt_comentario.Enabled := True
  else
    txt_comentario.Enabled := True;
end;

procedure TFrmFactProv.cbx_proveedorClick(Sender: TObject);
begin
  fprov := '';
  if cbx_proveedor.Text <> '' then
  begin
    fprov := ' and p.id_proveedor=' + qSS_provid_proveedor.AsString;
    llenaStrGridfiltro;
  end;
end;

procedure TFrmFactProv.cbx_pagadoClick(Sender: TObject);
begin
  if cbx_pagado.Text = 'Pagado' then
    festado := ' and f.pagado=1'
  else
    festado := ' and (f.pagado IS NULL or f.pagado=0)';

  llenaStrGridfiltro;
end;

procedure TFrmFactProv.cbx_tipopagoClick(Sender: TObject);
begin
  ftipopago := ' and f.tipopago=''' + cbx_tipopago.Text + '''';

  llenaStrGridfiltro;
end;

procedure TFrmFactProv.chk_fechavcmtoClick(Sender: TObject);
var
  i: integer;
begin
  if chk_fechavcmto.Checked then
  begin
    desde_vcmto.Enabled := True;
    hasta_vcmto.Enabled := True;
  end
  else
  begin
    desde_vcmto.Enabled := False;
    hasta_vcmto.Enabled := False;
    FechaVcmto := '';
    for i := 0 to GridTmp.RowCount do
    begin
      GridTmp.Rows[i].Clear;
    end;
    llenaStrGridfiltro;
  end;

end;

procedure TFrmFactProv.hastaCloseUp(Sender: TObject);
Var
  fecha1, fecha2: string;
  dia1, dia2: TDateTime;
begin
  FormatSettings.DateSeparator := '-';
  FormatSettings.shortdateformat := 'yyyy-mm-dd';

  fecha1 := dateToStr(desde.DateTime);
  fecha2 := dateToStr(hasta.DateTime);
  dia1 := EncodeDate(strtoint(copy(fecha1, 1, 4)), strtoint(copy(fecha1, 6, 2)),
    strtoint(copy(fecha1, 9, 2)));
  dia2 := EncodeDate(strtoint(copy(fecha2, 1, 4)), strtoint(copy(fecha2, 6, 2)),
    strtoint(copy(fecha2, 9, 2)));

  if dia2 < dia1 then
  begin
    ShowMessage('La fecha "hasta" no puede ser menor que la fecha "desde"');
    hasta.SetFocus;
    exit;
  end;

  ffecha := ' and fecha>=''' + Fechabd(desde.Date) + ''' and fecha<=''' +
    Fechabd(hasta.Date) + '''';
  FormatSettings.shortdateformat := 'YYYY-MM-DD';

  llenaStrGridfiltro;
end;

procedure TFrmFactProv.hasta_vcmtoCloseUp(Sender: TObject);
Var
  fecha1, fecha2: string;
  dia1, dia2: TDateTime;
begin
  FormatSettings.DateSeparator := '-';
  FormatSettings.shortdateformat := 'yyyy-mm-dd';

  fecha1 := dateToStr(desde.DateTime);
  fecha2 := dateToStr(hasta.DateTime);
  dia1 := EncodeDate(strtoint(copy(fecha1, 1, 4)), strtoint(copy(fecha1, 6, 2)),
    strtoint(copy(fecha1, 9, 2)));
  dia2 := EncodeDate(strtoint(copy(fecha2, 1, 4)), strtoint(copy(fecha2, 6, 2)),
    strtoint(copy(fecha2, 9, 2)));

  if dia2 < dia1 then
  begin
    ShowMessage('La fecha "hasta" no puede ser menor que la fecha "desde"');
    hasta.SetFocus;
    exit;
  end;

  FechaVcmto := ' and f.fecha_vencimiento>=''' + Fechabd(desde_vcmto.Date) +
    ''' and f.fecha_vencimiento<=''' + Fechabd(hasta_vcmto.Date) + '''';
  FormatSettings.shortdateformat := 'dd/mm/yyyy';

  llenaStrGridfiltro;
end;

end.
