unit UFrmBBodega;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Mask, Db,  shared, Data.Win.ADODB, DmBD;

type
  TFrmBBodega = class(TForm)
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
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    DataSource1: TDataSource;
    DBLookupComboBox1: TDBLookupComboBox;
    Button2: TButton;
    tSSstock: TADOTable;
    tSSstockID_BODEGA: TIntegerField;
    tSSstockID_ARTICULO: TIntegerField;
    tSSstockcantidad: TBCDField;
    tSSstockUNID: TWideStringField;
    tSSstockNOMBRE: TWideStringField;
    tSSstockSECUENCIA: TIntegerField;
    tSSstockID_SUBRECETA: TIntegerField;
    tSSstockstockini: TBCDField;
    tSSstockcostoini: TBCDField;
    tSSstockSUBIDA_CLOUD: TIntegerField;
    tSSstockSMIN: TFloatField;
    tSSstockSMAX: TFloatField;
    tSSstockSQUIEBRE: TFloatField;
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
  FrmBBodega: TFrmBBodega;
  max:integer;
implementation
uses UFrmMBodega;
{$R *.DFM}

procedure TFrmBBodega.BorrarClick(Sender: TObject);
var
id:integer;
s:string;
begin
  If trim(DBLookupComboBox1.Text)='' then begin
    showmessage('Debe seleccionar una bodega.');
    exit;
  end;

 // RespaldarTabla('stock_bodega');

  s:='SELECT id_bodega,id_articulo,cantidad,nombre,unid FROM stock_bodega WHERE id_bodega='''+Edit1.text+'''';
  PQueryADO(ModuloBD.qSS,s,'o','borrando bodega');
  While not ModuloBD.qSS.eof do begin
    s:= ' SELECT * FROM stock_bodega '
       +' WHERE id_bodega='''+DBEdit1.text+''' AND '
       +' id_articulo='''+ModuloBD.qSS.fieldbyname('id_articulo').asstring+'''';
    PQueryADO(ModuloBD.qSS2,s,'o','borrando bodega');

    If ModuloBD.qSS2.eof then begin
      s:= ' INSERT INTO stock_bodega (id_bodega,id_articulo,cantidad,nombre,unid) VALUES ('
           +''''+Dbedit1.text+''','
           +''''+ModuloBD.qSS.fieldbyname('id_articulo').asstring+''','
           +''''+ModuloBD.qSS.fieldbyname('cantidad').asstring+''','
           +''''+ModuloBD.qSS.fieldbyname('nombre').asstring+''','
           +''''+ModuloBD.qSS.fieldbyname('unid').asstring+''')';
      PQueryADO(ModuloBD.qSS2,s,'e','borrando bodega');
    end else begin
      s:= ' UPDATE stock_bodega SET subida_cloud=0, '
           +' cantidad=cantidad+'+ModuloBD.qSS.fieldbyname('cantidad').asstring
           +' WHERE id_bodega='''+DBEdit1.text+''' AND id_articulo='''+ModuloBD.qSS.fieldbyname('id_articulo').asstring+'''';
      PQueryADO(ModuloBD.qSS2,s,'e','borrando bodega');

      s:= ' DELETE FROM stock_bodega '
           +' WHERE id_bodega='''+Edit1.text+''' AND id_articulo='''+ModuloBD.qSS.fieldbyname('id_articulo').asstring+'''';
      PQueryADO(ModuloBD.qSS2,s,'e','borrando bodega');
    end;

    ModuloBD.qSS.next;
  end;

  s:= ' DELETE FROM stock_bodega '
     +' WHERE id_bodega='''+Edit1.text+'''';
  PQueryADO(ModuloBD.qSS2,s,'e','borrando bodega');
  
  FrmBBodega.close;


end;

procedure TFrmBBodega.CancelarClick(Sender: TObject);
begin
frmmbodega.tSSbodega.Append;
frmmbodega.tSSbodegaid_bodega.value:=strtoint(edit1.text);
frmmbodega.tSSbodeganombre.value:=edit2.text;
frmmbodega.tSSbodegadescripcion.value:=edit3.text;
frmmbodega.tSSbodega.post;
close;
end;
procedure TFrmBBodega.FormActivate(Sender: TObject);
begin
tSSstock.open;

//dbedit1.Enabled:=true;
tSSstock.Filter:='id_bodega='+edit1.text;
tSSstock.Filtered:=true;
 if ((not tSSstock.eof)and(not UFrmMBodega.FrmMbodega.tSSbodega.eof)) then
   begin
   GroupBox2.visible:=true;
   dbedit1.Visible:=true;
   dbedit2.visible:=true;
   dblookupCombobox1.visible:=true;
   label4.visible:=true;
   label5.visible:=true;
   label6.visible:=true;
   end;
   max:=0;
   tSSstock.Filter:='id_bodega='+dbedit1.Text;
   tSSstock.Filtered:=true;
   tSSstock.open;
   tSSstock.First;
   while not tSSstock.EOF do
   begin
   if max<tSSstockSecuencia.Value then max:=tSSstockSecuencia.Value;
   tSSstock.Next;
   end;
end;


procedure TFrmBBodega.FormClose(Sender: TObject; var Action: TCloseAction);
begin
ModuloBD.qSS_query1.Close;
tSSstock.close;
end;


procedure TFrmBBodega.Button2Click(Sender: TObject);
begin
Application.HelpJump('bodegas');
end;

end.
