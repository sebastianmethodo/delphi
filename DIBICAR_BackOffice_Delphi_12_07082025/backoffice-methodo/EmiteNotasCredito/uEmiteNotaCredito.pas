unit uEmiteNotaCredito;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Grids,  Db, shared, ComCtrls,
  DBCtrls, AdvObj, BaseGrid, AdvGrid, Data.Win.ADODB, AdvUtil, cxGraphics,
  dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TfrmEmiteNotaCredito = class(TForm)
    GB_cliente: TGroupBox;
    txt_nombre: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    txt_apellidos: TEdit;
    txt_rut: TEdit;
    Label3: TLabel;
    ID: TLabel;
    Label4: TLabel;
    txt_direccion: TEdit;
    txt_comuna: TEdit;
    Label5: TLabel;
    txt_giro: TEdit;
    Label6: TLabel;
    txt_fono: TEdit;
    Label7: TLabel;
    txt_ciudad: TEdit;
    Label8: TLabel;
    btn_busca: TcxButton;
    pnl_sombra: TPanel;
    pnl_clientes: TPanel;
    GB_guias: TGroupBox;
    btn_muestra_guias: TcxButton;
    btn_muestra_facturas: TcxButton;
    Label9: TLabel;
    btn_accion: TcxButton;
    lbl_docs: TLabel;
    Button4: TcxButton;
    chk_modo: TCheckBox;
    btn_salir: TcxButton;
    btn_cambio: TcxButton;
    pnl_factura: TPanel;
    Label10: TLabel;
    txt_nfactura: TEdit;
    Label11: TLabel;
    lbl_neto: TLabel;
    Button2: TcxButton;
    Label12: TLabel;
    lbl_iva: TLabel;
    Label16: TLabel;
    lbl_total: TLabel;
    btn_facturar: TcxButton;
    cbx_fecha: TDateTimePicker;
    Label13: TLabel;
    cbx_tipo_docto: TDBLookupComboBox;
    Label18: TLabel;
    D1: TDataSource;
    txt_busca: TEdit;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    Label17: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    sg_clientes: TAdvStringGrid;
    sg_docs: TAdvStringGrid;
    sg_facturar: TAdvStringGrid;
    qSS_Qtipo_docto: TADOQuery;
    procedure FormShow(Sender: TObject);
    procedure btn_buscaClick(Sender: TObject);
    procedure btn_muestra_guiasClick(Sender: TObject);
    procedure sg_docsClick(Sender: TObject);
    procedure btn_accionClick(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure btn_muestra_facturasClick(Sender: TObject);
    procedure chk_modoClick(Sender: TObject);
    procedure btn_cambioClick(Sender: TObject);
    procedure btn_salirClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure btn_facturarClick(Sender: TObject);
    procedure cbx_tipo_doctoExit(Sender: TObject);
    procedure cbx_tipo_doctoKeyPress(Sender: TObject; var Key: Char);
    procedure txt_nfacturaKeyPress(Sender: TObject; var Key: Char);
    procedure txt_buscaChange(Sender: TObject);
  private
    { Private declarations }
    procedure LimpiaDatos;
    Procedure OcultarPanel(panel:TPanel);
    Procedure MostrarPanel(panel:TPanel);
    procedure LlenaGrid(grilla:TAdvStringGrid; Query:TADOQuery;  medidas:array of integer; cols_derecha: array of integer);
  public
    { Public declarations }
  end;

var
  frmEmiteNotaCredito: TfrmEmiteNotaCredito;

implementation

uses Ufrmlogin, Main, DmBD;

{$R *.DFM}

procedure TfrmEmiteNotaCredito.FormShow(Sender: TObject);
begin
  LimpiaDatos;
  OcultarPanel(pnl_clientes);
  OcultarPanel(pnl_Factura);

  formatsettings.ShortDateFormat:='yyyy-mm-dd';
  desde.date:=date-30;
  hasta.date:=date;
  sg_facturar.ColWidths[7]:=0;
end;

procedure TfrmEmiteNotaCredito.LimpiaDatos;
begin
    ID.caption:='';
    txt_nfactura.text:='';
    txt_nombre.text:='';
    txt_apellidos.text:='';
    txt_rut.text:='';
    txt_direccion.text:='';
    txt_comuna.text:='';
    txt_giro.text:='';
    txt_fono.text:='';
    txt_ciudad.text:='';
    btn_accion.Caption:='Emitir Nota de Crédito';
    lbl_docs.Caption:='Seleccione Cliente';
    btn_cambio.caption:='Listar Documentos Anulados';

    txt_busca.text:='';

    ModuloBD.qSS_Q1.SQL.clear;
    ModuloBD.qSS_Q1.SQL.add('select '' '',''  '',''   '',''    '',''     '',''      ''');
    ModuloBD.qSS_Q1.open;
    LlenaGrid(sg_docs,ModuloBD.qSS_Q1,[80,80,80,80,80,80],[]);
end;

Procedure TfrmEmiteNotaCredito.OcultarPanel(panel:TPanel);
var i: integer;
begin
  panel.visible:=false;
  pnl_sombra.visible:=false;

  for i:=0 to panel.parent.ControlCount-1 do
    panel.parent.Controls[i].enabled:=true;
end;


Procedure TfrmEmiteNotaCredito.MostrarPanel(panel:TPanel);
var i:integer;
begin

  for i:=0 to panel.parent.ControlCount-1 do
    panel.parent.Controls[i].enabled:=false;

  panel.Enabled:=true;

  //-----------------------------------

  panel.BevelInner:=bvLowered;
  panel.BevelOuter:=bvRaised;
  panel.BevelWidth:=1;
  panel.BorderStyle:=bsNone;
  panel.BorderWidth:=3;

  pnl_sombra.left:=panel.left+6;
  pnl_sombra.top:=panel.top+6;
  pnl_sombra.Width:=panel.width;
  pnl_sombra.Height:=panel.height;

  pnl_sombra.visible:=true;
  panel.visible:=true;

  pnl_sombra.BringToFront;
  panel.BringToFront;
end;

procedure TfrmEmiteNotaCredito.btn_buscaClick(Sender: TObject);
var i:integer;
    filtro_cli:string;
begin
  if trim(txt_busca.text)<>'' then
    filtro_cli:=' and nombre like '''+txt_busca.text+'%'' '
  else
    filtro_cli:='';

  ModuloBD.qSS_Q1.Close;
  ModuloBD.qSS_Q1.SQL.clear;
  ModuloBD.qSS_Q1.sql.add('SELECT distinct(clientes.id_cliente) as ID, concat(rut,''-'',dv) as RUT, UPPER(nombre) as Nombre, tipo as Tipo, apellidos, telefono_casa, direccion, comuna, actividad, ciudad  '
            +' from clientes '
            +' where activo = 1'
            + filtro_cli
            +' order by tipo, nombre');

  try
    ModuloBD.qSS_Q1.open;
    LlenaGrid(sg_clientes,ModuloBD.qSS_Q1,[50,80,340,100,-1,-1,-1,-1,-1,-1],[0,1]);
    if (id.caption <> '') then begin  // posicionarse en el cliente actual
      for i:=1 to sg_clientes.rowcount -1 do begin
        If sg_clientes.cells[0,i]=id.caption then
          sg_clientes.row:=i;
      end;
    end;
  except
    showmessage('Problema al abrir listado de clientes.');
  end;

  MostrarPanel(pnl_clientes);

  txt_busca.SetFocus;
  txt_busca.SelStart:=length(txt_busca.text);

end;

procedure TfrmEmiteNotaCredito.btn_muestra_guiasClick(Sender: TObject);
var s:string;
    i:integer;
begin
  If (sg_clientes.Cells[0,sg_clientes.Row] <> '') and (sg_clientes.Cells[0,sg_clientes.Row] <> 'ID') then begin
    ID.caption:=sg_clientes.Cells[0,sg_clientes.Row];
    txt_nombre.text:=sg_clientes.Cells[2,sg_clientes.Row];
    txt_apellidos.text:=sg_clientes.Cells[4,sg_clientes.Row];
    txt_rut.text:=sg_clientes.Cells[1,sg_clientes.Row];
    txt_direccion.text:=sg_clientes.Cells[6,sg_clientes.Row];
    txt_comuna.text:=sg_clientes.Cells[7,sg_clientes.Row];
    txt_giro.text:=sg_clientes.Cells[8,sg_clientes.Row];
    txt_fono.text:=sg_clientes.Cells[5,sg_clientes.Row];
    txt_ciudad.text:=sg_clientes.Cells[9,sg_clientes.Row];

    s:=' select '
       +'   t.documento Documento, ndoc ''Nº Documento'', det.id_mesa ''Nº Cuenta'', round(sum(det.cantidad * preciounit)*1.19) as Monto'
       +' from'
       +'   detalle_docto_cliente det, tipo_docto t, doctos_anul a'
       +' where'
       +'   det.nota_credito is null'
       +'   and det.id_tipodocto=t.id_tipodocto'
       +' and det.id_mesa=a.id_mesa'
       +' and det.ndoc = a.numero '
       +' and a.fecha between '''+DateTostr(desde.date)+''' and '''+DateTostr(hasta.date)+''''
       +' group by'
       +'   det.id_mesa, ndoc'
       +' order by documento, det.id_mesa, ndoc'
       +' ';

    ModuloBD.qSS_Q1.Close;
    ModuloBD.qSS_Q1.SQL.clear;
    ModuloBD.qSS_Q1.sql.add(s);
    ModuloBD.qSS_Q1.open;

    LLenaGrid(sg_docs,ModuloBD.qSS_Q1,[185,90,90,90],[1,2,3]);
    lbl_docs.Caption:='Documentos Anulados';
    chk_modo.caption:='También mostrar Facturadas';
    btn_accion.Caption:='Emitir Nota de Crédito';
    btn_cambio.Caption:='Notas de Crédito';


    for i:=1 to sg_docs.rowcount-1 do
      sg_docs.rowcolor[i]:=clwhite;
      sg_docs.Cells[6,i]:='clwhite';
  end;


  gb_guias.Visible:=True;
  OcultarPanel(pnl_clientes);
end;



procedure TfrmEmiteNotaCredito.LlenaGrid(grilla:TAdvStringGrid; Query:TADOQuery;  medidas:array of integer; cols_derecha: array of integer);
var i, j: integer;
    agregar:boolean;
begin
  for i:= 0 to grilla.RowCount do begin
    grilla.Rows[i].Clear;
  end;
  grilla.RowCount:=2;
  grilla.ColCount:=Query.FieldCount;
  grilla.FixedRows:=1;
  grilla.Fixedcols:=0;

  //----
  for i:=0 to grilla.ColCount-1 do begin
    grilla.ColWidths[i]:=50;
   // grilla.CellFont[i,0].Style:=[fsBold];
  end;
  for i:=0 to high(medidas) do begin
    grilla.ColWidths[i]:=medidas[i];
  end;
  //----

  for i := 0 to Query.FieldCount - 1 do begin
    grilla.Cells[i,0]:=uppercase(copy(Query.Fields[i].FieldName,1,1))+lowercase(copy(Query.Fields[i].FieldName,2,length(Query.Fields[i].FieldName)));
   // grilla.AlignCol[i]:=alLeft;
  end;

  for i:=0 to high(cols_derecha) do begin
   // grilla.AlignCol[cols_derecha[i]]:=alRight;
   // grilla.AlignCell[cols_derecha[i],0]:=alRight;
  end;

  agregar:=false;
  j:=1;
  While not Query.eof do begin
    for i:=0 to query.FieldCount-1 do begin
      grilla.Cells[i,j]:=query.Fields[i].asstring;
     // grilla.CellFont[i,j].Style:=[];
    end;
    query.Next;
    if agregar then
      grilla.RowCount:=grilla.RowCount+1;
    j:=j+1;
    agregar:=true;
  end;
end;

procedure TfrmEmiteNotaCredito.sg_docsClick(Sender: TObject);
begin
  If lbl_docs.Caption='Documentos Anulados' then begin
    If (sg_docs.Cells[6,sg_docs.Row] = 'clwhite') and (sg_docs.cells[1,sg_docs.row]<>'') then begin
      sg_docs.RowColor[sg_docs.Row]:=clYellow;
      sg_docs.Cells[6,sg_docs.Row]:='clYellow';
    end else If (sg_docs.Cells[6,sg_docs.Row] = '') and (sg_docs.cells[1,sg_docs.row]<>'') then begin
      sg_docs.RowColor[sg_docs.Row]:=clYellow;
      sg_docs.Cells[6,sg_docs.Row]:='clYellow';
  end else If (sg_docs.Cells[6,sg_docs.Row] = 'clYellow') and (sg_docs.cells[1,sg_docs.row]<>'') then begin
     sg_docs.RowColor[sg_docs.Row]:=clwhite;
      sg_docs.Cells[6,sg_docs.Row]:='clwhite';
  end;
  end;


  If lbl_docs.Caption='Documentos Ticket' then begin
    If (sg_docs.Cells[6,sg_docs.Row] = 'clwhite') and (sg_docs.cells[1,sg_docs.row]<>'') then begin
      sg_docs.RowColor[sg_docs.Row]:=clYellow;
      sg_docs.Cells[6,sg_docs.Row]:='clYellow';
    end else If (sg_docs.Cells[6,sg_docs.Row] = '') and (sg_docs.cells[1,sg_docs.row]<>'') then begin
      sg_docs.RowColor[sg_docs.Row]:=clYellow;
      sg_docs.Cells[6,sg_docs.Row]:='clYellow';
  end else If (sg_docs.Cells[6,sg_docs.Row] = 'clYellow') and (sg_docs.cells[1,sg_docs.row]<>'') then begin
     sg_docs.RowColor[sg_docs.Row]:=clwhite;
      sg_docs.Cells[6,sg_docs.Row]:='clwhite';
 end;
  end;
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
procedure TfrmEmiteNotaCredito.btn_accionClick(Sender: TObject);
var s:string;
    i,j:integer;
    total_neto, total_iva:real;
begin
  total_neto:=0;
  total_iva:=0;

  If lbl_docs.Caption='Documentos Anulados' then begin
    txt_nfactura.text:='';
    sg_facturar.ColWidths[7]:=-1;
    cbx_tipo_docto.keyvalue:=4;

    For i:=1 to sg_facturar.rowcount do begin
      sg_facturar.RemoveRows(1,1);
    end;
    sg_facturar.rowcount:=2;
    sg_facturar.fixedrows:=1;

    s:='';
    j:=1;
    for i:=1 to sg_docs.rowcount-1 do begin
      If (sg_docs.Cells[6,i] = 'clwhite') then  begin
        if j>1 then
          s:=s + ' union ';

        s:=s+' select '
          +' id_mesa ''Nº Cuenta'','
          +' ndoc ''Nº documento'','
          +' desc_prod ''Descripción'', '
          +' cantidad ''Cantidad'', '
          +' preciounit ''Precio Unitario"'' '
          +' (((preciounit * cantidad) * 1.19) - (preciounit * cantidad)) as ''IVA'', '
          +' ((preciounit * cantidad) * 1.19) as ''SubTotal'', '
          +' id_tipodocto'
          +' from detalle_docto_cliente'
          +' where'
          +'   ndoc = '+sg_docs.Cells[1,i]+' '
          +'   and id_mesa = '+sg_docs.Cells[2,i]+' '
          +'   and nota_credito is null';
        inc(j);
      end;
    end;

    if j > 1 then begin
      ModuloBD.qSS_Q1.Close;
      ModuloBD.qSS_Q1.SQL.clear;
      ModuloBD.qSS_Q1.SQL.add(s);
      ModuloBD.qSS_Q1.open;

      total_neto:=0;
      j:=1;
      while not ModuloBD.qSS_Q1.eof do begin
        sg_facturar.Cells[0,j]:=ModuloBD.qSS_Q1.fields[0].asstring;
        sg_facturar.Cells[1,j]:=ModuloBD.qSS_Q1.fields[1].asstring;
        sg_facturar.Cells[2,j]:=ModuloBD.qSS_Q1.fields[2].asstring;
        sg_facturar.Cells[3,j]:=ModuloBD.qSS_Q1.fields[3].asstring;
        sg_facturar.Cells[4,j]:=Format('%12.2m',[StrTofloat(ModuloBD.qSS_Q1.fields[4].asstring)]);
        sg_facturar.Cells[5,j]:=Format('%12.2m',[StrTofloat(ModuloBD.qSS_Q1.fields[5].asstring)]);
        sg_facturar.Cells[6,j]:=Format('%12.2m',[StrTofloat(ModuloBD.qSS_Q1.fields[6].asstring)]);
        sg_facturar.Cells[7,j]:=ModuloBD.qSS_Q1.fields[7].asstring;

        total_neto:= total_neto + StrTofloat(ModuloBD.qSS_Q1.fields[3].asstring) * StrTofloat(ModuloBD.qSS_Q1.fields[4].asstring);
        total_iva:= total_iva + StrTofloat(ModuloBD.qSS_Q1.fields[5].asstring);

        sg_facturar.RowCount:=sg_facturar.RowCount+1;
        ModuloBD.qSS_Q1.Next;
        inc(j);
      end;
    end;

    If total_neto > 0 then begin

      lbl_neto.caption:=Format('%12.2m',[total_neto]);
      lbl_iva.caption:=Format('%12.2m',[total_iva]);
      lbl_total.caption:=Format('%12.2m',[total_neto + total_iva]);

      MostrarPanel(pnl_factura);
      txt_nfactura.SetFocus;
      btn_facturar.Enabled:=true;
    end;


  end;

  If lbl_docs.Caption='Documentos Ticket' then begin
    sg_facturar.ColWidths[7]:=-1;
    cbx_tipo_docto.keyvalue:=4;
    txt_nfactura.text:='';

    For i:=1 to sg_facturar.rowcount do begin
      borrafila(1,sg_facturar);
    end;
    sg_facturar.rowcount:=2;
    sg_facturar.fixedrows:=1;

    s:='';
    j:=1;
    for i:=1 to sg_docs.rowcount-1 do begin
      If (sg_docs.Cells[6,i] = 'clYellow') then begin
        sg_facturar.Cells[0,j]:=sg_docs.Cells[1,i];
        sg_facturar.Cells[1,j]:=sg_docs.Cells[1,i];
        sg_facturar.Cells[2,j]:='Detalle según cuenta nº '+sg_docs.Cells[1,i];
        sg_facturar.Cells[3,j]:='1';
        sg_facturar.Cells[4,j]:=Format('%12.2m',[StrTofloat(sg_docs.Cells[7,i])/((gIVA/100)+1)]);
        sg_facturar.Cells[5,j]:=Format('%12.2m',[((StrTofloat(sg_docs.Cells[7,i]) - (StrTofloat(sg_docs.Cells[7,i])/((gIVA/100)+1))))]);
        sg_facturar.Cells[6,j]:=Format('%12.2m',[StrTofloat(sg_docs.Cells[7,i])]);
        sg_facturar.Cells[7,j]:=sg_docs.Cells[5,i];

        total_neto:= total_neto + (StrTofloat(sg_docs.Cells[7,i])/((gIVA/100)+1));
        total_iva:= total_iva + ((StrTofloat(sg_docs.Cells[7,i]) - (StrTofloat(sg_docs.Cells[7,i])/((gIVA/100)+1))));

        sg_facturar.RowCount:=sg_facturar.RowCount+1;
        inc(j);
      end;
    end;

    If total_neto > 0 then begin

      lbl_neto.caption:=Format('%12.2m',[total_neto]);
      lbl_iva.caption:=Format('%12.2m',[total_iva]);
      lbl_total.caption:=Format('%12.2m',[total_neto + total_iva]);

      MostrarPanel(pnl_factura);
      txt_nfactura.SetFocus;
      btn_facturar.Enabled:=true;
    end;
  end;

  If lbl_docs.Caption='Facturas' then begin
    for i:=1 to sg_docs.rowcount-1 do begin
      If (sg_docs.cells[1,i]<> '') and (sg_docs.Cells[6,i] = 'clyellow') then begin
        s:='UPDATE docto_cliente SET pagada=1 WHERE id_cliente='+id.Caption+' and ndocto='+sg_docs.cells[1,i]+' and id_tipodocto='+sg_docs.cells[7,i];
        ModuloBD.qSS_Q1.Close;
        ModuloBD.qSS_Q1.SQL.clear;
        ModuloBD.qSS_Q1.sql.add(s);
        try
          ModuloBD.qSS_Q1.execsql;
          sg_docs.RowColor[i]:=clWhite;
          sg_docs.Cells[6,i] :='clwhite';
          sg_docs.cells[5,i]:='SI';
        except
          showmessage('No se pudo pagar la Factura '+sg_docs.cells[1,i]);
          exit;
        end;
      end;
    end;

  end;


end;

procedure TfrmEmiteNotaCredito.Button4Click(Sender: TObject);
begin
  OcultarPanel(pnl_clientes);
end;

procedure TfrmEmiteNotaCredito.btn_muestra_facturasClick(Sender: TObject);
var s, filtro_cliente, filtro_sodexo:string;
    i:integer;
begin
  FormatSettings.ShortDateFormat:='yyyy-mm-dd';

  If (sg_clientes.Cells[0,sg_clientes.Row] <> '') and (sg_clientes.Cells[0,sg_clientes.Row] <> 'ID') then begin
    ID.caption:=sg_clientes.Cells[0,sg_clientes.Row];
    txt_nombre.text:=sg_clientes.Cells[2,sg_clientes.Row];
    txt_apellidos.text:=sg_clientes.Cells[4,sg_clientes.Row];
    txt_rut.text:=sg_clientes.Cells[1,sg_clientes.Row];
    txt_direccion.text:=sg_clientes.Cells[6,sg_clientes.Row];
    txt_comuna.text:=sg_clientes.Cells[7,sg_clientes.Row];
    txt_giro.text:=sg_clientes.Cells[8,sg_clientes.Row];
    txt_fono.text:=sg_clientes.Cells[5,sg_clientes.Row];
    txt_ciudad.text:=sg_clientes.Cells[9,sg_clientes.Row];

    s:='select valor, id_tipopago from tipo_pago where TRIBUTA_DOBLE = 1';
    ModuloBD.qSS_Q1.Close;
    ModuloBD.qSS_Q1.SQL.clear;
    ModuloBD.qSS_Q1.sql.add(s);
    ModuloBD.qSS_Q1.open;

    filtro_cliente:='';
    If not ModuloBD.qSS_Q1.eof then begin
      filtro_cliente:='  and a.id_cliente in (7777777, ';  // 7777777 pa ke no se caiga si no hay ningun cliente para el factor 3
      filtro_sodexo := ' (999999';

      While not ModuloBD.qSS_Q1.eof do begin

        if trim(ModuloBD.qSS_Q1.fieldbyname('valor').asstring)<>'' then begin
          filtro_cliente:=filtro_cliente + ModuloBD.qSS_Q1.fieldbyname('valor').asstring+',';
          filtro_sodexo := filtro_sodexo + ',' + ModuloBD.qSS_Q1.fieldbyname('id_tipopago').asstring;
        end;
        ModuloBD.qSS_Q1.next;
      end;
      filtro_cliente:=copy(filtro_cliente,1,length(filtro_cliente)-1);
      filtro_cliente:=filtro_cliente + ') and id_cliente='+id.Caption+' ';

      filtro_sodexo:=filtro_sodexo + ') ';
    end;

    s:='  select'
      +'    f.fecha as Fecha,'
      +'    f.id_mesa as Cuenta,'
      +'    f.id_tipopago,'
      +'    t.id_propina,'
      +'    t.valor as id_cliente,'
      +'    f.monto as Monto'
      +'  from'
      +'    fpago_mesahist f,'
      +'    tipo_pago t'
      +'  where'
      +'    f.id_tipopago=t.id_tipopago and'
      +'    t.tributa_doble=1 and'
      +'    t.valor='+id.Caption+' and '   // t.valor va el id_cliente
      +'    f.nota_credito is null '
      +'  and'
      +'    f.fecha between '''+DateTostr(desde.date)+''' and '''+DateTostr(hasta.date)+''''
      +'  order by'
      +'    f.fecha, f.id_mesa';

    ModuloBD.qSS_Q1.Close;
    ModuloBD.qSS_Q1.SQL.clear;
    ModuloBD.qSS_Q1.sql.add(s);
    ModuloBD.qSS_Q1.open;

    LLenaGrid(sg_docs,ModuloBD.qSS_Q1,[80,80,-1,-1,-1, 90],[1,2,3,4,5,6,7]);

    sg_docs.ColCount:=sg_docs.ColCount+1;
    sg_docs.cells[sg_docs.ColCount-1,0]:='Remanente';

    sg_docs.ColCount:=sg_docs.ColCount+1;
    sg_docs.cells[sg_docs.ColCount-1,0]:='Total';

    For i:=1 to sg_docs.RowCount-1 do begin
      if trim(sg_docs.cells[1,i])<>'' then begin
        s:='select monto from fpago_mesahist where '
          +'     id_mesa='+sg_docs.cells[1,i]
          +' and id_tipopago='+sg_docs.cells[3,i]
          +' and fecha = '''+sg_docs.cells[0,i]+'''';

        ModuloBD.qSS_Q1.Close;
        ModuloBD.qSS_Q1.SQL.clear;
        ModuloBD.qSS_Q1.sql.add(s);
        ModuloBD.qSS_Q1.open;

        if not ModuloBD.qSS_Q1.eof then begin
          sg_docs.cells[6,i]:=ModuloBD.qSS_Q1.fieldbyname('monto').asstring;
          sg_docs.cells[7,i]:=Format('%12.2f',[StrToFloat(sg_docs.cells[5,i]) - StrToFloat(sg_docs.cells[6,i])]);
        end else begin
          sg_docs.cells[6,i]:='0';
          sg_docs.cells[7,i]:=sg_docs.cells[5,i];
        end;
      end;
    end;

    lbl_docs.Caption:='Documentos Ticket';
    chk_modo.caption:='También mostrar Facturadas';
    btn_accion.Caption:='Emitir Nota de Crédito';
    btn_cambio.Caption:='Notas de Crédito';


    for i:=1 to sg_docs.rowcount-1 do
      sg_docs.Rowcolor[i]:=clwhite;
    end;

    gb_guias.Visible:=True;
    OcultarPanel(pnl_clientes);

end;

procedure TfrmEmiteNotaCredito.chk_modoClick(Sender: TObject);
begin
  if lbl_docs.caption='Guías' then
    btn_muestra_guiasClick(sender);

  if lbl_docs.caption='Facturas' then
    btn_muestra_FacturasClick(sender);

end;

procedure TfrmEmiteNotaCredito.btn_cambioClick(Sender: TObject);
begin
  If lbl_docs.Caption='Notas de Crédito' then
    btn_muestra_guiasclick(sender)
  else If lbl_docs.Caption='Documentos Anulados' then
    btn_muestra_facturasClick(sender);

end;

procedure TfrmEmiteNotaCredito.btn_salirClick(Sender: TObject);
begin
  close;
end;

procedure TfrmEmiteNotaCredito.Button2Click(Sender: TObject);
begin
  OcultarPanel(pnl_Factura);

  If lbl_docs.Caption='Documentos Ticket' then
    btn_muestra_facturasClick(sender);

  If lbl_docs.Caption='Documentos Anulados' then
    btn_muestra_guiasClick(sender);


end;

procedure TfrmEmiteNotaCredito.btn_facturarClick(Sender: TObject);
var i, respuesta, code:integer;
    s,id_operador,id_mesa, id_centroingreso:string;
    rollback:boolean;
    id_turno:integer;
label fin, update_numero;
begin

  if trim(txt_nfactura.text) = '' then begin
    showmessage('FALTA NÚMERO DE NOTA de CREDITO');
    txt_nfactura.setfocus;
    exit;
  end;

  ModuloBD.qSS_Q1.Close;
  ModuloBD.qSS_Q1.sql.clear;
  ModuloBD.qSS_Q1.sql.add('select * from docto_cliente where ndocto = '''+txt_nfactura.text+''' and id_tipodocto = '+IntToStr(cbx_tipo_docto.keyvalue));
  ModuloBD.qSS_Q1.Open;

  If not ModuloBD.qSS_Q1.eof then begin
    showmessage('YA EXISTE UNA NOTA DE CRÉDITO CON ESE NUMERO');
    txt_nfactura.setfocus;
    exit;
  end;

  ModuloBD.qSS_Q1.close;
  ModuloBD.qSS_Q1.SQL.clear;
  ModuloBD.qSS_Q1.sql.add('begin');
  ModuloBD.qSS_Q1.execsql;

  rollback:=false;

  respuesta:= application.MessageBox(pchar('¿ CONFIRMA IMPRIMIR LA NOTA DE CRÉDITO Nº '+txt_nfactura.text+' ?'),'',MB_YESNO);
  if respuesta = IDNO then begin
    rollback:=true;
    goto fin;
  end;


  s:='SELECT id_operador, id_centroingreso from operador where login = '''+mainform.login+'''';
  ModuloBD.qSS_Q1.close;
  ModuloBD.qSS_Q1.SQL.clear;
  ModuloBD.qSS_Q1.sql.add(s);
  ModuloBD.qSS_Q1.open;
  If not ModuloBD.qSS_Q1.eof then begin
    id_operador:=ModuloBD.qSS_Q1.fieldbyname('id_operador').asstring;
    id_centroingreso:=ModuloBD.qSS_Q1.fieldbyname('id_centroingreso').asstring;
  end else begin
    id_operador:='1';
    id_centroingreso:='1';
  end;



  //--- mesa ------------------
  id_mesa:='';
  s:='SELECT max(id_mesa)+1 as proximo FROM mesa';
  ModuloBD.qSS_Q1.Close;
  ModuloBD.qSS_Q1.close;
  ModuloBD.qSS_Q1.SQL.clear;
  ModuloBD.qSS_Q1.sql.add(s);
  try
    ModuloBD.qSS_Q1.open;
    if not ModuloBD.qSS_Q1.eof then begin
      id_mesa:=ModuloBD.qSS_Q1.fieldbyname('proximo').asstring;
    end;
    if trim(id_mesa)='' then begin
      s:='SELECT max(id_mesa)+1 as proximo FROM mesahist';
      ModuloBD.qSS_Q1.close;
      ModuloBD.qSS_Q1.SQL.clear;
      ModuloBD.qSS_Q1.sql.add(s);
      try
        ModuloBD.qSS_Q1.open;
        if not ModuloBD.qSS_Q1.eof then begin
          id_mesa:=ModuloBD.qSS_Q1.fieldbyname('proximo').asstring;
        end;
      except
        showmessage('PROBLEMA AL BUSCAR EL PROXIMO ID DE MESA');
        rollback:=true;
      end;
    end;
    if trim(id_mesa)='' then
      id_mesa:='1';
  except
    showmessage('PROBLEMA AL BUSCAR EL PROXIMO ID DE MESA');
    rollback:=true;
  end;

  if rollback then goto fin;

  ModuloBD.qSS_Q1.close;
  ModuloBD.qSS_Q1.SQL.clear;
  ModuloBD.qSS_Q1.sql.add(' INSERT INTO mesa (ID_MESA, CREADOR, ABIERTA, CERRADA, NUMERO, INVITADOS, CONSUMO, DESCUENTO, PROPINA, TIPO_DOCTO, NDOC, ESTADO, ID_CLIENTE, ID_TIPOVENTA, TDOCTO, ID_CENTROINGRESO, ctaImpresa) VALUES ('
            +' '+id_mesa+','
            +' '+id_operador+','
            +''''+TimeTostr(now) + ''','
            +''''+TimeTostr(now) + ''','
            + '''0'','
            + '''0'','
            + '''0'','
            + '''0'','
            + '''0'','
            + '''NOTA DE CREDITO Nº '+txt_nfactura.text+''','
            + ''''+txt_nfactura.text+''','
            + '''A'','
            + ''''+id.caption+''','
            + '''1'','
            + '''' + stringreplace(lbl_total.caption,',','',[rfReplaceall]) + ''','
            + ''''+id_centroingreso+''','
            + '''0'')');
  try
    ModuloBD.qSS_Q1.execsql;
  except
    showmessage('PROBLEMA AL GRABAR EL ENCABEZADO DE LA NOTA DE CRÉDITO');
    rollback:=true;
  end;

  if rollback then goto fin;


  //---encabezado--------


  //--- detalle ----

  for i:=1 to sg_facturar.RowCount-1 do begin
    If (trim(sg_facturar.cells[0,i])<> '') then begin
      ModuloBD.qSS_Q1.close;
      ModuloBD.qSS_Q1.sql.clear;
      s:=' INSERT INTO detalle_docto_cliente (ID_MESA, ID_TIPODOCTO, NDOC, DESC_PROD, PRECIOUNIT, CANTIDAD) VALUES ('
        +' '+id_mesa+','
        +' '+IntTostr(cbx_tipo_docto.keyvalue)+','
        + txt_nfactura.text + ','
        + ''''+ sg_facturar.cells[2,i] + ''','
        + ''''+ stringreplace(sg_facturar.cells[4,i],',','',[rfReplaceall]) + ''','
        + ''''+ stringreplace(sg_facturar.cells[3,i],',','',[rfReplaceall]) + ''')';
      ModuloBD.qSS_Q1.sql.add(s);
      try
        ModuloBD.qSS_Q1.execsql;
      except
        showmessage('PROBLEMA AL GRABAR EL DETALLE DE LA NOTA DE CRÉDITO');
        rollback:=true;
      end;
      if rollback then goto fin;
    end;
  end;

  id_turno:=FnSelectTurno;
  LogTransaccion(StrToInt(id_operador),22,'Crea Nota de Crédito nº '+txt_nfactura.text,StrToInt(id_mesa),0,id_turno);

  if rollback then goto fin;

update_numero:

  If lbl_docs.Caption<>'Documentos Ticket' then begin
    for i:=1 to sg_facturar.rowcount-1 do begin
      If (trim(sg_facturar.cells[0,i])<> '') then begin
        s:='UPDATE detalle_docto_cliente SET '
        +' nota_credito='''+txt_nfactura.text+'''  '
        +' WHERE '
        +' id_mesa='+sg_facturar.cells[0,i]+' '
        +' and ndoc='+sg_facturar.cells[1,i]+' '
        +' and id_tipodocto='+sg_facturar.cells[7,i];

        ModuloBD.qSS_Q1.close;
        ModuloBD.qSS_Q1.SQL.clear;
        ModuloBD.qSS_Q1.sql.add(s);
        try
          ModuloBD.qSS_Q1.execsql;
        except
          showmessage('Problema al actualizar detalle origen.');
          rollback:=true;
        end;

        if rollback then goto fin;
      end;
    end;
  end;

  if rollback then goto fin;

  If lbl_docs.Caption='Documentos Ticket' then begin
    for i:=1 to sg_facturar.RowCount-1 do begin
      if trim(sg_facturar.cells[0,i])<>'' then begin
        s:='UPDATE fpago_mesahist SET '
        +' nota_credito='''+txt_nfactura.text+'''  '
        +' WHERE '
        +' id_mesa='+sg_facturar.cells[0,i];

        ModuloBD.qSS_Q1.close;
        ModuloBD.qSS_Q1.SQL.clear;
        ModuloBD.qSS_Q1.sql.add(s);
        try
          ModuloBD.qSS_Q1.execsql;
        except
          showmessage('Problema al actualizar fpago_mesahist con nº de Nota de crédito');
          rollback:=true;
        end;
      end;
    end;
  end;

  s:='UPDATE docto_cliente SET '
  +' ndocto='''+txt_nfactura.text+'''  '
  +' WHERE '
  +' id_mesa='+id_mesa+' '
  +' and id_tipodocto='+IntTostr(cbx_tipo_docto.keyvalue);

  ModuloBD.qSS_Q1.close;
  ModuloBD.qSS_Q1.SQL.clear;
  ModuloBD.qSS_Q1.sql.add(s);
  try
    ModuloBD.qSS_Q1.execsql;
  except
    showmessage('Problema al actualizar encabezado');
    rollback:=true;
  end;

  if rollback then goto fin;

  s:='UPDATE detalle_docto_cliente SET '
  +' ndoc='''+txt_nfactura.text+'''  '
  +' WHERE '
  +' id_mesa='+id_mesa;

  ModuloBD.qSS_Q1.close;
  ModuloBD.qSS_Q1.SQL.clear;
  ModuloBD.qSS_Q1.sql.add(s);
  try
    ModuloBD.qSS_Q1.execsql;
  except
    showmessage('Problema al actualizar detalle de Nota de Credito.');
    rollback:=true;
  end;

  if rollback then goto fin;

  s:='delete from docto_cliente where id_mesa= ' + id_mesa;
  ModuloBD.qSS_Q1.close;
  ModuloBD.qSS_Q1.SQL.clear;
  ModuloBD.qSS_Q1.sql.add(s);
  try
    ModuloBD.qSS_Q1.execsql;
  except
    showmessage('Problema al limpiar documento.');
    rollback:=true;
  end;

  if rollback then goto fin;

  s:='update mesa set tipo_docto=''NOTA DE CREDITO Nº '+txt_nfactura.text+''', ndoc='''+txt_nfactura.text+''' where id_mesa= ' + id_mesa;
  ModuloBD.qSS_Q1.close;
  ModuloBD.qSS_Q1.SQL.clear;
  ModuloBD.qSS_Q1.sql.add(s);
  try
    ModuloBD.qSS_Q1.execsql;
  except
    showmessage('Problema al limpiar documento.');
    rollback:=true;
  end;

  if rollback then goto fin;

  //Function ImprimeDocto(id_cliente,id_docto,Ndoc,NRows,invitados,Id_mesa,Nmesa:integer;Consumo:real;Comentario:string):Boolean;

  respuesta:=IDNO;

  While respuesta = IDNO do begin
   // application.ProcessMessages;
    ImprimeDocto(StrToInt(id.caption),cbx_tipo_docto.keyvalue,StrToInt(txt_nfactura.text),1000,0,StrToInt(Id_mesa),0,0,'Impresion de factura Venta '+txt_nfactura.text);
   // application.ProcessMessages;
    respuesta:= application.MessageBox(pchar('¿SE IMPRIMIÓ BIEN LA NOTA DE CRÉDITO?'+#13#13+'Presione "NO" para imprimirla denuevo. '+#13+'Presione "CANCEL" para cancelar.'),'',MB_YESNOCANCEL);
    if respuesta=IDNO then begin
      code:=1;
      While code <> 0 do begin
        s:=inputbox('','INGRESE NUEVO CORRELATIVO DE NOTA DE CRÉDITO:',txt_nfactura.text);
        val(s,i,code);

        if code=0 then begin
          txt_nfactura.text:=s;

          ModuloBD.qSS_Q1.close;
          ModuloBD.qSS_Q1.sql.clear;
          ModuloBD.qSS_Q1.sql.add('select * from docto_cliente where ndocto = '''+txt_nfactura.text+''' and id_tipodocto = '+IntToStr(cbx_tipo_docto.keyvalue));
          ModuloBD.qSS_Q1.Open;

          If not ModuloBD.qSS_Q1.eof then begin
            respuesta:= application.MessageBox(pchar('YA EXISTE ESA NOTA DE CRÉDITO EN SISTEMA.'+#13#13+'¿ INTENTAR CON OTRO NÚMERO ?'),'',MB_YESNO);
            if respuesta = IDYES then
              code:=1;
            if respuesta = IDNO then begin
              respuesta:=IDCANCEL;
              rollback:=true;
            end;
          end else
            goto update_numero;
        end;
      end;

    end;
  end;

  if respuesta=IDCANCEL then
    rollback:=true;


fin:
  If rollback then begin
    ModuloBD.qSS_Q1.Close;
    ModuloBD.qSS_Q1.SQL.clear;
    ModuloBD.qSS_Q1.sql.add('rollback');
    ModuloBD.qSS_Q1.execsql;
  end else begin
    ModuloBD.qSS_Q1.Close;
    ModuloBD.qSS_Q1.SQL.clear;
    ModuloBD.qSS_Q1.sql.add('commit');
    ModuloBD.qSS_Q1.execsql;
    showmessage('DATOS GUARDADOS');
    btn_facturar.Enabled:=false;
  end;


end;

procedure TfrmEmiteNotaCredito.cbx_tipo_doctoExit(Sender: TObject);
var i:integer;
begin
  if not qSS_Qtipo_docto.eof then begin
    ModuloBD.qSS_Q1.Close;
    ModuloBD.qSS_Q1.SQL.clear;
    i:=cbx_tipo_docto.keyvalue;
    ModuloBD.qSS_Q1.SQL.add('select max(cast(ndocto as signed))+1 as proxima from docto_cliente where id_tipodocto='+IntTostr(i));
    ModuloBD.qSS_Q1.open;
    txt_nfactura.text:=ModuloBD.qSS_Q1.fieldbyname('proxima').asstring;
  end else
    txt_nfactura.text:='';
end;

procedure TfrmEmiteNotaCredito.cbx_tipo_doctoKeyPress(Sender: TObject;
  var Key: Char);
begin
  if key=chr(13) then
    cbx_tipo_doctoExit(Sender);
end;

procedure TfrmEmiteNotaCredito.txt_nfacturaKeyPress(Sender: TObject;
  var Key: Char);
begin
  If not (key in ['0'..'9',chr(8)]) then key:=chr(0);
end;

procedure TfrmEmiteNotaCredito.txt_buscaChange(Sender: TObject);
begin
 // frmAdminClientes_v2.BuscarTextoGrilla(sg_clientes,2,txt_busca.Text);
 btn_buscaClick(Sender);
end;

end.
