unit UFrmVencimientoProductos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Imaging.jpeg, Vcl.ExtCtrls, shared,
  Vcl.Imaging.pngimage, Vcl.Grids, Data.DB, Vcl.StdCtrls;

type
  TFrmVencimientoProductos = class(TForm)
    Image1: TImage;
    vencidos: TStringGrid;
    Label1: TLabel;
    Button1: TButton;
    Button2: TButton;
    Image2: TImage;
    Button3: TButton;
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure buscafecha;
    procedure Button3Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmVencimientoProductos: TFrmVencimientoProductos;


{$R *.dfm}
var
fechav,s,fechad:string;
fecha,f:Tdatetime;
j:integer;

   implementation
uses Ufrmrptproductosvencidos, DmBD;

procedure TFrmVencimientoProductos.Button1Click(Sender: TObject);
begin
if button1.Caption='Mostrar articulos' then
   begin
     label1.Visible:=False;
     vencidos.Visible:=True;
     button1.Caption:='Cerrar'
     end
   else if button1.Caption='Cerrar' then
   begin
    label1.Visible:=True;
    vencidos.Visible:=False;
    button1.Caption:='Mostrar articulos';
    FrmVencimientoProductos.close;
  end;

end;

procedure TFrmVencimientoProductos.Button2Click(Sender: TObject);
begin
        FrmVencimientoProductos.close;
end;

procedure TFrmVencimientoProductos.Button3Click(Sender: TObject);
begin
      Application.CreateForm(Trptproductosvencidos,rptproductosvencidos);
       s:=' select al.folio_produccion as folio, al.id_articulo as ID_ARTICULO,ar.nombre as NOMBRE, el.descripcion_elab as ESTADO,al.cantidad as cantidad,'
        +'un.nombre as unidad, al.fecha_vencimiento as vencimiento '
        +'from almacenamiento al, articulo ar, estado_elaboracion el, conversion_unid cu, unidad un where '
        +'ar.id_articulo=al.id_articulo and el.id_elaboracion=al.tipo_elaboracion and cu.id_articulo=al.id_articulo and al.fecha_vencimiento>='''+fechav+''''
        +' and fecha_vencimiento<='''+fechad+''' and un.id_unidad=cu.id_unid_inventario '
        +'order by al.folio_produccion asc ';

      ModuloBD.qSS_Query1.Close;
      ModuloBD.qSS_Query1.SQL.Clear;
      ModuloBD.qSS_Query1.SQL.Add(s);
      ModuloBD.qSS_Query1.Open;
      rptproductosvencidos.QuickRep1.Preview;
      rptproductosvencidos.Destroy;
end;

procedure TFrmVencimientoProductos.FormCreate(Sender: TObject);

begin
  fecha:=now;
  FormatSettings.ShortDateFormat:='YYYY-MM-DD';
  fechav:=datetostr(fecha-1);
  fechad:=datetostr(fecha);


  VENCIDOS.Cells[0,0]:='FOLIO';
  VENCIDOS.Cells[1,0]:='CODIGO';
  VENCIDOS.Cells[2,0]:='NOMBRE ARTICULO';
  VENCIDOS.Cells[3,0]:='ESTADO';
  VENCIDOS.Cells[4,0]:='CANTIDAD';
  VENCIDOS.Cells[5,0]:='UNIDAD';
  VENCIDOS.Cells[6,0]:='VENCIMIENTO';
  VENCIDOS.ColWidths[0]:=50;
  VENCIDOS.ColWidths[1]:=55;
  VENCIDOS.ColWidths[2]:=150;
  VENCIDOS.ColWidths[3]:=65;
  VENCIDOS.ColWidths[4]:=78;
  VENCIDOS.ColWidths[5]:=85;
  VENCIDOS.ColWidths[6]:=85;
  buscafecha;
 j:=1;

while not ModuloBD.qSS_Q.Eof do begin
          VENCIDOS.Cells[0,j]:=ModuloBD.qSS_Q.FieldByName('folio').AsString;
          VENCIDOS.Cells[1,j]:=ModuloBD.qSS_Q.FieldByName('id_articulo').AsString;
          VENCIDOS.Cells[2,j]:=ModuloBD.qSS_Q.FieldByName('nombre').AsString;
          VENCIDOS.Cells[3,j]:=ModuloBD.qSS_Q.FieldByName('estado').AsString;
          VENCIDOS.Cells[4,j]:=ModuloBD.qSS_Q.FieldByName('cantidad').AsString;
          vencidos.Cells[5,j]:= ModuloBD.qSS_Q.FieldByName('unidad').AsString;
          VENCIDOS.Cells[6,j]:=ModuloBD.qSS_Q.FieldByName('vencimiento').AsString;
          VENCIDOS.RowCount:=VENCIDOS.RowCount+1;
          ModuloBD.qSS_Q.Next;
          j:=j+1;
 end;
end;
procedure TFrmVencimientoProductos.buscafecha;
begin
  s:=' select al.folio_produccion as folio, al.id_articulo as ID_ARTICULO,ar.nombre as NOMBRE, el.descripcion_elab as ESTADO,al.cantidad as cantidad,'
        +'un.nombre as unidad, al.fecha_vencimiento as vencimiento '
        +'from almacenamiento al, articulo ar, estado_elaboracion el, conversion_unid cu, unidad un where '
        +'ar.id_articulo=al.id_articulo and el.id_elaboracion=al.tipo_elaboracion and cu.id_articulo=al.id_articulo and al.fecha_vencimiento>='''+fechav+''''
        +' and fecha_vencimiento<='''+fechad+''' and un.id_unidad=cu.id_unid_inventario '
        +'order by al.folio_produccion asc ';
       ModuloBD.qSS_Q.Close;
       ModuloBD.qSS_Q.SQL.Clear;
       ModuloBD.qSS_Q.SQL.Add(s);
       ModuloBD.qSS_Q.Open;

   image2.Visible:=True;
   image1.Visible:=False;

  if ModuloBD.qSS_Q.Eof then
       begin
            fechav:=datetostr(fecha-2);
       s:='select al.folio_produccion as folio, al.id_articulo as ID_ARTICULO,ar.nombre as NOMBRE, el.descripcion_elab as ESTADO,al.cantidad as cantidad,'
        +'un.nombre as unidad, al.fecha_vencimiento as vencimiento '
        +'from almacenamiento al, articulo ar, estado_elaboracion el, conversion_unid cu, unidad un where '
        +'ar.id_articulo=al.id_articulo and el.id_elaboracion=al.tipo_elaboracion and cu.id_articulo=al.id_articulo and al.fecha_vencimiento>='''+fechav+''''
        +' and fecha_vencimiento<='''+fechad+''' and un.id_unidad=cu.id_unid_inventario '
        +'order by al.folio_produccion asc ';
               ModuloBD.qSS_Q.Close;
               ModuloBD.qSS_Q.SQL.Clear;
               ModuloBD.qSS_Q.SQL.Add(s);
               ModuloBD.qSS_Q.Open;
               image1.Visible:=True;
               image2.Visible:=False;
   end;
end;
end.
