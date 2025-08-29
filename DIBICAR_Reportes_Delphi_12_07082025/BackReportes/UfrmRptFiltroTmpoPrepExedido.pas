unit UfrmRptFiltroTmpoPrepExedido;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DBCtrls, ComCtrls, ExtCtrls, DB, DBTables,shared;

type
  TFrmFiltroTmpoPrepExedido = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    chk_fecha: TCheckBox;
    Panel5: TPanel;
    Label7: TLabel;
    chk_cuarto: TCheckBox;
    cb_cuarto: TDBLookupComboBox;
    Button1: TButton;
    Button2: TButton;
    Ayuda: TButton;
    Panel4: TPanel;
    chk_actual: TCheckBox;
    DataSource1: TDataSource;
    Q1: TQuery;
    Q2: TQuery;
    Q3: TQuery;
    procedure Button2Click(Sender: TObject);
    procedure chk_actualClick(Sender: TObject);
    procedure chk_fechaClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure chk_cuartoClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure hastaExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroTmpoPrepExedido: TFrmFiltroTmpoPrepExedido;

implementation

uses UFrmRptProdExedidos, UrptProductoOrigen;

{$R *.dfm}

procedure TFrmFiltroTmpoPrepExedido.Button2Click(Sender: TObject);
begin
    Close;
end;

procedure TFrmFiltroTmpoPrepExedido.chk_actualClick(Sender: TObject);
begin
   if chk_actual.Checked then begin
       chk_fecha.Checked:=False;
   end;
end;

procedure TFrmFiltroTmpoPrepExedido.chk_fechaClick(Sender: TObject);
begin
    if chk_fecha.Checked then
        chk_actual.Checked:=False;
end;

procedure TFrmFiltroTmpoPrepExedido.FormCreate(Sender: TObject);
begin
    desde.DateTime:=Date;
    hasta.DateTime:=Date;
end;

procedure TFrmFiltroTmpoPrepExedido.chk_cuartoClick(Sender: TObject);
begin
  if chk_cuarto.Checked then
      cb_cuarto.Enabled:=True
  else
      cb_cuarto.Enabled:=False;
end;

procedure TFrmFiltroTmpoPrepExedido.Button1Click(Sender: TObject);
Var
    s:string;
    FiltroFecha,FiltroCuarto,OnLine:string;
    TmpoEnviado,TmpoPreparacion,TmpoFinal:TDateTime;
    Diferencia:real;
    Preparacion:string;
begin
    if NOT(chk_fecha.Checked) and NOT(chk_cuarto.Checked) and NOT(chk_actual.Checked) then begin
        ShowMessage('Debe Seleccionar algún criterio de busqueda.');
        Exit;
    end;

    //Limpio la tabla que genera el Reporte
    s:='delete from rptproductos_exedidos';
    Q3.Close;
    Q3.SQL.Clear;
    Q3.SQL.Add(s);
    Q3.ExecSQL;

    Application.CreateForm(TFrmRptProductosExedidos,FrmRptProductosExedidos);

    FiltroFecha:='';
    FiltroCuarto:='';
    OnLine:='';

    if chk_fecha.Checked then begin
        FiltroFecha:=' and p.fecha>="'+fechabd(desde.date)+'" and p.fecha<="'+fechabd(hasta.date)+'" ';
        FrmRptProductosExedidos.qrlabel9.caption:='Desde: '+FechaCH(desde.date)+' - Hasta: '+FechaCH(hasta.date);
    end;

    if chk_cuarto.Checked then begin
        if cb_cuarto.Text = '' then begin
            ShowMessage('Debe seleccionar el centro de producción');
            Exit;
        end;

        FrmRptProductosExedidos.QRLabel6.Caption:='Centro de Producción: '+cb_cuarto.Text;
        FiltroCuarto:=' and c.id_claseproducto = '+IntToStr(cb_cuarto.KeyValue)+' ';
    end
    else
        FrmRptProductosExedidos.QRLabel6.Caption:='Centro de Producción: TODOS';

    if chk_actual.Checked then begin
        OnLine:=' from pedido p, producto pr, clase_producto c ';
        FrmRptProductosExedidos.qrlabel9.caption:='Fecha: '+DiaFiscalBD;
    end
    else
        OnLine:=' from ventahist p, producto pr, clase_producto c ';

    s:='select p.id_mesa,p.id_producto, p.hora, p.hora_fin_preparacion, pr.descripcion, c.nombre, pr.tiempo_preparacion '
         +OnLine
         +' where p.id_producto=pr.id_producto and pr.claseproducto=c.id_claseproducto '
         +FiltroFecha
         +FiltroCuarto;


    Q2.Close;
    Q2.SQL.Clear;
    Q2.SQL.Add(s);
    Q2.Open;
    while not Q2.Eof do begin
        if (Q2.FieldByName('hora').AsString <> '') and (Q2.FieldByName('hora_fin_preparacion').AsString <> '') then begin
           TmpoEnviado:=EncodeTime(strtoint(Copy(Q2.FieldByName('hora').AsString,1,2)),
                                   strtoint(copy(Q2.FieldByName('hora').AsString,4,2)),
                                   strtoint(copy(Q2.FieldByName('hora').AsString,7,2)),0);

           TmpoFinal:=EncodeTime(strtoint(Copy(Q2.FieldByName('hora_fin_preparacion').AsString,1,2)),
                                   strtoint(copy(Q2.FieldByName('hora_fin_preparacion').AsString,4,2)),
                                   strtoint(copy(Q2.FieldByName('hora_fin_preparacion').AsString,7,2)),0);

           if Q2.FieldByName('tiempo_preparacion').AsInteger < 10 then
               Preparacion:='0'+IntToStr(Q2.FieldByName('tiempo_preparacion').AsInteger)+':00'
           else
               Preparacion:=IntToStr(Q2.FieldByName('tiempo_preparacion').AsInteger)+':00';

           TmpoPreparacion:=EncodeTime(strtoint('00'),
                                       strtoint(copy(Preparacion,1,2)),
                                       strtoint(copy(Preparacion,4,2)),0);

           Diferencia:=TmpoFinal - TmpoEnviado;

           if Diferencia > TmpoPreparacion then begin

                  s:='insert into rptproductos_exedidos (cuenta,nombre_producto,hora_envio,hora_fin_preparacion,'
                        +'tiempo_exedido,nombre_cuarto) values ('
                        +Q2.FieldByName('id_mesa').AsString+','
                        +'"'+Q2.FieldByName('descripcion').AsString+'",'
                        +'"'+Q2.FieldByName('hora').AsString+'",'
                        +'"'+Q2.FieldByName('hora_fin_preparacion').AsString+'",'
                        +'"'+TimeToStr(Diferencia - TmpoPreparacion)+'",'
                        +'"'+Q2.FieldByName('nombre').AsString+'")';
                  Q3.Close;
                  Q3.SQL.Clear;
                  Q3.SQL.Add(s);
                  Q3.ExecSQL;
           end;
        end;
        Q2.Next;
    end;

    s:='select * from rptproductos_exedidos';
    FrmRptProductosExedidos.Query1.Close;
    FrmRptProductosExedidos.Query1.SQL.Clear;
    FrmRptProductosExedidos.Query1.SQL.Add(s);
    FrmRptProductosExedidos.Query1.Open;

    if NOT(FrmRptProductosExedidos.Query1.Eof) then
        FrmRptProductosExedidos.ListadoProd.Preview
    else
        ShowMessage('No existe información que procesar');





end;

procedure TFrmFiltroTmpoPrepExedido.hastaExit(Sender: TObject);
Var
   fecha1,fecha2:string;
   dia1,dia2:TDateTime;
begin
   FormatSettings.DateSeparator := '-';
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
       Showmessage('La fecha "hasta" no puede ser menor que la fecha "desde"');
       hasta.SetFocus;
   end;
end;

end.
