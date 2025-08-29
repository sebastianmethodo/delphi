unit UFrmAdminComidaChina;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DBCtrls, Grids,  Buttons, DB, Shared, AdvObj,
  BaseGrid, AdvGrid, AdvUtil, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmAdminComidaChina = class(TForm)
    GroupBox1: TGroupBox;
    Txt_Id: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Txt_Nombre: TEdit;
    Label3: TLabel;
    cbx_gm: TDBLookupComboBox;
    Label4: TLabel;
    Txt_MaxDescto: TEdit;
    Label5: TLabel;
    Txt_Precio: TEdit;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    bt_acepta: TcxButton;
    bt_agregar: TcxButton;
    bt_eliminar: TcxButton;
    bt_cancelar: TcxButton;
    chk_activo: TCheckBox;
    DS_gm: TDataSource;
    GroupBox4: TGroupBox;
    Label6: TLabel;
    Lbl_TotalRef: TLabel;
    Label7: TLabel;
    cbx_claseprod: TDBLookupComboBox;
    DS_ClProd: TDataSource;
    grilla_productos: TAdvStringGrid;
    procedure bt_aceptaClick(Sender: TObject);
    procedure bt_cancelarClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Txt_PrecioExit(Sender: TObject);
    procedure Txt_PrecioKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_MaxDesctoKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_MaxDesctoExit(Sender: TObject);
    procedure bt_agregarClick(Sender: TObject);
    procedure bt_eliminarClick(Sender: TObject);
    procedure ActualizaPrecioRef;
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmAdminComidaChina: TFrmAdminComidaChina;

implementation

uses UFrmMenuComidaChina, UFrmListaProd, DmBD;

{$R *.dfm}

procedure TFrmAdminComidaChina.ActualizaPrecioRef;
var
    i:integer;
    total, Cant,Precio:real;
begin
    total:=0;
    for i:=1 to grilla_productos.RowCount-1 do
       if grilla_productos.Rows[i].Strings[0] <> '' then begin
           Cant:=StrToFloat(grilla_productos.Rows[i].Strings[1]);
           Precio:=StrToFloat(grilla_productos.Rows[i].Strings[3]);

           total:=total + (Cant * Precio);
       end;

    Lbl_TotalRef.Caption:='$ '+format('%m',[total]);
end;

procedure TFrmAdminComidaChina.bt_aceptaClick(Sender: TObject);
Var
    s:string;
    i,Activo:integer;
begin
   {Validaciones}
   if Trim(Txt_Nombre.Text) = '' then begin
       ShowMessage('Debe especificar el nombre del Menu');
       Exit;
   end;

   if Trim(cbx_gm.Text) = '' then begin
       ShowMessage('Debe especificar el Grupo Mayor');
       Exit;
   end;

   if Trim(Txt_Precio.Text) = '' then begin
       ShowMessage('Debe especificar el Valor del Menu');
       Exit;
   end;

   if chk_activo.Checked then
      Activo:=1
   else
      Activo:=0;

   if Trim(cbx_claseprod.Text) = '' then begin
       ShowMessage('Debe especificar el Grupo Mayor');
       Exit;
   end;
   {Fin validaciones}


   s:='select id_menuespecial from menu_especial where id_menuespecial='+Txt_Id.Text;
   PQueryADO(ModuloBD.qSS_Q_MC,s,'o','');
   if ModuloBD.qSS_Q_MC.FieldByName('id_menuespecial').AsString = '' then begin
        //Grabamos el detalle del menu:
        for i:=1 to grilla_productos.RowCount-1 do
            if grilla_Productos.Rows[i].Strings[0] <> '' then begin
                 s:='Insert into detalle_menu_especial (id_menuespecial,id_producto,cantidad) '
                       +'VALUES ('
                       +Txt_Id.Text+','
                       +grilla_Productos.Rows[i].Strings[0]+','
                       +grilla_Productos.Rows[i].Strings[1]+')';
                 PQueryADO(ModuloBD.qSS_Q_MC,s,'e','');
            end;

        s:='INSERT INTO menu_especial (id_menuespecial,nombre,id_grupomayor,'
              +'descripcion,maximo_descto,valor_menu,activo,id_claseproducto) VALUES ('
              +Txt_Id.Text+','
              +'''Menu'+Txt_Id.Text+''','
              +IntToStr(cbx_gm.KeyValue)+','
              +''''+Trim(Txt_Nombre.Text)+''','
              +Txt_MaxDescto.Text+','
              +Txt_Precio.Text+','
              + IntToStr(Activo)+','
              +IntToStr(cbx_claseprod.KeyValue)+')';
        PQueryADO(ModuloBD.qSS_Q_MC,s,'e','');
   end
   else begin
          s:='UPDATE menu_especial SET descripcion='''+Trim(Txt_Nombre.Text)+''','
                +'maximo_descto='+Txt_MaxDescto.Text+','
                +'valor_menu='+Txt_Precio.Text+','
                +'activo='+IntToStr(Activo)+','
                +'id_grupomayor='+IntToStr(cbx_gm.KeyValue)+','
                +'id_claseproducto='+IntToStr(cbx_claseprod.KeyValue)
                +' where id_menuespecial='+Txt_Id.Text;
          PQueryADO(ModuloBD.qSS_Q_MC,s,'e','');

          s:='delete from detalle_menu_especial where id_menuespecial='+Txt_Id.Text;
          PQueryADO(ModuloBD.qSS_Q_MC,s,'e','');

          for i:=1 to grilla_productos.RowCount-1 do
            if grilla_Productos.Rows[i].Strings[0] <> '' then begin
                 s:='Insert into detalle_menu_especial (id_menuespecial,id_producto,cantidad) '
                       +'VALUES ('
                       +Txt_Id.Text+','
                       +grilla_Productos.Rows[i].Strings[0]+','
                       +grilla_Productos.Rows[i].Strings[1]+')';
                 PQueryADO(ModuloBD.qSS_Q_MC,s,'e','');
            end;
   end;

   ModuloBD.qSS_QMenuChino.Close;
   ModuloBD.qSS_QMenuChino.Open;
   Close;
end;

procedure TFrmAdminComidaChina.bt_cancelarClick(Sender: TObject);
begin
    Close;
end;

procedure TFrmAdminComidaChina.FormCreate(Sender: TObject);
begin
    Application.CreateForm(TFrmListaProd,FrmListaProd);
end;

procedure TFrmAdminComidaChina.Txt_PrecioExit(Sender: TObject);
begin
  if Trim(Txt_Precio.Text) = '' then
      Txt_Precio.Text:='0';

  Txt_Precio.Text:=Format('%12.0f',[StrToFloat(Txt_Precio.text)])
end;

procedure TFrmAdminComidaChina.Txt_PrecioKeyPress(Sender: TObject;
  var Key: Char);
begin
    If not (key in ['0'..'9',chr(8),chr(46)]) then key:=chr(0);
end;

procedure TFrmAdminComidaChina.Txt_MaxDesctoKeyPress(Sender: TObject;
  var Key: Char);
begin
      If not (key in ['0'..'9',chr(8),chr(46)]) then key:=chr(0);
end;

procedure TFrmAdminComidaChina.Txt_MaxDesctoExit(Sender: TObject);
begin
  if Trim(Txt_MaxDescto.Text) = '' then
      Txt_MaxDescto.Text:='0';

  Txt_MaxDescto.Text:=Format('%12.0f',[StrToFloat(Txt_MaxDescto.text)])
end;

procedure TFrmAdminComidaChina.bt_agregarClick(Sender: TObject);
begin
      FrmListaProd.Show;
      FrmListaProd.Txt_Busca.SetFocus;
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
procedure TFrmAdminComidaChina.bt_eliminarClick(Sender: TObject);
begin
    borrafila(grilla_productos.Row, grilla_productos);
    ActualizaPrecioRef;
end;

procedure TFrmAdminComidaChina.FormActivate(Sender: TObject);
var
    s:String;
    fila:TStringList;
    i:integer;
begin
    grilla_productos.ColWidths[3]:=0;
    if FrmMenuComidaChina.marca.Text = 'Nuevo' then begin
        s:='select max(id_menuespecial) as maximo from menu_especial';
        PQueryADO(ModuloBD.qSS_Q_MC,s,'o','');
        if ModuloBD.qSS_Q_MC.FieldByName('maximo').AsInteger = 0 then
            Txt_Id.Text:='100'
        else
            Txt_Id.Text:=IntToStr(ModuloBD.qSS_Q_MC.FieldByName('maximo').AsInteger + 100);

        Txt_MaxDescto.Text:=Format('%12.0f',[100.00]);
        chk_activo.Checked:=True;
    end
    else
       if FrmMenuComidaChina.marca.Text = 'Edita' then begin
          s:='select * from menu_especial where id_menuespecial='+Txt_Id.Text;
          PQueryADO(ModuloBD.qSS_Q_MC,s,'o','');
          Txt_Nombre.Text:=ModuloBD.qSS_Q_MC.FieldByName('descripcion').AsString;
          cbx_gm.KeyValue:=ModuloBD.qSS_Q_MC.FieldByName('id_grupomayor').AsInteger;
          Txt_MaxDescto.Text:=ModuloBD.qSS_Q_MC.FieldByName('maximo_descto').AsString;
          Txt_Precio.Text:=ModuloBD.qSS_Q_MC.FieldByName('valor_menu').AsString;
          cbx_ClasePROD.KeyValue:=ModuloBD.qSS_Q_MC.FieldByName('id_claseproducto').AsInteger;

          if ModuloBD.qSS_Q_MC.FieldByName('activo').AsInteger = 1 then
              chk_activo.Checked:=True
          else
              chk_activo.Checked:=False;

          s:='select me.id_producto, me.cantidad, p.precio1, p.descripcion '
                +'from detalle_menu_especial me, producto p '
                +'where me.id_producto=p.id_producto '
                +'and me.id_menuespecial='+Txt_Id.Text;
          PQueryADO(ModuloBD.qSS_Q_MC,s,'o','');

          i:=1;
          while Not ModuloBD.qSS_Q_MC.Eof do begin
                fila := TStringList.Create;
                with fila do begin
                      Add(ModuloBD.qSS_Q_MC.FieldByName('id_producto').AsString);
                      Add(Format('%12.0f',[ModuloBD.qSS_Q_MC.FieldByName('cantidad').AsFloat]));
                      Add(ModuloBD.qSS_Q_MC.FieldByName('descripcion').AsString);
                      Add(ModuloBD.qSS_Q_MC.FieldByName('precio1').AsString);
                end;
                grilla_productos.Rows[i]:=fila;
                grilla_productos.RowCount:=grilla_productos.RowCount+1;
                fila.Free;
                i:=i+1;

                ModuloBD.qSS_Q_MC.Next;
          end;
          ActualizaPrecioRef;
       end;

    FrmMenuComidaChina.marca.Text:='';
end;

end.
