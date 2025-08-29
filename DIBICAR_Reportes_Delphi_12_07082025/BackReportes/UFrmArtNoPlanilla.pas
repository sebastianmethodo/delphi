unit UFrmArtNoPlanilla;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Grids, DrLabel,
  Vcl.Imaging.pngimage, Vcl.ExtCtrls;

type
  TFrmArtNoPlanilla = class(TForm)
    titulo: TDRLabel;
    GrillaArt: TStringGrid;
    Button1: TButton;
    Image1: TImage;
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure GrillaArtSelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure GrillaArtKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmArtNoPlanilla: TFrmArtNoPlanilla;

implementation

uses shared, DmBD;

{$R *.dfm}

procedure TFrmArtNoPlanilla.Button1Click(Sender: TObject);
var

   i : integer;
   s : string;

begin

   for i := 1 to GrillaArt.RowCount - 1 do
      if   (GrillaArt.Rows[i].Strings[0] <> '') and (GrillaArt.Rows[i].Strings[3] <> '')
      then begin

         s := 'update rptcierretmp set s_final='+GrillaArt.Rows[i].Strings[4]
             +' where cod_art='+GrillaArt.Rows[i].Strings[0]
             +' and nom_bod='''+GrillaArt.Rows[i].Strings[2]+''''
             +' and nombre_grupo='''+GrillaArt.Rows[i].Strings[3]+'''';
         PQueryADO(ModuloBD.qSS3, s, 'e', '');

      end;

   Close;

end;

procedure TFrmArtNoPlanilla.FormCreate(Sender: TObject);
var

   fila : TStringList;

begin

   GrillaArt.ColWidths[0] := 70;
   GrillaArt.ColWidths[1] := 300;
   GrillaArt.ColWidths[2] := 180;
   GrillaArt.ColWidths[3] := 180;
   GrillaArt.ColWidths[4] := 100;

   fila := TStringList.Create;

   with fila do
   begin

      add('COD. ART.');
      add('NOMBRE ARTICULO');
      add('NOMBRE BODEGA');
      add('NOMBRE GRUPO ARTICULO');
      add('S.ACTUAL');

   end;

   GrillaArt.Rows[0] := fila;

   fila.free;

end;

procedure TFrmArtNoPlanilla.GrillaArtKeyPress(Sender: TObject; var Key: Char);
begin

   if   not(Key in ['0' .. '9', CHR(8), CHR(46), CHR(13)])
   then Key := CHR(0);

end;

procedure TFrmArtNoPlanilla.GrillaArtSelectCell(Sender: TObject; ACol,
  ARow: Integer; var CanSelect: Boolean);
begin

   case ACol of
      4 : GrillaArt.options := [goediting, goFixedVertLine, goFixedHorzLine, goHorzLine, goVertLine];
   else
      GrillaArt.options := [goFixedVertLine, goFixedHorzLine, goHorzLine, goVertLine];
   end;

end;

end.
