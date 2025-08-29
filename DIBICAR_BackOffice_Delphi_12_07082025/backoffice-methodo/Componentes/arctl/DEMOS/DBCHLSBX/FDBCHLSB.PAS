unit FDBCHLSB;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, StdCtrls, ComCtrls, Buttons, ExtCtrls, DBCtrls,
  CheckLst, DBTables, Db, DBChLsBx;

type
  TDBCheckListBoxForm = class(TForm)
    CLBType: TDBCheckListBox;
    TbItemType: TTable;
    DSItemType: TDataSource;
    TbType: TTable;
    Database1: TDatabase;
    TbItem: TTable;
    DSItem: TDataSource;
    DBGrItem: TDBGrid;
    DBGrItemType: TDBGrid;
    DSType: TDataSource;
    DBGrType: TDBGrid;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    TbItemTypeCodItem: TIntegerField;
    TbItemTypeCodType: TIntegerField;
    TbTypeNamType: TStringField;
    TbTypeAbrType: TStringField;
    TbItemTypeNamType: TStringField;
    TbItemNamItem: TStringField;
    TbItemAbrItem: TStringField;
    TbItemPrice: TFloatField;
    TbItemCodItem: TAutoIncField;
    TbTypeCodType: TAutoIncField;
    DBNavigator1: TDBNavigator;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DBCheckListBoxForm: TDBCheckListBoxForm;

implementation

{$R *.DFM}

procedure TDBCheckListBoxForm.FormCreate(Sender: TObject);
begin
  try
    TbItem.Open;
    TbItemType.Open;
    TbType.Open;
  except
    MessageDlg('First use DBPCKDEM for unpack the tables', mtError, [mbOk], 0);
    Application.Terminate;
  end;
end;

end.
