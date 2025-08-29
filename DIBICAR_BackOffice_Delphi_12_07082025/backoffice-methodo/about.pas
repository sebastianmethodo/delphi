unit About;

interface

uses Windows, Classes, Graphics, Forms, Controls, StdCtrls,
  Buttons, ExtCtrls, jpeg, Vcl.Imaging.pngimage, Main, Vcl.Grids, Vcl.DBGrids,
  Data.DB,  Vcl.DBCtrls, Data.Win.ADODB;

type
  TAboutBox = class(TForm)
    Panel1: TPanel;
    DBGrid1: TDBGrid;
    Image1: TImage;
    DBImage1: TDBImage;
    DataSource1: TDataSource;
    DataVersion: TDataSource;
    OKButton: TButton;
    Label1: TLabel;
    Table1: TADOTable;
    Table1ID_CONF: TIntegerField;
    Table1RUT: TStringField;
    Table1NOMBRE: TStringField;
    Table1DIRECCION: TStringField;
    Table1TELEFONO: TStringField;
    Table1FAX: TStringField;
    Table1email: TStringField;
    Table1LOGO: TBlobField;
    Table1RUTCONTACTO: TStringField;
    Table1CONTACTO: TStringField;
    Table1TEL_CONTACTO: TStringField;
    Table1OBSERVACION: TStringField;
    Table1DIAFISCAL: TDateField;
    Table1COMISION: TFloatField;
    Table1IVA: TFloatField;
    Table1COMUNA: TStringField;
    Table1CIUDAD: TStringField;
    qSS_VM: TADOQuery;
    qSS_VMNOMBRE_PC: TStringField;
    qSS_VMBACKCLIENTES: TWideStringField;
    qSS_VMBACKOFFICE: TWideStringField;
    qSS_VMBACKREPORTES: TWideStringField;
    qSS_VMPDV: TWideStringField;
    qSS_VMPDVFF: TWideStringField;
    qSS_VMTABLET: TWideStringField;
    qSS_VMAPK: TWideStringField;
    qSS_VMSERVICIO_CLOUD: TWideStringField;
    qSS_VMSUBIDA_CLOUD: TIntegerField;
    qSS_VMID: TAutoIncField;
    qSS_VMTIMEZONE: TWideStringField;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  AboutBox: TAboutBox;

implementation

{$R *.DFM}

procedure TAboutBox.FormShow(Sender: TObject);
begin
  if not Table1.Active then
    Table1.Active := True;
  if not qSS_VM.Active then
    qSS_VM.Active := True;
end;

end.
