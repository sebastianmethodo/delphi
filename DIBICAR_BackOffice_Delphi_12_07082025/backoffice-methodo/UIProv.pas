unit UIProv;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, Menus, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, cxButtons;

type
  TFormIProv = class(TForm)
    GroupBox1: TGroupBox;
    GProv: TGroupBox;
    MainMenu1: TMainMenu;
    PopupMenu1: TPopupMenu;
    Menu1: TMenuItem;
    Guardar1: TMenuItem;
    Borrar1: TMenuItem;
    Rut: TLabel;
    Rotulo: TLabel;
    Comuna: TLabel;
    Giro: TLabel;
    Ciudad: TLabel;
    Direccion: TLabel;
    Telefonos: TLabel;
    ENom: TEdit;
    EGiro: TEdit;
    Edir: TEdit;
    ECom: TEdit;
    ECiu: TEdit;
    Dv: TLabel;
    MFono1: TMaskEdit;
    Opcion2: TLabel;
    Fecha: TLabel;
    MFecha: TMaskEdit;
    Nombre: TLabel;
    Telefono1: TLabel;
    Telefono2: TLabel;
    RutCon: TLabel;
    ENomC: TEdit;
    DvCon: TLabel;
    Fono1: TMaskEdit;
    Fono2: TMaskEdit;
    BGuardar: TcxButton;
    BBorrar: TcxButton;
    Label1: TLabel;
    Label2: TLabel;
    MFono2: TMaskEdit;
    EDvC: TMaskEdit;
    MRut: TEdit;
    MRutC: TEdit;
    EDv: TEdit;
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormIProv: TFormIProv;

implementation

{$R *.DFM}








procedure TFormIProv.FormActivate(Sender: TObject);
begin
     MFecha.Text:=DateToStr(Date);
     Mfecha.Enabled:=False;
end;


end.
