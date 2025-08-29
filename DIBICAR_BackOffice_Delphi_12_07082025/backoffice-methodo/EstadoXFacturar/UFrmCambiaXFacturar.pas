unit UFrmCambiaXFacturar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.Grids,
  Vcl.DBGrids, Data.DB, Data.Win.ADODB, Vcl.DBCtrls, Vcl.ComCtrls, Vcl.ExtCtrls,
  AdvObj, BaseGrid, AdvGrid, AdvUtil, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmCambiaXFacturar = class(TForm)
    Panel1: TPanel;
    GroupBox1: TGroupBox;
    Label3: TLabel;
    Label1: TLabel;
    fdesde: TDateTimePicker;
    fhasta: TDateTimePicker;
    btnconsulta: TcxButton;
    GroupBox3: TGroupBox;
    chk_externo: TCheckBox;
    cbx_cliexterno: TDBLookupComboBox;
    Btnimprime: TcxButton;
    QryClientes: TADOQuery;
    QryClientesnombre: TWideStringField;
    QryClientesid_cliente: TAutoIncField;
    DataSource2: TDataSource;
    Panelasociar: TPanel;
    btnaceptar: TcxButton;
    btncancelar: TcxButton;
    GroupBox2: TGroupBox;
    Label4: TLabel;
    Label5: TLabel;
    Txt_NumFactura: TEdit;
    fechafactu: TDateTimePicker;
    btnpagar: TcxButton;
    Button1: TcxButton;
    Button2: TcxButton;
    qGrillaXFact: TADOQuery;
    DataSource1: TDataSource;
    rdb_pagado: TRadioButton;
    rdb_nopagado: TRadioButton;
    rdb_todo: TRadioButton;
    Txt_NumOriginal: TEdit;
    GrillaPorFact: TAdvStringGrid;
    procedure Button2Click(Sender: TObject);
    procedure chk_externoClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnconsultaClick(Sender: TObject);
    procedure LlenaGrilla(id_cliente:string;criterio:integer);
    procedure Button1Click(Sender: TObject);
    procedure btnpagarClick(Sender: TObject);
    procedure btncancelarClick(Sender: TObject);
    procedure btnaceptarClick(Sender: TObject);
    procedure BtnimprimeClick(Sender: TObject);
    procedure GrillaPorFactDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;



var
  FrmCambiaXFacturar: TFrmCambiaXFacturar;

implementation

{$R *.dfm}

uses DmBD, DecGral, Shared, UFrmRptXFacturar, Main;

procedure TFrmCambiaXFacturar.LlenaGrilla(id_cliente:string;criterio:integer);
var
  s:string;
  FiltroFecha:string;
  IdTipoPago:string;
  FiltroCliente,FiltroCriterio:string;
  Fila:TStringList;
  MaxFila:integer;
  i:integer;
begin
  FormatSettings.DateSeparator:='-';
  FormatSettings.ShortDateFormat:='yyyy-mm-dd';

  for i:=1 to GrillaPorFact.RowCount-1 do
    GrillaPorFact.Rows[i].Clear;

  GrillaPorFact.RowCount:=2;

  FiltroFecha:=' and cc.fecha>='''+DateToStr(fdesde.DateTime)+''' and cc.FECHA<='''+DateToStr(fhasta.DateTime)+''' ';

  s:='select id_tipopago from tipo_pago where upper(nombre)=''POR FACTURAR'' ';
  ModuloBD.qSS1.Close;
  ModuloBD.qSS1.SQL.Clear;
  ModuloBD.qSS1.SQL.Add(s);
  ModuloBD.qSS1.Open;
  IdTipoPago:=ModuloBD.qSS1.FieldByName('id_tipopago').AsString;

  FiltroCliente:='';
  if id_cliente <> '' then
    FiltroCliente:=' and cc.id_cliente='+id_cliente;

  FiltroCriterio:='';
  if criterio = 0 then
     FiltroCriterio:=' and (cc.FACTURADO=0 or cc.FACTURADO=1) '
  else
     if criterio = 1 then
        FiltroCriterio:=' and cc.FACTURADO=1 '
     else
        FiltroCriterio:=' and cc.FACTURADO=0 ';

  //s:='select cc.id_credito, cc.id_cliente, convert(varchar,cc.FECHA,105) as fecha, cc.id_mesa, cc.monto, c.NOMBRE, m.NUMERO_FOLIO, '
  s:='select cc.id_credito, cc.id_cliente, convert(varchar,cc.FECHA,105) as fecha, cc.id_mesa, cc.monto, c.NOMBRE, m.NUMERO_FOLIO, '
       +'IIF(cc.FACTURADO=1, ''SI'',''NO'') AS facturado, m.RUT_PATROCINADO, fu.NOMBRE as [NombrePatrocinado], '
       +'convert(varchar,cc.fecha_facturacion,105) as fecha_facturacion, cc.numero '
       +'from credito_cliente cc inner join clientes c on cc.ID_CLIENTE=c.id_cliente '
       +'inner join fpago_mesa f on cc.ID_MESA=f.ID_MESA '
       +'inner join mesa m on cc.ID_MESA=m.ID_MESA '
       +'left join funcionario fu on m.RUT_PATROCINADO=fu.RUT '
       +'where f.ID_TIPOPAGO='+IdTipoPago
       +FiltroCriterio
       +FiltroFecha
       +FiltroCliente
       +' UNION '
       +'select cc.id_credito, cc.id_cliente, convert(varchar,cc.FECHA,105) as fecha, cc.id_mesa, cc.monto, c.NOMBRE, m.NUMERO_FOLIO, '
       +'IIF(cc.FACTURADO=1, ''SI'',''NO'') AS facturado, m.RUT_PATROCINADO, fu.NOMBRE as [NombrePatrocinado], '
       +'convert(varchar,cc.fecha_facturacion,105) as fecha_facturacion, cc.numero '
       +'from credito_cliente cc inner join clientes c on cc.ID_CLIENTE=c.id_cliente '
       +'inner join fpago_mesahist f on cc.ID_MESA=f.ID_MESA '
       +'inner join mesahist m on cc.ID_MESA=m.ID_MESA '
       +'left join funcionario fu on m.RUT_PATROCINADO=fu.RUT '
       +'where f.ID_TIPOPAGO='+IdTipoPago
       +FiltroCriterio
       +FiltroFecha
       +FiltroCliente
       +' ORDER by fecha';
  qGrillaXFact.Close;
  qGrillaXFact.SQL.Clear;
  qGrillaXFact.SQL.Add(s);
  qGrillaXFact.Open;
  MaxFila:=1;
  While Not(qGrillaXFact.Eof) do begin
     Fila:=TStringList.Create;
     with Fila do begin
        Add(qGrillaXFact.FieldByName('id_credito').AsString);
        Add(qGrillaXFact.FieldByName('id_cliente').AsString);
        Add(qGrillaXFact.FieldByName('fecha').AsString);
        Add(qGrillaXFact.FieldByName('id_mesa').AsString);
        Add(qGrillaXFact.FieldByName('monto').AsString);
        Add(qGrillaXFact.FieldByName('nombre').AsString);
        Add(qGrillaXFact.FieldByName('numero_folio').AsString);
        Add(qGrillaXFact.FieldByName('facturado').AsString);
        Add(qGrillaXFact.FieldByName('fecha_facturacion').AsString);
        Add(qGrillaXFact.FieldByName('numero').AsString);
        Add(qGrillaXFact.FieldByName('rut_patrocinado').AsString);
        Add(qGrillaXFact.FieldByName('nombrepatrocinado').AsString);
     end;
     GrillaPorFact.Rows[MaxFila]:=Fila;
     GrillaPorFact.RowCount:=GrillaPorFact.RowCount+1;

     Fila.Free;
     MaxFila:=MaxFila+1;

     qGrillaXFact.Next;
  end;
end;



procedure TFrmCambiaXFacturar.btnaceptarClick(Sender: TObject);
var
  s:string;
begin
  FormatSettings.DateSeparator:='-';
  FormatSettings.ShortDateFormat:='yyyy-mm-dd';

  if Txt_NumFactura.Text = '' then begin
     ShowMessage('Debe ingresar el número de factura');
     Exit;
  end;

  if Txt_NumOriginal.Text <> '' then begin
    if Trim(Txt_NumFactura.Text) <> Trim(Txt_NUmOriginal.Text) then
      if MessageDlg('¿Esta seguro de cambiar el número de factura?',
         mtConfirmation, [mbYes, mbNo], 0) = mrNO then
         Exit;
  end;

  s:='update credito_cliente set facturado=1, pagado=1, numero='+Txt_NumFactura.Text
       +', fecha_facturacion='''+DateToStr(fechafactu.DateTime)+''' '
       +'where id_credito='+GrillaPorFact.Rows[GrillaPorFact.Row].Strings[0];
  ModuloBD.qSS2.Close;
  ModuloBD.qSS2.SQL.Clear;
  ModuloBD.qSS2.SQL.Add(s);
  ModuloBD.qSS2.ExecSQL;

  chk_externo.Checked:=False;
  cbx_cliexterno.Enabled:=False;

  PanelAsociar.Visible:=False;
  PanelAsociar.SendToBack;

  LlenaGrilla('',0);
end;

procedure TFrmCambiaXFacturar.btncancelarClick(Sender: TObject);
begin
    PanelAsociar.Visible:=False;
    PanelAsociar.SendToBack;
end;

procedure TFrmCambiaXFacturar.btnconsultaClick(Sender: TObject);
begin
   LlenaGrilla('',0);
end;


procedure TFrmCambiaXFacturar.BtnimprimeClick(Sender: TObject);
var
  s:string;
  FiltroFecha,IdTipoPago:string;
  FiltroIdCredito:string;
  i,j:integer;
  DataSet:TDataSet;
  FiltroCliente,FiltroCriterio:string;
begin
   Application.CreateForm(TFrmRptXFacturar, FrmRptXFacturar);
   FrmRptXFacturar.QRLabel14.Caption:='Operador: '+mainform.login;

   {
   if DBGrid1.SelectedRows.Count>0 then begin
     DataSet:=DBGrid1.DataSource.DataSet;
     DataSet.DisableControls;
     for i:=0 to DBGrid1.SelectedRows.Count-1 do begin
        DataSet.GotoBookmark(Pointer(DBGrid1.SelectedRows.Items[i]));
        for j:=0 to DataSet.FieldCount-1 do
           IdCredito:=StrToInt(DataSet.Fields[j].AsString);
     end;
   end;

   IdCredito:=qGrillaXFactId_Credito.AsInteger;
   ShowMessage(IntToStr(IdCredito));
   }
   FiltroIdCredito:='';
   {
   if GrillaPorFact.Rows[GrillaPorFact.Row].Strings[0] <> '' then
     FiltroIdCredito:=' and cc.ID_CREDITO='+GrillaPorFact.Rows[GrillaPorFact.Row].Strings[0];
   }
   s:='select id_tipopago from tipo_pago where upper(nombre)=''POR FACTURAR'' ';
   ModuloBD.qSS1.Close;
   ModuloBD.qSS1.SQL.Clear;
   ModuloBD.qSS1.SQL.Add(s);
   ModuloBD.qSS1.Open;
   IdTipoPago:=ModuloBD.qSS1.FieldByName('id_tipopago').AsString;

   FiltroFecha:=' and cc.fecha>='''+DateToStr(fdesde.DateTime)+''' and cc.FECHA<='''+DateToStr(fhasta.DateTime)+''' ';

   if chk_externo.Checked then begin
      if cbx_cliexterno.Text = '' then begin
          ShowMessage('Debe seleccionar un cliente, si es que activa el filtro de busqueda');
          Exit;
      end;

      Button1.Click;

      FiltroCliente:=' and cc.id_cliente='+IntToStr(cbx_cliexterno.KeyValue);

      FiltroCriterio:='';
      if rdb_todo.Checked then
         FiltroCriterio:=' and (cc.FACTURADO=0 or cc.FACTURADO=1) '
      else
         if rdb_pagado.Checked then
            FiltroCriterio:=' and cc.FACTURADO=1 '
         else
            FiltroCriterio:=' and cc.FACTURADO=0 ';

      s:='select cc.id_cliente, cc.fecha, cc.id_mesa, cc.monto, c.NOMBRE, m.NUMERO_FOLIO, cc.numero, '
           +'IIF(cc.FACTURADO=1, ''SI'',''NO'') AS facturado '
           +'from credito_cliente cc inner join clientes c on cc.ID_CLIENTE=c.id_cliente '
           +'inner join fpago_mesa f on cc.ID_MESA=f.ID_MESA '
           +'inner join mesa m on cc.ID_MESA=m.ID_MESA '
           +'where f.ID_TIPOPAGO='+IdTipoPago+' and (cc.FACTURADO=1 or cc.facturado=0) '
           +FiltroFecha
           +FiltroIdCredito
           +FiltroCliente
           +FiltroCriterio
           +' UNION '
           +'select cc.id_cliente, cc.fecha, cc.id_mesa, cc.monto, c.NOMBRE, m.NUMERO_FOLIO, cc.numero, '
           +'IIF(cc.FACTURADO=1, ''SI'',''NO'') AS facturado '
           +'from credito_cliente cc inner join clientes c on cc.ID_CLIENTE=c.id_cliente '
           +'inner join fpago_mesahist f on cc.ID_MESA=f.ID_MESA '
           +'inner join mesahist m on cc.ID_MESA=m.ID_MESA '
           +'where f.ID_TIPOPAGO='+IdTipoPago+' and (cc.FACTURADO=1 or cc.facturado=0) '
           +FiltroFecha
           +FiltroIdCredito
           +FiltroCliente
           +FiltroCriterio
           +' order by cc.fecha';
   end
   else begin
        s:='select cc.id_cliente, cc.fecha, cc.id_mesa, cc.monto, c.NOMBRE, m.NUMERO_FOLIO, cc.numero, '
             +'IIF(cc.FACTURADO=1, ''SI'',''NO'') AS facturado '
             +'from credito_cliente cc inner join clientes c on cc.ID_CLIENTE=c.id_cliente '
             +'inner join fpago_mesa f on cc.ID_MESA=f.ID_MESA '
             +'inner join mesa m on cc.ID_MESA=m.ID_MESA '
             +'where f.ID_TIPOPAGO='+IdTipoPago+' and (cc.FACTURADO=1 or cc.facturado=0) '
             +FiltroFecha
             +FiltroIdCredito
             +' UNION '
             +'select cc.id_cliente, cc.fecha, cc.id_mesa, cc.monto, c.NOMBRE, m.NUMERO_FOLIO, cc.numero, '
             +'IIF(cc.FACTURADO=1, ''SI'',''NO'') AS facturado '
             +'from credito_cliente cc inner join clientes c on cc.ID_CLIENTE=c.id_cliente '
             +'inner join fpago_mesahist f on cc.ID_MESA=f.ID_MESA '
             +'inner join mesahist m on cc.ID_MESA=m.ID_MESA '
             +'where f.ID_TIPOPAGO='+IdTipoPago+' and (cc.FACTURADO=1 or cc.facturado=0) '
             +FiltroFecha
             +FiltroIdCredito
             +' order by cc.fecha';
   end;

   FrmRptXFacturar.tSSTable1.Active:=True;
   FrmRptXFacturar.qSS_Query1.Close;
   FrmRptXFacturar.qSS_Query1.SQL.Clear;
   FrmRptXFacturar.qSS_Query1.SQL.Add(s);
   FrmRptXFacturar.qSS_Query1.Open;

   if FrmRptXFacturar.qSS_Query1.Eof then
      ShowMessage('No existen datos')
   else
      FrmRptXFacturar.QuickRep1.Preview;

   FrmRptXFacturar.Destroy;
end;

procedure TFrmCambiaXFacturar.btnpagarClick(Sender: TObject);
var
  s:string;
begin

  s:='select facturado, numero, fecha_facturacion from credito_cliente where id_credito='+GrillaPorFact.Rows[GrillaPorFact.Row].Strings[0];
  ModuloBD.qSS2.Close;
  ModuloBD.qSS2.SQL.Clear;
  ModuloBD.qSS2.SQL.Add(s);
  ModuloBD.qSS2.Open;

  if ModuloBD.qSS2.FieldByName('facturado').AsInteger = 1 then begin
    if MessageDlg('Este registro ya fue asociado. ¿Desea asociar nuevamente?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
        Txt_NumFactura.Text:=ModuloBD.qSS2.FieldByName('numero').AsString;
        Txt_NumOriginal.Text:=ModuloBD.qSS2.FieldByName('numero').AsString;
        FechaFactu.DateTime:=ModuloBD.qSS2.FieldByName('fecha_facturacion').AsDateTime;
    end
    else
      Exit;
  end
  else begin
          Txt_NumFactura.Text:='';
          Txt_NumOriginal.Text:='';
          FechaFactu.DateTime:=Date;
  end;

  panelasociar.Visible:=True;
  panelasociar.BringToFront;
end;

procedure TFrmCambiaXFacturar.Button1Click(Sender: TObject);
begin
  if chk_externo.Checked then begin
    if cbx_cliexterno.Text = '' then begin
      ShowMessage('Debe seleccionar un cliente externo.');
      Exit;
    end;

    if rdb_todo.Checked then
      LlenaGrilla(IntToStr(cbx_cliexterno.KeyValue),0)
    else
       if rdb_pagado.Checked then
          LlenaGrilla(IntToStr(cbx_cliexterno.KeyValue),1)
       else
          LlenaGrilla(IntToStr(cbx_cliexterno.KeyValue),2);

  end;
end;

procedure TFrmCambiaXFacturar.Button2Click(Sender: TObject);
begin
    Close;
end;

procedure TFrmCambiaXFacturar.chk_externoClick(Sender: TObject);
begin
  if chk_externo.Checked then begin
     cbx_cliexterno.Enabled:=True;
     Button1.Enabled:=True;
  end
  else begin
     cbx_cliexterno.KeyValue:=-1;
     cbx_cliexterno.Enabled:=False;
     Button1.Enabled:=False;

     LlenaGrilla('',0);
  end;

end;

procedure TFrmCambiaXFacturar.FormCreate(Sender: TObject);
begin
    fdesde.DateTime:=Date;
    fhasta.DateTime:=Date;
    fechafactu.DateTime:=Date;
    {
    dbgrid1.Columns.Items[0].Width:=1;
    dbgrid1.Columns.Items[1].Width:=1;
    dbgrid1.Columns.Items[2].Width:=50;
    dbgrid1.Columns.Items[3].Width:=100;
    dbgrid1.Columns.Items[4].Width:=100;
    dbgrid1.Columns.Items[5].Width:=100;
    dbgrid1.Columns.Items[6].Width:=100;
    dbgrid1.Columns.Items[7].Width:=100;
    dbgrid1.Columns.Items[8].Width:=100;
    dbgrid1.Columns.Items[9].Width:=100;
    }
  GrillaPorFact.Cells[0,0]:='';
  GrillaPorFact.Cells[1,0]:='';
  GrillaPorFact.Cells[2,0]:='FECHA CONSUMO';
  GrillaPorFact.Cells[3,0]:='Nº CUENTA';
  GrillaPorFact.Cells[4,0]:='MONTO';
  GrillaPorFact.Cells[5,0]:='NOMBRE';
  GrillaPorFact.Cells[6,0]:='Nº FOLIO';
  GrillaPorFact.Cells[7,0]:='FACTURADO';
  GrillaPorFact.Cells[8,0]:='FECHA FACTURACION';
  GrillaPorFact.Cells[9,0]:='Nº FACTURA';
  GrillaPorFact.Cells[10,0]:='RUT PATROCINADO';
  GrillaPorFact.Cells[11,0]:='NOMBRE PATROCINADO';
  GrillaPorFact.ColWidths[0]:=-1;
  GrillaPorFact.ColWidths[1]:=-1;
  GrillaPorFact.ColWidths[2]:=80;
  GrillaPorFact.ColWidths[3]:=80;
  GrillaPorFact.ColWidths[4]:=80;
  GrillaPorFact.ColWidths[5]:=200;
  GrillaPorFact.ColWidths[6]:=80;
  GrillaPorFact.ColWidths[7]:=80;
  GrillaPorFact.ColWidths[8]:=90;
  GrillaPorFact.ColWidths[9]:=90;
  GrillaPorFact.ColWidths[10]:=90;
  GrillaPorFact.ColWidths[11]:=200;
  GrillaPorFact.RowHeights[0]:=40;



  GrillaPorFact.Font.Size:=10;
end;

procedure TFrmCambiaXFacturar.GrillaPorFactDblClick(Sender: TObject);
begin
    if GrillaPorFact.Rows[GrillaPorFact.Row].Strings[0] <> ''  then
     FrmCambiaXFacturar.btnpagarClick(SENDER);
end;

end.
