unit UFrmgrupart;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls,shared;

type
  TFrmgrupart = class(TForm)
    Grabar: TButton;
    Cancelar: TButton;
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
    procedure CancelarClick(Sender: TObject);
    procedure GrabarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    function Text2BD(S:String):String;
    procedure DBEdit2Exit(Sender: TObject);
    procedure DBEdit3Exit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Frmgrupart: TFrmgrupart;

implementation
uses UFrmMGrupoArt, DmBD;
{$R *.DFM}

procedure TFrmgrupart.CancelarClick(Sender: TObject);
begin
UFrmMGrupoArt.FrmMgrupoart.grupart.cancel;
close;
end;

procedure TFrmgrupart.GrabarClick(Sender: TObject);
var
  s,id_grupoMayor,id_gMayorArt:string;
begin
  If (trim(cbGmayorArt.Text)='') or (trim(DBEdit2.Text)='') then begin
      showmessage('Faltan Datos.');
      exit;
  end;

  {
  s:='select id_grupoMayor from GrupoMayor where nombre="'+cbgMAyor.text+'"';
  PQuery(ModuloBD.qvacia,s,'o','Grupo Mayor');
  id_grupoMayor:=ModuloBD.qvacia.fieldbyname('id_grupoMayor').asString;
  }

  s:='select * from GMayor_Art where nombre="'+cbgMAyorArt.text+'"';
  PQuery(ModuloBD.qvacia,s,'o','Grupo Mayor');
  id_gMayorArt:=ModuloBD.qvacia.fieldbyname('id_gMayor_Art').asString;
  id_grupoMayor:=ModuloBD.qvacia.fieldbyname('id_grupoMayor').asString;

  UFrmMGrupoArt.FrmMgrupoart.grupartNombre.AsString:=DBEdit2.Text;
  UFrmMGrupoArt.FrmMgrupoart.grupartDescripcion.AsString:=DBEdit3.Text;
  FrmMgrupoart.grupartId_grupoMayor.AsString:=id_grupoMayor;
  FrmMgrupoart.grupartid_gMayor_Art.AsString:=id_gMayorArt;

  if StrToInt(id_grupoMayor) = 0 then begin
      ShowMessage('Existe un problema en la configuración del Mayor Articulo.'+CHR(13)
                  +'Posiblemente no este asociado el Grupo Mayor.');
      Exit;
  end;

  if Txt_MayorArt.Text <> id_gMayorArt then
      UFrmMGrupoArt.FrmMgrupoart.grupart.post
  else
      UFrmMGrupoArt.FrmMgrupoart.grupart.cancel;
      
  close;
end;

procedure TFrmgrupart.FormActivate(Sender: TObject);
var s:string;
begin
// DBEdit1.DataSource:=FrmMGrupoArt.DataSource1;
// DBEdit2.DataSource:=FrmMGrupoArt.DataSource1;
// DBEdit3.DataSource:=FrmMGrupoArt.DataSource1;

 if (FrmmGrupoArt.grupartId_grupoMayor.asString<>'') then
 begin
    s:='select * from GrupoMayor where id_grupoMAyor='+FrmmGrupoArt.grupartId_grupoMayor.asString;
    PQuery(ModuloBD.qvacia,s,'o','Grupo Mayor');
    cbGmayor.itemindex:=cbGmayor.Items.IndexOf(moduloBD.qVacia.fieldbyname('nombre').asString);
 end
 else
    cbGmayor.itemindex:=-1;

 if (FrmmGrupoArt.grupartId_gMayor_Art.asString<>'') then
 begin
    s:='select * from GMayor_Art where id_gMAyor_Art='+FrmmGrupoArt.grupartId_gMayor_Art.asString ;
    PQuery(ModuloBD.qvacia,s,'o','Grupo Mayor');
    cbGmayorArt.itemindex:=cbGmayorArt.Items.IndexOf(moduloBD.qVacia.fieldbyname('nombre').asString);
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

end.
