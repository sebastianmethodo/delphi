unit FrmPausaInventario;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls, Data.DB;

type
  TUfrmPausaInventario = class(TForm)
    GroupBox1: TGroupBox;
    Label3: TLabel;
    observacion: TEdit;
    pausa: TButton;
    Label2: TLabel;
    Label1: TLabel;
    periodo: TEdit;
    last_mov: TEdit;
    Label5: TLabel;
    Label4: TLabel;
    f_inicio: TDateTimePicker;
    f_fin: TDateTimePicker;
    Button2: TButton;
    Label6: TLabel;
    txt_pausa: TEdit;
    procedure Button2Click(Sender: TObject);
    procedure pausaClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  UfrmPausaInventario: TUfrmPausaInventario;

implementation


{$R *.dfm}
uses
  DmBD,main,Shared;
var
id_operador:String;

procedure TUfrmPausaInventario.Button2Click(Sender: TObject);
begin
close;
end;

procedure TUfrmPausaInventario.FormCreate(Sender: TObject);
var
sinv,ss:String;
begin
     ModuloBD.qSS_Qlee.sql.Clear;
     ModuloBD.qSS_Qlee.sql.Add('select * from operador where login =' + #39 + mainform.login + #39);
     ModuloBD.qSS_Qlee.open;
     id_operador:=ModuloBD.qSS_qlee.fieldbyname('id_operador').asstring;
sinv:='select top 1 fecha_inicio,id_periodo,id_operador,descripcion,id_mov,id from pausa_inventario where fecha_fin is null and estado=0 ';
   ModuloBD.qSS_QPInv.Close;
   ModuloBD.qSS_QPInv.SQL.Clear;
   ModuloBD.qSS_QPInv.SQL.Add(sinv);
   ModuloBD.qSS_QPInv.open;

if ModuloBD.qSS_QPInv.Eof then
  begin
    pausa.Caption:='&Pausar Inventario';

    ss:='select max(id_periodo) as periodo from periodo';
      ModuloBD.qSS_QPInv.Close;
      ModuloBD.qSS_QPInv.SQL.Clear;
      ModuloBD.qSS_QPInv.SQL.Add(ss);
      ModuloBD.qSS_QPInv.open;

      periodo.Text:=ModuloBD.qSS_QPInv.FieldByName('periodo').AsString;

     ss:='select max(id_mov) as mov from movart';
      ModuloBD.qSS_QPInv.Close;
      ModuloBD.qSS_QPInv.SQL.Clear;
      ModuloBD.qSS_QPInv.SQL.Add(ss);
      ModuloBD.qSS_QPInv.open;
      last_mov.Text:=ModuloBD.qSS_QPInv.FieldByName('mov').AsString;
  end
 else
  begin
    pausa.Caption:='&Finalizar';
    f_inicio.Date:=StrToDate(ModuloBD.qSS_QPInv.FieldByName('fecha_inicio').AsString);
    last_mov.Text:=ModuloBD.qSS_QPInv.FieldByName('id_mov').AsString;
    periodo.Text:=ModuloBD.qSS_QPInv.FieldByName('id_periodo').AsString;
    observacion.Text:=ModuloBD.qSS_QPInv.FieldByName('descripcion').AsString;
    txt_pausa.Text:=ModuloBD.qSS_QPInv.FieldByName('id').AsString;
  end;

end;

procedure TUfrmPausaInventario.pausaClick(Sender: TObject);
var
id_turno:integer;
s,sinv,ob_pausa:string;
begin

ob_pausa:=observacion.Text;

if ob_pausa='' then
 begin
   ob_pausa:='Sin Observacion';
 end;
if pausa.Caption='&Finalizar' then
  begin
   sinv:='update pausa_inventario set fecha_fin='''+FechaBD(date)+''', estado=1 where id='+txt_pausa.Text;
       ModuloBD.qSS_QPInv.Close;
       ModuloBD.qSS_QPInv.SQL.Clear;
       ModuloBD.qSS_QPInv.SQL.Add(sinv);
       ModuloBD.qSS_QPInv.ExecSQL;

   s:= ' INSERT INTO operador_transaccion (ID_OPERADOR,LOGIN,ID_TIPO_REGISTRO,'
                +'FECHA,OBSERVACION,HORA,turno,NUMERO_IP) VALUES ('
                + id_operador + ','
                + '''' + mainform.login + ''','
                + '67,'
                + ''''+ FechaBD(date)+ ''','
                + '''Finaliza Pausa de inventario'','
                + ''''+ TimeToStr(time)+ ''','
                +IntToStr(id_turno)+','
                +''''+IP+''')';
           PQueryADO(ModuloBD.qSS,s,'e','Finaliza pausa de inventario');
     // habilito la opcion de transferencias una vez finalizada el paso a det y movart
           MainForm.MainMenu1.Items[2].Items[13].Enabled:=False;
           ALARMA_INVENTARIO_PAUSADO:=false;

////////////////////////////////
///
///
///
///

  end;

 if pausa.Caption='&Pausar Inventario' then
   begin
    Application.Title:='Advertencia';
    if MessageDlg('MIENTRAS EL INVENTARIO ESTE PAUSADO,'+#13'NO SE VERAN REFLEJADO LOS MOVIMIENTO DE INVENTARIO'+#13#13
     +'¿Esta seguro que desea "PAUSAR EL INVENTARIO"?'+ #13,mtCustom, [mbYes, mbNo], 0) = mrNo then
        begin
            exit;
       end;

      sinv:='insert into pausa_inventario (id_periodo,id_mov,fecha_inicio,id_operador,descripcion) '
      + 'values ('+periodo.Text+','+last_mov.Text+','''+FechaBD(date)+''','+id_operador+','''+ob_pausa+''')';
       ModuloBD.qSS_QPInv.Close;
       ModuloBD.qSS_QPInv.SQL.Clear;
       ModuloBD.qSS_QPInv.SQL.Add(sinv);
       ModuloBD.qSS_QPInv.ExecSQL;

      id_turno:=FnSelectTurno;
                 if GetIP(Host, IP, Err) then
                    IP:=IP
                 ELSE
                    IP:='';
           s:= ' INSERT INTO operador_transaccion (ID_OPERADOR,LOGIN,ID_TIPO_REGISTRO,'
                +'FECHA,OBSERVACION,HORA,turno,NUMERO_IP) VALUES ('
                + id_operador + ','
                + '''' + mainform.login + ''','
                + '66,'
                + ''''+ FechaBD(date)+ ''','
                + '''Genera Pausa de inventario'','
                + ''''+ TimeToStr(time)+ ''','
                +IntToStr(id_turno)+','
                +''''+IP+''')';
           PQueryADO(ModuloBD.qSS,s,'e','Genera pausa de inventario');
           pausa.Caption:='&Finalizar';
      // habilito la opcion de transferencias una vez finalizada el paso a det y movart
           MainForm.MainMenu1.Items[2].Items[13].Enabled:=False;
           ShowMessage('Se habilito correctamente la pausa de inventario');
           ALARMA_INVENTARIO_PAUSADO:=true;
           close;
  end;

end;
end.
