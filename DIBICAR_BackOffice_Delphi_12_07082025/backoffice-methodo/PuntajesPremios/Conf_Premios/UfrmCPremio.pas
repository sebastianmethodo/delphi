unit UfrmCPremio;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Db, DBTables, DBCtrls, DBCGrids, Buttons, Grids,
  DBGrids, Aligrid, icongrid, ActnList;

type
  TfrmCPremio = class(TForm)
    GroupBox1: TGroupBox;
    lbl_Cod: TLabel;
    lbl_Tipo: TLabel;
    lbl_Nombre: TLabel;
    lbl_Producto: TLabel;
    lbl_Puntaje: TLabel;
    lbl_Valor: TLabel;
    txt_cod: TEdit;
    cbx_tipop: TComboBox;
    txt_nombre: TEdit;
    txt_puntaje: TEdit;
    chk_selecpro: TCheckBox;
    dblx_producto: TDBLookupComboBox;
    txt_desc: TEdit;
    txt_idpro: TEdit;
    Q1: TQuery;
    DSpropremio: TDataSource;
    Qpro: TQuery;
    btn_Salir: TBitBtn;
    bnt_grabar: TBitBtn;
    btn_Nuevo: TBitBtn;
    QPremio: TQuery;
    IntegerField1: TIntegerField;
    IntegerField2: TIntegerField;
    FloatField1: TFloatField;
    StringField1: TStringField;
    DPremio: TDataSource;
    btn_Borrar: TBitBtn;
    QProductos: TQuery;
    Q: TQuery;
    G: TStringAlignGrid;
    lbl_Item: TLabel;
    cboValor: TDBLookupComboBox;
    DValor: TDataSource;
    QValor: TQuery;
    QPuntosVirtuales: TQuery;
    GroupBox2: TGroupBox;
    txtPVCumpleanos: TEdit;
    Label1: TLabel;
    procedure bnt_grabarClick(Sender: TObject);
    procedure btn_SalirClick(Sender: TObject);
    procedure txt_puntajeKeyPress(Sender: TObject; var Key: Char);
    procedure txt_descepKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure cbx_tipopChange(Sender: TObject);
    procedure chk_selecproClick(Sender: TObject);
    procedure dblx_productoClick(Sender: TObject);
    procedure btn_NuevoClick(Sender: TObject);
    procedure btn_BorrarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure GClick(Sender: TObject);
    procedure txtPVCumpleanosKeyPress(Sender: TObject; var Key: Char);

  private
    { Private declarations }
  public
    Function PQuery(var query:TQuery;sql:string;tipo:char;enCasodeError:string):boolean;
    { Public declarations }
    procedure LlenaGrid(grilla:TStringAlignGrid; Query:TQuery;  medidas:array of integer; cols_derecha: array of integer);
  end;

var
  frmCPremio:TfrmCPremio;

implementation

{$R *.DFM}
//***************************************************************************//
procedure TfrmCPremio.bnt_grabarClick(Sender: TObject);
   var
    s,tipo:string;
    num_premio:string;
    n_premio:integer;
begin
  //VALIDACION
  if txt_nombre.text='' then begin
     Application.MessageBox('¡Ingrese el nombre!','Error',MB_OK+MB_ICONWARNING);
     txt_nombre.setfocus;
     exit;
  end;
  if txt_puntaje.text='' then begin
     Application.MessageBox('¡Ingrese el puntaje!','Error',MB_OK+MB_ICONWARNING);
     txt_puntaje.setfocus;
     exit;
  end;

  if IntToStr(cbx_tipop.ItemIndex + 1) <> '1' then
    begin
      if cbx_tipop.text='' then begin
        Application.MessageBox('¡Seleccione el tipo!','Error',MB_OK+MB_ICONWARNING);
        cbx_tipop.setfocus;
        exit;
      end;
      if cboValor.Text='' then begin
       Application.MessageBox('¡Seleccione el porcentaje de descuento!','Error',MB_OK+MB_ICONWARNING);
       //cboValor.setfocus;
       exit;
      end;
  end;

  //INGRESO

  tipo:= IntToStr(cbx_tipop.ItemIndex + 1); //transforma numerico a texto

  s:='select max(id_premio) as maximo from premio';
  PQuery(Q1,s,'o','tratando de consultar');
  num_premio:=Q1.Fieldbyname('maximo').asstring;
  n_premio:=StrToIntDef(num_premio,0)+1;
  num_premio:=IntToStr(n_premio);

  // Ingreso nuevo INSERT
  if txt_cod.text = '' then begin
    if tipo='1' then begin           // Regalo producto
      //Consultar si ya existe el producto
      s:='select valor from premio where '
      +'valor="'+IntToStr(dblx_producto.KeyValue)+'" and '
      +'factor=1';
      PQuery(Q1,s,'o','tratando de consultar');
      if Not Q1.Eof then
      begin
         Application.MessageBox('¡Este producto ya existe!','Error',MB_OK+MB_ICONERROR);
         dblx_producto.SetFocus;
         Exit;
      end;
      txt_desc.Text:=Qpro.Fieldbyname('descripcion').asstring;
      txt_idpro.Text:=Qpro.Fieldbyname('id_producto').asstring;
      s:=' insert into premio (id_premio,nombre,puntaje,factor,valor) values'
      +'("'+num_premio+'","'+txt_nombre.Text+'","'+txt_puntaje.Text+'","'+tipo+'","'+txt_idpro.Text+'")';
      PQuery(Q1,s,'e','tratando de grabar');
    end else if tipo='2' then begin  // Descuento en porcentaje
      //Consultar si ya existe el descuento
      s:='select valor from premio where '
      +'valor="'+IntToStr(cboValor.KeyValue)+'" and '
      +'factor=2';
      PQuery(Q1,s,'o','tratando de consultar');
      if Not Q1.Eof then
      begin
         Application.MessageBox('¡Este descuento ya existe!','Error',MB_OK+MB_ICONERROR);
         cboValor.SetFocus;
         Exit;
      end;
      s:=' insert into premio (id_premio,nombre,puntaje,valor,factor) values'
      +'("'+num_premio+'","'+txt_nombre.Text+'","'+txt_puntaje.Text+'","'+IntToStr(cboValor.KeyValue)+'","'+tipo+'")';
      PQuery(Q1,s,'e','tratando de grabar');
    end;
  end else begin
   //UPDATE
    if tipo='1' then begin
      //Consultar si ya existe el producto
      s:='select valor from premio where '
      +'valor="'+IntToStr(dblx_producto.KeyValue)+'" and '
      +'factor=1 and id_premio<>"'+txt_cod.Text+'"';
      PQuery(Q1,s,'o','tratando de consultar');
      if Not Q1.Eof then
      begin
         Application.MessageBox('¡Este producto ya existe!','Error',MB_OK+MB_ICONERROR);
         dblx_producto.SetFocus;
         Exit;
      end;
      txt_desc.Text:=Qpro.Fieldbyname('descripcion').asstring;
      txt_idpro.Text:=Qpro.Fieldbyname('id_producto').asstring;
      s:=' update premio set nombre="'+txt_nombre.text+'",'
      +' factor="'+tipo+'",puntaje="'+txt_puntaje.Text+'",valor="'+txt_idpro.Text+'"'
      +' WHERE id_premio="'+txt_cod.text+'"';
      PQuery(Q1,s,'e','tratando de grabar');
    end else if tipo='2' then begin
      //Consultar si ya existe el descuento
      s:='select valor from premio where '
      +'valor="'+IntToStr(cboValor.KeyValue)+'" and '
      +'factor=2 and id_premio<>"'+txt_cod.Text+'"';
      PQuery(Q1,s,'o','tratando de consultar');
      if Not Q1.Eof then
      begin
         Application.MessageBox('¡Este descuento ya existe!','Error',MB_OK+MB_ICONERROR);
         cboValor.SetFocus;
         Exit;
      end;
      s:=' update premio set nombre="'+txt_nombre.text+'",'
      +' valor="'+IntToStr(cboValor.KeyValue)+'",factor="'+tipo+'",puntaje="'+txt_puntaje.Text+'"'
      +' WHERE id_premio="'+txt_cod.text+'"';
      PQuery(Q1,s,'e','tratando de grabar');
    end;
  end;

  //GRABAR LOS PUNTOS VIRTUALES
  //FECHA DE CUMPLEAÑOS
  s:='UPDATE parametro SET valor="'+txtPVCumpleanos.Text+'" WHERE codigo=17';
  PQuery(QPuntosVirtuales,s,'e','Tratando de grabar puntos virtuales');

 //actualizamos la grilla
 s:='select id_premio, nombre, puntaje, factor, valor from premio order by factor,nombre';
 PQuery(Q,s,'o','Consulta premios');
 LlenaGrid(G, Q, [-1,200,50,50,50], [2,3,4,5]);
 Application.MessageBox('Datos grabados correctamente','Mensaje',MB_OK+MB_ICONINFORMATION);
 btn_nuevo.Click;
end;
//***************************************************************************//
  //---funcion--
Function TfrmCPremio.PQuery(var query:TQuery;sql:string;tipo:char;enCasodeError:string):boolean;
var
 arch:textfile;
 //q:TQuery;
begin
  Query.SQL.Clear;
  Query.SQL.Add(sql);
  PQuery:=true;
  try
    if tipo='o' then
      Query.Open;
    if tipo='e' then

      Query.ExecSQL;
//    Writeln(arch,'Fecha: '+DateTimeToStr(Now)+' SQL: '+sql);
  except
    on E:EDBEngineError do begin
                                {MessageDlg('El programa ha realizado una operación no válida. Por Favor, notifique a su distribuidor'+chr(VK_RETURN)+
                                           'NO SE PODRÁ REALIZAR CIERRE', mtWarning, [mbOk], 0);}
                                AssignFile(arch,'vigilante.txt');
                                {$i-}
                                append(arch);
                                {$i+}
                                if IOResult<>0 then
                                    Rewrite(arch);
                                Writeln(arch,'************************************************');
                                Writeln(arch,'Fecha: '+DateTimeToStr(Now));
                                Writeln(arch,'Nombre Query: '+query.name);
                                Writeln(arch,'Sentencia: '+sql);
                                Writeln(arch,'');
                                Writeln(arch,'Mensaje Error: ');
                                Writeln(arch,E.message);
                                Writeln(arch,'');
                                Writeln(arch,'Acción Realizada: '+encasodeerror);
                                Writeln(arch,'************************************************');
                                Writeln(arch,'');
                                CloseFile(arch);
                                Pquery:=false;
                               { Query.sql.clear;
                                Query.sql.add('update Conf_sistema set error=true');
                                Query.execsql;}
                               Query.sql.clear;
                               Query.sql.add('insert into Bitacora (fecha,hora,descripcion) values ('
                                 +'"'+ DateToStr(date)+'",'
                                 +'"'+ TimeToStr(time)+'","'
                                 +   EncasodeError+' '+(sql)+'")');
                               //showmessage(query.sql.text);
                               try
                               Query.execsql;
                               except
                               end;

                           end;
  end;

end;
//***************************************************************************//
procedure TfrmCPremio.btn_SalirClick(Sender: TObject);
begin
  close;
  //application.terminate;
end;
//***************************************************************************//
procedure TfrmCPremio.txt_puntajeKeyPress(Sender: TObject; var Key: Char);
begin
if not(ord(key)in[48..57,8])then
    key:=chr(0);
end;
//***************************************************************************//
procedure TfrmCPremio.txt_descepKeyPress(Sender: TObject; var Key: Char);
begin
   if not(ord(key)in[48..57,8])then
    key:=chr(0);
end;
//***************************************************************************//
procedure TfrmCPremio.FormShow(Sender: TObject);
var tipo,s:string;
begin

  txt_nombre.SetFocus;
  txt_nombre.text:='';
  cbx_tipop.ItemIndex:=0;
  txt_puntaje.text:='';
  cboValor.ListFieldIndex:=-1;

  s:='select valor from parametro where codigo=16';
  PQuery(Q1,s,'o','Buscando tipo');

  if not Q1.Eof then begin
    cbx_tipop.ItemIndex:=Q1.fieldbyname('valor').asinteger - 1;
    tipo:= IntToStr(cbx_tipop.ItemIndex + 1);
    if tipo='1' then begin
      dblx_producto.Enabled:=true;
      dblx_producto.Color:= clWhite;
      chk_selecpro.Enabled:=true;
      chk_selecpro.Color:=clWhite;
      cboValor.ListFieldIndex:=-1;
      cboValor.Enabled:=false;
      dblx_producto.Enabled:=true;
      dblx_producto.Color:= clWhite;

      QPro.close;
      QPro.sql.clear;
      QPro.sql.add('select id_producto,descripcion from producto order by descripcion');
      QPro.open;

      If not Qpro.eof then begin
        Qpro.First;
        dblx_producto.KeyValue:=Qpro.fieldbyname('id_producto').asinteger;
      end;

    end else if tipo='2' then begin
      chk_selecpro.Enabled:=false;
      chk_selecpro.Color:=clInactiveCaption;
      cboValor.Enabled:=true;
      dblx_producto.Enabled:=false;
      dblx_producto.Color:=clInactiveCaption;
      //txt_descep.Text:=d;

    end else if tipo='3' then begin

      chk_selecpro.Enabled:=false;
      chk_selecpro.Color:=clInactiveCaption;
      cboValor.Enabled:=true;
      dblx_producto.Enabled:=false;
      dblx_producto.Color:=clInactiveCaption;
//      txt_descep.Text:=d;

    end;
  end;

  if txt_cod.Text<>'' then begin

    s:='select id_premio,nombre,factor,puntaje_premio,valor,id_producto,descripcion from premio where id_premio='+txt_cod.text;
    PQuery(Q1,s,'o','tratando de grabar');


    if not Q1.eof then begin
      cbx_tipop.ItemIndex:=Q1.fieldbyname('factor').asinteger-1;
     if cbx_tipop.ItemIndex=0 then begin
        chk_selecpro.Enabled:=true;
        chk_selecpro.Color:=clWhite;
        cboValor.ListFieldIndex:=-1;
        cboValor.Enabled:=false;
        dblx_producto.Enabled:=true;
        dblx_producto.Color:= clWhite;
         {s:='select id_producto,descripcion from producto order by descripcion';
         PQuery(Qpro,s,'o','tratando de grabar'); }
        If not Qpro.eof then begin
          dblx_producto.KeyValue:=Q1.fieldbyname('id_producto').asinteger;


          txt_nombre.text:=Q1.fieldbyname('nombre').asstring;
          cbx_tipop.ItemIndex:=Q1.fieldbyname('factor').asinteger-1;
          txt_nombre.text:=Q1.fieldbyname('nombre').asstring;
          txt_puntaje.text:=Q1.fieldbyname('puntaje_premio').asstring;
          cbx_tipop.ItemIndex:=Q1.fieldbyname('factor').asinteger-1;
          cboValor.KeyField:=Q1.fieldbyname('valor').asstring;
        end;
      end else if cbx_tipop.ItemIndex=1 then begin

        chk_selecpro.Enabled:=false;
        chk_selecpro.Color:=clInactiveCaption;
        cboValor.Enabled:=true;
        dblx_producto.Enabled:=false;
        dblx_producto.Color:=clInactiveCaption;
        //txt_descep.Text:=d;
        txt_nombre.text:=Q1.fieldbyname('nombre').asstring;
        cbx_tipop.ItemIndex:=Q1.fieldbyname('factor').asinteger-1;
        txt_nombre.text:=Q1.fieldbyname('nombre').asstring;
        txt_puntaje.text:=Q1.fieldbyname('puntaje_premio').asstring;
        cbx_tipop.ItemIndex:=Q1.fieldbyname('factor').asinteger-1;
        cboValor.KeyField:=Q1.fieldbyname('valor').asstring;

      end else if cbx_tipop.ItemIndex=2 then begin

        chk_selecpro.Enabled:=false;
        chk_selecpro.Color:=clInactiveCaption;
        cboValor.Enabled:=true;
        dblx_producto.Enabled:=false;
        dblx_producto.Color:=clInactiveCaption;
        //txt_descep.Text:=d;
        txt_nombre.text:=Q1.fieldbyname('nombre').asstring;
        cbx_tipop.ItemIndex:=Q1.fieldbyname('factor').asinteger-1;
        txt_nombre.text:=Q1.fieldbyname('nombre').asstring;
        txt_puntaje.text:=Q1.fieldbyname('puntaje_premio').asstring;
        cbx_tipop.ItemIndex:=Q1.fieldbyname('factor').asinteger-1;
        cboValor.KeyField:=Q1.fieldbyname('valor').asstring;

      end;
    end;
  end;
end;
//***************************************************************************//
procedure TfrmCPremio.cbx_tipopChange(Sender: TObject);
   var sql:string;
begin

    // Regalo Producto
    if cbx_tipop.ItemIndex=0 then begin
        chk_selecpro.Enabled:=true;
        cboValor.KeyValue:=0;
         if chk_selecpro.Checked=false then begin

           cboValor.Enabled:=false;
           dblx_producto.Enabled:=true;

          sql:='select id_producto,descripcion '
              +'from producto order by descripcion';
          PQuery(QProductos,sql,'o','Tratando de consultar');

           If not Qpro.eof then begin
             Qpro.First;
             dblx_producto.KeyValue:=Qpro.fieldbyname('id_producto').asinteger;
           end;
         end else if chk_selecpro.Checked=true then begin

           dblx_producto.KeyField:=Qpro.Fieldbyname('id_producto').asstring;
           cboValor.Enabled:=false;
           dblx_producto.Enabled:=true;

           QPro.sql.clear;
           QPro.sql.add('select id_producto,descripcion from producto order by descripcion');
           QPro.open;
           QPro.close;
            If not Qpro.eof then begin
             Qpro.First;
             dblx_producto.KeyValue:=Qpro.fieldbyname('id_producto').asinteger;
           end;
         end;
    // Regalo descuento en porcentaje
    end else if cbx_tipop.ItemIndex=1 then begin
      chk_selecpro.Enabled:=false;
      cboValor.Enabled:=true;
      dblx_producto.Enabled:=false;
      dblx_producto.KeyValue:=0;
//      txt_descep.Text:=d;
    end;
    txt_nombre.SetFocus;
end;
//***************************************************************************//
procedure TfrmCPremio.chk_selecproClick(Sender: TObject);
begin
  //TXT_COD.TEXT<>''
 // if txt_cod.Text<>'' then begin
    //CHEQUED = TRUE
    if chk_selecpro.Checked=true then begin  //valida si esta activo el checkbox
      chk_selecpro.Enabled:=true;
      Qpro.sql.clear;
      Qpro.sql.add('SELECT p.id_producto,p.descripcion FROM '
      +' producto p,familia f where p.id_familia=f.id_familia and f.descripcion="PREMIOS"');
      Qpro.open;
      If not Qpro.eof then begin
        Qpro.First;
        dblx_producto.KeyValue:=Qpro.fieldbyname('id_producto').asinteger;
      end;
      txt_desc.Text:=Qpro.Fieldbyname('descripcion').asstring;
      txt_idpro.Text:=Qpro.Fieldbyname('id_producto').asstring;
      cboValor.Enabled:=false;
      dblx_producto.Enabled:=true;
    end;
    //CHEQUED = FALSE
    if chk_selecpro.Checked=false then begin
      cboValor.Enabled:=false;
      dblx_producto.Enabled:=true;
      QPro.close;
      QPro.sql.clear;
      QPro.sql.add('select id_producto,descripcion from producto order by descripcion');
      QPro.open;
      If not Qpro.eof then begin
        Qpro.First;
        dblx_producto.KeyValue:=Qpro.fieldbyname('id_producto').asinteger;
      end;
      txt_desc.Text:=Qpro.Fieldbyname('descripcion').asstring;
      txt_idpro.Text:=Qpro.Fieldbyname('id_producto').asstring;
    end;
    dblx_producto.setfocus;
  //end;
end;
//***************************************************************************//
procedure TfrmCPremio.dblx_productoClick(Sender: TObject);
  var p:string;
begin
    if chk_selecpro.Checked=true then begin

      p:='SELECT p.id_producto,p.descripcion FROM producto p,familia f where p.id_familia=f.id_familia and f.descripcion="PREMIOS"';
      PQuery(Qpro,p,'o','Abrir Familia Premios');

      if not qpro.Eof then begin

        chk_selecpro.Enabled:=true;

        txt_desc.Text:=Qpro.Fieldbyname('descripcion').asstring;
        txt_idpro.Text:=Qpro.Fieldbyname('id_producto').asstring;
        cboValor.Enabled:=false;
        dblx_producto.Enabled:=true;

      end;
    end else if chk_selecpro.Checked=false then begin

      p:='select id_producto,descripcion from producto';
      PQuery(Qpro,p,'o','Abrir Familia Premios');

      cboValor.Enabled:=false;
      dblx_producto.Enabled:=true;
      txt_desc.Text:=Qpro.Fieldbyname('descripcion').asstring;
      txt_idpro.Text:=Qpro.Fieldbyname('id_producto').asstring;

    end;
end;
//***************************************************************************//
procedure TfrmCPremio.btn_NuevoClick(Sender: TObject);
begin
    txt_cod.text:='';
    cbx_tipop.text:='';
    txt_nombre.text:='';
    txt_puntaje.text:='';
    chk_selecpro.state:=cbunchecked;
    txt_puntaje.text:='';
    cboValor.ListFieldIndex:=-1;
    cbx_tipop.SetFocus;
    cbx_tipop.itemindex:=-1;    //deja vacio tipos
    dblx_producto.KeyValue:=0; //deja vacio productos
    cboValor.KeyValue:=0;      //deja vacio valores
end;
//***************************************************************************//
procedure TfrmCPremio.btn_BorrarClick(Sender: TObject);
var s:string;
begin
  if txt_cod.text='' then
  begin
     Application.MessageBox('¡Debe seleccionar el item a eliminar!','Error',MB_OK+MB_ICONWARNING);
     exit;
  end;

  if txt_cod.text<>'' then begin
    if Application.MessageBox('¿Está seguro de eliminar?','Pregunta', MB_YESNO+MB_ICONQUESTION)=IdNo then exit;
    //s:='delete from premio where id_premio='+IntToStr(QPremio.Id_premio.Asinteger);
    s:='delete from premio where id_premio="'+txt_cod.text+'"';
    QPremio.close;
    frmCPremio.PQuery(QPremio,s,'e','tratando de borrar');
    //actualizamos la grilla nuevamente
    s:='select id_premio, nombre, puntaje, factor, valor from premio order by factor,nombre';
    PQuery(Q,s,'o','Consulta premios');
    LlenaGrid(G, Q, [-1,200,50,50,50], [2,3,4,5]);
    btn_NuevoClick(Sender);
    
  end;
end;
//***************************************************************************//
procedure TfrmCPremio.FormActivate(Sender: TObject);
var sql:string;
begin
  //llenamos la grilla
  sql:='select id_premio, nombre, puntaje, factor, valor from premio order by factor,nombre';
  PQuery(Q,sql,'o','Consulta premios');
  LlenaGrid(G, Q, [-1,200,50,50,50], [2,3,4,5]);

  //LEER PUNTOS VIRTUALES (CUMPLEAÑOS)
  if Trim(QPuntosVirtuales.FieldByName('valor').AsString)<>'' then
     txtPVCumpleanos.Text:=QPuntosVirtuales.FieldByName('valor').AsString;
end;
//***************************************************************************//
procedure TfrmCPremio.LlenaGrid(grilla:TStringAlignGrid; Query:TQuery;  medidas:array of integer; cols_derecha: array of integer);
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
    grilla.CellFont[i,0].Style:=[fsBold];
  end;
  for i:=0 to high(medidas) do begin
    grilla.ColWidths[i]:=medidas[i];
  end;
  //----

  for i := 0 to Query.FieldCount - 1 do begin
    grilla.Cells[i,0]:=uppercase(copy(Query.Fields[i].FieldName,1,1))+lowercase(copy(Query.Fields[i].FieldName,2,length(Query.Fields[i].FieldName)));
    grilla.AlignCol[i]:=alLeft;
  end;

  for i:=0 to high(cols_derecha) do begin
    grilla.AlignCol[cols_derecha[i]]:=alRight;
    grilla.AlignCell[cols_derecha[i],0]:=alRight;
  end;

  agregar:=false;
  j:=1;
  While not Query.eof do begin
    for i:=0 to query.FieldCount-1 do begin
      grilla.Cells[i,j]:=query.Fields[i].asstring;
      grilla.CellFont[i,j].Style:=[];
    end;
    query.Next;
    if agregar then
      grilla.RowCount:=grilla.RowCount+1;
    j:=j+1;
    agregar:=true;
  end;

end;
//***************************************************************************//
procedure TfrmCPremio.GClick(Sender: TObject);
begin

        btn_NuevoClick(sender);
        cbx_tipop.itemindex:=-1;    //deja vacio tipos
        dblx_producto.KeyValue:=0; //deja vacio productos
        cboValor.KeyValue:=0;      //deja vacio valor

        //ENVIAMOS DATOS HACIA ARRIBA PARA PODER EDITAR
        //g.col:=2;
        if g.Cells[3,g.row]='1' then  // Si es Regalo producto (Factor 1)
        begin
           cbx_tipop.itemindex:=0;
           cboValor.Enabled:=false;
           dblx_producto.keyvalue:=g.cells[4,g.row];
           dblx_producto.enabled:=true;
           chk_selecpro.enabled:=true;
        end;

        if g.Cells[3,g.row]='2' then  // Si es Regalo descuento en porcentaje (Factor 2)
        begin
           cbx_tipop.itemindex:=1;
           dblx_producto.keyvalue:=0;
           dblx_producto.enabled:=false;
           chk_selecpro.enabled:=false;
           cboValor.Enabled:=True;
           cboValor.KeyValue:=g.cells[4,g.row];
        end;

        txt_cod.text:=g.cells[0,g.row];
        txt_nombre.text:=g.Cells[1,g.row];
        txt_puntaje.text:=g.Cells[2,g.row];

end;
//***************************************************************************//
procedure TfrmCPremio.txtPVCumpleanosKeyPress(Sender: TObject;
  var Key: Char);
begin
  if not(ord(key)in[48..57,8])then
     key:=chr(0);
end;

end.
