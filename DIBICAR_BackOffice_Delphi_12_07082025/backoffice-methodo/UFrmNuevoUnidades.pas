unit UFrmNuevoUnidades;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus,
  Vcl.StdCtrls, cxButtons;

type
  TFrmNuevoUnidades = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    txt_Codigo: TEdit;
    txt_Nombre: TEdit;
    txt_Abrev: TEdit;
    chk_activo: TCheckBox;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    procedure cxButton1Click(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }

    Edita : boolean;

  end;

var
  FrmNuevoUnidades: TFrmNuevoUnidades;

implementation

uses UFrmMUnidades, DmBD, Shared;

{$R *.dfm}

procedure TFrmNuevoUnidades.cxButton1Click(Sender: TObject);
var

   s, activo : string;

begin

   if   chk_activo.Checked
   then activo := '1'
   else activo := '0';

   if (Trim(txt_Nombre.Text) = '') or (Trim(Txt_Abrev.text) = '') then begin

      showmessage('Debe ingresar ambos campos');

      exit;

   end;

   if not(Edita) then begin

      with ModuloBD.qSS_QUnidad do begin

         //UNIDAD
         sql.clear;
         sql.add('select id_unidad from Unidad where upper(nombre) = ''' + UpperCase(txt_Nombre.text) + '''');
         open;

         if Recordcount > 0 then begin

            showmessage('Unidad existente');

            Exit;

         end;

         close;

         //ABREVIATURA
         sql.clear;
         sql.add('select * from Unidad where Upper(Abrev) = ''' + Uppercase(Txt_Abrev.text) + '''');
         open;

         if Recordcount > 0 then begin

            showmessage('Abreviatura existente');

            Exit;

         end;

         Close;

      end;

      s := 'insert into unidad (id_unidad, nombre, abrev, subida_cloud, activo) '
         + 'values ('
         + txt_Codigo.text + ','
         + '''' + Trim(txt_Nombre.Text) + ''','
         + '''' + Trim(Txt_Abrev.text) + ''','
         + '0,'
         + activo + ')';

      PQueryADO(ModuloBD.qSS, s, 'e', '');

   end
   else begin

      s := 'update unidad set nombre = ''' + Trim(txt_Nombre.Text) + ''''
         + ', abrev = ''' + Trim(Txt_Abrev.text) + ''''
         + ', subida_cloud = 0'
         + ', activo = ' + activo
         + ' where id_unidad = ' + txt_Codigo.text;

      PQueryADO(ModuloBD.qSS, s, 'e', '');

   end;

   FrmMUnidades.tSSunidades.Close;
   FrmMUnidades.tSSunidades.Open;

   Close;


end;

procedure TFrmNuevoUnidades.cxButton2Click(Sender: TObject);
begin

   Close;

end;

end.
