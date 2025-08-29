unit UFrmEditaRegEgresos;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DB, ComCtrls, ExtCtrls, jpeg, shared, cxGraphics,
  dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmEditaRegEgresos = class(TForm)
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Image1: TImage;
    Label5: TLabel;
    Label1: TLabel;
    cbx_fecha: TDateTimePicker;
    Txt_Descripcion: TMemo;
    Button2: TcxButton;
    Txt_Destino: TMemo;
    Button3: TcxButton;
    Button4: TcxButton;
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    Label6: TLabel;
    Txt_Codigo: TEdit;
    procedure Button4Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmEditaRegEgresos: TFrmEditaRegEgresos;

implementation

uses UFrmMenuRegEgresos, DmBD;

{$R *.dfm}

procedure TFrmEditaRegEgresos.Button4Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmEditaRegEgresos.Button3Click(Sender: TObject);
var
  s:string;
  Ruta:string;
begin
    FormatSettings.ShortDateFormat:='YYYY-MM-DD';
    FormatSettings.DateSeparator := '-';

    if Txt_Destino.Text = '' then begin
        ShowMessage('Debe seleccionar una dirtección donde se guardara el archivo');
        Exit;
    end;

    Ruta:=StringReplace(Trim(Txt_Destino.Text),'\','&',[rfReplaceAll]);
    s:='UPDATE graba_ruta_egresos SET fecha='''+DateToStr(cbx_fecha.DateTime)+''','
         +'ruta_disco='''+Ruta+''','
         +'descripcion='''+Txt_Descripcion.Text+''' '
         +' WHERE id_rutaegreso='+Txt_Codigo.Text;
    ModuloBD.qSS_Query1.Close;
    ModuloBD.qSS_Query1.SQL.Clear;
    ModuloBD.qSS_Query1.SQL.Add(s);
    ModuloBD.qSS_Query1.ExecSQL;

    ModuloBD.qSS_qRegEgreso.Close;
    ModuloBD.qSS_qRegEgreso.Open;
    Close;
end;

procedure TFrmEditaRegEgresos.Button2Click(Sender: TObject);
begin
  SaveDialog1.FileName:='Imagen.jpg';
  if SaveDialog1.Execute then begin
      Image1.Picture.SaveToFile(SaveDialog1.FileName);
      Txt_Destino.Text:=SaveDialog1.FileName;
  end
  else
      Txt_Destino.Text:='';

end;

end.
