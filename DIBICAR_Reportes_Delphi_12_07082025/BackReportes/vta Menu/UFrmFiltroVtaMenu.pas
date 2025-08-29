unit UFrmFiltroVtaMenu;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, ExtCtrls,decgral;

type
  TFrmFiltroMenu = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    chkFecha: TCheckBox;
    Panel1: TPanel;
    Label3: TLabel;
    ChkGReporte: TCheckBox;
    greporte: TEdit;
    Panel4: TPanel;
    Label6: TLabel;
    ChkRGeneral: TCheckBox;
    Button1: TButton;
    Button2: TButton;
    Hola: TButton;
    Panel2: TPanel;
    Label4: TLabel;
    chkProducto: TCheckBox;
    producto: TEdit;
    sbar: TStatusBar;
    procedure Button1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure ChkRGeneralClick(Sender: TObject);
    procedure chkFechaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroMenu: TFrmFiltroMenu;

implementation

uses UFrmRptVta, UFrmRptVtaMenu, shared;

{$R *.DFM}







procedure TFrmFiltroMenu.Button1Click(Sender: TObject);
var
      StrDesde,StrHasta,StranoDesde,StranoHasta,check1,check2,check3: string;
      s:string;
begin
    SetFormats;
    Application.createform(TFrmRptVtaMenu,FrmRptVtaMenu);
    sBar.simpletext:='Procesando, por favor espere un momento...';
    check1:='';
    check2:='';
    check3:='';

    FrmRptVtaMenu.Query2.sql.clear;
    FrmRptVtaMenu.Query2.sql.add('select sum(preciounit*cantidad) as total'
                                  +' from ventahist');
    if (ChkgReporte.checked=true) then
         check1:='greporte='+#39+greporte.text+'*'+#39;

    if (chkProducto.checked=true) then
         check2:='producto='+#39+producto.text+'*'+#39;

    if (ChkFecha.checked=true) then begin  //FECHA
         check3:='fecha>='''+fechaBD(desde.date)+''' and '
                  +'fecha<='''+fechaBD(hasta.date)+'''';
         FrmRptVtaMenu.Query2.sql.add('where '+check3);
    end;

    if (ChkRGeneral.checked=true) then begin
        FrmRptVtaMenu.Query1.Filtered:=false;
    end
    else begin
          if (not(check1='') and not(check2=''))then //Familia-Producto
              check2:=' and '+check2;

          if (not(check3=''))then //Fecha
              check3:=' and '+check3;

          FrmRptVtaMenu.Query1.Filter:=check1+check2;

          if (not(check1='') or not(check2=''))then
              FrmRptVtaMenu.Query1.Filtered:=true;
    end;

    with FrmRptVtaMenu.Query1 do begin
        sql.clear;
        sql.add('SELECT f.id_grupoReporte, gr.nombre greporte,f.id_familia,'
                 +'desc_prod producto,v.id_producto,'
                 +'Sum(cantidad) cantidad,'
                 +'PrecioUnit, sum(PrecioUnit*cantidad) Total '
                 +'FROM Familia  f ,VentaHist v, Grupo_Reporte gr '
                 +'WHERE  (v.id_familia = f.id_Familia) and '
                 +'f.id_grupoReporte=gr.id_grupoReporte '+check3
                 +' group by  f.id_grupoReporte,gr.nombre,f.id_familia, '
                 +'desc_prod,v.id_producto,PrecioUnit'
                 );
        sql.add(' order by f.id_grupoReporte, producto');
    end;

    s:=FrmRptVtaMenu.Query1.SQL.Text;
    s:=FrmRptVtaMenu.Query2.SQL.Text;
    FrmRptVtaMenu.query1.open;
    FrmRptVtaMenu.query2.open;
    FrmRptVtaMenu.ADOtable1.open;
    FormatSettings.ShortDateFormat:='DD/MM/YYYY';
    FrmRptVtaMenu.fecha.caption:=
             'Desde:'+fechach(desde.date)
               +' - Hasta:'+fechach(hasta.date);
    if FrmRptVtaMenu.Query1.EOF then
         showmessage('No se puede encontrar información para el criterio seleccionado ')
    else
         FrmRptVtaMenu.quickrep1.preview;

    FrmRptVtaMenu.query1.close;
    FrmRptVtaMenu.query2.close;
    FrmRptVtaMenu.ADOTable1.close;


end;


procedure TFrmFiltroMenu.FormActivate(Sender: TObject);
begin
  sBar.simpletext:='';
  desde.date:=Date;
  hasta.date:=Date;
end;

procedure TFrmFiltroMenu.Button2Click(Sender: TObject);
begin
close;
end;


procedure TFrmFiltroMenu.ChkRGeneralClick(Sender: TObject);
begin
  ChkgReporte.checked:=false;
  ChkFecha.checked:=false;
  ChkProducto.checked:=false;
end;

procedure TFrmFiltroMenu.chkFechaClick(Sender: TObject);
begin
  chkrGeneral.Checked :=false;
end;

end.
