unit UFrmIngresarCentroCosto;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Db, DBTables, Mask, DBCtrls, Buttons, Grids;

type
  TFrmIngresarCentroCosto = class(TForm)
    Centro: TTable;
    CentroId_CentroCosto: TAutoIncField;
    CentroId_Cliente: TIntegerField;
    CentroNombre: TStringField;
    GroupBox1: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    Graba: TButton;
    Cancela: TButton;
    TClientes: TTable;
    TClientesID_Cliente: TAutoIncField;
    TClientesRut: TStringField;
    TClientesNombre: TStringField;
    TClientesApellidos: TStringField;
    TClientesActividad: TStringField;
    TClientesDireccion: TStringField;
    TClientesComuna: TStringField;
    TClientesCiudad: TStringField;
    TClientesTelefono_Casa: TStringField;
    TClientesTelefono_Of: TStringField;
    TClientesObservaciones: TStringField;
    TClientesFecha_Ingreso: TStringField;
    TClientesFecha_Modificacion: TDateField;
    TClientesTope_Credito: TCurrencyField;
    TClientesId_convenio: TIntegerField;
    TClientesId_padre: TIntegerField;
    TClientesTipo: TStringField;
    TClientesId_centroCosto: TIntegerField;
    TClientesNroTarjeta: TStringField;
    procedure CancelaClick(Sender: TObject);
    function Text2BD(S,Dato:String):String;
    procedure CancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Edit2Exit(Sender: TObject);
    procedure GrabaClick(Sender: TObject);
    function Existen(Cod,Nom:String):Boolean;
  private
    { Private declarations }
  public
    { Public declarations }
    ResNom:String; //Respaldo de Nombre
    Sw,Sw1:Boolean;
  end;

var
  FrmIngresarCentroCosto: TFrmIngresarCentroCosto;

implementation

uses UFrmMCentroCosto,UFrmIngresarConvenio;

{$R *.DFM}

function TFrmIngresarCentroCosto.Text2BD(S,Dato:String):String;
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
      if ((((Ord(M)>=33) and (Ord(M)<=45)) or
        ((Ord(M)>=58) and (Ord(M)<=64))) or
        (((Ord(M)>=91) and (Ord(M)<=96)) or
        ((M='¿') or (M='¡'))) or
       (((Ord(M)>=123) and (Ord(M)<=163)) or
       ((Ord(M)>=166) and (Ord(M)<=208)))) or
       ((((Ord(M)>=210) and (Ord(M)<=240)) or
       ((Ord(M)>=242) and (Ord(M)<=254))) or
       (M='/')) then
        begin
           Palabra:=M+Palabra;
           Delete(S,I,1); //Borra del String S, la Posicion I un caracter
           Dec(Largo);  //Disminuye el Tamaño(Cifra) del String S
        end
       else
        Inc(I);
    end;
   if Palabra<>'' then
      ShowMessage('Los Caracteres '+Palabra+' serán borrados de '+Dato);
   Text2BD:=S;
end;

function TFrmIngresarCentroCosto.Existen(Cod,Nom:String):Boolean;
var
  SwC:Boolean;
begin
  SwC:=True;
  if (FrmIngresarCentroCosto.Caption='Edición de Centro de Costo')
   and (ResNom=Nom) then
      Existen:=False
   else
     begin
       Centro.Open;
       Centro.First;
       while (Not Centro.Eof) and (SwC) do
        begin
          if (CentroId_Cliente.AsString = Cod) and (CentroNombre.AsString = Nom) then
             SwC:=False
          else
             Centro.Next;
        end;
       if SwC then
         Existen:=False
       else
         Existen:=True;
       Centro.Close;
     end;
end;

procedure TFrmIngresarCentroCosto.CancelaClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmIngresarCentroCosto.CancelarClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmIngresarCentroCosto.FormShow(Sender: TObject);
var
  SwBus:Boolean;
begin
  ResNom:='';
  if FrmIngresarCentroCosto.Caption='Edición de Centro de Costo' then
   with FrmMCentroCosto do
    begin
      Edit1.Text:=Sgrid.Fields[0].AsString;
      Edit2.Text:=Sgrid.Fields[2].AsString;
      ResNom:=Edit2.Text;
      Sw:=True;
    end;
  Edit2.SetFocus;
end;

procedure TFrmIngresarCentroCosto.Edit2Exit(Sender: TObject);
begin
   Sw:=False;
   if Edit2.Text <> '' then
    begin
      Edit2.Text:=Text2BD(Edit2.Text,'Nombre de Centro');
      Sw:=True;
    end;
end;

procedure TFrmIngresarCentroCosto.GrabaClick(Sender: TObject);
begin
   if ((FrmIngresarCentroCosto.Caption='Edición de Centro de Costo') and Sw)
    and ((Existen(FrmIngresarConvenio.CodClie.Text,Edit2.Text)=False)) then
   With FrmMCentroCosto do
    begin
       QWork.Sql.Clear;
       QWork.SqL.Add('Update Centro_Costo Set Id_Cliente='+'"'+Sgrid.Fields[1].AsString+'",'
          +'Nombre='+'"'+Edit2.Text+'"'
          +'Where Id_CentroCosto='+'"'+Sgrid.Fields[0].AsString+'"');
       QWork.ExecSQL;
       QCentroCosto.Close;
       QCentroCosto.Open;
       FrmIngresarCentroCosto.Close;
    end
  else
    if (Sw and (FrmIngresarCentroCosto.Caption<>'Edición de Centro de Costo'))
     and (Existen(FrmIngresarConvenio.CodClie.Text,Edit2.Text)=False) then
        begin
           Centro.Open;
           Centro.Append;
           Centro.FieldValues['Id_Cliente']:=FrmIngresarConvenio.CodClie.Text;
           Centro.FieldValues['Nombre']:=Edit2.Text;
           Centro.Post;
           Centro.Close;
           FrmMCentroCosto.QCentroCosto.Close;
           FrmMCentroCosto.QCentroCosto.Open;
           FrmIngresarCentroCosto.Close;
        end
    else
     if Existen(FrmIngresarConvenio.CodClie.Text,Edit2.Text) then
       begin
          ShowMessage('Código de Cliente y Nombre de Centro existen Anteriormente en el Administrador');
          Edit2.Clear;
          Edit2.SetFocus;
       end
      else
      if Sw=False then
       begin
          ShowMessage('Ingrese Nombre de Centro');
          Edit2.Clear;
          Edit2.SetFocus;
       end;
end;

end.
