unit UFrmGMayorArt;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Db, Grids, DBGrids, DBTables, ExtCtrls, Menus, UfrmMgrupoMayorArt;

type
  TfrmGMayorArt = class(TForm)
    Table1: TTable;
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    MainMenu1: TMainMenu;
    Menu1: TMenuItem;
    Nuevo1: TMenuItem;
    Editar1: TMenuItem;
    Borrar1: TMenuItem;
    Ayuda1: TMenuItem;
    N1: TMenuItem;
    Salir1: TMenuItem;
    Panel1: TPanel;
    Editar: TBitBtn;
    Nuevo: TBitBtn;
    Borrar: TBitBtn;
    BtnSalir: TBitBtn;
    Table1id_GMayor_Art: TIntegerField;
    Table1Nombre: TStringField;
    Table1ID_GRUPOMAYOR: TIntegerField;
    procedure BitBtn1Click(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
    procedure NuevoClick(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmGMayorArt: TfrmGMayorArt;

implementation

{$R *.DFM}

procedure TfrmGMayorArt.BitBtn1Click(Sender: TObject);
begin
close;
end;

procedure TfrmGMayorArt.BtnSalirClick(Sender: TObject);
begin
 close;
end;

procedure TfrmGMayorArt.NuevoClick(Sender: TObject);
var
max:integer;
begin
max:=0;
Table1.first;
while (not Table1.eof)do
  begin
    if (Table1id_GMayor_Art.value>max) then max:=Table1id_GMayor_Art.value;
    Table1.next;
  end;
  Table1.Append;
  Table1id_GMayor_Art.value:=max+1;
  frmmgrupoMayorart.ShowModal;
end;

procedure TfrmGMayorArt.EditarClick(Sender: TObject);
begin
  Table1.edit;
  frmmgrupoMayorart.cbx_grpmayor.KeyValue:=Table1Id_Grupomayor.AsInteger;
  FrmmGrupoMayorArt.Txt_IdGrpMayor.Text:=IntToStr(Table1Id_Grupomayor.AsInteger);
  frmmgrupoMayorart.ShowModal;
end;

procedure TfrmGMayorArt.BorrarClick(Sender: TObject);
begin
if ((not Table1.Eof) and (not Table1.Bof)) then
  Table1.delete;
end;

procedure TfrmGMayorArt.FormShow(Sender: TObject);
begin
  Application.CreateForm(TfrmmgrupoMayorart,frmmgrupoMayorart);
  Table1.Active:=True;
end;

end.
