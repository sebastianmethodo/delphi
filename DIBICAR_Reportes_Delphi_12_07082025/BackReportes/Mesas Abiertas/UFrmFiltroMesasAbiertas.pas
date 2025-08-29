unit UFrmFiltroMesasAbiertas;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, DB, DBTables, Shared;

type
  TFrmFiltroMesasAbiertas = class(TForm)
    Panel4: TPanel;
    chk_cuenta: TCheckBox;
    Txt_NCuenta: TEdit;
    Button1: TButton;
    Button2: TButton;
    chk_todas: TCheckBox;
    qMesas1: TQuery;
    qMesas2: TQuery;
    Label1: TLabel;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure chk_todasClick(Sender: TObject);
    procedure chk_cuentaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroMesasAbiertas: TFrmFiltroMesasAbiertas;

implementation

uses UFrmRptMesasAbiertas;

{$R *.dfm}

procedure TFrmFiltroMesasAbiertas.Button1Click(Sender: TObject);
var
    s:string;
    FiltroCuenta,Tipo:string;
    Descuento:real;
begin
    Application.CreateForm(TFrmRptMesasAbiertas, FrmRptMesasAbiertas);

    s:='delete from rptmesasXpagar';
    qMesas1.Close;
    qMesas1.SQL.Clear;
    qMesas1.SQL.Add(s);
    qMesas1.ExecSQL;

    FiltroCuenta:='';
    if chk_cuenta.Checked then begin
       if Txt_NCuenta.Text = '' then begin
           ShowMessage('Debe ingresar el número de cuenta');
           Exit;
       end;

       FiltroCuenta:=' and m.id_mesa='+Trim(Txt_NCuenta.Text);
    end;

    s:='select m.id_mesa, m.numero, m.abierta, m.creador, m.invitados, o.nombre, '
        +'p.id_producto, p.cantidad, p.preciounit, pr.descripcion, f.monto as "descuento", '
        +'(p.cantidad * p.preciounit) as total '
        +'from operador o, pedido p, producto pr, '
        +'mesa m LEFT JOIN fpago_mesa f ON m.id_mesa=f.id_mesa '
        +'where m.id_mesa=p.id_mesa and m.creador=o.id_operador '
        +'and p.id_producto=pr.id_producto and m.cerrada is NULL '
        +FiltroCuenta;
    qMesas1.Close;
    qMesas1.SQL.Clear;
    qMesas1.SQL.Add(s);
    qMesas1.Open;

    while not(qMesas1.Eof) do begin
        if qMesas1.FieldByName('descuento').AsString = '' then
            Descuento:=0
        else
            Descuento:=qMesas1.FieldByName('descuento').AsFloat;

        case qMesas1.FieldByName('numero').AsInteger of
           99999: Tipo:='Delivery';
            9999: Tipo:='Venta Directa';
             999: Tipo:='Fast Food';
           else
              Tipo:='Salon';
        end;

        s:='INSERT INTO rptmesasXpagar (id_mesa,nmesa,apertura,id_operador,operador,invitados,'
            +'id_producto,descripcion,cantidad,preciounit,preciototal,descuento,tipo,fecha) '
            +' VALUES ('
            +qMesas1.FieldByName('id_mesa').AsString+','
            +qMesas1.FieldByName('numero').AsString+','
            +'"'+qMesas1.FieldByName('abierta').AsString+'",'
            +qMesas1.FieldByName('creador').AsString+','
            +'"'+qMesas1.FieldByName('nombre').AsString+'",'
            +qMesas1.FieldByName('invitados').AsString+','
            +qMesas1.FieldByName('id_producto').AsString+','
            +'"'+qMesas1.FieldByName('descripcion').AsString+'",'
            +qMesas1.FieldByName('cantidad').AsString+','
            +qMesas1.FieldByName('preciounit').AsString+','
            +qMesas1.FieldByName('total').AsString+','
            +FloatToStr(Descuento)+','
            +'"'+Tipo+'",'
            +'"'+DiaFiscalBD+'")';
        qMesas2.Close;
        qMesas2.SQL.Clear;
        qMesas2.SQL.Add(s);
        qMesas2.ExecSQL;

        qMesas1.Next;
    end;

    FrmRptMesasAbiertas.tmp.Active:=True;
    if FrmRptMesasAbiertas.tmp.Eof then
        ShowMessage('No Existen datos para mostrar')
    else
        FrmRptMesasAbiertas.QuickRep1.Preview;
end;

procedure TFrmFiltroMesasAbiertas.Button2Click(Sender: TObject);
begin
    Close;
end;

procedure TFrmFiltroMesasAbiertas.chk_todasClick(Sender: TObject);
begin
    if chk_todas.Checked then
      chk_cuenta.Checked:=False;
      
end;

procedure TFrmFiltroMesasAbiertas.chk_cuentaClick(Sender: TObject);
begin
    if chk_cuenta.Checked then  begin
       chk_todas.Checked:=False;
       Txt_NCuenta.SetFocus;
    end;
end;

end.
