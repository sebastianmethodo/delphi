unit UFrmFacGuia;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Grids, DBGrids, StdCtrls, ComCtrls, Data.Win.ADODB;

type
  TFrmFacGuia = class(TForm)
    DBguia: TDBGrid;
    Dguia: TDataSource;
    BSalir: TButton;
    GroupBox1: TGroupBox;
    LFact: TLabel;
    Lguia: TLabel;
    Prov: TLabel;
    provee: TEdit;
    Fac: TEdit;
    Guia: TEdit;
    Label5: TLabel;
    Codigo: TEdit;
    Label10: TLabel;
    Erut: TEdit;
    Label11: TLabel;
    Dv: TEdit;
    Label12: TLabel;
    Mfecha: TDateTimePicker;
    Hola: TButton;
    Label1: TLabel;
    lbl_Total: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    LblTotalDesctos: TLabel;
    LblTotalRecargos: TLabel;
    LblTotalNeto: TLabel;
    Label6: TLabel;
    totalflete: TLabel;
    Label7: TLabel;
    qSS_QGuia: TADOQuery;
    qSS_QGuiaid_guia: TIntegerField;
    qSS_QGuianombre: TWideStringField;
    qSS_QGuiacantidad2: TFloatField;
    qSS_QGuiaprecio2: TFloatField;
    qSS_QGuiaabrev: TWideStringField;
    qSS_QGuiaCOLUMN1: TFloatField;
    qSS_QGuiafleteunit: TBCDField;
    qSS_QGuiaCOLUMN2: TFloatField;
    qSS_QGuiadesc_monto: TBCDField;
    qSS_QGuiarecargo_monto: TBCDField;
    procedure FormActivate(Sender: TObject);
    procedure BSalirClick(Sender: TObject);
    procedure HolaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFacGuia: TFrmFacGuia;

implementation

uses UFrmEdFactura,UFrmAyuda;

{$R *.DFM}

   procedure TFrmFacGuia.FormActivate(Sender: TObject);
var
coma,rut,nombre:string;
RutAux:String;
vRut,dvRut:array[0..9] of Char;
 i:integer;
   sum:real;

begin
     MFecha.Date:=FrmEdFactura.qSS_QFacFecha.AsDateTime;
     ERut.text:=FrmEdFactura.qSS_QFacrut.AsString;
     Dv.Text:=FrmEdFactura.qSS_QFacdv.AsString;
     Codigo.Text:=FrmEdFactura.qSS_QFacid_proveedor.AsString;

     Guia.text:=FrmEdFactura.qSS_QFacNguia.asstring;
     Fac.text:=FrmEdFactura.qSS_QFacNFactura.asstring;
     Provee.text:=FrmEdFactura.qSS_QFacNombre.asstring;

     qSS_QGuia.close;
     qSS_QGuia.Parameters[0].Value:=FrmEdFactura.qSS_QFacId_guia.AsInteger;

     qSS_QGuia.open;
     lfact.Caption:= 'Factura N°';
     fac.Enabled:=false;
     lguia.Caption:= 'Guía N° ';
     guia.Enabled:=false;
     prov.Caption:='Proveedor ';


  sum:=0;

  DBGuia.DataSource.DataSet.First;
  While not DBGuia.DataSource.DataSet.eof do begin
    sum:=sum + DBGuia.DataSource.DataSet.Fields[5].Asfloat;
    DBGuia.DataSource.DataSet.Next;
  end;
  lbl_total.caption:=Format('%12.0f',[sum]);
  LblTotalNeto.Caption:=Format('%12.0f',[sum - StrToFloat(LblTotalDesctos.Caption) + StrToFloat(LblTotalRecargos.Caption)+StrToFloat(totalflete.Caption)]);


end;

procedure TFrmFacGuia.BSalirClick(Sender: TObject);
begin
      modalresult:=1;
end;

procedure TFrmFacGuia.HolaClick(Sender: TObject);
begin
//Application.HelpJump('guia_despacho');
  Application.CreateForm(TFrmAyuda,FrmAyuda);
  FrmAyuda.ShowModal;
  FrmAyuda.BringToFront;
  FrmAyuda.Destroy;
end;

end.
