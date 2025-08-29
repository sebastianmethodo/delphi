unit UFrmBCentroIngreso;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Mask, Db, DBTables;

type
  TFrmBCentroIngreso = class(TForm)
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    Borrar: TButton;
    Cancelar: TButton;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    DBEdit1: TDBEdit;
    DBLookupComboBox1: TDBLookupComboBox;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    CingrBod: TTable;
    DataSource1: TDataSource;
    CingrBodId_CentroIngreso: TIntegerField;
    Button2: TButton;
    procedure BorrarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmBCentroIngreso: TFrmBCentroIngreso;

implementation
uses UFrmMCentroIngreso;
{$R *.DFM}

procedure TFrmBCentroIngreso.BorrarClick(Sender: TObject);
begin
CIngrBod.first;
while (not CIngrBod.eof) do
  begin
  CIngrBod.edit;
  if CIngrBodid_centroingreso.value=strtoint(edit1.text)then CIngrBodid_centroingreso.value:=strtoint(dbedit1.text);
  CIngrBod.next;
  end;
close;
end;

procedure TFrmBCentroIngreso.FormActivate(Sender: TObject);
begin
CingrBod.open;
 CIngrBod.first;
while (not CIngrBod.eof)do
begin
 if CIngrBodid_centroingreso.value=strtoint(edit1.text) then
   begin
   GroupBox2.visible:=true;
   dbedit1.Visible:=true;
   dblookupCombobox1.visible:=true;
   label4.visible:=true;
   label5.visible:=true;
   end;
 CIngrBod.Next;
end;
 CIngrBod.first;

end;

procedure TFrmBCentroIngreso.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
CingrBod.close;
end;


procedure TFrmBCentroIngreso.Button2Click(Sender: TObject);
begin
Application.HelpJump('centro_ingreso');
end;

end.
