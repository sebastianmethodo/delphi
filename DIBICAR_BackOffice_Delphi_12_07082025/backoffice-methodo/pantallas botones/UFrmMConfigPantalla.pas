unit UFrmMConfigPantalla;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db,  Grids, DBGrids, StdCtrls, Buttons, ExtCtrls, Sndkey32, Menus,
  shared, Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, cxButtons;

type
  TFrmMConfigPantalla = class(TForm)
    Panel1: TPanel;
    Editar: TcxButton;
    Nuevo: TcxButton;
    Borrar: TcxButton;
    BtnSalir: TcxButton;
    GroupBox1: TGroupBox;
    EBus: TEdit;
    DBPantalla: TDBGrid;
    Dpan: TDataSource;
    RadioGroup1: TRadioGroup;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    Menu: TMainMenu;
    Nuevo1: TMenuItem;
    Nuevo2: TMenuItem;
    Editar1: TMenuItem;
    Borrar1: TMenuItem;
    Ayuda1: TMenuItem;
    N1: TMenuItem;
    Salir2: TMenuItem;
    BitBtn1: TcxButton;
    Dpan_2: TDataSource;
    tSSDpantallaCopia: TADOTable;
    tSSpantalla_2: TADOTable;
    tSSDpantalla: TADOTable;
    tSSDpantallaid: TAutoIncField;
    tSSDpantallaID_PANTALLA: TIntegerField;
    tSSDpantallaNOMBRE: TWideStringField;
    tSSDpantallaETIQUETA: TWideStringField;
    tSSDpantallaFILA: TIntegerField;
    tSSDpantallaCOL: TIntegerField;
    tSSDpantallaANCHO: TIntegerField;
    tSSDpantallaALTO: TIntegerField;
    tSSDpantallaFUNCION: TIntegerField;
    tSSDpantallaVALOR: TWideStringField;
    tSSDpantallaFONTCOLOR: TWideStringField;
    tSSDpantallaFONTSIZE: TIntegerField;
    tSSDpantallaFONTNAME: TWideStringField;
    tSSDpantallaFONTSTYLE: TWideStringField;
    tSSDpantallaBITMAPFILE: TWideStringField;
    tSSDpantallaBITMAPLAYOUT: TWideStringField;
    tSSDpantallaBITMAP: TBlobField;
    tSSDpantallaSIGPANTALLA: TIntegerField;
    tSSDpantallaSUBIDA_CLOUD: TIntegerField;
    tSSpantalla_2ID_PANTALLA: TIntegerField;
    tSSpantalla_2NOMBRE: TWideStringField;
    tSSpantalla_2DESCRIPCION: TWideStringField;
    tSSpantalla_2SUBIDA_CLOUD: TIntegerField;
    tSSDpantallaCopiaid: TAutoIncField;
    tSSDpantallaCopiaID_PANTALLA: TIntegerField;
    tSSDpantallaCopiaNOMBRE: TWideStringField;
    tSSDpantallaCopiaETIQUETA: TWideStringField;
    tSSDpantallaCopiaFILA: TIntegerField;
    tSSDpantallaCopiaCOL: TIntegerField;
    tSSDpantallaCopiaANCHO: TIntegerField;
    tSSDpantallaCopiaALTO: TIntegerField;
    tSSDpantallaCopiaFUNCION: TIntegerField;
    tSSDpantallaCopiaVALOR: TWideStringField;
    tSSDpantallaCopiaFONTCOLOR: TWideStringField;
    tSSDpantallaCopiaFONTSIZE: TIntegerField;
    tSSDpantallaCopiaFONTNAME: TWideStringField;
    tSSDpantallaCopiaFONTSTYLE: TWideStringField;
    tSSDpantallaCopiaBITMAPFILE: TWideStringField;
    tSSDpantallaCopiaBITMAPLAYOUT: TWideStringField;
    tSSDpantallaCopiaBITMAP: TBlobField;
    tSSDpantallaCopiaSIGPANTALLA: TIntegerField;
    tSSDpantallaCopiaSUBIDA_CLOUD: TIntegerField;
    qSS_Pantalla: TADOQuery;
    qSS_Q1: TADOQuery;
    qSS_Pantallaid_pantalla: TIntegerField;
    qSS_Pantallanombre: TWideStringField;
    qSS_Pantalladescripcion: TWideStringField;
    procedure BorrarClick(Sender: TObject);
    procedure Ayuda1Click(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure EBusChange(Sender: TObject);
    procedure NuevoClick(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMConfigPantalla: TFrmMConfigPantalla;

implementation

uses UFrmConfigPantalla, DmBD;

{$R *.DFM}

procedure TFrmMConfigPantalla.BorrarClick(Sender: TObject);
begin
  if MessageDlg('¿Borrar Registro ?', mtConfirmation, [mbYes, mbNo], 0) = mrYes
  then
  begin
    PQueryADO(qSS_Q1, 'DELETE FROM pantalla WHERE id_pantalla=' +
      qSS_Pantallaid_pantalla.AsString, 'e', 'Borrando pantalla');
    PQueryADO(qSS_Q1, 'DELETE FROM detalle_pantalla WHERE id_pantalla=' +
      qSS_Pantallaid_pantalla.AsString, 'e', 'Borrando pantalla');

    qSS_Pantalla.close;
    qSS_Pantalla.open;
  end;
end;

procedure TFrmMConfigPantalla.Ayuda1Click(Sender: TObject);
begin
  Application.HelpJump('ejemplo');
end;

procedure TFrmMConfigPantalla.BtnSalirClick(Sender: TObject);
begin
  close;
end;

procedure TFrmMConfigPantalla.RadioButton2Click(Sender: TObject);
begin
  qSS_Pantalla.SQL.clear;
  qSS_Pantalla.SQL.add
    ('SELECT id_pantalla, nombre, descripcion FROM pantalla ORDER BY nombre');
  qSS_Pantalla.open;

  if RadioButton2.Checked then
    qSS_Pantalla.filter := 'nombre=''' + EBus.Text + '*'''
  else
    qSS_Pantalla.filter := 'descripcion=''' + EBus.Text + '*''';
  qSS_Pantalla.filtered := true;
  if EBus.Text = '' then
    qSS_Pantalla.filtered := false;
end;

procedure TFrmMConfigPantalla.RadioButton1Click(Sender: TObject);
begin
  qSS_Pantalla.SQL.clear;
  qSS_Pantalla.SQL.add
    ('SELECT id_pantalla, nombre, descripcion FROM pantalla ORDER BY descripcion');
  qSS_Pantalla.open;

  if RadioButton2.Checked then
    qSS_Pantalla.filter := 'nombre=''' + EBus.Text + '*'''
  else
    qSS_Pantalla.filter := 'descripcion=''' + EBus.Text + '*''';
  qSS_Pantalla.filtered := true;
  if EBus.Text = '' then
    qSS_Pantalla.filtered := false;
end;

procedure TFrmMConfigPantalla.EBusChange(Sender: TObject);
begin
  qSS_Pantalla.close;

  if RadioButton2.Checked then
  begin

    qSS_Pantalla.SQL.Text :=
      ' SELECT id_pantalla, nombre, descripcion FROM pantalla where nombre ' +
      ' like ' + quotedstr(EBus.Text + '%') + ' ORDER BY nombre';
  end
  else
  begin

    qSS_Pantalla.SQL.Text :=
      ' SELECT id_pantalla, nombre, descripcion FROM pantalla where descripcion '
      + ' like ' + quotedstr(EBus.Text + '%') + ' ORDER BY descripcion';
  end;

  if EBus.Text = '' then
  begin
    qSS_Pantalla.SQL.Text :=
      ' SELECT id_pantalla, nombre, descripcion FROM pantalla  ORDER BY nombre';

  end;
  qSS_Pantalla.open;

end;

procedure TFrmMConfigPantalla.NuevoClick(Sender: TObject);
begin
  tSSpantalla_2.active := false;
  tSSpantalla_2.active := true;

  frmConfigPantalla.DBEdit1.DataSource := Dpan_2;
  frmConfigPantalla.DBEdit2.DataSource := Dpan_2;

  FrmMConfigPantalla.tSSpantalla_2.Append;

  frmConfigPantalla.accion := 'nuevo';
  frmConfigPantalla.ShowModal;
end;

procedure TFrmMConfigPantalla.EditarClick(Sender: TObject);
var
  seleccion: string;
  Flag: boolean;
begin

  tSSpantalla_2.active := false;
  tSSpantalla_2.active := true;

  seleccion := DBPantalla.Fields[0].AsString;

  FrmMConfigPantalla.tSSpantalla_2.First;
  Flag := true;
  while Flag do
  begin
    if FrmMConfigPantalla.tSSpantalla_2ID_PANTALLA.AsString = seleccion then
      Flag := false
    else
      FrmMConfigPantalla.tSSpantalla_2.Next;
  end;

  frmConfigPantalla.DBEdit1.DataSource := Dpan_2;
  frmConfigPantalla.DBEdit2.DataSource := Dpan_2;

  FrmMConfigPantalla.tSSpantalla_2.Edit;

  frmConfigPantalla.accion := 'cargar';

  frmConfigPantalla.ShowModal;
end;

procedure TFrmMConfigPantalla.BitBtn1Click(Sender: TObject);
var
  nombre, id_ant, id_nuevo: string;
begin

   if   (MessageDlg('Ud. va copiar la pantalla llamada ' + tSSDpantallaNOMBRE.Value + ' Esta seguro?', mtConfirmation, [mbYes, mbNo], 0) = mrNo)
   then exit;

   nombre := DBPantalla.Fields[1].AsString;
   id_ant := DBPantalla.Fields[0].AsString;


   qSS_Q1.SQL.clear;
   qSS_Q1.SQL.add('select max(id_pantalla) as maximo from pantalla');
   qSS_Q1.open;

   id_nuevo := IntToStr(qSS_Q1.fieldbyname('maximo').asinteger + 1);

   qSS_Q1.close;

   qSS_Q1.SQL.clear;
   qSS_Q1.SQL.add('INSERT INTO pantalla (ID_PANTALLA, NOMBRE, DESCRIPCION) VALUES ('
                + id_nuevo + ','
                + '''Copia_' + DBPantalla.Fields[1].AsString + ''','
                + '''' + DBPantalla.Fields[2].AsString + ''')'
                );
   qSS_Q1.ExecSQL;

   qSS_Q1.SQL.clear;
   qSS_Q1.SQL.add('SELECT * FROM detalle_pantalla WHERE id_pantalla = ' + id_ant);
   qSS_Q1.open;

   tSSDpantallaCopia.active := false;
   tSSDpantallaCopia.active := true;

   tSSDpantallaCopia.Append;

   qSS_Q1.First;

   while not qSS_Q1.Eof do begin

      tSSDpantallaCopia.Append;

      tSSDpantallaCopiaID_PANTALLA.AsString  := id_nuevo;
      tSSDpantallaCopiaNOMBRE.AsString       := qSS_Q1.fieldbyname('Nombre').AsString;
      tSSDpantallaCopiaETIQUETA.AsString     := qSS_Q1.fieldbyname('Etiqueta').AsString;
      tSSDpantallaCopiaFILA.AsString         := qSS_Q1.fieldbyname('Fila').AsString;
      tSSDpantallaCopiaCOL.AsString          := qSS_Q1.fieldbyname('Col').AsString;
      tSSDpantallaCopiaANCHO.AsString        := qSS_Q1.fieldbyname('Ancho').AsString;
      tSSDpantallaCopiaALTO.AsString         := qSS_Q1.fieldbyname('Alto').AsString;
      tSSDpantallaCopiaFUNCION.AsString      := qSS_Q1.fieldbyname('Funcion').AsString;
      tSSDpantallaCopiaVALOR.AsString        := qSS_Q1.fieldbyname('Valor').AsString;;
      tSSDpantallaCopiaFONTCOLOR.AsString    := qSS_Q1.fieldbyname('FontColor').AsString;
      tSSDpantallaCopiaFONTSIZE.AsString     := qSS_Q1.fieldbyname('FontSize').AsString;
      tSSDpantallaCopiaFONTNAME.AsString     := qSS_Q1.fieldbyname('FontName').AsString;
      tSSDpantallaCopiaFONTSTYLE.AsString    := qSS_Q1.fieldbyname('FontStyle').AsString;
      tSSDpantallaCopiaBITMAPFILE.AsString   := qSS_Q1.fieldbyname('BitmapFile').AsString;
      tSSDpantallaCopiaBITMAPLAYOUT.AsString := qSS_Q1.fieldbyname('BitmapLayout').AsString;
      tSSDpantallaCopiaBITMAP.AsString       := qSS_Q1.fieldbyname('Bitmap').AsString;
      tSSDpantallaCopiaSIGPANTALLA.AsString  := qSS_Q1.fieldbyname('SigPantalla').AsString;

      tSSDpantallaCopia.Post;

      qSS_Q1.Next;

   end;

   tSSDpantallaCopia.active := false;

   qSS_Pantalla.close;

   qSS_Pantalla.open;

end;

procedure TFrmMConfigPantalla.FormCreate(Sender: TObject);
begin

  Application.CreateForm(TFrmConfigPantalla, frmConfigPantalla);

end;

procedure TFrmMConfigPantalla.FormActivate(Sender: TObject);
begin

  RadioButton2.Checked := true;
  RadioButton2Click(Sender);

end;

end.
