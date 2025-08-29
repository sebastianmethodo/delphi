unit UDetalle;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Db,  Grids, DBGrids, Buttons, ExtCtrls, DBCtrls,
  shared, Data.Win.ADODB;

type
  TfrmDetalle = class(TForm)
    GDetalle: TDBGrid;
    grpProducto: TGroupBox;
    lblIDProducto: TLabel;
    lblNombre: TLabel;
    txtID: TEdit;
    txtNombre: TEdit;
    txtCodigo: TEdit;
    DProductoAsociado: TDataSource;
    btnCancelar: TBitBtn;
    btnEnter: TBitBtn;
    btnBorrar: TBitBtn;
    Label1: TLabel;
    chkEscanearEscribir: TCheckBox;
    Timer1: TTimer;
    cbxArticulo: TDBLookupComboBox;
    Label2: TLabel;
    DArticulos: TDataSource;
    Label3: TLabel;
    txtIDArticulo: TEdit;
    chkAsociar: TCheckBox;
    lblNombreArticulo: TLabel;
    Label4: TLabel;
    cbx_unidad: TComboBox;
    Label5: TLabel;
    txt_descripcion: TEdit;
    chkusabalanza: TCheckBox;
    BitBtn1: TBitBtn;
    tSSTProductoAsociado: TADOTable;
    procedure btnCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnEnterClick(Sender: TObject);
    procedure btnBorrarClick(Sender: TObject);
    procedure GDetalleCellClick(Column: TColumn);
    procedure GDetalleKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure chkEscanearEscribirClick(Sender: TObject);
    procedure txtCodigoKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure GDetalleKeyPress(Sender: TObject; var Key: Char);
    procedure Timer1Timer(Sender: TObject);
    procedure cbxArticuloClick(Sender: TObject);
    procedure chkAsociarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure txtCodigoExit(Sender: TObject);
    procedure txt_descripcionExit(Sender: TObject);
    function Text2BD(S:String):String;
  private
    { Private declarations }
  public
    { Public declarations }

  end;

var
  frmDetalle: TfrmDetalle;

implementation

uses UProductosAsociados, DmBD;

{$R *.DFM}

function TfrmDetalle.Text2BD(S:String):String;
var
  I,Largo:Integer;
  M:Char;
  Palabra:String;
begin
   Palabra:='';
   I:=1;
   Largo:=Length(S);
   while (I <= Largo) do
    begin
      M:=S[I];
      if ((((Ord(M)>=33) and (Ord(M)<=41) and (Ord(M)<>37)) or ((Ord(M)>=58) and (Ord(M)<=64))) or (((Ord(M)>=91) and (Ord(M)<=96)) or ((M='¿') or (M='¡'))) or
         (((Ord(M)>=123) and (Ord(M)<=163)) or ((Ord(M)>=166) and (Ord(M)<=208)))) or ((((Ord(M)>=210) and (Ord(M)<=240)) or ((Ord(M)>=242) and (Ord(M)<=254)))) then
        begin
           Palabra:=M+Palabra;
           Delete(S,I,1); //Borra del String S, la Posicion I un caracter
           Dec(Largo);  //Disminuye el Tamaño(Cifra) del String S
        end
       else
        Inc(I);
    end;

   Text2BD:=S;
end;

//***************************************************************************//
procedure TfrmDetalle.btnCancelarClick(Sender: TObject);
begin
    tSSTProductoAsociado.Destroy;
    DProductoAsociado.Destroy;
    Close;
end;
//***************************************************************************//
procedure TfrmDetalle.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    frmConfigProductosAsociados.ActualizarGrilla;
    frmConfigProductosAsociados.txt_busca.Text:='';
end;
//***************************************************************************//
procedure TfrmDetalle.btnEnterClick(Sender: TObject);
var
   sql:string;
   s,IdArt,Unid:string;
   usa_balanza:integer;
begin
  if txtCodigo.Text='' then
  begin
     txtCodigo.SetFocus;
     Exit;
  end;

  //VERIFICAR QUE NO SE REPITA EL CODIGO
  sql:='SELECT codigo FROM producto_asociado '
      +'WHERE codigo='''+Trim(txtCodigo.Text)+'''';
  PQueryADO(ModuloBD.qSS_QCodigos,sql,'o','Consultando si codigo ya está agregado');
  if Not ModuloBD.qSS_QCodigos.Eof then
  begin
     showmessage('Error, este codigo ya existe en nuestros registros. Favor ingrese otro distinto.');
     txtCodigo.SetFocus;
     txtCodigo.SelectAll;
     Exit;
  end;
  //ACTUALIZAR SI ES QUE CAMBIO DE ARTICULO
  if (cbxArticulo.Text <> '') and (cbxArticulo.KeyValue<>0)  then
    sql:='UPDATE producto_asociado SET id_articulo='''+txtIDArticulo.Text+''' '
        +'WHERE id_producto='''+Trim(txtID.Text)+''''
  else
    sql:='UPDATE producto_asociado SET id_articulo=Null '
        +'WHERE id_producto='''+Trim(txtID.Text)+'''';
  PQueryADO(ModuloBD.qSS_QActualiza,sql,'e','Actualiza id_articulo');

  //GRABACION

  if cbxArticulo.Text <> '' then
       IdArt:=IntToStr(cbxArticulo.KeyValue)
  else
       IdArt:='NULL';

  if cbx_unidad.text <> '' then
       Unid:=cbx_unidad.Text
  else
       Unid:='';

  if chkusabalanza.Checked then
       usa_balanza:=1
  else
       usa_balanza:=0;

  s:='insert into producto_asociado (id_producto,codigo,descripcion,id_articulo,unidad_medida,usa_balanza) '
     +' values ('
     +txtID.Text+','
     +''''+Trim(txtCodigo.Text)+''','
     +''''+trim(txt_descripcion.text)+''','
     +IdArt+','
     +''''+Unid+''','
     +IntToStr(usa_balanza)+')';
  PQueryADO(ModuloBD.qSS_QActualiza,s,'e','Inserta nuevo producto c/barra');
  tSSTProductoAsociado.Refresh;

  //SELECCIONAR UNA CELDA
  if chkEscanearEscribir.Checked=True then
  begin
     with TStringGrid(GDetalle) do
     begin
          //Col:=3;
          EditorMode:=True;
          SetFocus;
          Exit;
     end;
  end;
  txtCodigo.SetFocus;
  txtCodigo.SelectAll;
end;
//***************************************************************************//
procedure TfrmDetalle.btnBorrarClick(Sender: TObject);
begin
   if Not tSSTProductoAsociado.Eof then
       tSSTProductoAsociado.Delete;
end;

procedure TfrmDetalle.GDetalleCellClick(Column: TColumn);
begin
    if TStringGrid(GDetalle).Col<>1 then
    begin
       //showmessage(GDetalle.Fields.Text);
       //TStringGrid(GDetalle).Col:=3;  //Columna
       TStringGrid(GDetalle).SetFocus;
    end;
end;
//***************************************************************************//
procedure TfrmDetalle.GDetalleKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if TStringGrid(GDetalle).Col<>1 then
   begin
     //TStringGrid(GDetalle).Col:=3;  //Columna
     TStringGrid(GDetalle).SetFocus;
     Exit;
   end;
end;
//***************************************************************************//
procedure TfrmDetalle.chkEscanearEscribirClick(Sender: TObject);
begin
   txtCodigo.SelectAll;
   txtCodigo.SetFocus;
end;
//***************************************************************************//
procedure TfrmDetalle.txtCodigoKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Ord(Key)=13 then
     btnEnterClick(Sender);
end;
//***************************************************************************//
procedure TfrmDetalle.GDetalleKeyPress(Sender: TObject; var Key: Char);
begin
   if Ord(Key)=13 then
   begin
     //--- Se actualiza el registro.
     tSSTProductoAsociado.Edit;
     tSSTProductoAsociado.Post;
     //--- fin de actualización
     txtCodigo.SetFocus;
     txtCodigo.SelectAll;
   end;
end;
//***************************************************************************//
procedure TfrmDetalle.Timer1Timer(Sender: TObject);
begin
  //ARREGLA PROBLEMA DE HACER DOBLE CLIC DESDE EL OTRO FORM
  //PARA QUE NO QUEDE LA GRILLA CON EL FOCO
  GDetalle.Enabled:=True;
  GDetalle.Refresh;
  Timer1.Interval:=0;
  Timer1.Destroy;
end;
//***************************************************************************//
procedure TfrmDetalle.cbxArticuloClick(Sender: TObject);
var
  sql:string;
  cadena:string;
begin
  if cbxArticulo.KeyValue=0 then
  begin
    cadena:='Null';
    txtIDArticulo.Text:='';
  end
  else
  begin
    if cbxArticulo.Text <> '' then
    begin
      txtIDArticulo.Text:=cbxArticulo.KeyValue;
      lblNombreArticulo.Caption:=cbxArticulo.Text;
    end;

    cadena:=Trim(txtIDArticulo.Text);
  end;

  //ACTUALIZAR SI ES QUE CAMBIO DE ARTICULO
  if cadena<>'Null' then
    sql:='UPDATE producto_asociado SET id_articulo='''+cadena+''' '
        +'WHERE id_producto='''+Trim(txtID.Text)+''''
  else
    sql:='UPDATE producto_asociado SET id_articulo=Null '
        +'WHERE id_producto='''+Trim(txtID.Text)+'''';

  PQueryADO(ModuloBD.qSS_QActualiza,sql,'e','Actualiza id_articulo');

end;
//***************************************************************************//
procedure TfrmDetalle.chkAsociarClick(Sender: TObject);
begin
  if chkAsociar.Checked=False then
  begin
    cbxArticulo.KeyValue:=0;
    cbxArticulo.Color:=clBtnFace;
    cbxArticulo.Enabled:=False;
    lblNombreArticulo.Caption:='';
    cbxArticuloCLick(Sender);
  end
  else
  begin
    cbxArticulo.Enabled:=True;
    cbxArticulo.Color:=clWhite;
  end;
  //cbxArticuloCLick(Sender);
end;
//***************************************************************************//
procedure TfrmDetalle.FormActivate(Sender: TObject);
begin
  cbx_unidad.Items.Add('UNIDAD');
  cbx_unidad.Items.Add('KILOGRAMOS');
  if USA_BALANZA then
     chkusabalanza.Enabled:=true
  else
     chkusabalanza.Enabled:=false;
end;

procedure TfrmDetalle.BitBtn1Click(Sender: TObject);
begin
   if Gdetalle.Fields[0].AsString  <> '' then begin
     //--- Se actualiza el registro.
     tSSTProductoAsociado.Edit;
     tSSTProductoAsociado.Post;
     //--- fin de actualización
   end;
end;

procedure TfrmDetalle.txtCodigoExit(Sender: TObject);
begin
    txtcodigo.Text:=trim(text2bd(txtcodigo.Text));
end;

procedure TfrmDetalle.txt_descripcionExit(Sender: TObject);
begin
    txt_descripcion.Text:=trim(text2bd(txt_descripcion.Text));
end;

end.
