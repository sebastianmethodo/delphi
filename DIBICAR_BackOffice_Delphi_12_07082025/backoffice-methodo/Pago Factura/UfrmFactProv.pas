unit UfrmFactProv;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, DBCtrls, StdCtrls, ComCtrls, Grids;

type
  TFrmFactProv = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    GroupBox3: TGroupBox;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    CheckBox3: TCheckBox;
    hasta: TDateTimePicker;
    desde: TDateTimePicker;
    ComboBox1: TComboBox;
    DBLookupComboBox1: TDBLookupComboBox;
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
    Label2: TLabel;
    CheckBox4: TCheckBox;
    tipopago: TComboBox;
    lImp1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    imp1: TLabel;
    imp2: TLabel;
    ltotal: TLabel;
    procedure Button1Click(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure CheckBox2Click(Sender: TObject);
    procedure CheckBox3Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure llenaStrGrid;
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure CheckBox4Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFactProv: TFrmFactProv;
  fprov,ftipopago,festado,ffecha:string;

implementation

{$R *.DFM}

procedure TFrmFactProv.Button1Click(Sender: TObject);
begin
 close;
end;

procedure TFrmFactProv.CheckBox1Click(Sender: TObject);
var
sql:string;
begin
   DBLookupComboBox1.Enabled:=CheckBox1.Checked;
   if (CheckBox1.Checked) then
   begin
        fprov:=' and id_proveedor='+provID_Proveedor.AsString;
   end
   else
   fprov:='';
   llenaStrGrid;
end;

procedure TFrmFactProv.CheckBox2Click(Sender: TObject);
var
sql:string;
begin
    ComboBox1.Enabled:=CheckBox2.Checked;
   if (CheckBox2.Checked) then
   begin
        if (ComboBox1.Text='Pagado') then
           festado:=' and f.pagado=true'
        else
           festado:=' and f.pagado=false';
   end
   else
        festado:='';
   llenaStrGrid;
end;

procedure TFrmFactProv.CheckBox3Click(Sender: TObject);
var
sql:string;
begin
        desde.Enabled:=CheckBox3.Checked;
        hasta.Enabled:=CheckBox3.Checked;
   if (CheckBox3.Checked) then
   begin
        ShortDateFormat:='mm/dd/yyyy';
        ffecha:=' and fecha>='''+DateToStr(desde.date)+''' and fecha<='''+DateToStr(hasta.date)+'''';
        ShortDateFormat:='dd/mm/yyyy';
   end
   else
        ffecha:='';
   llenaStrGrid;
end;

procedure TFrmFactProv.FormCreate(Sender: TObject);
var
sql:string;
begin
  fprov:='';
  festado:='';
  ffecha:='';
  llenaStrGrid;
end;

procedure TFrmFactProv.llenaStrGrid;
var
i:integer;
total,subtotal,vimp1,vimp2:real;
sql:string;
begin
      sql:='select * from factura f, proveedor p where f.id_proveedor=p.id_proveedor '+fprov+ffecha+festado+ftipopago+' order by fecha,p.nombre';
      query1.SQL.Clear;
      query1.SQL.Add(sql);
      query1.open;
      factura.RowCount:=2;
      factura.Cells[0,0]:='ID';
      factura.Cells[1,0]:='Nº Fact';
      factura.Cells[2,0]:='Fecha';
      factura.Cells[3,0]:='Proveedor';
      factura.Cells[4,0]:='Monto';
      factura.Cells[5,0]:='Pagado';
      factura.Cells[6,0]:='Estado';
      factura.Cells[7,0]:='Pago';
      factura.Cells[8,0]:='Coment.';
      factura.Cells[0,1]:='';
      factura.Cells[1,1]:='';
      factura.Cells[2,1]:='';
      factura.Cells[3,1]:='';
      factura.Cells[4,1]:='';
      factura.Cells[5,1]:='';
      factura.Cells[6,1]:='';
      factura.Cells[7,1]:='';
      factura.Cells[8,1]:='';
      i:=1;
      total:=0;
      while (not query1.eof) do
      begin
          factura.Cells[0,i]:=query1.fieldbyname('id_factura').AsString;
          factura.Cells[1,i]:=query1.fieldbyname('Nfactura').AsString;
          shortdateformat:='dd/mm/yyyy';
          factura.Cells[2,i]:=query1.fieldbyname('fecha').AsString;
          shortdateformat:='mm/dd/yyyy';
          factura.Cells[3,i]:=query1.fieldbyname('nombre').AsString;
          subtotal:=round(query1.fieldbyname('total').Asfloat+query1.fieldbyname('imp1').Asfloat+query1.fieldbyname('imp2').Asfloat);
          factura.Cells[4,i]:=format('%.0m',[subtotal]);
          factura.Cells[5,i]:=query1.fieldbyname('pagado').AsString;
          if (query1.fieldbyname('pagado').AsBoolean=true) then
                factura.Cells[5,i]:='SI'
          else
                factura.Cells[5,i]:='NO';

          factura.Cells[7,i]:=query1.fieldbyname('tipopago').AsString;;
          factura.Cells[8,i]:=query1.fieldbyname('comentario').AsString;

          factura.Cells[6,i]:='On-line';
          total:=total+round(query1.fieldbyname('total').AsFloat+query1.fieldbyname('imp1').Asfloat+query1.fieldbyname('imp2').Asfloat);
          factura.RowCount:=factura.RowCount+1;
          i:=i+1;
          query1.Next;
      end;
      query1.close;

      sql:='select * from facturahist f, proveedor p where f.id_proveedor=p.id_proveedor '+fprov+ffecha+festado+ftipopago+' order by fecha,p.nombre';
      query1.SQL.Clear;
      query1.SQL.Add(sql);
      query1.open;
      while (not query1.eof) do
      begin
          factura.Cells[0,i]:=query1.fieldbyname('id_factura').AsString;
          factura.Cells[1,i]:=query1.fieldbyname('Nfactura').AsString;
          shortdateformat:='dd/mm/yyyy';
          factura.Cells[2,i]:=query1.fieldbyname('fecha').AsString;
          shortdateformat:='mm/dd/yyyy';
          factura.Cells[3,i]:=query1.fieldbyname('nombre').AsString;
          subtotal:=query1.fieldbyname('total').Asfloat+query1.fieldbyname('imp1').Asfloat+query1.fieldbyname('imp2').Asfloat;
          factura.Cells[4,i]:=format('%.0m',[subtotal]);
          factura.Cells[5,i]:=query1.fieldbyname('pagado').AsString;
          if (query1.fieldbyname('pagado').AsBoolean=true) then
                factura.Cells[5,i]:='SI'
          else
                factura.Cells[5,i]:='NO';

          factura.Cells[7,i]:=query1.fieldbyname('tipopago').AsString;;
          factura.Cells[8,i]:=query1.fieldbyname('comentario').AsString;

          factura.Cells[6,i]:='Hist';
          total:=total+query1.fieldbyname('total').AsFloat;
          vImp1:=vimp1+round(query1.fieldbyname('imp1').Asfloat);
          vIMp2:=vimp2+round(query1.fieldbyname('imp2').Asfloat);
          factura.RowCount:=factura.RowCount+1;
          i:=i+1;
          query1.Next;
      end;
      query1.close;
      neto.Caption:=format('%.0m',[total]);
      Imp1.caption:= format('%.0m',[vimp1]);
      Imp2.caption:= format('%.0m',[vimp2]);
      lTotal.caption:=format('%.0m',[total+vimp1+vimp2]);
      if (factura.RowCount>2) then
        factura.RowCount:=factura.RowCount-1;
end;

procedure TFrmFactProv.Button2Click(Sender: TObject);
var
sql:string;
begin
if (MessageDlg('¿Esta seguro de Pagar la Factura Nº'+factura.Cells[1,factura.Selection.Top]+'?',
    mtConfirmation, [mbYes, mbNo], 0) = mrNo) then
    exit;
/// historicas
if (factura.Cells[6,factura.Selection.Top]='Hist') then
begin
  if (factura.Cells[5,factura.Selection.Top]='') then
    exit;
  if ((factura.Cells[5,factura.Selection.Top]='SI')and (factura.Cells[5,factura.Selection.Top]<>'')) then
     ShowMessage('Esa factura ya está pagada')
  else
    begin
     sql:= InputBox('Ingrese Comentario', '', '');
     sql:='update facturahist set pagado=true,tipopago=''A'',comentario='''+sql+''' where id_factura='+factura.Cells[0,factura.Selection.Top];
     Query1.SQL.Clear;
     Query1.SQL.Add(sql);
     Query1.ExecSQL;
     llenaStrGrid;
    end;
end
else
begin
// online
  if (factura.Cells[5,factura.Selection.Top]='') then
    exit;
  if (factura.Cells[5,factura.Selection.Top]='SI') then
     ShowMessage('Esa factura ya está pagada')
  else
    begin
     sql:= InputBox('Ingrese Comentario', '', '');
     sql:='update factura  set pagado=true,tipopago=''A'',comentario='''+sql+''' where id_factura='+factura.Cells[0,factura.Selection.Top];
     Query1.SQL.Clear;
     Query1.SQL.Add(sql);
     Query1.ExecSQL;
     llenaStrGrid;
    end;
end;
end;

procedure TFrmFactProv.Button3Click(Sender: TObject);
var
sql:string;
begin
if (MessageDlg('¿Esta seguro de Pagar la Factura Nº'+factura.Cells[1,factura.Selection.Top]+'?',
    mtConfirmation, [mbYes, mbNo], 0) = mrNo) then
    exit;
/// historicas
if (factura.Cells[6,factura.Selection.Top]='Hist') then
begin
  if (factura.Cells[5,factura.Selection.Top]='') then
    exit;
  if ((factura.Cells[5,factura.Selection.Top]='SI')and (factura.Cells[5,factura.Selection.Top]<>'')) then
     ShowMessage('Esa factura ya está pagada')
  else
    begin
     sql:= 'Efectivo';
     sql:='update facturahist set pagado=true,tipopago=''C'',comentario='''+sql+''' where id_factura='+factura.Cells[0,factura.Selection.Top];
     Query1.SQL.Clear;
     Query1.SQL.Add(sql);
     Query1.ExecSQL;
     llenaStrGrid;
    end;
end
else
begin
// online

  if (factura.Cells[5,factura.Selection.Top]='') then
    exit;
  if (factura.Cells[5,factura.Selection.Top]='SI') then
     ShowMessage('Esa factura ya está pagada')
  else
    begin
     sql:= 'Efectivo';
     sql:='update factura set pagado=true,tipopago=''C'',comentario='''+sql+''' where id_factura='+factura.Cells[0,factura.Selection.Top];
     Query1.SQL.Clear;
     Query1.SQL.Add(sql);
     Query1.ExecSQL;
     llenaStrGrid;
    end;
end;
end;

procedure TFrmFactProv.CheckBox4Click(Sender: TObject);
begin
   tipopago.Enabled:=CheckBox4.Checked;
   if (CheckBox4.Checked) then
   begin
        if (tipopago.Text='Administrativo') then
           ftipopago:=' and f.tipopago=''A'' '
        else
           ftipopago:=' and f.tipopago=''C'' ';
   end
   else
        Ftipopago:='';
   llenaStrGrid;
end;

end.
