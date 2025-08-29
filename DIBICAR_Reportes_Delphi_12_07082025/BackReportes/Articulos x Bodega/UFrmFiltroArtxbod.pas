unit UFrmFiltroArtxbod;

interface
                                  
uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db, DBTables,UFrmRptArtxBod, ExtCtrls, DBCtrls, Calendar,
  Mask, ComCtrls;

type
  TFrmFiltroArtxBod = class(TForm)
    Button1: TButton;
    Panel1: TPanel;
    Panel2: TPanel;
    Button2: TButton;
    DataSource1: TDataSource;
    DataSource2: TDataSource;
    Articulo: TDBLookupComboBox;
    producto: TDBLookupComboBox;
    Label3: TLabel;
    Label4: TLabel;
    Panel4: TPanel;
    Label6: TLabel;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    CheckBox4: TCheckBox;
    GroupBox1: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    Hola: TButton;
    Query1: TQuery;
    Query2: TQuery;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure checkbox1Click(Sender: TObject);
    procedure checkbox2Click(Sender: TObject);
    procedure checkbox4Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure CheckBox4MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox2MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox3MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FormCreate(Sender: TObject);
    procedure HolaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroArtxBod: TFrmFiltroArtxBod;
  d:integer;
implementation

uses UFrmAyuda;


{$R *.DFM}

procedure TFrmFiltroArtxBod.Button1Click(Sender: TObject);
var
  check1,check2: string;
  s:string;
begin
    check1:='';
    check2:='';
    if (checkbox1.checked=true) then
       check1:=' and s.id_articulo='+IntToStr(articulo.KeyValue);
    if (checkbox2.checked=true) then
       check2:=' and s.id_bodega='+IntToStr(producto.KeyValue);

    if RadioButton2.Checked then begin
        FrmRptArtxbod.Query1.SQL.Clear;
        s:='SELECT * FROM Articulo, stock_bodega s, Bodega, grupo_articulos g '
             +'WHERE ( Articulo.Id_articulo = s.Id_Articulo )'
             +' AND ( s.Id_bodega = bodega.Id_bodega ) '
             +' AND ( g.Id_grupo = Articulo.Id_grupo ) '
             +check1
             +check2
             +' order by bodega.nombre,articulo.nombre';
        FrmRptArtxbod.Query1.SQL.Add(lowercase(s));
    end
    else begin
            FrmRptArtxbod.Query1.SQL.Clear;
            s:='SELECT * FROM Articulo, stock_bodega s, Bodega, grupo_articulos g '
                  +'WHERE ( Articulo.Id_articulo = s.Id_Articulo ) '
                  +' AND ( s.Id_bodega = bodega.Id_bodega ) '
                  +' AND ( g.Id_grupo = Articulo.id_grupo ) '
                  +check1
                  +check2
                  +' order by bodega.id_bodega,articulo.id_articulo';
            FrmRptArtxbod.Query1.SQL.Add(lowercase(s));
    end;
    FrmRptArtxbod.Query1.open;
    if FrmRptArtxbod.Query1.EOF then
         showmessage('No hay Datos Disponibles!!!')
    else begin
          FrmRptArtxbod.table1.open;
          FrmRptArtxbod.quickrep1.preview;
    end;
    FrmRptArtxbod.Query1.close;
    FrmRptArtxbod.Table1.close;
end;

 procedure TFrmFiltroArtxBod.Button2Click(Sender: TObject);
begin
ModalResult:=1;
end;

procedure TFrmFiltroArtxBod.checkbox1Click(Sender: TObject);
begin
if d=0 then begin
if checkbox1.checked=true then
   articulo.Enabled:=true else articulo.Enabled:=false;
checkbox4.checked:=false;
end;
end;

procedure TFrmFiltroArtxBod.checkbox2Click(Sender: TObject);
begin
if d=0 then begin
if checkbox2.checked=true then
   producto.Enabled:=true else producto.Enabled:=false;
checkbox4.checked:=false;
end;
end;

procedure TFrmFiltroArtxBod.checkbox4Click(Sender: TObject);
begin
if d=4 then begin
articulo.Enabled:=false;
producto.Enabled:=false;
checkbox1.checked:=false;
checkbox2.checked:=false;
end;
end;



procedure TFrmFiltroArtxBod.FormActivate(Sender: TObject);
var
i:integer;
begin
d:=4;
FrmRptArtxbod.Table1.open;
end;

procedure TFrmFiltroArtxBod.CheckBox4MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=4;
end;

procedure TFrmFiltroArtxBod.CheckBox1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroArtxBod.CheckBox2MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroArtxBod.CheckBox3MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroArtxBod.FormCreate(Sender: TObject);
begin
Application.CreateForm(TFrmRptArtxBod,FrmRptArtxBod);
end;

procedure TFrmFiltroArtxBod.HolaClick(Sender: TObject);
begin
//Application.HelpJump('reporte_bodegas');
  Application.CreateForm(TFrmAyuda,FrmAyuda);
  FrmAyuda.ShowModal;
  FrmAyuda.Destroy;
end;

end.
