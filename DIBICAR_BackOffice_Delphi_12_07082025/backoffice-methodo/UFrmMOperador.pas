unit UFrmMOperador;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Buttons, ExtCtrls, Menus, Grids, Db,
   DBGrids, UFrmEoperador, sndkey32, shared, DecGral,
  Vcl.Imaging.pngimage, Data.Win.ADODB, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, cxButtons;

type
  TFrmMOperador = class(TForm)
    MainMenu1: TMainMenu;
    Menu1: TMenuItem;
    Nuevo1: TMenuItem;
    Editar1: TMenuItem;
    Borrar1: TMenuItem;
    N1: TMenuItem;
    Salir1: TMenuItem;
    Panel1: TPanel;
    BtnSalir: TcxButton;
    Editar: TcxButton;
    Nuevo: TcxButton;
    Borrar: TcxButton;
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    GroupBox1: TGroupBox;
    rbCodigo: TRadioButton;
    rbNombre: TRadioButton;
    GroupBox2: TGroupBox;
    EPatron: TEdit;
    chk_noactivos: TCheckBox;
    Image1: TImage;
    qSS_operador: TADOQuery;
    qSS_operadorcapturador: TIntegerField;
    qSS_operadorID_OPERADOR: TAutoIncField;
    qSS_operadorNOMBRE: TWideStringField;
    qSS_operadorID_PERFIL: TIntegerField;
    qSS_operadorCLAVE: TWideStringField;
    qSS_operadorID_CENTROINGRESO: TIntegerField;
    qSS_operadorID_SECTOR: TIntegerField;
    qSS_operadorHORAENTRADA: TDateTimeField;
    qSS_operadorHORASALIDA: TDateTimeField;
    qSS_operadorLOGIN: TWideStringField;
    qSS_operadorID_SALON: TIntegerField;
    qSS_operadorCOMISION: TFloatField;
    qSS_operadoractivo: TIntegerField;
    qSS_operadorrepartidor: TIntegerField;
    qSS_operadorSUBIDA_CLOUD: TIntegerField;
    qSS_operadoremail: TWideStringField;
    qSS_operadorrut: TWideStringField;
    qSS_operadorELIMINADO: TIntegerField;
    procedure BtnSalirClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure EditarClick(Sender: TObject);
    procedure DataSource1DataChange(Sender: TObject; Field: TField);
    procedure NuevoClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure EPatronExit(Sender: TObject);
    procedure rbCodigoClick(Sender: TObject);
    procedure rbNombreClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure EPatronKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure Aytuda1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure chk_noactivosClick(Sender: TObject);
    procedure Image1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMOperador: TFrmMOperador;

implementation

uses DmBD, UFrmNewOperador, Main;

{$R *.DFM}

procedure TFrmMOperador.BtnSalirClick(Sender: TObject);
begin
  close;
end;

procedure TFrmMOperador.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  // Action := caFree;
  // operador.close;
end;

procedure TFrmMOperador.EditarClick(Sender: TObject);
var
  aux, aux1, sql, op_id: string;
  NombreLog: string;
  json: TextFile;
  s1, s, id_operador: String;
  param244, conexcloud: integer;
begin

  /// VALIDO CONEXION A LA WEB
  s := 'select valor from parametro where codigo=244';
  ModuloBD.qSS_Query1.close;
  ModuloBD.qSS_Query1.sql.Clear;
  ModuloBD.qSS_Query1.sql.Add(s);
  ModuloBD.qSS_Query1.Open;
  param244 := ModuloBD.qSS_Query1.FieldByName('valor').AsInteger;

  s := 'select conex_cloud from conf_sistema';
  ModuloBD.qSS_Query1.close;
  ModuloBD.qSS_Query1.sql.Clear;
  ModuloBD.qSS_Query1.sql.Add(s);
  ModuloBD.qSS_Query1.Open;
  conexcloud := ModuloBD.qSS_Query1.FieldByName('conex_cloud').AsInteger;

  if (param244 = 1) and (conexcloud = 1) then
  begin
    Application.Title := 'Aviso';
    ShowMessage('Conexión cloud reestablecida' + chr(13) +
      'Debe crear los OPERADORES en la Web.');
    Exit;
  end;

  s := 'select * from operador where login=''' + mainform.login + ''' ';
  PQueryADO(ModuloBD.qSS, s, 'o', 'Ingresando transferencia');
  id_operador := ModuloBD.qSS.FieldByName('id_operador').asstring;

  NombreLog := ExtractFilePath(ParamStr(0)) + 'Edicion_Operador ' +
    DateTimeToStr(date) + '.txt';

  AssignFile(json, NombreLog);
{$I-}
  append(json);
{$I+}
  if IOResult <> 0 then
    Rewrite(json);

  aux := qSS_operador.FieldByName('id_operador').asstring;
  ModuloBD.qSS_Q1.sql.Clear;

  sql := ' select p.nivel,o.id_operador ';
  sql := sql + ' from perfil p, operador o ';
  sql := sql + ' where p.id_perfil = o.id_perfil ';
  sql := sql + ' and o.id_operador = ' + aux;

  ModuloBD.qSS_Q1.sql.Add(sql);
  ModuloBD.qSS_Q1.Open;
  aux1 := ModuloBD.qSS_Q1.Fields[0].asstring;
  op_id := ModuloBD.qSS_Q1.Fields[1].asstring;
  ModuloBD.qSS_Q1.close;

  If StrToInt(aux1) < Nivel_Operador then
  begin
    ShowMessage('No puede editar a un Operador de Nivel Superior.');
    Writeln(json, 'fecha :' + DateToStr(date) + ' Hora :' + TimeToStr(time));
    Writeln(json, 'Operador ' + NOMBRE_USUARIO +
      ' Trata de editar un Operador de perfil superior');
    CloseFile(json);
    Exit;
  end;

  if CREA_OPERADOR_NIVEL = False then
  begin
    If (StrToInt(aux1) = Nivel_Operador) and (id_operador <> op_id) then
    begin
      ShowMessage('No puede editar a un Operador del mismo nivel Nivel.');
      Writeln(json, 'fecha :' + DateToStr(date) + ' Hora :' + TimeToStr(time));
      Writeln(json, 'Operador ' + NOMBRE_USUARIO +
        ' Trata de editar un Operador del mismo nivel');
      CloseFile(json);
      Exit;
    end;
  end;

  Writeln(json, 'fecha :' + DateToStr(date) + ' Hora :' + TimeToStr(time));
  Writeln(json, 'Operador ' + NOMBRE_USUARIO +
    'Edita operador del mismo nivel');

  CloseFile(json);

  Application.CreateForm(Tfrmeoperador, frmeoperador);
  frmeoperador.Caption := 'Editar Operador';
  frmeoperador.showmodal;
  frmeoperador.Destroy;
end;

procedure TFrmMOperador.DataSource1DataChange(Sender: TObject; Field: TField);
begin
  DBGrid1.refresh;
end;

procedure TFrmMOperador.NuevoClick(Sender: TObject);
var
  s, s1: String;
  param244, conexcloud: integer;
begin

  /// VALIDO CONEXION A LA WEB
  s := 'select valor from parametro where codigo=244';
  ModuloBD.qSS_Query1.close;
  ModuloBD.qSS_Query1.sql.Clear;
  ModuloBD.qSS_Query1.sql.Add(s);
  ModuloBD.qSS_Query1.Open;
  param244 := ModuloBD.qSS_Query1.FieldByName('valor').AsInteger;

  s := 'select conex_cloud from conf_sistema';
  ModuloBD.qSS_Query1.close;
  ModuloBD.qSS_Query1.sql.Clear;
  ModuloBD.qSS_Query1.sql.Add(s);
  ModuloBD.qSS_Query1.Open;
  conexcloud := ModuloBD.qSS_Query1.FieldByName('conex_cloud').AsInteger;

  if (param244 = 1) and (conexcloud = 1) then
  begin

    Application.Title := 'Aviso';
    ShowMessage('Conexión cloud reestablecida' + chr(13) +
      'Debe crear los OPERADORES en la Web.');
    Exit;
  end;

  Application.CreateForm(TfrmNewOperador, frmNewOperador);
  frmNewOperador.showmodal;
  frmNewOperador.Destroy;

end;

procedure TFrmMOperador.BorrarClick(Sender: TObject);
var

   s, operadordesa, NombreLog : string;
   json : TextFile;
   Respuesta : Integer;

begin

   s := 'Select count(*) from operador_transaccion where id_operador = ' + DBGrid1.Fields[0].asstring;
   PQueryADO(ModuloBD.qSS_QAdd, s, 'o', '');

   if ModuloBD.qSS_QAdd.Fields[0].AsInteger > 0 then begin

      Respuesta := MessageDlg('No se puede eliminar este Operador ' + chr(13)
                + 'Sólo quedará desactivado', mtConfirmation, [mbOK, mbCancel], 0);

      if Respuesta = mrOk then begin

         s := 'update operador set activo=0, subida_cloud=0 where id_operador = ' + DBGrid1.Fields[0].asstring;

         PQueryADO(ModuloBD.qSS_QAdd, s, 'e', '');

      end;

      qSS_operador.close;

      qSS_operador.Open;

   end
   else begin

      if Application.messagebox('¿Esta seguro?. No se puede eliminar operadores, sólo quedará desactivado', 'Desactivar Operador.', MB_YESNO) = IDYES then begin

         operadordesa := DBGrid1.Fields[0].asstring;

         s := 'update operador set activo=0, subida_cloud=0 where id_operador = ' +  DBGrid1.Fields[0].asstring;

         PQueryADO(ModuloBD.qSS_QAdd, s, 'e', 'Borrar Operador.');

         qSS_operador.close;

         qSS_operador.Open;

         NombreLog := ExtractFilePath(ParamStr(0)) + 'Edicion_Operador ' + DateTimeToStr(date) + '.txt';

         AssignFile(json, NombreLog);
            {$I-}

         append(json);
            {$I+}

         if   IOResult <> 0
         then Rewrite(json);

         Writeln(json, 'fecha :' + DateToStr(date) + ' Hora :' + TimeToStr(time));
         Writeln(json, 'Operador ' + NOMBRE_USUARIO + ' Desactiva a ' + operadordesa);

         CloseFile(json);

      end;

   end;

   ModuloBD.qSS_QAdd.close;

end;

procedure TFrmMOperador.EPatronExit(Sender: TObject);
var
  sorderby: string;
begin
  // BY HSB se cambio el filtro por la sentencia sql server
  if rbCodigo.Checked then
    sorderby := ' order by id_operador'
  else if rbNombre.Checked then
    sorderby := ' order by nombre';

  qSS_operador.close;
  qSS_operador.sql.Text :=
    'select * from operador where activo=1 and nombre  LIKE ' +
    QuotedStr(EPatron.Text + '%') + sorderby;
  qSS_operador.Open;
  /// ////////////////////////////////////////////////////////

  { qSS_operador.Filter:='Nombre='+chr(39)+Epatron.Text+'*'+chr(39);
    qSS_operador.Filtered:=true;
    if (qSS_operador.eof) then
    begin
    qSS_Operador.Filtered:=false;
    epatron.text:='';
    end; }

end;

procedure TFrmMOperador.rbCodigoClick(Sender: TObject);
begin
  qSS_operador.close;
  qSS_operador.sql.Clear;

  If chk_noactivos.Checked then
    qSS_operador.sql.Add('select * from operador order by id_operador')
  else
    qSS_operador.sql.Add
      ('select * from operador where activo=1 order by id_operador');

  qSS_operador.Open;

end;

procedure TFrmMOperador.rbNombreClick(Sender: TObject);
begin
  qSS_operador.close;
  qSS_operador.sql.Clear;

  If chk_noactivos.Checked then
    qSS_operador.sql.Add('select * from operador order by Nombre')
  else
    qSS_operador.sql.Add
      ('select * from operador where activo=1 order by Nombre');

  qSS_operador.Open;
end;

procedure TFrmMOperador.FormActivate(Sender: TObject);
var
  s, sqlupdate: String;
  param244, conexcloud: integer;
begin

  /// VALIDO CONEXION A LA WEB
  s := 'select valor from parametro where codigo=244';
  ModuloBD.qSS_Query1.close;
  ModuloBD.qSS_Query1.sql.Clear;
  ModuloBD.qSS_Query1.sql.Add(s);
  ModuloBD.qSS_Query1.Open;
  param244 := ModuloBD.qSS_Query1.FieldByName('valor').AsInteger;

  s := 'select conex_cloud from conf_sistema';
  ModuloBD.qSS_Query1.close;
  ModuloBD.qSS_Query1.sql.Clear;
  ModuloBD.qSS_Query1.sql.Add(s);
  ModuloBD.qSS_Query1.Open;
  conexcloud := ModuloBD.qSS_Query1.FieldByName('conex_cloud').AsInteger;

  if (param244 = 1) and (conexcloud = 1) then
  begin
    Application.Title := 'Aviso';
    ShowMessage('La Gestión de los OPERADORES debe ser por el Cloud.');
    DBGrid1.Enabled := False;
    Editar.Enabled := False;
    Nuevo.Enabled := False;
    Borrar.Enabled := False;
    Exit;
  end
  Else
  begin
    DBGrid1.Enabled := True;
    Editar.Enabled := True;
    Nuevo.Enabled := True;
    Borrar.Enabled := True;
  end;

  qSS_operador.close;
  qSS_operador.Open;
end;

procedure TFrmMOperador.EPatronKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
    DBGrid1.SetFocus;

end;

procedure TFrmMOperador.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = chr(13) then
    FrmMOperador.EditarClick(Sender);
end;

procedure TFrmMOperador.Aytuda1Click(Sender: TObject);
begin
  Application.HelpJump('ejemplo');
end;

procedure TFrmMOperador.FormCreate(Sender: TObject);
begin
  qSS_operador.sql.Clear;
  qSS_operador.sql.Add
    ('select * from operador where activo=1 order by id_operador');
  qSS_operador.Open;
end;

procedure TFrmMOperador.Image1Click(Sender: TObject);
var
  s: String;
begin
  if MessageDlg('¿DESEA SINCRONIZAR OPERADORES?', mtCustom, [mbYes, mbNo], 0) = mrNo
  then
  begin
    Exit;
  end;
  s := 'Update operador set subida_cloud=0';
  ModuloBD.qSS_QAct.close;
  ModuloBD.qSS_QAct.sql.Clear;
  ModuloBD.qSS_QAct.sql.Add(s);
  ModuloBD.qSS_QAct.ExecSQL;

  Application.Title := 'Aviso';
  ShowMessage('Actualización finalizada');

end;

procedure TFrmMOperador.chk_noactivosClick(Sender: TObject);
begin

  qSS_operador.close;

  If chk_noactivos.Checked = True then
  begin
    qSS_operador.sql.Clear;

    If rbNombre.Checked then
      qSS_operador.sql.Add('select * from operador order by Nombre')
    else
      qSS_operador.sql.Add('select * from operador order by Id_Operador');

    qSS_operador.Open;
  end
  else
  begin
    qSS_operador.sql.Clear;

    If rbNombre.Checked then
      qSS_operador.sql.Add
        ('select * from operador where activo=1 order by Nombre')
    else
      qSS_operador.sql.Add
        ('select * from operador where activo=1 order by Id_Operador');

    qSS_operador.Open;
  end;

end;

end.
