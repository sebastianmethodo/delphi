unit UFrmFormaPago;

interface
  
uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, shared,
  StdCtrls, Mask, DBCtrls ,  Db,  DBGrids, Grids, Ufrmlibreformapago,UfrmPropinaFormaPago,
  Vcl.ExtCtrls, cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters,
  Vcl.Menus, cxButtons;

type
  TfrmFormapago = class(TForm)
    Grabar: TcxButton;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Cancelar: TcxButton;
    GroupBox1: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    RadioButton3: TRadioButton;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Hola: TcxButton;
    RadioButton4: TRadioButton;
    RadioButton5: TRadioButton;
    RadioButton6: TRadioButton;
    RadioButton7: TRadioButton;
    GroupBox2: TGroupBox;
    Memo1: TMemo;
    RadioButton8: TRadioButton;
    RadioButton9: TRadioButton;
    DBEdit6: TDBEdit;
    Label7: TLabel;
    RadioButton10: TRadioButton;
    procedure CancelarClick(Sender: TObject);
    procedure GrabarClick(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure RadioButton3Click(Sender: TObject);
    procedure HolaClick(Sender: TObject);
    procedure RadioButton4Click(Sender: TObject);
    procedure RadioButton5Click(Sender: TObject);
    procedure RadioButton7Click(Sender: TObject);
    procedure RadioButton6Click(Sender: TObject);
    procedure RadioButton8Click(Sender: TObject);
    procedure RadioButton9Click(Sender: TObject);
    procedure RadioButton10Click(Sender: TObject);
    procedure DBEdit4KeyPress(Sender: TObject; var Key: Char);
    procedure DBEdit6KeyPress(Sender: TObject; var Key: Char);
    procedure DBEdit5KeyPress(Sender: TObject; var Key: Char);
    function Text2BD(S:String):String;
    procedure DBEdit2Exit(Sender: TObject);
    procedure DBEdit3Exit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    ESTA_EDITANDO:Boolean;
  end;

var
  frmFormapago: TfrmFormapago;

implementation
uses UfrmMFormapago,UFrmAyuda, DmBD;

{$R *.DFM}

procedure TfrmFormapago.CancelarClick(Sender: TObject);
begin
if (frmmformapago.tSSTpagovalor.value>100) or (frmmformapago.tSSTpagovalor.value<0) then
showmessage ('Valor debe estar dentro del rango 0 - 100%')
else
begin
frmMFormapago.tSSTpago.cancel;
close;
end;
end;

procedure TfrmFormapago.GrabarClick(Sender: TObject);
Var BOTON_ACTUAL:integer;
s:String;
begin
    if Trim(DBEdit2.Text) = '' then begin
        ShowMessage('Debe indicar el nombre de la forma de pago');
        DBEdit2.SetFocus;
        Exit;
    end;

    if Trim(DBEdit3.Text) = '' then begin
        ShowMessage('Debe indicar la descripción de la forma de pago');
        DBEdit3.SetFocus;
        Exit;
    end;

    if Trim(DBEdit4.Text) = '' then
        DBEdit4.Text:='0';

    if Trim(DBEdit6.Text) = '' then
        DBEdit6.Text:='0';

    if Trim(DBEdit5.Text) = '' then begin
        ShowMessage('Debe indicar la prioridad de la forma de pago');
        DBEdit5.SetFocus;
        Exit;
    end;



    if (frmmformapago.tSSTpagovalor.value>100) or (frmmformapago.tSSTpagovalor.value<0) then
        showmessage ('Valor debe estar dentro del rango 0 - 100%')
    else
    begin
      frmMFormapago.tSSTpago.post;
        s:='update tipo_pago set subida_cloud=0 where id_tipopago='+DBEdit1.Text;
         ModuloBD.qSS_QAct.Close;
         ModuloBD.qSS_QAct.SQL.Clear;
         ModuloBD.qSS_QAct.SQL.Add(s);
         ModuloBD.qSS_QAct.ExecSQL;
        close;
    end;

end;

procedure TfrmFormapago.RadioButton1Click(Sender: TObject);
begin
  If Not Esta_Editando then begin
    // si es nuevo hace lo siguiente
    frmMFormapago.tSSTPagofactor.Value:=1;
    ModuloBD.qSS_Query1.SQL.clear;
    ModuloBD.qSS_Query1.SQL.Add('select max(id_tipopago) as mayor '+
    'from tipo_pago '+
    'where id_tipopago>=1000 and '+
    'id_tipopago<=1999');
    ModuloBD.qSS_query1.open;
    if (ModuloBD.qSS_Query1.FieldByName('mayor').asinteger<1000) then FrmMFormapago.tSSTPagoId_TipoPago.Value:=1000 else
    FrmMFormapago.tSSTPagoId_TipoPago.Value:=ModuloBD.qSS_Query1.FieldByName('mayor').asinteger+1;
  end;

  Memo1.Lines.Clear;
  Memo1.Lines.Add('Comentario Efectivo');
end;

procedure TfrmFormapago.RadioButton2Click(Sender: TObject);
begin
  If Not Esta_Editando then begin
    frmMFormapago.tSSTPagofactor.Value:=5;
    ModuloBD.qSS_Query1.SQL.clear;
    ModuloBD.qSS_Query1.SQL.Add('select max(id_tipopago) as mayor '+
    'from tipo_pago '+
    'where id_tipopago>=6000 and '+
    'id_tipopago<=6999');
    ModuloBD.qSS_query1.open;
    if (ModuloBD.qSS_Query1.FieldByName('mayor').asinteger<6000) then FrmMFormapago.tSSTPagoId_TipoPago.Value:=6000 else
    FrmMFormapago.tSSTPagoId_TipoPago.Value:=ModuloBD.qSS_Query1.FieldByName('mayor').asinteger+1;
  end;

    Memo1.Lines.Clear;
    Memo1.Lines.Add('Indicar en Valor 1 el Porcentaje de Descuento para el descuento');
    Memo1.Lines.Add('Indicar en Valor 2 el identificador de Grupo Mayor para descuento');
end;

procedure TfrmFormapago.RadioButton3Click(Sender: TObject);
begin
  If Not Esta_Editando then begin
    frmMFormapago.tSSTPagofactor.Value:=6;
    FrmMFormapago.tSSTPagoPropina_Libre.Value:=0;
    ModuloBD.qSS_Query1.SQL.clear;
    ModuloBD.qSS_Query1.SQL.Add('select max(id_tipopago) as mayor '+
    'from tipo_pago '+
    'where id_tipopago>=7000 and '+
    'id_tipopago<=7999');
    ModuloBD.qSS_query1.open;
    if (ModuloBD.qSS_Query1.FieldByName('mayor').asinteger<7000) then
      FrmMFormapago.tSSTPagoId_TipoPago.Value:=7000
    else
      FrmMFormapago.tSSTPagoId_TipoPago.Value:=ModuloBD.qSS_Query1.FieldByName('mayor').asinteger+1;
  end;
  Memo1.Lines.Clear;
  Memo1.Lines.Add('Comentario Propina');
end;





procedure TfrmFormapago.HolaClick(Sender: TObject);
begin
  Application.CreateForm(TFrmAyuda,FrmAyuda);
  FrmAyuda.ShowModal;
  FrmAyuda.Destroy;
end;

procedure TfrmFormapago.RadioButton4Click(Sender: TObject);
begin

  If Not Esta_Editando then begin
    frmMFormapago.tSSTPagofactor.Value:=2;
    ModuloBD.qSS_Query1.SQL.clear;
    ModuloBD.qSS_Query1.SQL.Add('select max(id_tipopago) as mayor '+
    'from tipo_pago '+
    'where id_tipopago>=2000 and '+
    'id_tipopago<=2999');
    ModuloBD.qSS_query1.open;
    if (ModuloBD.qSS_Query1.FieldByName('mayor').asinteger<2000) then
      FrmMFormapago.tSSTPagoId_TipoPago.Value:=2000
    else
      FrmMFormapago.tSSTPagoId_TipoPago.Value:=ModuloBD.qSS_Query1.FieldByName('mayor').asinteger+1;

  end;

    Application.CreateForm(TFrmPropinaFormaPago,FrmPropinaFormaPago);
    FrmPropinaFormaPago.ShowModal;
    FrmMFormapago.tSStpagoid_propina.value:=FrmPropinaFormaPago.Query1Id_TipoPago.value;
    FrmPropinaFormaPago.Destroy;
    
    Memo1.Lines.Clear;
    Memo1.Lines.Add('Comentario Cheque');

end;

procedure TfrmFormapago.RadioButton5Click(Sender: TObject);
begin
  If Not Esta_Editando then begin
    frmMFormapago.tSSTPagofactor.Value:=2;
    ModuloBD.qSS_Query1.SQL.clear;
    ModuloBD.qSS_Query1.SQL.Add('select max(id_tipopago) as mayor '+
    'from tipo_pago '+
    'where id_tipopago>=3000 and '+
    'id_tipopago<=3999');
    ModuloBD.qSS_query1.open;
    if (ModuloBD.qSS_Query1.FieldByName('mayor').asinteger<3000) then
      FrmMFormapago.tSSTPagoId_TipoPago.Value:=3000
    else
      FrmMFormapago.tSSTPagoId_TipoPago.Value:=ModuloBD.qSS_Query1.FieldByName('mayor').asinteger+1;
  end;

  Memo1.Lines.Clear;
  Memo1.Lines.Add('Comentario Tarjeta');
  Application.CreateForm(TFrmPropinaFormaPago,FrmPropinaFormaPago);
  FrmPropinaFormaPago.ShowModal;
  FrmMFormapago.tSStpagoid_propina.value:=FrmPropinaFormaPago.Query1Id_TipoPago.value;
  FrmPropinaFormaPago.Destroy;
end;

procedure TfrmFormapago.RadioButton7Click(Sender: TObject);
begin
  If Not Esta_Editando then begin
    frmMFormapago.tSSTPagofactor.Value:=7;
    ModuloBD.qSS_Query1.SQL.clear;
    ModuloBD.qSS_Query1.SQL.Add('select max(id_tipopago) as mayor '+
    'from tipo_pago '+
    'where id_tipopago>=5000 and '+
    'id_tipopago<=5999');
    ModuloBD.qSS_query1.open;
    if (ModuloBD.qSS_Query1.FieldByName('mayor').asinteger<5000) then
      FrmMFormapago.tSSTPagoId_TipoPago.Value:=5000
    else
      FrmMFormapago.tSSTPagoId_TipoPago.Value:=ModuloBD.qSS_Query1.FieldByName('mayor').asinteger+1;
  end;

  Memo1.Lines.Clear;
  Memo1.Lines.Add('Comentario Convenio');
end;

procedure TfrmFormapago.RadioButton6Click(Sender: TObject);
begin
  If Not Esta_Editando then begin
    frmMFormapago.tSSTPagofactor.Value:=2;
    ModuloBD.qSS_Query1.SQL.clear;
    ModuloBD.qSS_Query1.SQL.Add('select max(id_tipopago) as mayor '+
    'from tipo_pago '+
    'where id_tipopago>=4000 and '+
    'id_tipopago<=4999');
    ModuloBD.qSS_query1.open;
    if (ModuloBD.qSS_Query1.FieldByName('mayor').asinteger<4000) then
      FrmMFormapago.tSSTPagoId_TipoPago.Value:=4000
    else
      FrmMFormapago.tSSTPagoId_TipoPago.Value:=ModuloBD.qSS_Query1.FieldByName('mayor').asinteger+1;
  end;
  Memo1.Lines.Clear;
  Memo1.Lines.Add('Comentario Vale');
  Application.CreateForm(TFrmPropinaFormaPago,FrmPropinaFormaPago);
  FrmPropinaFormaPago.ShowModal;
  FrmMFormapago.tSStpagoid_propina.value:=FrmPropinaFormaPago.Query1Id_TipoPago.value;
  FrmPropinaFormaPago.Destroy;
end;

procedure TfrmFormapago.RadioButton8Click(Sender: TObject);
begin
  If Not Esta_Editando then begin
    ModuloBD.qSS_Query1.SQL.clear;
    ModuloBD.qSS_Query1.SQL.Add('select max(id_tipopago) as mayor '+
    'from tipo_pago '+
    'where id_tipopago>=8000 and '+
    'id_tipopago<=8999');
    ModuloBD.qSS_query1.open;
    if (ModuloBD.qSS_Query1.FieldByName('mayor').asinteger<8000) then
      FrmMFormapago.tSSTPagoId_TipoPago.Value:=8000
    else
      FrmMFormapago.tSSTPagoId_TipoPago.Value:=ModuloBD.qSS_Query1.FieldByName('mayor').asinteger+1;
  end;

  Memo1.Lines.Clear;
  Memo1.Lines.Add('Comentario Libre');
  Application.CreateForm(TFrmLibreFormaPago,FrmLibreFormaPago);
//---------------- Preparo Los Checked de la Ventana antes de Mostrar
if frmMFormapago.tSSTPagofactor.Value=1 then(FrmLibreFormaPago.efectivo.checked:=true);
if frmMFormapago.tSSTPagofactor.Value=2 then (FrmLibreFormaPago.con_propina.checked:=true);
if frmMFormapago.tSSTPagofactor.Value=3 then (FrmLibreFormaPago.sin_propina.checked:=true);
if frmMFormapago.tSSTPagofactor.Value=4 then (FrmLibreFormaPago.egreso.checked:=true);
if frmMFormapago.tSSTPagofactor.Value=5 then (FrmLibreFormaPago.descuento.checked:=true);
if frmMFormapago.tSSTPagofactor.Value=6 then (FrmLibreFormaPago.propina.checked:=true);
//------------------------------
FrmLibreFormaPago.ShowModal;
if (FrmLibreFormaPago.efectivo.checked=true) then frmMFormapago.tSSTPagofactor.Value:=1;
if (FrmLibreFormaPago.con_propina.checked=true) then
   begin
        frmMFormapago.tSSTPagofactor.Value:=2;
        FrmMFormapago.tSSTPagoId_propina.Value:=FrmPropinaFormaPago.Query1Id_TipoPago.Value;
   end;
if (FrmLibreFormaPago.sin_propina.checked=true) then frmMFormapago.tSSTPagofactor.Value:=3;
if (FrmLibreFormaPago.egreso.checked=true) then frmMFormapago.tSSTPagofactor.Value:=4;
if (FrmLibreFormaPago.descuento.checked=true) then frmMFormapago.tSSTPagofactor.Value:=5;
if (FrmLibreFormaPago.propina.checked=true) then frmMFormapago.tSSTPagofactor.Value:=6;
FrmLibreFormaPago.Destroy;
end;

procedure TfrmFormapago.RadioButton9Click(Sender: TObject);
begin
  If Not Esta_Editando then begin
    frmMFormapago.tSSTPagofactor.Value:=9;
    ModuloBD.qSS_Query1.SQL.clear;
    ModuloBD.qSS_Query1.SQL.Add('select max(id_tipopago) as mayor '+
    'from tipo_pago '+
    'where id_tipopago>=9000 and '+
    'id_tipopago<=9999');
    ModuloBD.qSS_query1.open;
    if (ModuloBD.qSS_Query1.FieldByName('mayor').asinteger<9000) then
      FrmMFormapago.tSSTPagoId_TipoPago.Value:=9000
    else
      FrmMFormapago.tSSTPagoId_TipoPago.Value:=ModuloBD.qSS_Query1.FieldByName('mayor').asinteger+1;
  end;
  Memo1.Lines.Clear;
  Memo1.Lines.Add('Comentario pago caja Chica');
end;

procedure TfrmFormapago.RadioButton10Click(Sender: TObject);
begin
  If Not Esta_Editando then begin
    frmMFormapago.tSSTPagofactor.Value:=6;
    FrmMFormapago.tSSTPagoPropina_Libre.Value:=1;
    ModuloBD.qSS_Query1.SQL.clear;
    ModuloBD.qSS_Query1.SQL.Add('select max(id_tipopago) as mayor '+
    'from tipo_pago '+
    'where id_tipopago>=7000 and '+
    'id_tipopago<=7999');
    ModuloBD.qSS_query1.open;
    if (ModuloBD.qSS_Query1.FieldByName('mayor').asinteger<7000) then
      FrmMFormapago.tSSTPagoId_TipoPago.Value:=7000
    else
      FrmMFormapago.tSSTPagoId_TipoPago.Value:=ModuloBD.qSS_Query1.FieldByName('mayor').asinteger+1;
  end;
  Memo1.Lines.Clear;
  Memo1.Lines.Add('Comentario Propina');
end;

procedure TfrmFormapago.DBEdit4KeyPress(Sender: TObject; var Key: Char);
begin
  If not (key in ['0'..'9',chr(8)]) then key:=chr(0);
end;

procedure TfrmFormapago.DBEdit6KeyPress(Sender: TObject; var Key: Char);
begin
      If not (key in ['0'..'9',chr(8)]) then key:=chr(0);
end;

procedure TfrmFormapago.DBEdit5KeyPress(Sender: TObject; var Key: Char);
begin
      If not (key in ['0'..'9',chr(8)]) then key:=chr(0);
end;

function TfrmFormapago.Text2BD(S:String):String;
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

procedure TfrmFormapago.DBEdit2Exit(Sender: TObject);
begin
   dbedit2.Text:=trim(text2bd(dbedit2.Text));
end;

procedure TfrmFormapago.DBEdit3Exit(Sender: TObject);
begin
    dbedit3.Text:=trim(text2bd(dbedit3.Text));
end;

end.
