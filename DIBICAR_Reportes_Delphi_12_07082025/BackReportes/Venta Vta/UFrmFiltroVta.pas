unit UFrmFiltroVta;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db, UFrmRptVta, ExtCtrls, DBCtrls, Calendar,
  Mask, ComCtrls,decgral,shared, QuickRpt, Vcl.OleServer, ExcelXP, Variants,
  Vcl.Buttons, Data.Win.ADODB, Excel2000;

type
  TFrmFiltroVta = class(TForm)
    Button1: TButton;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Button2: TButton;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Panel4: TPanel;
    Label6: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    CheckBox3: TCheckBox;
    CheckBox4: TCheckBox;
    GroupBox1: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    Hola: TButton;
    Panel5: TPanel;
    Label7: TLabel;
    CheckBox5: TCheckBox;
    Panel6: TPanel;
    Label8: TLabel;
    ckci: TCheckBox;
    Panel7: TPanel;
    Label9: TLabel;
    ckOperador: TCheckBox;
    rb_venta: TRadioButton;
    rb_cantidad: TRadioButton;
    cbOperador: TDBLookupComboBox;
    DSope: TDataSource;
    familia: TDBLookupComboBox;
    SourceFamilia: TDataSource;
    producto: TDBLookupComboBox;
    SourceProducto: TDataSource;
    ope_inactivos: TCheckBox;
    chk_subfamilia: TCheckBox;
    Panel8: TPanel;
    chk_grupomayor: TCheckBox;
    dsGrupoMayor: TDataSource;
    cbx_grupomayor: TDBLookupComboBox;
    Panel9: TPanel;
    chk_excel: TCheckBox;
    SaveDialog1: TSaveDialog;
    panel_listaprod: TPanel;
    Lbl_listaprod: TLabel;
    stg_listaprod: TStringGrid;
    btn_elimina: TBitBtn;
    chk_selec_multiple: TCheckBox;
    cbCI: TComboBox;
    cbx_centroingreso: TDBLookupComboBox;
    DataSource1: TDataSource;
    cbx_turno: TComboBox;
    QFamilia: TADOQuery;
    QProducto: TADOQuery;
    qCentroIngreso: TADOQuery;
    Qope: TADOQuery;
    qGrupoMayor: TADOQuery;
    GroupBox3: TGroupBox;
    VtaNormal: TRadioButton;
    VtaPrepago: TRadioButton;
    GroupBox2: TGroupBox;
    rbHistoricos: TRadioButton;
    rbOnline: TRadioButton;
    Excel2: TExcelApplication;
    Panel10: TPanel;
    rdb_eventos: TRadioButton;
    rdb_restaurante: TRadioButton;
    rdb_todos: TRadioButton;
    Label3: TLabel;
    Panel11: TPanel;
    Label4: TLabel;
    Label10: TLabel;
    cbx_periodo: TDBLookupComboBox;
    Txt_NumPeriodo: TEdit;
    chk_periodo: TCheckBox;
    dsPeriodo: TDataSource;
    qPeriodo: TADOQuery;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure checkbox1Click(Sender: TObject);
    procedure checkbox2Click(Sender: TObject);
    procedure checkbox3Click(Sender: TObject);
    procedure checkbox4Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure CheckBox4MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox2MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox3MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FormCreate(Sender: TObject);
    procedure rbOnlineMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ope_inactivosClick(Sender: TObject);
    procedure familiaClick(Sender: TObject);
    procedure chk_grupomayorClick(Sender: TObject);
    procedure chk_selec_multipleClick(Sender: TObject);
    procedure productoClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure LimpiaGrilla;
    procedure btn_eliminaClick(Sender: TObject);
    procedure hastaExit(Sender: TObject);
    procedure ckciClick(Sender: TObject);
    function RevisaRepetido(Codigo:string):Boolean;
    procedure CheckBox5Click(Sender: TObject);
    procedure chk_periodoClick(Sender: TObject);
    procedure cbx_periodoClick(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroVta: TFrmFiltroVta;
  d:integer;
  consulta:string;
implementation

uses DmBD,UFrmAyuda,ufrmutilitarios,UfrmFirma, FuncionesGenericasMethodo;

{$R *.DFM}


Procedure TFrmFiltroVta.LimpiaGrilla;
var
   i : integer;
begin
    for i:=1 to stg_listaprod.RowCount do
         stg_listaprod.Rows[i].Clear;
    stg_listaprod.RowCount:=2;
end;

function TFrmFiltroVta.RevisaRepetido(Codigo:string):Boolean;
var
  i:integer;
  Encontre:boolean;
begin
   Encontre:=False;
   for i := 1 to stg_listaprod.RowCount-1 do
      if stg_listaprod.Rows[i].Strings[1] = Codigo then
         Encontre:=True;

   if Encontre then
      RevisaRepetido:=True
   else
      RevisaRepetido:=False;
end;


Function Ano(fecha:String):String;
var
   aux:String;
   i: integer;
begin
   for i:=1 to 2 do
   begin
     while(fecha[1]<>'/')do
     delete(fecha,1,1);
     delete(fecha,1,1);
   end;
   aux:=copy(fecha,1,length(fecha));
   Result:=aux;
end;

Function Mes(fecha:String):String;
var
   aux:String;
begin
   aux:='';
   while(fecha[1]<>'/')do
   delete(fecha,1,1);
   delete(fecha,1,1);
   aux:=copy(fecha,1,pos('/',fecha)-1);
   Result:=aux;
end;

Function Dia(fecha:String):String;
var
   aux:String;
begin
   aux:='';
   aux:=copy(fecha,1,pos('/',fecha)-1);
   if length(aux)<2 then aux:='0'+aux;
   Result:=aux;
end;

procedure TFrmFiltroVta.btn_eliminaClick(Sender: TObject);
var
  i:integer;
begin
   if stg_listaprod.RowCount > 2 then begin
     for i:=stg_listaprod.row to stg_listaprod.rowcount-2 do
        stg_listaprod.rows[i]:=stg_listaprod.rows[i+1];
     stg_listaprod.rowcount:=stg_listaprod.rowcount-1;
   end
   else
      stg_listaprod.Rows[stg_listaprod.Row].Clear;
end;

procedure TFrmFiltroVta.Button1Click(Sender: TObject);
var

   s, scbci, scbOper, StrDesde, StrHasta, vTurno, vCingreso, vOperador, StranoDesde,
   StranoHasta, check1, check2, check3, check5, Tipo_Venta, RespTV, FiltroGrupoMayor,
   VGrupoMayor, IdProductos, Orden, FiltroEventosProd, FiltroEventosFam, FiltroEventosCI,
   NombreLocal, DireccionLocal, TelefonoLocal, DestinoFile, NombreFamilia, Fechas,
   FiltroPeriodo, FiltroPeriodoEventos, FiltroFechaEventos : string;

   i, Fila, IdMovActual, IdPeriodoAnt, IdMovAnt : integer;

   IVA, TotalVenta, TotalCosto, TotalCostoProducto, TotalVentaProducto, PorcenVtaTotal,
   PorcenCostoTotal, PorcenMargen, SumaCostos, SumaCantVenta, SumaTotalCosto, SumaTotalVenta,
   SumaPorcentVenta, SumaPorcentCosto, TotalFinalCosto, TotalFinalCantVenta, TotalFinalTotCosto,
   TotalFinalTotVenta, TotalFinalPorcentVenta, TotalFinalPorcentCosto, TotalMargen,
   SumaMargen, SumaTotalNeto, TotslPNeto, CostoCIVA, TotalCIVA : real;

    Hoja:_WorkSheet;

    color:OleVariant;

    GeneroArchivo : boolean;

begin

    scbci             := '';
    scbOper           := '';
    vTurno            := 'Todos';
    VCIngreso         := 'Todos';
    VOperador         := 'Todos';
    check1            := '';
    check2            := '';
    check3            := '';
    check5            := '';
    StrDesde          := '';
    StrHasta          := '';
    StranoDesde       := '';
    StranoHasta       := '';
    Tipo_Venta        := '';
    FiltroGrupoMayor  := '';
    VGrupoMayor       := 'TODOS';
    Orden             := '';
    FiltroEventosProd := '';
    FiltroEventosFam  := '';
    FiltroEventosCI   := '';
    FiltroPeriodo     := '';

    FiltroFechaEventos   := '';
    FiltroPeriodoEventos := '';

    FrmRptVtaFamilia.fecha.caption:='';

    if chk_periodo.Checked then begin

       if Trim(Txt_NumPeriodo.Text) = '' then begin

          ShowMessage('Debe seleccionar un periodo.');

          Exit;

       end;

       s:='select finicio, ftermino, id_mov from periodo where id_periodo='+Txt_NumPeriodo.Text;
       PQueryADO(ModuloBD.qSS, s, 'o', '');

       IdMovActual  := ModuloBD.qSS.FieldByName('id_mov').AsInteger;

       IdPeriodoAnt := StrToInt(Txt_NumPeriodo.Text)-1;

       if   IdPeriodoAnt = 0
       then IdPeriodoAnt := 1
       else begin

          s:='select id_mov from periodo where id_periodo='+IntToStr(IdPeriodoAnt);
          PQueryADO(ModuloBD.qSS, s, 'o', '');

          IdMovAnt := ModuloBD.qSS.FieldByName('id_mov').AsInteger;

       end;

       FiltroPeriodoEventos :=' and id_mov>'+IntToStr(IdMovAnt)+' and id_mov<'+IntToStr(IdMovActual);

       FiltroPeriodo := ' and v.id_periodo='+Txt_NumPeriodo.Text;

    end;


    if ckOperador.checked then begin

       if CbOperador.Text = '' then begin

          ShowMessage('Debe seleccionar un Operador');
          Exit;

       end;

       scboper   := ' and (v.id_operador)='+IntToStr(cbOperador.KeyValue);
       vOperador := cbOperador.text;

    end;

    if ckci.checked then begin

       if cbx_centroingreso.Text = '' then begin

          ShowMessage('Debe seleccionar un Centro Ingreso');
          Exit;

       end;

       if   rbOnline.Checked
       then scbci := ' and (v.id_centroingreso)='+IntToStr(cbx_centroingreso.KeyValue)
       else scbci := ' and (v.centroingreso)='+IntToStr(cbx_centroingreso.KeyValue);

       vCIngreso       := cbx_centroingreso.Text;
       FiltroEventosCI := ' and id_centroingreso='+IntToStr(cbx_centroingreso.KeyValue);

    end;

    if checkbox1.checked then begin

       if familia.Text = '' then begin

          ShowMessage('Debe seleccionar la Familia');
          Exit;

       end;

       if   chk_subfamilia.Checked
       then check1:=' and f.fambase='''+IntToStr(familia.keyvalue)+''''
       else check1:=' and f.id_familia='''+IntToStr(familia.keyvalue)+'''';

       FiltroEventosFam:=' and id_familia='+IntToStr(familia.keyvalue);

    end;

    if checkbox2.checked then begin

       if Producto.Text = '' then begin

          ShowMessage('Debe seleccionar un Producto');
          Exit;

       end;

       if chk_selec_multiple.Checked then begin

          IdProductos := '(0,';

          for i:=1 to stg_listaprod.RowCount-1 do

          if   stg_listaprod.Rows[i].Strings[0] <> ''
          then IdProductos := IdProductos+stg_listaprod.Rows[i].Strings[1]+',';

          IdProductos := copy(IdProductos,1,length(IdProductos)-1)+') ';

          check2 := ' and v.id_producto in '+IdProductos;

          FiltroEventosProd := ' and id_producto in '+IdProductos;

       end
       else begin

          check2            := ' and v.id_producto='+IntToStr(producto.keyvalue)+' ';
          FiltroEventosProd := ' and id_producto='+IntToStr(producto.keyvalue)+' ';

       end;

    end;

    if checkbox5.checked then begin

       if cbx_turno.Text = '' then begin

          ShowMessage('Debe seleccionar un turno');
          Exit;

       end;

       check5 := ' and v.id_turno='+cbx_turno.Text;
       vTurno := cbx_turno.Text;

    end;

    if chk_grupomayor.Checked then begin

       if cbx_grupomayor.Text = '' then begin

          ShowMessage('Debe seleccionar un Grupo Mayor');
          Exit;

       end;

       FiltroGrupoMayor := ' and f.id_grupomayor='+IntToStr(cbx_grupomayor.KeyValue)+' ';
       VGrupoMayor      := cbx_grupomayor.Text;

    end;


    FrmRptVtaFamilia.filtro.Caption := 'Turno: '+vTurno+' - Centro Ingreso: '+vCingreso+' - Operador: '+vOperador+CHR(13)
                                      +'Grupo Mayor: '+VGrupoMayor;

    // Se obtiene el IVA para obtener el neto
    s := 'select iva from conf_sistema';
    PQueryADO(ModuloBD.qSS,s,'o','');

    IVA := (ModuloBD.qSS.FieldByName('iva').AsFloat / 100)+1;

    if VtaNormal.Checked then begin

       Tipo_Venta                        := ' and v.pago_prepago <> 1 ';
       FrmRptVtaFamilia.QRLabel1.Caption := 'Venta Productos Familia';

    end
    else begin

       Tipo_Venta                        := ' and v.pago_prepago = 1 ';
       FrmRptVtaFamilia.QRLabel1.Caption := 'Venta Productos Familia Modo Prepago';

    end;

    if checkbox3.checked then begin

       if rbOnline.Checked then begin

          check3 := '';

          FrmRptVtaFamilia.fecha.caption := 'Online';

          FrmRptvtafamilia.Query2.SQL.Clear;

          FrmRptvtafamilia.Query2.sql.Add(consulta+' where id_pedido>=1 '+Tipo_Venta);

       end
       else begin

          check3 := ' and fecha>='''+FechaBD(desde.date)+''' and fecha<='''+ fechaBD(hasta.date)+'''';

          FiltroFechaEventos := ' and fecha>='''+FechaBD(desde.date)+''' and fecha<='''+ fechaBD(hasta.date)+'''';

          FrmRptVtaFamilia.fecha.caption := 'Desde: '+fechaCh(desde.date)+' - Hasta: '+fechach(hasta.date);

       end;

    end;

    if rbOnline.Checked then begin

       if   radiobutton1.Checked // orden por codigo
       then Orden:=' order by CodFamilia,id_producto';

       if   radiobutton2.Checked // orden por alfabeto
       then Orden:=' order by familia,producto';

       if   rb_cantidad.Checked
       then Orden:=' order by cantidad desc, Total desc';

       if   rb_venta.Checked
       then Orden:=' order by Total desc, cantidad desc';

       s := 'SELECT f.id_familia CodFamilia,f.descripcion familia, v.id_producto,p.descripcion producto, '
           +'sum(cantidad) cantidad, PrecioUnit, ROUND(preciounit/'+FloatToStr(IVA)+',2) as PNeto, '
           +'sum(ROUND(PrecioUnit*cantidad,2)) Total, ISNULL(c.costoporcion,0) as costo, '
           +'ISNULL(SUM(ROUND(c.costoporcion*cantidad,2)),0) as TotalCosto, '
           +'(sum(ROUND(preciounit/'+FloatToStr(IVA)+',2)*Cantidad)-ISNULL(sum(ROUND(c.costoporcion*cantidad,2)),0)) as margen, '
           +'ROUND(preciounit/'+FloatToStr(IVA)+',2)*sum(cantidad) as TotalPNeto '
           +'FROM Familia f, Pedido v, Producto p LEFT JOIN receta c ON p.id_receta=c.id_receta '
           +'WHERE  v.id_producto = p.id_producto and p.id_familia = f.id_familia and v.id_producto = p.id_producto '
           +'and f.exenta=0 '
           +check1+' '
           +check2+' '
           +scbci+' '
           +scboper
           +FiltroGrupoMayor
           +Tipo_Venta
           +' group by f.id_familia,f.descripcion,v.id_producto,p.descripcion,PrecioUnit, c.costoporcion '
           +' UNION ALL '
           +'SELECT f.id_familia CodFamilia,f.descripcion familia, v.id_producto,p.descripcion producto, '
           +'sum(cantidad) cantidad, PrecioUnit, preciounit as PNeto, '
           +'sum(PrecioUnit*cantidad) Total, ISNULL(c.costoporcion,0) as costo, '
           +'ISNULL(SUM(c.costoporcion*cantidad),0) as TotalCosto, '
           +'(sum(ROUND(preciounit,2)*Cantidad)-ISNULL(sum(c.costoporcion*cantidad),0)) as margen, '
           +'ROUND(preciounit,2)*sum(cantidad) as TotalPNeto '
           +'FROM Familia f, Pedido v, Producto p LEFT JOIN receta c ON p.id_receta=c.id_receta '
           +'WHERE  v.id_producto = p.id_producto and p.id_familia = f.id_familia and v.id_producto = p.id_producto '
           +'and f.exenta=1 '
           +check1+' '
           +check2+' '
           +scbci+' '
           +scboper
           +FiltroGrupoMayor
           +Tipo_Venta
           +' group by f.id_familia,f.descripcion,v.id_producto,p.descripcion,PrecioUnit, c.costoporcion '
           +Orden;

       FrmRptVtaFamilia.fecha.caption:='Venta en línea';
       FrmRptvtafamilia.Query1.SQL.Clear;
       FrmRptVtaFamilia.Query1.SQL.add(s);
       FrmRptvtafamilia.Query2.SQL.Clear;
       FrmRptvtafamilia.Query2.sql.Add('Select sum(preciounit*cantidad) as total from pedido');

       s := 'select ISNULL(SUM(v.cantidad*(cp.costoporcion*1.19)),1) AS totalcosto from pedido v, producto p LEFT JOIN receta cp ON p.ID_RECETA=cp.ID_RECETA '
           +'where  v.id_producto=p.id_producto';

       FrmRptVtaFamilia.Query3.SQL.Clear;
       FrmRptVtaFamilia.Query3.SQL.Add(s);

    end
    else begin

       if checkbox4.checked then begin

          RespTV := Tipo_Venta;
          RespTV := copy(RespTV,5,20);

          FrmRptvtafamilia.Query1.Filtered := false;

       end;

       // Aqui chequear las cartas EVENTOS y RESTAURANTES - 28/07/2022
       if rdb_todos.Checked then begin

          if chk_periodo.Checked then

             s := 'select sum(preciounit*cantidad)+ISNULL((select sum(preciounit*cantidad) as total from ventahist_eventos '
                 +'where id_familia <> 0 '
                 +FiltroPeriodoEventos
                 +'),0) as total '
                 +'from ventahist where id_periodo='+Txt_NumPeriodo.Text

          else

             s := 'select sum(preciounit*cantidad)+ISNULL((select sum(preciounit*cantidad) as total from ventahist_eventos '
                 +'where fecha>='''+fechaBD(desde.date)+''' and fecha<='''+fechabd(hasta.date)+'''),0) as total from ventahist '
                 +'where fecha>='''+fechaBD(desde.date)+''' and fecha<='''+fechabd(hasta.date)+''' ';


          FrmRptvtafamilia.Query2.SQL.Clear;

          FrmRptvtafamilia.Query2.sql.Add(s);

       end
       else
       if rdb_eventos.Checked then begin

          if chk_periodo.Checked then

             s := 'select isnull(sum(preciounit*cantidad),0) as total from ventahist_eventos '
                 +'where id_familia <> 0 '
                 +FiltroPeriodoEventos

          else

             s := 'select isnull(sum(preciounit*cantidad),0) as total from ventahist_eventos '
                 +'where fecha>='''+fechaBD(desde.date)+''' and fecha<='''+fechabd(hasta.date)+''' ';

          FrmRptvtafamilia.Query2.SQL.Clear;

          FrmRptvtafamilia.Query2.sql.Add(s);

       end
       else
       if rdb_restaurante.Checked then begin

          if chk_periodo.Checked
          then s := 'select sum(preciounit*cantidad) as total from ventahist where id_periodo='+Txt_NumPeriodo.Text
          else s := 'select sum(preciounit*cantidad) as total from ventahist where fecha>='''+fechaBD(desde.date)+''' and fecha<='''+fechabd(hasta.date)+''' ';

          FrmRptvtafamilia.Query2.SQL.Clear;

          FrmRptvtafamilia.Query2.sql.Add(s);

       end;

       if radiobutton1.Checked then begin

          if rdb_todos.Checked then begin

             s := 'SELECT f.id_familia CodFamilia,f.descripcion familia, v.id_producto,p.descripcion producto, '
                 +'sum(cantidad) cantidad, PrecioUnit, ROUND(preciounit/'+FloatToStr(IVA)+',2) as PNeto, '
                 +'sum(ROUND(PrecioUnit*cantidad,2)) Total, v.costo, '
                 +'SUM(ROUND(v.costo*cantidad,2)) as TotalCosto, '
                 +'(sum(ROUND(preciounit/'+FloatToStr(IVA)+',2)*Cantidad)-sum(ROUND(v.costo*cantidad,2))) as margen, '
                 +'ROUND(preciounit/'+FloatToStr(IVA)+',2)*sum(cantidad) as TotalPNeto '
                 +'FROM Familia f, ventahist v, Producto p '
                 +'WHERE  v.id_producto = p.id_producto and p.id_familia = f.id_familia and v.id_producto = p.id_producto '
                 +'and f.exenta=0 '
                 +check3
                 +check5
                 +CHECK1+' '
                 +check2+' '
                 +scbci+' '
                 +scboper
                 +Tipo_Venta
                 +FiltroGrupoMayor
                 +FiltroPeriodo
                 +' group by f.id_familia,f.descripcion,v.id_producto,p.descripcion,PrecioUnit,v.costo '
                 +' UNION ALL '
                 +'SELECT f.id_familia CodFamilia,f.descripcion familia, v.id_producto,p.descripcion producto, '
                 +'sum(cantidad) cantidad, PrecioUnit, preciounit as PNeto, '
                 +'sum(PrecioUnit*cantidad) Total, v.costo, SUM(ROUND(v.costo*cantidad,2)) as TotalCosto, '
                 +'(sum(ROUND(preciounit,2)*Cantidad)-sum(ROUND(v.costo*cantidad,2))) as margen, '
                 +'ROUND(preciounit,2)*sum(cantidad) as TotalPNeto '
                 +'FROM Familia f, ventahist v, Producto p '
                 +'WHERE  v.id_producto = p.id_producto and p.id_familia = f.id_familia and v.id_producto = p.id_producto '
                 +'and f.exenta=1 '
                 +check3
                 +check5
                 +CHECK1+' '
                 +check2+' '
                 +scbci+' '
                 +scboper
                 +Tipo_Venta
                 +FiltroGrupoMayor
                 +FiltroPeriodo
                 +' group by f.id_familia,f.descripcion,v.id_producto,p.descripcion,PrecioUnit,v.costo '
                 {
                   tabla nueva eventos
                   10/09/2021
                 }
                 +'UNION ALL '
                 +'select id_familia as CodFamilia, nombre_familia as familia, id_producto, nombre_producto as producto, '
                 +'sum(cantidad) as cantidad, preciounit, ROUND(precioneto,2) as PNeto, sum(ROUND(PrecioUnit*cantidad,2)) Total, '
                 +'costo, SUM(ROUND(costo*cantidad,2)) as TotalCosto, margen, total_precioneto as TotalPNeto '
                 +'from ventahist_eventos where id_familia <> 0 '
                 +FiltroFechaEventos
                 +FiltroEventosProd
                 +FiltroEventosFam
                 +FiltroEventosCI
                 +FiltroPeriodoEventos
                 +' group by id_familia, nombre_familia, id_producto, nombre_producto, preciounit, '
                 +'precioneto, costo, margen, total_precioneto '
                 +'order by CodFamilia,id_producto';

          end
          else
          if rdb_eventos.Checked then begin

             s := 'select id_familia as CodFamilia, nombre_familia as familia, id_producto, nombre_producto as producto, '
                 +'sum(cantidad) as cantidad, preciounit, ROUND(precioneto,2) as PNeto, sum(ROUND(PrecioUnit*cantidad,2)) Total, '
                 +'costo, SUM(ROUND(costo*cantidad,2)) as TotalCosto, margen, total_precioneto as TotalPNeto '
                 +'from ventahist_eventos where id_familia <> 0 '
                 +FiltroFechaEventos
                 +FiltroEventosProd
                 +FiltroEventosFam
                 +FiltroEventosCI
                 +FiltroPeriodoEventos
                 +' group by id_familia, nombre_familia, id_producto, nombre_producto, preciounit, '
                 +'precioneto, costo, margen, total_precioneto '
                 +'order by CodFamilia,id_producto';

          end
          else
          if rdb_restaurante.Checked then begin

             s := 'SELECT f.id_familia CodFamilia,f.descripcion familia, v.id_producto,p.descripcion producto, '
                 +'sum(cantidad) cantidad, PrecioUnit, ROUND(preciounit/'+FloatToStr(IVA)+',2) as PNeto, '
                 +'sum(ROUND(PrecioUnit*cantidad,2)) Total, v.costo, '
                 +'SUM(ROUND(v.costo*cantidad,2)) as TotalCosto, '
                 +'(sum(ROUND(preciounit/'+FloatToStr(IVA)+',2)*Cantidad)-sum(ROUND(v.costo*cantidad,2))) as margen, '
                 +'ROUND(preciounit/'+FloatToStr(IVA)+',2)*sum(cantidad) as TotalPNeto '
                 +'FROM Familia f, ventahist v, Producto p '
                 +'WHERE  v.id_producto = p.id_producto and p.id_familia = f.id_familia and v.id_producto = p.id_producto '
                 +'and f.exenta=0 '
                 +check3
                 +check5
                 +CHECK1+' '
                 +check2+' '
                 +scbci+' '
                 +scboper
                 +Tipo_Venta
                 +FiltroGrupoMayor
                 +FiltroPeriodo
                 +' group by f.id_familia,f.descripcion,v.id_producto,p.descripcion,PrecioUnit,v.costo '
                 +' UNION ALL '
                 +'SELECT f.id_familia CodFamilia,f.descripcion familia, v.id_producto,p.descripcion producto, '
                 +'sum(cantidad) cantidad, PrecioUnit, preciounit as PNeto, '
                 +'sum(PrecioUnit*cantidad) Total, v.costo, SUM(ROUND(v.costo*cantidad,2)) as TotalCosto, '
                 +'(sum(ROUND(preciounit,2)*Cantidad)-sum(ROUND(v.costo*cantidad,2))) as margen, '
                 +'ROUND(preciounit,2)*sum(cantidad) as TotalPNeto '
                 +'FROM Familia f, ventahist v, Producto p '
                 +'WHERE  v.id_producto = p.id_producto and p.id_familia = f.id_familia and v.id_producto = p.id_producto '
                 +'and f.exenta=1 '
                 +check3
                 +check5
                 +CHECK1+' '
                 +check2+' '
                 +scbci+' '
                 +scboper
                 +Tipo_Venta
                 +FiltroGrupoMayor
                 +FiltroPeriodo
                 +' group by f.id_familia,f.descripcion,v.id_producto,p.descripcion,PrecioUnit,v.costo '
                 +'order by CodFamilia,id_producto';

          end;

          FrmRptVtaFamilia.Query1.SQL.Clear;
          FrmRptVtaFamilia.Query1.SQL.add(s);

       end;

       if radiobutton2.Checked then begin

          if rdb_todos.Checked then begin

             s := 'SELECT f.id_familia CodFamilia,f.descripcion familia, v.id_producto,p.descripcion producto, '
                 +'sum(cantidad) cantidad, PrecioUnit, ROUND(preciounit/'+FloatToStr(IVA)+',2) as PNeto, '
                 +'sum(ROUND(PrecioUnit*cantidad,2)) Total, v.costo, SUM(ROUND(v.costo*cantidad,2)) as TotalCosto, '
                 +'(sum(ROUND(preciounit/'+FloatToStr(IVA)+',2)*Cantidad)-sum(ROUND(v.costo*cantidad,2))) as margen, '
                 +'ROUND(preciounit/'+FloatToStr(IVA)+',2)*sum(cantidad) as TotalPNeto '
                 +'FROM Familia f, ventahist v, Producto p '
                 +'WHERE  v.id_producto = p.id_producto and p.id_familia = f.id_familia and v.id_producto = p.id_producto '
                 +'and f.exenta=0 '
                 +check3
                 +check5
                 +CHECK1
                 +check2+' '
                 +scbci+' '
                 +scboper
                 +Tipo_venta
                 +FiltroGrupoMayor
                 +FiltroPeriodo
                 +' group by f.id_familia,f.descripcion,v.id_producto,p.descripcion,PrecioUnit,v.costo '
                 +' UNION ALL '
                 +'SELECT f.id_familia CodFamilia,f.descripcion familia, v.id_producto,p.descripcion producto, '
                 +'sum(cantidad) cantidad, PrecioUnit, preciounit as PNeto, '
                 +'sum(PrecioUnit*cantidad) Total, v.costo, SUM(ROUND(v.costo*cantidad,2)) as TotalCosto, '
                 +'(sum(ROUND(preciounit,2)*Cantidad)-sum(ROUND(v.costo*cantidad,2))) as margen, '
                 +'ROUND(preciounit,2)*sum(cantidad) as TotalPNeto '
                 +'FROM Familia f, ventahist v, Producto p '
                 +'WHERE  v.id_producto = p.id_producto and p.id_familia = f.id_familia and v.id_producto = p.id_producto '
                 +'and f.exenta=1 '
                 +check3
                 +check5
                 +CHECK1
                 +check2+' '
                 +scbci+' '
                 +scboper
                 +Tipo_venta
                 +FiltroGrupoMayor
                 +FiltroPeriodo
                 +' group by f.id_familia,f.descripcion,v.id_producto,p.descripcion,PrecioUnit,v.costo '
                 {
                   tabla nueva eventos
                   10/09/2021
                 }
                 +'UNION ALL '
                 +'select id_familia as CodFamilia, nombre_familia as familia, id_producto, nombre_producto as producto, '
                 +'sum(cantidad) as cantidad, preciounit, ROUND(precioneto,2) as PNeto, sum(ROUND(PrecioUnit*cantidad,2)) Total, '
                 +'costo, SUM(ROUND(costo*cantidad,2)) as TotalCosto, margen, total_precioneto as TotalPNeto '
                 +'from ventahist_eventos where id_familia <> 0 '
                 +FiltroFechaEventos
                 +FiltroEventosProd
                 +FiltroEventosFam
                 +FiltroEventosCI
                 +FiltroPeriodoEventos
                 +' group by id_familia, nombre_familia, id_producto, nombre_producto, preciounit, '
                 +'precioneto, costo, margen, total_precioneto '
                 +'order by familia,producto ';

          end
          else
          if rdb_eventos.Checked then begin

             s := 'select id_familia as CodFamilia, nombre_familia as familia, id_producto, nombre_producto as producto, '
                 +'sum(cantidad) as cantidad, preciounit, ROUND(precioneto,2) as PNeto, sum(ROUND(PrecioUnit*cantidad,2)) Total, '
                 +'costo, SUM(ROUND(costo*cantidad,2)) as TotalCosto, margen, total_precioneto as TotalPNeto '
                 +'from ventahist_eventos where id_familia <> 0 '
                 +FiltroFechaEventos
                 +FiltroEventosProd
                 +FiltroEventosFam
                 +FiltroEventosCI
                 +FiltroPeriodoEventos
                 +' group by id_familia, nombre_familia, id_producto, nombre_producto, preciounit, '
                 +'precioneto, costo, margen, total_precioneto '
                 +'order by familia,producto ';

          end
          else
          if rdb_restaurante.Checked then begin

             s := 'SELECT f.id_familia CodFamilia,f.descripcion familia, v.id_producto,p.descripcion producto, '
                 +'sum(cantidad) cantidad, PrecioUnit, ROUND(preciounit/'+FloatToStr(IVA)+',2) as PNeto, '
                 +'sum(ROUND(PrecioUnit*cantidad,2)) Total, v.costo, SUM(ROUND(v.costo*cantidad,2)) as TotalCosto, '
                 +'(sum(ROUND(preciounit/'+FloatToStr(IVA)+',2)*Cantidad)-sum(ROUND(v.costo*cantidad,2))) as margen, '
                 +'ROUND(preciounit/'+FloatToStr(IVA)+',2)*sum(cantidad) as TotalPNeto '
                 +'FROM Familia f, ventahist v, Producto p '
                 +'WHERE  v.id_producto = p.id_producto and p.id_familia = f.id_familia and v.id_producto = p.id_producto '
                 +'and f.exenta=0 '
                 +check3
                 +check5
                 +CHECK1
                 +check2+' '
                 +scbci+' '
                 +scboper
                 +Tipo_venta
                 +FiltroGrupoMayor
                 +FiltroPeriodo
                 +' group by f.id_familia,f.descripcion,v.id_producto,p.descripcion,PrecioUnit,v.costo '
                 +' UNION ALL '
                 +'SELECT f.id_familia CodFamilia,f.descripcion familia, v.id_producto,p.descripcion producto, '
                 +'sum(cantidad) cantidad, PrecioUnit, preciounit as PNeto, '
                 +'sum(PrecioUnit*cantidad) Total, v.costo, SUM(ROUND(v.costo*cantidad,2)) as TotalCosto, '
                 +'(sum(ROUND(preciounit,2)*Cantidad)-sum(ROUND(v.costo*cantidad,2))) as margen, '
                 +'ROUND(preciounit,2)*sum(cantidad) as TotalPNeto '
                 +'FROM Familia f, ventahist v, Producto p '
                 +'WHERE  v.id_producto = p.id_producto and p.id_familia = f.id_familia and v.id_producto = p.id_producto '
                 +'and f.exenta=1 '
                 +check3
                 +check5
                 +CHECK1
                 +check2+' '
                 +scbci+' '
                 +scboper
                 +Tipo_venta
                 +FiltroGrupoMayor
                 +FiltroPeriodo
                 +' group by f.id_familia,f.descripcion,v.id_producto,p.descripcion,PrecioUnit,v.costo '
                 +'order by familia,producto ';

          end;

          FrmRptVtaFamilia.Query1.SQL.Clear;

          FrmRptVtaFamilia.Query1.SQL.add(s);

       end;

       if rb_Venta.Checked then begin

          if rdb_todos.Checked then begin

             s := 'SELECT f.id_familia CodFamilia,f.descripcion familia, v.id_producto,p.descripcion producto, '
                 +'sum(cantidad) cantidad, PrecioUnit, ROUND(preciounit/'+FloatToStr(IVA)+',2) as PNeto, '
                 +'sum(ROUND(PrecioUnit*cantidad,2)) Total, v.costo, SUM(ROUND(v.costo*cantidad,2)) as TotalCosto, '
                 +'(sum(ROUND(preciounit/'+FloatToStr(IVA)+',2)*Cantidad)-sum(ROUND(v.costo*cantidad,2))) as margen, '
                 +'ROUND(preciounit/'+FloatToStr(IVA)+',2)*sum(cantidad) as TotalPNeto '
                 +'FROM Familia f, ventahist v, Producto p '
                 +'WHERE  v.id_producto = p.id_producto and p.id_familia = f.id_familia and v.id_producto = p.id_producto '
                 +'and f.exenta=0 '
                 +check3
                 +check5
                 +CHECK1
                 +check2+' '
                 +scbci+' '
                 +scboper
                 +Tipo_Venta
                 +FiltroGrupoMayor
                 +FiltroPeriodo
                 +' group by f.id_familia,f.descripcion,v.id_producto,p.descripcion,PrecioUnit,v.costo '
                 +' UNION ALL '
                 +'SELECT f.id_familia CodFamilia,f.descripcion familia, v.id_producto,p.descripcion producto, '
                 +'sum(cantidad) cantidad, PrecioUnit, preciounit as PNeto, '
                 +'sum(PrecioUnit*cantidad) Total, v.costo, SUM(ROUND(v.costo*cantidad,2)) as TotalCosto, '
                 +'(sum(ROUND(preciounit,2)*Cantidad)-sum(ROUND(v.costo*cantidad,2))) as margen, '
                 +'ROUND(preciounit,2)*sum(cantidad) as TotalPNeto '
                 +'FROM Familia f, ventahist v, Producto p '
                 +'WHERE  v.id_producto = p.id_producto and p.id_familia = f.id_familia and v.id_producto = p.id_producto '
                 +'and f.exenta=1 '
                 +check3
                 +check5
                 +CHECK1
                 +check2+' '
                 +scbci+' '
                 +scboper
                 +Tipo_Venta
                 +FiltroGrupoMayor
                 +FiltroPeriodo
                 +' group by f.id_familia,f.descripcion,v.id_producto,p.descripcion,PrecioUnit,v.costo  '
                 {
                    tabla nueva eventos
                    10/09/2021
                 }
                 +'UNION ALL '
                 +'select id_familia as CodFamilia, nombre_familia as familia, id_producto, nombre_producto as producto, '
                 +'sum(cantidad) as cantidad, preciounit, ROUND(precioneto,2) as PNeto, sum(ROUND(PrecioUnit*cantidad,2)) Total, '
                 +'costo, SUM(ROUND(costo*cantidad,2)) as TotalCosto, margen, total_precioneto as TotalPNeto '
                 +'from ventahist_eventos where id_familia <> 0 '
                 +FiltroFechaEventos
                 +FiltroEventosProd
                 +FiltroEventosFam
                 +FiltroEventosCI
                 +FiltroPeriodoEventos
                 +' group by id_familia, nombre_familia, id_producto, nombre_producto, preciounit, '
                 +'precioneto, costo, margen, total_precioneto '
                 +'order by Total desc, cantidad desc';

          end
          else
          if rdb_eventos.Checked then begin

             s := 'select id_familia as CodFamilia, nombre_familia as familia, id_producto, nombre_producto as producto, '
                 +'sum(cantidad) as cantidad, preciounit, ROUND(precioneto,2) as PNeto, sum(ROUND(PrecioUnit*cantidad,2)) Total, '
                 +'costo, SUM(ROUND(costo*cantidad,2)) as TotalCosto, margen, total_precioneto as TotalPNeto '
                 +'from ventahist_eventos where id_familia <> 0 '
                 +FiltroFechaEventos
                 +FiltroEventosProd
                 +FiltroEventosFam
                 +FiltroEventosCI
                 +FiltroPeriodoEventos
                 +' group by id_familia, nombre_familia, id_producto, nombre_producto, preciounit, '
                 +'precioneto, costo, margen, total_precioneto '
                 +'order by Total desc, cantidad desc';

          end
          else
          if rdb_restaurante.Checked then begin

             s := 'SELECT f.id_familia CodFamilia,f.descripcion familia, v.id_producto,p.descripcion producto, '
                 +'sum(cantidad) cantidad, PrecioUnit, ROUND(preciounit/'+FloatToStr(IVA)+',2) as PNeto, '
                 +'sum(ROUND(PrecioUnit*cantidad,2)) Total, v.costo, SUM(ROUND(v.costo*cantidad,2)) as TotalCosto, '
                 +'(sum(ROUND(preciounit/'+FloatToStr(IVA)+',2)*Cantidad)-sum(ROUND(v.costo*cantidad,2))) as margen, '
                 +'ROUND(preciounit/'+FloatToStr(IVA)+',2)*sum(cantidad) as TotalPNeto '
                 +'FROM Familia f, ventahist v, Producto p '
                 +'WHERE  v.id_producto = p.id_producto and p.id_familia = f.id_familia and v.id_producto = p.id_producto '
                 +'and f.exenta=0 '
                 +check3
                 +check5
                 +CHECK1
                 +check2+' '
                 +scbci+' '
                 +scboper
                 +Tipo_Venta
                 +FiltroGrupoMayor
                 +FiltroPeriodo
                 +' group by f.id_familia,f.descripcion,v.id_producto,p.descripcion,PrecioUnit,v.costo '
                 +' UNION ALL '
                 +'SELECT f.id_familia CodFamilia,f.descripcion familia, v.id_producto,p.descripcion producto, '
                 +'sum(cantidad) cantidad, PrecioUnit, preciounit as PNeto, '
                 +'sum(PrecioUnit*cantidad) Total, v.costo, SUM(ROUND(v.costo*cantidad,2)) as TotalCosto, '
                 +'(sum(ROUND(preciounit,2)*Cantidad)-sum(ROUND(v.costo*cantidad,2))) as margen, '
                 +'ROUND(preciounit,2)*sum(cantidad) as TotalPNeto '
                 +'FROM Familia f, ventahist v, Producto p '
                 +'WHERE  v.id_producto = p.id_producto and p.id_familia = f.id_familia and v.id_producto = p.id_producto '
                 +'and f.exenta=1 '
                 +check3
                 +check5
                 +CHECK1
                 +check2+' '
                 +scbci+' '
                 +scboper
                 +Tipo_Venta
                 +FiltroGrupoMayor
                 +FiltroPeriodo
                 +' group by f.id_familia,f.descripcion,v.id_producto,p.descripcion,PrecioUnit,v.costo  '
                 +'order by Total desc, cantidad desc';

          end;

          FrmRptVtaFamilia.Query1.SQL.Clear;

          FrmRptVtaFamilia.Query1.SQL.add(s);

       end;

       if rb_Cantidad.Checked then begin

          if rdb_todos.Checked then begin

             s := 'SELECT f.id_familia CodFamilia,f.descripcion familia, v.id_producto,p.descripcion producto, '
                 +'sum(cantidad) cantidad, PrecioUnit, ROUND(preciounit/'+FloatToStr(IVA)+',2) as PNeto, '
                 +'sum(ROUND(PrecioUnit*cantidad,2)) Total, v.costo, SUM(ROUND(v.costo*cantidad,2)) as TotalCosto, '
                 +'(sum(ROUND(preciounit/'+FloatToStr(IVA)+',2)*Cantidad)-sum(ROUND(v.costo*cantidad,2))) as margen, '
                 +'ROUND(preciounit/'+FloatToStr(IVA)+',2)*sum(cantidad) as TotalPNeto '
                 +'FROM Familia f, ventahist v, Producto p '
                 +'WHERE  v.id_producto = p.id_producto and p.id_familia = f.id_familia and v.id_producto = p.id_producto '
                 +'and f.exenta=0 '
                 +check3
                 +check5
                 +CHECK1
                 +check2+' '
                 +scbci+' '
                 +scboper
                 +Tipo_Venta
                 +FiltroGrupoMayor
                 +FiltroPeriodo
                 +' group by f.id_familia,f.descripcion,v.id_producto,p.descripcion,PrecioUnit,v.costo '
                 +' UNION ALL '
                 +'SELECT f.id_familia CodFamilia,f.descripcion familia, v.id_producto,p.descripcion producto, '
                 +'sum(cantidad) cantidad, PrecioUnit, preciounit as PNeto, '
                 +'sum(PrecioUnit*cantidad) Total, v.costo, SUM(ROUND(v.costo*cantidad,2)) as TotalCosto, '
                 +'(sum(ROUND(preciounit,2)*Cantidad)-sum(ROUND(v.costo*cantidad,2))) as margen, '
                 +'ROUND(preciounit,2)*sum(cantidad) as TotalPNeto '
                 +'FROM Familia f, ventahist v, Producto p '
                 +'WHERE  v.id_producto = p.id_producto and p.id_familia = f.id_familia and v.id_producto = p.id_producto '
                 +'and f.exenta=1 '
                 +check3
                 +check5
                 +CHECK1
                 +check2+' '
                 +scbci+' '
                 +scboper
                 +Tipo_Venta
                 +FiltroGrupoMayor
                 +FiltroPeriodo
                 +' group by f.id_familia,f.descripcion,v.id_producto,p.descripcion,PrecioUnit,v.costo '
                 {
                    tabla nueva eventos
                    10/09/2021
                 }
                 +'UNION ALL '
                 +'select id_familia as CodFamilia, nombre_familia as familia, id_producto, nombre_producto as producto, '
                 +'sum(cantidad) as cantidad, preciounit, ROUND(precioneto,2) as PNeto, sum(ROUND(PrecioUnit*cantidad,2)) Total, '
                 +'costo, SUM(ROUND(costo*cantidad,2)) as TotalCosto, margen, total_precioneto as TotalPNeto '
                 +'from ventahist_eventos where id_familia <> 0 '
                 +FiltroFechaEventos
                 +FiltroEventosProd
                 +FiltroEventosFam
                 +FiltroEventosCI
                 +FiltroPeriodoEventos
                 +' group by id_familia, nombre_familia, id_producto, nombre_producto, preciounit, '
                 +'precioneto, costo, margen, total_precioneto '
                 +'order by cantidad desc, Total ';

          end
          else
          if rdb_eventos.Checked then begin

             s := 'select id_familia as CodFamilia, nombre_familia as familia, id_producto, nombre_producto as producto, '
                 +'sum(cantidad) as cantidad, preciounit, ROUND(precioneto,2) as PNeto, sum(ROUND(PrecioUnit*cantidad,2)) Total, '
                 +'costo, SUM(ROUND(costo*cantidad,2)) as TotalCosto, margen, total_precioneto as TotalPNeto '
                 +'from ventahist_eventos where id_familia <> 0 '
                 +FiltroFechaEventos
                 +FiltroEventosProd
                 +FiltroEventosFam
                 +FiltroEventosCI
                 +FiltroPeriodoEventos
                 +' group by id_familia, nombre_familia, id_producto, nombre_producto, preciounit, '
                 +'precioneto, costo, margen, total_precioneto '
                 +'order by cantidad desc, Total ';

          end
          else
          if rdb_restaurante.Checked then begin

             s := 'SELECT f.id_familia CodFamilia,f.descripcion familia, v.id_producto,p.descripcion producto, '
                 +'sum(cantidad) cantidad, PrecioUnit, ROUND(preciounit/'+FloatToStr(IVA)+',2) as PNeto, '
                 +'sum(ROUND(PrecioUnit*cantidad,2)) Total, v.costo, SUM(ROUND(v.costo*cantidad,2)) as TotalCosto, '
                 +'(sum(ROUND(preciounit/'+FloatToStr(IVA)+',2)*Cantidad)-sum(ROUND(v.costo*cantidad,2))) as margen, '
                 +'ROUND(preciounit/'+FloatToStr(IVA)+',2)*sum(cantidad) as TotalPNeto '
                 +'FROM Familia f, ventahist v, Producto p '
                 +'WHERE  v.id_producto = p.id_producto and p.id_familia = f.id_familia and v.id_producto = p.id_producto '
                 +'and f.exenta=0 '
                 +check3
                 +check5
                 +CHECK1
                 +check2+' '
                 +scbci+' '
                 +scboper
                 +Tipo_Venta
                 +FiltroGrupoMayor
                 +FiltroPeriodo
                 +' group by f.id_familia,f.descripcion,v.id_producto,p.descripcion,PrecioUnit,v.costo '
                 +' UNION ALL '
                 +'SELECT f.id_familia CodFamilia,f.descripcion familia, v.id_producto,p.descripcion producto, '
                 +'sum(cantidad) cantidad, PrecioUnit, preciounit as PNeto, '
                 +'sum(PrecioUnit*cantidad) Total, v.costo, SUM(ROUND(v.costo*cantidad,2)) as TotalCosto, '
                 +'(sum(ROUND(preciounit,2)*Cantidad)-sum(ROUND(v.costo*cantidad,2))) as margen, '
                 +'ROUND(preciounit,2)*sum(cantidad) as TotalPNeto '
                 +'FROM Familia f, ventahist v, Producto p '
                 +'WHERE  v.id_producto = p.id_producto and p.id_familia = f.id_familia and v.id_producto = p.id_producto '
                 +'and f.exenta=1 '
                 +check3
                 +check5
                 +CHECK1
                 +check2+' '
                 +scbci+' '
                 +scboper
                 +Tipo_Venta
                 +FiltroGrupoMayor
                 +FiltroPeriodo
                 +' group by f.id_familia,f.descripcion,v.id_producto,p.descripcion,PrecioUnit,v.costo '
                 +'order by cantidad desc, Total ';

          end;

          FrmRptVtaFamilia.Query1.SQL.Clear;

          FrmRptVtaFamilia.Query1.SQL.add(s);

       end;

       if rdb_todos.Checked then begin

          if chk_periodo.Checked then

             s := 'select ISNULL(SUM(v.cantidad*v.costo),1)+ISNULL((select sum(total_costo) as costoeventos '
                 +'from ventahist_eventos where id_familia <> 0 '
                 +FiltroPeriodoEventos
                 +'),0) '
                 +'AS totalcosto from ventahist v, producto p '
                 +'where v.id_producto=p.id_producto and v.id_periodo='+Txt_NumPeriodo.Text

          else

             s := 'select ISNULL(SUM(v.cantidad*v.costo),1)+ISNULL((select sum(total_costo) as costoeventos '
                 +'from ventahist_eventos where fecha>='''+FechaBD(desde.date)+''' and fecha<='''+FechaBD(hasta.date)+'''),0) '
                 +'AS totalcosto from ventahist v, producto p '
                 +'where v.id_producto=p.id_producto and v.fecha>='''+FechaBD(desde.date)+''' and v.fecha<='''+FechaBD(hasta.date)+''' ';

       end
       else
       if rdb_eventos.Checked then begin

          if chk_periodo.Checked then

             s := 'select sum(total_costo) as totalcosto from ventahist_eventos '
                 +'where id_familia <> 0 '
                 +FiltroPeriodoEventos

          else

             s := 'select sum(total_costo) as totalcosto from ventahist_eventos '
                 +'where fecha>='''+FechaBD(desde.date)+''' and fecha<='''+FechaBD(hasta.date)+''' ';

       end
       else
       if rdb_restaurante.Checked then begin

          if chk_periodo.Checked then

             s := 'select ISNULL(SUM(v.cantidad*v.costo),1) as totalcosto from ventahist v, producto p '
                 +'where v.id_producto=p.id_producto and v.id_periodo='+Txt_NumPeriodo.Text

          else

             s := 'select ISNULL(SUM(v.cantidad*v.costo),1) as totalcosto from ventahist v, producto p '
                 +'where v.id_producto=p.id_producto and v.fecha>='''+FechaBD(desde.date)+''' and v.fecha<='''+FechaBD(hasta.date)+''' ';

       end;

       FrmRptVtaFamilia.Query3.SQL.Clear;
       FrmRptVtaFamilia.Query3.SQL.Add(s);

    end;

    s := FrmRptVtaFamilia.Query1.sql.text;
    s := FrmRptVtaFamilia.Query2.sql.text;
    s := FrmRptVtaFamilia.query3.sql.text;

    FrmRptVtaFamilia.Query1.open;
    FrmRptVtaFamilia.Query2.open;
    FrmRptVtaFamilia.Query3.Open;

    if   FrmRptVtaFamilia.Query1.EOF
    then showmessage('No se puede encontrar información para el criterio seleccionado ')
    else begin

       if chk_excel.Checked then begin

          s := 'select nombre, direccion, telefono from conf_sistema';
          PQueryADO(ModuloBD.Q1,s,'o','seleccionando datos del local');

          NombreLocal    := ModuloBD.Q1.fieldbyname('nombre').asstring;
          DireccionLocal := ModuloBD.Q1.fieldbyname('direccion').asstring;
          TelefonoLocal  := ModuloBD.Q1.fieldbyname('telefono').asstring;

          ModuloBD.Q1.Close;
          ModuloBD.Q1.SQL.Clear;
          ModuloBD.Q1.SQL.Add(FrmRptVtaFamilia.Query1.sql.text);
          ModuloBD.Q1.Open;

          ModuloBD.SS_Query1.Close;
          ModuloBD.SS_Query1.SQL.Clear;
          ModuloBD.SS_Query1.SQL.Add(FrmRptVtaFamilia.Query2.SQL.Text);
          ModuloBD.SS_Query1.Open;

          TotalVenta := ModuloBD.SS_Query1.FieldByName('Total').AsFloat;

          ModuloBD.SS_Query2.Close;
          ModuloBD.SS_Query2.SQL.Clear;
          ModuloBD.SS_Query2.SQL.Add(FrmRptVtaFamilia.query3.SQL.Text);
          ModuloBD.SS_Query2.Open;

          TotalCosto := ModuloBD.SS_Query2.FieldByName('totalcosto').AsFloat;

          FormatSettings.ShortDateFormat := 'yyyymmdd';

          Fechas := DatetoStr(Desde.DateTime)+'_'+DatetoStr(Hasta.DateTime);

          SaveDialog1.FileName := 'Venta_Familia'+Fechas+'.xls';

          if SaveDialog1.Execute then begin

             DestinoFile   := SaveDialog1.FileName;
             GeneroArchivo := True;

          end
          else GeneroArchivo:=False;

          if GeneroArchivo then begin

             FormatSettings.ShortDateFormat := 'dd-mm-yyyy';

             Fechas := DatetoStr(Desde.DateTime)+' al '+DatetoStr(Hasta.DateTime);

             // Abrimos excel
             Excel2.Connect;

             // Creamos un nuevo libro con tres hojas (predeterminado)
             Excel2.Workbooks.Add( NULL, 0 );

             {
               Con esto oculto el archivo que se esta generando
               01/04/2020
               by A.N.
             }
             Excel2.Visible[0] := False;

             // Apuntamos a la primera hoja y le cambiamos el nombre
             Hoja      := Excel2.Worksheets.Item[1] as _WorkSheet;
             Hoja.Name := 'Venta Familia';

             //Generar el encabezado del archivo excel y determino propiedades gráficas
             Hoja.Cells.Item[1, 1]                := NombreLocal;
             Hoja.Range['A1','B1'].MergeCells     := True;
             Hoja.Range['A1','B1'].Font.Bold      := True;
             Hoja.Range['A1','B1'].Font.Color     := clBlack;
             Hoja.Range['A1','B1'].Borders.Color  := clBlack;
             Hoja.Range['A1','B1'].Interior.Color := clMoneyGreen;//clLime;

             Hoja.Cells.Item[2, 1]                := 'Dirección: '+DireccionLocal;
             Hoja.Range['A2','B2'].MergeCells     := True;
             Hoja.Range['A2','B2'].Font.Bold      := True;
             Hoja.Range['A2','B2'].Font.Color     := clBlack;
             Hoja.Range['A2','B2'].Borders.Color  := clBlack;
             Hoja.Range['A2','B2'].Interior.Color := clMoneyGreen;

             Hoja.Cells.Item[3, 1]                := 'Telefono: '+TelefonoLocal;
             Hoja.Range['A3','B3'].MergeCells     := True;
             Hoja.Range['A3','B3'].Font.Bold      := True;
             Hoja.Range['A3','B3'].Font.Color     := clBlack;
             Hoja.Range['A3','B3'].Borders.Color  := clBlack;
             Hoja.Range['A3','B3'].Interior.Color := clMoneyGreen;

             Hoja.Cells.Item[4, 1]                := 'Fecha: '+Fechas;
             Hoja.Range['A4','B4'].MergeCells     := True;
             Hoja.Range['A4','B4'].Font.Bold      := True;
             Hoja.Range['A4','B4'].Font.Color     := clBlack;
             Hoja.Range['A4','B4'].Borders.Color  := clBlack;
             Hoja.Range['A4','B4'].Interior.Color := clMoneyGreen;

             //TITULO DEL REPORTE
             Hoja.Cells.Item[6, 1]                     := 'VENTA POR FAMILIA';
             Hoja.Range['A6','K6'].Font.Bold           := True;
             Hoja.Range['A6','K6'].Font.Color          := clBlack;
             Hoja.Range['A6','K6'].MergeCells          := True;
             Hoja.Range['A6','K6'].Borders.Color       := clBlack;
             Hoja.Range['A6','K6'].Interior.Color      := clMoneyGreen;
             Hoja.Range['A6','K6'].HorizontalAlignment := xlCenter;

             //ENCABEZADOS DE LOS DATOS
             Hoja.Cells.Item[7, 1]                     := 'Familia';
             Hoja.Range['A7','A7'].Font.Bold           := True;
             Hoja.Range['A7','A7'].Font.Color          := clBlack;
             Hoja.Range['A7','A7'].Borders.Color       := clBlack;
             Hoja.Range['A7','A7'].Interior.Color      := clMoneyGreen;
             Hoja.Range['A7','A7'].HorizontalAlignment := xlCenter;

             Hoja.Cells.Item[7, 2]                     := 'Código';
             Hoja.Range['B7','B7'].Font.Bold           := True;
             Hoja.Range['B7','B7'].Font.Color          := clBlack;
             Hoja.Range['B7','B7'].Borders.Color       := clBlack;
             Hoja.Range['B7','B7'].Interior.Color      := clMoneyGreen;
             Hoja.Range['B7','B7'].HorizontalAlignment := xlCenter;
             Hoja.Range['B7','B7'].WrapText            := True;

             Hoja.Cells.Item[7, 3]                     := 'Nombre Producto';
             Hoja.Range['C7','C7'].Font.Bold           := True;
             Hoja.Range['C7','C7'].Font.Color          := clBlack;
             Hoja.Range['C7','C7'].Borders.Color       := clBlack;
             Hoja.Range['C7','C7'].Interior.Color      := clMoneyGreen;
             Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;

             Hoja.Cells.Item[7, 4]                     := 'Costo';
             Hoja.Range['D7','D7'].Font.Bold           := True;
             Hoja.Range['D7','D7'].Font.Color          := clBlack;
             Hoja.Range['D7','D7'].Borders.Color       := clBlack;
             Hoja.Range['D7','D7'].Interior.Color      := clMoneyGreen;
             Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;
             Hoja.Range['D7','D7'].WrapText            := True;

             Hoja.Cells.Item[7, 5]                     := 'Unidades Vendidas';
             Hoja.Range['E7','E7'].Font.Bold           := True;
             Hoja.Range['E7','E7'].Font.Color          := clBlack;
             Hoja.Range['E7','E7'].Borders.Color       := clBlack;
             Hoja.Range['E7','E7'].Interior.Color      := clMoneyGreen;
             Hoja.Range['E7','E7'].HorizontalAlignment := xlCenter;
             Hoja.Range['E7','E7'].WrapText            := True;

             Hoja.Cells.Item[7, 6]                     := 'Precio Unitario';
             Hoja.Range['F7','F7'].Font.Bold           := True;
             Hoja.Range['F7','F7'].Font.Color          := clBlack;
             Hoja.Range['F7','F7'].Borders.Color       := clBlack;
             Hoja.Range['F7','F7'].Interior.Color      := clMoneyGreen;
             Hoja.Range['F7','F7'].HorizontalAlignment := xlCenter;
             Hoja.Range['F7','F7'].WrapText            := True;

             Hoja.Cells.Item[7, 7]                     := 'Total Costo';
             Hoja.Range['G7','G7'].Font.Bold           := True;
             Hoja.Range['G7','G7'].Font.Color          := clBlack;
             Hoja.Range['G7','G7'].Borders.Color       := clBlack;
             Hoja.Range['G7','G7'].Interior.Color      := clMoneyGreen;
             Hoja.Range['G7','G7'].HorizontalAlignment := xlCenter;

             Hoja.Cells.Item[7, 8]                     := 'Total Venta';
             Hoja.Range['H7','H7'].Font.Bold           := True;
             Hoja.Range['H7','H7'].Font.Color          := clBlack;
             Hoja.Range['H7','H7'].Borders.Color       := clBlack;
             Hoja.Range['H7','H7'].Interior.Color      := clMoneyGreen;
             Hoja.Range['H7','H7'].HorizontalAlignment := xlCenter;
             Hoja.Range['H7','H7'].WrapText            := True;

             Hoja.Cells.Item[7, 9]                     := 'Margen';
             Hoja.Range['I7','I7'].Font.Bold           := True;
             Hoja.Range['I7','I7'].Font.Color          := clBlack;
             Hoja.Range['I7','I7'].Borders.Color       := clBlack;
             Hoja.Range['I7','I7'].Interior.Color      := clMoneyGreen;
             Hoja.Range['I7','I7'].HorizontalAlignment := xlCenter;
             Hoja.Range['I7','I7'].WrapText            := True;

             Hoja.Cells.Item[7, 10]                    := '% Venta Total';
             Hoja.Range['J7','J7'].Font.Bold           := True;
             Hoja.Range['J7','J7'].Font.Color          := clBlack;
             Hoja.Range['J7','J7'].Borders.Color       := clBlack;
             Hoja.Range['J7','J7'].Interior.Color      := clMoneyGreen;
             Hoja.Range['J7','J7'].HorizontalAlignment := xlCenter;
             Hoja.Range['J7','J7'].WrapText            := True;

             Hoja.Cells.Item[7, 11]                    := '% Venta Costo';
             Hoja.Range['K7','K7'].Font.Bold           := True;
             Hoja.Range['K7','K7'].Font.Color          := clBlack;
             Hoja.Range['K7','K7'].Borders.Color       := clBlack;
             Hoja.Range['K7','K7'].Interior.Color      := clMoneyGreen;
             Hoja.Range['K7','K7'].HorizontalAlignment := xlCenter;
             Hoja.Range['K7','K7'].WrapText            := True;


             //Determinamos los anchos de columnas
             Hoja.Range['A1','A1'].ColumnWidth := 40; {1}
             Hoja.Range['B1','B1'].ColumnWidth := 10; {2}
             Hoja.Range['C1','C1'].ColumnWidth := 44; {3}
             Hoja.Range['D1','D1'].ColumnWidth := 12; {4}
             Hoja.Range['E1','E1'].ColumnWidth := 10; {5}
             Hoja.Range['F1','F1'].ColumnWidth := 12; {6}
             Hoja.Range['G1','G1'].ColumnWidth := 12; {7}
             Hoja.Range['H1','H1'].ColumnWidth := 12; {8}
             Hoja.Range['I1','I1'].ColumnWidth := 12; {9}
             Hoja.Range['J1','J1'].ColumnWidth := 13; {10}
             Hoja.Range['K1','K1'].ColumnWidth := 13; {11}

             Fila := 8;

             NombreFamilia    := ModuloBD.Q1.FieldByName('familia').AsString;
             SumaCostos       := 0;
             SumaCantVenta    := 0;
             SumaTotalCosto   := 0;
             SumaTotalVenta   := 0;
             SumaPorcentVenta := 0;
             SumaPorcentCosto := 0;
             SumaMargen       := 0;
             SumaTotalNeto    := 0;

             TotalFinalCosto        := 0;
             TotalFinalCantVenta    := 0;
             TotalFinalTotCosto     := 0;
             TotalFinalTotVenta     := 0;
             TotalFinalPorcentVenta := 0;
             TotalFinalPorcentCosto := 0;
             TotalMargen            := 0;
             TotslPNeto             := 0;

             while not(ModuloBD.Q1.Eof) do begin

                if   NombreFamilia <> ModuloBD.Q1.FieldByName('familia').AsString
                then NombreFamilia := ModuloBD.Q1.FieldByName('familia').AsString;

                if   (fila mod 2) = 0
                then color := clWhite
                else color := clSilver;

                CostoCIVA := ModuloBD.Q1.FieldByName('costo').AsFloat;

                TotalCostoProducto := ModuloBD.Q1.FieldByName('cantidad').AsFloat*CostoCIVA;
                TotalVentaProducto := ModuloBD.Q1.FieldByName('total').AsFloat;

                PorcenVtaTotal := TotalVentaProducto/TotalVenta*100;

                if   TotalCosto > 0
                then PorcenCostoTotal:=TotalCostoProducto/TotalCosto*100
                else PorcenCostoTotal:=0;

                SumaTotalNeto := ModuloBD.Q1.FieldByName('TotalPNeto').AsFloat+SumaTotalNeto;
                TotalMargen   := (ModuloBD.Q1.FieldByName('PrecioUnit').AsFloat*ModuloBD.Q1.FieldByName('cantidad').AsFloat)
                                 -TotalCostoProducto;

                SumaCostos       := CostoCIVA+SumaCostos;
                SumaCantVenta    := ModuloBD.Q1.FieldByName('cantidad').AsFloat+SumaCantVenta;
                SumaTotalCosto   := TotalCostoProducto+SumaTotalCosto;
                SumaTotalVenta   := TotalVentaProducto+SumaTotalVenta;
                SumaPorcentVenta := PorcenVtaTotal+SumaPorcentVenta;
                SumaPorcentCosto := PorcenCostoTotal+SumaPorcentCosto;

                if   TotalVentaProducto > 0
                then PorcenMargen:=(TotalMargen*100)/TotalVentaProducto
                else PorcenMargen:=0;

                SumaMargen := SumaMargen+TotalMargen;

                Hoja.Cells.Item[fila, 1] := NombreFamilia;
                Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

                Hoja.Cells.Item[fila, 2] := ModuloBD.Q1.FieldByName('id_producto').AsString;
                Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

                Hoja.Cells.Item[fila, 3] := ModuloBD.Q1.FieldByName('producto').AsString;
                Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

                Hoja.Cells.Item[fila, 4] := Format('%12.2f', [CostoCIVA]);
                Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

                Hoja.Cells.Item[fila, 5] := ModuloBD.Q1.FieldByName('cantidad').AsString;
                Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

                Hoja.Cells.Item[fila, 6] := ModuloBD.Q1.FieldByName('PrecioUnit').AsString;
                Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

                Hoja.Cells.Item[fila, 7] := Format('%12.2f', [TotalCostoProducto]);
                Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

                Hoja.Cells.Item[fila, 8] := Format('%12.2f', [TotalVentaProducto]);
                Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;

                Hoja.Cells.Item[fila, 9] := Format('%12.2f', [TotalMargen]);
                Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;

                Hoja.Cells.Item[fila, 10] := Format('%12.2f', [PorcenVtaTotal])+'%';
                Hoja.Range['J'+inttostr(fila),'J'+inttostr(fila)].Interior.Color := color;

                Hoja.Cells.Item[fila, 11] := Format('%12.2f', [PorcenCostoTotal])+'%';
                Hoja.Range['K'+inttostr(fila),'K'+inttostr(fila)].Interior.Color := color;


                ModuloBD.Q1.Next;

                Fila := Fila+1;

             end;

             TotalFinalCosto        := SumaCostos+TotalFinalCosto;
             TotalFinalCantVenta    := SumaCantVenta+TotalFinalCantVenta;
             TotalFinalTotCosto     := SumaTotalCosto+TotalFinalTotCosto;
             TotalFinalTotVenta     := SumaTotalVenta+TotalFinalTotVenta;
             TotalFinalPorcentVenta := SumaPorcentVenta+TotalFinalPorcentVenta;
             TotalFinalPorcentCosto := SumaPorcentCosto+TotalFinalPorcentCosto;
             TotslPNeto             := SumaTotalNeto+TotslPNeto;


             Hoja.Cells.Item[fila, 1]  := 'TOTALES';
             Hoja.Cells.Item[fila, 4]  := Format('%12.2f', [TotalFinalCosto]);
             Hoja.Cells.Item[fila, 5]  := Format('%12.2f', [TotalFinalCantVenta]);
             Hoja.Cells.Item[fila, 7]  := Format('%12.2f', [TotalFinalTotCosto]);
             Hoja.Cells.Item[fila, 8]  := Format('%12.2f', [TotalFinalTotVenta]);
             Hoja.Cells.Item[fila, 9]  := Format('%12.2f', [SumaMargen]);
             Hoja.Cells.Item[fila, 10] := Format('%12.2f', [TotalFinalPorcentVenta]);
             Hoja.Cells.Item[fila, 11] := Format('%12.2f', [TotalFinalPorcentCosto]);

             Excel2.ActiveWorkbook.SaveAs( DestinoFile,
                                           EmptyParam, EmptyParam, EmptyParam,
                                           EmptyParam, EmptyParam, xlNoChange,
                                           EmptyParam, EmptyParam, EmptyParam,
                                           EmptyParam, 0);

             Excel2.Quit;

             Excel2.Disconnect;

          end;

       end;

       FrmRptvtafamilia.QuickRep1.Preview;

    end;

    FrmRptVtaFamilia.Query1.close;
    FrmRptVtaFamilia.Query2.close;

    FrmRptVtaFamilia.ADOTable1.close;

end;

procedure TFrmFiltroVta.Button2Click(Sender: TObject);
begin

   close;

end;

procedure TFrmFiltroVta.cbx_periodoClick(Sender: TObject);
begin

    Txt_NumPeriodo.Text:=IntToStr(cbx_periodo.KeyValue);

end;

procedure TFrmFiltroVta.checkbox1Click(Sender: TObject);
begin

   if   d=0
   then begin

      chk_subfamilia.Visible:=false;
      chk_subfamilia.Checked:=false;

      if   checkbox1.checked=true
      then familia.Enabled:=true
      else familia.Enabled:=false;

      checkbox4.checked:=false;

   end;

   QFamilia.close;

   QFamilia.active:=true;

end;

procedure TFrmFiltroVta.checkbox2Click(Sender: TObject);
begin

   if d=0
   then begin

      if   checkbox2.checked=true
      then producto.Enabled:=true
      else producto.Enabled:=false;

      checkbox4.checked:=false;

   end;

end;

procedure TFrmFiltroVta.checkbox3Click(Sender: TObject);
begin

   if   rbOnline.Checked
   then begin

      CheckBox3.Checked := false;
      CheckBox5.Checked := false;
      exit;

   end;

   if   d=0
   then begin

      if   checkbox3.checked
      then begin

         desde.enabled:=true;
         hasta.enabled:=true;

      end
      else
      begin

         desde.enabled:=false;
         hasta.enabled:=false;

      end;

      checkbox4.checked:=false;

   end;

end;

procedure TFrmFiltroVta.checkbox4Click(Sender: TObject);
begin

   if   d=4
   then begin

      CheckBox1.Checked := false;
      CheckBox2.Checked := false;
      CheckBox3.Checked := false;
      CheckBox5.Checked := false;

      Desde.Enabled := false;
      hasta.Enabled := false;

      familia.Enabled  := false;
      producto.Enabled := false;

   end;

end;

procedure TFrmFiltroVta.FormActivate(Sender: TObject);
begin

   d:=4;

   FrmRptVtaFamilia.ADOTable1.Open;

   FormatSettings.ShortDateFormat:='DD/MM/YYYY';

   desde.date:=FrmRptVtaFamilia.ADOTable1diafiscal.value;
   hasta.date:=FrmRptVtaFamilia.ADOTable1diafiscal.value;

   consulta:=FrmRptvtafamilia.Query2.sql.Text;

   delete(consulta,pos('where',consulta),length(consulta));

end;

procedure TFrmFiltroVta.CheckBox4MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=4;
end;

procedure TFrmFiltroVta.CheckBox5Click(Sender: TObject);
begin
  if checkbox5.Checked then
     cbx_turno.Enabled:=True
  else
     cbx_turno.Enabled:=False;
end;

procedure TFrmFiltroVta.CheckBox1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroVta.CheckBox2MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroVta.CheckBox3MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroVta.FormCreate(Sender: TObject);
begin
Application.CreateForm(TFrmRptVtaFamilia,FrmRptVtaFamilia);
llenarCombo(cbci,'Centro_ingreso','nombre');
end;

procedure TFrmFiltroVta.FormShow(Sender: TObject);
begin
     stg_listaprod.Cells[0,0]:='Producto';
     stg_listaprod.Cells[1,0]:='ID';

     stg_listaprod.ColWidths[0]:=250;
     stg_listaprod.ColWidths[1]:=-1;

     LimpiaGrilla;
end;

procedure TFrmFiltroVta.hastaExit(Sender: TObject);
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
   end;

end;

procedure TFrmFiltroVta.rbOnlineMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin

   checkbox3.checked:=false;
   CheckBox5.Checked:=false;

end;

procedure TFrmFiltroVta.ope_inactivosClick(Sender: TObject);
begin

   if ope_inactivos.checked
   then begin

      Qope.SQL.clear;
      Qope.SQL.add('select id_operador,nombre from operador order by nombre');
      Qope.open;

   end
   else
   begin

      Qope.SQL.clear;
      Qope.SQL.add('select id_operador,nombre from operador where activo=1 order by nombre');
      Qope.open;

   end;

end;


procedure TFrmFiltroVta.productoClick(Sender: TObject);
var

   Fila:TStringList;
   MaxFila:integer;

begin

   if chk_selec_multiple.Checked
   then begin

      if   RevisaRepetido(IntToStr(producto.KeyValue))
      then begin

         ShowMessage('Este producto, ya fue seleccionado');
         Exit;

      end;


      MaxFila := stg_listaprod.RowCount-1;
      Fila    := TStringList.Create;

      with Fila do begin

         Add(producto.Text);
         Add(IntToStr(producto.KeyValue));

      end;

      stg_listaprod.Rows[MaxFila] := Fila;

      stg_listaprod.RowCount := stg_listaprod.RowCount+1;

      Fila.Free;

   end;

end;

procedure TFrmFiltroVta.familiaClick(Sender: TObject);
var
   s:string;
begin

   s:='select * from familia where fambase = '+IntToStr(familia.keyvalue);
   PQueryADO(ModuloBD.qSS,s,'o','Buscando sub-familias');
   if not ModuloBD.qSS.Eof then
      chk_subfamilia.visible:=true
   else begin
      chk_subfamilia.Checked:=false;
      chk_subfamilia.Visible:=false;
   end;

end;



procedure TFrmFiltroVta.chk_grupomayorClick(Sender: TObject);
begin

   if   chk_grupomayor.Checked
   then cbx_grupomayor.Enabled := True
   else cbx_grupomayor.Enabled := False;

end;

procedure TFrmFiltroVta.chk_periodoClick(Sender: TObject);
begin

   if chk_periodo.Checked then begin

      CheckBox3.Checked   := false;
      CheckBox3.Enabled   := False;
      desde.Enabled       := False;
      hasta.Enabled       := False;
      cbx_periodo.Enabled := True;

   end
   else begin

      CheckBox3.Enabled   := True;
      CheckBox3.Checked   := True;
      desde.Enabled       := True;
      hasta.Enabled       := True;
      cbx_periodo.Enabled := False;

   end;

end;

procedure TFrmFiltroVta.chk_selec_multipleClick(Sender: TObject);
begin

   if chk_selec_multiple.Checked then begin

      panel_listaprod.Enabled := True;
      Lbl_ListaProd.Enabled   := True;
      stg_listaprod.Enabled   := True;
      btn_elimina.Enabled     := True;

   end
   else begin

      panel_listaprod.Enabled := False;
      Lbl_ListaProd.Enabled   := False;
      stg_listaprod.Enabled   := False;
      btn_elimina.Enabled     := False;

   end;

end;

procedure TFrmFiltroVta.ckciClick(Sender: TObject);
begin

   if   Ckci.Checked
   then cbx_centroingreso.Enabled := True
   else cbx_centroingreso.Enabled := False;

end;

end.
