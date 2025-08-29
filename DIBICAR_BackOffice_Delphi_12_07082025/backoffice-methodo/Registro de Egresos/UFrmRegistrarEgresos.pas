unit UFrmRegistrarEgresos;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, ComCtrls, jpeg, DB, shared, cxGraphics,
  dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmRegistrarEgresos = class(TForm)
    GroupBox1: TGroupBox;
    Label2: TLabel;
    cbx_fecha: TDateTimePicker;
    Label3: TLabel;
    Button1: TcxButton;
    Label4: TLabel;
    Txt_Descripcion: TMemo;
    Image1: TImage;
    Label5: TLabel;
    Button2: TcxButton;
    Txt_Destino: TMemo;
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    Button3: TcxButton;
    Button4: TcxButton;
    Label1: TLabel;
    procedure Button4Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRegistrarEgresos: TFrmRegistrarEgresos;

implementation

uses UFrmMenuRegEgresos, DmBD;

{$R *.dfm}

procedure TFrmRegistrarEgresos.Button4Click(Sender: TObject);
begin
    Close;
end;

procedure TFrmRegistrarEgresos.Button1Click(Sender: TObject);
begin
    if OpenDialog1.Execute then begin
        Label1.Caption:=OpenDialog1.FileName;

        Image1.Picture.LoadFromFile(Label1.Caption);
    end;
end;

procedure TFrmRegistrarEgresos.Button2Click(Sender: TObject);
begin
  SaveDialog1.FileName:='Imagen.jpg';
  if SaveDialog1.Execute then begin
      Image1.Picture.SaveToFile(SaveDialog1.FileName);
      Txt_Destino.Text:=SaveDialog1.FileName;
  end
  else
      Txt_Destino.Text:='';

end;

procedure TFrmRegistrarEgresos.Button3Click(Sender: TObject);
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
    s:='insert into graba_ruta_egresos (ruta_disco,descripcion,fecha) values ('
          +''''+Ruta+''','
          +''''+Txt_Descripcion.Text+''','
          +''''+DateToStr(cbx_fecha.DateTime)+''')';
    ModuloBD.qSS_Query1.Close;
    ModuloBD.qSS_Query1.SQL.Clear;
    ModuloBD.qSS_Query1.SQL.Add(s);
    ModuloBD.qSS_Query1.ExecSQL;

    ModuloBD.qSS_qRegEgreso.Close;
    ModuloBD.qSS_qRegEgreso.Open;
    Close;
end;

procedure TFrmRegistrarEgresos.FormCreate(Sender: TObject);
begin
    cbx_fecha.DateTime:=Date;
end;

end.
