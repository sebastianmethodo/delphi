unit UFrmMProv;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Menus, Db, Grids, DBGrids, StdCtrls, Buttons, ExtCtrls, Sndkey32,
  Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, cxButtons;

type
  TFormMProv = class(TForm)
    Panel1: TPanel;
    Editar: TcxButton;
    Nuevo: TcxButton;
    Borrar: TcxButton;
    BtnSalir: TcxButton;
    DBProv: TDBGrid;
    DProv: TDataSource;
    MainMenu1: TMainMenu;
    Menu1: TMenuItem;
    Nuevo1: TMenuItem;
    Editar1: TMenuItem;
    Borrar1: TMenuItem;
    Salir1: TMenuItem;
    marca: TEdit;
    GroupBox1: TGroupBox;
    Ebus: TEdit;
    RadioGroup1: TRadioGroup;
    RadioButton1: TRadioButton;
    rbrut: TRadioButton;
    RadioButton3: TRadioButton;
    N2: TMenuItem;
    Ayuda1: TMenuItem;
    qSS_QProv: TADOQuery;
    qSS_QProvid_proveedor: TAutoIncField;
    qSS_QProvRUT: TIntegerField;
    qSS_QProvDV: TWideStringField;
    qSS_QProvNOMBRE: TWideStringField;
    qSS_QProvGIRO: TWideStringField;
    qSS_QProvDIRECCION: TWideStringField;
    qSS_QProvCOMUNA: TWideStringField;
    qSS_QProvCIUDAD: TWideStringField;
    qSS_QProvTELEFONO_OP1: TWideStringField;
    qSS_QProvTELEFONO_OP2: TWideStringField;
    qSS_QProvFECHA_INGRESO: TWideStringField;
    qSS_QProvFECHA_MOD: TDateField;
    qSS_QProvid_local: TIntegerField;
    qSS_QProvSUBIDA_CLOUD: TIntegerField;
    procedure NuevoClick(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure Salir1Click(Sender: TObject);
    procedure EBusChange(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
    procedure EbusExit(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure rbrutClick(Sender: TObject);
    procedure RadioButton3Click(Sender: TObject);
    procedure DBProvKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormActivate(Sender: TObject);
    procedure EbusKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Ayuda1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormMProv: TFormMProv;

implementation

uses UFormEProv, UFrmNBoletaCompra, UFormActualizaProv, UFormcompraarticulo,
  UFormCotizacion,
  UFrmNFacturaSG, UFormCompra, UFormIngreso, UFrmNotaAjuste, UFrmNotaCredito,
  UfrmNuevaGuia, UFrmDetFacturaExenta, DmBD;

{$R *.DFM}

procedure TFormMProv.NuevoClick(Sender: TObject);
VAR
  S: STRING;
begin

   // BY HSB
   S := 'select codigo,valor,activo from parametro where codigo=244';
   ModuloBD.qSS_Query1.Close;
   ModuloBD.qSS_Query1.SQL.Clear;
   ModuloBD.qSS_Query1.SQL.add(S);
   ModuloBD.qSS_Query1.Open;

   if ModuloBD.qSS_Query1.FieldByName('valor').AsInteger = 1 then
   begin

     S := 'select conex_cloud from conf_sistema';
     ModuloBD.qSS_Query3.Close;
     ModuloBD.qSS_Query3.SQL.Clear;
     ModuloBD.qSS_Query3.SQL.add(S);
     ModuloBD.qSS_Query3.Open;

     if ModuloBD.qSS_Query3.FieldByName('conex_cloud').AsInteger = 1 then
     begin

       Application.Title := 'Aviso';
       ShowMessage('La Creación de PROVEEDORES debe ser por el Cloud.');
       Exit;

     end;

   end;

   Application.CreateForm(TFormEProv, FormEProv);
   FormEProv.showmodal;

end;

procedure TFormMProv.EditarClick(Sender: TObject);
begin

   if (formcompra.Visible = true) then begin

      ModuloBD.qSS_QBorr.SQL.Clear;
      ModuloBD.qSS_QBorr.SQL.add('insert into artprov(id_proveedor,id_articulo,precio)'
                                +' values('
                                +qSS_QProvid_proveedor.AsString
                                +',' + inttostr(formcompra.codarticulo)
                                +',' + floattostr(formcompra.precio) + ')');
      ModuloBD.qSS_QBorr.ExecSQL;
      formcompra.qSS_QCompra.Close;
      formcompra.qSS_QCompra.Parameters[0].Value := formcompra.codarticulo;
      formcompra.qSS_QCompra.Open;
      ModalResult := 1;

   end
   else
   if marca.Text = '1' then begin

      FormCompraArticulo.Prov.Text := qSS_QProvid_proveedor.AsString;
      FormCompraArticulo.Nombre.Text := qSS_QProvNOMBRE.AsString;
      FormCompraArticulo.Rut.Text := qSS_QProvRUT.AsString;
      FormCompraArticulo.dv.Text := qSS_QProvDV.AsString;
      ModalResult := 1;
      marca.Text := '0';
      Exit;

   end
   else
   if marca.Text = '2' then begin

      FormCotizacion.Prov.Text := qSS_QProvid_proveedor.AsString;
      FormCotizacion.Nombre.Text := qSS_QProvNOMBRE.AsString;
      ModalResult := 1;
      marca.Text := '0';
      FormCotizacion.SwP := true;
      Exit;

   end //se cambia el orden de las NC antes de las facturas 11/10/2022
   else
   if (FrmNotaAjuste.Visible = true) or (FrmNotaCredito.Visible = true) then begin

      if (FrmNotaAjuste.Visible = true) then begin

         FrmNotaAjuste.qSS_QProv.Close;
         FrmNotaAjuste.qSS_QProv.SQL.Text := 'select * from proveedor where id_Proveedor= ' + FormMProv.qSS_QProvid_proveedor.AsString;
         FrmNotaAjuste.qSS_QProv.Open;

         FrmNotaAjuste.ndocto.Enabled := true;
         ModalResult := 1;

      end;

      if (FrmNotaCredito.Visible = true) then begin

         FrmNotaCredito.qSS_QProv.Close;
         FrmNotaCredito.qSS_QProv.SQL.Text := 'select * from proveedor where id_Proveedor= ' + FormMProv.qSS_QProvid_proveedor.AsString;
         FrmNotaCredito.qSS_QProv.Open;

         FrmNotaCredito.ndocto.Enabled := true;
         ModalResult := 1;

      end;

   end
   else
   if (frmNuevaGuia.Visible = true) then begin

      frmNuevaGuia.txt_codigo.Text := FormMProv.qSS_QProvid_proveedor.AsString;
      frmNuevaGuia.txt_codigoExit(Sender);
      frmNuevaGuia.txt_nguia.SetFocus;
      ModalResult := 1;

   end
   else
   if (FrmNFacturaSG.Visible) or (FrmNBoletaCompra.Visible) or (FrmDetFacturaExenta.Visible) then begin

      if (FrmNFacturaSG.Visible) then begin

         if not FrmNFacturaSG.QProv.Active
         then FrmNFacturaSG.QProv.Open;

         FrmNFacturaSG.QProv.Filter := 'id_Proveedor=' + FormMProv.qSS_QProvid_proveedor.AsString;
         FrmNFacturaSG.Factura.Enabled := true;
         ModalResult := 1;

      end;

      if (FrmNBoletaCompra.Visible) then begin

         if not FrmNBoletaCompra.QProv.Active
         then FrmNBoletaCompra.QProv.Open;

         FrmNBoletaCompra.QProv.Filter    := 'id_Proveedor=' + FormMProv.qSS_QProvid_proveedor.AsString;
         FrmNBoletaCompra.QProv.Filtered  := True;
         FrmNBoletaCompra.Factura.Enabled := true;

         ModalResult := 1;

      end;

      if (FrmDetFacturaExenta.Visible) then begin

         if not FrmDetFacturaExenta.QProv.Active
         then FrmDetFacturaExenta.QProv.Open;

         FrmDetFacturaExenta.QProv.Filter := 'id_Proveedor=' + FormMProv.qSS_QProvid_proveedor.AsString;

         FrmDetFacturaExenta.Factura.Enabled := true;
         ModalResult := 1;

      end;

   end
   else begin

      // validar que existan proveedores
      if DBProv.fields[0].AsString = '' then begin

         ShowMessage('No hay proveedores para editar');
         Exit;

      end;

      formatsettings.ShortDateFormat := 'YYYY-MM-DD';
      formatsettings.DateSeparator := '-';
      Application.CreateForm(TFormActualizaProv, FormActualizaProv);
      FormActualizaProv.showmodal;

   end;


end;

procedure TFormMProv.BorrarClick(Sender: TObject);
var
  coma, id: string;
begin

   if qSS_QProv.RecordCount = 0 then begin

      Application.MessageBox('¡No existe proveedor para eliminar!', 'Error', MB_OK + MB_ICONEXCLAMATION);
      Exit;

   end;

   coma := char(39);
   ModuloBD.qSS_Qllena.SQL.Clear;
   ModuloBD.qSS_Qllena.SQL.add('Select * from Proveedor where Rut= ' + coma + DBProv.fields[1].AsString + coma);
   ModuloBD.qSS_Qllena.Open;

   id := ModuloBD.qSS_Qllena.FieldByName('Id_proveedor').AsString;

   with ModuloBD.qSS_QBorr do begin

      SQL.Clear;
      SQL.add('select count(*) numero from factura f, facturahist fh, orden o, ordenhist oh '
        + 'where f.id_proveedor=' + qSS_QProvid_proveedor.AsString +
        ' or o.id_proveedor=' + qSS_QProvid_proveedor.AsString +
        ' or oh.id_proveedor=' + qSS_QProvid_proveedor.AsString +
        ' or fh.id_proveedor=' + qSS_QProvid_proveedor.AsString);
      Open;

      if ModuloBD.qSS_QBorr.FieldByName('numero').AsInteger > 0 then begin

        ShowMessage
          ('No se puede borrar proveedor, posee datos existente en sistema');
        Exit;

      end;

   end;

   if MessageDlg('¿Borrar Registro ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

      ModuloBD.qSS_QBorr.SQL.Clear;
      ModuloBD.qSS_QBorr.SQL.add('delete from Proveedor where rut = ' + coma +
        DBProv.fields[1].AsString + coma);
      ModuloBD.qSS_QBorr.ExecSQL;
      ModuloBD.qSS_QBorr.SQL.Clear;
      ModuloBD.qSS_QBorr.SQL.add('delete from Contacto where Id_proveedor = ' +
        coma + id + coma);
      ModuloBD.qSS_QBorr.ExecSQL;
      ModuloBD.qSS_QBorr.SQL.Clear;
      ModuloBD.qSS_QBorr.SQL.add('delete from Artprov where id_proveedor = ' +
        coma + qSS_QProvid_proveedor.AsString + coma);
      ModuloBD.qSS_QBorr.ExecSQL;

      qSS_QProv.SQL.Clear;
      qSS_QProv.SQL.add('Select * from Proveedor');
      qSS_QProv.Open;

   end;

end;

procedure TFormMProv.Salir1Click(Sender: TObject);
begin
  ModalResult := 1;
end;

procedure TFormMProv.EBusChange(Sender: TObject);
var
  coma: String;
begin
  inherited;
  If Ebus.Text > '' then
  begin
    qSS_QProv.Filter := 'nombre like ''' + Ebus.Text + '*' + '''';
    if qSS_QProv.RecordCount <= 0 then
    begin
      Ebus.SetFocus;
    end;
  end
  else
  begin
    Ebus.Clear;
    qSS_QProv.Filter := '';
  end;
  If Ebus.Text = '' then
  begin
    qSS_QProv.Filter := '';
  end;
End;

procedure TFormMProv.BtnSalirClick(Sender: TObject);
begin
  qSS_QProv.Close;
  ModuloBD.qSS_Qllena.Close;
  ModuloBD.qSS_QBorr.Close;
  ModalResult := 1;
end;

procedure TFormMProv.EbusExit(Sender: TObject);
begin

   // BY HSB se usa la query con sentencia sql server  no filtros
   if Ebus.Text <> '' then begin

      qSS_QProv.Close;

      if RadioButton1.Checked then begin

         qSS_QProv.SQL.Text := 'select * From Proveedor where id_proveedor>1 and nombre like ' + QuotedStr(Ebus.Text + '%') + ' order by nombre';

      end
      else
      if rbrut.Checked then begin

         qSS_QProv.SQL.Text := 'select * From Proveedor where id_proveedor>1 and RUT like ' + QuotedStr(Ebus.Text + '%') + ' order by RUT';

      end
      else
      if RadioButton3.Checked then begin

        qSS_QProv.SQL.Text := 'select * From Proveedor where id_proveedor>1 and Giro like ' + QuotedStr(Ebus.Text + '%') + ' order by Giro';

      end;

      qSS_QProv.Open;

   end
   else begin

     qSS_QProv.Close;
     qSS_QProv.SQL.Text := 'select * From Proveedor where id_proveedor>1 order by nombre ';
     qSS_QProv.Open;

   end;

end;

procedure TFormMProv.RadioButton1Click(Sender: TObject);
begin
  qSS_QProv.SQL.Clear;
  qSS_QProv.SQL.add
    ('select * From Proveedor where id_proveedor>1 order by nombre');
  qSS_QProv.Open;
  Ebus.Text := '';
  Ebus.SetFocus;
end;

procedure TFormMProv.rbrutClick(Sender: TObject);
begin
  qSS_QProv.SQL.Clear;
  qSS_QProv.SQL.add
    ('select * From Proveedor where id_proveedor>1 order by rut');
  qSS_QProv.Open;
  Ebus.Text := '';
  Ebus.SetFocus;
end;

procedure TFormMProv.RadioButton3Click(Sender: TObject);
begin
  qSS_QProv.SQL.Clear;
  qSS_QProv.SQL.add
    ('select * From Proveedor where id_proveedor>1 order by giro');
  qSS_QProv.Open;
  Ebus.Text := '';
  Ebus.SetFocus;
end;

procedure TFormMProv.DBProvKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin

  if (Key = VK_RETURN) then
    FormMProv.EditarClick(Sender);

end;

procedure TFormMProv.FormActivate(Sender: TObject);
var
  NombreLog: String;
  json: TextFile;

begin
  NombreLog := ExtractFilePath(ParamStr(0)) + 'CargaProv.txt';
  AssignFile(json, NombreLog);
{$I-}
  append(json);
{$I+}
  if IOResult <> 0 then
    Rewrite(json);

  Writeln(json, DateToSTr(Date()) + ' ' + TimeToStr(Time()) +
    'Creo  FormMProv');

  formatsettings.ShortDateFormat := 'YYYY-MM-DD';
  formatsettings.DateSeparator := '-';

  DBProv.SetFocus;

  // if Formcompraarticulo.Visible=true then DBProv.SetFocus;

  if marca.Text = '2' then
    DBProv.Hint := 'Haga doble click para seleccionar Proveedor'
  else
    { QProv.close;
      QProv.open; }
    Writeln(json, DateToSTr(Date()) + ' ' + TimeToStr(Time()) +
      ' Termino la Carga FormMProv');
  CloseFile(json);
end;

procedure TFormMProv.EbusKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
    DBProv.SetFocus;
end;

procedure TFormMProv.Ayuda1Click(Sender: TObject);
begin
  Application.HelpJump('ejemplo');
end;

procedure TFormMProv.FormShow(Sender: TObject);
var
  NombreLog: String;
  json: TextFile;

begin
  NombreLog := ExtractFilePath(ParamStr(0)) + 'CargaProv.txt';
  AssignFile(json, NombreLog);
{$I-}
  append(json);
{$I+}
  if IOResult <> 0 then
    Rewrite(json);

  Writeln(json, DateToSTr(Date()) + ' ' + TimeToStr(Time()) +
    'Creo Show  FormMProv');

  if marca.Text = '2' then
    DBProv.Hint := 'Haga doble click para seleccionar Proveedor';

  qSS_QProv.Open;
  Writeln(json, DateToSTr(Date()) + ' ' + TimeToStr(Time()) +
    'Salgo Show  FormMProv');
  CloseFile(json);

  if not qSS_QProv.Active then
    qSS_QProv.Active;

end;

end.
