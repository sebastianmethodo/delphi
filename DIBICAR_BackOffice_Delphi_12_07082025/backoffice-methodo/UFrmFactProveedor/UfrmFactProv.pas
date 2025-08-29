unit UfrmFactProv;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, DBCtrls, StdCtrls, ComCtrls, Grids,shared, ExtCtrls, Menus;

type

    LlenaArregloPagaFactura = record
        id_proveedor:string;
        Total:string;
    end;


  TFrmFactProv = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    GroupBox3: TGroupBox;
    chk_proveedor: TCheckBox;
    chk_pagado: TCheckBox;
    chk_fechaingreso: TCheckBox;
    hasta: TDateTimePicker;
    desde: TDateTimePicker;
    cbx_pagado: TComboBox;
    cbx_proveedor: TDBLookupComboBox;
    DataSource1: TDataSource;
    Button1: TButton;
    Button2: TButton;
    prov: TQuery;
    Query1: TQuery;
    factura: TStringGrid;
    Button3: TButton;
    neto: TLabel;
    provID_Proveedor: TIntegerField;
    provNombre: TStringField;
    provRut: TIntegerField;
    provDv: TStringField;
    provGiro: TStringField;
    provDireccion: TStringField;
    provComuna: TStringField;
    provCiudad: TStringField;
    provTelefono_Op1: TStringField;
    provTelefono_Op2: TStringField;
    provFecha_ingreso: TStringField;
    provFecha_mod: TDateField;
    DBLookupComboBox2: TDBLookupComboBox;
    Query2: TQuery;
    DataSource2: TDataSource;
    Query2Id_TipoPago: TIntegerField;
    Query2Nombre: TStringField;
    Query2Descripcion: TStringField;
    Query2Valor: TFloatField;
    Query2Prioridad: TIntegerField;
    Query2Factor: TSmallintField;
    Query2Id_Propina: TIntegerField;
    chk_tipopago: TCheckBox;
    cbx_tipopago: TComboBox;
    lImp1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    imp1: TLabel;
    imp2: TLabel;
    ltotal: TLabel;
    chk_coment: TCheckBox;
    txt_coment: TEdit;
    Panel1: TPanel;
    GroupBox2: TGroupBox;
    Button4: TButton;
    b_cancela: TButton;
    Label5: TLabel;
    txt_nomproveedor: TEdit;
    Label6: TLabel;
    cmb_formapago: TComboBox;
    Label7: TLabel;
    cmb_estado: TComboBox;
    Label8: TLabel;
    txt_comentario: TEdit;
    txt_idfactura: TEdit;
    Label9: TLabel;
    txt_numfactura: TEdit;
    Label10: TLabel;
    txt_fechafactura: TEdit;
    Label11: TLabel;
    txt_montofactura: TEdit;
    PopupMenu1: TPopupMenu;
    PagoAdministrativo1: TMenuItem;
    Pagoporcajachica1: TMenuItem;
    GridTmp: TStringGrid;
    Button5: TButton;
    Label2: TLabel;
    Label12: TLabel;
    chk_fechavcmto: TCheckBox;
    Label13: TLabel;
    Label14: TLabel;
    desde_vcmto: TDateTimePicker;
    hasta_vcmto: TDateTimePicker;
    procedure Button1Click(Sender: TObject);
    procedure chk_proveedorClick(Sender: TObject);
    procedure chk_pagadoClick(Sender: TObject);
    procedure chk_fechaingresoClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure llenaStrGrid;
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure chk_tipopagoClick(Sender: TObject);
    procedure chk_comentClick(Sender: TObject);
    procedure txt_comentChange(Sender: TObject);
    procedure facturaDblClick(Sender: TObject);
    procedure b_cancelaClick(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure PagoAdministrativo1Click(Sender: TObject);
    procedure Pagoporcajachica1Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure cmb_formapagoClick(Sender: TObject);
    procedure cbx_proveedorClick(Sender: TObject);
    procedure cbx_pagadoClick(Sender: TObject);
    procedure cbx_tipopagoClick(Sender: TObject);
    procedure chk_fechavcmtoClick(Sender: TObject);
    procedure hastaCloseUp(Sender: TObject);
    procedure hasta_vcmtoCloseUp(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
      PAGA_FACTURA:Array[0..500] of LlenaArregloPagaFactura;
     
  end;

var
  FrmFactProv: TFrmFactProv;
  fprov,ftipopago,festado,ffecha,fcoment,FechaVcmto:string;

implementation

uses UFrmRptComprobanteEgreso;

{$R *.DFM}


procedure TFrmFactProv.Button1Click(Sender: TObject);
begin
 close;
end;

procedure TFrmFactProv.chk_proveedorClick(Sender: TObject);
var
sql:string;
begin
   if chk_proveedor.Checked then
      cbx_proveedor.Enabled:=True
   else
      cbx_proveedor.Enabled:=False;
end;

procedure TFrmFactProv.chk_pagadoClick(Sender: TObject);
var
sql:string;
begin
   if chk_pagado.Checked then
      cbx_pagado.Enabled:=True
   else
      cbx_pagado.Enabled:=False;
end;

procedure TFrmFactProv.chk_fechaingresoClick(Sender: TObject);
var
sql:string;
begin
    if chk_fechaingreso.Checked then begin
        desde.Enabled:=True;
        hasta.Enabled:=True;
    end
    else begin
        desde.Enabled:=False;
        hasta.Enabled:=False;
    end;
end;

procedure TFrmFactProv.FormCreate(Sender: TObject);
var
sql:string;
begin
  fprov:='';
  festado:='';
  ffecha:='';
  fcoment:='';
  desde.date:=date;
  hasta.date:=date;
  desde_vcmto.DateTime:=Date;
  hasta_vcmto.DateTime:=Date;
  FechaVcmto:='';
  chk_coment.Checked:=false;

  llenaStrGrid;
end;

procedure TFrmFactProv.llenaStrGrid;
var
  i:integer;
  total,subtotal,vimp1,vimp2:real;
  sql,s:string;
  total_neto,total_impuesto1,total_impuesto2:real;
begin
      sql:='select * from factura f, proveedor p where f.id_proveedor=p.id_proveedor '+fprov+ffecha+festado+ftipopago+fcoment+FechaVcmto+' order by f.fecha,p.nombre';
      query1.SQL.Clear;
      query1.SQL.Add(sql);
      query1.open;
      factura.RowCount:=2;
      factura.Cells[0,0]:='ID';
      factura.Cells[1,0]:='Nº Fact';
      factura.Cells[2,0]:='Fecha';
      factura.Cells[3,0]:='Proveedor';
      factura.Cells[4,0]:='Monto Bruto';
      factura.Cells[5,0]:='Pagado';
      factura.Cells[6,0]:='Fecha Vencimiento';
      factura.Cells[7,0]:='Periodo';
      factura.Cells[8,0]:='Tipo Pago';
      factura.Cells[9,0]:='Comentario';
      factura.Cells[0,1]:='';
      factura.Cells[1,1]:='';
      factura.Cells[2,1]:='';
      factura.Cells[3,1]:='';
      factura.Cells[4,1]:='';
      factura.Cells[5,1]:='';
      factura.Cells[6,1]:='';
      factura.Cells[7,1]:='';
      factura.Cells[8,1]:='';
      factura.Cells[9,1]:='';
      i:=1;
      total:=0;
      while (not query1.eof) do
      begin
          factura.Cells[0,i]:=query1.fieldbyname('id_factura').AsString;
          factura.Cells[1,i]:=query1.fieldbyname('Nfactura').AsString;
          FormatSettings.shortdateformat:='dd/mm/yyyy';
          factura.Cells[2,i]:=query1.fieldbyname('fecha').AsString;
          factura.Cells[3,i]:=query1.fieldbyname('nombre').AsString;
          subtotal:=round(query1.fieldbyname('total').Asfloat+query1.fieldbyname('imp1').Asfloat+query1.fieldbyname('imp2').Asfloat);
          subtotal:=round(subtotal - query1.fieldbyname('desc_monto').Asfloat + query1.fieldbyname('recargo_monto').Asfloat);
          factura.Cells[4,i]:=format('%12.2f',[subtotal]);
          factura.Cells[5,i]:=query1.fieldbyname('pagado').AsString;
          if (query1.fieldbyname('pagado').AsInteger=1) then
             factura.Cells[5,i]:='SI'
          else
             factura.Cells[5,i]:='NO';
          factura.Cells[6,i]:=query1.fieldbyname('fecha_vencimiento').AsString;
          factura.Cells[8,i]:=query1.fieldbyname('tipopago').AsString;
          factura.Cells[9,i]:=query1.fieldbyname('comentario').AsString;
          factura.Cells[7,i]:='Actual';
          total:=total+round(query1.fieldbyname('total').AsFloat+query1.fieldbyname('imp1').Asfloat+query1.fieldbyname('imp2').Asfloat);
          factura.RowCount:=factura.RowCount+1;
          i:=i+1;
          query1.Next;
      end;
      query1.close;

      sql:='select * from facturahist f, proveedor p where f.id_proveedor=p.id_proveedor '+fprov+ffecha+festado+ftipopago+fcoment+FechaVcmto+' order by fecha,p.nombre';
      query1.SQL.Clear;
      query1.SQL.Add(sql);
      query1.open;
      while (not query1.eof) do
      begin
          factura.Cells[0,i]:=query1.fieldbyname('id_factura').AsString;
          factura.Cells[1,i]:=query1.fieldbyname('Nfactura').AsString;
          FormatSettings.shortdateformat:='dd/mm/yyyy';
          factura.Cells[2,i]:=query1.fieldbyname('fecha').AsString;
          FormatSettings.shortdateformat:='mm/dd/yyyy';
          factura.Cells[3,i]:=query1.fieldbyname('nombre').AsString;
          subtotal:=query1.fieldbyname('total').Asfloat+query1.fieldbyname('imp1').Asfloat+query1.fieldbyname('imp2').Asfloat;
          subtotal:=round(subtotal - query1.fieldbyname('desc_monto').Asfloat + query1.fieldbyname('recargo_monto').Asfloat);
          factura.Cells[4,i]:=format('%12.2f',[subtotal]);
          factura.Cells[5,i]:=query1.fieldbyname('pagado').AsString;
          if (query1.fieldbyname('pagado').AsInteger=1) then
             factura.Cells[5,i]:='SI'
          else
             factura.Cells[5,i]:='NO';
          factura.Cells[6,i]:=query1.fieldbyname('fecha_vencimiento').AsString;
          factura.Cells[8,i]:=query1.fieldbyname('tipopago').AsString;
          factura.Cells[9,i]:=query1.fieldbyname('comentario').AsString;

          factura.Cells[7,i]:='Historico';
          total:=total+query1.fieldbyname('total').AsFloat;
          vImp1:=vimp1+round(query1.fieldbyname('imp1').Asfloat);
          vIMp2:=vimp2+round(query1.fieldbyname('imp2').Asfloat);
          factura.RowCount:=factura.RowCount+1;
          i:=i+1;
          query1.Next;
      end;
      query1.close;

      total_neto:=0;
      total_impuesto1:=0;
      total_impuesto2:=0;


      s:='select sum(total)  -  sum(desc_monto) + sum(recargo_monto) as total_neto, '
        +'sum(imp1) as total_impuesto1, sum(imp2) as total_impuesto2 from factura';
      query1.SQL.Clear;
      query1.SQL.Add(s);
      query1.open;
      if not query1.Eof then begin
        total_neto:=query1.fieldbyname('total_neto').AsFloat;
        total_impuesto1:=query1.fieldbyname('total_impuesto1').AsFloat;
        total_impuesto2:=query1.fieldbyname('total_impuesto2').AsFloat;
      end;
      query1.close;


      s:='select sum(total) - sum(desc_monto) + sum(recargo_monto) as total_netohist, '
        +'sum(imp1) as total_impuesto1hist, sum(imp2) as total_impuesto2hist from facturahist';
      query1.SQL.Clear;
      query1.SQL.Add(s);
      query1.open;
      if not query1.Eof then begin
        total_neto:=query1.fieldbyname('total_netohist').AsFloat + total_neto;
        total_impuesto1:=query1.fieldbyname('total_impuesto1hist').AsFloat + total_impuesto1;
        total_impuesto2:=query1.fieldbyname('total_impuesto2hist').AsFloat + total_impuesto2;
      end;
      query1.close;

      neto.Caption:='$ '+format('%12.0m',[total_neto]);
      Imp1.caption:='$ '+format('%12.0m',[total_impuesto1]);
      Imp2.caption:='$ '+format('%12.0m',[total_impuesto2]);
      lTotal.caption:='$ '+format('%12.0m',[total_neto + total_impuesto1 + total_impuesto2]);

      if (factura.RowCount>2) then
        factura.RowCount:=factura.RowCount-1;

      Factura.ColWidths[0]:=-1;
end;

Function FindProveedor(var id_fact:string):string;
var
   s:string;
begin

end;

procedure TFrmFactProv.Button2Click(Sender: TObject);
var
  sql, coment,id_factura,Numero_Facturas,id_articulo:string;
  i,Fila,j:integer;
  fila_grilla:TStringList;
  Cant_articulo:real;
  s:string;
begin

for i:= 0 to GridTmp.RowCount do begin
    GridTmp.Rows[i].Clear;
end;
GridTmp.RowCount:=2;
Numero_Facturas:='';
For i:=Factura.Selection.Top to Factura.Selection.Bottom do begin
    id_factura:=Factura.Cells[0,i];
    if Trim(Numero_Facturas) = '' then
         Numero_Facturas:=' '+Factura.Cells[1,i]
    else
         Numero_Facturas:=Numero_Facturas+', '+Factura.Cells[1,i];

    if Factura.Cells[7,i] = 'Historico' then
      s:='Select id_proveedor from facturahist where id_factura ='+id_factura
    else
      s:='Select id_proveedor from factura where id_factura ='+id_factura;

    Query1.Close;
    Query1.SQL.Clear;
    Query1.SQL.Add(s);
    Query1.Open;
    fila_grilla := TStringList.Create;
    with fila_grilla do begin
         Add(id_factura);
         Add(Query1.FieldbyName('id_proveedor').asstring);
         Add(Factura.Rows[i].strings[4]);
         Add(Factura.Rows[i].strings[7]);
         Add(Factura.Rows[i].strings[5]);
    end;
    GridTmp.Rows[GridTmp.RowCount-1]:=fila_grilla;
    fila_grilla.free;
    GridTmp.RowCount:=GridTmp.RowCount+1;
end;

//if (MessageDlg('¿Esta seguro de Pagar la Factura Nº'+factura.Cells[1,factura.Selection.Top]+'?',
if (MessageDlg('¿Esta seguro de Pagar la Factura Nº'+Numero_Facturas+'?',
    mtConfirmation, [mbYes, mbNo], 0) = mrNo) then
    exit;

 Query1.Close;
 Query1.SQL.Clear;
 Query1.SQL.Add('Delete from paga_factura'); //Borro tabla temporal, que permite sacar el ticket impreso
 Query1.ExecSQL;

 for i:=1 to GridTmp.rowcount-2 do begin
    s:='Insert into paga_factura (id_factura,id_proveedor,total_a_pagar,estado) '
      +'values ('
      +GridTmp.Rows[i].strings[0]+','
      +GridTmp.Rows[i].strings[1]+','
      +GridTmp.Rows[i].strings[2]+',"'
      +GridTmp.Rows[i].strings[3]+'")';
    Query1.Close;
    Query1.SQL.Clear;
    Query1.SQL.Add(s);

    If trim(GridTmp.Rows[i].strings[4]) = 'NO' then begin
        Query1.ExecSQL; //Inserto en tabla Temporal

        if trim(GridTmp.Rows[i].strings[3]) = 'Historico' then begin
                s:='select F.nfactura, P.rut,P.dv,P.nombre '
                  +'from facturahist F, '
                  +'proveedor P '
                  +'where F.id_factura = '+ GridTmp.Rows[i].strings[0]
                  +' and F.id_proveedor = P.id_proveedor ';
        end
        else begin
                s:='select F.nfactura, P.rut,P.dv,P.nombre '
                  +'from factura F, '
                  +'proveedor P '
                  +'where F.id_factura = '+ GridTmp.Rows[i].strings[0]
                  +' and F.id_proveedor = P.id_proveedor ';
        end;
        Query1.Close;
        Query1.SQL.Clear;
        Query1.SQL.Add(s);
        Query1.Open;

        coment:= InputBox('Ingrese Comentario', 'Fac# '+Query1.FieldbyName('nfactura').asstring
                +' Prov. '+Query1.FieldbyName('nombre').asstring,'');

        if  trim(GridTmp.Rows[i].strings[3]) = 'Historico' then begin    // Facturas historicas
              sql:='update facturahist  set pagado=1,'
                  +'tipopago="A",comentario="'+coment
                  +'" where id_factura='+GridTmp.Rows[i].strings[0];
        end
        else begin     // Facturas OnLine
              sql:='update factura  set pagado=1,'
                  +'tipopago="A",comentario="'+coment
                  +'" where id_factura='+GridTmp.Rows[i].strings[0];
        end;

        Query1.Close;
        Query1.SQL.Clear;
        Query1.SQL.Add(sql);
        Query1.ExecSQL;
        llenaStrGrid;
    end;

    { id_articulo:=GridTmp.Rows[i].strings[0];
     cant_articulo:=StrToFloat(GridTmp.Rows[i].strings[1]);
     if GridTmp.Rows[j].strings[3] <> '-' then begin
        for j:=i+1 to GridTmp.rowcount-2 do begin
           if id_articulo = GridTmp.Rows[j].strings[0] then begin
               cant_articulo:=cant_articulo + StrToFloat(GridTmp.Rows[j].strings[1]);
               GridTmp.Rows[j].strings[3]:='-';
           end;
        end;
        PAGA_FACTURA[Fila].id_proveedor:=id_articulo;
        PAGA_FACTURA[Fila].Total:=FloatToStr(cant_articulo);
        Fila:=Fila+1;
     end;}
 end;

 Button5.Click;


end;

procedure TFrmFactProv.Button3Click(Sender: TObject);
var
  sql, coment,id_factura,Numero_Facturas,id_articulo:string;
  i,Fila,j:integer;
  fila_grilla:TStringList;
  Cant_articulo:real;
  s:string;
begin



for i:= 0 to GridTmp.RowCount do begin
    GridTmp.Rows[i].Clear;
end;
GridTmp.RowCount:=2;
Numero_Facturas:='';
For i:=Factura.Selection.Top to Factura.Selection.Bottom do begin
    id_factura:=Factura.Cells[0,i];
    if Trim(Numero_Facturas) = '' then
         Numero_Facturas:=' '+Factura.Cells[1,i]
    else
         Numero_Facturas:=Numero_Facturas+', '+Factura.Cells[1,i];

    if Factura.Cells[7,i] = 'Historico' then
      s:='Select id_proveedor from facturahist where id_factura ='+id_factura
    else
      s:='Select id_proveedor from factura where id_factura ='+id_factura;

    Query1.Close;
    Query1.SQL.Clear;
    Query1.SQL.Add(s);
    Query1.Open;
    fila_grilla := TStringList.Create;
    with fila_grilla do begin
         Add(id_factura);
         Add(Query1.FieldbyName('id_proveedor').asstring);
         Add(Factura.Rows[i].strings[4]);
         Add(Factura.Rows[i].strings[7]);
         Add(Factura.Rows[i].strings[5]);
    end;
    GridTmp.Rows[GridTmp.RowCount-1]:=fila_grilla;
    fila_grilla.free;
    GridTmp.RowCount:=GridTmp.RowCount+1;
end;

//if (MessageDlg('¿Esta seguro de Pagar la Factura Nº'+factura.Cells[1,factura.Selection.Top]+'?',
if (MessageDlg('¿Esta seguro de Pagar la Factura Nº'+Numero_Facturas+'?',
    mtConfirmation, [mbYes, mbNo], 0) = mrNo) then
    exit;

 Query1.Close;
 Query1.SQL.Clear;
 Query1.SQL.Add('Delete from paga_factura'); //Borro tabla temporal, que permite sacar el ticket impreso
 Query1.ExecSQL;

 for i:=1 to GridTmp.rowcount-2 do begin
    s:='Insert into paga_factura (id_factura,id_proveedor,total_a_pagar,estado) '
      +'values ('
      +GridTmp.Rows[i].strings[0]+','
      +GridTmp.Rows[i].strings[1]+','
      +GridTmp.Rows[i].strings[2]+',"'
      +GridTmp.Rows[i].strings[3]+'")';
    Query1.Close;
    Query1.SQL.Clear;
    Query1.SQL.Add(s);

    If trim(GridTmp.Rows[i].strings[4]) = 'NO' then begin
        Query1.ExecSQL; //Inserto en tabla Temporal

        if trim(GridTmp.Rows[i].strings[3]) = 'Historico' then begin
                s:='select F.nfactura, P.rut,P.dv,P.nombre '
                  +'from facturahist F, '
                  +'proveedor P '
                  +'where F.id_factura = '+ GridTmp.Rows[i].strings[0]
                  +' and F.id_proveedor = P.id_proveedor ';
        end
        else begin
                s:='select F.nfactura, P.rut,P.dv,P.nombre '
                  +'from factura F, '
                  +'proveedor P '
                  +'where F.id_factura = '+ GridTmp.Rows[i].strings[0]
                  +' and F.id_proveedor = P.id_proveedor ';
        end;
        Query1.Close;
        Query1.SQL.Clear;
        Query1.SQL.Add(s);
        Query1.Open;

        coment:= 'Efectivo';

        if  trim(GridTmp.Rows[i].strings[3]) = 'Historico' then begin    // Facturas historicas
              sql:='update facturahist  set pagado=1,'
                  +'tipopago="C",comentario="'+coment
                  +'" where id_factura='+GridTmp.Rows[i].strings[0];
        end
        else begin     // Facturas OnLine
              sql:='update factura  set pagado=1,'
                  +'tipopago="C",comentario="'+coment
                  +'" where id_factura='+GridTmp.Rows[i].strings[0];
        end;

        Query1.Close;
        Query1.SQL.Clear;
        Query1.SQL.Add(sql);
        Query1.ExecSQL;
        llenaStrGrid;
    end;

    { id_articulo:=GridTmp.Rows[i].strings[0];
     cant_articulo:=StrToFloat(GridTmp.Rows[i].strings[1]);
     if GridTmp.Rows[j].strings[3] <> '-' then begin
        for j:=i+1 to GridTmp.rowcount-2 do begin
           if id_articulo = GridTmp.Rows[j].strings[0] then begin
               cant_articulo:=cant_articulo + StrToFloat(GridTmp.Rows[j].strings[1]);
               GridTmp.Rows[j].strings[3]:='-';
           end;
        end;
        PAGA_FACTURA[Fila].id_proveedor:=id_articulo;
        PAGA_FACTURA[Fila].Total:=FloatToStr(cant_articulo);
        Fila:=Fila+1;
     end;}
 end;

 Button5.Click;

end;

procedure TFrmFactProv.chk_tipopagoClick(Sender: TObject);
begin
    if chk_tipopago.Checked then
       cbx_tipopago.Enabled:=True
    else
       cbx_tipopago.Enabled:=False;
end;

procedure TFrmFactProv.chk_comentClick(Sender: TObject);
var
  s:string;
begin
   if chk_coment.Checked then begin
       txt_coment.Enabled:=true;
       txt_coment.SetFocus;
   end
   else begin
       txt_coment.Text:='';
       txt_coment.Enabled:=false;
       fcoment:='';
   end;



end;

procedure TFrmFactProv.txt_comentChange(Sender: TObject);
begin
      fcoment:=' and f.comentario like "%'+txt_coment.Text+'%"';
      llenaStrGrid;
end;

procedure TFrmFactProv.facturaDblClick(Sender: TObject);
begin
     panel1.Visible:=true;
     panel1.BringToFront;
     txt_idfactura.text:=factura.Cells[0,factura.Selection.Top];
     txt_numfactura.text:=factura.Cells[1,factura.Selection.Top];
     txt_fechafactura.text:=factura.Cells[2,factura.Selection.Top];
     txt_nomproveedor.Text:=factura.Cells[3,factura.Selection.Top];
     txt_montofactura.text:=factura.Cells[4,factura.Selection.Top];
     if factura.Cells[8,factura.Selection.Top] = 'A' then
        cmb_formapago.ItemIndex:=0;
     if factura.Cells[8,factura.Selection.Top] = 'C' then
        cmb_formapago.ItemIndex:=1;
     if factura.Cells[8,factura.Selection.Top] = '' then
        cmb_formapago.ItemIndex:=-1;
     if factura.Cells[5,factura.Selection.Top] = 'SI' then
        cmb_estado.ItemIndex:=0
     else
        cmb_estado.ItemIndex:=1;
     txt_comentario.text:=factura.Cells[9,factura.Selection.Top];



     
     

end;

procedure TFrmFactProv.b_cancelaClick(Sender: TObject);
begin
    panel1.visible:=false;
end;

procedure TFrmFactProv.Button4Click(Sender: TObject);
var
   s,f_pago:string;
   pagada:integer;
begin
   //validaciones
   if cmb_formapago.ItemIndex = 0 then
      f_pago:='A';
   if cmb_formapago.ItemIndex = 1 then begin
      f_pago:='C';
      txt_comentario.Text:='Efectivo';
   end;
   if cmb_formapago.ItemIndex < 0 then
      f_pago:='';
   if cmb_estado.ItemIndex = 0 then
      pagada:=1
   else begin
      pagada:=0;
      f_pago:='';
   end;


   if (factura.Cells[7,factura.Selection.Top]='Hist') then begin //facturas historicas
        s:='update facturahist set pagado='+IntToStr(pagada)+', tipopago="'+f_pago+'", comentario="'+txt_comentario.Text+'"'
          +' where id_factura = '+txt_idfactura.text;
        Query1.SQL.Clear;
        Query1.SQL.Add(s);
        Query1.ExecSQL;
   end
   else begin //facturas on-line
        s:='update factura set pagado='+IntToStr(pagada)+', tipopago="'+f_pago+'", comentario="'+txt_comentario.Text+'"'
          +' where id_factura = '+txt_idfactura.text;
        Query1.SQL.Clear;
        Query1.SQL.Add(s);
        Query1.ExecSQL;
   end;

   panel1.visible:=false;
   llenaStrGrid;
end;

procedure TFrmFactProv.PagoAdministrativo1Click(Sender: TObject);
begin
       Button2.Click;
end;

procedure TFrmFactProv.Pagoporcajachica1Click(Sender: TObject);
begin
    Button3.Click;
end;

procedure TFrmFactProv.Button5Click(Sender: TObject);
  var
     s:string;
begin

    Application.CreateForm(TFrmRptComEgreso,FrmRptComEgreso);


    {s:='select * from '
      +'paga_factura PF, '
      +'proveedor P, '
      +'factura F '
      +'facturahist FH '
      +'where (PF.id_factura = F.id_factura or PF.id_factura = FH.id_factura) and '
      +'PF.id_proveedor = P.id_proveedor order by PF.id_proveedor';}

     {s:='select * from paga_factura PF, proveedor P, factura F '
       +'where PF.id_factura = F.id_factura and PF.id_proveedor = P.id_proveedor '
       +'union all '
       +'select * from paga_factura PF, proveedor P, facturahist FH '
       +'where PF.id_factura = FH.id_factura and PF.id_proveedor = P.id_proveedor '
       +'order by PF.id_proveedor ';}

      s:='select PF.id_factura, PF.id_proveedor, PF.total_a_pagar, PF.estado, '
        +'P.nombre, P.rut, P.dv, '
        +'F.nfactura, F.fecha_vencimiento '
        +'from paga_factura PF, proveedor P, factura F where PF.id_factura = F.id_factura and PF.id_proveedor = P.id_proveedor '
        +'UNION ALL '
        +'select PF.id_factura, PF.id_proveedor, PF.total_a_pagar, PF.estado, '
        +'P.nombre, P.rut, P.dv, '
        +'FH.nfactura, FH.fecha_vencimiento '
        +'from paga_factura PF, proveedor P, facturahist FH where PF.id_factura = FH.id_factura and PF.id_proveedor = P.id_proveedor'
        +' order by id_proveedor';

    FrmRptComEgreso.Q1.Close;
    FrmRptComEgreso.Q1.SQL.Clear;
    FrmRptComEgreso.Q1.SQL.Add(s);
    FrmRptComEgreso.Q1.Open;
    FrmRptComEgreso.RPT1.Preview;
    FrmRptComEgreso.Destroy;

    
end;

procedure TFrmFactProv.cmb_formapagoClick(Sender: TObject);
begin
    if cmb_formapago.Text = 'Caja Chica' then
       txt_comentario.Enabled:=False
    else
       txt_comentario.Enabled:=True;
end;

procedure TFrmFactProv.cbx_proveedorClick(Sender: TObject);
begin
    fprov:='';
    if cbx_proveedor.Text <> '' then begin
       fprov:=' and p.id_proveedor='+provID_Proveedor.AsString;
       llenaStrGrid;
    end;
end;

procedure TFrmFactProv.cbx_pagadoClick(Sender: TObject);
begin
    if cbx_pagado.Text = 'Pagado' then
        festado:=' and f.pagado=1'
    else
        festado:=' and (f.pagado IS NULL or f.pagado=0)';

   llenaStrGrid;
end;

procedure TFrmFactProv.cbx_tipopagoClick(Sender: TObject);
begin
  if cbx_tipopago.Text = 'Administrativo' then
      ftipopago:=' and f.tipopago="A" '
  else
      ftipopago:=' and f.tipopago="C" ';

  llenaStrGrid;
end;

procedure TFrmFactProv.chk_fechavcmtoClick(Sender: TObject);
begin
    if chk_fechavcmto.Checked then begin
        desde_vcmto.Enabled:=True;
        hasta_vcmto.Enabled:=True;
    end
    else begin
        desde_vcmto.Enabled:=False;
        hasta_vcmto.Enabled:=False;
    end;


end;

procedure TFrmFactProv.hastaCloseUp(Sender: TObject);
Var
   fecha1,fecha2:string;
   dia1,dia2:TDateTime;
begin
   FormatSettings.DateSeparator := '-';
   FormatSettings.ShortDateFormat:='yyyy-mm-dd';

   Fecha1:=DateToStr(desde.DateTime);
   Fecha2:=DateToStr(hasta.DateTime);
   dia1:=EncodeDate(strtoint(copy(Fecha1,1,4)),
                                    strtoint(copy(Fecha1,6,2)),
                                    strtoint(copy(Fecha1,9,2)));
   dia2:=EncodeDate(strtoint(copy(Fecha2,1,4)),
                                    strtoint(copy(Fecha2,6,2)),
                                    strtoint(copy(Fecha2,9,2)));

   if dia2<dia1 then begin
       Showmessage('La fecha "hasta" no puede ser menor que la fecha "desde"');
       hasta.SetFocus;
       Exit;
   end;

   ffecha:=' and fecha>="'+Fechabd(desde.date)+'" and fecha<="'+Fechabd(hasta.date)+'"';
   FormatSettings.ShortDateFormat:='dd/mm/yyyy';

   llenaStrGrid;
end;

procedure TFrmFactProv.hasta_vcmtoCloseUp(Sender: TObject);
Var
   fecha1,fecha2:string;
   dia1,dia2:TDateTime;
begin
   FormatSettings.DateSeparator := '-';
   FormatSettings.ShortDateFormat:='yyyy-mm-dd';

   Fecha1:=DateToStr(desde.DateTime);
   Fecha2:=DateToStr(hasta.DateTime);
   dia1:=EncodeDate(strtoint(copy(Fecha1,1,4)),
                                    strtoint(copy(Fecha1,6,2)),
                                    strtoint(copy(Fecha1,9,2)));
   dia2:=EncodeDate(strtoint(copy(Fecha2,1,4)),
                                    strtoint(copy(Fecha2,6,2)),
                                    strtoint(copy(Fecha2,9,2)));

   if dia2<dia1 then begin
       Showmessage('La fecha "hasta" no puede ser menor que la fecha "desde"');
       hasta.SetFocus;
       Exit;
   end;

   FechaVcmto:=' and f.fecha_vencimiento>="'+Fechabd(desde_vcmto.date)+'" and f.fecha_vencimiento<="'+Fechabd(hasta_vcmto.date)+'"';
   FormatSettings.ShortDateFormat:='dd/mm/yyyy';

   llenaStrGrid;
end;

end.
