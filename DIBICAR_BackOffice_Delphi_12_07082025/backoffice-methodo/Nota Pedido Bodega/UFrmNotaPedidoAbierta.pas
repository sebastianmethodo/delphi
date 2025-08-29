unit UFrmNotaPedidoAbierta;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Data.DB, AdvUtil, Data.Win.ADODB, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmNotaPedidoAbierta = class(TForm)
    Se: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Button1: TcxButton;
    Button2: TcxButton;
    grilla_notaabierta: TAdvStringGrid;
    Q1: TADOQuery;
    Q1PEDIDO: TAutoIncField;
    Q1ORIGEN: TWideStringField;
    Q1DESTINO: TWideStringField;
    Q1descripcion: TWideStringField;
    Q1observacion: TWideStringField;
    Q1INGRESO: TDateField;
    Q1INGRESA: TWideStringField;
    Q1AUTORIZA: TStringField;
    Q1ESTADO: TStringField;
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure grilla_notaabiertaCanEditCell(Sender: TObject; ARow,
      ACol: Integer; var CanEdit: Boolean);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmNotaPedidoAbierta: TFrmNotaPedidoAbierta;

implementation

uses DmBD, Shared, UFrmNotaPedidoBodega;

{$R *.dfm}

procedure TFrmNotaPedidoAbierta.Button1Click(Sender: TObject);
var

   s : string;

   state: boolean;

   i : integer;

begin

   FrmNotaPedidoBodega.Txt_CambiaEstado.Text := '1';

   for i := 1 to grilla_notaabierta.RowCount-1 do

      if grilla_notaabierta.Rows[i].Strings[0] <> '' then

         if grilla_notaabierta.GetCheckBoxState(5, i, state) then

            if state then begin

               s := 'update nota_pedido set nota_abierta=0 where id_pedido='+grilla_notaabierta.Rows[i].Strings[0];

               PQueryADO(Q1, s, 'e', '');

            end;

   Close;

end;

procedure TFrmNotaPedidoAbierta.Button2Click(Sender: TObject);
begin

   FrmNotaPedidoBodega.Txt_CambiaEstado.Text := '0';

   Close;

end;

procedure TFrmNotaPedidoAbierta.FormCreate(Sender: TObject);
begin

   grilla_notaabierta.RowHeights[0] := 40;

end;

procedure TFrmNotaPedidoAbierta.grilla_notaabiertaCanEditCell(Sender: TObject;
  ARow, ACol: Integer; var CanEdit: Boolean);
begin

   CanEdit := ACol = 5;

end;

end.
