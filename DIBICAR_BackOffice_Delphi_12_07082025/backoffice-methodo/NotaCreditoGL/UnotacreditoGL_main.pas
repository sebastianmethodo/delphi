unit UnotacreditoGL_main;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids,  StdCtrls, Db, ExtCtrls, shared, AdvObj, BaseGrid,
  AdvGrid, AdvUtil;

type
  TfrmNotaCreditoGL_main = class(TForm)
    btn_abrir: TButton;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    RadioGroup1: TRadioGroup;
    chk_numero: TRadioButton;
    chk_cliente: TRadioButton;
    chk_fecha: TRadioButton;
    sg1: TAdvStringGrid;
    procedure FormShow(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure btn_abrirClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmNotaCreditoGL_main: TfrmNotaCreditoGL_main;

implementation

uses UnotacreditoGL, Main, DmBD;

{$R *.DFM}

procedure TfrmNotaCreditoGL_main.FormShow(Sender: TObject);
var s, orden:string;
    i:integer;
begin
  FormatSettings.DecimalSeparator:='.';
  FormatSettings.ThousandSeparator:=',';
  FormatSettings.ShortDateFormat:='yyyy-mm-dd';

  sg1.ColWidths[4]:=-1;
  for i:=1 to sg1.rowcount-1 do begin
    sg1.Cells[0,i]:='';
    sg1.Cells[1,i]:='';
    sg1.Cells[2,i]:='';
    sg1.Cells[3,i]:='';
    sg1.Cells[4,i]:='';
  end;

  sg1.RowCount:=2;


  if chk_numero.checked then
    orden := ' `NDOCTO` DESC,'
            +' `FECHA` DESC ';

  if chk_cliente.checked then
    orden := ' `NOMBRE` ASC,'
            +' `FECHA` DESC, '
            +' `NDOCTO` DESC ';

    if chk_fecha.checked then
    orden := ' `FECHA` DESC,'
            +' `NDOCTO` DESC ';



  s:='SELECT  top 100 '
    +' `docto_cliente`.`NDOCTO`,'
    +' `clientes`.`NOMBRE`,'
    +' `docto_cliente`.`MONTO`,'
    +' `docto_cliente`.`FECHA`,'
    +' `docto_cliente`.`ID_MESA`'
    +' FROM'
    +' `clientes`'
    +' Inner Join `mesa` ON `mesa`.`ID_CLIENTE` = `clientes`.`id_cliente`'
    +' Inner Join `docto_cliente` ON `mesa`.`ID_MESA` = `docto_cliente`.`ID_MESA` AND `clientes`.`id_cliente` = `docto_cliente`.`id_cliente`'
    +' WHERE'
    +' `mesa`.`NUMERO` =  ''888888'''
    +' UNION ALL SELECT top 100'
    +' `docto_cliente`.`NDOCTO`,'
    +' `clientes`.`NOMBRE`,'
    +' `docto_cliente`.`MONTO`,'
    +' `docto_cliente`.`FECHA`,'
    +' `docto_cliente`.`ID_MESA`'
    +' FROM'
    +' `clientes`'
    +' Inner Join `mesahist` ON `mesahist`.`ID_CLIENTE` = `clientes`.`id_cliente`'
    +' Inner Join `docto_cliente` ON `mesahist`.`ID_MESA` = `docto_cliente`.`ID_MESA` AND `clientes`.`id_cliente` = `docto_cliente`.`id_cliente`'
    +' WHERE'
    +' `mesahist`.`NUMERO` =  ''888888'''
    +' ORDER BY '
    + orden
    + ' ';


  ModuloBD.qSS_Q1.sql.clear;
  ModuloBD.qSS_Q1.sql.add(s);
  ModuloBD.qSS_Q1.open;

  i:=1;
  while not ModuloBD.qSS_Q1.eof do begin
    sg1.Cells[0,i]:=ModuloBD.qSS_Q1.fieldbyname('ndocto').asstring;
    sg1.Cells[1,i]:=ModuloBD.qSS_Q1.fieldbyname('nombre').asstring;
    sg1.Cells[2,i]:=format('%8.0m',[ModuloBD.qSS_Q1.fieldbyname('monto').asfloat]);
    sg1.Cells[3,i]:=ModuloBD.qSS_Q1.fieldbyname('fecha').asstring;
    sg1.Cells[4,i]:=ModuloBD.qSS_Q1.fieldbyname('id_mesa').asstring;

    ModuloBD.qSS_Q1.next;
    if not ModuloBD.qSS_Q1.eof then begin
      inc(i);
      sg1.rowcount:=sg1.rowcount+1;
    end;
  end;
end;

procedure TfrmNotaCreditoGL_main.Button2Click(Sender: TObject);
begin
  close;
end;

procedure TfrmNotaCreditoGL_main.Button3Click(Sender: TObject);
begin
  Application.CreateForm(TfrmNotaCreditoGL,frmNotaCreditoGL);
  frmNotaCreditoGL.Tag:=0;
  frmNotaCreditoGL.ShowModal;
  frmNotaCreditoGL.Destroy;
end;

procedure TfrmNotaCreditoGL_main.Button4Click(Sender: TObject);
var id_mesa, id_tipodocto,ndocto,  monto,fecha,
    id_cliente, FACTURADA,  PAGADA,   NFACTURA,  FACTURA, s, creador:string;
    id_turno:integer;
begin
   if trim(sg1.cells[4,sg1.row])= '' then
     exit;

   if Application.MessageBox(
        '¿Seguro que desea anular la Nota de Crédito?',
        'Anular',
        MB_YESNO) = IDYES then
   begin
     ModuloBD.qSS_Q1.SQL.clear;
     ModuloBD.qSS_Q1.sql.add('begin');
     ModuloBD.qSS_Q1.ExecSQL;

     ModuloBD.qSS_Q1.SQL.clear;
     ModuloBD.qSS_Q1.sql.add('delete from detalle_docto_cliente where id_mesa='+sg1.cells[4,sg1.row]);
     try
       ModuloBD.qSS_Q1.ExecSQL;
     except
       ModuloBD.qSS_Q1.SQL.clear;
       ModuloBD.qSS_Q1.sql.add('rollback');
       ModuloBD.qSS_Q1.ExecSQL;
       showmessage('No se pudo eliminar. Problema tratando de borrar detalle_docto_cliente');
       exit;
     end;

     ModuloBD.qSS_Q1.SQL.clear;
     ModuloBD.qSS_Q1.sql.add('update mesa set invitados=0, consumo=0, descuento=0, propina=0, tipo_docto=''S/D'', ndoc=null, id_cliente=0, tdocto=0 where id_mesa='+sg1.cells[4,sg1.row]);
     try
       ModuloBD.qSS_Q1.ExecSQL;
     except
       ModuloBD.qSS_Q1.SQL.clear;
       ModuloBD.qSS_Q1.sql.add('rollback');
       ModuloBD.qSS_Q1.ExecSQL;
       showmessage('No se pudo eliminar. Problema tratando de actualizar tabla mesa');
       exit;
     end;

     ModuloBD.qSS_Q1.SQL.clear;
     ModuloBD.qSS_Q1.sql.add('update mesahist set invitados=0, consumo=0, descuento=0, propina=0, tipo_docto=''S/D'', ndoc=null, id_cliente=0, tdocto=0 where id_mesa='+sg1.cells[4,sg1.row]);
     try
       ModuloBD.qSS_Q1.ExecSQL;
     except
       ModuloBD.qSS_Q1.SQL.clear;
       ModuloBD.qSS_Q1.sql.add('rollback');
       ModuloBD.qSS_Q1.ExecSQL;
       showmessage('No se pudo eliminar. Problema tratando de actualizar tabla mesahist');
       exit;
     end;


     ModuloBD.qSS_Q1.SQL.clear;
     ModuloBD.qSS_Q1.sql.add('SELECT `ID_MESA`, `ID_TIPODOCTO`, `NDOCTO`, `MONTO`, `FECHA`, `id_cliente`, `id_turno`, `FACTURADA`, `PAGADA`, `NFACTURA` '
                +' FROM `docto_cliente` where id_mesa='+ sg1.cells[4,sg1.row]);
     try
       ModuloBD.qSS_Q1.open;
     except
       ModuloBD.qSS_Q1.SQL.clear;
       ModuloBD.qSS_Q1.sql.add('rollback');
       ModuloBD.qSS_Q1.ExecSQL;
       showmessage('No se pudo eliminar. Problema tratando de seleccionar de docto_cliente');
       exit;
     end;

     if not ModuloBD.qSS_Q1.eof then begin
       id_mesa:=ModuloBD.qSS_Q1.fieldbyname('id_mesa').asstring;
       id_tipodocto:=ModuloBD.qSS_Q1.fieldbyname('id_tipodocto').asstring;
       ndocto:=ModuloBD.qSS_Q1.fieldbyname('ndocto').asstring;
       monto:=ModuloBD.qSS_Q1.fieldbyname('monto').asstring;
       fecha:=ModuloBD.qSS_Q1.fieldbyname('fecha').asstring;
       id_cliente:=ModuloBD.qSS_Q1.fieldbyname('id_cliente').asstring;
       id_cliente:=ModuloBD.qSS_Q1.fieldbyname('id_cliente').asstring;
       id_turno:=ModuloBD.qSS_Q1.fieldbyname('id_turno').asinteger;
       FACTURADA:=ModuloBD.qSS_Q1.fieldbyname('facturada').asstring;
       PAGADA:=ModuloBD.qSS_Q1.fieldbyname('pagada').asstring;
       NFACTURA:=ModuloBD.qSS_Q1.fieldbyname('nfactura').asstring;
     end else begin
       ModuloBD.qSS_Q1.SQL.clear;
       ModuloBD.qSS_Q1.sql.add('rollback');
       ModuloBD.qSS_Q1.ExecSQL;
       showmessage('No se pudo eliminar. Problema tratando de seleccionar de docto_cliente');
       exit;
     end;

     s:='SELECT id_operador, id_centroingreso from operador where login = '''+mainform.login+'''';
     ModuloBD.qSS_Q1.SQL.clear;
     ModuloBD.qSS_Q1.sql.add(s);
     ModuloBD.qSS_Q1.open;
     If not ModuloBD.qSS_Q1.eof then begin
       creador:=ModuloBD.qSS_Q1.fieldbyname('id_operador').asstring;
     end else begin
       creador:='1';
     end;


     ModuloBD.qSS_Q1.SQL.clear;
     ModuloBD.qSS_Q1.sql.add('insert into doctos_anul (`ID_MESA`,`ID_TIPODOCTO`, `NUMERO`, `MONTO`,`FECHA`,  `ID_OPERADOR` , `NMESA`) '
               +' values ('
               + '''' + id_mesa + ''','
                 + '''' + id_tipodocto + ''','
                 + '''' + ndocto + ''','
                 + '''' + monto + ''','
                 + '''' + fecha + ''','
                 + '''' + creador + ''','
                 + '''888888'')');
     try
       ModuloBD.qSS_q1.ExecSQL;
     except
       ModuloBD.qSS_Q1.SQL.clear;
       ModuloBD.qSS_Q1.sql.add('rollback');
       ModuloBD.qSS_Q1.ExecSQL;
       showmessage('No se pudo eliminar. Problema tratando de pasar a doctos_anul');
       exit;
     end;

     ModuloBD.qSS_Q1.SQL.clear;
     ModuloBD.qSS_Q1.sql.add('delete from docto_cliente where id_mesa='+sg1.cells[4,sg1.row]);
     try
       ModuloBD.qSS_Q1.ExecSQL;
     except
       ModuloBD.qSS_Q1.SQL.clear;
       ModuloBD.qSS_Q1.sql.add('rollback');
       ModuloBD.qSS_q1.ExecSQL;
       showmessage('No se pudo eliminar. Problema tratando de borrar docto_cliente');
       exit;
     end;

     id_turno:=FnSelectTurno;
     LogTransaccion(StrToInt(creador),22,'Elimina  NC-GL nº '+ndocto+' por $ '+monto,StrToInt(id_mesa),0,id_turno);

     ModuloBD.qSS_Q1.SQL.clear;
     ModuloBD.qSS_Q1.sql.add('commit');
     ModuloBD.qSS_Q1.ExecSQL;

     FormShow(Sender);
   end;

end;

procedure TfrmNotaCreditoGL_main.btn_abrirClick(Sender: TObject);
begin
  Application.CreateForm(TfrmNotaCreditoGL,frmNotaCreditoGL);
  frmNotaCreditoGL.Tag:=StrToInt(sg1.cells[4,sg1.Row]);
  frmNotaCreditoGL.ShowModal;
  frmNotaCreditoGL.Destroy;
end;

end.
