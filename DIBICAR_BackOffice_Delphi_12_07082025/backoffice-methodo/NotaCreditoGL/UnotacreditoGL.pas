unit UnotacreditoGL;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Grids,  Db, ExtCtrls, Buttons, shared,
  AdvObj, BaseGrid, AdvGrid, AdvUtil;

type
  TfrmNotacreditoGL = class(TForm)
    Gb1: TGroupBox;
    txt_codigo: TEdit;
    txt_cliente: TEdit;
    txt_rut: TEdit;
    txt_dv: TEdit;
    txt_numero: TEdit;
    txt_obs: TEdit;
    cbx_fecha: TDateTimePicker;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    Label8: TLabel;

    pnl_cli: TPanel;
    GroupBox2: TGroupBox;
    txt_filtro: TEdit;
    Button1: TButton;
    Button2: TButton;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    gb2: TGroupBox;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    l_neto: TLabel;
    l_iva: TLabel;
    l_total: TLabel;
    BitBtn1: TBitBtn;
    btnAceptar: TBitBtn;
    btnSalir: TBitBtn;
    sg_cli: TAdvStringGrid;
    sg1: TAdvStringGrid;
    procedure FormShow(Sender: TObject);
    procedure sg1KeyPress(Sender: TObject; var Key: Char);
    procedure sg1MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure txt_filtroChange(Sender: TObject);
    procedure txt_filtroKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure txt_clienteExit(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure btnAceptarClick(Sender: TObject);
    procedure btnSalirClick(Sender: TObject);
    procedure txt_numeroKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    procedure calcula;
  public
    { Public declarations }
  end;

var
  frmNotacreditoGL: TfrmNotacreditoGL;

implementation

uses UnotacreditoGL_main, Main, DmBD;

{$R *.DFM}

procedure TfrmNotacreditoGL.FormShow(Sender: TObject);
var i:integer;
begin
  FormatSettings.DecimalSeparator:='.';
  FormatSettings.ThousandSeparator:=',';
  FormatSettings.ShortDateFormat:='yyyy-mm-dd';

  sg1.RowCount:=2;
  sg_cli.ColWidths[2]:=-1;
  sg_cli.ColWidths[3]:=-1;
  pnl_cli.visible:=false;
  gb1.enabled:=true;
  gb2.enabled:=true;
  sg1.enabled:=true;


  cbx_fecha.DateTime:=strTodate(DiaFiscalBD);

  l_neto.Caption:=Format('%8.0m',[0.0]);
  l_iva.Caption:=Format('%8.0m',[0.0]);
  l_total.Caption:=Format('%8.0m',[0.0]);

  txt_codigo.text:='';
  txt_cliente.text:='';
  txt_rut.text:='';
  txt_dv.text:='';
  txt_numero.text:='';
  txt_obs.text:='';
  btnAceptar.Enabled:=true;

  If tag<>0 then begin  // mostrar la nota
    btnAceptar.Enabled:=false;

    ModuloBD.qSS_q1.SQL.clear;
    ModuloBD.qSS_q1.sql.add('SELECT'
               +' `docto_cliente`.`id_cliente`,'
               +' `clientes`.`RUT`,'
               +' `clientes`.`NOMBRE`,'
               +' `clientes`.`DV`,'
               +' `docto_cliente`.`FECHA`,'
               +' `docto_cliente`.`NDOCTO`,'
               +' `docto_cliente`.`ID_MESA`'
               +' FROM'
               +' `clientes`'
               +' Inner Join `docto_cliente` ON `docto_cliente`.`id_cliente` = `clientes`.`id_cliente`'
               +' WHERE'
               +' `docto_cliente`.`ID_MESA` =  '+IntToStr(tag)+' ');
    ModuloBD.qSS_q1.open;

    If not ModuloBD.qSS_q1.eof then begin
      txt_codigo.text:=ModuloBD.qSS_q1.fieldbyname('id_cliente').asstring;
      txt_cliente.text:=ModuloBD.qSS_q1.fieldbyname('nombre').asstring;
      txt_rut.text:=ModuloBD.qSS_q1.fieldbyname('rut').asstring;
      txt_dv.text:=ModuloBD.qSS_q1.fieldbyname('dv').asstring;
      txt_numero.text:=ModuloBD.qSS_q1.fieldbyname('ndocto').asstring;
      cbx_fecha.date:=ModuloBD.qSS_q1.fieldbyname('fecha').asdatetime;
      txt_obs.text:='';
      btnSalir.setfocus;

      ModuloBD.qSS_q1.SQL.clear;
      ModuloBD.qSS_q1.sql.add('SELECT '
              +' `docto_cliente`.`ID_MESA`,'
              +' `detalle_docto_cliente`.`CANTIDAD`,'
              +' `detalle_docto_cliente`.`DESC_PROD`,'
              +' `detalle_docto_cliente`.`PRECIOUNIT`'
              +' FROM'
              +' `docto_cliente`'
              +' Inner Join `detalle_docto_cliente` ON `docto_cliente`.`ID_MESA` = `detalle_docto_cliente`.`ID_MESA`'
              +' WHERE'
              +' `docto_cliente`.`ID_MESA` =  '+IntToStr(tag)+'');
       ModuloBD.qSS_q1.open;

       i:=1;
       While not ModuloBD.qSS_q1.eof do begin
         sg1.Cells[0,i]:=ModuloBD.qSS_q1.fieldbyname('cantidad').asstring;
         sg1.Cells[1,i]:=ModuloBD.qSS_q1.fieldbyname('desc_prod').asstring;
         sg1.Cells[2,i]:=ModuloBD.qSS_q1.fieldbyname('preciounit').asstring;

         inc(i);
         ModuloBD.qSS_q1.next;
         if not ModuloBD.qSS_q1.eof then
           sg1.RowCount:=sg1.rowcount+1;
       end;

       calcula;

    end else begin
      showmessage('No se encontraron datos.');
      exit;
    end;



  end;

end;

procedure TfrmNotacreditoGL.calcula;
var GIVA, suma:real;
    i:integer;
    s:string;
begin

  s:='SELECT iva from conf_sistema';
  ModuloBD.qSS_Q1.SQL.clear;
  ModuloBD.qSS_Q1.sql.add(s);
  ModuloBD.qSS_Q1.open;
  If not ModuloBD.qSS_Q1.eof then begin
    GIVA:=ModuloBD.qSS_Q1.fieldbyname('iva').asfloat;
  end else begin
    GIVA:=19;
  end;

  for i:=1 to sg1.rowcount-1 do begin
    if (trim(sg1.cells[0,i]) <> '') and (trim(sg1.cells[2,i]) <> '') then begin
      sg1.cells[3,i]:=Format('%8.2f',[(StrToFloat(sg1.cells[0,i]) * strToFloat(sg1.cells[2,i]))* (0+(GIVA/100))]);
      sg1.cells[4,i]:=Format('%8.2f',[(StrToFloat(sg1.cells[0,i]) * strToFloat(sg1.cells[2,i]))* (1+(GIVA/100))]);
    end;
  end;

  suma:=0;
  for i:=1 to sg1.rowcount-1 do begin
    if (trim(sg1.cells[2,i]) <> '') then begin
      suma:=suma + StrToFloat(sg1.cells[0,i]) * StrToFloat(sg1.cells[2,i]);
    end;
  end;
  l_neto.caption:=Format('%8.0m',[suma]);

  suma:=0;
  for i:=1 to sg1.rowcount-1 do begin
    if (trim(sg1.cells[3,i]) <> '') then begin
      suma:=suma + StrToFloat(sg1.cells[3,i]);
    end;
  end;
  l_iva.caption:=Format('%8.0m',[suma]);

  suma:=0;
  for i:=1 to sg1.rowcount-1 do begin
    if (trim(sg1.cells[4,i]) <> '') then begin
      suma:=suma + StrToFloat(sg1.cells[4,i]);
    end;
  end;
  l_total.caption:=Format('%8.0m',[suma]);


end;

procedure TfrmNotacreditoGL.sg1KeyPress(Sender: TObject; var Key: Char);
begin
if sg1.col in [0,2] then begin
    If not (key in ['0'..'9',chr(13),chr(46)]) then key:=chr(0);
   // exit;
  end;


    if (Key = chr(13)) or (key = chr(0)) or (key = chr(9))  then begin
    if sg1.col in [0] then begin
     if trim(sg1.cells[1,sg1.row])='' then
     sg1.Col:=1;
     end else
      if sg1.col in [1] then begin
     if trim(sg1.cells[2,sg1.row])='' then
     sg1.Col:=2;
     exit;
     end;
    if sg1.col in [2] then begin
      if trim(sg1.cells[0,sg1.row])='' then begin
        sg1.col:=0;
        //exit;
      end;
      if trim(sg1.cells[1,sg1.row])='' then begin
        sg1.col:=1;
        //exit;
      end;
      if trim(sg1.cells[2,sg1.row])='' then begin
        sg1.col:=2;
        calcula;
        //exit;
      end;
      if sg1.rowcount-1 = sg1.row then begin
        sg1.rowcount:=sg1.rowcount+1;
        sg1.col:=0;
        sg1.row:=sg1.row+1;
      end;
      calcula;
    end;
  end;

end;

procedure TfrmNotacreditoGL.sg1MouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  if sg1.col in [3,4] then sg1.col:=0;
end;

procedure TfrmNotacreditoGL.txt_filtroChange(Sender: TObject);
var i:integer;
begin
  ModuloBD.qSS_qcli.sql.Clear;
  ModuloBD.qSS_qcli.sql.add('select id_cliente, nombre, rut, dv from clientes where nombre like '''+txt_filtro.text+'%'' order by nombre');
  ModuloBD.qSS_qcli.open;

  for i:=0 to sg_cli.RowCount-1 do begin
    sg_cli.cells[0,i]:='';
    sg_cli.cells[1,i]:='';
  end;
  sg_cli.RowCount:=1;

  i:=0;
  While not ModuloBD.qSS_qcli.eof do begin
    sg_cli.cells[0,i]:=ModuloBD.qSS_qcli.fieldbyname('id_cliente').asstring;
    sg_cli.cells[1,i]:=ModuloBD.qSS_qcli.fieldbyname('nombre').asstring;
    sg_cli.cells[2,i]:=ModuloBD.qSS_qcli.fieldbyname('rut').asstring;
    sg_cli.cells[3,i]:=ModuloBD.qSS_qcli.fieldbyname('dv').asstring;
    ModuloBD.qSS_qcli.next;
    if not ModuloBD.qSS_qcli.eof then begin
      sg_cli.rowcount:=sg_cli.rowcount+1;
      inc(i);
    end;  
  end;

end;

procedure TfrmNotacreditoGL.txt_filtroKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin

  If key=38 then
    if sg_cli.row <> 0 then
      sg_cli.row:=sg_cli.row-1;


  If key=40 then
    if sg_cli.row < sg_cli.rowcount-1 then
      sg_cli.row:=sg_cli.row+1;


end;

procedure TfrmNotacreditoGL.Button1Click(Sender: TObject);
begin
  txt_codigo.text:=sg_cli.cells[0,sg_cli.row];
  txt_cliente.text:=sg_cli.cells[1,sg_cli.row];
  txt_rut.text:=sg_cli.cells[2,sg_cli.row];
  txt_dv.text:=sg_cli.cells[3,sg_cli.row];

  pnl_cli.visible:=false;
  gb1.enabled:=true;
  gb2.enabled:=true;
  sg1.enabled:=true;

  txt_numero.setfocus;

end;

procedure TfrmNotacreditoGL.Button2Click(Sender: TObject);
begin
  pnl_cli.visible:=false;
  gb1.enabled:=true;
  gb2.enabled:=true;
  sg1.enabled:=true;



end;

procedure TfrmNotacreditoGL.txt_clienteExit(Sender: TObject);
begin
  if trim(txt_cliente.text)='' then
    exit;
   
  txt_filtro.text:=txt_cliente.text;
  pnl_cli.visible:=true;
  gb1.enabled:=false;
  gb2.enabled:=false;
  sg1.enabled:=false;

  txt_filtro.setfocus;
end;
//Proceso para borrar fila de la nueva grilla !
//*******************************************************************
procedure BorraFila(RowNumber: Integer; Grid: TAdvStringGrid);
var
i: Integer;
begin
Grid.Row := RowNumber;
for i := RowNumber to Grid.RowCount - 1 do
Grid.Rows[i] := Grid.Rows[i + 1];
Grid.RowCount := Grid.RowCount - 1;
end;
//*******************************************************************

procedure TfrmNotacreditoGL.BitBtn1Click(Sender: TObject);
begin
  if (sg1.Row = 1) and (sg1.rowcount=2) then begin
    sg1.cells[0,1]:='';
    sg1.cells[1,1]:='';
    sg1.cells[2,1]:='';
    sg1.cells[3,1]:='';
    sg1.cells[4,1]:='';
    calcula;
    exit;
  end;

  if (sg1.rowcount>2) then begin
  borrafila(sg1.Row,sg1);
    calcula;
  end;


end;

procedure TfrmNotacreditoGL.btnAceptarClick(Sender: TObject);
var s, proximo, total_doc, CENTRO_INGRESO, tipo_docto_numero,
    turno, creador, TIPO_DOCTO, cant, desc_prod, precio:string;
    i, correlativo, code:integer;
    r:real;
    id_turno:integer;
begin

  if (trim(txt_codigo.text)='') then begin
    showmessage('Falta el Cliente');
    txt_cliente.setfocus;
    exit;
  end;

  if (trim(txt_numero.text)='') then begin
    showmessage('Falta el número de la Nota de Crédito');
    txt_numero.setfocus;
    exit;
  end;

  If trim(sg1.cells[0,1])='' then begin
    showmessage('No hay detalle para guardar');
    exit;
  end;

  for i:=1 to sg1.rowcount-1 do begin
    if (trim(sg1.cells[0,i])<>'') or (trim(sg1.cells[1,i])<>'') or  (trim(sg1.cells[2,i])<>'') then begin
      if (trim(sg1.cells[0,i])<>'') and (trim(sg1.cells[1,i])<>'') and  (trim(sg1.cells[2,i])<>'') then begin
        val(trim(sg1.cells[0,i]),r,code);
        if code <> 0 then begin
          showmessage('Cantidad inválida');
          exit;
        end;

        val(trim(sg1.cells[2,i]),r,code);
        if code <> 0 then begin
          showmessage('Cantidad inválida');
          exit;
        end;


      end
      else begin
        showmessage('Falta cantidad, detalle o precio');
        exit;
      end;

    end;
  end;


  s:='SELECT id_operador, id_centroingreso from operador where login = '''+mainform.login+'''';
  ModuloBD.qSS_Q1.Close;
  ModuloBD.qSS_Q1.SQL.clear;
  ModuloBD.qSS_Q1.sql.add(s);
  ModuloBD.qSS_Q1.open;
  If not ModuloBD.qSS_Q1.eof then begin
    creador:=ModuloBD.qSS_Q1.fieldbyname('id_operador').asstring;
    centro_ingreso:=ModuloBD.qSS_Q1.fieldbyname('id_centroingreso').asstring;
  end else begin
    creador:='1';
    centro_ingreso:='1';
  end;

  s:='select top 1 fecha, id_turno from turno order by fecha desc, id_turno desc';
  ModuloBD.qSS_Q1.Close;
  ModuloBD.qSS_Q1.SQL.clear;
  ModuloBD.qSS_Q1.sql.add(s);
  ModuloBD.qSS_Q1.open;
  If not ModuloBD.qSS_Q1.eof then begin
    turno:=ModuloBD.qSS_Q1.fieldbyname('id_turno').asstring;
  end else begin
    turno:='1';
  end;

  s:='select id_tipodocto, documento from tipo_docto where documento = ''NCGL-'+NombrePC+'''';
  ModuloBD.qSS_Q1.Close;
  ModuloBD.qSS_Q1.sql.clear;
  ModuloBD.qSS_Q1.sql.add(s);
  ModuloBD.qSS_Q1.open;

  if not ModuloBD.qSS_q1.Eof then begin
    tipo_docto:=ModuloBD.qSS_q1.fieldbyname('documento').asstring;
    tipo_docto_numero:=ModuloBD.qSS_q1.fieldbyname('id_tipodocto').asstring;
  end else begin
    showmessage('No existe el documento asociado: ''NCGL-'+NombrePC+'''');
    exit;
  end;

  s:='select ndocto from docto_cliente where ndocto = '''+txt_numero.text+''' and id_tipodocto='+tipo_docto_numero;
  ModuloBD.qSS_Q1.Close;
  ModuloBD.qSS_Q1.sql.clear;
  ModuloBD.qSS_Q1.sql.add(s);
  ModuloBD.qSS_Q1.open;

  if not ModuloBD.qSS_Q1.Eof then begin
    showmessage('Ya existe ese número de documento.');
    exit;
  end;


  //-----------------------

  ModuloBD.qSS_Q2.Close;
  ModuloBD.qSS_Q2.sql.clear;
  ModuloBD.qSS_Q2.sql.add('begin');
  ModuloBD.qSS_Q2.ExecSQL;

  s:='select max(id_mesa) as maximo from mesa union all select max(id_mesa) from mesahist order by maximo desc';
  ModuloBD.qSS_Q1.Close;
  ModuloBD.qSS_Q1.sql.clear;
  ModuloBD.qSS_Q1.sql.add(s);
  ModuloBD.qSS_Q1.open;

  If ModuloBD.qSS_Q1.eof then
    proximo:='1'
  else
    proximo:=inttostr(ModuloBD.qSS_Q1.fieldbyname('maximo').asinteger+1);

  total_doc:=l_total.caption;
  total_doc:=stringreplace(total_doc,'$','',[rfReplaceAll]);
  total_doc:=stringreplace(total_doc,'.','',[rfReplaceAll]);
  total_doc:=stringreplace(total_doc,',','',[rfReplaceAll]);
  total_doc:=trim(total_doc);

  //------------ grabando en mesa ------------

  s:=' insert into mesa (`ID_MESA`, `CREADOR`, `ABIERTA`, `CERRADA`, `NUMERO`, `INVITADOS`,'
    +' `CONSUMO`, `DESCUENTO`, `PROPINA`, `TIPO_DOCTO`, `NDOC`, `ESTADO`, `ID_CLIENTE`,'
    +' `ID_TIPOVENTA`, `TDOCTO`, `ID_CENTROINGRESO`, `ctaImpresa`) '
    +' values ('
    + proximo + ','
    + creador + ','
    + ''''+ TimeToStr(Time) + ''','
    + ''''+ TimeToStr(Time) + ''','
    + '888888,'
    + '0,' // invitados
    + '0,'  // consumo
    + '0,' //descuento
    + '0,' // propina
    + '''' + tipo_docto + ''','
    + '''' + txt_numero.text + ''','
    + '''A'','
    + txt_codigo.text + ','
    + '1,'
    + total_doc + ','
    + centro_ingreso + ','
    + '0)';

  ModuloBD.qSS_Q1.Close;
  ModuloBD.qSS_Q1.sql.clear;
  ModuloBD.qSS_Q1.sql.add(s);

  try
    ModuloBD.qSS_Q1.ExecSQL;
  except
    ModuloBD.qSS_Q2.Close;
    ModuloBD.qSS_Q2.sql.clear;
    ModuloBD.qSS_Q2.sql.add('rollback');
    ModuloBD.qSS_Q2.ExecSQL;
    showmessage('PROBLEMA AL GRABAR EN TABLA MESA');
    exit;
  end;

  //------ grabando en docto_cliente ------------

  //------ grabando en DETALLE_docto_cliente ------------

  for i:=1 to sg1.rowcount-1 do begin
    if (trim(sg1.cells[0,i])<>'') and (trim(sg1.cells[1,i])<>'') and  (trim(sg1.cells[2,i])<>'') then begin
      cant:=stringreplace(sg1.cells[0,i],'.','',[rfReplaceAll]);
      cant:=stringreplace(sg1.cells[0,i],',','',[rfReplaceAll]);
      desc_prod:=sg1.cells[1,i];
      precio:=stringreplace(sg1.cells[2,i],'.','',[rfReplaceAll]);
      precio:=stringreplace(sg1.cells[2,i],',','',[rfReplaceAll]);


      s:=' insert into detalle_docto_cliente (`ID_MESA`, `ID_TIPODOCTO`, `NDOC`, '
        +' `cantidad`, desc_prod, `PRECIOUNIT`) '
        +'  values ('
        + proximo + ','
        + tipo_docto_numero + ','
        + '''' + txt_numero.text + ''','
        + '''' + cant + ''','
        + '''' + desc_prod + ''','
        + '''' + precio +''')';

      ModuloBD.qSS_Q1.Close;
      ModuloBD.qSS_Q1.sql.clear;
      ModuloBD.qSS_Q1.sql.add(s);

      try
        ModuloBD.qSS_Q1.ExecSQL;
      except
        ModuloBD.qSS_Q2.Close;
        ModuloBD.qSS_Q2.sql.clear;
        ModuloBD.qSS_Q2.sql.add('rollback');
        ModuloBD.qSS_Q2.ExecSQL;
        showmessage('PROBLEMA AL GRABAR EN TABLA DETALLE_DOCTO_CLIENTE');
        exit;
      end;
    end;

  end;

  id_turno:=FnSelectTurno;
  Imprimedocto(strtoint(txt_codigo.text),strtoint(tipo_docto_numero),strtoint(txt_numero.text),30,0,strtoint(proximo),888888,strToFloat(total_doc),'');
  //ImprimeDocto(id_cliente,id_docto,Ndoc,NRows,invitados,Id_mesa,Nmesa:integer;Consumo:real;Comentario:string):Boolean;
  LogTransaccion(StrToInt(creador),22,'Crea NC-GL nº '+txt_numero.text+' por $ '+total_doc+'. obs: '+txt_obs.text,StrToInt(proximo),0,id_turno);
  //-------------
 //exit;
  ModuloBD.qSS_Q2.Close;
  ModuloBD.qSS_Q2.sql.clear;
  ModuloBD.qSS_Q2.sql.add('commit');
  ModuloBD.qSS_Q2.ExecSQL;

  frmNotaCreditoGL_main.FormShow(Sender);
  close;


end;

procedure TfrmNotacreditoGL.btnSalirClick(Sender: TObject);
begin
  close;
end;

procedure TfrmNotacreditoGL.txt_numeroKeyPress(Sender: TObject;
  var Key: Char);
begin
  If not (key in ['0'..'9',chr(8),chr(46)]) then key:=chr(0);
end;

end.
