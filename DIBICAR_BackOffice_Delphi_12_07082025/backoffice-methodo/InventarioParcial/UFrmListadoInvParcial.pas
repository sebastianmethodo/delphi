unit UFrmListadoInvParcial;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DBCtrls, DB;

type
  TFrmListadoInvParcial = class(TForm)
    GroupBox1: TGroupBox;
    rdb_diario: TRadioButton;
    rdb_semanal: TRadioButton;
    rdb_mensual: TRadioButton;
    rdb_todos: TRadioButton;
    Button1: TButton;
    Button2: TButton;
    GroupBox2: TGroupBox;
    Label1: TLabel;
    DataSource1: TDataSource;
    cbx_bodega: TDBLookupComboBox;
    dias: TGroupBox;
    chk_martes: TCheckBox;
    chk_miercoles: TCheckBox;
    chk_jueves: TCheckBox;
    chk_viernes: TCheckBox;
    chk_sabado: TCheckBox;
    chk_domingo: TCheckBox;
    chk_lunes: TCheckBox;
    GroupBox3: TGroupBox;
    GroupBox4: TGroupBox;
    cbx_grupo: TDBLookupComboBox;
    Label2: TLabel;
    DataSource2: TDataSource;
    Button3: TButton;
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure rdb_diarioClick(Sender: TObject);
    procedure rdb_mensualClick(Sender: TObject);
    procedure rdb_todosClick(Sender: TObject);
    procedure rdb_semanalClick(Sender: TObject);
    procedure Button3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmListadoInvParcial: TFrmListadoInvParcial;

implementation

uses UFrmRptListadoArticulos, DmBD;

{$R *.dfm}

procedure TFrmListadoInvParcial.Button2Click(Sender: TObject);
begin
    Close; 
end;

procedure TFrmListadoInvParcial.Button3Click(Sender: TObject);
begin
 cbx_grupo.KeyValue:=-1;
 cbx_bodega.KeyValue:=-1;
 rdb_todos.Checked:=True;
end;

procedure TFrmListadoInvParcial.Button1Click(Sender: TObject);
var
    largo:integer;
    s,Filtro,FiltroNombreDia:string;
    FiltroGrupo,FiltroBodega,diario:string;
begin
    Application.CreateForm(TFrmRptListadoArticulos,FrmRptListadoArticulos);

    Filtro:='';
    FiltroNombreDia:='';
    FiltroBodega:='';
    FiltroGrupo:='';
    if rdb_diario.Checked then
        Filtro:=' and i.tipo_inventario=1 ';

    if rdb_semanal.Checked then begin
               diario:='(';
             if chk_lunes.Checked then
                  diario:=diario+'2,';

             if chk_martes.Checked then
                  diario:=diario+'3,';

            if chk_miercoles.Checked then
                  diario:=diario+'4,';

            if chk_jueves.Checked then
                  diario:=diario+'5,';

            if chk_viernes.Checked then
                  diario:=diario+'6,';

            if chk_sabado.Checked then
                  diario:=diario+'7,';

            if chk_domingo.Checked then
                  diario:=diario+'1,';

           if diario.Length=1 then
            begin
              FiltroNombreDia:='';
            end
           else
            begin
             diario:=Copy (diario, 0, Length(diario)-1);
             FiltroNombreDia:=' and i.lapso in '+diario+') ';
            end;

     //    Filtro:=' and i.tipo_inventario=2 or i.tipo_inventario=1 ';
    end;

    if rdb_mensual.Checked then
        Filtro:=' and i.tipo_inventario=3 ';

    if cbx_bodega.Text <> '' then
        FiltroBodega:=' and s.id_bodega='+IntToStr(cbx_bodega.KeyValue);

    if cbx_grupo.Text <> '' then
        FiltroGrupo:=' and g.id_grupo='+IntToStr(cbx_grupo.KeyValue);



    s:='select i.id_articulo, CASE i.tipo_inventario WHEN 1 THEN ''DIARIO''   WHEN 2 THEN ''SEMANAL'' ELSE ''MENSUAL'' END AS TipoInv, '
          +'IF ( i.tipo_inventario=2,CASE i.lapso WHEN 1 THEN ''DOMINGO'' WHEN 2 THEN ''LUNES'' WHEN 3 THEN ''MARTES'' '
          +'WHEN 4 THEN ''MIERCOLES'' WHEN 5 THEN ''JUEVES'' WHEN 6 THEN ''VIERNES'' WHEN 7 THEN ''SABADO'' END,'''') AS Semana, '
          +'CAST(IF (i.tipo_inventario=3,i.lapso,'''') as CHAR) AS NumDia, a.nombre, u.nombre as ''NomUnidad'', g.nombre as ''NombreGrupo'', '
          +'b.nombre as ''NombreBodega'' '
          +'from articulo_inventario i, articulo a, unidad u, conversion_unid c, grupo_articulos g, stock_bodega s, bodega b '
          +'where i.id_articulo=a.id_articulo and i.id_articulo=c.id_articulo and c.id_unid_inventario=u.id_unidad and g.id_grupo=a.id_grupo '
          +'and i.id_articulo=s.id_articulo and s.id_bodega=b.id_bodega and b.id_bodega <> 0 and b.merma <> 1 and b.externa = 0 '
          +Filtro
          +FiltroNombreDia
          +FiltroBodega
          +FiltroGrupo
          +' ORDER BY b.nombre,g.nombre, a.nombre, i.lapso asc';

    ModuloBD.qSS_qArt.Close;
    ModuloBD.qSS_qArt.SQL.Clear;
    ModuloBD.qSS_qArt.SQL.Add(s);
    ModuloBD.qSS_qArt.Open;

    if ModuloBD.qSS_qArt.Eof then
        ShowMessage('No existen datos para listar')
    else
        FrmRptListadoArticulos.ListadoClientes.Preview;


        chk_lunes.Checked:=False;
        chk_martes.Checked:=False;
        chk_miercoles.Checked:=False;
        chk_jueves.Checked:=False;
        chk_viernes.Checked:=False;
        chk_sabado.Checked:=False;
        chk_domingo.Checked:=False;

end;


procedure TFrmListadoInvParcial.rdb_diarioClick(Sender: TObject);
begin
  if rdb_diario.Checked then
    //cbx_nombredia.Visible:=False;
    dias.Visible:=False;
end;

procedure TFrmListadoInvParcial.rdb_mensualClick(Sender: TObject);
begin
  if rdb_mensual.Checked then
//    cbx_nombredia.Visible:=False;
    dias.Visible:=False;
end;

procedure TFrmListadoInvParcial.rdb_semanalClick(Sender: TObject);
begin
 dias.Visible:=True;
end;

procedure TFrmListadoInvParcial.rdb_todosClick(Sender: TObject);
begin
  if rdb_todos.Checked then
//    cbx_nombredia.Visible:=False;
    dias.Visible:=False;
end;

end.
