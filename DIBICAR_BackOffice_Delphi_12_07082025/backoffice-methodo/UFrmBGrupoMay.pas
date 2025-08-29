unit UFrmBGrupoMay;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Mask, Db,  DmBD, Data.Win.ADODB;

type
  TFrmBgrupmay = class(TForm)
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    Borrar: TButton;
    Cancelar: TButton;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    DBLookupComboBox1: TDBLookupComboBox;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    DataSource1: TDataSource;
    Button2: TButton;
    tSSfamilia: TADOTable;
    tSSfamiliaID_FAMILIA: TIntegerField;
    tSSfamiliaNOMBRE: TWideStringField;
    tSSfamiliaDESCRIPCION: TWideStringField;
    tSSfamiliaCLASE: TIntegerField;
    tSSfamiliaFAMBASE: TIntegerField;
    tSSfamiliaFAMREQ: TIntegerField;
    tSSfamiliaID_GRUPOMAYOR: TIntegerField;
    tSSfamiliaID_GRUPOREPORTE: TIntegerField;
    tSSfamiliaMAX_DESCUENTO: TLargeintField;
    tSSfamiliaEXENTA: TIntegerField;
    tSSfamiliaHAPPYHOUR: TIntegerField;
    tSSfamiliaMAXREQ: TIntegerField;
    tSSfamiliaAGRUPA_PRODUCTOS: TIntegerField;
    tSSfamiliaCENTRO_COSTO: TWideStringField;
    tSSfamiliaEXTRA: TIntegerField;
    tSSfamiliaFAMILIA_PRINCIPAL_VC: TIntegerField;
    tSSfamiliaID_COCINERO: TIntegerField;
    tSSfamiliaACCESORIOS_DELY: TIntegerField;
    tSSfamiliaDESPACHO_DELY: TIntegerField;
    tSSfamiliaIMPRIME_HORA_PRECUENTA: TIntegerField;
    tSSfamiliaPROPINA_COMPANIA: TIntegerField;
    tSSfamiliaFAMILIA_COVER: TIntegerField;
    tSSfamiliatablet: TIntegerField;
    tSSfamiliaprioridad: TIntegerField;
    tSSfamiliaSUBIDA_CLOUD: TIntegerField;
    tSSfamiliaACTIVO: TIntegerField;
    tSSfamiliaELIMINADO: TIntegerField;
    procedure BorrarClick(Sender: TObject);
    procedure CancelarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmBgrupmay: TFrmBgrupmay;

implementation
uses UfrmMGrupomay;
{$R *.DFM}

procedure TFrmBgrupmay.BorrarClick(Sender: TObject);
begin
tSSfamilia.first;
while (not tSSfamilia.eof) do
  begin
  tSSfamilia.edit;
  if tSSfamiliaid_grupomayor.value=strtoint(edit1.text)then tSSfamiliaid_grupomayor.value:=strtoint(dbedit1.text);
  tSSfamilia.next;
  end;
close;
end;

procedure TFrmBgrupmay.CancelarClick(Sender: TObject);
begin
frmmgrupomay.tSSgrupmay.Append;
frmmgrupomay.tSSgrupmayid_grupomayor.value:=strtoint(edit1.text);
frmmgrupomay.tSSgrupmaynombre.value:=edit2.text;
frmmgrupomay.tSSgrupmaydescripcion.value:=edit3.text;
frmmgrupomay.tSSgrupmay.post;
close;
end;

procedure TFrmBgrupmay.FormActivate(Sender: TObject);
begin
tSSfamilia.open;
 tSSfamilia.first;
while (not tSSfamilia.eof)do
begin
 if tSSfamiliaid_grupomayor.value=strtoint(edit1.text) then
   begin
   GroupBox2.visible:=true;
   dbedit1.Visible:=true;
   dbedit2.visible:=true;
   dblookupCombobox1.visible:=true;
   label4.visible:=true;
   label5.visible:=true;
   label6.visible:=true;
   end;
 tSSfamilia.Next;
end;
 tSSfamilia.first;

end;

procedure TFrmBgrupmay.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
tSSfamilia.close;
end;


procedure TFrmBgrupmay.Button2Click(Sender: TObject);
begin
Application.HelpJump('grupos_mayores');
end;

end.
