unit UFormIngreso;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, Db,  Menus, Mask,
  ComCtrls,shared, Data.Win.ADODB;

type
  TFormIngreso = class(TForm)
    DCompra: TDataSource;
    EOrden: TEdit;
    unidad: TEdit;
    Prov: TEdit;
    marca: TEdit;
    precio: TEdit;
    DataSource1: TDataSource;
    Label1: TLabel;
    Grabar: TButton;
    BtnSalir: TButton;
    GroupBox1: TGroupBox;
    Fecha: TLabel;
    Label3: TLabel;
    Orden: TEdit;
    Proveedor: TLabel;
    Nombre: TEdit;
    BBorrar: TButton;
    Pos: TEdit;
    Label2: TLabel;
    Codigo: TEdit;
    Label6: TLabel;
    Rut: TEdit;
    Label7: TLabel;
    Dv: TEdit;
    Label9: TLabel;
    MFecha: TDateTimePicker;
    Button2: TButton;
    Observacion: TEdit;
    DBGrid1: TDBGrid;
    Label4: TLabel;
    LTotal: TLabel;
    GroupBox2: TGroupBox;
    SgCompra: TStringGrid;
    GroupBox3: TGroupBox;
    txt_busca: TEdit;
    flag: TEdit;
    rdb_todos: TRadioButton;
    Borrar: TButton;
    art_tmp: TStringGrid;
    qSS_QRol: TADOQuery;
    qSS_Qinserta: TADOQuery;
    qSS_Qproveedor: TADOQuery;
    qSS_QLee: TADOQuery;
    qSS_QRoll: TADOQuery;
    qSS_QTodo: TADOQuery;
    qSS_Qorden: TADOQuery;
    qSS_QinsertaID_ORDEN: TIntegerField;
    qSS_QinsertaNORDEN: TIntegerField;
    qSS_QinsertaID_PROVEEDOR: TIntegerField;
    qSS_QinsertaFECHA_CREACION: TDateField;
    qSS_QinsertaESTADO: TWideStringField;
    qSS_QinsertaFECHA_MODIFICACION: TDateField;
    qSS_QinsertaID_OPERADOR: TIntegerField;
    qSS_QinsertaTOTAL_ORDEN: TFloatField;
    qSS_QinsertaGUIA: TWideStringField;
    qSS_Qinsertaobservacion: TWideStringField;
    qSS_QinsertaEXTERNA: TIntegerField;
    qSS_QinsertaEXT_NOMBRE: TWideStringField;
    qSS_QinsertaEXT_DIRECCION: TWideStringField;
    qSS_QinsertaEXT_FONO: TWideStringField;
    qSS_QinsertaFACTURA: TWideStringField;
    qSS_Qinsertaobservacion2: TWideStringField;
    qSS_QRolid_articulo: TIntegerField;
    qSS_Qproveedorid_proveedor: TAutoIncField;
    qSS_QproveedorRUT: TIntegerField;
    qSS_QproveedorDV: TWideStringField;
    qSS_QproveedorNOMBRE: TWideStringField;
    qSS_QproveedorGIRO: TWideStringField;
    qSS_QproveedorDIRECCION: TWideStringField;
    qSS_QproveedorCOMUNA: TWideStringField;
    qSS_QproveedorCIUDAD: TWideStringField;
    qSS_QproveedorTELEFONO_OP1: TWideStringField;
    qSS_QproveedorTELEFONO_OP2: TWideStringField;
    qSS_QproveedorFECHA_INGRESO: TWideStringField;
    qSSCom: TADOQuery;
    qSSComFecha_creacion: TDateField;
    qSSComfecha_modificacion: TDateField;
    qSSComEstado: TWideStringField;
    qSSComCantidad: TFloatField;
    qSSComPrecio: TFloatField;
    qSSComnombre: TWideStringField;
    qSSComid_articulo: TAutoIncField;
    qSSComNombre_1: TWideStringField;
    qSSComgiro: TWideStringField;
    qSSComTotal: TFloatField;
    qSSCompra: TADOQuery;
    qSSCompraid_articulo: TAutoIncField;
    qSSCompraNombre: TWideStringField;
    qSSCompraprecio: TBCDField;
    qSSCompraSinicial: TFMTBCDField;
    qSSCompraStock: TFloatField;
    qSSComprasmax: TFloatField;
    qSSCompradescripcion: TWideStringField;
    qSSComprasfinal: TFloatField;
    qSSCompraperiodo: TIntegerField;
    qSSCompramarca: TIntegerField;
    qSSComprasmin: TFloatField;

    procedure qSSCompraAfterCancel(DataSet: TDataSet);
    procedure FormActivate(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);

    procedure DBCompraDblClick(Sender: TObject);
    procedure GrabarClick(Sender: TObject);
    procedure BBorrarClick(Sender: TObject);
    procedure DBCompraKeyPress(Sender: TObject; var Key: Char);
    procedure DBCompraKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure txt_buscaChange(Sender: TObject);
    procedure rdb_todosClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormIngreso: TFormIngreso;
  sg1:TStringList;

procedure SetProveedor;

implementation

uses UFormCompra, UFormCantidad, UFormOrdencompra, UFrmPrintOC, MAIN,
  UFrmMProv,UFrmAyuda, FrmAlertaInvPausado, DmBD;
{$R *.DFM}
var
ii:integer;

procedure TFormIngreso.qSSCompraAfterCancel(DataSet: TDataSet);
begin
     qSSCompra.sql.Clear;
     qSSCompra.sql.Add('select * from articulo where Sinicial<=smin ');
     qSSCompra.open;

end;

procedure TFormIngreso.FormActivate(Sender: TObject);
var
coma:string;
sg:TStringList;
i,j,code:integer;
begin
    ii:=0;
    mfecha.date:=date;
    SgCompra.RowCount:=2;
    flag.Text:='0';
    for i:= 1 to  SgCompra.RowCount - 1 do
    begin
         sgcompra.Rows[i].clear;
    end;
      Sg := TStringList.Create;
      with sg do begin
        Add('Codigo');
        Add('Nombre');
        Add('Costo neto');
        Add('Stock actual');
        Add('Stock mínimo');
        Add('Diferencia mínima');
        Add('Stock máximo');
        end;
     sgCompra.Rows[0]:=sg;
     sg1:=sg;
     sg.free;
     coma:=char(39);

     ModuloBD.qSS_Qlee1.close;
     ModuloBD.qSS_Qlee1.sql.Clear;
     ModuloBD.qSS_Qlee1.sql.Add('select max(id_orden)  max1 from orden ');
     ModuloBD.qSS_Qlee1.open;

     i:=ModuloBD.qSS_Qlee1.FieldByName('max1').AsInteger;

     if ModuloBD.qSS_Qlee1.FieldByName('max1').AsInteger > i - 1 then
        i:= ModuloBD.qSS_Qlee1.FieldByName('max1').AsInteger+1;
     qSS_qinserta.sql.clear;
     qSS_qinserta.sql.Add('Insert into orden(id_orden,Norden) values('
     +  inttostr(i) + ','
     +  inttostr(i) + ')');
     qSS_qinserta.ExecSQL;
     orden.Text:=inttostr(i);
     orden.Enabled:=false;
     qSSCom.Close;
     qSSCom.Parameters[0].Value:='0';
     qSSCom.open;
     mfecha.Date:=date;
     Ltotal.Caption:='0';
     with qSSCompra do
     begin
          sql.Clear;
          sql.Add(lowercase('select a.id_articulo,a.Nombre,a.precio,sum(b.cantidad)'
          + ' Sinicial,sum(b.cantidad)- a.smin Stock,a.smax,a.descripcion,'
          + ' a.sfinal,a.periodo,'
          + ' a.marca,a.smin from stock_bodega b, articulo a where'
          + ' a.id_articulo=b.id_articulo group by a.id_articulo'
          + ',a.Nombre,a.precio,a.Sinicial,a.smax, a.descripcion,a.sfinal,'
          + 'a.periodo,a.marca,a.smin order by a.Nombre'));
          open
     end;
    qSSCompra.First;
    j:=1;
    for i:= 1 to qSSCompra.RecordCount do
    begin
              Sg := TStringList.Create;
              with sg do
              begin
                   Add(qSSCompraid_articulo.AsString);
                   Add(qSSCompranombre.AsString);
                   Add(Format('%12.2f',[qSSCompraprecio.AsFloat]));
                   Add(Format('%12.2f',[qSSCompraSinicial.AsFloat]));
                   Add(Format('%12.2f',[qSSComprasmin.AsFloat]));
                   Add(Format('%12.2f',[qSSCompraStock.AsFloat]));
                   Add(Format('%12.2f',[qSSComprasmax.AsFloat]));
              end;
              sgCompra.RowCount:=j+1;
              sgCompra.Rows[j]:=sg;
              j:=j+1;
              sg.free;

         qSSCompra.Next;
    end;
    Codigo.SetFocus;
end;

procedure TFormIngreso.BtnSalirClick(Sender: TObject);
var
coma:string;
i:integer;
begin
      coma:=char(39);

      qSS_QRol.sql.Clear;
      qSS_QRol.sql.Add('Delete from orden where id_orden = '
      +  Orden.Text );
      qSS_QRol.ExecSQL;

      qSS_QRol.sql.Clear;
      qSS_QRol.sql.Add('Delete from detalle_orden where id_orden = '
      +  Orden.Text );
      qSS_QRol.ExecSQL;
      qSS_QRol.sql.Clear;
      qSS_QRol.sql.Add('select Id_articulo from temcom ');
      qSS_QRol.open;
      If qSS_QRolId_articulo.AsString ='' then
      begin
           orden.Clear;
           modalresult:=1;
           qSSCompra.close;
           qSS_Qproveedor.close;
           qSS_Qinserta.close;
           ModuloBD.qSS_Qinserta1.close;
           qSS_QRoll.close;
           ModuloBD.qSS_Qinserta1.close;
           ModuloBD.qSS_QLLenaTab.close;
           qSS_Qlee.close;
           ModuloBD.qSS_Qlee1.close;
           qSSCom.close;
      end
      else
      begin
      //i:=0;
      qSS_QRol.First;
      for i:= 0 to qSS_QRol.RecordCount do
      begin
           ModuloBD.qSS_Qlee1.sql.Clear;
           ModuloBD.qSS_Qlee1.sql.Add('update articulo set marca=0, subida_cloud=0 where Id_articulo ='
           + qSS_QRolId_articulo.AsString );
           ModuloBD.qSS_Qlee1.ExecSQL;


           //i:=i+1;
           qSS_QRol.Next;
      end;
      end;

      ModuloBD.qSS_Qlee1.sql.Clear;
      ModuloBD.qSS_Qlee1.sql.Add('Delete from temcom where Id_articulo > 0');
      ModuloBD.qSS_Qlee1.ExecSQL;
      qSSCompra.sql.Clear;
      qSSCompra.sql.Add('Select a.id_articulo,a.nombre,a.precio,'
      +' sum(b.cantidad) Sinicial,sum(b.cantidad)- A.smin Stock,'
      +'a.smax,a.descripcion,a.sfinal,a.periodo,a.marca,a.smin '
      + 'from articulo A,Stock_bodega b  where a.id_articulo=b.id_articulo '
      + ' group by a.id_articulo,a.Nombre,A.precio,A.Sinicial,a.smax,'
      + ' a.descripcion,a.sfinal,a.periodo,a.marca,a.smin order by a.nombre' );


     orden.Enabled:=true;
     orden.Clear;
     prov.Clear;
     marca.Text:='0';
     modalresult:=1;
     qSSCompra.close;
       qSS_Qproveedor.close;
       qSS_Qinserta.close;
       ModuloBD.qSS_Qinserta1.close;
       qSS_QRoll.close;
       ModuloBD.qSS_Qinserta1.close;
       ModuloBD.qSS_QLLenaTab.close;
       qSS_Qlee.close;
       ModuloBD.qSS_Qlee1.close;
       qSSCom.close;
     Ltotal.Caption:='0';
     Nombre.Enabled:=true;
     Nombre.Clear;
end;

procedure TFormIngreso.BorrarClick(Sender: TObject);
var i,j:integer;
sg:TStringList;
begin

     if SgCompra.Rows[1].Strings[0] > '' then
     begin
          showmessage('Aun quedan articulos para comprar');
          exit;
     end;
     if prov.Text = '' then
     begin
         qSSCompra.sql.Clear;
         qSSCompra.sql.Add('Select a.id_articulo,a.nombre,a.precio,'
         + ' sum(b.cantidad) Sinicial,sum(b.cantidad)- a.smin Stock,'
         + ' a.smax,a.descripcion,a.sfinal,a.periodo,a.marca,a.smin '
         + ' from articulo a,Stock_bodega b where '
         + ' a.Id_articulo = b.Id_articulo '
         + ' group by a.id_articulo,a.Nombre,a.precio,a.Sinicial,a.smax,'
         + ' a.descripcion,a.sfinal,a.periodo,a.marca,a.smin order by a.nombre' );
     end
     else
     begin
          qSSCompra.sql.Clear;
          qSSCompra.sql.Add('Select a.id_articulo,a.nombre,a.precio,'
          +' sum(b.cantidad) Sinicial,sum(b.cantidad)- a.smin Stock,'
          +'a.smax,a.descripcion,a.sfinal,a.periodo,a.marca,a.smin '
          + 'from articulo a,Artprov p,Stock_bodega b where a.id_articulo = p.id_articulo'
          + ' and p.id_proveedor = ' +  Prov.Text
          + ' and a.Id_articulo = b.Id_articulo '
          + ' group by a.id_articulo,a.Nombre,a.precio,a.Sinicial,a.smax,'
          + ' a.descripcion,a.sfinal,a.periodo,a.marca,a.smin order by a.nombre' );
     end;
     qSSCompra.open;
     qSSCompra.First;
     j:=1;
     for i:= 1 to qSSCompra.RecordCount do
     begin
          Sg := TStringList.Create;
          with sg do
          begin

          end;
          sgCompra.RowCount:=j+1;
          sgCompra.Rows[j]:=sg;
          j:=j+1;
          sg.free;
          qSSCompra.Next;
     end;
     marca.Text:='1';

end;

procedure TFormIngreso.DBCompraDblClick(Sender: TObject);
var
j,i,code,jj:integer;
total1:real;
sg:TStringList;
coma,s:string;

begin
for jj :=0  to art_tmp.RowCount-1 do
    begin
        if (SgCompra.Rows[sgcompra.row].strings[0]=art_tmp.Rows[jj].Strings[0])  then
        begin
          ShowMessage('Se ha encontrado un error. Existe un articulo que tiene'+chr(13)
                     +'DOBLE entrada en la OC ('+SgCompra.Rows[sgcompra.row].strings[1]+')'+chr(13)
                    +'Favor corriga el problema.');
          rdb_todos.Checked:=True;
          rdb_todos.Checked:=False;
          txt_busca.Text:='';
          Exit;
        end;
        end;


     Pos.text:=IntToStr(SgCompra.Row);//para llevarse la posición de selección proveedor
     val(SgCompra.Rows[sgcompra.row].strings[0],i,code);
     if code = 0 then
      begin

        FormCompra.codarticulo:=strtoint(SgCompra.Rows[sgcompra.row].strings[0]);
        FormCompra.precio:=StrtoFloat(SgCompra.Rows[sgcompra.row].strings[2]);
        FormCompra.Ecant.Text:=SgCompra.Rows[sgcompra.row].strings[5];
       end
     else
       exit;
     coma:=char(39);
     val(orden.Text,i,code);
     if SgCompra.Rows[sgcompra.row].strings[0] <= ''  then
      begin
         Showmessage('No hay artículos para comprar');
         exit;
      end;
     if  prov.Text = '' then
      begin
         FormatSettings.ShortDateFormat:='YYYY-MM-DD';
         ModuloBD.qSS_Qinserta1.sql.Clear;
         ModuloBD.qSS_Qinserta1.sql.Add('update  Orden set Fecha_creacion =' + coma + datetostr(date) + coma + ','
         +' Estado=' + coma + 'N' + coma + 'where id_orden=' + Orden.Text);
         ModuloBD.qSS_QInserta1.ExecSQL;
         FormCompra.ShowModal;
         FormCompra.Destroy;
         Application.CreateForm(TFormCompra, FormCompra);
         setproveedor;
         for i:=0 to sgcompra.rowcount - 1 do
            sgcompra.Rows[i+1].clear;
         SgCompra.RowCount:=2;
         if marca.Text='0' then
          begin
              qSSCompra.close;
              qSSCompra.open;
              qSSCompra.First;
              j:=1;
              for i:= 1 to qSSCompra.RecordCount do
               begin
                  if qSSCompraStock.AsInteger < 0 then
                   begin
                     Sg := TStringList.Create;
                     with sg do
                      begin
                         Add(qSSCompraid_articulo.AsString);
                         Add(qSSCompranombre.AsString);
                         Add(Format('%12.2f',[qSSCompraprecio.AsFloat]));
                         Add(Format('%12.2f',[qSSCompraSinicial.AsFloat]));
                         Add(Format('%12.2f',[qSSComprasmin.AsFloat]));
                         Add(Format('%12.2f',[qSSCompraStock.AsFloat]));
                         Add(Format('%12.2f',[qSSComprasmax.AsFloat]));

                      end;
                     sgCompra.RowCount:=j+1;
                     sgCompra.Rows[j]:=sg;
                     j:=j+1;
                     sg.free;
                   end;
                   qSSCompra.Next;
               end;
          end;
        if marca.Text='1' then
         begin
              qSSCompra.close;
              qSSCompra.open;
              qSSCompra.First;
              j:=1;
              for i:= 1 to qSSCompra.RecordCount do
              begin
                   Sg := TStringList.Create;
                   with sg do
                   begin
                     Add(qSSCompraid_articulo.AsString);
                     Add(qSSCompranombre.AsString);
                     Add(Format('%12.2f',[qSSCompraprecio.AsFloat]));
                     Add(Format('%12.2f',[qSSCompraSinicial.AsFloat]));
                     Add(Format('%12.2f',[qSSComprasmin.AsFloat]));
                     Add(Format('%12.2f',[qSSCompraStock.AsFloat]));
                     Add(Format('%12.2f',[qSSComprasmax.AsFloat]));
                   end;
                   sgCompra.RowCount:=j+1;
                   sgCompra.Rows[j]:=sg;
                   j:=j+1;
                   sg.free;
                   qSSCompra.Next;
              end;
         end;
         qSSCom.close;
         qSSCom.Parameters[0].Value:=Orden.Text;
         qSSCom.open;
         //Antes
         total1:= StrToFloat(Ltotal.Caption) + strtofloat(precio.Text);
         //total.Enabled:=true;
         LTotal.Caption:=Format('%12.2f',[total1]);
         total1:=total1 - total1;
         if total1 > 0 then
            LTotal.Caption:=FloatToStr(StrToFloat(LTotal.Caption) + 1);
         //total.Enabled:=false;
         total1:=0;
         precio.Text:='';
         exit;
      End; //if  prov.Text = '' then
     Application.CreateForm(TFormCantidad, FormCantidad);
     FormCantidad.Cantidad.Text:=SgCompra.Rows[sgcompra.row].strings[5];
     FormCantidad.showmodal;
     FormCantidad.free;
     flag.Text:='1';
     qSSCompra.sql.Clear;
     qSSCompra.sql.Add(lowercase('select a.id_articulo,a.Nombre,a.precio,sum(b.cantidad)'
          + ' Sinicial,sum(b.cantidad)- a.smin Stock,a.smax,a.descripcion,'
          + ' a.sfinal,a.periodo,'
          + ' a.marca,a.smin from stock_bodega b, articulo a, artprov c where'
          + ' a.id_articulo=b.id_articulo and a.nombre like '''+txt_busca.text+'%'' and c.id_proveedor = '+Codigo.Text
          + ' and a.id_articulo = c.id_articulo '
          + ' group by a.id_articulo,a.Nombre,a.precio,a.Sinicial,a.smax, a.descripcion,a.sfinal,'
          + ' a.periodo,a.marca,a.smin order by a.Nombre'));
     s:=qSSCompra.SQL.Text;
     qSSCompra.open;

     for i:=0 to sgcompra.rowcount - 2 do
         sgcompra.Rows[i+1].clear;
     SgCompra.RowCount:=2;
     if marca.Text='0' then
       begin
            qSSCompra.close;
            qSSCompra.open;
            qSSCompra.First;
            j:=1;
            for i:= 1 to qSSCompra.RecordCount do
            begin

                 if qSSCompraStock.AsInteger < 0 then
                 begin
                 Sg := TStringList.Create;
                 with sg do
                 begin
                      Add(qSSCompraid_articulo.AsString);
                      Add(qSSCompranombre.AsString);
                      Add(qSSCompraprecio.AsString);
                      Add(qSSCompraSinicial.AsString);
                      Add(qSSComprasmin.AsString);
                      Add(qSSCompraStock.AsString);
                      Add(qSSComprasmax.AsString);
                 end;
                 sgCompra.RowCount:=j+1;
                 sgCompra.Rows[j]:=sg;
                 j:=j+1;
                 sg.free;
                 end;
                 qSSCompra.Next;
            end;
       end;
      if marca.Text='1' then
       begin
            qSSCompra.close;
            qSSCompra.open;
            qSSCompra.First;
            j:=1;
            for i:= 1 to qSSCompra.RecordCount do
            begin
                 Sg := TStringList.Create;
                 with sg do
                 begin
                      Add(qSSCompraid_articulo.AsString);
                      Add(qSSCompranombre.AsString);
                      Add(qSSCompraprecio.AsString);
                      Add(qSSCompraSinicial.AsString);
                      Add(qSSComprasmin.AsString);
                      Add(qSSCompraStock.AsString);
                      Add(qSSComprasmax.AsString);
                 end;
                 sgCompra.RowCount:=j+1;
                 sgCompra.Rows[j]:=sg;
                 j:=j+1;
                 sg.free;
                 qSSCompra.Next;
            end;
       end;
     qSSCom.close;
     qSSCom.Parameters[0].Value:=Orden.Text;
     qSSCom.open;
     total1:= strtofloat(LTotal.Caption)
     + strtofloat(precio.Text);
     LTotal.Caption:=Format('%12.2f',[total1]);//floattostr(total1);
     total1:=total1 - total1;
     if total1 > 0 then
        LTotal.Caption:=IntToStr(StrToInt(LTotal.Caption) + 1);
     total1:=0;
     precio.Text:='';
     rdb_todos.Checked:=True;
     rdb_todos.Checked:=False;

end;


procedure TFormIngreso.GrabarClick(Sender: TObject);
var
i:integer;
coma,id_operador:string;
id_turno:integer;
begin
     coma:=char(39);
     if qSSComId_articulo.AsString < '0' then
     begin
          showmessage('No hay articulos para comprar');
          exit;
     end;


       i:=0;
       qSS_QRol.sql.Clear;
       qSS_QRol.sql.Add('select Id_articulo from temcom ');
       qSS_QRol.open;
       qSS_Qrol.First;
       while i < qSS_Qrol.RecordCount do
       begin
            ModuloBD.qSS_Qlee1.sql.Clear;
            ModuloBD.qSS_Qlee1.sql.Add('Delete from temcom where Id_articulo ='
            + qSS_QRolId_articulo.AsString );
            ModuloBD.qSS_Qlee1.ExecSQL;
            i:=i+1;
            qSS_Qrol.Next;
       end;

       FormatSettings.ShortDateFormat:='YYYY-MM-DD';
       ModuloBD.qSS_qlee1.sql.Clear;
       ModuloBD.qSS_Qlee1.sql.Add('update orden set total_orden=' + LTotal.Caption
       + ', fecha_creacion=' + #39 + fechabd(MFecha.date) + #39 + ', observacion=' + #39 + Observacion.Text + #39
       +' where id_proveedor=' + prov.Text + ' and id_orden ='
       + orden.Text );
       ModuloBD.qSS_qlee1.ExecSQL;

       orden.Enabled:=true;
       ModuloBD.qSS_qlee1.sql.Clear;
       ModuloBD.qSS_qlee1.sql.Add('delete from orden where id_orden = '
       + orden.Text +  ' and id_proveedor is null');
       ModuloBD.qSS_qlee1.ExecSQL;


       formordencompra.qSS_QCompra.close;
       formordencompra.qSS_QCompra.open;
       qSSCompra.sql.Clear;
       qSSCompra.sql.Clear;
       qSSCompra.sql.Add('Select a.id_articulo,a.nombre,a.precio,'
       +' sum(b.cantidad) c,sum(b.cantidad)- A.smin Stock,'
       +'a.smax,a.descripcion,a.sfinal,a.periodo,a.marca,a.smin '
       + 'from articulo A,Stock_bodega b  where a.id_articulo=b.id_articulo '
       + ' group by a.id_articulo,a.Nombre,A.precio,A.Sinicial,a.smax,'
       + ' a.descripcion,a.sfinal,a.periodo,a.marca,a.smin' );

       qSSCom.Close;
       ModuloBD.qSS_Qlee1.sql.Clear;
       ModuloBD.qSS_Qlee1.sql.Add('select * from operador where login =' + #39 + mainform.login+ #39);
       ModuloBD.qSS_Qlee1.open;

       id_operador:=ModuloBD.qSS_qlee1.fieldbyname('id_operador').asstring;
       FormatSettings.ShortDateFormat:='YYYY-MM-DD';
       id_turno:=FnSelectTurno;
                 if GetIP(Host, IP, Err) then
                    IP:=IP
                 ELSE
                    IP:='';
       ModuloBD.qSS_qlee1.sql.Clear;
       ModuloBD.qSS_Qlee1.sql.Add('insert into operador_transaccion'
       + '(id_operador,login,id_tipo_registro,N_registro,fecha,observacion,hora,turno,numero_ip)'
       + ' values('
       + id_operador + ','
       + #39 + MainForm.login + #39 + ','
       + IntToStr(1) + ','
       + orden.Text + ','
       + #39 + fechabd(date) + #39 + ','
       + #39 + ' Genero la orden de compra N° ' + orden.Text
       + ' del proveedor ' + Nombre.Text +   #39 + ','
       + #39 + TimeToStr(time) + #39 + ','
       +IntToStr(id_turno)+','
       +''''+IP+''')'
       );
       ModuloBD.qSS_Qlee1.ExecSQL;
       Application.CreateForm(TFrmPrintOC, FrmPrintOC);
       FrmPrintOC.qSS_QueryOC.close;
       FrmPrintOC.qSS_QueryOC.Parameters[0].Value:=strtoint(orden.Text);
       FrmPrintOC.qSS_QueryOC.open;
       ModuloBD.qSS_Impues2.close;
       ModuloBD.qSS_Impues2.sql.clear;
       ModuloBD.qSS_Impues2.sql.add('Select o.id_orden, SUM((a.Impuesto2)*od.precio*od.cantidad) As MontoImp2 ,'
       +' SUM((a.Impuesto1)*od.precio*od.cantidad) As MontoImp1'
       +'  From orden o, detalle_orden od, articulo a'
       +' Where o.id_orden='+ (orden.Text)
       +' And o.id_orden=od.id_orden And od.id_articulo=a.id_articulo'
      +' group by o.id_orden');
       ModuloBD.qSS_Impues2.open;

       FrmPrintOC.tSSTable1.open;
       FrmPrintOC.QuickRep1.Preview;
       FrmPrintOC.tSSTable1.close;
       FrmPrintOC.QuickRep1.Free;
       FrmPrintOC.Free;
       prov.Clear;
       orden.Clear;
       marca.Text:='0';
       //total.Enabled:=true;
       Ltotal.Caption:='0';
       Nombre.Enabled:=true;
       Nombre.Clear;
       modalresult:=1;
       qSSCompra.close;
       qSS_Qproveedor.close;
       qSS_Qinserta.close;
       ModuloBD.qSS_Qinserta1.close;
       qSS_QRoll.close;
       ModuloBD.qSS_Qinserta1.close;
       ModuloBD.qSS_QLLenaTab.close;
       qSS_Qlee.close;
       ModuloBD.qSS_Qlee1.close;
       qSSCom.close;
end;

procedure TFormIngreso.BBorrarClick(Sender: TObject);
var
coma:string;
j,i,jj:integer;
sg:TStringList;
aux:real;
begin

   for jj :=0  to art_tmp.RowCount-1 do
    begin
      if (qSSComid_articulo.AsString=art_tmp.Rows[jj].Strings[0])  then
        begin
            art_tmp.Rows[jj].Strings[0]:='';
        end;
        end;

     coma:=char(39);
     flag.Text:='0';
     if qSSCom.RecordCount = 0 then
     begin exit; end;

     ModuloBD.qSS_qlee1.sql.Clear;
     ModuloBD.qSS_qlee1.sql.Add('Delete from Detalle_orden where id_orden = '
     + orden.Text
     + ' and id_articulo =' +  qSSComid_articulo.AsString);
     ModuloBD.qSS_qlee1.ExecSQL;
     aux:=strtofloat(Ltotal.Caption) -  qSSComprecio.Asfloat*qSSComcantidad.Asfloat;
     Ltotal.Caption:=Format('%12.2f',[aux]);//inttostr(aux);
     ModuloBD.qSS_Qinserta1.sql.Clear;
     ModuloBD.qSS_Qinserta1.sql.Add('update articulo set marca = 0 where Id_articulo ='
     + qSSComId_articulo.AsString);
     ModuloBD.qSS_Qinserta1.ExecSQL;
     qSSCom.close;
     qSSCom.open;
     if qSSCom.RecordCount <=0 then
     begin
          prov.Clear;
          Nombre.Clear;
          Codigo.Clear;
          Rut.Clear;
          dv.Clear;
          Ltotal.Caption:='0';
          qSSCompra.sql.Clear;
          qSSCompra.sql.Add(lowercase('Select a.id_articulo,a.nombre,a.precio,'
          +' sum(b.cantidad) Sinicial,sum(b.cantidad)- A.smin Stock,'
          +'a.smax,a.descripcion,a.sfinal,a.periodo,a.marca,a.smin '
          + 'from articulo A,Stock_bodega B where '
          //+ ' a.marca < 1
          + ' A.Id_articulo = B.Id_articulo '
          + ' group by a.id_articulo,a.Nombre,A.precio,A.Sinicial,a.smax,'
          + ' a.descripcion,a.sfinal,a.periodo,a.marca,a.smin order by a.nombre' ));

       end
       else
       begin
           qSSCompra.sql.Clear;
           qSSCompra.sql.Add(lowercase('Select a.id_articulo,a.nombre,a.precio,'
           + ' sum(b.cantidad) Sinicial,sum(b.cantidad)- A.smin Stock,'
           + ' a.smax,a.descripcion,a.sfinal,a.periodo,a.marca,a.smin '
           + ' from articulo A,Artprov P,Stock_bodega B where '
           + ' a.id_articulo = P.id_articulo'
           + ' and P.id_proveedor = ' +  Formingreso.Prov.Text
           + ' and A.Id_articulo = B.Id_articulo '
           + 'group by a.id_articulo,a.Nombre,A.precio,A.Sinicial,a.smax,'
           + ' a.descripcion,a.sfinal,a.periodo,a.marca,a.smin') );

       end;
         if marca.Text='0' then
         begin

              qSSCompra.open;
              qSSCompra.First;
              j:=1;
              for i:= 1 to qSSCompra.RecordCount do
              begin
                   if qSSCompraStock.AsInteger < 0 then
                   begin
                   Sg := TStringList.Create;
                   with sg do
                   begin
                        Add(qSSCompraid_articulo.AsString);
                        Add(qSSCompranombre.AsString);
                        Add(qSSCompraprecio.AsString);
                        Add(qSSCompraSinicial.AsString);
                        Add(qSSComprasmin.AsString);
                        Add(qSSCompraStock.AsString);
                        Add(qSSComprasmax.AsString);
                   end;
                   sgCompra.RowCount:=j+1;
                   sgCompra.Rows[j]:=sg;
                   j:=j+1;
                   sg.free;
                   end;
                   qSSCompra.Next;
              end;
         end;
         //end;
         if marca.Text='1' then
         begin
              qSSCompra.open;
              qSSCompra.First;
              j:=1;

              for i:= 1 to qSSCompra.RecordCount do
              begin
                   Sg := TStringList.Create;
                   with sg do
                   begin
                        Add(qSSCompraid_articulo.AsString);
                        Add(qSSCompranombre.AsString);
                        Add(qSSCompraprecio.AsString);
                        Add(qSSCompraSinicial.AsString);
                        Add(qSSComprasmin.AsString);
                        Add(qSSCompraStock.AsString);
                        Add(qSSComprasmax.AsString);
                   end;
                   sgCompra.RowCount:=j+1;
                   sgCompra.Rows[j]:=sg;
                   j:=j+1;
                   sg.free;
                   qSSCompra.Next;
              end;
              end;

     end;

procedure TFormIngreso.DBCompraKeyPress(Sender: TObject; var Key: Char);
begin
qSSCompra.filter:='Nombre='+#39+Key+'*'+#39;
end;

procedure TFormIngreso.DBCompraKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if (Key in [VK_ESCape]) then
  qSSCompra.filter:='';
end;

procedure TFormIngreso.Button1Click(Sender: TObject);
begin
     qSSCompra.Close;
     qSSCompra.Open;
end;

procedure SetProveedor;
var
   RutAux:String;
   vRut,dvRut:array[0..9] of Char;
begin
    with FormIngreso do
     begin
      Prov.text:=qSS_Qproveedor.fieldbyname('id_proveedor').asString;
      Nombre.text:=qSS_Qproveedor.fieldbyname('nombre').asString;
      Codigo.Text:=qSS_Qproveedor.fieldbyname('id_proveedor').asString;
      Codigo.Enabled:=false;
      Rut.text:=qSS_Qproveedor.fieldbyname('Rut').asString;
      Rut.Enabled:=false;
      Dv.Text:=qSS_QproveedorDv.AsString;
      Dv.Enabled:=false;
     end;
end;



procedure TFormIngreso.Button2Click(Sender: TObject);
begin
//Application.HelpJump('orden_de_compra');
  Application.CreateForm(TFrmAyuda,FrmAyuda);
  FrmAyuda.ShowModal;
  FrmAyuda.Destroy;
end;

procedure TFormIngreso.FormCreate(Sender: TObject);
var s:string;
begin
s:='select o.Fecha_creacion,o.fecha_modificacion,o.Estado,Od.Cantidad,Od.Precio,'
+' A.nombre,A.id_articulo,P.Nombre,P.giro,(Od.Cantidad * Od.Precio) Total '
+' from orden o, Detalle_Orden Od,Proveedor P,Articulo A '
+' where a.activo=1 and o.Norden=:orden and o.Id_proveedor=P.id_proveedor'
+' and o.id_orden=Od.id_orden '
+' and Od.id_articulo=a.id_articulo';
qSSCom.sql.clear;
qSSCom.sql.add(lowercase(s));

s:='select a.id_articulo,a.Nombre,A.precio,sum(b.cantidad) Sinicial ,'
+' sum(b.cantidad)- A.smin Stock,a.smax,a.descripcion,a.sfinal,a.periodo,'
+' a.marca,a.smin from stock_bodega b, articulo a'
+' where  a.id_articulo=b.id_articulo and a.marca = 0 and a.activo=1 '
+' group by a.id_articulo,a.Nombre,A.precio,A.Sinicial,a.smax,'
+' a.descripcion,a.sfinal,a.periodo,a.marca,a.smin'
+' order by a.Nombre';
qSSCompra.sql.clear;
qSSCompra.sql.add(lowercase(s));

end;

procedure TFormIngreso.txt_buscaChange(Sender: TObject);
var
   i,j:integer;
   sql:string;
   sg:TStringList;
begin

     rdb_todos.Checked:=false;
     if flag.Text = '0' then
       with qSSCompra do begin
          sql.Clear;
          sql.Add(lowercase('select a.id_articulo,a.Nombre,a.precio,sum(b.cantidad)'
          + ' Sinicial,sum(b.cantidad)- a.smin Stock,a.smax,a.descripcion,'
          + ' a.sfinal,a.periodo,'
          + ' a.marca,a.smin from stock_bodega b, articulo a where a.activo=1 and '
          + ' a.id_articulo=b.id_articulo and a.nombre like '''+txt_busca.text+'%'' group by a.id_articulo'
          + ',a.Nombre,a.precio,a.Sinicial,a.smax, a.descripcion,a.sfinal,'
          + 'a.periodo,a.marca,a.smin order by a.Nombre'));
          // se le quitó esta restriccion:  and a.marca = 0
          open
       end
     else
       with qSSCompra do begin
          sql.Clear;
          sql.Add(lowercase('select a.id_articulo,a.Nombre,a.precio,sum(b.cantidad)'
          + ' Sinicial,sum(b.cantidad)- a.smin Stock,a.smax,a.descripcion,'
          + ' a.sfinal,a.periodo,'
          + ' a.marca,a.smin from stock_bodega b, articulo a, artprov c where a.activo=1 and '
          + ' a.id_articulo=b.id_articulo and a.nombre like '''+txt_busca.text+'%'' and c.id_proveedor = '+Codigo.Text
          + ' and a.id_articulo = c.id_articulo group by a.id_articulo'
          + ',a.Nombre,a.precio,a.Sinicial,a.smax, a.descripcion,a.sfinal,'
          + 'a.periodo,a.marca,a.smin order by a.Nombre'));
          // se le quitó esta restriccion:  and a.marca = 0
          open
       end;


    qSSCompra.First;
    j:=1;
    for i:= 1 to qSSCompra.RecordCount do
    begin
              Sg := TStringList.Create;
              with sg do
              begin
                   Add(qSSCompraid_articulo.AsString);
                   Add(qSSCompranombre.AsString);
                   Add(Format('%12.2f',[qSSCompraprecio.AsFloat]));
                   Add(Format('%12.2f',[qSSCompraSinicial.AsFloat]));
                   Add(Format('%12.2f',[qSSComprasmin.AsFloat]));
                   Add(Format('%12.2f',[qSSCompraStock.AsFloat]));
                   Add(Format('%12.2f',[qSSComprasmax.AsFloat]));
              end;
              sgCompra.RowCount:=j+1;
              sgCompra.Rows[j]:=sg;
              j:=j+1;
              sg.free;

         qSSCompra.Next;
    end;


end;

procedure TFormIngreso.rdb_todosClick(Sender: TObject);
var
   i,j:integer;
   sql,s:string;
   sg:TStringList;
begin

    flag.Text:='0';
    with qSSCompra do begin
          sql.Clear;
          sql.Add(lowercase('select a.id_articulo,a.Nombre,a.precio,sum(b.cantidad)'
          + ' Sinicial,sum(b.cantidad)- a.smin Stock,a.smax,a.descripcion,'
          + ' a.sfinal,a.periodo,'
          + ' a.marca,a.smin from stock_bodega b, articulo a where a.activo=1 and '
          + ' a.id_articulo=b.id_articulo group by a.id_articulo'
          + ',a.Nombre,a.precio,a.Sinicial,a.smax, a.descripcion,a.sfinal,'
          + 'a.periodo,a.marca,a.smin order by a.Nombre'));
          // se le quitó esta restriccion:  and a.marca = 0
          s:=sql.Text;
          open
    end;


    qSSCompra.First;
    j:=1;
    for i:= 1 to qSSCompra.RecordCount do
    begin
              Sg := TStringList.Create;
              with sg do
              begin
                   Add(qSSCompraid_articulo.AsString);
                   Add(qSSCompranombre.AsString);
                   Add(Format('%12.2f',[qSSCompraprecio.AsFloat]));
                   Add(Format('%12.2f',[qSSCompraSinicial.AsFloat]));
                   Add(Format('%12.2f',[qSSComprasmin.AsFloat]));
                   Add(Format('%12.2f',[qSSCompraStock.AsFloat]));
                   Add(Format('%12.2f',[qSSComprasmax.AsFloat]));
              end;
              sgCompra.RowCount:=j+1;
              sgCompra.Rows[j]:=sg;
              j:=j+1;
              sg.free;
         //end;
         qSSCompra.Next;
    end;

end;
Procedure validaPausa;
var
s:String;
begin
 s:='select cierre_iniciado from conf_sistema';
   ModuloBD.qSS_Qtransformacion.Close;
   ModuloBD.qSS_Qtransformacion.SQL.Clear;
   ModuloBD.qSS_Qtransformacion.SQL.Add(s);
   ModuloBD.qSS_Qtransformacion.Open;

   if ModuloBD.qSS_Qtransformacion.FieldByName('cierre_inicado').AsInteger=1 then
    begin
     Application.CreateForm(TUFrmAlertaInvPausado,UFrmAlertaInvPausado);
     UFrmAlertaInvPausado.ShowModal;
     UFrmAlertaInvPausado.Destroy;
     exit;
    end;
end;

end.








