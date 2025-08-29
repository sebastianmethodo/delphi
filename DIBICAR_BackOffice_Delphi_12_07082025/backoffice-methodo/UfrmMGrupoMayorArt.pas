unit UfrmMGrupoMayorArt;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, DB,  Data.Win.ADODB, Vcl.ExtCtrls, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons, cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox;

type
  TfrmmgrupoMayorart = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    DataSource1: TDataSource;
    qSS_qGrpMayor: TADOQuery;
    qSS_qGrpMayorid_grupomayor: TIntegerField;
    qSS_qGrpMayornombre: TWideStringField;
    chk_activo: TCheckBox;
    bt_grabar: TcxButton;
    bt_cancelar: TcxButton;
    cbx_grupomayor: TcxLookupComboBox;
    txt_IdGrupoMayorArt: TcxTextEdit;
    txt_Nombre: TcxTextEdit;
    procedure Button2Click(Sender: TObject);
    function Text2BD(S:String):String;
    procedure bt_cancelarClick(Sender: TObject);
    procedure bt_grabarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }

    Edicion : boolean;

  end;

var
  frmmgrupoMayorart: TfrmmgrupoMayorart;

implementation

uses UfrmGMayorArt, DmBD, Shared;

{$R *.DFM}

function TfrmmgrupoMayorart.Text2BD(S:String):String;
var
  I,Largo:Integer;
  M:Char;
  Palabra:String;
begin

   Palabra := '';
   I := 1;
   Largo := Length(S);

   while (I <= Largo) do begin

      M := S[I];

      if  ((((Ord(M)>=33) and (Ord(M)<=41)
      and (Ord(M)<>37)) or ((Ord(M)>=58)
      and (Ord(M)<=64))) or (((Ord(M)>=91)
      and (Ord(M)<=96)) or ((M='¿') or (M='¡')))
      or  (((Ord(M)>=123) and (Ord(M)<=163))
      or  ((Ord(M)>=166) and (Ord(M)<=208))))
      or  ((((Ord(M)>=210) and (Ord(M)<=240))
      or  ((Ord(M)>=242) and (Ord(M)<=254)))) then begin

         Palabra:=M+Palabra;
         Delete(S,I,1);
         Dec(Largo);

      end
      else Inc(I);

   end;

   Text2BD:=S;

end;

procedure TfrmmgrupoMayorart.Button2Click(Sender: TObject);
begin
   close;
end;

procedure TfrmmgrupoMayorart.bt_cancelarClick(Sender: TObject);
begin

   Close;

end;

procedure TfrmmgrupoMayorart.bt_grabarClick(Sender: TObject);
var

   s, activo : string;

begin

   if   chk_activo.Checked
   then activo := '1'
   else activo := '0';


   if trim(txt_Nombre.Text) = '' then begin

      showmessage('Indique el nombre');
      exit;

   end;

   if cbx_grupomayor.Text = '' then begin

      ShowMessage('Debe seleccionar el Grupo Mayor');
      Exit;

   end;

   if not(Edicion) then begin

      s := 'insert into gmayor_art (id_gmayor_art, nombre, id_grupomayor, subida_cloud, activo) values ('
         + txt_IdGrupoMayorArt.Text + ','
         + '''' + txt_Nombre.Text + ''','
         + IntToStr(cbx_grupomayor.Editvalue) + ','
         + '0,'
         + activo + ')';

      PQueryADO(ModuloBD.qSS, s, 'e', '');

   end
   else begin

      s := 'update gmayor_art set nombre = ''' + txt_Nombre.Text + ''','
         + 'id_grupomayor = ' + IntToStr(cbx_grupomayor.Editvalue) + ','
         + 'subida_cloud = 0,'
         + 'activo = ' + activo
         + ' where id_gmayor_art = ' + txt_IdGrupoMayorArt.Text;

      PQueryADO(ModuloBD.qSS, s, 'e', '');

   end;

   frmGMayorArt.qMayorArticulo.Close;

   frmGMayorArt.qMayorArticulo.Open;

   Close;

end;

end.
