unit UfrmComparaOCvsFact;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, dateutils, strutils, math, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,
  Vcl.Buttons,
  Vcl.ComCtrls, Data.DB, Data.Win.ADODB, Vcl.ExtCtrls, Vcl.DBCtrls, cxGraphics,
  dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmComparaOCvsFact = class(TForm)
    btnconsulta: TcxButton;
    Label2: TLabel;
    fdesde: TDateTimePicker;
    Label12: TLabel;
    fhasta: TDateTimePicker;
    qSS_OC: TADOQuery;
    qSS_DifCab: TADOQuery;
    qSS_DifDet: TADOQuery;
    qSS_execute: TADOQuery;
    qss_detalleOrden: TADOQuery;
    qSS_DetalleFactu: TADOQuery;
    qSS_DetalleGuia: TADOQuery;
    RadioGroup1: TRadioGroup;
    txtfactudesde: TLabel;
    txtfactuhasta: TLabel;
    factudesde: TEdit;
    factuhasta: TEdit;
    txtnroguiadesde: TLabel;
    guiadesde: TEdit;
    txtnroguiahasta: TLabel;
    guiahasta: TEdit;
    chktodas: TCheckBox;
    Qprov: TADOQuery;
    Qprovid_proveedor: TAutoIncField;
    Qprovnombre: TWideStringField;
    DSProv: TDataSource;
    GroupBox1: TGroupBox;
    chkprov: TCheckBox;
    cbx_Prov: TDBLookupComboBox;
    GroupBox2: TGroupBox;
    edfolio: TEdit;
    chkFolio: TCheckBox;
    procedure btnconsultaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure RadioGroup1Click(Sender: TObject);
    procedure chkprovClick(Sender: TObject);
    procedure chkFolioClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function LastId: integer;

  end;

var
  FrmComparaOCvsFact: TFrmComparaOCvsFact;

implementation

{$R *.dfm}

uses DmBD, DecGral, Shared, UfrmRepComparaOC, UfrmRepComparaOC2;

procedure TFrmComparaOCvsFact.btnconsultaClick(Sender: TObject);
var
  sfiltro, s, s2, s3: string;
  eltotal, ladifcant: real;
  nfolio, idfactu, idguia, iddid, cantdife: integer;
  haydiferencia: boolean;
begin
  cantdife := 0;
  qSS_OC.Close;
  s := 'SELECT dbo.orden.ID_ORDEN,dbo.orden.NORDEN,dbo.proveedor.NOMBRE AS ELPROVEEDOR, '
    + ' dbo.orden.FECHA_CREACION AS FECHAORDEN,' +
    ' dbo.orden.TOTAL_ORDEN AS TOTALORDEN,' + ' dbo.orden.GUIA, ' +
    ' dbo.orden.FACTURA,' + ' dbo.guia.NGUIA,' + ' dbo.guia.FECHA AS FECHAGUIA,'
    + ' dbo.factura.NFACTURA,' + ' dbo.factura.FECHA AS FECHAFACTU,' +
    ' dbo.factura.TOTAL AS TOTALFACTU,' + ' dbo.guia.ID_GUIA,      ' +
    ' dbo.factura.ID_FACTURA ' + ' FROM  dbo.orden   ' +
    '  LEFT OUTER JOIN dbo.proveedor ON (dbo.orden.ID_PROVEEDOR = dbo.proveedor.id_proveedor) '
    + '  LEFT OUTER JOIN dbo.guia ON (dbo.proveedor.id_proveedor = dbo.guia.ID_PROVEEDOR) '
    + '  AND (dbo.orden.ID_ORDEN = dbo.guia.ID_ORDEN)    ' +
    '  LEFT OUTER JOIN dbo.factura ON (dbo.proveedor.id_proveedor = dbo.factura.ID_PROVEEDOR) '
    + '  AND (dbo.orden.ID_ORDEN = dbo.factura.ID_ORDEN) ' +
    ' WHERE dbo.orden.FECHA_CREACION>=' + QuotedStr(Fechabd(fdesde.Date)) +
    ' AND dbo.orden.FECHA_CREACION<=' + QuotedStr(Fechabd(fhasta.Date)) +
    ' AND ( dbo.orden.FACTURA IS NOT NULL or dbo.orden.GUIA IS NOT NULL)';
  qSS_OC.SQL.Text := s;
  qSS_OC.Open;
  if qSS_OC.RecordCount > 0 then
  begin
    qSS_OC.first;

    while not qSS_OC.eof do
    begin

      s3 := 'select * from detalle_orden where id_orden=' +
        qSS_OC.FieldByName('ID_ORDEN').AsString;
      qss_detalleOrden.Close;
      qss_detalleOrden.SQL.Text := s3;
      qss_detalleOrden.Open;

      if qSS_OC.FieldByName('FACTURA').AsString = 'S' then
      begin
        s2 := 'select ID_FACTURA,ID_GUIA,FECHA from did where (ID_FACTURA=' +
          qSS_OC.FieldByName('ID_FACTURA').AsString + ') and FECHA=' +
          QuotedStr(Fechabd(qSS_OC.FieldByName('FECHAFACTU').AsDateTime));

        eltotal := qSS_OC.FieldByName('TOTALFACTU').AsFloat;
        idfactu := qSS_OC.FieldByName('ID_FACTURA').AsInteger;
        idguia := 0;

        s3 := 'select * from detalle_factura where id_factura=' +
          qSS_OC.FieldByName('ID_FACTURA').AsString;
        qSS_DetalleFactu.Close;
        qSS_DetalleFactu.SQL.Text := s3;
        qSS_DetalleFactu.Open;

      end
      else
      begin
        s2 := 'select ID_FACTURA,ID_GUIA,FECHA from did where (ID_GUIA=' +
          qSS_OC.FieldByName('ID_GUIA').AsString + ') and FECHA=' +
          QuotedStr(Fechabd(qSS_OC.FieldByName('FECHAGUIA').AsDateTime));

        eltotal := 0;
        idguia := qSS_OC.FieldByName('ID_GUIA').AsInteger;
        idfactu := 0;

        s3 := 'select * from detalle_guia where id_guia=' +
          qSS_OC.FieldByName('ID_GUIA').AsString;
        qSS_DetalleGuia.Close;
        qSS_DetalleGuia.SQL.Text := s3;
        qSS_DetalleGuia.Open;

      end;
      qSS_execute.Close;
      qSS_execute.SQL.Text := s2;
      qSS_execute.Open;

      haydiferencia := False;

      // BY HSB si hay diferencia en las cantidades agrego en DID y DETALLE_DID
      if qSS_OC.FieldByName('FACTURA').AsString = 'S' then
      begin
        // BY HSB FACTURA
        qss_detalleOrden.first;
        while not qss_detalleOrden.eof do
        begin
          if qSS_DetalleFactu.Locate('ID_ARTICULO;ID_FACTURA',
            VarArrayOf([qss_detalleOrden.FieldByName('ID_ARTICULO').AsString,
            qSS_OC.FieldByName('ID_FACTURA').AsInteger]), []) then
          begin
            if (qss_detalleOrden.FieldByName('CANTIDAD').AsFloat <>
              qSS_DetalleFactu.FieldByName('CANTIDAD').AsFloat) or
              (qss_detalleOrden.FieldByName('PRECIO').AsFloat <>
              qSS_DetalleFactu.FieldByName('PRECIO').AsFloat) then
            begin
              haydiferencia := True;
              break;
            end;
          end;
          qss_detalleOrden.next;
        end;

      end
      else
      begin
        // BY HSB GUIA
        qss_detalleOrden.first;
        while not qss_detalleOrden.eof do
        begin
          if qSS_DetalleGuia.Locate('ID_ARTICULO;ID_GUIA',
            VarArrayOf([qss_detalleOrden.FieldByName('ID_ARTICULO').AsString,
            qSS_OC.FieldByName('ID_GUIA').AsInteger]), []) then
          begin
            if (qss_detalleOrden.FieldByName('CANTIDAD').AsFloat <>
              qSS_DetalleGuia.FieldByName('CANTIDAD2').AsFloat) or
              (qss_detalleOrden.FieldByName('PRECIO').AsFloat <>
              qSS_DetalleGuia.FieldByName('PRECIO2').AsFloat) then
            begin
              haydiferencia := True;
              break;
            end;
          end;
          qss_detalleOrden.next;
        end;

      end;

      // BY HSB lleno tabla DID
      if qSS_execute.RecordCount > 0 then
      begin
        // BY HSB si existe borro la orden para volver a insertarla
        s2 := 'select id_did from did where id_orden=' +
          qSS_OC.FieldByName('ID_ORDEN').AsString;
        qSS_execute.Close;
        qSS_execute.SQL.Text := s2;
        qSS_execute.Open;

        iddid := qSS_execute.FieldByName('id_did').AsInteger;
        s2 := 'delete from detalle_did where id_did=' + IntToStr(iddid);
        qSS_execute.Close;
        qSS_execute.SQL.Text := s2;
        qSS_execute.ExecSQL;

        s2 := 'delete from did where id_did=' + IntToStr(iddid);
        qSS_execute.Close;
        qSS_execute.SQL.Text := s2;
        qSS_execute.ExecSQL;

      end;

      if (haydiferencia) then
        inc(cantdife);

      if (haydiferencia) or (chktodas.Checked) then
      begin

        if qSS_OC.FieldByName('FACTURA').AsString = 'S' then
        begin
          nfolio :=idfactu //strtoint(obtenernrofolio(1, idfactu));

        end
        else
        begin
          nfolio := idguia;//strtoint(obtenernrofolio(4, idguia));
        end;

        s2 := 'INSERT INTO DID (ID_ORDEN,ID_FACTURA,FOLIO,PROVEEDOR,ID_GUIA,FECHA,FECHA_FACTURA,FECHA_GUIA, TOTAL) VALUES ('
          + qSS_OC.FieldByName('ID_ORDEN').AsString + ',' + IntToStr(idfactu) +
          ',' + IntToStr(nfolio) + ',' +
          QuotedStr(qSS_OC.FieldByName('ELPROVEEDOR').AsString) + ',' +
          IntToStr(idguia) + ',' +
          QuotedStr(Fechabd(qSS_OC.FieldByName('FECHAORDEN').AsDateTime)) + ','
          + QuotedStr(Fechabd(qSS_OC.FieldByName('FECHAFACTU').AsDateTime)) +
          ',' + QuotedStr(Fechabd(qSS_OC.FieldByName('FECHAGUIA').AsDateTime)) +
          ',' + Format('%12.2f', [eltotal]) + ')';

        qSS_DifCab.Close;
        qSS_DifCab.SQL.Text := s2;
        qSS_DifCab.ExecSQL;


        // BY HSB comparo los detalles de orden con factura/guia
        // si hay diferencia grabo en la tabla detalle_did
        if qSS_OC.FieldByName('FACTURA').AsString = 'S' then
        begin

          qss_detalleOrden.first;
          while not qss_detalleOrden.eof do
          begin

            if qSS_DetalleFactu.Locate('ID_ARTICULO;ID_FACTURA',
              VarArrayOf([qss_detalleOrden.FieldByName('ID_ARTICULO').AsString,
              qSS_OC.FieldByName('ID_FACTURA').AsInteger]), []) then
            begin

              if (qss_detalleOrden.FieldByName('CANTIDAD').AsFloat <>
                qSS_DetalleFactu.FieldByName('CANTIDAD').AsFloat) or
                (qss_detalleOrden.FieldByName('PRECIO').AsFloat <>
                qSS_DetalleFactu.FieldByName('PRECIO').AsFloat) or
                (chktodas.Checked) then
              begin

                // si en la factura no existe el articulo de la orden de compar no se agrega

                s2 := 'INSERT INTO detalle_did (ID_DID,ID_ARTICULO,PRECIO_OC,PRECIO_FACTURA,PRECIO_GUIA, CANT_OC,CANT_FACTURA,CANT_GUIA,PRECIOUNIT) VALUES ('
                  + IntToStr(LastId) + ',' + qss_detalleOrden.FieldByName
                  ('ID_ARTICULO').AsString + ',' +
                  floattostr(qss_detalleOrden.FieldByName('PRECIO').AsFloat) +
                  ',' + floattostr(qSS_DetalleFactu.FieldByName('PRECIO')
                  .AsFloat) + ',0,' +
                  floattostr(qss_detalleOrden.FieldByName('CANTIDAD').AsFloat) +
                  ',' + floattostr(qSS_DetalleFactu.FieldByName('CANTIDAD')
                  .AsFloat) + ',0,' + Format('%12.2f',
                  [qss_detalleOrden.FieldByName('PRECIO').AsFloat]) + ')';

                qSS_DifCab.Close;
                qSS_DifCab.SQL.Text := s2;
                qSS_DifCab.ExecSQL;

              end;

            end;

            qss_detalleOrden.next;
          end;

        end
        else
        begin

          qss_detalleOrden.first;
          while not qss_detalleOrden.eof do
          begin
            if qSS_DetalleGuia.Locate('ID_ARTICULO;ID_GUIA',
              VarArrayOf([qss_detalleOrden.FieldByName('ID_ARTICULO').AsString,
              qSS_OC.FieldByName('ID_GUIA').AsInteger]), []) then
            begin
              if (qss_detalleOrden.FieldByName('CANTIDAD').AsFloat <>
                qSS_DetalleGuia.FieldByName('CANTIDAD2').AsFloat) or
                (qss_detalleOrden.FieldByName('PRECIO').AsFloat <>
                qSS_DetalleGuia.FieldByName('PRECIO2').AsFloat) or
                (chktodas.Checked) then
              begin
                // si en la guia no existe el articulo de la orden de compar no se agrega

                s2 := 'INSERT INTO detalle_did (ID_DID,ID_ARTICULO,PRECIO_OC,PRECIO_FACTURA,PRECIO_GUIA, CANT_OC,CANT_FACTURA,CANT_GUIA,PRECIOUNIT) VALUES ('
                  + IntToStr(LastId) + ',' + qss_detalleOrden.FieldByName
                  ('ID_ARTICULO').AsString + ',' +
                  floattostr(qss_detalleOrden.FieldByName('PRECIO').AsFloat) +
                  ',0,' + floattostr(qSS_DetalleGuia.FieldByName('PRECIO2')
                  .AsFloat) + ',' +
                  floattostr(qss_detalleOrden.FieldByName('CANTIDAD').AsFloat) +
                  ',0,' + floattostr(qSS_DetalleGuia.FieldByName('CANTIDAD2')
                  .AsFloat) + ',' + Format('%12.2f',
                  [qss_detalleOrden.FieldByName('PRECIO').AsFloat]) + ')';

                qSS_DifCab.Close;
                qSS_DifCab.SQL.Text := s2;
                qSS_DifCab.ExecSQL;

              end;
            end;

            qss_detalleOrden.next;
          end;

        end;
        haydiferencia := False;
      end;

      qSS_OC.next;

    end;

  end;

  if cantdife = 0 then
  begin
    ShowMessage('No Existen Diferencias!!!');
    exit;
  end;

  sfiltro := ' ';
  if chkprov.Checked then
  begin
    sfiltro := ' AND dbo.did.PROVEEDOR=' + QuotedStr(trim(cbx_Prov.Text));
  end;

  if chkFolio.Checked then
  begin
    sfiltro := ' AND dbo.did.FOLIO=' + edfolio.Text;
  end;

  case RadioGroup1.ItemIndex of
    0:
      begin
        Application.CreateForm(TfrmRepComparaOC, frmRepComparaOC);

        s := 'SELECT  dbo.did.ID_DID,  dbo.did.ID_FACTURA, dbo.did.ID_GUIA, ' +
          ' dbo.did.FECHA,  dbo.did.TOTAL,  dbo.did.ID_ORDEN, dbo.did.FECHA_FACTURA,'
          + ' dbo.did.FECHA_GUIA,  dbo.detalle_did.PRECIO_OC,dbo.detalle_did.PRECIO_FACTURA,'
          + ' dbo.detalle_did.PRECIO_GUIA, dbo.detalle_did.ID_ARTICULO,  dbo.detalle_did.CANT_OC,'
          + ' dbo.detalle_did.PRECIOUNIT, dbo.detalle_did.PRECIO_OC,dbo.detalle_did.PRECIO_GUIA, dbo.detalle_did.CANT_FACTURA,   dbo.detalle_did.CANT_GUIA,'
          + ' dbo.detalle_did.PRECIO_FACTURA,dbo.did.PROVEEDOR,dbo.did.FOLIO,  dbo.factura.NFACTURA, dbo.Articulo.NOMBRE, dbo.orden.NORDEN,   dbo.guia.NGUIA '
          + ' FROM   dbo.did ' +
          '  LEFT OUTER JOIN dbo.detalle_did ON (dbo.did.ID_DID = dbo.detalle_did.ID_DID)'
          + '  LEFT OUTER JOIN dbo.factura ON (dbo.did.ID_FACTURA = dbo.factura.ID_FACTURA)'
          + '  LEFT OUTER JOIN dbo.orden ON (dbo.did.ID_ORDEN = dbo.orden.ID_ORDEN)'
          + '  LEFT OUTER JOIN dbo.guia ON (dbo.did.ID_GUIA = dbo.guia.ID_GUIA)'
          + ' LEFT OUTER JOIN dbo.Articulo ON (dbo.detalle_did.ID_ARTICULO = dbo.Articulo.ID_ARTICULO)'
          + ' WHERE dbo.did.FECHA>=' + QuotedStr(Fechabd(fdesde.Date)) +
          ' AND dbo.did.FECHA<=' + QuotedStr(Fechabd(fhasta.Date)) +
          ' AND dbo.factura.NFACTURA>=' + trim(factudesde.Text) +
          ' AND dbo.factura.NFACTURA<=' + trim(factuhasta.Text) + sfiltro;

        frmRepComparaOC.Close;
        frmRepComparaOC.qSS_Query1.SQL.Clear;
        frmRepComparaOC.qSS_Query1.SQL.Add(s);
        frmRepComparaOC.qSS_Query1.Open;

        if frmRepComparaOC.qSS_Query1.RecordCount = 0 then
        begin
          ShowMessage('No Existen datos!.');
          frmRepComparaOC.destroy;
          exit;
        end;

        if not frmRepComparaOC.Table1.Active then
          frmRepComparaOC.Table1.Active := True;

        frmRepComparaOC.QRLabelFecha.Caption :=
          FormatDateTime('dd-mm-yyyy', Date);
        frmRepComparaOC.QRLabelhora.Caption := FormatDateTime('hh:nn:ss', time);
        frmRepComparaOC.ReporteConsumo.preview;
        frmRepComparaOC.destroy;

      end;
    1:
      begin
        Application.CreateForm(TfrmRepComparaOC2, frmRepComparaOC2);
        s := 'SELECT  dbo.did.ID_DID,  dbo.did.ID_FACTURA, dbo.did.ID_GUIA, ' +
          ' dbo.did.FECHA,  dbo.did.TOTAL,  dbo.did.ID_ORDEN, dbo.did.FECHA_FACTURA,'
          + ' dbo.did.FECHA_GUIA,   dbo.detalle_did.ID_ARTICULO,  dbo.detalle_did.PRECIO_OC,'
          + ' dbo.detalle_did.PRECIO_FACTURA,dbo.detalle_did.PRECIO_GUIA,  dbo.detalle_did.CANT_OC,'
          + ' dbo.detalle_did.PRECIOUNIT, dbo.detalle_did.PRECIO_OC,dbo.detalle_did.PRECIO_GUIA, dbo.detalle_did.CANT_FACTURA,   dbo.detalle_did.CANT_GUIA,'
          + ' dbo.detalle_did.PRECIO_FACTURA,dbo.did.PROVEEDOR,dbo.did.FOLIO,  dbo.factura.NFACTURA,dbo.Articulo.NOMBRE,  dbo.orden.NORDEN,   dbo.guia.NGUIA '
          + ' FROM   dbo.did ' +
          '  LEFT OUTER JOIN dbo.detalle_did ON (dbo.did.ID_DID = dbo.detalle_did.ID_DID)'
          + '  LEFT OUTER JOIN dbo.factura ON (dbo.did.ID_FACTURA = dbo.factura.ID_FACTURA)'
          + '  LEFT OUTER JOIN dbo.orden ON (dbo.did.ID_ORDEN = dbo.orden.ID_ORDEN)'
          + '  LEFT OUTER JOIN dbo.guia ON (dbo.did.ID_GUIA = dbo.guia.ID_GUIA)'
          + ' LEFT OUTER JOIN dbo.Articulo ON (dbo.detalle_did.ID_ARTICULO = dbo.Articulo.ID_ARTICULO)'
          + ' WHERE dbo.did.FECHA>=' + QuotedStr(Fechabd(fdesde.Date)) +
          ' AND dbo.did.FECHA<=' + QuotedStr(Fechabd(fhasta.Date)) +
          ' AND dbo.guia.NGUIA>=' + trim(guiadesde.Text) +
          ' AND dbo.guia.NGUIA<=' + trim(guiahasta.Text) + sfiltro;
        frmRepComparaOC2.Close;
        frmRepComparaOC2.qSS_Query1.SQL.Clear;
        frmRepComparaOC2.qSS_Query1.SQL.Add(s);
        frmRepComparaOC2.qSS_Query1.Open;
        if frmRepComparaOC2.qSS_Query1.RecordCount = 0 then
        begin
          ShowMessage('No Existen datos!.');
          frmRepComparaOC2.destroy;
          exit;
        end;
        if not frmRepComparaOC2.Table1.Active then
          frmRepComparaOC2.Table1.Active := True;

        frmRepComparaOC2.QRLabelFecha.Caption :=
          FormatDateTime('dd-mm-yyyy', Date);
        frmRepComparaOC2.QRLabelhora.Caption :=
          FormatDateTime('hh:nn:ss', time);
        frmRepComparaOC2.ReporteConsumo.preview;
        frmRepComparaOC2.destroy;
      end;
  end;

end;

procedure TFrmComparaOCvsFact.chkFolioClick(Sender: TObject);
begin
  GroupBox1.Enabled := True;
  GroupBox2.Enabled := True;
  cbx_Prov.Enabled := False;
  edfolio.Enabled := False;


  if chkFolio.Checked then
  begin
    edfolio.Enabled := true;
    GroupBox1.Enabled := False;
    edfolio.SetFocus;
  end;

end;

procedure TFrmComparaOCvsFact.chkprovClick(Sender: TObject);
begin
  GroupBox1.Enabled := True;
  GroupBox2.Enabled := True;
  cbx_Prov.Enabled := False;
  edfolio.Enabled := False;
  if chkprov.Checked then
  begin
    cbx_Prov.Enabled := True;
    GroupBox2.Enabled := False;
    cbx_Prov.SetFocus;
  end;

end;

procedure TFrmComparaOCvsFact.FormShow(Sender: TObject);
begin
  fdesde.Date := Date;
  fhasta.Date := Date;
  RadioGroup1.ItemIndex := 0;
  txtfactudesde.Visible := True;
  factudesde.Visible := True;
  txtfactuhasta.Visible := True;
  factuhasta.Visible := True;
  factudesde.Text := '00000000000';
  factuhasta.Text := '99999999999';
  guiadesde.Text := '00000000000';
  guiahasta.Text := '99999999999';
  cbx_Prov.Enabled := False;
  edfolio.Enabled := False;
  Qprov.Close;
  Qprov.Open;

end;

function TFrmComparaOCvsFact.LastId: integer;
begin
  result := 0;
  ModuloBD.qSS1.Close;
  ModuloBD.qSS1.SQL.Text := 'select IDENT_CURRENT(' + QuotedStr('did') +
    ') as lastid';
  ModuloBD.qSS1.Open;
  result := ModuloBD.qSS1.FieldByName('lastid').AsInteger;

end;

procedure TFrmComparaOCvsFact.RadioGroup1Click(Sender: TObject);
begin
  case RadioGroup1.ItemIndex of
    0:
      begin
        txtfactudesde.Visible := True;
        factudesde.Visible := True;
        txtfactuhasta.Visible := True;
        factuhasta.Visible := True;

        txtnroguiadesde.Visible := False;
        guiadesde.Visible := False;
        txtnroguiahasta.Visible := False;
        guiahasta.Visible := False;

      end;
    1:
      begin
        txtnroguiadesde.Visible := True;
        guiadesde.Visible := True;
        txtnroguiahasta.Visible := True;
        guiahasta.Visible := True;

        txtfactudesde.Visible := False;
        factudesde.Visible := False;
        txtfactuhasta.Visible := False;
        factuhasta.Visible := False;

      end;
  end;
end;

end.
