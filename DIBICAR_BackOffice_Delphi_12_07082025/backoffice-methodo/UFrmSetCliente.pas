unit UFrmSetCliente;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls,shared;

type
  TFrmSetCliente = class(TForm)
    Button1: TButton;
    Button2: TButton;
    cbcliente: TComboBox;
    Label1: TLabel;
    Label2: TLabel;
    txt_prox_guia: TEdit;
    Button3: TButton;
    Lbl_GuiaElectronica: TLabel;
    LblObservacion: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmSetCliente: TFrmSetCliente;

implementation

uses DmBD;

{$R *.DFM}

procedure TFrmSetCliente.FormCreate(Sender: TObject);
var
  squery,s:string;

begin

   LlenarCombo(Cbcliente,'Clientes where tipo=''Persona'' or Tipo=''Empresa'' order by nombre','Nombre');

   if not(USA_GUIA_ELECTRONICA) then begin

      squery:='select correlativo from tipo_docto where documento =''GUIA-'+NombrePC+'''';

      PQueryADO(ModuloBD.qSS3,squery,'o','Transferencia: buscando prox guia');

      if not ModuloBD.qSS3.eof then begin

         if   trim(ModuloBD.qSS3.fieldbyname('correlativo').asstring)<>''
         then txt_prox_guia.Text:=ModuloBD.qSS3.fieldbyname('correlativo').asstring
         else txt_prox_guia.text:='1';

      end
      else txt_prox_guia.text:='1';

   end;

end;

procedure TFrmSetCliente.Button1Click(Sender: TObject);
var squery:string;
    code,i:integer;
begin

   val(txt_prox_guia.text,i,code);

   if code = 0 then begin

      squery:='update tipo_docto set correlativo='''+txt_prox_guia.text+''' where documento =''GUIA-'+NombrePC+'''';
      PQueryADO(ModuloBD.qSS3,squery,'e','Transferencia: buscando prox guia');

      squery:='select id_cliente from clientes where nombre='''+cbcliente.text+'''';
      PQueryADO(ModuloBD.qSS3,squery,'o','Transferencia: bodega destino');

      FrmsetCliente.ModalResult:=ModuloBD.qSS3.fieldbyname('id_cliente').asInteger;

   end;

end;

procedure TFrmSetCliente.Button2Click(Sender: TObject);
begin
   FrmsetCliente.ModalResult:=-1;
end;

procedure TFrmSetCliente.Button3Click(Sender: TObject);
begin
   FrmsetCliente.ModalResult:=-2;
end;

end.
