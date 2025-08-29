unit UFormEdGuia;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Db, Grids, DBGrids,  ComCtrls,shared, Data.Win.ADODB;

type
  TFormEdGuia = class(TForm)
    Dguia: TDataSource;
    DBguia: TDBGrid;
    DBMod: TDBGrid;
    DMod: TDataSource;
    Label1: TLabel;
    GroupBox1: TGroupBox;
    LOrden: TLabel;
    Lguia: TLabel;
    Label2: TLabel;
    Guia: TEdit;
    Orden: TEdit;
    BSalir: TButton;
    BAceptar: TButton;
    Prov: TLabel;
    Provee: TEdit;
    Codigo: TEdit;
    Label3: TLabel;
    Label9: TLabel;
    ERut: TEdit;
    Label6: TLabel;
    Label7: TLabel;
    Dv: TEdit;
    Fecha: TLabel;
    MFecha: TDateTimePicker;
    Button2: TButton;
    qSS_Qmod: TADOQuery;
    qSS_Qguia: TADOQuery;
    qSS_Qguiaid_articulo: TIntegerField;
    qSS_Qguiaid_proveedor: TIntegerField;
    qSS_Qguianombre: TWideStringField;
    qSS_Qguiaprecio: TFloatField;
    qSS_Qguiacantidad: TFloatField;
    qSS_QguiaUnidad: TWideStringField;
    qSS_Qguiaid_guia: TAutoIncField;
    qSS_Qmodnombre: TWideStringField;
    qSS_QmodPinicial: TWideStringField;
    qSS_Qmodpfinal: TWideStringField;
    qSS_Qmodcinicial: TWideStringField;
    qSS_Qmodcfinal: TWideStringField;
    qSS_QmodUnidad: TWideStringField;
    procedure FormActivate(Sender: TObject);
    procedure BSalirClick(Sender: TObject);
    procedure DBguiaDblClick(Sender: TObject);
    procedure BAceptarClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormEdGuia: TFormEdGuia;

implementation

uses UFormMGuia, UFormCambioguia, MAIN, DmBD;

{$R *.DFM}

procedure TFormEdGuia.FormActivate(Sender: TObject);
var
RutAux:String;
vRut,dvRut:array[0..9] of Char;
begin
     Codigo.Text:=FormMGuia.qSS_QOrdenid_proveedor.AsString;
     Codigo.Enabled:=false;
     MFecha.Date:=FormMGuia.qSS_QOrdenFecha.AsDateTime;
     ERut.text:=FormMGuia.qSS_QOrdenrut.AsString;
     ERut.Enabled:=false;
     Dv.Text:=FormMGuia.qSS_QOrdendv.AsString;
     Dv.Enabled:=false;
     prov.Caption:='Proveedor';
     provee.Text:=FormMGuia.qSS_QOrdennombre.AsString;
     provee.Enabled:=false;
     Lguia.Caption:= 'Guía N°';
     guia.Text:=FormMGuia.qSS_QOrdennguia.AsString;
     guia.Enabled:=false;
     Lorden.Caption:='Asociada a Orden N°';
     orden.Text:=FormMGuia.qSS_QOrdenid_orden.AsString;
     orden.Enabled:=false;
     qSS_Qguia.close;
     qSS_Qguia.Parameters[0].Value:= FormMGuia.qSS_QOrdenid_guia.AsInteger;
     qSS_Qguia.open;

     qSS_qmod.close;
     qSS_Qmod.Parameters[0].Value:= FormMGuia.qSS_QOrdenid_guia.AsInteger;
     qSS_Qmod.Parameters[1].Value:= FormMGuia.qSS_QOrdenId_proveedor.AsInteger;
     qSS_qmod.open;
end;

procedure TFormEdGuia.BSalirClick(Sender: TObject);
begin
     modalresult:=1;
     qSS_Qguia.close;
     qSS_Qmod.close;
end;

procedure TFormEdGuia.DBguiaDblClick(Sender: TObject);
begin
     Application.CreateForm(TFormCambioguia, FormCambioguia);
     FormCambioguia.showmodal;
     FormCambioguia.Destroy;
end;

procedure TFormEdGuia.BAceptarClick(Sender: TObject);
var id_operador:string;
id_turno:integer;
begin
          ModuloBD.qSS_Qlee1.sql.Clear;
          ModuloBD.qSS_Qlee1.sql.Add('select * from operador where login =' + #39 + mainform.login + #39);
          ModuloBD.qSS_Qlee1.open;
          id_operador:=ModuloBD.qSS_qlee1.fieldbyname('id_operador').asstring;
          FormatSettings.ShortDateFormat:='YYYY-MM-DD';
          id_turno:=FnSelectTurno;
                 if GetIP(Host, IP, Err) then
                    IP:=IP
                 ELSE
                    IP:='';
          ModuloBD.qSS_qlee1.sql.Clear;
          ModuloBD.qSS_Qlee1.sql.Add('insert into operador_transaccion'
          + '(id_operador,login,id_tipo_registro,N_registro,fecha,observacion,hora,turno,numero_ip)'
          + ' values('
          + id_operador + ','
          + #39 + MainForm.login + #39 + ','
          + IntToStr(5) + ','
          + Guia.Text + ','
          + #39 + DateToStr(date) + #39 + ','
          + #39 + ' Modificó la guia N° ' + Guia.Text + ' asociada a orden N° ' + Orden.Text
          + ' del proveedor ' + Provee.Text + #39
          + ',' + #39 + TimeToStr(time) + #39 + ','
          +IntToStr(id_turno)+','
          +''''+IP+''')'
          );
          ModuloBD.qSS_Qlee1.ExecSQL;
          modalresult:=1;
          qSS_Qmod.close;
          qSS_Qguia.close;
end;

procedure TFormEdGuia.Button2Click(Sender: TObject);
begin
Application.HelpJump('guia_despacho');
end;

end.

