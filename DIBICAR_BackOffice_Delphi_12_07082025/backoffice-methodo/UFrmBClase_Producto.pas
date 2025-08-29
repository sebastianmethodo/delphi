unit UFrmBClase_Producto;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Mask, Db,  DmBD, Data.Win.ADODB, Vcl.ExtCtrls, cxGraphics,
  dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmBClase_Producto = class(TForm)
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    Borrar: TcxButton;
    Cancelar: TcxButton;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    DBEdit1: TDBEdit;
    DBLookupComboBox1: TDBLookupComboBox;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    DataSource1: TDataSource;
    DBEdit2: TDBEdit;
    tSSproducto: TADOTable;
    tSSproductoID_PRODUCTO: TIntegerField;
    tSSproductonombre: TWideStringField;
    tSSproductoDESCRIPCION: TWideStringField;
    tSSproductoID_FAMILIA: TIntegerField;
    tSSproductoprecio1: TBCDField;
    tSSproductoprecio2: TBCDField;
    tSSproductoprecio3: TBCDField;
    tSSproductoID_RECETA: TIntegerField;
    tSSproductoPRODFAMREQ: TIntegerField;
    tSSproductoCLASEPRODUCTO: TIntegerField;
    tSSproductoID_PV: TIntegerField;
    tSSproductoactivo: TIntegerField;
    tSSproductoPUNTOS: TLargeintField;
    tSSproductoMAXFAMREQ: TIntegerField;
    tSSproductoTIEMPO_PREPARACION: TIntegerField;
    tSSproductoPRODUCTO_HIJO: TIntegerField;
    tSSproductoRECETA_SOFTLAND: TWideStringField;
    tSSproductoCOLOR: TWideStringField;
    tSSproductoCOCINERO: TWideStringField;
    tSSproductotablet: TIntegerField;
    tSSproductoprioridad: TIntegerField;
    tSSproductoSUBIDA_CLOUD: TIntegerField;
    tSSproductoCOSTO: TBCDField;
    tSSproductoPORCENT_DESCTO: TBCDField;
    tSSproductoELIMINADO: TIntegerField;
    tSSproductoRANCHO_HIPOCALORICO: TIntegerField;
    tSSproductoRANCHO_NORMAL: TIntegerField;
    tSSproductoRANCHO_APOYO: TIntegerField;
    tSSproductoCENTRALIZADO: TIntegerField;
    tSSproductoID_COMISION: TStringField;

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
  FrmBClase_Producto: TFrmBClase_Producto;

implementation

uses UfrmMClase_producto;

{$R *.DFM}

procedure TFrmBClase_Producto.BorrarClick(Sender: TObject);
begin
tSSProducto.first;
while (not tSSProducto.eof) do
  begin
  tSSProducto.edit;
  if TSSProductoclaseproducto.value=strtoint(edit1.text)then TSSProductoclaseproducto.value:=strtoint(dbedit1.text);
  tSSProducto.next;
  end;
close;
end;

procedure TFrmBClase_Producto.CancelarClick(Sender: TObject);
begin
{
frmMClase_producto.tSSclaseprod.Append;
frmMClase_producto.tSSclaseprodid_claseproducto.value:=strtoint(edit1.text);
frmMClase_producto.tSSclaseprodnombre.value:=edit2.text;
frmMClase_producto.tSSclaseproddescripcion.value:=edit3.text;
frmMClase_producto.tSSclaseprod.post;
close;
}
end;

procedure TFrmBClase_Producto.FormActivate(Sender: TObject);
begin
tSSproducto.Open;
 tSSProducto.first;
while (not tSSProducto.eof)do
begin
 if TSSProductoclaseproducto.value=strtoint(edit1.text) then
   begin
   GroupBox2.visible:=true;
   dbedit1.Visible:=true;
   dbedit2.visible:=true;
   dblookupCombobox1.visible:=true;
   label4.visible:=true;
   label5.visible:=true;
   label6.visible:=true;
   end;
 tSSProducto.Next;
end;
 tSSProducto.first;

end;


procedure TFrmBClase_Producto.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
tSSproducto.close;
end;


procedure TFrmBClase_Producto.Button2Click(Sender: TObject);
begin
Application.HelpJump('clase_producto');
end;

end.
