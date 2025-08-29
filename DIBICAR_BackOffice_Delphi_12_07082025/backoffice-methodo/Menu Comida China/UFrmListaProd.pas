unit UFrmListaProd;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Grids, DBGrids, DB, ExtCtrls,
  Data.Win.ADODB;

type
  TFrmListaProd = class(TForm)
    GroupBox1: TGroupBox;
    DBGrid1: TDBGrid;
    GroupBox2: TGroupBox;
    Label1: TLabel;
    Txt_Busca: TEdit;
    bt_selecciona: TBitBtn;
    bt_cancelar: TBitBtn;
    DS_ListaProd: TDataSource;
    panel_cant: TPanel;
    Label2: TLabel;
    Txt_Nombre: TEdit;
    Label3: TLabel;
    Txt_Cantidad: TEdit;
    bt_acepta: TButton;
    Txt_IdProducto: TEdit;
    Txt_Precio: TEdit;
    qSS_Q_ListaProd: TADOQuery;
    qSS_Q_ListaProdid_producto: TIntegerField;
    qSS_Q_ListaProddescripcion: TWideStringField;
    qSS_Q_ListaProdprecio1: TBCDField;
    qSS_Q_ListaProdid_familia: TIntegerField;
    qSS_Q_ListaProdnombre_familia: TWideStringField;
    procedure bt_cancelarClick(Sender: TObject);
    procedure Txt_BuscaChange(Sender: TObject);
    procedure bt_seleccionaClick(Sender: TObject);
    procedure Txt_CantidadExit(Sender: TObject);
    procedure Txt_CantidadKeyPress(Sender: TObject; var Key: Char);
    procedure bt_aceptaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmListaProd: TFrmListaProd;

implementation

uses UFrmAdminComidaChina, DmBD;


{$R *.dfm}

procedure TFrmListaProd.bt_cancelarClick(Sender: TObject);
begin
    Close;
end;

procedure TFrmListaProd.Txt_BuscaChange(Sender: TObject);
var
    s:string;
begin
  if Trim(Txt_Busca.Text) <> '' then begin
      s:='select p.id_producto, p.descripcion, p.precio1, p.id_familia, f.descripcion as ''nombre_familia'' '
          +'from producto p, familia f '
          +'where p.id_familia=f.id_familia '
          +'and p.activo=1 and p.descripcion LIKE '''+Txt_Busca.Text+'%''';
      qSS_Q_ListaProd.Close;
      qSS_Q_ListaProd.SQL.Clear;
      qSS_Q_ListaProd.SQL.Add(s);
      qSS_Q_ListaProd.Open;
  end;
end;

procedure TFrmListaProd.bt_seleccionaClick(Sender: TObject);
begin
    if qSS_Q_ListaProd.RecordCount = 0 then begin
        ShowMessage('No se encuentran productos!!!');
        Exit;
    end;

    Txt_Nombre.Text:=qSS_Q_ListaProdDescripcion.AsString;
    Txt_IdProducto.Text:=qSS_Q_ListaProdid_producto.AsString;
    Txt_Precio.Text:=qSS_Q_ListaProdPrecio1.AsString;
    Txt_Cantidad.Text:=Format('%12.0f',[1.00]);
    panel_cant.Visible:=True;
    panel_cant.BringToFront;
    Txt_Cantidad.SetFocus;
    
end;

procedure TFrmListaProd.Txt_CantidadExit(Sender: TObject);
begin
  if Trim(Txt_Cantidad.Text) = '' then
      Txt_Cantidad.Text:='1';

  Txt_Cantidad.Text:=Format('%12.0f',[StrToFloat(Txt_Cantidad.text)])
end;

procedure TFrmListaProd.Txt_CantidadKeyPress(Sender: TObject;
  var Key: Char);
begin
       If not (key in ['0'..'9',chr(8),chr(46)]) then key:=chr(0);
end;

procedure TFrmListaProd.bt_aceptaClick(Sender: TObject);
var
    fila:TStringList;
    i:integer;
    MaxFila:integer;
begin
    MaxFila:=FrmAdminComidaChina.grilla_productos.RowCount - 1;
    fila := TStringList.Create;
    with fila do begin
        Add(Txt_IdProducto.Text);
        Add(Format('%12.0f',[StrToFloat(Txt_Cantidad.text)]));
        Add(Txt_Nombre.Text);
        Add(Txt_Precio.Text);
    end;
    FrmAdminComidaChina.grilla_productos.Rows[MaxFila]:=fila;
    FrmAdminComidaChina.grilla_productos.RowCount:=FrmAdminComidaChina.grilla_productos.RowCount+1;
    fila.Free;
    FrmAdminComidaChina.ActualizaPrecioRef;
    panel_cant.Visible:=False;
    panel_cant.SendToBack;
    Close;
end;

end.
