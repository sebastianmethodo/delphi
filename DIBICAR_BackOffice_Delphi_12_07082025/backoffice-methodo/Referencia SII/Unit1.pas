unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Grids, Vcl.DBGrids, Data.DB,
  Bde.DBTables, Vcl.StdCtrls;

type
  TFrmReferenciaSii = class(TForm)
    Query1: TQuery;
    DataSource1: TDataSource;
    Database1: TDatabase;
    GroupBox1: TGroupBox;
    DBGrid1: TDBGrid;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmReferenciaSii: TFrmReferenciaSii;

implementation

{$R *.dfm}

end.
