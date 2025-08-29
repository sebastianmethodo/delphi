unit UFrmPDVCIngre;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls,UFrmMPDVCIngre, Mask, DBCtrls, Db, shared, Vcl.ExtCtrls, cxGraphics,
  dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmPDVCIngre = class(TForm)
    Agregar: TcxButton;
    Cancelar: TcxButton;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    cbcingreso: TDBLookupComboBox;
    Label4: TLabel;
    procedure CancelarClick(Sender: TObject);
    procedure AgregarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmPDVCIngre: TFrmPDVCIngre;

implementation

uses  DmBD;
{$R *.DFM}

procedure TFrmPDVCIngre.CancelarClick(Sender: TObject);
begin
  FrmMPDVCIngre.QryRebajePCCing.cancel;
  close;
end;

procedure TFrmPDVCIngre.AgregarClick(Sender: TObject);
begin
  FrmMPDVCIngre.QryRebajePCCing.Post;
  close;
end;

procedure TFrmPDVCIngre.FormActivate(Sender: TObject);
begin

  DBEdit2.SetFocus;
end;



end.
