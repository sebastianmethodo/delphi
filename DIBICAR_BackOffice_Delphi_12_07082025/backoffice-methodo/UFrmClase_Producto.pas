unit UFrmClase_Producto;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, Vcl.ExtCtrls, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons, cxControls,
  cxContainer, cxEdit, cxTextEdit;

type
  TFrmClase_Producto = class(TForm)
    Label4: TLabel;
    Label5: TLabel;
    txt_IdClaseProducto: TcxTextEdit;
    txt_Nombre: TcxTextEdit;
    Label6: TLabel;
    txt_Descripcion: TcxTextEdit;
    bt_grabar: TcxButton;
    bt_cancelar: TcxButton;
    function Text2BD(S:String):String;
    procedure bt_cancelarClick(Sender: TObject);
    procedure bt_grabarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }

    Edita : boolean;

  end;

var
  FrmClase_Producto: TFrmClase_Producto;

implementation

uses UfrmMClase_producto, shared, DmBD;

{$R *.DFM}

function TFrmClase_Producto.Text2BD(S:String):String;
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

procedure TFrmClase_Producto.bt_cancelarClick(Sender: TObject);
begin

   Close;

end;

procedure TFrmClase_Producto.bt_grabarClick(Sender: TObject);
var

   s : string;

begin

   if trim(txt_Nombre.Text) = '' then begin

      ShowMessage('Debe indicar el nombre');

      txt_Nombre.SetFocus;

      Exit;

   end;

   if trim(txt_Descripcion.Text) = '' then begin

      ShowMessage('Debe indicar la descripción');

      txt_Descripcion.SetFocus;

      Exit;

   end;

   if not(Edita) then begin

      //s := 'SET IDENTITY_INSERT clase_producto ON';

      //PQueryADO(ModuloBD.qSS, s, 'e', '');

      s := 'insert into clase_producto (id_claseproducto, nombre, descripcion, activo, subida_cloud) values ('
         + txt_IdClaseProducto.Text + ','
         + '''' + txt_Nombre.Text + ''','
         + '''' + txt_Descripcion.Text + ''','
         + '1, 0)';

      PQueryADO(ModuloBD.qSS, s, 'e', '');

      //s := 'SET IDENTITY_INSERT clase_producto OFF';

      //PQueryADO(ModuloBD.qSS, s, 'e', '');

   end
   else begin

      s := 'update clase_producto set nombre = ''' + txt_Nombre.Text + ''','
         + 'descripcion = ''' + txt_Descripcion.Text + ''','
         + 'subida_cloud = 0 '
         + 'where id_claseproducto = ' + txt_IdClaseProducto.Text;

      PQueryADO(ModuloBD.qSS, s, 'e', '');

   end;

   FrmMClase_Producto.qClaseProducto.Close;

   FrmMClase_Producto.qClaseProducto.Open;

   FrmMClase_Producto.DBGrid1.Refresh;

   close;

end;

end.
