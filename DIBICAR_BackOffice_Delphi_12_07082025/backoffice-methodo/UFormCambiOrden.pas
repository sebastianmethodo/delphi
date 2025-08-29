unit UFormCambiOrden;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Db, shared;

type
  TFormCambiOrden = class(TForm)
    GroupBox1: TGroupBox;
    Articulo: TLabel;
    Orden: TLabel;
    Prov: TLabel;
    Label1: TLabel;
    Pinicial: TEdit;
    Label2: TLabel;
    CInicial: TEdit;
    Label3: TLabel;
    Unidad: TEdit;
    Label4: TLabel;
    Label5: TLabel;
    Pfinal: TEdit;
    Cfinal: TEdit;
    BAceptar: TButton;
    BCancelar: TButton;
    ID_guia: TEdit;
    Button1: TButton;
    procedure FormActivate(Sender: TObject);
    procedure BAceptarClick(Sender: TObject);
    procedure BCancelarClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormCambiOrden: TFormCambiOrden;

implementation

uses   UFormEOrd, DmBD;

{$R *.DFM}

procedure TFormCambiOrden.FormActivate(Sender: TObject);
begin

     articulo.Caption:= 'Modificaciones a Artículo '
     + FormEOrd.qSS_QArtNombre.asstring;
     orden.Caption:= 'De la Orden N° ' + FormEOrd.Orden.Text;
     prov.Caption:= 'Proveedor '+ FormEOrd.Prov.Text;
     Pinicial.text:= FormEOrd.qSS_QArtprecio.AsString;
     pinicial.Enabled:=False;
     Cinicial.Text:= FormEOrd.qSS_QArtCantidad.AsString;
     Cinicial.Enabled:=false;
     unidad.Text:=FormEOrd.qSS_QArtunidad.AsString;
     unidad.Enabled:=false;
     pfinal.Text:=FormEOrd.qSS_QArtprecio.AsString;
     Cfinal.Text:=FormEOrd.qSS_QArtCantidad.AsString;

end;

procedure TFormCambiOrden.BAceptarClick(Sender: TObject);
var
coma:string;
i,code:integer;
begin

       Coma:=char(39);
       pfinal.text:=s2sn(pfinal.text);
       cfinal.text:=s2sn(cfinal.text);
       if (not isnumber(cfinal.text)) or (not isnumber(pfinal.text)) then begin
       showmessage('Debe ingresar valores númericos como Precio y Cantidad');
       exit;
       end;
       if cfinal.Text = '0' then
       begin
            cfinal.Text:= cinicial.Text;
       end;

       if cfinal.Text='' then
       begin
          cfinal.Text:=cinicial.Text;
       end;
       if (StrToFloat(Cfinal.Text) = StrTofloat(CInicial.Text))
       and (StrTofloat(Pfinal.Text)=StrToFloat(Pinicial.Text)) then
       begin
            ModalResult:=1;
            exit;
       end;

       ModuloBD.qSS_qinserta.sql.Clear;
       ModuloBD.qSS_Qinserta.sql.Add('Insert into Modguia(id_Guia,Id_proveedor,'
       + 'id_articulo,nombre,Pinicial,pfinal,cinicial,cfinal,ucompra,fecha) values('
       + coma + ID_guia.Text + coma           + ','
       + FormEOrd.qSS_QArtId_proveedor.AsString         + ','
       + FormEOrd.qSS_QArtId_articulo.AsString          + ','
       + coma + FormEOrd.qSS_QArtNombre.AsString + coma + ','
       + coma + Pinicial.Text                   + coma + ','
       + coma + Pfinal.Text                     + coma + ','
       + coma + Cinicial.Text                   + coma + ','
       + coma + Cfinal.Text                     + coma + ','
       + coma + unidad.Text                     + coma + ','
       + coma + datetostr(date)                 + coma + ')');
       ModuloBD.qSS_qinserta.ExecSQL;
       FormEOrd.Marca.Text:='M';
       ModuloBD.qSS_QMod.close;
       ModuloBD.qSS_qmod.open;
       Pfinal.Clear;
       Cfinal.Clear;
       ID_guia.Clear;
       modalresult:=1;
       ModuloBD.qSS_QInserta.close;

end;

procedure TFormCambiOrden.BCancelarClick(Sender: TObject);
begin
     Modalresult:=1;
     ModuloBD.qSS_QInserta.close;
end;



procedure TFormCambiOrden.Button1Click(Sender: TObject);
begin
Application.HelpJump('orden_de_compra');
end;

end.
