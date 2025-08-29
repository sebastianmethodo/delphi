unit UFrmBuscaProductos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Data.DB, shared,
  Vcl.DBCtrls, Vcl.Grids, Vcl.DBGrids, Vcl.ExtCtrls, DmBD, Data.Win.ADODB;

type
  TFrmBuscaProductos = class(TForm)
    GroupBox1: TGroupBox;
    DBLookupComboBox1: TDBLookupComboBox;
    DataBProducto: TDataSource;
    Txt_Nombre: TEdit;
    GroupBox2: TGroupBox;
    Panel1: TPanel;
    Label7: TLabel;
    Label8: TLabel;
    DBProducto: TDBGrid;
    Button2: TButton;
    DataLista: TDataSource;
    Txt_NombreP: TEdit;
    Txt_Precio1: TEdit;
    Txt_Precio2: TEdit;
    Txt_Precio3: TEdit;
    CBXActivo: TComboBox;
    DataClase: TDataSource;
    Txt_NombreF: TEdit;
    Txt_Codigo: TEdit;
    Label1: TLabel;
    BtnActualiza: TButton;
    ComboTablet: TComboBox;
    Txt_Costo: TEdit;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    CboxPrioridad: TComboBox;
    Label14: TLabel;
    ComboClase: TDBLookupComboBox;
    Button1: TButton;
    Label15: TLabel;
    CBX_Receta: TComboBox;
    Label16: TLabel;
    ComboFamReq: TComboBox;
    Max_req: TComboBox;
    Label17: TLabel;
    qSS_QLista: TADOQuery;
    qSS_QClase: TADOQuery;
    qSS_QBproducto: TADOQuery;
    procedure Txt_NombreChange(Sender: TObject);
    procedure DBProductoCellClick(Column: TColumn);
    procedure FormActivate(Sender: TObject);
    procedure Txt_Precio1KeyPress(Sender: TObject; var Key: Char);
    procedure Txt_Precio2KeyPress(Sender: TObject; var Key: Char);
    procedure Txt_Precio3KeyPress(Sender: TObject; var Key: Char);
    procedure Txt_CostoKeyPress(Sender: TObject; var Key: Char);
    procedure BtnActualizaClick(Sender: TObject);
    procedure Txt_CostoExit(Sender: TObject);
    procedure Txt_Precio1Exit(Sender: TObject);
    procedure Txt_Precio2Exit(Sender: TObject);
    procedure Txt_Precio3Exit(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Txt_NombrePExit(Sender: TObject);
    procedure CBX_RecetaClick(Sender: TObject);
    procedure ComboFamReqClick(Sender: TObject);
    procedure ComboFamReqExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmBuscaProductos: TFrmBuscaProductos;

implementation

{$R *.dfm}

procedure TFrmBuscaProductos.Button1Click(Sender: TObject);
begin
 Close;
end;

procedure TFrmBuscaProductos.CBX_RecetaClick(Sender: TObject);
var
s,costo:String;
begin
 if Trim(CBX_Receta.Text)='' then
  begin
    Txt_Costo.Text:='0';
    Exit;
  end;

  s:='select costoporcion from receta where nombre='''+Trim(CBX_Receta.Text)+'''';
    ModuloBD.qSS_QUpdate.Close;
    ModuloBD.qSS_QUpdate.SQL.Clear;
    ModuloBD.qSS_QUpdate.SQL.Add(s);
    ModuloBD.qSS_QUpdate.Open;

  costo:=ModuloBD.qSS_QUpdate.FieldByName('costoporcion').AsString;

  if Trim(costo)='' then
    Txt_Costo.Text:='0'
  Else
    Txt_Costo.Text:=costo;

end;

procedure TFrmBuscaProductos.ComboFamReqClick(Sender: TObject);
var
fam_req,s,sql:String;
max_requerida,I:Integer;
begin

for I := 0 to Max_req.Items.Count-1 do
  begin
   Max_req.Clear;
  end;

fam_req:='';
fam_req:=ComboFamReq.Text;

 s:='select fa.id_familia as id,fa.descripcion as descripcion,count(pro.id_producto) as cantidad '
          +'from familia fa, producto pro where pro.id_familia=fa.id_Familia and fa.Descripcion='''+Trim(fam_req)+'''';
            ModuloBD.qSS_QReceta.Close;
            ModuloBD.qSS_QReceta.SQL.Clear;
            ModuloBD.qSS_QReceta.SQL.Add(s);
            ModuloBD.qSS_QReceta.Open;

            Max_req.Items.Add('');
            max_requerida:=ModuloBD.qSS_QReceta.FieldByName('cantidad').AsInteger;
        if max_requerida>0 then
           begin
            for I := 1 to max_requerida do
             begin
               Max_req.Items.Add(IntToStr(I));
             end;
             Max_req.Text:='1';
           end;

end;

procedure TFrmBuscaProductos.ComboFamReqExit(Sender: TObject);
begin
if Trim(ComboFamReq.Text)='' then
  Max_req.Text:='';

end;

procedure TFrmBuscaProductos.BtnActualizaClick(Sender: TObject);
var
s,id_receta,famreq,maxreq:String;
activo,tablet,prioridad:integer;
begin


if Trim(Txt_Codigo.Text)<>'' then
  Begin
     if CboxPrioridad.Text='' then
        prioridad:=0
       Else
        prioridad:=StrToInt(CboxPrioridad.Text);

     if (ComboTablet.Text='NO') or (Trim(ComboTablet.Text)='') then
        tablet:=0
       Else
        tablet:=1;

     if (CBXActivo.Text='NO') or (CBXActivo.Text='') then
        activo:=0
       Else
        activo:=1;

 if Trim(CBX_Receta.Text)<>'' then
   Begin
    s:='Select id_receta from receta where nombre='''+Trim(CBX_Receta.Text)+''' ';
      ModuloBD.qSS_QReceta.Close;
      ModuloBD.qSS_QReceta.SQL.Clear;
      ModuloBD.qSS_QReceta.SQL.Add(s);
      ModuloBD.qSS_QReceta.Open;
     if not ModuloBD.qSS_QReceta.Eof then
      id_receta:=ModuloBD.qSS_QReceta.FieldByName('id_receta').AsString
     Else
      id_receta:='NULL';
   End
  Else
   Begin
      id_receta:='NULL';
   End;


 if Trim(ComboFamReq.Text)<>'' then
   Begin
    s:='Select id_Familia from familia where descripcion='''+Trim(ComboFamReq.Text)+''' ';
      ModuloBD.qSS_QReceta.Close;
      ModuloBD.qSS_QReceta.SQL.Clear;
      ModuloBD.qSS_QReceta.SQL.Add(s);
      ModuloBD.qSS_QReceta.Open;
     if not ModuloBD.qSS_QReceta.Eof then
         begin
          famreq:=ModuloBD.qSS_QReceta.FieldByName('id_Familia').AsString;
          Maxreq:=Trim(Max_req.Text);
         end
     Else
         Begin
          famreq:='NULL';
          maxreq:='0';
         End;
   End
  Else
   Begin
      famreq:='NULL';
      maxreq:='0';
   End;
          Application.Title:='Aviso';
    if MessageDlg('SE REALIZARÁN CAMBIOS EN LA CONFIGURACIÓN DEL'+Chr(13)
                 +'PRODUCTO '+DBProducto.Fields[1].AsString+Chr(13)+Chr(13)
                 +'¿DESEA CONTINUAR?',mtCustom, [mbYes, mbNo], 0) = mrNo then
        begin
             exit;
        end;

     s:='update producto set '
       +'precio1='''+Txt_Precio1.Text+''',precio2='''+Txt_Precio2.Text+''','
       +'precio3='''+Txt_Precio3.Text+''',descripcion='''+Trim(Txt_NombreP.Text)+''','
       +'claseproducto='''+IntToStr(ComboClase.KeyValue)+''',tablet='+IntToStr(tablet)+','
       +'activo='+IntToStr(activo)+', costo='''+Txt_Costo.Text+''',id_receta='+id_receta+','
       +'prioridad='+IntToStr(prioridad)+',prodfamreq='+famreq+',MaxFamReq='+maxreq+' Where id_producto='+Txt_Codigo.Text;
        ModuloBD.qSS_QUpdate.Close;
        ModuloBD.qSS_QUpdate.SQL.Clear;
        ModuloBD.qSS_QUpdate.SQL.Add(s);
        ModuloBD.qSS_QUpdate.ExecSQL;
        Application.Title:='Aviso';
        ShowMessage('Se Actualiza la configuración del '
                   +'producto '+Txt_NombreP.Text);

       BtnActualiza.Enabled:=False;
  End
Else
  Begin
       Application.Title:='Aviso';
       ShowMessage('No es posible modificar el producto'+Chr(13)+'Debe seleccionar uno');
       BtnActualiza.Enabled:=False;
       Txt_Nombre.SetFocus;
  End;
end;

procedure TFrmBuscaProductos.DBProductoCellClick(Column: TColumn);
Var
receta,s,fam_req:String;
max_requerida,i:integer;
begin

 max_requerida:=0;

  s:='Select pro.descripcion,pro.precio1,pro.id_receta,pro.precio2,pro.precio3,pro.claseproducto,cp.nombre,pro.activo,'
    +'pro.tablet,pro.prioridad,pro.costo,pro.prodfamreq,pro.maxfamreq '
    +'from producto pro, clase_producto cp where cp.id_claseproducto=pro.claseproducto And '
    +'pro.id_producto='+DBProducto.Fields[0].AsString;
   ModuloBD.qSS_QSelect.Close;
   ModuloBD.qSS_QSelect.SQL.Clear;
   ModuloBD.qSS_QSelect.SQL.Add(s);
   ModuloBD.qSS_QSelect.Open;


   max_requerida:=ModuloBD.qSS_QSelect.FieldByName('maxfamreq').AsInteger;

   if NOT ModuloBD.qSS_QSelect.Eof then
    Begin

     if BtnActualiza.Enabled=False then
        BtnActualiza.Enabled:=True;

      Txt_NombreP.Text:=ModuloBD.qSS_QSelect.FieldByName('descripcion').AsString;
      Txt_Precio1.Text:=ModuloBD.qSS_QSelect.FieldByName('Precio1').AsString;
      Txt_Precio2.Text:=ModuloBD.qSS_QSelect.FieldByName('Precio2').AsString;
      Txt_Precio3.Text:=ModuloBD.qSS_QSelect.FieldByName('Precio3').AsString;
      Txt_Costo.Text:=ModuloBD.qSS_QSelect.FieldByName('costo').AsString;
      fam_req:=ModuloBD.qSS_QSelect.FieldByName('prodfamreq').AsString;
      Txt_NombreF.Text:=DBProducto.Fields[2].AsString;
      Txt_NombreP.Text:=DBProducto.Fields[1].AsString;
      Txt_Codigo.Text:=DBProducto.Fields[0].AsString;


    if ModuloBD.qSS_QSelect.FieldByName('claseproducto').AsString='' then
      ComboClase.KeyValue:='-1'
     Else
      ComboClase.KeyValue:=ModuloBD.qSS_QSelect.FieldByName('claseproducto').AsString;

       if ModuloBD.qSS_QSelect.FieldByName('activo').AsInteger=0 then
         CBXActivo.Text:='NO'
        Else
         CBXActivo.Text:='SI';

       if ModuloBD.qSS_QSelect.FieldByName('tablet').AsInteger=0 then
         ComboTablet.Text:='NO'
        Else
         ComboTablet.Text:='SI';

       CboxPrioridad.Text:=Trim(ModuloBD.qSS_QSelect.FieldByName('prioridad').AsString);

       receta:=Trim(ModuloBD.qSS_QSelect.FieldByName('id_receta').AsString);

       if receta<>'' then
        Begin
         s:='select nombre from receta where id_receta='+receta;
            ModuloBD.qSS_QReceta.Close;
            ModuloBD.qSS_QReceta.SQL.Clear;
            ModuloBD.qSS_QReceta.SQL.Add(s);
            ModuloBD.qSS_QReceta.Open;
          CBX_Receta.Text:=ModuloBD.qSS_QReceta.FieldByName('nombre').AsString;
        End
       Else
        Begin
          CBX_Receta.Text:='';
        End;

     if fam_req<>'' then
        Begin
         s:='select descripcion from familia where id_familia='+fam_req;
         s:='select fa.id_familia as id,fa.descripcion as descripcion,count(pro.id_producto) as cantidad '
          +'from familia fa, producto pro where pro.ID_FAMILIA=fa.ID_FAMILIA and fa.ID_FAMILIA='+fam_req;
            ModuloBD.qSS_QReceta.Close;
            ModuloBD.qSS_QReceta.SQL.Clear;
            ModuloBD.qSS_QReceta.SQL.Add(s);
            ModuloBD.qSS_QReceta.Open;
            ComboFamReq.Text:=ModuloBD.qSS_QReceta.FieldByName('descripcion').AsString;

            Max_req.Items.Add('');

            for I := 1 to max_requerida do
             begin
               Max_req.Items.Add(IntToStr(I));
             end;

             Max_req.Text:=IntToStr(max_requerida);

        End
       Else
        Begin
          ComboFamReq.Text:='';
        End;
   End;
end;

procedure TFrmBuscaProductos.FormActivate(Sender: TObject);
var
  I: Integer;
  S:String;
begin
if USA_TABLET then
      begin
       label14.Visible:=True;
       label13.Visible:=True;
       ComboTablet.Visible:=True;
       CboxPrioridad.Visible:=True;
      end
     else
      begin
       label13.Visible:=False;
       label14.Visible:=False;
       ComboTablet.Visible:=False;
       CboxPrioridad.Visible:=False;
      end;

        if USA_COSTO_PRODUCTO=False then
         begin
           Label4.Visible:=False;
           Txt_Costo.Visible:=False;
         end
        else
         begin
           Label4.Visible:=True;
           Txt_Costo.Visible:=True;
         end;

        if HABILITA_INVENTARIO=false then
          begin
            Label15.Visible:=False;
            CBX_Receta.Visible:=False;
          end;

    CBXActivo.Items.Add('SI');
    CBXActivo.Items.Add('NO');

    ComboTablet.Items.Add('SI');
    ComboTablet.Items.Add('NO');

for I :=0  to 100 do
     CboxPrioridad.Items.Add(IntToStr(I));

S:='Select nombre from receta';
 ModuloBD.qSS_QReceta.Close;
 ModuloBD.qSS_QReceta.SQL.Clear;
 ModuloBD.qSS_QReceta.SQL.Add(s);
 ModuloBD.qSS_QReceta.Open;

 CBX_Receta.Items.Add('');

  while not ModuloBD.qSS_QReceta.Eof do
   begin
    CBX_Receta.Items.Add(ModuloBD.qSS_QReceta.FieldByName('nombre').AsString);
    ModuloBD.qSS_QReceta.Next;
   end;

// Lleno las familias requeridas solo con las maestras sin subfamilia
S:='select fa.ID_FAMILIA,fa.descripcion as descripcion,fa.FAMBASE from familia fa '
  +'where fa.clase=1 and fa.fambase is NULL and '
  +'(select count(fa2.id_familia) from familia fa2 where fa.id_familia=fa2.fambase)=0';
 ModuloBD.qSS_QReceta.Close;
 ModuloBD.qSS_QReceta.SQL.Clear;
 ModuloBD.qSS_QReceta.SQL.Add(s);
 ModuloBD.qSS_QReceta.Open;

ComboFamReq.Items.add('');
  while not ModuloBD.qSS_QReceta.Eof do
   begin
    ComboFamReq.Items.Add(ModuloBD.qSS_QReceta.FieldByName('descripcion').AsString);
    ModuloBD.qSS_QReceta.Next;
   end;

end;

procedure TFrmBuscaProductos.Txt_CostoExit(Sender: TObject);
begin
if Trim(Txt_Costo.Text)='' then
   Txt_Costo.Text:='0';
end;

procedure TFrmBuscaProductos.Txt_CostoKeyPress(Sender: TObject; var Key: Char);
begin
     If not (key in ['0'..'9',chr(8),chr(13)]) then
          key:=chr(0);
end;

procedure TFrmBuscaProductos.Txt_NombreChange(Sender: TObject);
Var
s,productos:String;
begin
 if (Txt_Nombre.Text<>'') then
  begin
    s:='Select pro.id_producto as codigo,pro.descripcion as producto,fa.descripcion as familia '
      +'from producto pro, familia fa '
      +'where pro.ID_FAMILIA=fa.ID_FAMILIA AND pro.descripcion like ''%'+Trim(Txt_Nombre.Text)+'%''';
       qSS_QLista.Close;
       qSS_QLista.SQL.Clear;
       qSS_QLista.SQL.Add(s);
       qSS_QLista.Open;
     if not qSS_QLista.Eof then
        begin
            productos:=IntToStr(qSS_QLista.RecordCount);
            Label8.Caption:=Productos;
            Panel1.Visible:=True;
            Panel1.Refresh;
            Panel1.BringToFront;
        end
       Else
        begin
          Panel1.Visible:=False;
          productos:='0';
          Label8.Caption:=Productos;
        end;
  end;
  if Txt_Nombre.Text='' then
   begin
     productos:='0';
     Label8.Caption:=Productos;
     Panel1.SendToBack;
   end;

end;

procedure TFrmBuscaProductos.Txt_NombrePExit(Sender: TObject);
begin
if Trim(Txt_NombreP.Text)='' then
  Begin
   ShowMessage('EL NOMBRE DEL PRODUCO NO ES VALIDO');
   Txt_NombreP.SetFocus;
  end;
end;

procedure TFrmBuscaProductos.Txt_Precio1Exit(Sender: TObject);
begin
if Trim(Txt_Precio1.Text)='' then
   Txt_Precio1.Text:='0';
end;

procedure TFrmBuscaProductos.Txt_Precio1KeyPress(Sender: TObject;
  var Key: Char);
begin
     If not (key in ['0'..'9',chr(8),chr(13)]) then
          key:=chr(0);
end;

procedure TFrmBuscaProductos.Txt_Precio2Exit(Sender: TObject);
begin
if Trim(Txt_Precio2.Text)='' then
   Txt_Precio2.Text:='0';
end;

procedure TFrmBuscaProductos.Txt_Precio2KeyPress(Sender: TObject;
  var Key: Char);
begin
     If not (key in ['0'..'9',chr(8),chr(13)]) then
          key:=chr(0);
end;

procedure TFrmBuscaProductos.Txt_Precio3Exit(Sender: TObject);
begin
if Trim(Txt_Precio3.Text)='' then
   Txt_Precio3.Text:='0';
end;

procedure TFrmBuscaProductos.Txt_Precio3KeyPress(Sender: TObject;
  var Key: Char);
begin
     If not (key in ['0'..'9',chr(8),chr(13)]) then
          key:=chr(0);
end;

end.
