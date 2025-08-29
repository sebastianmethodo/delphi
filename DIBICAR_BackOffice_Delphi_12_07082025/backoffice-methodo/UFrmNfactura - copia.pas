unit UFrmNfactura;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, StdCtrls, DBTables, Grids, DBGrids, ExtCtrls, ComCtrls,shared,math,
  DBCtrls, Buttons;

type
  TFrmNfactura = class(TForm)
    DBOrden: TDBGrid;
    DOrden: TDataSource;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Factura: TEdit;
    Marca: TEdit;
    BCancelar: TButton;
    Etotal: TEdit;
    NuevaFactura: TButton;
    STInformacion: TStatusBar;
    Label3: TLabel;
    Button1: TButton;
    Label4: TLabel;
    lbl_Total: TLabel;
    DSProv: TDataSource;
    rb_nguia: TRadioButton;
    rb_prov: TRadioButton;
    rb_fecha: TRadioButton;
    rb_orden: TRadioButton;
    DataSource1: TDataSource;
    Label1: TLabel;
    cbx_Prov: TDBLookupComboBox;
    Label5: TLabel;
    Label6: TLabel;
    Fecha_Factura: TDateTimePicker;
    Fecha_Vcmto: TDateTimePicker;
    chk_Prov: TCheckBox;
    Label21: TLabel;
    cbx_clasificacion: TDBLookupComboBox;
    Buscar: TLabel;
    EBus: TEdit;
    GroupBox2: TGroupBox;
    procedure FormActivate(Sender: TObject);
    procedure BCancelarClick(Sender: TObject);
    
    procedure EBusExit(Sender: TObject);
    procedure GuiaClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FacturaExit(Sender: TObject);
    procedure NuevaFacturaClick(Sender: TObject);
    procedure DBOrdenCellClick(Column: TColumn);
    procedure FormCreate(Sender: TObject);
    procedure chk_ProvClick(Sender: TObject);
    procedure cbx_ProvCloseUp(Sender: TObject);
    procedure rb_nguiaClick(Sender: TObject);
    procedure rb_provClick(Sender: TObject);
    procedure rb_fechaClick(Sender: TObject);
    procedure rb_ordenClick(Sender: TObject);
    procedure cbx_ProvKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure EBusChange(Sender: TObject);
  private
    { Private declarations }
    procedure ActualizarGrilla();
  public
    { Public declarations }
  end;

var
  FrmNfactura: TFrmNfactura;

implementation

uses UFrmMFactura, MAIN, DmBD,UFrmAyuda;

{$R *.DFM}

procedure TFrmNfactura.FormActivate(Sender: TObject);
begin
    Marca.Text:='1';
    Factura.Enabled:=true;
    //qorden.close;
    //qorden.open;
    ActualizarGrilla();

    Etotal.Text:='0';

end;

procedure TFrmNfactura.BCancelarClick(Sender: TObject);
var
s,coma:string;
begin
     modalresult:=1;
     coma:=char(39);
     QOrden.sql.Clear;
     Qorden.sql.Add('select g.nguia,p.nombre,p.rut,g.fecha,o.id_orden, '
                   +'sum(dg.precio2 * dg.cantidad2 - dg.desc_monto + dg.recargo_monto) + '
                   +'sum((dg.precio2 * dg.cantidad2 - dg.desc_monto + dg.recargo_monto)  * (a.impuesto1 / 100)) + '
                   +'sum((dg.precio2 * dg.cantidad2 - dg.desc_monto) * (a.impuesto2 / 100)) as suma, '
                   +'g.id_guia,o.norden,o.estado,p.id_proveedor '
                   +'from detalle_guia dg, '
                   +'guia g, '
                   +'articulo a, '
                   +'proveedor p, orden o  '
                   +'where (g.id_factura = -1 or  g.id_factura is null) '
                   +'and dg.id_articulo = a.id_articulo '
                   +'and g.id_orden=o.id_orden '
                   +'and g.estado <> "R" '
                   +'and g.id_proveedor = p.id_proveedor '
                   +'and g.id_guia = dg.id_guia '
                   +'group by g.id_guia '
                   +'order by g.nguia');
     qorden.open;
     frmMFactura.QOrden.close;
     frmMFactura.QOrden.open;
     factura.Clear;
     QOrden.close;
     Qsel.close;
     NFactura.close;
     Calcula.close;
     Modguia.close;
end;

procedure TFrmNfactura.EBusExit(Sender: TObject);
var
coma:string;
i,Code:Integer;
begin
    If trim(ebus.text)='' then begin
      Ebus.Text:='';
      qorden.Filter:='';
      Exit;
    end;  

    coma:=char(39);
     Val(Ebus.Text,i,Code);
     if Code = 0 then
      begin
         if (i < 0) and (Ebus.Text<>'') then
           begin
             ShowMessage('Ingrese Números Mayores que Cero');
             Ebus.Text:='';
             qorden.Filter:='';
             Exit;
           end
         else
          if (i>=0) and (Ebus.Text<>'') then
           begin
             qorden.Filter:= 'NGuia =' + coma + ebus.Text + coma;
             if qorden.RecordCount <= 0 then
              begin
                ShowMessage('No existe esa Guía');
                Ebus.Text:='';
                qorden.Filter:='';
                Exit;
              end;
           end;
      end
     else
      if (Code<>0) and (Ebus.Text<>'') then
       begin
         ShowMessage('Ingrese Sólo Números');
         Ebus.Clear;
         Ebus.SetFocus;
         //Exit;
       end;
end;

procedure TFrmNfactura.GuiaClick(Sender: TObject);
begin
   //FormSinGuia.showmodal;
end;

procedure TFrmNfactura.Button1Click(Sender: TObject);
begin
//Application.HelpJump('factura');
  Application.CreateForm(TFrmAyuda,FrmAyuda);
  FrmAyuda.ShowModal;
  FrmAyuda.Destroy;
end;

procedure TFrmNfactura.FacturaExit(Sender: TObject);
var
 i,code:Integer;
begin
    val(Factura.Text,i,Code);
    if code <> 0 then
     begin
       ShowMessage('Ingrese sólo Números');
       Factura.Text:='';
       Factura.SetFocus;
     end;
end;

procedure TFrmNfactura.NuevaFacturaClick(Sender: TObject);
var
  squery,coma,idprov,nombreprov,id_operador,s:string;
  i,j,id_factura,idf1,idf2,code:integer;
  total,imp1,imp2,aux_cant,aux_prec,aux_imp1,aux_imp2:real;
  SubTotal, imp1x, imp2x,descuento,recargo,fleteu,fletet:Real;
  descuento_monto,recargo_monto,id_clasificacion,Id_FacturaTxt:string;
  sqlOK,Distinto:boolean;
  id_turno,Max:integer;
  IdProveedor:array[0..100] of string;
begin

     sqlOK:=true;

     PQueryADO(ModuloBD.qSS_Q1,'begin','e','transac factura');        //---------alejandra     commit

     if  Dborden.SelectedRows.Count<1 then begin
       showmessage('DEBE SELECCIONAR GUIAS PARA ASOCIAR A LA FACTURA');
       EXIT;
     end;

     for i:=0 to DBorden.SelectedRows.Count-1 do begin
            ModuloBD.qSS_QOrden.GotoBookmark(pointer(DBOrden.SelectedRows.Items[i]));
            IdProveedor[i]:=DBOrden.Fields[5].AsString;
     end;

     Max:=i;
     Distinto:=False;
     for i:=0 to Max do
       For j:=i+1 to Max do
          if (IdProveedor[i] <> IdProveedor[j]) and (IdProveedor[j] <> '') then
              Distinto:=True;

     if Distinto then begin
         ShowMessage('Imposible asociar la factura, ya que existen distintos Proveedores');
         Exit;
     end;

     if cbx_clasificacion.Text = '' then begin
         ShowMessage('Debe seleccionar la Clasificación de la Compra');
         cbx_clasificacion.SetFocus;
         Exit;
     end;

     if cbx_clasificacion.Text <> '' then
          id_clasificacion:=IntToStr(cbx_clasificacion.keyValue)
     else
          id_clasificacion:='0';


     coma:=char(39);
     STInformacion.SimpleText:='';
     i:=0;
     while i<1 do
      begin
        Factura.Text:=InputBox('Factura', 'Ingrese Número de Factura :', '');
        val(Factura.Text,i,code);
        if Factura.Text<>'' then
         begin
            if code<>0 then
             begin
               Showmessage('Ingrese Sólo Números');
               i:=0;
             end
            else
              if i<1 then
                Showmessage('Ingrese Números Mayores que Cero');
         end//if Factura.Text
        else
          begin
            i:=1;
            Exit;
          end;
      end;
     if Factura.Text='' then Exit;

     ModuloBD.qSS_Qsel.sql.Clear;
     ModuloBD.qSS_Qsel.sql.Add('Select * from factura  where nfactura ='
     + coma + factura.text + coma + ' and id_proveedor ='
     + QOrdenid_proveedor.AsString);
     ModuloBD.qSS_Qsel.open;

     if ModuloBD.qSS_Qsel.RecordCount > 0 then
     begin
       Showmessage('Numero de factura no valido');
       exit;
     end;

     //Grabo encabezado de la factura
    formatsettings.ShortDateFormat:='MM/DD/YYYY';

      if FnExistenFacturas > 0 then begin
             NuevoId:=False;
             s:='insert into factura (Nfactura,id_proveedor,fecha,fecha_sistema,'
                 +'fecha_vencimiento,id_clasificacioncompra,observacion)'
                 + 'values('
                 + coma + Factura.Text + coma + ','
                 + QOrdenId_proveedor.AsString + ','
                 + coma + fechabd(Fecha_Factura.date) + coma +','
                 + coma + fechabd(date) + coma +','
                 +''''+FechaBD(Fecha_Vcmto.Date)+''','
                 +id_clasificacion+',"CON GUIA")';
      end
      else begin
             NuevoId:=True;
             s:='insert into factura (id_factura,Nfactura,id_proveedor,fecha,fecha_sistema,'
                 +'fecha_vencimiento,id_clasificacioncompra,observacion)'
                 + 'values('
                 +IntToStr(FnIdFactura)+','
                 + coma + Factura.Text + coma + ','
                 + QOrdenId_proveedor.AsString + ','
                 + coma + fechabd(Fecha_Factura.date) + coma +','
                 + coma + fechabd(date) + coma +','
                 +''''+FechaBD(Fecha_Vcmto.Date)+''','
                 +id_clasificacion+',"CON GUIA")';
      end;

     if (sqlOK) then
        sqlOK:=PQueryADO(ModuloBD.qSS_Q1,s,'e','ingreso factura')
     else
       begin
           PQueryADO(ModuloBD.qSS_Q1,'rollback','e','transac factura');
           FrmNfactura.close;
           showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
           exit;
       end;

     //obtengo el Id_Factura de la nueva forma
     if NuevoId then
             ID_FacturaTxt:=IntToStr(FnIdFactura)
     else begin
             s:='select scope_identity() as ultimo';
             PQueryADO(ModuloBD.qSS,s,'o','Obteniendo ultimo ID_FACTURA');
             ID_FacturaTxt:=ModuloBD.qSS.fieldbyname('ultimo').asstring;
     end;

     marca.Text:='2';
     Factura.Enabled:=false;
     Total:=0;
     Imp1:=0;
     Imp2:=0;

     for i:=0 to dborden.SelectedRows.Count-1 do begin
       ModuloBD.qSS_QOrden.gotobookmark(pointer(dborden.SelectedRows.items[i]));

       ModuloBD.qSS_Q1.SQL.clear;
       ModuloBD.qSS_Q1.SQL.Add('SELECT g.id_articulo,g.cantidad2,g.precio2,'
                 +'g.desc_monto,g.recargo_monto,g.fleteunit, '
                 +'a.impuesto1,a.impuesto2 FROM detalle_guia g, articulo a '
                 +'WHERE id_guia='+QOrdenId_Guia.AsString+' and a.id_articulo=g.id_articulo');
       ModuloBD.qSS_Q1.open;

       Imp1:=0;
       Imp2:=0;
       Total:=0;
       SubTotal:=0;
       imp1x:=0;
       imp2x:=0;

       While not  ModuloBD.qSS_Q1.Eof do begin

         aux_cant:=ModuloBD.qSS_Q1.fieldbyname('cantidad2').asfloat;
         aux_prec:=ModuloBD.qSS_Q1.fieldbyname('precio2').asfloat;
         aux_imp1:=ModuloBD.qSS_Q1.fieldbyname('impuesto1').asfloat;
         aux_imp2:=ModuloBD.qSS_Q1.fieldbyname('impuesto2').asfloat;
         fleteu:=ModuloBD.qSS_Q1.fieldbyname('fleteunit').asfloat;
         descuento_monto:=ModuloBD.qSS_Q1.fieldbyname('desc_monto').asstring;
         recargo_monto:=ModuloBD.qSS_Q1.fieldbyname('recargo_monto').asstring;

         //---------------- calculando totales ---------
         SubTotal:=(aux_cant*aux_prec)-StrToFloat(descuento_monto)+StrToFloat(recargo_monto)+(fleteu*aux_cant);
         imp1x:=SubTotal * (ModuloBD.qSS_Q1.fieldbyname('impuesto1').asFloat/100);
         imp2x:=((aux_cant*aux_prec)-StrToFloat(descuento_monto)) * (ModuloBD.qSS_Q1.fieldbyname('impuesto2').asFloat/100);
         Total:=Total + SubTotal + imp1x + imp2x;
         fletet:=fletet+(ModuloBD.qSS_Q1.fieldbyname('fleteunit').asfloat*aux_cant);
         imp1:=imp1 + imp1x;
         imp2:=imp2 + imp2x;
         //----------------------------------------------
         s:='INSERT INTO detalle_factura (id_factura,id_articulo,cantidad,precio,imp1,imp2,desc_monto,fleteunit,recargo_monto) VALUES ("'
                    +Id_FActuraTxt+'","'
                    +ModuloBD.qSS_Q1.fieldbyname('id_articulo').asstring+'","'
                    +FloatToStr(aux_cant)+'","'
                    +FloatToStr(aux_prec)+'","'
                    +FloatToStr(imp1x)+'","'
                    +FloatToStr(imp2x)+'",'
                    +descuento_monto+','
                    +FloatToStr(fleteu)+','
                    +recargo_monto+')';
         if (sqlOK) then
                sqlOK:=PQueryADO(ModuloBD.qSS_Q2,s,'e','detalle factura')
         else
         begin
           PQueryADO(ModuloBD.qSS_Q2,'rollback','e','detalle factura');
           FrmNfactura.Close;
           showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
           exit;
         end;


         ModuloBD.qSS_Q1.Next;
       end;

       ModuloBD.qSS_Qsel.sql.Clear;
       ModuloBD.qSS_Qsel.sql.Add('Update guia set id_factura =' + Id_FActuraTxt +', estado2=3, estado=''A'' '
          + ' where id_guia = ' + QOrdenId_guia.AsString);
       ModuloBD.qSS_Qsel.ExecSQL;

       Etotal.Text:=Floattostr(total);
       STInformacion.SimpleText:='Completada la asociación';
       idprov:=qordenid_proveedor.AsString;
       nombreprov:=QOrdenNombre.AsString;
     end;

       ModuloBD.qSS_QLee1.sql.Clear;
       ModuloBD.qSS_QLee1.sql.Add('select * from operador where login =' + #39 + mainform.login + #39);
       ModuloBD.qSS_QLee1.open;
       id_operador:=ModuloBD.qSS_QLee1.fieldbyname('id_operador').asstring;
       formatsettings.ShortDateFormat:='MM/DD/YYYY';
       id_turno:=FnSelectTurno;
                 if GetIP(Host, IP, Err) then
                    IP:=IP
                 ELSE
                    IP:='';
       ModuloBD.qSS_QLee1.sql.Clear;
       ModuloBD.qSS_QLee1.sql.Add('insert into operador_transaccion'
       + '(id_operador,login,id_tipo_registro,N_registro,fecha,observacion,hora,turno,NUMERO_IP)'
       + ' values('
       + id_operador + ','
       + #39 + MainForm.login + #39 + ','
       + IntToStr(1) + ','
       + Factura.Text + ','
       + #39 + FechaBD(date) + #39 + ','
       + #39 + ' Ingreso la Factura N° ' + Factura.Text
       + ' del proveedor ' + nombreprov + #39
       + ',' + #39 + TimeToStr(time) + #39 + ','+IntToStr(id_turno)+','
       +''''+IP+''')'
       );
       ModuloBD.qSS_QLee1.ExecSQL;


     s:='SELECT sum(cantidad*precio) as lasuma from detalle_factura where id_factura='''+Id_FActuraTxt+'''';
     PQueryADO(ModuloBD.qSS1,s,'o','asociando guia a factura');
     total:=ModuloBD.qSS1.fieldbyname('lasuma').asfloat;

     s:='SELECT sum(imp1) as lasuma from detalle_factura where id_factura='''+Id_FActuraTxt+'''';
     PQueryADO(ModuloBD.qSS1,s,'o','asociando guia a factura');
     imp1:=ModuloBD.qSS1.fieldbyname('lasuma').asfloat;

     s:='SELECT sum(imp2) as lasuma from detalle_factura where id_factura='''+Id_FActuraTxt+'''';
     PQueryADO(ModuloBD.qSS1,s,'o','asociando guia a factura');
     imp2:=ModuloBD.qSS1.fieldbyname('lasuma').asfloat;

     s:='SELECT sum(desc_monto) as lasuma from detalle_factura where id_factura='''+Id_FActuraTxt+'''';
     PQueryADO(ModuloBD.qSS1,s,'o','asociando guia a factura');
     descuento:=ModuloBD.qSS1.fieldbyname('lasuma').asfloat;

     s:='SELECT sum(recargo_monto) as lasuma from detalle_factura where id_factura='''+Id_FActuraTxt+'''';
     PQueryADO(ModuloBD.qSS1,s,'o','asociando guia a factura');
     recargo:=ModuloBD.qSS1.fieldbyname('lasuma').asfloat;

     //Aqui Actualizar la factura 06/01/2009 by Alex.
     s:='update factura set '
         +'total = '+FloatToStr(Total - descuento + recargo)+','
         +'imp1 = '+FloatToStr(Imp1)+','
         +'imp2 = '+FloatToStr(Imp2)+','
         +'desc_monto = '+FloatToStr(descuento)+','
         +'recargo_monto = '+FloatToStr(recargo)+','
         +'totalflete = '+FloatToStr(fletet)+','
         +'id_proveedor = '+idprov
         +' Where id_factura = '+Id_FacturaTxt;

     sqlOK:=PQueryADO(ModuloBD.qSS_Q1,s,'e','transac guia');

     if (sqlOK) then  //------------- alejandra    commit
        sqlOK:=PQueryADO(ModuloBD.qSS_Q1,'commit','e','transac guia')
     else
     begin
        PQueryADO(ModuloBD.qSS_Q1,'rollback','e','transac guia');
        FrmNfactura.Close;
        showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
        exit;
     end;
     showMessage('La guía fue asociada correctamente.');
     ModuloBD.qSS_QOrden.close;
     ModuloBD.qSS_QOrden.open;
     EBus.Text:='';

end;

procedure TFrmNfactura.DBOrdenCellClick(Column: TColumn);
var i:integer;
   sum:real;
   nombre,ult_nombre:String;
   vuelta:boolean;
begin
nombre:=DBOrden.DataSource.DataSet.FieldByName('nombre').AsString;
if DBOrden.SelectedRows.Count>0 then
   with DBOrden.DataSource.DataSet do
     for i:=0 to DBOrden.SelectedRows.Count-1 do
      begin
        GotoBookmark(pointer(DBOrden.SelectedRows.Items[i]));
        ult_nombre:=Fields[1].AsString;
        sum:=sum+1;

        if nombre<>ult_nombre then
         begin
           Application.Title:='Advertencia';
           ShowMessage('Debe seleccionar guias del mismo proveedor');
           exit;
         end;

      end;

  lbl_total.caption:=Format('%12.0f',[sum]);

end;

procedure TFrmNfactura.FormCreate(Sender: TObject);
begin
  Fecha_factura.date:=date;
  Fecha_Vcmto.Date:=Date;
end;

procedure TFrmNfactura.chk_ProvClick(Sender: TObject);
begin
      if chk_prov.Checked then
        ActualizarGrilla()
      else begin
           cbx_prov.KeyValue:=-1;
           ActualizarGrilla();
      end;

end;

procedure TFrmNfactura.ActualizarGrilla();
var filtro,orden,s:string;
begin
  filtro:='';
  If trim(cbx_Prov.text)<>'' then
    If chk_Prov.checked then
       filtro:=filtro+' and g.id_proveedor="'+IntToStr(cbx_prov.keyvalue)+'"';

  orden:='';
  If rb_prov.checked then orden:=orden+' order by p.nombre,g.fecha desc,g.nguia desc';
  If rb_nguia.checked then orden:=orden+' order by g.nguia desc';
  If rb_fecha.checked then orden:=orden+' order by g.fecha desc,p.nombre';
  If rb_orden.checked then orden:=orden+' order by g.nguia desc';

    s:='select g.nguia,p.nombre,p.rut,g.fecha,'
    +'sum(dg.precio2 * dg.cantidad2 - dg.desc_monto + dg.recargo_monto) + '
    +'sum((dg.precio2 * dg.cantidad2 - dg.desc_monto + dg.recargo_monto)  * (a.impuesto1 / 100)) + '
    +'sum((dg.precio2 * dg.cantidad2 - dg.desc_monto) * (a.impuesto2 / 100)) as suma, '
    +'g.id_guia,p.id_proveedor '
    +'from detalle_guia dg, '
    +'guia g, '
    +'articulo a, '
    +'proveedor p '
    +'where (g.id_factura = -1 or  g.id_factura is null) '
    +'and dg.id_articulo = a.id_articulo '
    +'and g.estado <> "R" '
    +'and g.id_proveedor = p.id_proveedor '
    +'and g.id_guia = dg.id_guia '
    + filtro
    + ' group by g.id_guia'
    + orden;
   ModuloBD.qSS_QOrden.Close;
   ModuloBD.qSS_QOrden.sql.clear;
   ModuloBD.qSS_QOrden.sql.add(s);
   ModuloBD.qSS_QOrden.open;
   QOrdensuma.DisplayFormat := '###,##0.00';
   DBOrden.UpdateControlState;

end;

procedure TFrmNfactura.cbx_ProvCloseUp(Sender: TObject);
begin
  ActualizarGrilla();
end;

procedure TFrmNfactura.rb_nguiaClick(Sender: TObject);
begin
  ActualizarGrilla();
end;

procedure TFrmNfactura.rb_provClick(Sender: TObject);
begin
  ActualizarGrilla();
end;

procedure TFrmNfactura.rb_fechaClick(Sender: TObject);
begin
  ActualizarGrilla();
end;

procedure TFrmNfactura.rb_ordenClick(Sender: TObject);
begin
  ActualizarGrilla();
end;

procedure TFrmNfactura.cbx_ProvKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  ActualizarGrilla();
end;

procedure TFrmNfactura.EBusChange(Sender: TObject);
begin
     ModuloBD.qSS_QOrden.Filtered:=True;
     ModuloBD.qSS_QOrden.Filter:= 'nguia ='+#39+Ebus.text+'*'+#39;;

     if ModuloBD.qSS_QOrden.eof then begin
          ModuloBD.qSS_QOrden.Filtered:=false;
          Ebus.Text:='';
     end;
end;

end.
