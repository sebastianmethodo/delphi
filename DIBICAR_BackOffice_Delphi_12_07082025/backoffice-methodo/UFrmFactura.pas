unit UFrmFactura;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UReceta, StdCtrls, Buttons, Grids, ComCtrls,DecGral;

type
  TFrmFactura = class(TForm)
    eNFactura: TEdit;
    eFecha: TDateTimePicker;
    NFactura: TLabel;
    Fecha: TLabel;
    ecomentario: TEdit;
    Comentarios: TLabel;
    rut_proveedor: TEdit;
    eProveedor: TEdit;
    Button1: TButton;
    Aceptar: TBitBtn;
    Volver: TBitBtn;
    Unidad: TComboBox;
    Rut: TLabel;
    Proveedor: TLabel;
    sgrid: TStringGrid;
    procedure Button1Click(Sender: TObject);
    procedure AceptarClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure UnidadChange(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFactura: TFrmFactura;
 GRow,GCol:Integer;
implementation

uses DmBD, UFrmMrecetas, UFrmMFacturas;

{$R *.DFM}

procedure TFrmFactura.Button1Click(Sender: TObject);
var b:boolean;
begin
    Sgrid.RowCount:=sgrid.RowCount+1;
    sgrid.setfocus;
    sgrid.row:=sgrid.Rowcount-1;
    sgrid.col:=0;


end;

procedure TFrmFactura.AceptarClick(Sender: TObject);
var
  i,id_articulo:integer;
  cant_ant,conversion:real;
Begin

  with ModuloBD.qSS do
  begin
  SQL.clear;
  SQL.Add('select id_factura from factura where id_factura='''+enfactura.text+'''');
  open;
  if  not eof then
    begin
    showmessage('Factura existente');
    enfactura.setfocus;
    end
  else
    begin
    SQL.clear;
    SQL.Add('insert into factura (id_factura,NFactura,Fecha,Rut_proveedor,proveedor,id_compra,comentario) values ('
                    +enfactura.text+','
                    +enfactura.text+','
                    +'"'+DateToStr(efecha.date)+'",'
                    +'"'+rut_proveedor.text+'",'
                    +'"'+eproveedor.text+'",'
                    +enfactura.text+',"'
                    +ecomentario.text+'")');
    execsql;

    SQL.clear;

    for i:=1 to sgrid.RowCount-1 do
    begin
       SQL.clear;
       if (sgrid.Rows[i].strings[1] <> '') then
       begin
          SQL.Add('insert into detalle_factura(Id_factura,id_articulo,unid,cantidad,precio) values ('
                        +enfactura.text+','
                        +sgrid.Rows[i].strings[5]+',"'
                        +sgrid.Rows[i].strings[2]+'",'
                        +sgrid.Rows[i].strings[1]+','
                        +sgrid.Rows[i].strings[3]
                        +')');
         execsql;
         SQL.clear;
         SQL.Add('select cantidad, c.invxcompra from Stock_bodega s, conversion_unid c'
         +' where s.id_articulo=c.id_articulo and s.id_articulo='
         + sgrid.Rows[i].strings[5]);
         open;
         cant_ant:=fieldbyname('cantidad').asfloat;
         conversion:=fieldbyname('invxcompra').asfloat;
         SQL.clear;

         SQL.Add('update Stock_bodega set cantidad='
         +   FloatToStr((strToFloat(sgrid.Rows[i].strings[1])*conversion)+cant_ant)
         +' where id_articulo='
         + sgrid.Rows[i].strings[5]);
         execsql;

       end;//if
    end;//for
    close;
    //FrmRecetas.close;
    FrmFactura.modalresult:=1;
    FrmMFacturas.FormActivate(sender);
    end;
  end;

end;


procedure TFrmFactura.FormCreate(Sender: TObject);
var
 StringList:TStringlist;
begin
 inherited;
 StringList := TStringList.Create;
 with StringList do begin
      Add('Nombre');
      Add('Cantidad');
      Add('Unidad');
      Add('Precio U.');
      Add('Total');
      Add('Articulo');

 end;
 sgrid.Rows[0]:=StringList;
 StringList.free;
 Gcol:=0;
 Grow:=1;
 efecha.date:=Date;
end;

procedure TFrmFactura.UnidadChange(Sender: TObject);
begin
//  inherited;
  sgrid.Rows[Grow].strings[2]:=unidad.text;
  sgrid.setfocus;
  sgrid.col:=3;

end;








procedure TFrmFactura.FormActivate(Sender: TObject);
var sg:TStringList;
begin
 Sg := TStringList.Create;
  with sg do begin
        Add('Código');
        Add('Nombre');
        Add('Cantidad');
        Add('Unidad');
        Add('Total');
  end;
  sgrid.Rows[0]:=sg;
  sg.free;

end;

end.
