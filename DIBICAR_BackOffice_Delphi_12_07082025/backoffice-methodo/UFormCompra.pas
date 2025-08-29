unit UFormCompra;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db,  Grids, DBGrids, StdCtrls, Mask,shared, Data.Win.ADODB, cxGraphics,
  dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFormCompra = class(TForm)
    DBcompra: TDBGrid;
    DCompra: TDataSource;

    GBox: TGroupBox;
    ComPro: TLabel;
    Cantidad: TLabel;
    Unidad: TLabel;
    Label3: TLabel;
    EUnidad: TEdit;
    Label5: TLabel;
    Filtro: TEdit;
    ECAnt: TEdit;
    Salir: TEdit;
    BAceptar: TcxButton;
    BCancelar: TcxButton;
    Nuevo: TcxButton;
    MFecha: TEdit;
    Orden: TEdit;
    Button1: TcxButton;
    txt_precio: TEdit;
    Label1: TLabel;
    qSS_QCompra: TADOQuery;
    qSS_Qmin: TADOQuery;
    qSS_Qinserta1: TADOQuery;
    qSS_Qinserta2: TADOQuery;
    qSS_QCompraId_Proveedor: TAutoIncField;
    qSS_QCompraRut: TIntegerField;
    qSS_QCompradv: TWideStringField;
    qSS_QCompraNombre: TWideStringField;
    qSS_QCompragiro: TWideStringField;
    qSS_QCompraPrecio: TFloatField;
    qSS_Qminprecio: TFloatField;
    qSS_QminNombre: TWideStringField;
    qSS_Qinserta1ID_CONVERSION: TIntegerField;
    qSS_Qinserta1ID_ARTICULO: TIntegerField;
    qSS_Qinserta1ID_UNID_COMPRA: TIntegerField;
    qSS_Qinserta1ID_UNID_INVENTARIO: TIntegerField;
    qSS_Qinserta1ID_UNID_RECETA: TIntegerField;
    qSS_Qinserta1INVXCOMPRA: TFloatField;
    qSS_Qinserta1RECETAXINV: TFloatField;
    qSS_Qinserta1precio: TBCDField;
    qSS_Qinserta1SUBIDA_CLOUD: TIntegerField;
    qSS_Qinserta1INVXUTILIZABLE: TFloatField;
    qSS_Qinserta1ID_UNIDAD: TIntegerField;
    qSS_Qinserta1NOMBRE: TWideStringField;
    qSS_Qinserta1ABREV: TWideStringField;
    qSS_Qinserta1SUBIDA_CLOUD_1: TIntegerField;
    qSS_Qinserta1ELIMINADO: TIntegerField;
    procedure FormActivate(Sender: TObject);
    procedure BAceptarClick(Sender: TObject);
    procedure BCancelarClick(Sender: TObject);
    procedure NuevoClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure ECAntExit(Sender: TObject);
    procedure Graba;
    procedure DBcompraCellClick(Column: TColumn);
    procedure ECAntKeyPress(Sender: TObject; var Key: Char);
    procedure txt_precioKeyPress(Sender: TObject; var Key: Char);
    procedure txt_precioExit(Sender: TObject);
  private
    { Private declarations }
  public
        codarticulo:integer;
        precio:real;
        CantOriginal:real;
    { Public declarations }
  end;

var
  FormCompra: TFormCompra;

implementation

uses UFormIngreso,  UFormusuarios, UFrmMProv, DmBD;

{$R *.DFM}

procedure TFormCompra.Graba;
var
    Coma,cant:string;
    j,Code:integer;
    total,k,Cantidad,Valor,Compra:real;
    s:string;
begin
     j:=strtoint(FormIngreso.Pos.text);
     qSS_qmin.close;
     qSS_qmin.Parameters[0].Value:= strtoint(FormIngreso.SgCompra.Rows[j].strings[0]);
     qSS_qmin.open;
     if qSS_qminPrecio.AsInteger < qSS_QCompraPrecio.AsInteger then
     begin
          showmessage('El precio de '+ UPPERCASE(qSS_qminNombre.AsString) + ' es menor');
          Application.CreateForm(TFormusuarios, Formusuarios);
          Formusuarios.showmodal;
          Formusuarios.Destroy;
     end;
     if salir.Text = 's' then
     begin
          salir.Text:='';
          exit;

     end;
     ModuloBD.qSS_Qinserta.sql.Clear;
     ModuloBD.qSS_Qinserta.sql.Add('update orden set id_proveedor = ' + qSS_QCompraID_proveedor.AsString +
     ' where id_orden =' + formingreso.Orden.Text);
     ModuloBD.qSS_QInserta.ExecSQL;

     ModuloBD.qSS_Qinserta.sql.Clear;
     ModuloBD.qSS_Qinserta.sql.Add('Insert into Detalle_orden(id_orden,id_articulo,cantidad,precio)'
     + 'values('
     + formingreso.Orden.Text + ','
     + FormIngreso.SgCompra.Rows[j].strings[0] +  ','
     + coma + n2bd(StrToFloat(ECant.Text)) + coma + ','
     + coma + n2bd(StrToFloat(txt_precio.text)) + coma + ')');
     ModuloBD.qSS_QInserta.ExecSQL;

     ModuloBD.qSS_Qinserta.sql.Clear;
     ModuloBD.qSS_Qinserta.sql.Add('Insert into Temcom(Id_articulo)'
     + 'Values (' +   FormIngreso.SgCompra.Rows[j].strings[0] +')' );
     ModuloBD.qSS_QInserta.ExecSQL;

     ModuloBD.qSS_Qinserta.sql.Clear;
     ModuloBD.qSS_Qinserta.sql.Add('update articulo set marca = 1 where Id_articulo ='
     + FormIngreso.SgCompra.Rows[j].strings[0]);
     ModuloBD.qSS_Qinserta.ExecSQL;

     ModuloBD.qSS_QCompra.sql.Clear;
     ModuloBD.qSS_QCompra.sql.Add(LOWERCASE('Select a.id_articulo,a.nombre,a.precio,'
                                     + ' sum(b.cantidad) Sinicial,sum(b.cantidad)- A.smin Stock,'
                                     + ' a.smax,a.descripcion,a.sfinal,a.periodo,a.marca,a.smin '
                                     + ' from articulo A,Stock_bodega b, artprov p  where a.id_articulo=b.id_articulo '
                                     + ' and  a.id_articulo = P.id_articulo '
                                     + ' and P.id_proveedor = ' +  qSS_QCompraID_proveedor.AsString
                                     + ' and a.id_articulo not in('+FormIngreso.SgCompra.Rows[j].strings[0]+')'
                                     + ' group by a.id_articulo,a.Nombre,A.precio,A.Sinicial,a.smax,'
                                     + ' a.descripcion,a.sfinal,a.periodo,a.marca,a.smin' ));
     s:=ModuloBD.qSS_Qcompra.SQL.Text;
     ModuloBD.qSS_Qcompra.open;
     formingreso.unidad.Text:=eunidad.Text;
     formingreso.Prov.Text:= qSS_QCompraID_proveedor.AsString;
     formingreso.qSS_Qproveedor.close;
     formingreso.qSS_Qproveedor.Parameters[0].Value:=qSS_QCompraID_proveedor.AsInteger;
     formingreso.qSS_Qproveedor.open;
     formingreso.Nombre.Text:=formingreso.qSS_QproveedorNombre.AsString;
     formingreso.Nombre.Enabled:=false;
     cant:=ECant.Text;
     Ecant.Clear;
     EUnidad.Clear;
     total:=strtofloat(txt_precio.Text)*strtofloat(Cant);
     formingreso.precio.Text:=FloatToStr(total);

     total:=0;
     eunidad.Clear;
     eunidad.Enabled:=true;
     Modalresult:=1;
     qSS_QCompra.close;
     ModuloBD.qSS_QInserta.close;
     qSS_QInserta1.close;
     qSS_Qmin.close;
end;

procedure TFormCompra.FormActivate(Sender: TObject);
var
i,j,code:integer;
Can:real;
begin
     qSS_QCompra.close;
     j:=strtoint(FormIngreso.Pos.text);
     qSS_Qcompra.parameters[0].Value:=strtoint(FormIngreso.SgCompra.Rows[FormIngreso.SgCompra.Row].strings[0]);
     qSS_Qcompra.open;
     GBox.Caption:='Proveedores de '+FormIngreso.SgCompra.Rows[FormIngreso.SgCompra.Row].strings[1];
     MFecha.Text:=DateToStr(Date);
     Mfecha.Enabled:=false;
     qSS_Qinserta1.close;
     qSS_Qinserta1.Parameters[0].Value:= strtoint(FormIngreso.SgCompra.Rows[FormIngreso.SgCompra.Row].strings[0]);
     qSS_Qinserta1.open;
     label3.Caption:= 'N° OC' ;
     orden.Text:=formingreso.Orden.Text;
     orden.Enabled:=false;
     Val(FormIngreso.SgCompra.Rows[FormIngreso.SgCompra.Row].strings[5],Can,Code);
     if Can >= 0 then
        CantOriginal:=Can
     else
       begin
          Ecant.Text:=FloatToStr(Can*-1);
          CantOriginal:=(Can*-1);
       end;
     eunidad.Text:=qSS_Qinserta1nombre.AsString;
     Eunidad.Enabled:=false;
     txt_precio.Text:=trim(Format('%12.2f',[qSS_Qinserta1precio.asfloat]));
     ECant.SetFocus;
end;

procedure TFormCompra.BAceptarClick(Sender: TObject);
Var
Coma,cant:string;
j,Code,idc:integer;
total,k,Cantidad,Valor,Compra:real;
sg:TStringList;
begin
      idc:=FormIngreso.art_tmp.RowCount;
      Sg := TStringList.Create;
              with sg do
              begin
                   Add(FormIngreso.SgCompra.Rows[FormIngreso.sgcompra.row].strings[0]);
              end;
              FormIngreso.art_tmp.RowCount:=idc+1;



 if StrToFloat(ECAnt.Text)<=0 then
  begin
   ShowMessage('Ingrese Sólo Números, mayores que cero');
        ECant.Text:=FloatToStr(CantOriginal);
        ECant.SetFocus;
        exit;
  end;

 if StrToFloat(txt_precio.Text)<=0 then
  begin
   ShowMessage('Ingrese Sólo precio, mayores que cero');
         txt_precio.SetFocus;
         exit;
  end;


     coma:=char(39);
     j:=strtoint(FormIngreso.Pos.text);
     uformingreso.FormIngreso.flag.Text:='1';
     If qSS_QCompraID_Proveedor.AsString ='' then
     begin
          Showmessage('No hay proveedores para este articulo');
          Exit;
     end;
     Val(ECant.Text,k,Code);
     if (Code <> 0) or (k<0) then
      begin
        ShowMessage('Ingrese Sólo Números, mayores que cero');
        ECant.Text:=FloatToStr(CantOriginal);
        ECant.SetFocus;
      end
     else
      begin
         cant:=ECant.Text;
         IF  StrComp(pchar(ECant.Text),'') <= 0 then
         begin
              Showmessage('Ingrese cantidad');
              Exit;
         end;
         Val(ECant.Text,Cantidad,Code);
         Compra:=(StrToFloat(FormIngreso.SgCompra.Rows[j].strings[5])*(-1));
         Valor:=StrToFloat(FormIngreso.SgCompra.Rows[j].strings[6])+(StrToFloat(FormIngreso.SgCompra.Rows[j].strings[5])*(-1));
         if (Cantidad >= Compra)
           and (Cantidad <= Valor) then
            begin
                 FormIngreso.art_tmp.Rows[idc]:=sg;
                 Graba;
            end
         else
            if (Cantidad < Compra) then
              begin
                if MessageDlg('Cantidad a Comprar se encuentra por debajo del Stock Mínimo'
                 +CHR(VK_RETURN)
                 +' La Cantidad Mínima a Comprar es: '+FloatToStr(CantOriginal)+' '+EUnidad.Text
                 +CHR(VK_RETURN)
                 +' Desea Comprar de Todas maneras '+ECant.Text+' '+EUnidad.Text+' ?',
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then
                   begin
                       FormIngreso.art_tmp.Rows[idc]:=sg;
                       Graba;
                   end
                else
                  begin
                     ECant.Text:=FloatToStr(CantOriginal);
                     ECant.SetFocus;
                  end;
              end
          else
            if (Cantidad > Valor) then
              begin
                if MessageDlg('Cantidad a Comprar se encuentra por sobre el Stock Máximo'
                 +CHR(VK_RETURN)
                 +' La Cantidad Máxima a Comprar es: '+FloatToStr(Valor)+' '+EUnidad.Text
                 +CHR(VK_RETURN)
                 +' Desea Comprar de Todas maneras '+ECant.Text+' '+EUnidad.Text+' ?',
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then
                  begin
                   FormIngreso.art_tmp.Rows[idc]:=sg;
                   Graba;
                  end
                else
                  begin
                    ECant.Text:=FloatToStr(Valor);
                    ECant.SetFocus;
                  end;
              end
      end;
      idc:=idc+1;
      sg.Free;
end;

procedure TFormCompra.BCancelarClick(Sender: TObject);
begin
     formingreso.precio.Text:='0';
     FormIngreso.SgCompra.RowCount:=FormIngreso.SgCompra.RowCount + 2;
     formingreso.qSS_Qproveedor.close;
     formingreso.qSS_Qproveedor.Parameters[0].Value:=0;
     formingreso.qSS_Qproveedor.open;
     Modalresult:=1;
     qSS_QCompra.close;
     ModuloBD.qSS_QInserta.close;
     qSS_QInserta1.close;
     qSS_Qmin.close;
end;

procedure TFormCompra.NuevoClick(Sender: TObject);
begin
     Formmprov.showmodal;
     qSS_qcompra.close;
     qSS_qcompra.open;
end;

procedure TFormCompra.txt_precioExit(Sender: TObject);
begin
if txt_precio.Text='' then
  begin
   txt_precio.Text:='1';
   ShowMessage('Ingrese Precio Mayor que Cero');
   txt_precio.SetFocus;
   exit;
  end;

end;

procedure TFormCompra.txt_precioKeyPress(Sender: TObject; var Key: Char);
begin
 If not (key in ['0'..'9',chr(8),chr(46),chr(13)]) then
          key:=chr(0);
end;

procedure TFormCompra.Button1Click(Sender: TObject);
begin
Application.HelpJump('orden_de_compra');
end;

procedure TFormCompra.ECAntExit(Sender: TObject);
var
coma:string;
Code:Integer;
i:real;
begin
if ECAnt.Text='' then
   begin
    ECant.Text:='1';
   ShowMessage('Ingrese Números Mayores que Cero');
   ECant.SetFocus;
   exit;
   end;


   coma:=char(39);
   if (ECant.Text<>'') then
    begin
       Val(ECant.Text,i,Code);
       if (Code = 0) and (ECant.Text<>'') then
        begin
           if (i < 0) then
             begin
               ShowMessage('Ingrese Números Mayores que Cero');
               ECant.Text:='';
               ECant.SetFocus;
             end;
        end
       else
        if (Code <> 0) and (ECant.Text<>'') then
         begin
           ShowMessage('Ingrese Sólo Números, y Sin coma');
           ECant.Clear;
           ECant.SetFocus;
         end;
    end;
end;

procedure TFormCompra.ECAntKeyPress(Sender: TObject; var Key: Char);
begin
 If not (key in ['0'..'9',chr(8),chr(46),chr(13)]) then
          key:=chr(0);
end;

procedure TFormCompra.DBcompraCellClick(Column: TColumn);
begin
  txt_precio.text:=trim(Format('%12.2f',[dbcompra.Fields[3].asfloat]));
end;

end.
