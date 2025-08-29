unit UFrmgrupart;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, shared, Vcl.ExtCtrls, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmgrupart = class(TForm)
    Grabar: TcxButton;
    Cancelar: TcxButton;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    cbGmayor: TComboBox;
    cbGmayorArt: TComboBox;
    Label5: TLabel;
    Txt_MayorArt: TEdit;
    Label6: TLabel;
    DBEdit4: TDBEdit;
    procedure CancelarClick(Sender: TObject);
    procedure GrabarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    function Text2BD(S:String):String;
    procedure DBEdit2Exit(Sender: TObject);
    procedure DBEdit3Exit(Sender: TObject);
    procedure Edit4KeyPress(Sender: TObject; var Key: Char);
    procedure DBEdit4KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Frmgrupart: TFrmgrupart;

implementation
uses UFrmMGrupoArt, DmBD, Main;
{$R *.DFM}

procedure TFrmgrupart.CancelarClick(Sender: TObject);
begin
UFrmMGrupoArt.FrmMgrupoart.tSSgrupart.cancel;
close;
end;

procedure TFrmgrupart.GrabarClick(Sender: TObject);
var
  s,id_grupoMayor,id_gMayorArt:string;
  IdTurno:integer;
  id_operador:string;
begin

   if (trim(cbGmayorArt.Text)='') or (trim(DBEdit2.Text)='') then begin

      showmessage('Faltan Datos.');
      exit;

   end;

   s := 'select * from GMayor_Art where nombre='''+cbgMAyorArt.text+'''';

   PQueryADO(ModuloBD.qSS,s,'o','Grupo Mayor');

   id_gMayorArt  := ModuloBD.qSS.fieldbyname('id_gMayor_Art').asString;
   id_grupoMayor := ModuloBD.qSS.fieldbyname('id_grupoMayor').asString;

   UFrmMGrupoArt.FrmMgrupoart.tSSgrupartNombre.AsString:=DBEdit2.Text;
   UFrmMGrupoArt.FrmMgrupoart.tSSgrupartDescripcion.AsString:=DBEdit3.Text;
   UFrmMGrupoArt.FrmMgrupoart.tSSgrupartcodigo_softland.AsString:=DBEdit4.Text;
   FrmMgrupoart.tSSgrupartId_grupoMayor.AsString:=id_grupoMayor;
   FrmMgrupoart.tSSgrupartid_gMayor_Art.AsString:=id_gMayorArt;


   if StrToInt(id_grupoMayor) = 0 then begin
       ShowMessage('Existe un problema en la configuración del Mayor Articulo.'+CHR(13)
                   +'Posiblemente no este asociado el Grupo Mayor.');
       Exit;
   end;
   UFrmMGrupoArt.FrmMgrupoart.tSSgrupart.post;

   FormatSettings.DateSeparator:='-';
   FormatSettings.ShortDateFormat:='yyyy-mm-dd';

   s:='select * from operador where login='''+mainform.login+'''';
   PQueryADO(ModuloBD.qSS,s,'o','');
   id_operador:=ModuloBD.qSS.fieldbyname('id_operador').asstring;

   IdTurno:=FnSelectTurno;
   if GetIP(Host, IP, Err) then
      IP:=IP
   else
      IP:='';
   s:='INSERT INTO operador_transaccion (ID_OPERADOR,LOGIN,ID_TIPO_REGISTRO,N_REGISTRO,'
        +'FECHA,OBSERVACION,HORA,turno,NUMERO_IP) VALUES ('
        +id_operador+','
        +''''+mainform.login+''','
        +'82,' {TIPO_REGISTRO}
        +''''+DBEdit1.Text+''','
        +''''+FechaBD(date)+''','
        +'''El operador editó el grupo artículo '+DBEdit2.Text+''','
        +''''+TimeToStr(time)+''','
        +IntToStr(IdTurno)+','
        +''''+IP+''')';
   PQueryADO(ModuloBD.qSS,s,'e','');


   close;

end;

procedure TFrmgrupart.Edit4KeyPress(Sender: TObject; var Key: Char);
begin
IF NOT (Key in['a'..'z','A'..'Z','0'..'9','_','-',#8])THEN
   key := #0;

end;

procedure TFrmgrupart.FormActivate(Sender: TObject);
var s:string;
begin
// DBEdit1.DataSource:=FrmMGrupoArt.DataSource1;
// DBEdit2.DataSource:=FrmMGrupoArt.DataSource1;
// DBEdit3.DataSource:=FrmMGrupoArt.DataSource1;

 if (FrmmGrupoArt.tSSgrupartId_grupoMayor.asString<>'') then
 begin
    s:='select * from GrupoMayor where id_grupoMAyor='+FrmmGrupoArt.tSSgrupartId_grupoMayor.asString;
    PQueryADO(ModuloBD.qSS,s,'o','Grupo Mayor');
    cbGmayor.itemindex:=cbGmayor.Items.IndexOf(moduloBD.qSS.fieldbyname('nombre').asString);
 end
 else
    cbGmayor.itemindex:=-1;

 if (FrmmGrupoArt.tSSgrupartId_gMayor_Art.asString<>'') then
 begin
    s:='select * from GMayor_Art where id_gMAyor_Art='+FrmmGrupoArt.tSSgrupartId_gMayor_Art.asString ;
    PQueryADO(ModuloBD.qSS,s,'o','Grupo Mayor');
    cbGmayorArt.itemindex:=cbGmayorArt.Items.IndexOf(moduloBD.qSS.fieldbyname('nombre').asString);
 end
 else
    cbGmayorArt.itemindex:=-1;

 DBEdit2.SetFocus;   
end;


procedure TFrmgrupart.FormCreate(Sender: TObject);
begin
llenarcombo(cbGmayor,'GrupoMayor','nombre');
llenarcombo(cbGmayorart,'GMayor_Art','nombre');
end;

function TFrmgrupart.Text2BD(S:String):String;
var
  I,Largo:Integer;
  M:Char;
  Palabra:String;
begin
   Palabra:='';
   I:=1;
   Largo:=Length(S);
   while (I <= Largo) do
    begin
      M:=S[I];
      if ((((Ord(M)>=33) and (Ord(M)<=41) and (Ord(M)<>37)) or ((Ord(M)>=58) and (Ord(M)<=64))) or (((Ord(M)>=91) and (Ord(M)<=96)) or ((M='¿') or (M='¡'))) or
         (((Ord(M)>=123) and (Ord(M)<=163)) or ((Ord(M)>=166) and (Ord(M)<=208)))) or ((((Ord(M)>=210) and (Ord(M)<=240)) or ((Ord(M)>=242) and (Ord(M)<=254)))) then
        begin
           Palabra:=M+Palabra;
           Delete(S,I,1); //Borra del String S, la Posicion I un caracter
           Dec(Largo);  //Disminuye el Tamaño(Cifra) del String S
        end
       else
        Inc(I);
    end;

   Text2BD:=S;
end;

procedure TFrmgrupart.DBEdit2Exit(Sender: TObject);
begin
    DBEdit2.Text:=Trim(Text2BD(dbeDIT2.Text));
end;

procedure TFrmgrupart.DBEdit3Exit(Sender: TObject);
begin
  Dbedit3.Text:=trim(text2bd(dbedit3.Text));
end;

procedure TFrmgrupart.DBEdit4KeyPress(Sender: TObject; var Key: Char);
begin
IF NOT (Key in['a'..'z','A'..'Z','0'..'9','_','-',#8])THEN
   key := #0;
end;

end.
