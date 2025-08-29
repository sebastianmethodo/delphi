unit UFormMFamilia;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db,  Grids, DBGrids, StdCtrls, Buttons, ExtCtrls, Menus, Sndkey32,
  UformMuestraSubfamilia, shared,
  Vcl.Imaging.pngimage, Data.Win.ADODB, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, cxButtons;

type
  TFormMFamilia = class(TForm)
    Panel1: TPanel;
    Editar: TcxButton;
    Nuevo: TcxButton;
    Borrar: TcxButton;
    BtnSalir: TcxButton;
    DFamilia: TDataSource;
    Menu: TMainMenu;
    Nuevo1: TMenuItem;
    Nuevo2: TMenuItem;
    Editar1: TMenuItem;
    Borrar1: TMenuItem;
    Salir2: TMenuItem;
    marca: TEdit;
    GroupBox2: TGroupBox;
    RBNombre: TRadioButton;
    RBCodigo: TRadioButton;
    Label4: TLabel;
    GroupBox1: TGroupBox;
    EBus: TEdit;
    N1: TMenuItem;
    Ayuda1: TMenuItem;
    DBFamilia: TDBGrid;
    GroupBox3: TGroupBox;
    RBFamilia: TRadioButton;
    RBSubFamilia: TRadioButton;
    GroupBox4: TGroupBox;
    Label1: TLabel;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    RadioButton3: TRadioButton;
    Button1: TcxButton;
    qSS_QFamilia: TADOQuery;
    qSS_QFamiliaID_FAMILIA: TIntegerField;
    qSS_QFamiliaNOMBRE: TWideStringField;
    qSS_QFamiliaDESCRIPCION: TWideStringField;
    qSS_QFamiliaCLASE: TIntegerField;
    qSS_QFamiliaFAMBASE: TIntegerField;
    qSS_QFamiliaFAMREQ: TIntegerField;
    qSS_QFamiliaID_GRUPOMAYOR: TIntegerField;
    qSS_QFamiliaID_GRUPOREPORTE: TIntegerField;
    qSS_QFamiliaMAX_DESCUENTO: TLargeintField;
    qSS_QFamiliaEXENTA: TIntegerField;
    qSS_QFamiliaHAPPYHOUR: TIntegerField;
    qSS_QFamiliaMAXREQ: TIntegerField;
    qSS_QFamiliaAGRUPA_PRODUCTOS: TIntegerField;
    qSS_QFamiliaCENTRO_COSTO: TWideStringField;
    qSS_QFamiliaEXTRA: TIntegerField;
    qSS_QFamiliaFAMILIA_PRINCIPAL_VC: TIntegerField;
    qSS_QFamiliaID_COCINERO: TIntegerField;
    qSS_QFamiliaACCESORIOS_DELY: TIntegerField;
    qSS_QFamiliaDESPACHO_DELY: TIntegerField;
    qSS_QFamiliaIMPRIME_HORA_PRECUENTA: TIntegerField;
    qSS_QFamiliaPROPINA_COMPANIA: TIntegerField;
    qSS_QFamiliaFAMILIA_COVER: TIntegerField;
    qSS_QFamiliatablet: TIntegerField;
    qSS_QFamiliaprioridad: TIntegerField;
    qSS_QFamiliaSUBIDA_CLOUD: TIntegerField;
    qSS_QFamiliaACTIVO: TIntegerField;
    qSS_QFamiliaELIMINADO: TIntegerField;
    qSS_QFamiliaID_GRUPOMAYOR_1: TIntegerField;
    qSS_QFamilianombre_1: TWideStringField;
    qSS_QFamiliaDESCRIPCION_1: TWideStringField;
    qSS_QFamiliapOrden: TIntegerField;
    qSS_QFamiliasubida_cloud_1: TIntegerField;
    qSS_QFamiliaELIMINADO_1: TIntegerField;
    qSS_QFamiliaestado: TStringField;
    qSS_QFamilianombregrupo: TWideStringField;
    btnauditamargen: TcxButton;
    btnsincroniza: TcxButton;

    procedure FormActivate(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
    procedure NuevoClick(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure EBusExit(Sender: TObject);
    procedure DBFamiliaKeyPress(Sender: TObject; var Key: Char);
    procedure RBNombreClick(Sender: TObject);
    procedure RBCodigoClick(Sender: TObject);
    procedure EBusChange(Sender: TObject);
    procedure EBusKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DBFamiliaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Ayuda1Click(Sender: TObject);
    procedure RBFamiliaClick(Sender: TObject);
    procedure RBSubFamiliaClick(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure RadioButton3Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure btnsincronizaClick(Sender: TObject);
    procedure btnauditamargenClick(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormMFamilia: TFormMFamilia;

implementation

uses UFormIngresarFamilia, UFrmEspera, DmBD, UFrmBuscaProductos,
  UFrmAuditaMargenFamilia;

{$R *.DFM}

procedure Filtros();
Var
  Estado, tipo, Orden, s: String;
begin
  FormMFamilia.EBus.Text := '';
  tipo := '';
  Estado := '';
  Orden := '';

  if FormMFamilia.RBFamilia.Checked then
    tipo := ' and f.clase=1 ';

  if FormMFamilia.RBSubFamilia.Checked then
    tipo := ' and f.clase=2 ';

  if FormMFamilia.RadioButton1.Checked then
    Estado := ' And f.activo=1 ';

  if FormMFamilia.RadioButton2.Checked then
    Estado := ' And f.activo=0 ';

  if FormMFamilia.RBCodigo.Checked then
    Orden := ' order by f.id_Familia ASC';

  if FormMFamilia.RBNombre.Checked then
    Orden := ' order by f.Descripcion ASC';

  // s := 'Select *,(case WHEN f.ACTIVO=1 then ''Activa'' else ''Inactiva'' end) as estado from familia f, Grupomayor g'
  // + ' where f.id_grupomayor=g.id_grupomayor' + Estado + tipo + Orden;

  s := 'Select *,(case f.ACTIVO WHEN 1 then ''Activa'' else ''Inactiva'' end) as estado,'
    + 'g.nombre as nombregrupo from familia f, Grupomayor g ' +
    '    where f.id_grupomayor=g.id_grupomayor  ' + Estado + tipo + Orden;

  FormMFamilia.qSS_QFamilia.Close;
  FormMFamilia.qSS_QFamilia.sql.Clear;
  FormMFamilia.qSS_QFamilia.sql.Add(s);
  FormMFamilia.qSS_QFamilia.Open;

end;

procedure TFormMFamilia.FormActivate(Sender: TObject);
var
  s, sqlupdate: String;
  param244, conexcloud: integer;
begin

  /// VALIDO CONEXION A LA WEB
  sqlupdate := 'select valor from parametro where codigo=244';
  ModuloBD.qSS_Query1.Close;
  ModuloBD.qSS_Query1.sql.Clear;
  ModuloBD.qSS_Query1.sql.Add(sqlupdate);
  ModuloBD.qSS_Query1.Open;
  param244 := ModuloBD.qSS_Query1.FieldByName('valor').AsInteger;

  sqlupdate := 'select conex_cloud from conf_sistema';
  ModuloBD.qSS_Query1.Close;
  ModuloBD.qSS_Query1.sql.Clear;
  ModuloBD.qSS_Query1.sql.Add(sqlupdate);
  ModuloBD.qSS_Query1.Open;
  conexcloud := ModuloBD.qSS_Query1.FieldByName('conex_cloud').AsInteger;

  if (param244 = 1) and (conexcloud = 1) then
  begin
    DBFamilia.Enabled := False;
    Editar.Enabled := False;
    Nuevo.Enabled := False;
    Borrar.Enabled := False;
    Exit;
  end
  Else
  begin
    DBFamilia.Enabled := True;
    Editar.Enabled := True;
    Nuevo.Enabled := True;
    Borrar.Enabled := True;
  end;

  s := 'select op.id_perfil from perfil_privilegio pr,operador op ' +
    ' where pr.id_privilegio=243 and op.login=''' + shared.LOGIN_USUARIO +
    ''' and pr.id_perfil=op.id_perfil';
  ModuloBD.qSS_EditaPrecio.Close;
  ModuloBD.qSS_EditaPrecio.sql.Clear;
  ModuloBD.qSS_EditaPrecio.sql.Add(s);
  ModuloBD.qSS_EditaPrecio.Open;

  if not ModuloBD.qSS_EditaPrecio.Eof then
  begin
    Edita_precio := True;
    Nuevo.Enabled := True;
    Borrar.Enabled := True;
  end
  else
  Begin
    Borrar.Enabled := False;
    Edita_precio := False;
    Nuevo.Enabled := False;
  End;
  /// // QUITAR DESPUES
  // Edita_precio:=True;
  RadioButton1.Checked := True;
  RBFamilia.Checked := True;
  RadioButton1Click(Sender);
  if not qSS_QFamilia.Active then
    qSS_QFamilia.Active := True;
end;

procedure TFormMFamilia.BtnSalirClick(Sender: TObject);
begin
  qSS_QFamilia.Close;
  ModuloBD.qSS_QBorra.Close;
  Close;
end;

procedure TFormMFamilia.Button1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmBuscaProductos, FrmBuscaProductos);
  FrmBuscaProductos.ShowModal;
  FrmBuscaProductos.Destroy;
end;

procedure TFormMFamilia.NuevoClick(Sender: TObject);
var
  s: String;
  param244, conexcloud: integer;
begin

  /// VALIDO CONEXION A LA WEB
  s := 'select valor from parametro where codigo=244';
  ModuloBD.qSS_Query1.Close;
  ModuloBD.qSS_Query1.sql.Clear;
  ModuloBD.qSS_Query1.sql.Add(s);
  ModuloBD.qSS_Query1.Open;
  param244 := ModuloBD.qSS_Query1.FieldByName('valor').AsInteger;

  s := 'select conex_cloud from conf_sistema';
  ModuloBD.qSS_Query1.Close;
  ModuloBD.qSS_Query1.sql.Clear;
  ModuloBD.qSS_Query1.sql.Add(s);
  ModuloBD.qSS_Query1.Open;
  conexcloud := ModuloBD.qSS_Query1.FieldByName('conex_cloud').AsInteger;

  if (param244 = 1) and (conexcloud = 1) then
  begin
    Application.Title := 'Aviso';
    ShowMessage('Conexión cloud reestablecida' + chr(13) +
      'Debe crear los FAMILIAS Y PRODUCTOS en la Web.');
    Exit;
  end;

  if (marca.Text = '1') or (marca.Text = 'Requerida') or (marca.Text = 'Base')
  then
  begin
    Exit;
  end;

  if Edita_precio = False then
  begin
    ShowMessage('No tiene privilegio para crear nueva familia');
    Exit;
  end;
  Application.CreateForm(TFrmEspera, FrmEspera);
  Application.CreateForm(TFormIngresarFamilia, FormIngresarFamilia);

  FormIngresarFamilia.txt_MaxDesc.Text := '100';
  FormIngresarFamilia.ShowModal;
  FormIngresarFamilia.Destroy;
  qSS_QFamilia.Close;
  qSS_QFamilia.Open;
  FrmEspera.Free;
  qSS_QFamilia.Close;
  qSS_QFamilia.Open;

end;

procedure TFormMFamilia.EditarClick(Sender: TObject);
var
  id: string;
  ok: boolean;
  s: string;
 param244, conexcloud: integer;
begin

   /// VALIDO CONEXION A LA WEB
   s := 'select valor from parametro where codigo=244';
   ModuloBD.qSS_Query1.Close;
   ModuloBD.qSS_Query1.sql.Clear;
   ModuloBD.qSS_Query1.sql.Add(s);
   ModuloBD.qSS_Query1.Open;
   param244 := ModuloBD.qSS_Query1.FieldByName('valor').AsInteger;

   s := 'select conex_cloud from conf_sistema';
   ModuloBD.qSS_Query1.Close;
   ModuloBD.qSS_Query1.sql.Clear;
   ModuloBD.qSS_Query1.sql.Add(s);
   ModuloBD.qSS_Query1.Open;
   conexcloud := ModuloBD.qSS_Query1.FieldByName('conex_cloud').AsInteger;

   if (param244 = 1) and (conexcloud = 1) then begin

     Application.Title := 'Aviso';
     ShowMessage('Conexión cloud reestablecida' + chr(13) +
       'Debe crear los FAMILIAS Y PRODUCTOS en la Web.');
     Exit;

   end;

   id := qSS_QFamiliaID_FAMILIA.AsString;
   qSS_QFamilia.Close;
   qSS_QFamilia.sql.Text :=
     'Select *,(case f.ACTIVO WHEN 1 then ''Activa'' else ''Inactiva'' end) as estado,'
     + 'g.nombre as nombregrupo from familia f, Grupomayor g ' +
     '  where f.id_grupomayor=g.id_grupomayor ';
   qSS_QFamilia.Open;

   ok := False;
   qSS_QFamilia.first;
   While not ok do begin

     If qSS_QFamiliaID_FAMILIA.AsString = id then
       ok := True
     else
       qSS_QFamilia.next;

     If qSS_QFamilia.Eof then
       ok := True;

   end;

   if qSS_QFamiliaID_FAMILIA.AsString <> '' then begin

     Application.CreateForm(TFrmEspera, FrmEspera);
     Application.CreateForm(TFormIngresarFamilia, FormIngresarFamilia);
     Application.CreateForm(TFormMuestraSubFamilia, FormMuestraSubFamilia);
     FormIngresarFamilia.txt_MaxDesc.Text :=
       FormMFamilia.qSS_QFamiliaMAX_DESCUENTO.AsString;

     // Actualizo costo de los productos segun receta asociada por familia a editar...

     s := 'select pro.id_producto as id,re.ID_RECETA,re.costoporcion as costo from producto pro,receta re '
       + 'where pro.id_receta=re.id_receta and pro.id_receta is not NULL ' +
       'and pro.id_familia=''' + qSS_QFamiliaID_FAMILIA.AsString + '''';
     ModuloBD.qSS_EditaPrecio.Close;
     ModuloBD.qSS_EditaPrecio.sql.Clear;
     ModuloBD.qSS_EditaPrecio.sql.Add(s);
     ModuloBD.qSS_EditaPrecio.Open;

     while not ModuloBD.qSS_EditaPrecio.Eof do
     Begin
       s := 'Update producto set costo=''' + ModuloBD.qSS_EditaPrecio.FieldByName
         ('costo').AsString + ''' ' + 'where id_producto=' +
         ModuloBD.qSS_EditaPrecio.FieldByName('id').AsString;
       ModuloBD.qSS_QBorra.Close;
       ModuloBD.qSS_QBorra.sql.Clear;
       ModuloBD.qSS_QBorra.sql.Add(s);
       ModuloBD.qSS_QBorra.ExecSQL;
       ModuloBD.qSS_EditaPrecio.next;
     End;

     // SETEO USO DE TABLETS
     if qSS_QFamiliatablet.AsInteger = 1 then
       FormIngresarFamilia.chk_tablet.Checked := True
     else
       FormIngresarFamilia.chk_tablet.Checked := False;

     if qSS_QFamiliaprioridad.AsString = '' then
       FormIngresarFamilia.txt_prioridad.Text := '0'
     else
       FormIngresarFamilia.txt_prioridad.Text := qSS_QFamiliaprioridad.AsString;

     if qSS_QFamiliaACTIVO.AsInteger = 1 then
       FormIngresarFamilia.Act_familia.Checked := True
     else
       FormIngresarFamilia.Act_familia.Checked := False;

     // INDICA SI FAMILIA ES HAPPY HOUR
     if qSS_QFamiliaHAPPYHOUR.AsString = '1' then
       FormIngresarFamilia.chkHappy.Checked := True
     else
       FormIngresarFamilia.chkHappy.Checked := False;

     FormMuestraSubFamilia.cancelar.Checked := False;

     ModuloBD.qSS_QBorra.sql.Clear;
     ModuloBD.qSS_QBorra.sql.Add('select * from familia where fambase=''' +
       qSS_QFamiliaID_FAMILIA.AsString + '''');
     ModuloBD.qSS_QBorra.Open;
     if ModuloBD.qSS_QBorra.RecordCount > 0 then
     begin
       FormMuestraSubFamilia.ShowModal;
       If FormMuestraSubFamilia.cancelar.Checked then
         Exit;
       DBFamilia.Enabled := False;
       qSS_QFamilia.sql.Clear;

       qSS_QFamilia.sql.Add
         ('Select *,(case WHEN f.ACTIVO=1 then ''Activa'' else ''Inactiva'' end) as estado,g.nombre as nombregrupo from familia f, Grupomayor g'
         + '  where  id_familia=' + FormMuestraSubFamilia.tSSFamiliaId_Familia.
         AsString + ' and f.id_grupomayor=g.id_grupomayor ');
       qSS_QFamilia.Open;
     end;

     if marca.Text = 'Requerida' then
     begin
       FormIngresarFamilia.Requerida.ItemIndex :=
         FormIngresarFamilia.Requerida.Items.indexof
         (qSS_QFamiliaDESCRIPCION.AsString);

       FormIngresarFamilia.Mayor.SetFocus;
       FormIngresarFamilia.ShowModal;
       Exit;
     end;
     if marca.Text = 'Base' then
     begin
       FormIngresarFamilia.Base.ItemIndex :=
         FormIngresarFamilia.Base.Items.indexof
         (qSS_QFamiliaDESCRIPCION.AsString);
       // FormIngresarFamilia.Requerida.SetFocus;
       FormIngresarFamilia.ShowModal;
       Exit;
     end;
     if marca.Text = '1' then
     begin
       FormIngresarFamilia.SGProductos.rows[FormIngresarFamilia.SGProductos.row]
         .Strings[FormIngresarFamilia.SGProductos.col] :=
         qSS_QFamiliaDESCRIPCION.AsString;
       FormIngresarFamilia.ShowModal;
       Exit;
     end;

     FormIngresarFamilia.marca.Text := '1';
     if qSS_QFamiliaMAXREQ.AsString = '0' then
     begin
       FormIngresarFamilia.MaxReq.Text := '';
       FormIngresarFamilia.MaxReq.Enabled := False;
     end
     else
     begin
       FormIngresarFamilia.MaxReq.Text := qSS_QFamiliaMAXREQ.AsString;
       s := 'select count(id_producto) as total from producto where id_familia = '
         + qSS_QFamiliaID_FAMILIA.AsString;
       PQueryADO(ModuloBD.qSS, s, 'o', 'Buscando IdFamilia para Prod.Reque');
       FormIngresarFamilia.MaxReq.Enabled := True;
       If not ModuloBD.qSS.Eof then
         FormIngresarFamilia.MaxReqOculto.Text :=
           ModuloBD.qSS.FieldByName('total').AsString
       else
         FormIngresarFamilia.MaxReqOculto.Text := '0';
     end;

     FormIngresarFamilia.ShowModal;
     qSS_QFamilia.Close;
     qSS_QFamilia.sql.Clear;
     qSS_QFamilia.sql.Text :=
       'Select *,(case f.ACTIVO WHEN 1 then ''Activa'' else ''Inactiva'' end) as estado,'
       + 'g.nombre as nombregrupo from familia f, Grupomayor g ' +
       '  where f.id_grupomayor=g.id_grupomayor  and f.clase=1' +
       ' order by f.descripcion';

     qSS_QFamilia.Open;
     DBFamilia.Enabled := True;
     FormIngresarFamilia.Destroy;
     FormMuestraSubFamilia.Destroy;
     FrmEspera.Free;

   end;

   qSS_QFamilia.Close;
   qSS_QFamilia.sql.Clear;
   qSS_QFamilia.sql.Text :=
     'Select *,(case f.ACTIVO WHEN 1 then ''Activa'' else ''Inactiva'' end) as estado,'
     + 'g.nombre as nombregrupo from familia f, Grupomayor g ' +
     '  where f.id_grupomayor=g.id_grupomayor  and f.clase=1' +
     ' order by f.descripcion';

   qSS_QFamilia.Open;
   Filtros();
   qSS_QFamilia.Filtered := False;
   EBus.Text := '';

end;

procedure TFormMFamilia.BorrarClick(Sender: TObject);
Var
  s1, sql, s, s2, supdate, NombreLog: string;
  prod, fam: boolean;
  json: TextFile;
begin
  if marca.Text = '1' then
  begin
    Exit;
  end;
  if qSS_QFamiliaID_FAMILIA.AsInteger = 0 then
  begin
    ShowMessage('No se puede borrar esta familia');
    Exit;
  end;
  NombreLog := ExtractFilePath(ParamStr(0)) + 'CorreccionFamilias.txt';
  AssignFile(json, NombreLog);
{$I-}
  append(json);
{$I+}
  if IOResult <> 0 then
    Rewrite(json);

  if MessageDlg('Se eliminara la familia ' + chr(13) + 'de todas las pantallas'
    + chr(13) + 'donde se encuentre configurada.' + chr(13) + chr(13) +
    '¿Desea desactivar la Familia ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes
  then
  begin

    s := 'select p.ID_PANTALLA as id_p,p.DESCRIPCION as pantalla,dp.ETIQUETA as etiqueta,'
      + 'fa.id_familia as id,fa.DESCRIPCION as des ' +
      'from detalle_pantalla dp,pantalla p, familia fa ' + 'where dp.valor=' +
      IntToStr(qSS_QFamiliaID_FAMILIA.AsInteger) +
      ' and dp.funcion=8 and p.ID_PANTALLA=dp.ID_PANTALLA' +
      ' and dp.VALOR=fa.ID_FAMILIA';
    ModuloBD.qSS_QBorra.sql.Clear;
    ModuloBD.qSS_QBorra.sql.Add(s);
    ModuloBD.qSS_QBorra.Open;

    s1 := 'update familia set activo=0,tablet=0 where id_familia=' +
      IntToStr(qSS_QFamiliaID_FAMILIA.AsInteger);
    ModuloBD.qSS_Query1.Close;
    ModuloBD.qSS_Query1.sql.Clear;
    ModuloBD.qSS_Query1.sql.Add(s1);
    ModuloBD.qSS_Query1.ExecSQL;

    Writeln(json, DateToSTr(Date()) + ' ' + TimeToStr(Time()) +
      ' Se desactiva la familia ' + ModuloBD.qSS_QBorra.FieldByName('des')
      .AsString + ' ID ' + ModuloBD.qSS_QBorra.FieldByName('id').AsString);

    While NOt ModuloBD.qSS_QBorra.Eof do
    begin
      s1 := 'update detalle_pantalla set valor='''' ' + 'where id_pantalla=' +
        ModuloBD.qSS_QBorra.FieldByName('id_p').AsString +
        ' and funcion=8 and valor=' + ModuloBD.qSS_QBorra.FieldByName
        ('id').AsString;
      ModuloBD.qSS_Query1.Close;
      ModuloBD.qSS_Query1.sql.Clear;
      ModuloBD.qSS_Query1.sql.Add(s1);
      ModuloBD.qSS_Query1.ExecSQL;
      Writeln(json, DateToSTr(Date()) + ' ' + TimeToStr(Time()) +
        ' Se desasocia la familia ' + ModuloBD.qSS_QBorra.FieldByName('des')
        .AsString + ' ID ' + ModuloBD.qSS_QBorra.FieldByName('id').AsString +
        ' de la pantalla ' + ModuloBD.qSS_QBorra.FieldByName('pantalla')
        .AsString + ' con la etiqueta ' + ModuloBD.qSS_QBorra.FieldByName
        ('etiqueta').AsString + ' ya que fue desactivada');
      ModuloBD.qSS_QBorra.next;
    end;
    /// / Busco los productos asociados a la familia que desactivo
    ///
    s := 'select id_producto,descripcion from producto where id_familia=' +
      IntToStr(qSS_QFamiliaID_FAMILIA.AsInteger);
    ModuloBD.qSS_QBorra.sql.Clear;
    ModuloBD.qSS_QBorra.sql.Add(s);
    ModuloBD.qSS_QBorra.Open;

    while not ModuloBD.qSS_QBorra.Eof do
    begin
      s1 := 'update producto set activo=0,tablet=0 ' + 'where id_producto=' +
        ModuloBD.qSS_QBorra.FieldByName('id_producto').AsString;
      ModuloBD.qSS_Query1.Close;
      ModuloBD.qSS_Query1.sql.Clear;
      ModuloBD.qSS_Query1.sql.Add(s1);
      ModuloBD.qSS_Query1.ExecSQL;

      Writeln(json, DateToSTr(Date()) + ' ' + TimeToStr(Time()) +
        ' Se desactiva el producto ' + ModuloBD.qSS_QBorra.FieldByName
        ('descripcion').AsString + ' ID ' + ModuloBD.qSS_QBorra.FieldByName
        ('id_producto').AsString);
      ModuloBD.qSS_QBorra.next;
    end;

    s := 'select p.ID_PANTALLA as id_p,p.DESCRIPCION as pantalla,pro.ID_PRODUCTO as id_pro,pro.DESCRIPCION as des,'
      + 'dp.ETIQUETA as etiqueta,fa.DESCRIPCION as fam_des ' +
      'from detalle_pantalla dp,pantalla p, producto pro,familia fa ' +
      'where dp.valor=pro.ID_PRODUCTO and pro.ID_FAMILIA=fa.ID_FAMILIA and dp.funcion=27 '
      + 'and p.ID_PANTALLA=dp.ID_PANTALLA and pro.id_familia=' +
      IntToStr(qSS_QFamiliaID_FAMILIA.AsInteger);
    ModuloBD.qSS_QBorra.sql.Clear;
    ModuloBD.qSS_QBorra.sql.Add(s);
    ModuloBD.qSS_QBorra.Open;

    while not ModuloBD.qSS_QBorra.Eof do
    begin
      s1 := 'update detalle_pantalla set valor='''' ' + 'where id_pantalla=' +
        ModuloBD.qSS_QBorra.FieldByName('id_p').AsString +
        ' and funcion=27 and valor=' + ModuloBD.qSS_QBorra.FieldByName
        ('id_pro').AsString;
      ModuloBD.qSS_Query1.Close;
      ModuloBD.qSS_Query1.sql.Clear;
      ModuloBD.qSS_Query1.sql.Add(s1);
      ModuloBD.qSS_Query1.ExecSQL;

      Writeln(json, DateToSTr(Date()) + ' ' + TimeToStr(Time()) +
        ' Se desasocia el producto ' + ModuloBD.qSS_QBorra.FieldByName('des')
        .AsString + ' ID ' + ModuloBD.qSS_QBorra.FieldByName('id_pro').AsString
        + ' de la pantalla ' + ModuloBD.qSS_QBorra.FieldByName('pantalla')
        .AsString + ' con la etiqueta ' + ModuloBD.qSS_QBorra.FieldByName
        ('etiqueta').AsString + ' ya que fue desactivada la familia ' +
        ModuloBD.qSS_QBorra.FieldByName('fam_des').AsString);

      ModuloBD.qSS_QBorra.next;
    end;

  end;
  CloseFile(json);
  qSS_QFamilia.Close;
  qSS_QFamilia.Open;
end;

procedure TFormMFamilia.btnauditamargenClick(Sender: TObject);
begin

 Application.CreateForm(TFrmAuditaMargenFamilia, FrmAuditaMargenFamilia);

 FrmAuditaMargenFamilia.id_famlia:=qSS_QFamiliaId_Familia.AsInteger;

 FrmAuditaMargenFamilia.ShowModal;

 FrmAuditaMargenFamilia.Release;

end;

procedure TFormMFamilia.btnsincronizaClick(Sender: TObject);
var
  s: String;
begin
  if MessageDlg('¿DESEA SINCRONIZAR FAMILIA Y PRODUCTOS?', mtCustom,
    [mbYes, mbNo], 0) = mrNo then
  begin
    Exit;
  end;
  s := 'Update familia set subida_cloud=0';
  ModuloBD.qSS_QAct.Close;
  ModuloBD.qSS_QAct.sql.Clear;
  ModuloBD.qSS_QAct.sql.Add(s);
  ModuloBD.qSS_QAct.ExecSQL;

  s := 'Update Producto set subida_cloud=0';
  ModuloBD.qSS_QAct.Close;
  ModuloBD.qSS_QAct.sql.Clear;
  ModuloBD.qSS_QAct.sql.Add(s);
  ModuloBD.qSS_QAct.ExecSQL;

  Application.Title := 'Aviso';
  ShowMessage('Actualización finalizada');

end;

procedure TFormMFamilia.EBusExit(Sender: TObject);
var
  Coma, Orden: String;
begin
  if RBNombre.Checked then
    Orden := ' order by f.descripcion'
  else if RBCodigo.Checked then
    Orden := ' order by f.id_familia';

  Coma := Char(39);
  If EBus.Text <> '' then
  begin
    qSS_QFamilia.Close;
    qSS_QFamilia.sql.Text :=
      ' Select *,(case f.ACTIVO WHEN 1 then ''Activa'' else ''Inactiva'' end) as estado,'
      + ' g.nombre as nombregrupo from familia f, Grupomayor g                        '
      + ' where f.id_grupomayor=g.id_grupomayor and f.clase=1 and f.Descripcion Like '
      + QuotedStr(EBus.Text + '%') + Orden;
    qSS_QFamilia.Open;
    if qSS_QFamilia.RecordCount <= 0 then
    begin
      EBus.SetFocus;
      qSS_QFamilia.Close;
      qSS_QFamilia.sql.Text :=
        ' Select *,(case f.ACTIVO WHEN 1 then ''Activa'' else ''Inactiva'' end) as estado,'
        + ' g.nombre as nombregrupo from familia f, Grupomayor g                        '
        + ' where f.id_grupomayor=g.id_grupomayor and f.clase=1 ' + Orden;
      qSS_QFamilia.Open;
      EBus.Clear;
    end
    else
    begin
      DBFamilia.SetFocus;
      qSS_QFamilia.Close;
      qSS_QFamilia.sql.Text :=
        ' Select *,(case f.ACTIVO WHEN 1 then ''Activa'' else ''Inactiva'' end) as estado,'
        + ' g.nombre as nombregrupo from familia f, Grupomayor g                        '
        + ' where f.id_grupomayor=g.id_grupomayor and f.clase=1 and f.Descripcion Like '
        + QuotedStr(EBus.Text + '%') + Orden;
      qSS_QFamilia.Open;
    end

  end
  else
  begin
    EBus.Clear;
    qSS_QFamilia.Close;
    qSS_QFamilia.sql.Text :=
      ' Select *,(case f.ACTIVO WHEN 1 then ''Activa'' else ''Inactiva'' end) as estado,'
      + ' g.nombre as nombregrupo from familia f, Grupomayor g                        '
      + ' where f.id_grupomayor=g.id_grupomayor and f.clase=1 ' + Orden;
    qSS_QFamilia.Open;
  end;

end;

procedure TFormMFamilia.DBFamiliaKeyPress(Sender: TObject; var Key: Char);
begin
  if marca.Text = '1' then
  begin
    Application.CreateForm(TFormIngresarFamilia, FormIngresarFamilia);
    FormIngresarFamilia.SGProductos.rows[FormIngresarFamilia.SGProductos.row]
      .Strings[FormIngresarFamilia.SGProductos.col] :=
      qSS_QFamiliaDESCRIPCION.AsString;
    FormIngresarFamilia.SGProductos.col :=
      FormIngresarFamilia.SGProductos.col + 1;
    FormIngresarFamilia.show;
    FormIngresarFamilia.Destroy;
  end;
end;

procedure TFormMFamilia.RBNombreClick(Sender: TObject);
begin
  Filtros();
end;

procedure TFormMFamilia.RadioButton1Click(Sender: TObject);
Var
  tipo, s: String;
begin

  Filtros();

end;

procedure TFormMFamilia.RadioButton2Click(Sender: TObject);
begin
  Filtros();
end;

procedure TFormMFamilia.RadioButton3Click(Sender: TObject);

begin
  Filtros();
end;

procedure TFormMFamilia.RBCodigoClick(Sender: TObject);
begin
  Filtros();
end;

procedure TFormMFamilia.EBusChange(Sender: TObject);
var
  sorderby: string;
begin
  // BY HSB se cambio el filtro por la sentencia sql server
  If EBus.Text <> '' then
  begin
    if RBCodigo.Checked then
      sorderby := ' order by f.id_familia'
    else if RBNombre.Checked then
      sorderby := ' order by f.descripcion';

    qSS_QFamilia.Close;
    if RBCodigo.Checked then
    begin
      qSS_QFamilia.sql.Text :=
        ' Select *,(case f.ACTIVO WHEN 1 then ''Activa'' else ''Inactiva'' end) as estado,'
        + ' g.nombre as nombregrupo from familia f, Grupomayor g                        '
        + ' where f.id_grupomayor=g.id_grupomayor and f.clase=1 and f.id_familia LIKE '
        + QuotedStr(EBus.Text + '%') + sorderby
    end
    else
    begin
      qSS_QFamilia.sql.Text :=
        ' Select *,(case f.ACTIVO WHEN 1 then ''Activa'' else ''Inactiva'' end) as estado,'
        + ' g.nombre as nombregrupo from familia f, Grupomayor g                        '
        + ' where f.id_grupomayor=g.id_grupomayor and f.clase=1 and f.descripcion  LIKE '
        + QuotedStr(EBus.Text + '%') + sorderby;
    end;
    qSS_QFamilia.Open;

  end
  else
  begin
    Filtros();
  end;
  { If EBus.Text <> '' then begin
    qSS_QFamilia.Filter:= 'Descripcion= ' + #39 + Ebus.Text + '*' + #39;
    qSS_QFamilia.Filtered:=true;
    end else
    qSS_QFamilia.Filtered:=false;
  }
end;

procedure TFormMFamilia.EBusKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
    DBFamilia.SetFocus;
end;

procedure TFormMFamilia.DBFamiliaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
  begin
    FormMFamilia.EditarClick(Sender);
  end;

end;

procedure TFormMFamilia.Ayuda1Click(Sender: TObject);
begin
  Application.HelpJump('ejemplo');
end;

procedure TFormMFamilia.RBFamiliaClick(Sender: TObject);

begin
  Filtros();
end;

procedure TFormMFamilia.RBSubFamiliaClick(Sender: TObject);
begin
  Filtros();
end;

end.
