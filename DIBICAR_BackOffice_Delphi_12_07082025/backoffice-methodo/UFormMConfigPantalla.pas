unit UFormMConfigPantalla;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Grids, DBGrids, StdCtrls, Buttons, ExtCtrls,Sndkey32, Menus;

type
  TFormMConfigPantalla = class(TForm)
    Panel1: TPanel;
    Editar: TBitBtn;
    Nuevo: TBitBtn;
    Borrar: TBitBtn;
    BtnSalir: TBitBtn;
    GroupBox1: TGroupBox;
    EBus: TEdit;
    BitBtn1: TBitBtn;
    DBPantalla: TDBGrid;
    Qpantalla: TQuery;
    Dpantalla: TDataSource;
    QpantallaId_pantalla: TIntegerField;
    QpantallaNombre: TStringField;
    QpantallaDescripcion: TStringField;
    QBorra: TQuery;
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
    procedure NuevoClick(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure EBusExit(Sender: TObject);
    procedure EBusChange(Sender: TObject);
    procedure EBusKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBPantallaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Ayuda1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormMConfigPantalla: TFormMConfigPantalla;

implementation

uses UFormConfigPantalla, UFormEditarPantalla;

{$R *.DFM}



procedure TFormMConfigPantalla.NuevoClick(Sender: TObject);
begin
FormConfigPantalla.showmodal;
Qpantalla.close;
Qpantalla.open;
end;

procedure TFormMConfigPantalla.BtnSalirClick(Sender: TObject);
begin
Qpantalla.close;
QBorra.close;
close;
end;

procedure TFormMConfigPantalla.EditarClick(Sender: TObject);
begin
     FormEditarPantalla.hereda.Text:='1';
     FormEditarPantalla.ShowModal;
end;

procedure TFormMConfigPantalla.BitBtn1Click(Sender: TObject);
begin
     FormEditarPantalla.hereda.Text:='2';
     FormEditarPantalla.ShowModal;
     Qpantalla.close;
     Qpantalla.open;
end;

procedure TFormMConfigPantalla.BorrarClick(Sender: TObject);
begin
     if MessageDlg('¿Borrar Registro ?',mtConfirmation, [mbYes, mbNo], 0) = mrYes then
     begin
          if QpantallaId_pantalla.AsString = '' then
             exit;
             QBorra.sql.Clear;
             QBorra.sql.Add('delete from pantalla where id_pantalla ='
             + QpantallaId_pantalla.AsString);
             QBorra.ExecSQL;
             QBorra.sql.Clear;
             QBorra.sql.Add('delete from detalle_pantalla where id_pantalla ='
             + QpantallaId_pantalla.AsString);
             QBorra.ExecSQL;
             Qpantalla.close;
             Qpantalla.open;
     end;
     Qpantalla.close;
     Qpantalla.open;

end;

procedure TFormMConfigPantalla.FormActivate(Sender: TObject);
begin
Qpantalla.close;
Qpantalla.open;
end;

procedure TFormMConfigPantalla.RadioButton2Click(Sender: TObject);
begin
     Qpantalla.sql.Clear;
     Qpantalla.sql.Add('select * from pantalla order by nombre');
     Qpantalla.open;

end;

procedure TFormMConfigPantalla.RadioButton1Click(Sender: TObject);
begin
     Qpantalla.sql.Clear;
     Qpantalla.sql.Add('select * from pantalla order by descripcion');
     Qpantalla.open;
end;

procedure TFormMConfigPantalla.EBusExit(Sender: TObject);
var
  Coma:String;
begin

      Coma :=Char(39);
      If EBus.Text > '' then
      begin
         Qpantalla.Filter:= 'nombre = ' + coma + Ebus.Text + '*' + coma;
         if Qpantalla.RecordCount <=0 then
         begin
              Qpantalla.Filter:='';
              ebus.Clear;
         end;
      end
      else
      begin
          ebus.Clear;
          Qpantalla.Filter:='';
      end;
      If EBus.Text = '' then
      begin
           Qpantalla.Filter:='';
      end;
End;

procedure TFormMConfigPantalla.EBusChange(Sender: TObject);
begin
     Qpantalla.Filter:= 'nombre = ' + #39 + Ebus.Text + '*' + #39;
end;


procedure TFormMConfigPantalla.EBusKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
if (Key = VK_RETURN) then
    DBPantalla.SetFocus;
end;

procedure TFormMConfigPantalla.DBPantallaKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
     if (Key = VK_RETURN) then
     begin
          FormEditarPantalla.hereda.Text:='1';
          FormEditarPantalla.ShowModal;
     end;
end;


procedure TFormMConfigPantalla.Ayuda1Click(Sender: TObject);
begin
Application.HelpJump('ejemplo');
end;

end.
