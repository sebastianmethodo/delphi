unit UFrmAlarmaEventosAbiertos;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, dateutils, jpeg, ExtCtrls, DB, Vcl.Imaging.pngimage,
  Data.Win.ADODB;

type
  TFrmAlarmaEventosAbiertos = class(TForm)
    GroupBox1: TGroupBox;
    Button1: TButton;
    Button2: TButton;
    Label1: TLabel;
    Image1: TImage;
    QAlarms: TADOQuery;
    qryeventos: TADOQuery;
    procedure BtnAceptarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmAlarmaEventosAbiertos: TFrmAlarmaEventosAbiertos;

implementation

{$R *.dfm}

uses
  Main, DmBD, UfrmRptEventosPend;

procedure TFrmAlarmaEventosAbiertos.BtnAceptarClick(Sender: TObject);
begin
  FrmAlarmaEventosAbiertos.Close;
end;

procedure TFrmAlarmaEventosAbiertos.Button1Click(Sender: TObject);
begin
  FrmAlarmaEventosAbiertos.Close;
end;

procedure TFrmAlarmaEventosAbiertos.Button2Click(Sender: TObject);
var

   mesactual: integer;
   eestado1, eestado2: string;

begin

   Application.CreateForm(TFrmRptEventosPend, FrmRptEventosPend);

   mesactual := MonthOf(date);
   eestado1 := '3A06D7A6-3BA6-431C-BDA4-9B2F907C7F8E'; // aprobado
   eestado2 := 'A5EE060C-0783-422D-A4BC-A9A0E69AB11B'; // realizado

   FrmRptEventosPend.memeventos.Close;
   FrmRptEventosPend.memeventos.open;
   FrmRptEventosPend.memeventos.EmptyDataSet;

   // Query 1
   qryeventos.Close;
   qryeventos.SQL.Text := 'SELECT  eventos.solicitud.*,  eventos.nota_de_pedido.id_nota_de_pedido '
                        + 'FROM  eventos.solicitud '
                        + 'LEFT OUTER JOIN eventos.nota_de_pedido ON (eventos.solicitud.id_solicitud = eventos.nota_de_pedido.id_solicitud) '
                        + 'WHERE eventos.nota_de_pedido.estado=1 AND '
                        + 'eventos.nota_de_pedido.id_nota_de_pedido is not null AND '
                        + 'month(eventos.solicitud.fecha_expiracion)=' + IntToStr(mesactual)
                        + ' AND eventos.solicitud.id_estado_solicitud =' + QuotedStr(eestado1);

   qryeventos.open;

   qryeventos.first;

   while not qryeventos.eof do begin

      FrmRptEventosPend.memeventos.Append;

      FrmRptEventosPend.memeventosnumero.AsInteger := qryeventos.FieldByName('correlativo').AsInteger;
      FrmRptEventosPend.memeventosfecha_expiracion.AsDateTime := qryeventos.FieldByName('fecha_expiracion').AsDateTime;

      FrmRptEventosPend.memeventos.Post;

      qryeventos.next;

   end;

   // Query 2
   qryeventos.Close;
   qryeventos.SQL.Text := 'SELECT  eventos.solicitud.*,  eventos.nota_de_pedido.id_nota_de_pedido, eventos.devolucion.id_devolucion '
                        + 'FROM  eventos.solicitud '
                        + 'LEFT OUTER JOIN eventos.nota_de_pedido ON (eventos.solicitud.id_solicitud = eventos.nota_de_pedido.id_solicitud) '
                        + 'LEFT OUTER JOIN eventos.devolucion ON (eventos.solicitud.id_solicitud = eventos.devolucion.id_solicitud) '
                        + 'WHERE eventos.nota_de_pedido.estado=1 AND '
                        + 'eventos.devolucion.id_devolucion IS NULL AND '
                        + 'eventos.nota_de_pedido.id_nota_de_pedido is not null AND '
                        + 'month(eventos.solicitud.fecha_expiracion)=' + IntToStr(mesactual)
                        + ' AND  eventos.solicitud.id_estado_solicitud =' + QuotedStr(eestado2);

   qryeventos.open;

   qryeventos.first;

   while not qryeventos.eof do begin

      FrmRptEventosPend.memeventos.Append;

      FrmRptEventosPend.memeventosnumero.AsInteger := qryeventos.FieldByName('correlativo').AsInteger;
      FrmRptEventosPend.memeventosfecha_expiracion.AsDateTime := qryeventos.FieldByName('fecha_expiracion').AsDateTime;

      FrmRptEventosPend.memeventos.Post;

      qryeventos.next;

   end;

   FrmRptEventosPend.tSSTable1.Close;

   FrmRptEventosPend.tSSTable1.open;

   FrmRptEventosPend.memeventos.IndexFieldNames := 'fecha_expiracion';

   FrmRptEventosPend.memeventos.first;

   FrmRptEventosPend.quickrep1.preview;

   FreeAndNil(FrmRptEventosPend);

   FrmAlarmaEventosAbiertos.close;

end;

procedure TFrmAlarmaEventosAbiertos.FormActivate(Sender: TObject);
begin
  // MainForm.Timer1.Enabled:=false;
end;

end.
