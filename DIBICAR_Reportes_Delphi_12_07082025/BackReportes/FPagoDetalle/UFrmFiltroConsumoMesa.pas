unit UFrmFiltroConsumoMesa;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Db, DBTables, DBCtrls, ComCtrls, Grids, DBGrids,Ufrmrptconsumomesa;

type
  TFrmFiltroConsumoMesa = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Label1: TLabel;
    fecha: TDateTimePicker;
    procedure Button2Click(Sender: TObject);
    procedure CheckBox4Click(Sender: TObject);
    procedure CheckBox2Click(Sender: TObject);
    procedure DBLookupComboBox2CloseUp(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure DBLookupComboBox3CloseUp(Sender: TObject);
    procedure fechaChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroConsumoMesa: TFrmFiltroConsumoMesa;

implementation

{$R *.DFM}

procedure TFrmFiltroConsumoMesa.Button2Click(Sender: TObject);
begin
close;
end;

procedure TFrmFiltroConsumoMesa.CheckBox4Click(Sender: TObject);
begin
if CheckBox4.Checked then
   DBLookupComboBox2.Enabled:=true
else
begin
   DBLookupComboBox2.Enabled:=false;
   DBLookupComboBox3.Enabled:=false;
   Query2.Filtered:=false;
   Query2.Filter:='fecha='''+datetostr(fecha.date)+'''';
   Query2.Filtered:=true;

end;
end;

procedure TFrmFiltroConsumoMesa.CheckBox2Click(Sender: TObject);
begin
 if CheckBox2.Checked then
 begin
   if not CheckBox4.Checked then
   begin
      Query2.Filtered:=false;
      Query2.Filter:='fecha='''+datetostr(fecha.date)+'''';
      Query2.Filtered:=true;
   end;
   DBLookupComboBox1.Enabled:=true;
 end
 else
   DBLookupComboBox1.Enabled:=false;
end;

procedure TFrmFiltroConsumoMesa.DBLookupComboBox2CloseUp(Sender: TObject);
begin
if DBLookupComboBox2.Text<>'' then
begin
        DBLookupComboBox3.Enabled:=true;
        mesa.Filtered:=false;
        mesa.Filter:='fecha='''+datetostr(fecha.date)+''' and tipo_docto='''+DBLookupComboBox2.text+'''';
//        ShowMessage(mesa.Filter);
        mesa.Filtered:=true;
end;
end;

procedure TFrmFiltroConsumoMesa.FormActivate(Sender: TObject);
begin
ShortDateFormat:='dd/mm/yyyy';
Query1.SQL.Clear;
Query1.SQL.Add('select * from conf_sistema');
Query1.open;
fecha.Date:=strtodate(Query1.fieldbyname('diafiscal').value);
Query2.Filter:='fecha='''+datetostr(fecha.date)+'''';
Query2.Filtered:=true;
end;

procedure TFrmFiltroConsumoMesa.Button1Click(Sender: TObject);
var
aux,sql,idmesa,total,creador:string;
begin
Application.CreateForm(TFrmRptConsumoMesa,FrmRptConsumoMesa);
FrmRptConsumoMesa.QuickRep1.Preview;
end;
end;

procedure TFrmFiltroConsumoMesa.DBLookupComboBox3CloseUp(Sender: TObject);
begin
if (DBLookupComboBox3.Text<>'') then  begin
       Query2.Filtered:=false;
       Query2.Filter:='fecha='''+datetostr(fecha.date)+''' and ndoc='''+DBLookupComboBox3.text+
       ''' and tipo_docto='''+DBLookupComboBox2.text+'''';
       Query2.Filtered:=true;
end;
end;

procedure TFrmFiltroConsumoMesa.fechaChange(Sender: TObject);
begin

if CheckBox4.Checked then
  begin
       Query2.Filtered:=false;
      if (CheckBox4.Checked) then
           Query2.Filter:='fecha='''+datetostr(fecha.date)+''' and ndoc='''+DBLookupComboBox3.text+
           ''' and tipo_docto='''+DBLookupComboBox2.text+''''
       else
           Query2.Filter:='fecha='''+datetostr(fecha.date)+'''';
       Query2.Filtered:=true;

        mesa.Filtered:=false;
        mesa.Filter:='fecha='''+datetostr(fecha.date)+''' and tipo_docto='''+DBLookupComboBox2.text+'''';
        mesa.Filtered:=true;
  end;

if CheckBox2.Checked then
  begin
       Query2.Filtered:=false;
       Query2.Filter:='fecha='''+datetostr(fecha.date)+'''';
       Query2.Filtered:=true;
  end;


end;

end.
