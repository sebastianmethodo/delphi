unit UFrmBodegas;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, Db, DBTables, DBGrids, Grids, Menus,  Data.Win.ADODB, Vcl.ExtCtrls, cxGraphics, dxUIAClasses,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxButtons,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TFrmBodegas = class(TForm)
    id_bod: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    GroupBox2: TGroupBox;
    ds_articulos: TDataSource;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    GroupBox1: TGroupBox;
    CHExterna: TCheckBox;
    chk_merma: TCheckBox;
    Txt_IdBod: TEdit;
    Txt_tipo: TEdit;
    Txt_NomBodega: TEdit;
    Txt_Descripcion: TEdit;
    Txt_CodigoSoftland: TEdit;
    Lbl_CodigoSoftland: TLabel;
    qSS_Query1: TADOQuery;
    tSSarticulos: TADOTable;
    qSS_Query1ID_BODEGA: TIntegerField;
    qSS_Query1ID_ARTICULO: TIntegerField;
    qSS_Query1cantidad: TBCDField;
    qSS_Query1UNID: TWideStringField;
    qSS_Query1NOMBRE: TWideStringField;
    qSS_Query1SECUENCIA: TIntegerField;
    qSS_Query1ID_SUBRECETA: TIntegerField;
    qSS_Query1stockini: TBCDField;
    qSS_Query1costoini: TBCDField;
    qSS_Query1SUBIDA_CLOUD: TIntegerField;
    qSS_Query1SMIN: TBCDField;
    qSS_Query1SMAX: TBCDField;
    qSS_Query1SQUIEBRE: TBCDField;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    ds_stockbodega: TDataSource;
    cxGrid1DBTableView1id_articulo: TcxGridDBColumn;
    cxGrid1DBTableView1nombre: TcxGridDBColumn;
    tSSarticulosID_ARTICULO: TAutoIncField;
    tSSarticulosNOMBRE: TWideStringField;
    cbx_articulos: TcxLookupComboBox;
    bt_grabar: TcxButton;
    bt_cancelar: TcxButton;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    memStockBodega: TFDMemTable;
    memStockBodegaid_articulo: TStringField;
    memStockBodeganombre: TStringField;
    memStockBodegaunidad: TStringField;
    cxGrid1DBTableView1unidad: TcxGridDBColumn;
    memEliminados: TFDMemTable;
    memEliminadosid_articulo: TIntegerField;
    memEliminadosnombre_articulo: TStringField;
    procedure CancelarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure StringGrid1DragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);

    procedure HolaClick(Sender: TObject);
    procedure Txt_NomBodegaExit(Sender: TObject);
    function Text2BD(S: String): String;
    procedure Txt_DescripcionExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure bt_cancelarClick(Sender: TObject);
    procedure bt_grabarClick(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmBodegas: TFrmBodegas;
  pfil, pcol, ffil, fcol: Integer;
  f, c: Integer;
  numero: Integer;
  numerofilas, numerocolumnas, rowheight, colwidth: Integer;

implementation

uses UfrmMBodega, DmBD, UFrmAyuda, Main, shared;

{$R *.DFM}

function id(name: string): Integer;
begin
  FrmBodegas.tSSarticulos.First;
  while ((not FrmBodegas.tSSarticulos.eof) and
    (FrmBodegas.tSSarticulosNOMBRE.value <> name)) do
    FrmBodegas.tSSarticulos.next;
  id := FrmBodegas.tSSarticulosID_ARTICULO.value;
end;

function nombre(key: Integer): string;
begin
  FrmBodegas.tSSarticulos.First;
  while ((not FrmBodegas.tSSarticulos.eof) and
    (FrmBodegas.tSSarticulosID_ARTICULO.value <> key)) do
    FrmBodegas.tSSarticulos.next;
  nombre := FrmBodegas.tSSarticulosNOMBRE.value;
end;

procedure TFrmBodegas.CancelarClick(Sender: TObject);
begin
  close;
end;

procedure TFrmBodegas.cxButton1Click(Sender: TObject);
var
  s, IdArticulo : string;
begin

   // validacion a la bodega de mermas.

   s := 'select merma from bodega where id_bodega = ' + Txt_IdBod.Text;

   PQueryADO(ModuloBD.qSS, s, 'o', '');

   if ModuloBD.qSS.FieldByName('merma').AsInteger = 1 then begin

      ShowMessage('No se pueden agregar articulos a la bodega de mermas. Esto se hace: '+chr(13)
                 +'por transferencias,'+chr(13)
                 +'por producciones y/o eliminaciones desde el punto de venta.');

      Exit;

   end;

   s := 'select id_articulo from stock_bodega where id_bodega = ' + Txt_IdBod.Text
      + ' and id_articulo = ' + IntToSTr(cbx_articulos.Editvalue);

   PQueryADO(ModuloBD.qSS, s, 'o', '');

   if ModuloBD.qSS.RecordCount = 0 then begin

      IdArticulo := IntToSTr(cbx_articulos.Editvalue);

      if memStockBodega.Locate('id_articulo', IdArticulo ) then  begin

        ShowMessage('Este artículo ' + cbx_articulos.Text + ', ya se encuentra en la grilla para agragar a la bodega.');

      end
      else begin

         memStockBodega.Append;

         s := 'select a.id_articulo, a.nombre, u.abrev '
            + 'from articulo a '
            + 'inner join conversion_unid c on a.id_articulo = c.id_articulo '
            + 'inner join unidad u on c.id_unid_inventario = u.id_unidad '
            + 'where a.ID_ARTICULO = ' + IntToSTr(cbx_articulos.Editvalue);

         PQueryADO(ModuloBD.qSS, s, 'o', '');

         memStockBodegaid_articulo.AsInteger := ModuloBD.qSS.FieldByName('id_articulo').AsInteger;
         memStockBodeganombre.AsString       := ModuloBD.qSS.FieldByName('nombre').AsString;
         memStockBodegaunidad.AsString       := ModuloBD.qSS.FieldByName('abrev').AsString;

         memStockBodega.Post;

      end;

   end
   else begin

      ShowMessage('Este artículo ' + cbx_articulos.Text + ', ya se encuentra en la bodega.');

      Exit;

   end;

end;

procedure TFrmBodegas.cxButton2Click(Sender: TObject);
var

   s : string;

begin

   if cxGrid1DBTableView1.DataController.RecordCount > 0 then begin

      s := 'select cantidad from stock_bodega where id_articulo = ' + memStockBodegaid_articulo.Asstring
         + ' and id_bodega = ' + Txt_IdBod.Text;

      PQueryADO(ModuloBD.qSS, s, 'o', '');

      if ModuloBD.qSS.FieldByname('cantidad').AsFloat <> 0 then begin

         if MessageDlg('VA A ELIMINAR UN REGISTRO, QUE TIENE STOCK DISTINTO DE CERO' + #13#13 + ' ¿ESTA SEGURO?',
         mtConfirmation, [mbYes, mbNo], 0) = mrNo then exit;

      end
      else
      if ModuloBD.qSS.FieldByname('cantidad').AsFloat = 0 then begin

         if MessageDlg('VA A ELIMINAR UN REGISTRO, QUE TIENE STOCK IGUAL A CERO' + #13#13 + ' ¿ESTA SEGURO?',
         mtConfirmation, [mbYes, mbNo], 0) = mrNo then exit;

      end;


      memEliminados.Append;

      memEliminadosid_articulo.AsInteger    := memStockBodegaid_articulo.AsInteger;

      memEliminadosnombre_articulo.AsString := memStockBodeganombre.AsString;

      memEliminados.Post;

      memStockBodega.Delete;

   end;

end;

procedure TFrmBodegas.FormActivate(Sender: TObject);
var

   i, j: Integer;
   S, ext, merma: string;

begin

   tSSarticulos.Active := True;

   memStockBodega.close;
   memStockBodega.open;
   memStockBodega.EmptyDataSet;

   memEliminados.close;
   memEliminados.open;
   memEliminados.EmptyDataSet;


   if Txt_tipo.Text = 'NUEVO' then begin

      Txt_NomBodega.Text   := '';
      Txt_Descripcion.Text := '';

      Txt_NomBodega.SetFocus;

   end
   else begin

      S := 'select * from bodega where id_bodega = ' + FrmMBodega.tSSbodega.FieldByName('id_bodega').AsString;
      PQueryADO(ModuloBD.qSS, S, 'o', 'Bodegas');

      ext := ModuloBD.qSS.FieldByName('externa').AsString;

      if   ext = '1'
      then CHExterna.checked := true
      else CHExterna.checked := false;

      merma := ModuloBD.qSS.FieldByName('merma').AsString;

      Txt_NomBodega.Text   := ModuloBD.qSS.FieldByName('nombre').AsString;
      Txt_Descripcion.Text := ModuloBD.qSS.FieldByName('descripcion').AsString;
      Txt_IdBod.Text       := ModuloBD.qSS.FieldByName('id_bodega').AsString;

      if   merma = '1'
      then chk_merma.checked := true
      else chk_merma.checked := false;

      Txt_CodigoSoftland.Text := ModuloBD.qSS.FieldByName('bodega_softland').AsString;

      s := 'select id_articulo, nombre, unid from stock_bodega where id_bodega = ' + FrmMBodega.tSSbodega.FieldByName('id_bodega').AsString;
      PQueryADO(ModuloBD.qSS1, s, 'o', '');

      memStockBodega.BeginBatch();
      memStockBodega.DisableControls;

      while not(ModuloBD.qSS1.Eof) do begin

         memStockBodega.append;

         memStockBodegaid_articulo.AsInteger := ModuloBD.qSS1.FieldByName('id_articulo').AsInteger;
         memStockBodeganombre.AsString       := ModuloBD.qSS1.FieldByName('nombre').AsString;
         memStockBodegaunidad.AsString       := ModuloBD.qSS1.FieldByName('unid').AsString;

         memStockBodega.post;

         ModuloBD.qSS1.Next;

      end;

      memStockBodega.EndBatch;
      memStockBodega.EnableControls;

   end;

end;

procedure TFrmBodegas.bt_cancelarClick(Sender: TObject);
begin

   Close;

end;

procedure TFrmBodegas.bt_grabarClick(Sender: TObject);
var

   s, externa, merma, IdArticulo, NombreArt, Abrev, BodegaSoftland, id_operador : string;

   i, j, id_turno : Integer;

   regis : TBookmark;

begin

   if Trim(Txt_NomBodega.Text) = '' then begin

      ShowMessage('Debe seleccionar un nombre de bodega');

      Exit;

   end
   else begin

      if   CHExterna.checked
      then externa := '1'
      else externa := '0';

      if   chk_merma.checked
      then merma := '1'
      else merma := '0';

   end;

   if merma = '1' then begin

      if Txt_tipo.Text <> 'EDITAR' then begin

         S := 'select nombre from bodega where merma = 1';
         PQueryADO(ModuloBD.qSS, S, 'o', 'Bodegas');

         if ModuloBD.qSS.FieldByName('nombre').AsString <> '' then begin

            ShowMessage('No se puede crear otra bodega como MERMA,' + chr(13)
                      + 'ya que existe una definida.');

            Exit;

         end;

      end;

   end;

   bt_Grabar.Enabled := False;

   if   USA_CENTRO_COSTO_FAMILIA
   then BodegaSoftland := Txt_CodigoSoftland.Text
   else BodegaSoftland := '';

   if Txt_tipo.Text = 'NUEVO' then begin

      S := 'insert into bodega (id_bodega, nombre, descripcion, merma, externa, bodega_softland) values ('
         + Txt_IdBod.Text + ','
         + '''' + Trim(Txt_NomBodega.Text) + ''','
         + '''' + Trim(Txt_Descripcion.Text) + ''','
         + merma + ','
         + '0,'
         + '''' + BodegaSoftland + ''')';

     PQueryADO(ModuloBD.qSS, S, 'e', '');

   end
   else begin

      S := 'update bodega set externa = ' + externa
         + ', descripcion = ''' + Txt_Descripcion.Text + ''''
         + ', merma = ' + merma
         + ', bodega_softland = ''' + BodegaSoftland + ''''
         + ' where id_bodega = ' + Txt_IdBod.Text;

        PQueryADO(ModuloBD.qSS, S, 'e', '');

   end;


   // actualizamos stock_bodega

   regis := memSTockBodega.Bookmark;

   memSTockBodega.First;

   memSTockBodega.BeginBatch();

   memSTockBodega.DisableControls;

   while not(memSTockBodega.Eof) do begin

      s := 'select id_articulo from stock_bodega where id_bodega = ' + Txt_IdBod.Text
         + ' and id_articulo = ' + memSTockBodegaid_articulo.AsString;

      PQueryADO(ModuloBD.qSS, s, 'o', '');

      if ModuloBD.qSS.RecordCount = 0 then begin

         s := 'insert into stock_bodega (id_bodega, id_articulo, cantidad, nombre, unid) values ('
            + Txt_IdBod.Text + ','
            + memSTockBodegaid_articulo.AsString + ','
            + '0,'
            + '''' + memSTockBodeganombre.AsString + ''','
            + '''' + memStockBodegaunidad.AsString + ''')';

         PQueryADO(ModuloBD.qSS1, s, 'e', '');

      end;

      memSTockBodega.Next;

   end;

   memSTockBodega.GotoBookmark(regis);

   memSTockBodega.EndBatch;

   memSTockBodega.EnableControls;

   s := 'select id_operador from operador where login = ''' + mainform.login + '''';

   PQueryADO(ModuloBD.qSS_Q2, s, 'o', '');

   id_operador := ModuloBD.qSS_Q2.fieldbyname('id_operador').AsString;
   id_turno    := FnSelectTurno;

   if   GetIP(Host, IP, Err)
   then IP := IP
   else IP := '';

   FormatSettings.DateSeparator   := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   // eliminamos de stock_bodega

   regis := memEliminados.Bookmark;

   memEliminados.First;

   memEliminados.BeginBatch();

   memEliminados.DisableControls;

   while not(memEliminados.Eof) do begin

      s := 'delete from stock_bodega where id_articulo = ' + memEliminadosid_articulo.AsString
         + ' and id_bodega = ' +  Txt_IdBod.Text;

      PQueryADO(ModuloBD.qSS1, s, 'e', '');

      S := 'insert into operador_transaccion (id_operador, login, id_tipo_registro, N_registro, fecha, observacion,hora, '
         + 'turno, NUMERO_IP) values ('
         + id_operador + ','
         + '''' + mainform.login + ''','
         + '103,'
         +   Txt_IdBod.Text + ','
         + '''' + DateToStr(date) + ''','
         + '''' + 'Eliminó el artículo ' + memEliminadosnombre_articulo.AsString + ' de la bodega ' + Txt_NomBodega.Text + ''','
         + '''' + TimeToStr(time) + ''','
         + IntToStr(id_turno) + ','
         + '''' + IP + ''')';

      PQueryADO(ModuloBD.qSS1, s, 'e', '');

      memEliminados.Next;

   end;

   memEliminados.GotoBookmark(regis);

   memEliminados.EndBatch;

   memEliminados.EnableControls;

   FrmMBodega.tSSbodega.Close;

   FrmMBodega.tSSbodega.Open;

   bt_Grabar.Enabled := True;

   ShowMessage('Datos guardados de forma exitosa!.');

   Close;

end;

procedure TFrmBodegas.StringGrid1DragOver(Sender, Source: TObject;
  X, Y: Integer; State: TDragState; var Accept: Boolean);
begin
  Accept := Source is TStringGrid;
end;

procedure TFrmBodegas.HolaClick(Sender: TObject);
begin
  // Application.HelpJump('bodegas');

  Application.CreateForm(TFrmAyuda, FrmAyuda);
  FrmAyuda.ShowModal;
  FrmAyuda.Destroy;

end;

function TFrmBodegas.Text2BD(S: String): String;
var
  i, Largo: Integer;
  M: Char;
  Palabra: String;
begin
  Palabra := '';
  i := 1;
  Largo := Length(S);
  while (i <= Largo) do
  begin
    M := S[i];
    if ((((Ord(M) >= 33) and (Ord(M) <= 41) and (Ord(M) <> 37)) or
      ((Ord(M) >= 58) and (Ord(M) <= 64))) or
      (((Ord(M) >= 91) and (Ord(M) <= 96)) or ((M = '¿') or (M = '¡'))) or
      (((Ord(M) >= 123) and (Ord(M) <= 163)) or ((Ord(M) >= 166) and
      (Ord(M) <= 208)))) or
      ((((Ord(M) >= 210) and (Ord(M) <= 240)) or ((Ord(M) >= 242) and
      (Ord(M) <= 254)))) then
    begin
      Palabra := M + Palabra;
      Delete(S, i, 1); // Borra del String S, la Posicion I un caracter
      Dec(Largo); // Disminuye el Tamaño(Cifra) del String S
    end
    else
      Inc(i);
  end;

  Text2BD := S;
end;

procedure TFrmBodegas.Txt_NomBodegaExit(Sender: TObject);
begin
  Txt_NomBodega.Text := Trim(Text2BD(Txt_NomBodega.Text));
end;

procedure TFrmBodegas.Txt_DescripcionExit(Sender: TObject);
begin
  Txt_Descripcion.Text := Trim(Text2BD(Txt_Descripcion.Text));
end;

procedure TFrmBodegas.FormCreate(Sender: TObject);
begin

   if USA_CENTRO_COSTO_FAMILIA then begin

      Lbl_CodigoSoftland.Visible := true;
      Txt_CodigoSoftland.Visible := true;

   end
   else begin

      Lbl_CodigoSoftland.Visible := false;
      Txt_CodigoSoftland.Visible := false;

   end;

end;

end.
