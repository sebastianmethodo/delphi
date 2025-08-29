unit UFrmFiltroContrib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, StdCtrls, checklst, Ufrmrptcon, DBCtrls, ComCtrls,
  ExtCtrls,decgral,shared, Data.Win.ADODB, QuickRpt;

type
  TFrmfiltrocontrib = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    CheckBox3: TCheckBox;
    Panel2: TPanel;
    Label4: TLabel;
    CheckBox2: TCheckBox;
    Panel4: TPanel;
    Label6: TLabel;
    chk_general: TCheckBox;
    GroupBox1: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    RadioButton3: TRadioButton;
    RadioButton4: TRadioButton;
    Hola: TButton;
    cbProducto: TDBLookupComboBox;
    DSprod: TDataSource;
    productos: TADOQuery;
    tmp: TADOTable;
    tmpid_producto: TIntegerField;
    tmpcosto: TBCDField;
    tmpingresos: TBCDField;
    tmpmargen: TBCDField;
    tmpuvendidas: TIntegerField;
    procedure Button1Click(Sender: TObject);
    procedure preparatmp;
    procedure RadioButton1Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure CheckBox2Click(Sender: TObject);
    procedure CheckBox3MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox2MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure Button2Click(Sender: TObject);
    procedure chk_generalMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure chk_generalClick(Sender: TObject);
    procedure CheckBox3Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure RadioButton3Click(Sender: TObject);
    procedure RadioButton4Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure HolaClick(Sender: TObject);
 
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var

   Frmfiltrocontrib: TFrmfiltrocontrib;
   orden: string;
   d:integer;
   check2,check3: string;
   primeraVez: boolean;

implementation

uses DmBD, UFrmAyuda, UFrmFirma, FuncionesGenericasMethodo;

{$R *.DFM}

procedure TFrmfiltrocontrib.preparatmp;
var

   i,cant_promedio:integer;

   s:string;

   IdProducto, IdProdPadre:string;

   CantVendidas,CostoReq:real;

begin

   ModuloBD.SS_Query1.sql.Clear;
   ModuloBD.SS_Query1.sql.Add('Truncate table rptcontribtmp');
   ModuloBD.SS_Query1.ExecSQL;

   ModuloBD.SS_Query1.SQL.Clear;

   ModuloBD.SS_Query1.SQL.Add('select p.id_producto,sum(cantidad*preciounit) ingreso,sum(cantidad) uvend '
                            + 'from ventahist v,producto p '
                            + 'where p.id_producto=v.id_producto and v.id_productopadre=0 and v.preciounitneto>0 '
                            + check2
                            + check3
                            + ' group by p.id_producto,v.preciounitneto '
                            + ' order by p.id_producto');

   ModuloBD.SS_Query1.open;

   ModuloBD.SS_Query1.First;

   while not(ModuloBD.SS_Query1.Eof) do begin

      if ModuloBD.SS_Query1.fieldbyname('ingreso').asinteger > 0 then begin

         s := 'insert into rptcontribtmp (id_producto, ingresos, uvendidas, costo, margen) '
            + ' values ('
            + ModuloBD.SS_Query1.fieldbyname('id_producto').asstring+','
            + ModuloBD.SS_Query1.fieldbyname('ingreso').asstring+','
            + ModuloBD.SS_Query1.fieldbyname('uvend').asstring+','
            + '0, 0)';

         PQueryADO(ModuloBD.qSS,s,'e','Reporte contribucion:' );

      end;

      ModuloBD.SS_Query1.Next;

   end;

   s := 'select p.id_producto, sum(cantidad) uvend,sum(cantidad*preciounit) ingreso, v.id_productopadre '
      + 'from ventahist v,producto p '
      + 'where p.id_producto=v.id_producto '
      + 'and v.id_productopadre <> 0 and v.preciounit>0 '
      + check2
      + check3
      + ' group by p.id_producto,v.preciounitneto, v.id_productopadre '
      + 'order by p.id_producto';

   ModuloBD.SS_Query1.SQL.Clear;

   ModuloBD.SS_Query1.SQL.Add(s);

   ModuloBD.SS_Query1.Open;

   while not ModuloBD.SS_Query1.Eof do begin

      IdProducto   := ModuloBD.SS_Query1.FieldByName('id_producto').AsString;
      IdProdPadre  := ModuloBD.SS_Query1.FieldByName('id_productopadre').AsString;
      CantVendidas := ModuloBD.SS_Query1.FieldByName('uvend').AsFloat;

      s := 'insert into rptcontribtmp (id_producto,ingresos,uvendidas,costo, margen)'
         + ' values ('
         + ModuloBD.SS_Query1.fieldbyname('id_producto').asstring+','
         + ModuloBD.SS_Query1.fieldbyname('ingreso').asstring+','
         + ModuloBD.SS_Query1.fieldbyname('uvend').asstring+','
         + '0, 0)';

      PQueryADO(ModuloBD.qSS, s, 'e', 'Reporte contribucion:' );

      ModuloBD.SS_Query1.Next;

   end;

   s := 'select p.id_producto, sum(cantidad) uvend, v.id_productopadre '
      + 'from ventahist v,producto p '
      + 'where p.id_producto=v.id_producto '
      + 'and v.id_productopadre <> 0 and v.preciounit=0 '
      + check2
      + check3
      + ' group by p.id_producto,v.preciounit, v.id_productopadre '
      + 'order by p.id_producto';

   ModuloBD.SS_Query1.SQL.Clear;

   ModuloBD.SS_Query1.SQL.Add(s);

   ModuloBD.SS_Query1.Open;

   while not ModuloBD.SS_Query1.Eof do begin

      IdProducto   := ModuloBD.SS_Query1.FieldByName('id_producto').AsString;
      IdProdPadre  := ModuloBD.SS_Query1.FieldByName('id_productopadre').AsString;
      CantVendidas := ModuloBD.SS_Query1.FieldByName('uvend').AsFloat;

      s := 'select count(id_producto) as promedio from rptcontribtmp where id_producto='+IdProdPadre+' Group by id_producto';

      PQueryADO(ModuloBD.qSS,s,'o','');

      cant_promedio := ModuloBD.qSS.FieldByName('promedio').AsInteger;

      if cant_promedio>0 then begin

         if USA_COSTO_TEORICO then begin

            s := 'select costo from producto where id_producto='+IdProducto;

         end
         else begin

            s := 'select p.id_producto,sum(costoporcion) costo  from producto p,receta r '
               + 'where r.id_receta=p.id_receta and p.id_producto='+IdProducto
               + ' group by p.id_producto';

         end;

         PQueryADO(ModuloBD.qSS,s,'o','');

         CostoReq := ModuloBD.qSS.FieldByName('costo').AsFloat * CantVendidas;

         CostoReq := CostoReq/cant_promedio;

         s := 'update rptcontribtmp set costo = costo + '+FloatToStr(CostoReq)
            + ' where id_producto = '+IdProdPadre;

         PQueryADO(ModuloBD.qSS,s,'e','');

      end;

      ModuloBD.SS_Query1.Next;

   end;

   s := 'select uvendidas, id_producto, id_rptcont from rptcontribtmp';

   PQueryADO(ModuloBD.qSS,s,'o','');

   ModuloBD.SS_Query1.SQL.Clear;

   ModuloBD.SS_Query1.SQL.Add(s);

   ModuloBD.SS_Query1.Open;

   while not ModuloBD.SS_Query1.Eof do begin

      IdProducto   := ModuloBD.SS_Query1.FieldByName('id_producto').AsString;
      IdProdPadre  := ModuloBD.SS_Query1.FieldByName('id_rptcont').AsString;
      CantVendidas := ModuloBD.SS_Query1.FieldByName('uvendidas').AsFloat;

      if USA_COSTO_TEORICO then begin

         s := 'select costo from producto where id_producto='+IdProducto;

      end
      else begin

         s := 'select p.id_producto,sum(costoporcion) costo  from producto p,receta r '
            + 'where r.id_receta=p.id_receta and p.id_producto='+IdProducto
            + ' group by p.id_producto';

      end;

      PQueryADO(ModuloBD.qSS,s,'o','');

      CostoReq := ModuloBD.qSS.FieldByName('costo').AsFloat * CantVendidas;

      s := 'update rptcontribtmp set costo = costo + '+FloatToStr(CostoReq)
         + ' where id_producto = '+IdProducto+' and id_rptcont='+IdProdPadre;

      PQueryADO(ModuloBD.qSS,s,'e','');

      ModuloBD.SS_Query1.Next;

   end;

   ModuloBD.SS_Query1.close;

   s := 'update rptcontribtmp set margen = ingresos - (costo*1.19)';

   PQueryADO(ModuloBD.qSS,s,'e','');

end;



procedure TFrmfiltrocontrib.Button1Click(Sender: TObject);
var

   s:string;

begin

   check2 := '';
   check3 := '';
   frmrptcon.fecha.caption := '';

   if   checkbox2.checked
   then check2 := ' and p.descripcion like '''+cbproducto.text+'%'' ';

   if checkbox3.checked then begin

      FormatSettings.ShortDateFormat := 'yyyy-mm-dd';
      check3 := ' and fecha>='''+DateToStr(desde.date)+''' and fecha<='''+DateToStr(hasta.date)+''' ';

      FormatSettings.ShortDateFormat := 'dd-mm-yyyy';
      frmrptcon.fecha.Caption := 'Desde: '+DateToStr(desde.date)+' - Hasta: '+DateToStr(hasta.date);

   end;

   if chk_general.Checked then begin

      check2 := '';
      check3 := '';

      s := 'select min(fecha) as FechaMin, max(fecha) as MaxFecha from ventahist';
      PQueryADO(ModuloBD.qSS1, s, 'o', '');

      FormatSettings.ShortDateFormat := 'dd-mm-yyyy';
      frmrptcon.fecha.Caption := 'Desde: '+DateToStr(ModuloBD.qSS1.FieldByName('FechaMin').AsDateTime)
                                +' - Hasta: '+DateToStr(ModuloBD.qSS1.FieldByName('MaxFecha').AsDateTime);

   end;

   preparatmp;

   s := 'select p.id_producto, p.descripcion, c.costo, c.ingresos, c.margen, c.uvendidas  '
      + 'from producto p,rptcontribtmp c where p.id_producto=c.id_producto '
      + check2
      + orden;

   frmrptcon.ADOQuery1.SQL.Clear;
   frmrptcon.ADOQuery1.SQL.add(s);

   frmrptcon.ADOQuery1.open;
   frmrptcon.ADOQuery2.open;

   frmrptcon.ADOTable1.open;

   if   not frmrptcon.ADOQuery1.EOF
   then frmrptcon.QuickRep1.Preview
   else showmessage('No hay Datos Disponibles');

end;

procedure TFrmfiltrocontrib.checkbox2Click(Sender: TObject);
begin

   if d=0 then begin

      if   checkbox2.checked=true
      then cbproducto.Enabled := true
      else cbproducto.Enabled := false;

      chk_general.checked := false;

   end;

end;


procedure TFrmfiltrocontrib.RadioButton1Click(Sender: TObject);
begin

   orden := 'order by c.margen asc';

end;

procedure TFrmfiltrocontrib.RadioButton2Click(Sender: TObject);
begin

   orden := 'order by c.margen desc'

end;


procedure TFrmfiltrocontrib.FormActivate(Sender: TObject);
begin

   d := 4;
   FrmRptCon.ADOtable1.active := true;
   FormatSettings.ShortDateFormat := 'MM/DD/YYYY';

   //SOLUCIONA PROBLEMA DE ACTUALIZAR FECHAS AL CERRAR EL REPORTE
   if primeraVez=True then begin

      desde.Date := frmrptcon.ADOTable1DiaFiscal.Value;
      hasta.Date := frmrptcon.ADOTable1DiaFiscal.Value;
      primeraVez := False;

   end;

   tmp.open;

end;

procedure TFrmfiltrocontrib.CheckBox3MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin

   d := 0;

end;

procedure TFrmfiltrocontrib.CheckBox2MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin

   d := 0;

end;

procedure TFrmfiltrocontrib.Button2Click(Sender: TObject);
begin

   FrmRptCon.ADOtable1.active := false;
   close;

end;

procedure TFrmfiltrocontrib.chk_generalMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin

   d := 4;

end;

procedure TFrmfiltrocontrib.chk_generalClick(Sender: TObject);
begin

   if d=4 then begin

      cbproducto.Enabled := false;
      desde.enabled      := false;
      hasta.enabled      := false;
      checkbox2.checked  := false;
      checkbox3.checked  := false;

   end;

end;

procedure TFrmfiltrocontrib.CheckBox3Click(Sender: TObject);
begin

   if d=0 then begin

      if checkbox3.checked=true then begin

         desde.enabled := true;
         hasta.enabled := true;

      end
      else begin

         desde.enabled := false;
         hasta.enabled := false;

      end;

      chk_general.checked := false;

   end;

end;

procedure TFrmfiltrocontrib.FormCreate(Sender: TObject);
begin

   //INICIALIZA VARIABLE primeraVez PARA CARGAR LA FECHA FISCAL
   primeraVez := True;
   orden := ' order by c.margen desc';
   Application.CreateForm(Tfrmrptcon,frmrptcon);

end;


procedure TFrmfiltrocontrib.RadioButton3Click(Sender: TObject);
begin

   orden := 'order by p.id_producto';

end;

procedure TFrmfiltrocontrib.RadioButton4Click(Sender: TObject);
begin

   orden := 'order by p.descripcion';

end;

procedure TFrmfiltrocontrib.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin

   tmp.close;

end;


procedure TFrmfiltrocontrib.HolaClick(Sender: TObject);
begin

   try

      if   not IsForm('TFrmAyuda')
      then Application.CreateForm(TFrmAyuda, FrmAyuda);

      FrmAyuda.ShowModal;

   finally

      FrmAyuda.Free;

   end;

end;

end.
