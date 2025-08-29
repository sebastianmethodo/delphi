unit UFrmFiltroFamiliaProd;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, StdCtrls, ComCtrls, DBCtrls, ExtCtrls;

type
  TFrmFiltroFamiliaProd = class(TForm)
    Panel2: TPanel;
    Label4: TLabel;
    ChBFamilia: TCheckBox;
    familia: TDBLookupComboBox;
    Panel4: TPanel;
    Label6: TLabel;
    CHReporte: TCheckBox;
    Button1: TButton;
    Button2: TButton;
    Panel1: TPanel;
    Label1: TLabel;
    CHBProducto: TCheckBox;
    CBProducto: TDBLookupComboBox;
    DataSource1: TDataSource;
    DataSource2: TDataSource;
    RadioGroup1: TRadioGroup;
    Codigo: TRadioButton;
    nombre: TRadioButton;
    Hola: TButton;
    Query1: TQuery;
    Query2: TQuery;
    procedure Button2Click(Sender: TObject);
    procedure ChBFamiliaClick(Sender: TObject);
    procedure CHBProductoClick(Sender: TObject);
    procedure CHReporteClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure CodigoClick(Sender: TObject);
    procedure nombreClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure HolaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroFamiliaProd: TFrmFiltroFamiliaProd;

implementation

uses UFrmRptFamiliaProd,UFrmAyuda;

{$R *.DFM}


procedure TFrmFiltroFamiliaProd.Button2Click(Sender: TObject);
begin
ModalResult:=1;
end;

procedure TFrmFiltroFamiliaProd.ChBFamiliaClick(Sender: TObject);
begin
     If ChBFamilia.Checked=true then
     begin
          familia.Enabled:=true;
          CHReporte.Checked:=false;
          CHBProducto.Checked:=false;
     end
     else
     begin
          familia.Enabled:=false;
     end;
end;




procedure TFrmFiltroFamiliaProd.CHBProductoClick(Sender: TObject);
begin
     If CHBProducto.Checked=true then
     begin
          CBProducto.Enabled:=true;
          ChBFamilia.Checked:=false;
          CHReporte.Checked:=false;
     end
     else
     begin
          CBProducto.Enabled:=false;
     end;
end;

procedure TFrmFiltroFamiliaProd.CHReporteClick(Sender: TObject);
begin
     If CHReporte.Checked=true then
     begin
          CHBProducto.Checked:=false;
          ChBFamilia.Checked:=false;
     end;
end;

procedure TFrmFiltroFamiliaProd.Button1Click(Sender: TObject);
begin

     if (CHReporte.Checked=true) then
     begin
          frmrptfamiliaprod.QArticulo.Filtered:=false;
          FrmRptFamiliaProd.Table1.Active:=true;
          FrmRptFamiliaProd.QArticulo.Active:=true;
          FrmRptFamiliaProd.QuickRep1.Preview;
          FrmRptFamiliaProd.Table1.Active:=false;
          FrmRptFamiliaProd.QArticulo.Active:=false;
     end
     else
     if (ChBFamilia.Checked=true) then
     begin
          if familia.Text<>'' then
          begin
               frmrptfamiliaprod.QArticulo.Filter:='id_familia='
                       + IntToStr(Familia.KeyValue);
               frmrptfamiliaprod.QArticulo.Filtered:=true;
               FrmRptFamiliaProd.Table1.Active:=true;
               FrmRptFamiliaProd.QArticulo.Active:=true;
               FrmRptFamiliaProd.QuickRep1.Preview;
               FrmRptFamiliaProd.Table1.Active:=false;
               FrmRptFamiliaProd.QArticulo.Active:=false;
          end
          else
              showmessage('Seleccione una familia');
     end
     else
     if (CHBProducto.Checked=true) then
     begin
          if CBProducto.Text<>'' then
          begin
               frmrptfamiliaprod.QArticulo.Filter:='id_producto='
                        + IntToStr(cbproducto.KeyValue); ;
               frmrptfamiliaprod.QArticulo.Filtered:=true;
               FrmRptFamiliaProd.Table1.Active:=true;
               FrmRptFamiliaProd.QArticulo.Active:=true;
               FrmRptFamiliaProd.QuickRep1.Preview;
               FrmRptFamiliaProd.Table1.Active:=false;
               FrmRptFamiliaProd.QArticulo.Active:=false;
          end
          else
              showmessage('Seleccione un producto');
     end;

end;
procedure TFrmFiltroFamiliaProd.CodigoClick(Sender: TObject);
begin
     if Codigo.Checked=true then
     begin
          with FrmRptFamiliaProd.QArticulo do
          begin
               sql.Clear;
               sql.Add('select f.id_familia, f.descripcion as "nom_familia", p.id_producto, '
                        +'p.descripcion as "nom_producto", p.precio1, p.precio2, p.precio3 '
                        +'from familia f, producto p where f.id_familia=p.id_familia '
                        +'order by f.id_familia');
               open;
          end;
     end;
end;

procedure TFrmFiltroFamiliaProd.nombreClick(Sender: TObject);
begin
     if nombre.Checked=true then
     begin
          with FrmRptFamiliaProd.QArticulo do
          begin
               sql.Clear;
               sql.Add('select f.id_familia, f.descripcion as "nom_familia", p.id_producto, '
                        +'p.descripcion as "nom_producto", p.precio1, p.precio2, p.precio3 '
                        +'from familia f, producto p where f.id_familia=p.id_familia '
                        +'order by f.descripcion');
               open;
          end;
     end;
end;

procedure TFrmFiltroFamiliaProd.FormShow(Sender: TObject);
begin
     Application.Createform(TFrmRptFamiliaProd,FrmRptFamiliaProd);
end;


procedure TFrmFiltroFamiliaProd.HolaClick(Sender: TObject);
begin
//Application.HelpJump('reporte_familia_producto');
  Application.CreateForm(TFrmAyuda,FrmAyuda);
  FrmAyuda.ShowModal;
  FrmAyuda.Destroy;
end;

end.
