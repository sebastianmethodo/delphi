unit UFrmFiltroGrupoMay;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db, UfrmFiltroVtaGrupo, ExtCtrls, DBCtrls, Calendar,
  Mask, ComCtrls,decgral, Data.Win.ADODB, QuickRpt;

type
  TFrmFiltroGrupoMay = class(TForm)
    Button1: TButton;
    Panel1: TPanel;
    Panel3: TPanel;
    Button2: TButton;
    DataSource1: TDataSource;
    grupos: TDBLookupComboBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Panel4: TPanel;
    Label6: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    chk_grupo: TCheckBox;
    chk_fecha: TCheckBox;
    chk_gnral: TCheckBox;
    GroupBox1: TGroupBox;
    rdb_codigo: TRadioButton;
    rdb_alfabeto: TRadioButton;
    GroupBox2: TGroupBox;
    rdb_listado: TRadioButton;
    rdb_grafico: TRadioButton;
    btn_ayuda: TButton;
    qGrupo: TADOQuery;
    ProgressBar1: TProgressBar;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btn_ayudaClick(Sender: TObject);
    procedure chk_grupoClick(Sender: TObject);
    procedure chk_gnralClick(Sender: TObject);
    procedure chk_fechaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroGrupoMay: TFrmFiltroGrupoMay;

implementation

uses
  UFrmAyuda,Shared,DmBD, UFrmFirma, FuncionesGenericasMethodo, UFrmGraficosVtaGrupo;

{$R *.DFM}

procedure TFrmFiltroGrupoMay.btn_ayudaClick(Sender: TObject);
begin

   try

      if not IsForm('TFrmAyuda')
      then Application.CreateForm(TFrmAyuda, FrmAyuda);

      FrmAyuda.ShowModal;

   finally

      FrmAyuda.Free;

   end;

end;

procedure TFrmFiltroGrupoMay.Button1Click(Sender: TObject);
var

    FiltroFecha2, FiltroFecha, FiltroGrupo, s, Orden, IdMesas : string;

begin

  FiltroGrupo  := '';
  FiltroFecha  := '';
  FiltroFecha2 := '';

  FrmRptVtaGrupo.fecha.caption := '';

  ProgressBar1.Position := 0;

  if   chk_gnral.Checked
  then chk_fecha.Checked := False;

  if   chk_grupo.Checked
  then FiltroGrupo := ' and g.id_grupomayor='+IntToStr(grupos.KeyValue);

  if chk_fecha.Checked then begin

     FormatSettings.DateSeparator   := '-';
     FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

     FiltroFecha  := ' and v.fecha >= '''+DateToStr(desde.date)+''' and v.fecha <= '''+DateToStr(hasta.date)+''' ';

     FiltroFecha2 := ' and fecha >= '''+DateToStr(desde.date)+''' and fecha <= '''+DateToStr(hasta.date)+''' ';

     FrmRptVtaGrupo.Query2.SQL.clear;

     FrmRptVtaGrupo.Query2.SQL.Add('select sum(preciounit*cantidad) as total from ventahist where id_mesa > 0 ' + FiltroFecha2);

     FormatSettings.ShortDateFormat := 'dd-mm-yyyy';

     FrmRptVtaGrupo.fecha.caption := 'Desde:'+DateToStr(desde.date)+' - Hasta:'+DateToStr(hasta.date);

  end
  else begin

     FrmRptVtaGrupo.Query2.SQL.clear;

     FrmRptVtaGrupo.Query2.SQL.Add('select sum(preciounit*cantidad) as total from ventahist where id_mesa > 0');

     FrmRptVtaGrupo.fecha.caption := 'TODOS LOS REGISTROS';

  end;

  if rdb_listado.Checked then begin

     if   rdb_codigo.Checked
     then Orden := ' ORDER BY g.id_grupomayor'
     else Orden := ' ORDER BY g.nombre';

     IdMesas := 'select id_mesa from mesahist where id_mesa>0 '+FiltroFecha2+' and tipo_docto = ''S/D'' and consumo=0';

     s := 'delete from rptgrpmayor';

     PQueryADO(ModuloBD.Q1,s,'e','');

     s := 'select g.id_grupomayor, g.nombre, SUM(cantidad) as TotalCant '
        + 'from familia f, ventahist v, grupomayor g  '
        + 'WHERE v.id_familia = f.id_familia and f.id_grupomayor = g.id_grupomayor '
        + FiltroFecha
        + FiltroGrupo
        + ' GROUP BY g.id_grupomayor, g.nombre '
        + Orden;

     PQueryADO(ModuloBD.Q1,s,'o','');

     While not(ModuloBD.Q1.Eof) do begin

        s := 'INSERT INTO rptgrpmayor (id_grupo, nombre_grupo, unidades_vendidas) values ('
            + ModuloBD.Q1.FieldByName('id_grupomayor').AsString+','
            + ''''+ModuloBD.Q1.FieldByName('nombre').AsString+''','
            + ModuloBD.Q1.FieldByName('TotalCant').AsString+')';

        PQueryADO(ModuloBD.Q2,s,'e','');

        ProgressBar1.StepIt;

        ModuloBD.Q1.Next;

     end;

     s := 'select g.id_grupomayor, SUM(preciounit*cantidad) as TotalGrupo '
        + 'from familia f, ventahist v, grupomayor g  '
        + 'WHERE v.id_familia=f.id_familia and(f.id_grupomayor=g.id_grupomayor) '
        + FiltroFecha
        + ' and v.id_mesa NOT IN ('+IdMesas+') '
        + ' GROUP BY g.id_grupomayor '
        + Orden;

     PQueryADO(ModuloBD.Q1,s,'o','');

     While not(ModuloBD.Q1.Eof) do begin

        s := 'UPDATE rptgrpmayor set venta_total_cd='+ModuloBD.Q1.FieldByName('TotalGrupo').AsString
            +' where id_grupo='+ModuloBD.Q1.FieldByName('id_grupomayor').AsString;

        PQueryADO(ModuloBD.Q2,s,'e','');

        ProgressBar1.StepIt;

        ModuloBD.Q1.Next;

     end;

     s := 'select g.id_grupomayor, SUM(preciounit*cantidad) as TotalGrupo '
        + 'from familia f, ventahist v, grupomayor g  '
        + 'WHERE v.id_familia=f.id_familia and(f.id_grupomayor=g.id_grupomayor) '
        + FiltroFecha
        + ' and v.id_mesa IN ('+IdMesas+') '
        + ' GROUP BY g.id_grupomayor '
        + Orden;

     PQueryADO(ModuloBD.Q1,s,'o','');

     While not(ModuloBD.Q1.Eof) do begin

        s := 'UPDATE rptgrpmayor set venta_total_sd='+ModuloBD.Q1.FieldByName('TotalGrupo').AsString
           + ' where id_grupo='+ModuloBD.Q1.FieldByName('id_grupomayor').AsString;

        PQueryADO(ModuloBD.Q2,s,'e','');

        ProgressBar1.StepIt;

        ModuloBD.Q1.Next;

     end;

     ProgressBar1.Position := 0;

     FrmRptVtaGrupo.Query1.Close;
     FrmRptVtaGrupo.Query1.SQL.Clear;
     FrmRptVtaGrupo.Query1.SQL.Add('select * from rptgrpmayor');

     FrmRptVtaGrupo.Query1.open;

     FrmRptVtaGrupo.Query2.Open;

     FrmRptvtagrupo.ADOTable1.open;

     FormatSettings.ShortDateFormat := 'DD/MM/YYYY';

     if   not FrmRptVtaGrupo.Query1.EOF
     then FrmRptVtaGrupo.QuickRep1.Preview
     else showmessage('No hay Datos Disponibles');

     FormatSettings.ShortDateFormat:='MM/DD/YYYY';

     FrmRptVtaGrupo.Query1.close;
     FrmRptVtaGrupo.Query2.close;
     FrmRptVtaGrupo.ADOTable1.close;

  end
  else begin

     // GRAFICO

     FormatSettings.ShortDateFormat := 'dd-mm-yyyy';

     FrmGraficoVtaMay.ChartView.Title.Text := 'Desde: ' + DateToStr(Desde.DateTime) + ' - Hasta: ' + DateToStr(Hasta.DateTime) + #10#13+'Fecha impresión: ' + DateToStr(Date);

     if FiltroFecha <> '' then begin

        FrmGraficoVtaMay.ADOQuery1.Close;

        FrmGraficoVtaMay.ADOQuery1.sql.clear;

        FrmGraficoVtaMay.ADOQuery1.sql.Add('select g.id_grupomayor,g.nombre,sum(v.preciounit*v.cantidad) as totalmas '
                                          +'from ventahist v,familia f,grupomayor g,producto p '
                                          +'where f.Id_familia = p.id_Familia AND p.Id_producto = v.Id_producto '
                                          +' AND f.id_grupomayor=g.id_grupomayor '
                                          +FiltroGrupo
                                          +FiltroFecha
                                          +' group by g.id_grupomayor,g.nombre '
                                          +'order by g.nombre ');

     end
     else begin

        FrmGraficoVtaMay.ADOQuery1.Close;

        FrmGraficoVtaMay.ADOQuery1.sql.clear;

        FrmGraficoVtaMay.ADOQuery1.sql.Add('select g.id_grupomayor,g.nombre,sum(v.preciounit*v.cantidad) as totalmas '
                                          +'from ventahist v,familia f,grupomayor g,producto p '
                                          +'where f.Id_familia = p.id_Familia AND p.Id_producto = v.Id_producto '
                                          +' AND f.id_grupomayor=g.id_grupomayor '
                                          +FiltroGrupo
                                          +' group by g.id_grupomayor,g.nombre '
                                          +'order by g.nombre ');

     end;


     FrmGraficoVtaMay.ADOQuery1.Open;

     FrmGraficoVtaMay.ShowModal;

     FrmGraficoVtaMay.ADOQuery1.Close;


  end;

end;

procedure TFrmFiltroGrupoMay.Button2Click(Sender: TObject);
begin

   close;

end;

procedure TFrmFiltroGrupoMay.chk_fechaClick(Sender: TObject);
begin

   if   chk_fecha.Checked
   then chk_gnral.Checked := False;

end;

procedure TFrmFiltroGrupoMay.chk_gnralClick(Sender: TObject);
begin

   if   chk_gnral.Checked
   then chk_fecha.Checked := False
   else chk_fecha.Checked := True;

end;

procedure TFrmFiltroGrupoMay.chk_grupoClick(Sender: TObject);
begin

   if   chk_grupo.Checked
   then grupos.Enabled := True
   else grupos.Enabled := False;

end;

procedure TFrmFiltroGrupoMay.FormActivate(Sender: TObject);
begin

   FormatSettings.ShortDateFormat := 'dd-mm-yyyy';
   desde.date:=date;
   hasta.date:=date;

end;


end.

