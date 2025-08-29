unit UFrmFiltroMermas;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, StdCtrls, DBCtrls, ComCtrls, ExtCtrls, QuickRpt;

type
  TFrmFiltroMermas = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    Chk_Fecha: TCheckBox;
    Panel1: TPanel;
    Label3: TLabel;
    Chk_articulo: TCheckBox;
    Panel2: TPanel;
    Label4: TLabel;
    Cbx_RazonMerma: TDBLookupComboBox;
    chk_merma: TCheckBox;
    GroupBox1: TGroupBox;
    rbact: TRadioButton;
    rbhist: TRadioButton;
    Button1: TButton;
    Button2: TButton;
    Hola: TButton;
    DataSource2: TDataSource;
    Q_Merma: TQuery;
    cbarticulo: TDBLookupComboBox;
    Qarticulo: TQuery;
    Darticulo: TDataSource;
    Panel4: TPanel;
    Label6: TLabel;
    Cbx_BOrigen: TDBLookupComboBox;
    Chk_BOrigen: TCheckBox;
    QBodega: TQuery;
    DataSource1: TDataSource;
    q1: TQuery;
    Q2: TQuery;
    QRCompositeReport1: TQRCompositeReport;
    Database1: TDatabase;
    procedure Button2Click(Sender: TObject);
    procedure Chk_articuloClick(Sender: TObject);
    procedure chk_mermaClick(Sender: TObject);
    procedure Chk_FechaClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure Chk_BOrigenClick(Sender: TObject);
    procedure QRCompositeReport1AddReports(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroMermas: TFrmFiltroMermas;

implementation

uses UFrmRptMermas;

{$R *.DFM}

procedure TFrmFiltroMermas.Button2Click(Sender: TObject);
begin
   Close;
end;

procedure TFrmFiltroMermas.Chk_articuloClick(Sender: TObject);
begin
    if Chk_Articulo.Checked then
        cbarticulo.Enabled:=true
    else
        cbarticulo.Enabled:=false;
end;

procedure TFrmFiltroMermas.chk_mermaClick(Sender: TObject);
begin
     if chk_merma.Checked then
        cbx_razonmerma.Enabled:=true
     else
        cbx_razonmerma.Enabled:=false;
end;

procedure TFrmFiltroMermas.Chk_FechaClick(Sender: TObject);
begin
   if chk_fecha.Checked then begin
      desde.Enabled:=true;
      hasta.Enabled:=true;
   end
   else begin
      desde.Enabled:=false;
      hasta.Enabled:=false;
   end;
end;

procedure TFrmFiltroMermas.Button1Click(Sender: TObject);
Var
    Filtro_Fecha,Filtro_Articulo,Filtro_Merma,s,Tipo_Reporte,Filtro_Bodega:String;
    IdTransferencia,Fecha,IdBorigen,IdBdestino,IdMerma,Comentario,IdMov:string;
    Tipo, Descripcion, IdOperador, Hora, Nombre, IdArticulo, NomArticulo:string;
    IdUnidCompra, NomUnidad, NomBodega,Id_Bodega,s2,Filtro_Bodega2:string;
    Cant,CostoUnit,Devuelta:Real;

begin
      THOUSANDSEPARATOR:=',';
      DecimalSeparator:='.';
      ShortDateFormat:='yyyy-mm-dd';

      Filtro_Fecha:='';
      Filtro_Articulo:='';
      Filtro_Merma:='';
      Filtro_Bodega:='';
      Filtro_Bodega2:='';
      Tipo_Reporte:='';

      if chk_fecha.Checked then
         Filtro_Fecha:=' and T.fecha >= "'+DateToStr(desde.DateTime)+'"'
                      +' and T.fecha <= "'+DateToStr(hasta.DateTime)+'"';

      if chk_articulo.Checked then
         Filtro_Articulo:=' and DM.id_articulo = '+IntToStr(CbArticulo.keyValue);

      if chk_merma.Checked then
         Filtro_Merma:=' and M.id_merma = '+IntToStr(Cbx_RazonMerma.KeyValue);

      if Chk_BOrigen.Checked then begin
         Filtro_Bodega:=' and T.id_borigen = '+IntToStr(Cbx_BOrigen.KeyValue);
         Filtro_Bodega2:=' and T.id_bdestino = '+IntToStr(Cbx_BOrigen.KeyValue);
      end;

      if rbact.Checked then
         Tipo_Reporte:='transferencia T, detalle_transferencia DT, ';

      if rbhist.Checked then
         Tipo_Reporte:='transferenciahist T, det_transferhist DT, ';


      s:='select T.id_transferencia,T.fecha,T.id_borigen,T.id_bdestino,T.id_merma,T.comentario,T.id_mov, '
          +' M.tipo,M.descripcion, '
          +' DT.cantidad as Cant, '
          +' OT.id_operador, OT.hora, O.nombre, '
          +' DM.id_articulo, DM.costounit, '
          +' A.nombre as nom_articulo, '
          +' CU.id_unid_inventario, U.nombre as nom_unidad, '
          +' B.nombre as nom_bodega '
          +' from '
          +Tipo_Reporte
          +' merma M, operador_transaccion OT, operador O, detmovart DM, '
          +' articulo A, conversion_unid CU, unidad U, bodega B '
          +' Where T.id_merma = M.id_merma and T.id_transferencia = OT.n_registro '
          +' and OT.id_tipo_registro = 17 and OT.id_operador = O.id_operador and T.id_mov = DM.id_mov '
          +' and DM.mov = -1 and DM.id_articulo = A.id_articulo and A.id_articulo = CU.id_articulo and CU.id_unid_inventario = U.id_unidad '
          +' and DT.id_transferencia = T.id_transferencia '
          +' and  T.id_borigen = B.id_bodega '
          +' and DT.id_articulo = DM.id_articulo '          
        +Filtro_Bodega
        +Filtro_Fecha
        +Filtro_Articulo
        +Filtro_Merma;


      Application.CreateForm(TFrmRptMermas,FrmRptMermas);
      FrmRptMermas.Query1.close;
      FrmRptMermas.Query1.sql.clear;
      FrmRptMermas.Query1.sql.add(s);
      FrmRptMermas.Query1.open;
      if FrmRptMermas.Query1.Eof then
         Showmessage('No existen datos para mostrar')
      else
         FrmRptMermas.QuickRep1.Preview;



end;

procedure TFrmFiltroMermas.FormActivate(Sender: TObject);
begin
   desde.DateTime:=Date;
   hasta.DateTime:=date;
end;

procedure TFrmFiltroMermas.Chk_BOrigenClick(Sender: TObject);
begin
   if Chk_BOrigen.Checked then
      Cbx_BOrigen.Enabled:=True
   else
      Cbx_BOrigen.Enabled:=False;
end;

procedure TFrmFiltroMermas.QRCompositeReport1AddReports(Sender: TObject);
begin
       QRCompositeReport1.Reports.Add(FrmRptMermas.QuickRep1);
       QRCompositeReport1.Reports.Add(FrmRptMermas.QuickRep2);
end;

end.
