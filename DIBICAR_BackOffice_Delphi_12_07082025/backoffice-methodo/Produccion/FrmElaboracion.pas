unit FrmElaboracion;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.DBCtrls,
  Data.DB, Bde.DBTables;

type
  TFrmElaboracionprod = class(TForm)
    produccion: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    fecha_elab: TDateTimePicker;
    cantidad: TEdit;
    dias_elab: TEdit;
    procesar: TButton;
    cancelar: TButton;
    datosalmace: TDataSource;
    almacenamiento: TQuery;
    Q: TQuery;
    DBLookupComboBox1: TDBLookupComboBox;
    Label1: TLabel;
    procedure cancelarClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmElaboracionprod: TFrmElaboracionprod;

implementation

uses unit1,uProduccionArticulos;
{$R *.dfm}

procedure TFrmElaboracionprod.cancelarClick(Sender: TObject);
begin
   frmMProduccionArticulos.Enabled:=True;
   FrmElaboracionprod.Close;
   frmProduccionArticulos.Close;

end;


procedure TFrmElaboracionprod.FormCreate(Sender: TObject);
var
 ep,idfolio,nomarti,articulo,s:string;
begin

  s:='select nombre from articulo where id_articulo=147';
  Q.Close;
  Q.SQL.Clear;
  Q.SQL.Add(s);
  Q.open;
  nomarti:=q.FieldByName('nombre').AsString;
  label8.Caption:=nomarti;
  label7.caption:=frmProduccionArticulos.Txt_IdProduccion.Text;

  s:='select cantidad from detalle_produccion where id_articulo=147 and id_produccion=39 ';
  Q.Close;
  Q.SQL.Clear;
  Q.SQL.Add(s);
  Q.open;
  cantidad.Text:=q.FieldByName('cantidad').AsString;
// cantUsuario
//id_articuloProduccion  }
  //     frmProduccionArticulos.Enabled:=True;
    //   frmProduccionArticulos.Close;

 end;

 
end.
