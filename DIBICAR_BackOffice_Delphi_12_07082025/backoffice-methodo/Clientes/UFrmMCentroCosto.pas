unit UFrmMCentroCosto;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, StdCtrls, Grids, DBGrids, Menus, Buttons, ExtCtrls;

type
  TFrmMCentroCosto = class(TForm)
    MainMenu1: TMainMenu;
    Menu1: TMenuItem;
    Nuevo1: TMenuItem;
    Editar1: TMenuItem;
    Borrar1: TMenuItem;
    Ayuda1: TMenuItem;
    N1: TMenuItem;
    Salir1: TMenuItem;
    sgrid: TDBGrid;
    QCentroCosto: TQuery;
    DataSource1: TDataSource;
    QWork: TQuery;
    GroupBox1: TGroupBox;
    EPatron: TEdit;
    GroupBox2: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    Panel1: TPanel;
    Editar: TBitBtn;
    Nuevo: TBitBtn;
    BtnSalir: TBitBtn;
    QCentroCostoId_CentroCosto: TIntegerField;
    QCentroCostoId_Cliente: TIntegerField;
    QCentroCostoNombre: TStringField;
    procedure BtnSalirClick(Sender: TObject);
    procedure NuevoClick(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure Ayuda1Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure EPatronChange(Sender: TObject);
    procedure EPatronKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure EPatronExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMCentroCosto: TFrmMCentroCosto;

implementation

uses UFrmIngresarCentroCosto;

{$R *.DFM}

procedure TFrmMCentroCosto.BtnSalirClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmMCentroCosto.NuevoClick(Sender: TObject);
var
  Max:Integer;
begin
   Max:=0;
   With FrmIngresarCentroCosto do
    begin
      Centro.Open;
      Centro.First;
      while (Not Centro.Eof) do
       begin
          if (CentroId_CentroCosto.Value > Max) then
            Max:=CentroId_CentroCosto.Value;
          Centro.Next;
       end;
    end;// With
   FrmIngresarCentroCosto.Edit1.Text:=IntToStr(Max+1);
   FrmIngresarCentroCosto.Centro.Close;
   FrmIngresarCentroCosto.ShowModal;
   FrmIngresarCentroCosto.Destroy;
   Application.CreateForm(TFrmIngresarCentroCosto, FrmIngresarCentroCosto);
   QCentroCosto.Close;
   QCentroCosto.Open;
end;

procedure TFrmMCentroCosto.EditarClick(Sender: TObject);
begin
   if (QCentroCosto.RecordCount > 0) then
     begin
       FrmIngresarCentroCosto.Caption:='Edición de Centro de Costo';
       FrmIngresarCentroCosto.ShowModal;
       FrmIngresarCentroCosto.Destroy;
       Application.CreateForm(TFrmIngresarCentroCosto, FrmIngresarCentroCosto);
       QCentroCosto.Close;
       QCentroCosto.Open;
     end
   else
     ShowMessage('No existen Centros de Costos a Consultar');
end;

procedure TFrmMCentroCosto.Ayuda1Click(Sender: TObject);
begin
 Application.HelpJump('ejemplo');
end;

procedure TFrmMCentroCosto.RadioButton2Click(Sender: TObject);
begin
    QCentroCosto.Close;
    QCentroCosto.Sql.Clear;
    QCentroCosto.Sql.Add('Select * From Centro_Costo Order by Id_CentroCosto');
    QCentroCosto.Open;
    DataSource1.DataSet.Refresh;
end;

procedure TFrmMCentroCosto.RadioButton1Click(Sender: TObject);
begin
    QCentroCosto.Close;
    QCentroCosto.Sql.Clear;
    QCentroCosto.Sql.Add('Select * From Centro_Costo Order by Nombre');
    QCentroCosto.Open;
    DataSource1.DataSet.Refresh;
end;

procedure TFrmMCentroCosto.FormShow(Sender: TObject);
begin
  QCentroCosto.Close;
  QCentroCosto.Open;
end;

procedure TFrmMCentroCosto.EPatronChange(Sender: TObject);
begin
  QCentroCosto.Filtered:=True;
  QCentroCosto.Filter:='Nombre='+#39+EPatron.Text+'*'+#39;
end;

procedure TFrmMCentroCosto.EPatronKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (Key = VK_RETURN) then
     sgrid.SetFocus;
end;

procedure TFrmMCentroCosto.EPatronExit(Sender: TObject);
begin
   if EPatron.Text <> '' then
    begin
      QCentroCosto.Filtered:=True;
      QCentroCosto.Filter:='Nombre='+#39+EPatron.Text+'*'+#39;
    end
   else
      QCentroCosto.Filtered:=False;
end;

end.
