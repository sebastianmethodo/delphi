unit UFrmFiltroVariacionPlatos;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DBCtrls, StdCtrls, ComCtrls, ExtCtrls, DB, DBTables, shared;

type
  TFrmFiltroVariacionPlatos = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    chk_fecha: TCheckBox;
    GroupBox2: TGroupBox;
    Label7: TLabel;
    Label8: TLabel;
    chk_horas: TCheckBox;
    cbHoraDesde: TComboBox;
    cbHoraHasta: TComboBox;
    Panel5: TPanel;
    Label3: TLabel;
    chk_producto: TCheckBox;
    cb_producto: TDBLookupComboBox;
    Panel4: TPanel;
    chk_actual: TCheckBox;
    Button1: TButton;
    Button2: TButton;
    Ayuda: TButton;
    Q1: TQuery;
    DataSource1: TDataSource;
    Q2: TQuery;
    Q3: TQuery;
    procedure Button2Click(Sender: TObject);
    procedure hastaExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure chk_fechaClick(Sender: TObject);
    procedure chk_productoClick(Sender: TObject);
    procedure chk_actualClick(Sender: TObject);
    procedure chk_horasClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroVariacionPlatos: TFrmFiltroVariacionPlatos;

implementation

uses UFrmRptVariacionTmpoProd, UFrmRptProdExedidos;

{$R *.dfm}

procedure TFrmFiltroVariacionPlatos.Button2Click(Sender: TObject);
begin
    close;
end;

procedure TFrmFiltroVariacionPlatos.hastaExit(Sender: TObject);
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

procedure TFrmFiltroVariacionPlatos.FormCreate(Sender: TObject);
begin
    desde.DateTime:=date;
    hasta.DateTime:=date;
end;

procedure TFrmFiltroVariacionPlatos.chk_fechaClick(Sender: TObject);
begin
    if chk_fecha.Checked then
        chk_actual.Checked:=False;
end;

procedure TFrmFiltroVariacionPlatos.chk_productoClick(Sender: TObject);
begin
  if chk_producto.Checked then
      cb_producto.Enabled:=True
  else
      cb_producto.Enabled:=False;
end;

procedure TFrmFiltroVariacionPlatos.chk_actualClick(Sender: TObject);
begin
   if chk_actual.Checked then begin
       chk_fecha.Checked:=False;
   end;
end;

procedure TFrmFiltroVariacionPlatos.chk_horasClick(Sender: TObject);
begin
   if chk_horas.Checked then begin
       cbHoraDesde.Enabled:=True;
       cbHoraHasta.Enabled:=True;
   end
   else begin
       cbHoraDesde.Enabled:=False;
       cbHoraHasta.Enabled:=False;
   end;
end;

procedure TFrmFiltroVariacionPlatos.Button1Click(Sender: TObject);
Var
    s,FiltroFecha,FiltroHora,FiltroProd,OnLine:string;
begin
    FiltroFecha:='';
    FiltroHora:='';
    FiltroProd:='';
    OnLine:='';


    s:='delete from rptvariacion_tmpo_productos';
    Q3.Close;
    Q3.SQL.Clear;
    Q3.SQL.Add(s);
    Q3.ExecSQL;

    Application.CreateForm(TFrmRptVariacionTmpoProd,FrmRptVariacionTmpoProd);

    if chk_fecha.Checked then begin
        FiltroFecha:=' and p.fecha>="'+fechabd(desde.date)+'" and p.fecha<="'+fechabd(hasta.date)+'" ';
        FrmRptVariacionTmpoProd.qrlabel9.caption:='Desde: '+FechaCH(desde.date)+' - Hasta: '+FechaCH(hasta.date);
    end;

    if chk_horas.Checked then begin
       if cbHoraDesde.Text = '' then begin
          ShowMessage('Debe seleccionar la hora "desde"');
          Exit;
       end;

       if cbHoraHasta.Text = '' then begin
          ShowMessage('Debe seleccionar la hora "hasta"');
          Exit;
       end;
       FiltroHora:=' and p.hora >="'+cbHoraDesde.Text+'" and p.hora <="'+cbHoraHasta.Text+'" ';
    end;

    if chk_actual.Checked then begin
        OnLine:=' from pedido p, producto pr where p.id_producto=pr.id_producto ';
        FrmRptVariacionTmpoProd.qrlabel9.caption:='Fecha: '+DiaFiscalBD;
    end
    else
        OnLine:=' from ventahist p, producto pr where p.id_producto=pr.id_producto ';

    if chk_producto.Checked then
       FiltroProd:=' and p.id_producto='+IntToStr(cb_producto.KeyValue);


    s:='select p.id_producto,pr.descripcion,p.hora,p.hora_fin_preparacion, TIMEDIFF(p.hora_fin_preparacion,p.hora) as tiempo_real '
          +OnLine
          +FiltroFecha
          +FiltroHora
          +FiltroProd;

    Q2.Close;
    Q2.SQL.Clear;
    Q2.SQL.Add(s);
    Q2.Open;
    while not Q2.Eof do begin
        s:='insert into rptvariacion_tmpo_productos(id_producto,nombre_producto,'
             +'tiempo_despacho) values ('
             +Q2.FieldByName('id_producto').AsString+','
             +'"'+Q2.FieldByName('descripcion').AsString+'",'
             +'"'+Q2.FieldByName('tiempo_real').AsString+'")';
        Q3.Close;
        Q3.SQL.Clear;
        Q3.SQL.Add(s);
        Q3.ExecSQL;

        Q2.Next;
    end;

    s:='select id_producto,nombre_producto,CAST(min(tiempo_despacho) AS CHAR) as minimo,CAST(max(tiempo_despacho) AS CHAR) as maximo '
          +' from rptvariacion_tmpo_productos group by id_producto';
    FrmRptVariacionTmpoProd.Query1.Close;
    FrmRptVariacionTmpoProd.Query1.SQL.Clear;
    FrmRptVariacionTmpoProd.Query1.SQL.Add(s);
    FrmRptVariacionTmpoProd.Query1.Open;

    if not(FrmRptVariacionTmpoProd.Query1.Eof) then
       FrmRptVariacionTmpoProd.ListadoProd.Preview
    else
        ShowMessage('No existe información que procesar');

end;

end.
