unit UFormCantidad;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Db, shared, Data.Win.ADODB;

type
  TFormCantidad = class(TForm)
    GroupBox1: TGroupBox;
    LProd: TLabel;
    Orden: TLabel;
    Label1: TLabel;
    BAceptar: TButton;
    Cantidad: TEdit;
    BCancelar: TButton;
    LUnidad: TLabel;
    Precio: TLabel;
    Label2: TLabel;
    txt_precio: TEdit;
    qSS_Qarpr: TADOQuery;
    qSS_Qinserta1: TADOQuery;
    QarprId_Tabla: TIntegerField;
    QarprId_Proveedor: TIntegerField;
    QarprID_Articulo: TIntegerField;
    QarprPrecio: TCurrencyField;
    QarprCantidad: TStringField;
    QarprUnidad_compra: TStringField;
    Qinserta1Id_conversion: TIntegerField;
    Qinserta1id_articulo: TIntegerField;
    Qinserta1id_unid_compra: TIntegerField;
    Qinserta1Id_unid_inventario: TIntegerField;
    Qinserta1Id_unid_receta: TIntegerField;
    Qinserta1Precio: TCurrencyField;
    Qinserta1id_unidad: TIntegerField;
    Qinserta1Nombre: TStringField;
    Qinserta1Abrev: TStringField;
    Qinserta1InvXCompra: TFloatField;
    Qinserta1RecetaXInv: TFloatField;
    procedure FormActivate(Sender: TObject);
    procedure BAceptarClick(Sender: TObject);
    procedure BCancelarClick(Sender: TObject);
    procedure CantidadExit(Sender: TObject);
    procedure Graba;
    procedure CantidadKeyPress(Sender: TObject; var Key: Char);
    procedure txt_precioKeyPress(Sender: TObject; var Key: Char);
    procedure txt_precioExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    CantOriginal:real;
  end;

var
  FormCantidad: TFormCantidad;

implementation

uses UFormIngreso, DmBD;

{$R *.DFM}

procedure TFormCantidad.Graba;
Var
Coma,cant:string;
i,j,Code:integer;
total,k,ECantidad,Valor,Compra:real;
begin

   Val(Cantidad.Text,k,Code);
   if (Code <> 0) or (k<0) then begin
      ShowMessage('Ingrese Sólo Números, mayores que cero');
      Cantidad.Text:='0';
      Cantidad.SetFocus;
      exit;
    end;

   Val(txt_precio.Text,k,Code);
   if (Code <> 0) or (k<0) then begin
      ShowMessage('Ingrese Sólo Números, mayores que cero');
      txt_precio.Text:='0';
      txt_precio.SetFocus;
      exit;
    end;

       cant:= cantidad.Text;
       j:=strtoint(FormIngreso.Pos.text);
       coma:=char(39);
       qSS_qarpr.sql.Clear;
       qSS_qarpr.sql.Add('Select * from artprov where id_proveedor ='
       + formingreso.Prov.Text + ' and id_Articulo ='
       + FormIngreso.SgCompra.Rows[j].strings[0]);
       qSS_qarpr.open;

       ModuloBD.qSS_Qinserta.sql.Clear;
       ModuloBD.qSS_Qinserta.sql.Add('Insert into Detalle_orden(id_orden,id_articulo,cantidad,precio)'
       + 'values('
       + formingreso.Orden.Text + ','
       + FormIngreso.SgCompra.Rows[j].strings[0]+  ','
       + coma +  Cantidad.Text + coma + ','
       //+ coma + qarprprecio.AsString + coma + ')');
       + coma + txt_precio.Text + coma + ')');

       ModuloBD.qSS_QInserta.ExecSQL;
       ModuloBD.qSS_Qinserta.sql.Clear;
       ModuloBD.qSS_Qinserta.sql.Add('Insert into Temcom(Id_articulo)'
        + 'Values (' +  FormIngreso.SgCompra.Rows[j].strings[0] + ')' );
       ModuloBD.qSS_QInserta.ExecSQL;

       ModuloBD.qSS_Qinserta.sql.Clear;
       ModuloBD.qSS_Qinserta.sql.Add('update articulo set marca = 1 where Id_articulo ='
        + FormIngreso.SgCompra.Rows[j].strings[0]);
       ModuloBD.qSS_Qinserta.ExecSQL;

        cantidad.Clear;
        Modalresult:=1;
        total:=strtofloat(txt_precio.Text)*strtofloat(Cant);
        formingreso.precio.Text:=floattostr(total);
        total:=0;
        qSS_Qinserta1.close;
        ModuloBD.qSS_Qinserta.close;
        qSS_Qarpr.close;
   end;

procedure TFormCantidad.txt_precioExit(Sender: TObject);
begin
if (txt_precio.Text='') or(txt_precio.Text='0') then
begin
  txt_precio.Text:='1';
  ShowMessage('Ingrese Sólo Números, mayores que cero');
  txt_precio.SetFocus;
 exit;
end;
end;

procedure TFormCantidad.txt_precioKeyPress(Sender: TObject; var Key: Char);
begin
 If not (key in ['0'..'9',chr(8),chr(46),chr(13)]) then
          key:=chr(0);
end;

procedure TFormCantidad.FormActivate(Sender: TObject);
var
j,Code:integer;
i,Can:real;
begin
     j:=strtoint(FormIngreso.Pos.text);
     Lprod.Caption:= 'Artículo '
     + FormIngreso.SgCompra.Rows[j].strings[1];
     qSS_qarpr.sql.Clear;
     qSS_qarpr.sql.Add('Select * from artprov where id_proveedor ='
     + formingreso.Prov.Text + ' and id_Articulo ='
     + FormIngreso.SgCompra.Rows[j].strings[0]);
     qSS_qarpr.open;
     txt_precio.Text:=trim(Format('%12.2f',[qarprprecio.AsFloat]));
     Precio.Caption:= 'Precio Proveedor ' +txt_precio.Text + ' Pesos';

     qSS_Qinserta1.close;
     qSS_Qinserta1.Parameters[0].Value:= strtoint(FormIngreso.SgCompra.Rows[j].strings[0]);
     qSS_Qinserta1.open;
     lunidad.Caption:= Qinserta1nombre.AsString;
     Val(FormIngreso.SgCompra.Rows[j].strings[5],Can,Code);
     if Can > 0 then
        CantOriginal:=Can
     else
       begin
          i:=strtoFloat(FormIngreso.SgCompra.Rows[j].strings[5])* -1;
          Cantidad.Text:=floattostr(i);
          CantOriginal:=StrToFloat(Cantidad.Text);
       end;
     cantidad.SetFocus;
end;

procedure TFormCantidad.BAceptarClick(Sender: TObject);
Var
Coma,cant:string;
i,j,Code:integer;
total,ECantidad,Valor,Compra,tot:real;
Cont,FilaActual,jj,idc:integer;
sg:TStringList;
begin
      idc:=FormIngreso.art_tmp.RowCount;
      Sg := TStringList.Create;
              with sg do
              begin
                   Add(FormIngreso.SgCompra.Rows[FormIngreso.sgcompra.row].strings[0]);
              end;
              FormIngreso.art_tmp.RowCount:=idc+1;

     tot:=StrToFloat(txt_precio.Text);

      if tot<=0 then
        begin
          Showmessage('Ingrese Precio mayor a Cero');
          Exit;
        end;

     j:=strtoint(FormIngreso.Pos.text);
     coma:=char(39);
     cant:= cantidad.Text;
     IF  StrComp(pchar(cantidad.Text),'') <= 0 then
     begin
          Showmessage('Ingrese cantidad');
          Exit;
     end;
     Val(Cantidad.Text,ECantidad,Code);
     if (Code <> 0) or (ECantidad<0) or (ECantidad=0)then
      begin
        ShowMessage('Ingrese Sólo Números, mayores que cero');
        Cantidad.Text:=FloatToStr(CantOriginal);
        Cantidad.SetFocus;
      end
     else
      begin
         Compra:=(StrToFloat(FormIngreso.SgCompra.Rows[j].strings[5])*(-1));
         Valor:=StrToFloat(FormIngreso.SgCompra.Rows[j].strings[6])+(StrToFloat(FormIngreso.SgCompra.Rows[j].strings[5])*(-1));
         if (ECantidad >= Compra)
           and (ECantidad <= Valor) then
            begin
              FormIngreso.art_tmp.Rows[idc]:=sg;
              Graba;
            end
         else
            if (ECantidad < Compra) then
              begin
                if MessageDlg('Cantidad a Comprar se encuentra por debajo del Stock Mínimo'
                 +CHR(VK_RETURN)
                 +' La Cantidad Mínima a Comprar es: '+FloatToStr(CantOriginal)+' '+LUnidad.Caption
                 +CHR(VK_RETURN)
                 +' Desea Comprar de Todas maneras '+Cantidad.Text+' '+LUnidad.Caption+' ?',
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then
                  begin
                     FormIngreso.art_tmp.Rows[idc]:=sg;
                     Graba
                  end
                else
                 begin
                    Cantidad.Text:=FloatToStr(CantOriginal);
                    Cantidad.SetFocus;
                 end;
              end
          else
            if (ECantidad > Valor) then
              begin
                if MessageDlg('Cantidad a Comprar se encuentra por sobre el Stock Máximo'
                 +CHR(VK_RETURN)
                 +' La Cantidad Máxima a Comprar es: '+FloatToStr(Valor)+' '+LUnidad.Caption
                 +CHR(VK_RETURN)
                 +' Desea Comprar de Todas maneras '+Cantidad.Text+' '+LUnidad.Caption+' ?',
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then
                  begin
                     FormIngreso.art_tmp.Rows[idc]:=sg;
                     Graba
                  end
                else
                  begin
                    Cantidad.Text:=FloatToStr(Valor);
                    Cantidad.SetFocus;
                  end;
              end
      end;
      idc:=idc+1;
      sg.Free;
end;

procedure TFormCantidad.BCancelarClick(Sender: TObject);
var
jj:integer;
begin
     formingreso.precio.Text:='0';
     Modalresult:=1;
     qSS_Qinserta1.close;
     ModuloBD.qSS_Qinserta.close;
     qSS_Qarpr.close;

   for jj :=0  to FormIngreso.art_tmp.RowCount-1 do
    begin
      if (FormIngreso.SgCompra.Rows[FormIngreso.sgcompra.row].strings[0]=FormIngreso.art_tmp.Rows[jj].Strings[0])  then
        begin
           FormIngreso.art_tmp.Rows[FormIngreso.sgcompra.row].strings[0]:='';
        end;
    end;
end;

procedure TFormCantidad.CantidadExit(Sender: TObject);
var
Code:Integer;
i:real;
begin

  if (Cantidad.Text='') then
    begin
     ShowMessage('Ingrese Números Mayores que Cero');
     Cantidad.Text:='1';
     Cantidad.SetFocus;
    end;


   if (Cantidad.Text<>'') then
    begin
       Val(Cantidad.Text,i,Code);
       if (Code = 0) and (Cantidad.Text<>'') then
        begin
           if (i < 0) then
             begin
               ShowMessage('Ingrese Números Mayores que Cero');
               Cantidad.Text:='1';
               Cantidad.SetFocus;
             end;
        end
       else
        if (Code <> 0) and (Cantidad.Text<>'') then
         begin
           ShowMessage('Ingrese Sólo Números, y Sin coma');
           Cantidad.Clear;
           Cantidad.SetFocus;
         end;
    end;
end;

procedure TFormCantidad.CantidadKeyPress(Sender: TObject; var Key: Char);
begin
 If not (key in ['0'..'9',chr(8),chr(46),chr(13)]) then
          key:=chr(0);
end;

end.
