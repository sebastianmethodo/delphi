unit UFrmFiltroCumple;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, ExtCtrls, DB, DBTables, DateUtils, Shared,
  IdBaseComponent, IdComponent, IdTCPConnection, IdTCPClient,
  IdMessageClient, IdSMTP, IdMessage, IdExplicitTLSClientServerBase, IdSMTPBase;

type
  TFrmFiltroCumple = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    chk_fecha: TCheckBox;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Label3: TLabel;
    Label4: TLabel;
    Txt_Cantidad: TEdit;
    Query1: TQuery;
    Txt_Query: TEdit;
    IdSMTP1: TIdSMTP;
    IdMessage1: TIdMessage;
    Query2: TQuery;
    procedure Button3Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure hastaExit(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroCumple: TFrmFiltroCumple;

implementation

uses UFrmRptCumple;

{$R *.dfm}

procedure TFrmFiltroCumple.Button3Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmFiltroCumple.FormCreate(Sender: TObject);
begin
  desde.DateTime:=Date;
  hasta.DateTime:=Date;
end;

procedure TFrmFiltroCumple.hastaExit(Sender: TObject);
Var
   fecha1,fecha2:string;
   dia1,dia2:TDateTime;
   s:string;
   NumMes,NumDia1,NumDia2,NumMes2:integer;
begin
  FormatSettings.DateSeparator:= '-';
  FormatSettings.ShortDateFormat:='yyyy-mm-dd';

   Fecha1:=DateToStr(desde.DateTime);
   Fecha2:=DateToStr(hasta.DateTime);
   dia1:=EncodeDate(strtoint(copy(Fecha1,1,4)),
                                    strtoint(copy(Fecha1,6,2)),
                                    strtoint(copy(Fecha1,9,2)));
   dia2:=EncodeDate(strtoint(copy(Fecha2,1,4)),
                                    strtoint(copy(Fecha2,6,2)),
                                    strtoint(copy(Fecha2,9,2)));

   if dia2<dia1 then begin
       ShowMessage('La segunda fecha debe ser mayor que la primera');
       Hasta.SetFocus;
   end
   else begin
          NumMes:=MonthOfTheYear(Desde.DateTime);
          NumMes2:=MonthOfTheYear(Hasta.DateTime);
          NumDia1:=DayOfTheMonth(Desde.DateTime);
          NumDia2:=DayOfTheMonth(Hasta.DateTime);

          if NumMes <> NumMes2 then begin
              ShowMessage('Debe ser del mismo mes!!!');
              Exit;
          end;

          s:='select id_cliente, rut,dv,nombre,codigo,cumple,sexo,telefono_casa,email from clientes '
                +'where month(cumple)='+IntToStr(NumMes)
                +' and day(cumple)>='+IntToStr(NumDia1)
                +' and day(cumple)<='+IntToStr(NumDia2);
          PQuery(Query1,s,'o','');

          if Query1.RecordCount > 0 then
              Txt_Cantidad.Text:=IntToStr(Query1.RecordCount)
          else
              Txt_Cantidad.Text:='';

          Txt_Query.Text:=s;
   end;
end;

procedure TFrmFiltroCumple.Button1Click(Sender: TObject);
var
  s,Nombre:String;
begin
  if Txt_Cantidad.Text = '' then begin
      ShowMessage('No existen registros para las fechas seleccionadas');
      Exit;
  end;

  Application.CreateForm(TFrmRptCumple, FrmRptCumple);

  FrmRptCumple.qCliente.Close;
  FrmRptCumple.qCliente.SQL.Clear;
  FrmRptCumple.qCliente.SQL.Add(Txt_Query.Text);
  FrmRptCumple.qCliente.Open;

  FrmRptCumple.ListadoClientes.Preview;

end;

procedure TFrmFiltroCumple.Button2Click(Sender: TObject);
var
  s:string;
  Nombre:string;
begin
  if Txt_Cantidad.Text = '' then begin
      ShowMessage('No existen registros para las fechas seleccionadas');
      Exit;
  end;

  IdMessage1.ContentType := 'multipart/mixed';
  //IdMessage1.ContentType := 'text/html';
  IdMessage1.CharSet := 'ANSI_X3_4_1968';

  s:=Txt_Query.Text; //Query ya escrita en el filtro de fechas y guardada
  PQuery(Query2,s,'o','');
  while NOT(Query2.Eof) do begin
      if Query2.FieldByName('email').AsString <> '' then begin
          Nombre:=Query2.FieldByName('nombre').AsString;

          IdMessage1.Body.Clear;
          IdMessage1.Body.Text:='Estimado(a) '+Nombre+CHR(13)
                                 +'ESTE MES ESTAS DE CUMPLEAÑOS, TE SALUDAMOS PARA QUE DISFRUTES EN TU DIA'+CHR(13)
                                 +'Y TE INVITAMOS A QUE CELEBRES TU CUMPLEAÑOS EN NUESTRO RESTAURANT.'+CHR(13)
                                 +''+CHR(13)
                                 +''+CHR(13)
                                 +'SALUDOS CORDIALES';

          IdMessage1.From.Text:='servicios@methodo.cl';
          IdMessage1.Recipients.EMailAddresses:=Query2.FieldByName('email').AsString;
          IdMessage1.Subject:='SALUDO DE CUMPLEAÑOS';
          IdMessage1.Priority:=TidMessagePriority(mpNormal);

         // IdSMTP1.AuthenticationType:=atLogin;
          IdSMTP1.Username:='servicios@methodo.cl';
          IdSMTP1.Password:='Pass0203';
          IdSMTP1.Host:='webmail.methodo.cl';
          IdSMTP1.Port:=25;

          Try
              IdSMTP1.Connect;
          Except
          end;

          Try
              IdSMTP1.Send(IdMessage1);
          Except
          end;

          IdSMTP1.Disconnect;
      end;

      Query2.Next;
  end;

  IdSMTP1.Free;
  IdMessage1.Free;

  ShowMessage('Correos enviados');
end;

end.
