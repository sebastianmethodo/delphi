unit UFrmBgrupart;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Mask, Db,  DmBD, Data.Win.ADODB;

type
  TFrmBgrupart = class(TForm)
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
    tSSarticulo: TADOTable;
    tSSarticuloID_ARTICULO: TAutoIncField;
    tSSarticuloNOMBRE: TWideStringField;
    tSSarticuloprecio: TBCDField;
    tSSarticuloSINICIAL: TFloatField;
    tSSarticuloSMIN: TFloatField;
    tSSarticuloSMAX: TFloatField;
    tSSarticuloID_BODEGA: TIntegerField;
    tSSarticuloID_GRUPO: TIntegerField;
    tSSarticuloDESCRIPCION: TWideStringField;
    tSSarticuloSFINAL: TFloatField;
    tSSarticuloPERIODO: TIntegerField;
    tSSarticuloMARCA: TIntegerField;
    tSSarticuloIMPUESTO1: TFloatField;
    tSSarticuloIMPUESTO2: TFloatField;
    tSSarticuloactivo: TIntegerField;
    tSSarticuloULTPRECIO: TFloatField;
    tSSarticuloID_RECETA: TIntegerField;
    tSSarticulocostoini: TBCDField;
    tSSarticulocostoini_anterior: TBCDField;
    tSSarticuloid_artpadre: TIntegerField;
    tSSarticuloCODIGO_BARRA_UCOMPRA: TWideStringField;
    tSSarticuloCODIGO_BARRA_UINVENTARIO: TWideStringField;
    tSSarticuloDIAS_REFRIGERADO: TIntegerField;
    tSSarticuloDIAS_DESCONGELACION: TIntegerField;
    tSSarticuloDIAS_CONGELACION: TIntegerField;
    tSSarticuloDIAS_SECO: TIntegerField;
    tSSarticulocodigo_softland: TWideStringField;
    tSSarticuloflete: TBCDField;
    tSSarticuloTRANSFORMADO: TIntegerField;
    tSSarticuloreduce_imp: TIntegerField;
    tSSarticuloSUBIDA_CLOUD: TIntegerField;
    tSSarticuloELIMINADO: TIntegerField;
    tSSarticuloDIAS_VENCIMIENTO: TIntegerField;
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
  FrmBgrupart: TFrmBgrupart;

implementation
uses UFrmMGrupoArt;
{$R *.DFM}

procedure TFrmBgrupart.BorrarClick(Sender: TObject);
begin
tSSarticulo.first;
while (not tSSarticulo.eof) do
  begin
  tSSarticulo.edit;
  if tSSarticuloid_grupo.value=strtoint(edit1.text)then tSSarticuloid_grupo.value:=strtoint(dbedit1.text);
  tSSarticulo.next;
  end;
close;
end;

procedure TFrmBgrupart.CancelarClick(Sender: TObject);
begin
frmmgrupoart.tSSgrupart.Append;
frmmgrupoart.tSSgrupartid_grupo.value:=strtoint(edit1.text);
frmmgrupoart.tSSgrupartnombre.value:=edit2.text;
frmmgrupoart.tSSgrupartdescripcion.value:=edit3.text;
frmmgrupoart.tSSgrupart.post;
close;
end;

procedure TFrmBgrupart.FormActivate(Sender: TObject);
begin
tSSarticulo.open;
 tSSarticulo.first;
while (not tSSarticulo.eof)do
begin
 if tSSarticuloid_grupo.value=strtoint(edit1.text) then
   begin
   GroupBox2.visible:=true;
   dbedit1.Visible:=true;
   dbedit2.visible:=true;
   dblookupCombobox1.visible:=true;
   label4.visible:=true;
   label5.visible:=true;
   label6.visible:=true;
   end;
 tSSarticulo.Next;
end;
 tSSarticulo.first;

end;

procedure TFrmBgrupart.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
tSSarticulo.close;
end;


procedure TFrmBgrupart.Button2Click(Sender: TObject);
begin
Application.HelpJump('grupos_art_culos');
end;

end.
