unit FrmFiltroDetalleMesas;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, ComCtrls, DB, DBTables, DBCtrls, Shared;

type
  TFrmFiltroDetTipoMesas = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    btnsalir: TButton;
    btnprocesar: TButton;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    Label1: TLabel;
    Label2: TLabel;
    chk_fecha: TCheckBox;
    Label3: TLabel;
    chk_turno: TCheckBox;
    Qturno: TQuery;
    DataSource1: TDataSource;
    cbx_turno: TDBLookupComboBox;
    GroupBox1: TGroupBox;
    rdb_actuales: TRadioButton;
    rdb_historicos: TRadioButton;
    Query1: TQuery;
    procedure btnsalirClick(Sender: TObject);
    procedure chk_fechaClick(Sender: TObject);
    procedure chk_turnoClick(Sender: TObject);
    procedure rdb_historicosClick(Sender: TObject);
    procedure btnprocesarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure rdb_actualesClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroDetTipoMesas: TFrmFiltroDetTipoMesas;

implementation

uses UFrmRptMermas, UFrmRptDetalleMesas;

{$R *.dfm}

//---------------------------------------------------------------------------//

procedure TFrmFiltroDetTipoMesas.btnsalirClick(Sender: TObject);
begin
      Close;
end;

//---------------------------------------------------------------------------//

procedure TFrmFiltroDetTipoMesas.chk_fechaClick(Sender: TObject);
begin
     if chk_fecha.Checked then begin
         rdb_actuales.Checked:=False;
         rdb_historicos.Checked:=True;
     end;
end;

//---------------------------------------------------------------------------//

procedure TFrmFiltroDetTipoMesas.chk_turnoClick(Sender: TObject);
begin
    if chk_turno.Checked then begin
        cbx_turno.Enabled:=True;
        rdb_actuales.Checked:=False;
    end
    else begin
        cbx_turno.Enabled:=False;

    end;
end;

//---------------------------------------------------------------------------//

procedure TFrmFiltroDetTipoMesas.rdb_historicosClick(Sender: TObject);
begin
   if rdb_historicos.Checked then
       chk_fecha.Checked:=True;
end;

//---------------------------------------------------------------------------//

procedure TFrmFiltroDetTipoMesas.btnprocesarClick(Sender: TObject);
var
    Filtro_Fecha,Filtro_Turno, Origen_Datos :string;
    Tipo_Reporte,Fecha_Doctos_Anul:string;
    s:string;
    SumaSalon,SumaDelivery,SumaVentaDirecta:integer;
begin
    FormatSettings.DateSeparator:= '-';
    FormatSettings.ShortDateFormat:='yyyy-mm-dd';

    Application.CreateForm(TFrmRptDetTipoVenta,FrmRptDetTipoVenta);

    if chk_fecha.Checked then begin
        Filtro_Fecha:=' and fecha >= "'+DateToStr(desde.DateTime)+'" and fecha <= "'+DateToStr(hasta.DateTime)+'" ';
        Fecha_Doctos_Anul:=' fecha >= "'+DateToStr(desde.DateTime)+'" and fecha <= "'+DateToStr(hasta.DateTime)+'" ';

        FormatSettings.ShortDateFormat:='dd-mm-yyyy';
        FrmRptDetTipoVenta.desde.Caption:=DateToStr(Desde.DateTime);
        FrmRptDetTipoVenta.hasta.Caption:=DateToStr(Hasta.DateTime);
    end
    else begin
        Filtro_Fecha:='';
        Fecha_Doctos_Anul:=' fecha = "'+DiaFiscalBD+'" ';

        FrmRptDetTipoVenta.desde.Caption:=DiaFiscalBD;
        FrmRptDetTipoVenta.hasta.Caption:=DiaFiscalBD;
    end;

    if chk_turno.Checked then begin
        Filtro_Turno:=' and id_turno= "'+IntToStr(cbx_turno.KeyValue)+'" ';
    end
    else begin
        Filtro_Turno:='';
    end;

      if rdb_actuales.Checked then
         Tipo_Reporte:=' mesa ';

      if rdb_historicos.Checked then
         Tipo_Reporte:=' mesahist ';

    //Salón
    SumaSalon:=0;
    s:='select count(id_mesa) as cuantos from '
         +Tipo_Reporte
         +'where '
         +' numero NOT IN(99999,9999,999) '
         +' and cerrada IS NOT NULL '
         +Filtro_Fecha
         +Filtro_Turno;
    PQuery(Query1,s,'o','');
    FrmRptDetTipoVenta.QRLabel18.Caption:=IntToStr(Query1.FieldByName('cuantos').AsInteger);
    SumaSalon:=SumaSalon + Query1.FieldByName('cuantos').AsInteger;

    s:='select count(id_mesa) as cuantos from '
         +Tipo_Reporte
         +'where '
         +' numero NOT IN(99999,9999,999) '
         +' and cerrada IS NULL '
         +Filtro_Fecha
         +Filtro_Turno;
    PQuery(Query1,s,'o','');
    FrmRptDetTipoVenta.QRLabel19.Caption:=IntToStr(Query1.FieldByName('cuantos').AsInteger);
    SumaSalon:=SumaSalon + Query1.FieldByName('cuantos').AsInteger;

    s:='SELECT count(id_mesa) as cuantos FROM doctos_anul where '
        +Fecha_Doctos_Anul
        +' and numero NOT IN(99999,9999,999) ';
    PQuery(Query1,s,'o','');
    FrmRptDetTipoVenta.QRLabel20.Caption:=IntToStr(Query1.FieldByName('cuantos').AsInteger);

    FrmRptDetTipoVenta.QRLabel27.Caption:=IntToStr(SumaSalon);

    //Delivery
    SumaDelivery:=0;
    s:='select count(id_mesa) as cuantos from '
         +Tipo_Reporte
         +'where '
         +' numero IN(99999) '
         +' and cerrada IS NOT NULL '
         +Filtro_Fecha
         +Filtro_Turno;
    PQuery(Query1,s,'o','');
    FrmRptDetTipoVenta.QRLabel21.Caption:=IntToStr(Query1.FieldByName('cuantos').AsInteger);
    SumaDelivery:=SumaDelivery + Query1.FieldByName('cuantos').AsInteger;

    s:='select count(id_mesa) as cuantos from '
         +Tipo_Reporte
         +'where '
         +' numero IN(99999) '
         +' and cerrada IS NULL '
         +Filtro_Fecha
         +Filtro_Turno;
    PQuery(Query1,s,'o','');
    FrmRptDetTipoVenta.QRLabel22.Caption:=IntToStr(Query1.FieldByName('cuantos').AsInteger);
    SumaDelivery:=SumaDelivery + Query1.FieldByName('cuantos').AsInteger;

    s:='SELECT count(id_mesa) as cuantos FROM doctos_anul where '
        +Fecha_Doctos_Anul
        +' and numero IN(99999) ';
    PQuery(Query1,s,'o','');
    FrmRptDetTipoVenta.QRLabel23.Caption:=IntToStr(Query1.FieldByName('cuantos').AsInteger);

    FrmRptDetTipoVenta.QRLabel30.Caption:=IntToStr(SumaDelivery);

    //Venta Directa
    SumaVentaDirecta:=0;
    s:='select count(id_mesa) as cuantos from '
         +Tipo_Reporte
         +'where '
         +' numero IN(9999) '
         +' and cerrada IS NOT NULL '
         +Filtro_Fecha
         +Filtro_Turno;
    PQuery(Query1,s,'o','');
    FrmRptDetTipoVenta.QRLabel24.Caption:=IntToStr(Query1.FieldByName('cuantos').AsInteger);
    SumaVentaDirecta:=SumaVentaDirecta + Query1.FieldByName('cuantos').AsInteger;

    s:='select count(id_mesa) as cuantos from '
         +Tipo_Reporte
         +'where '
         +' numero IN(9999) '
         +' and cerrada IS NULL '
         +Filtro_Fecha
         +Filtro_Turno;
    PQuery(Query1,s,'o','');
    FrmRptDetTipoVenta.QRLabel25.Caption:=IntToStr(Query1.FieldByName('cuantos').AsInteger);
    SumaVentaDirecta:=SumaVentaDirecta + Query1.FieldByName('cuantos').AsInteger;

    s:='SELECT count(id_mesa) as cuantos FROM doctos_anul where '
        +Fecha_Doctos_Anul
        +' and numero IN(9999) ';
    PQuery(Query1,s,'o','');
    FrmRptDetTipoVenta.QRLabel26.Caption:=IntToStr(Query1.FieldByName('cuantos').AsInteger);

    FrmRptDetTipoVenta.QRLabel33.Caption:=IntToStr(SumaVentaDirecta);

    FrmRptDetTipoVenta.Query1.Close;
    FrmRptDetTipoVenta.Query1.Open;
    FrmRptDetTipoVenta.QuickRep1.Preview;

end;

//---------------------------------------------------------------------------//

procedure TFrmFiltroDetTipoMesas.FormActivate(Sender: TObject);
begin

end;

//---------------------------------------------------------------------------//
procedure TFrmFiltroDetTipoMesas.rdb_actualesClick(Sender: TObject);
begin
  if rdb_actuales.Checked then begin
      chk_fecha.Checked:=False;
      chk_turno.Checked:=False;
  end;

end;

procedure TFrmFiltroDetTipoMesas.FormCreate(Sender: TObject);
begin
    desde.DateTime:=Date;
    hasta.DateTime:=date;
end;

end.
