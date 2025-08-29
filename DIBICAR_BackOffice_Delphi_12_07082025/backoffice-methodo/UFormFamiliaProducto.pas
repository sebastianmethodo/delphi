unit UFormFamiliaProducto;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db,  Grids, DBGrids, StdCtrls, Buttons, ExtCtrls, Menus,Sndkey32,UformMuestraSubfamilia,
  Data.Win.ADODB;

type
  TFormFamiliaProducto = class(TForm)
    DFamilia: TDataSource;
    GroupBox2: TGroupBox;
    RBNombre: TRadioButton;
    RBCodigo: TRadioButton;
    Label4: TLabel;
    GroupBox1: TGroupBox;
    EBus: TEdit;
    DBFamilia: TDBGrid;
    Txt_NomProducto: TEdit;
    Button1: TButton;
    qSS_Qfamilia: TADOQuery;
        QfamiliaId_Familia: TIntegerField;
    QfamiliaNombre: TStringField;
    QfamiliaDescripcion: TStringField;
    Qfamiliaclase: TIntegerField;
    QfamiliaFamBase: TIntegerField;
    QfamiliaFamReq: TIntegerField;
    Qfamiliaid_grupomayor: TIntegerField;
    Qfamiliaid_grupomayor_1: TIntegerField;
    QfamiliaNombre_1: TStringField;
    QfamiliaDescripcion_1: TStringField;
    QfamiliaNombre_2: TStringField;
    QfamiliaDescripcion_2: TStringField;
    Qfamiliaid_claseproducto: TIntegerField;

    procedure EditarClick(Sender: TObject);
    procedure EBusExit(Sender: TObject);
    procedure RBNombreClick(Sender: TObject);
    procedure RBCodigoClick(Sender: TObject);
    procedure EBusChange(Sender: TObject);
    procedure EBusKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormActivate(Sender: TObject);
    procedure DBFamiliaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormFamiliaProducto: TFormFamiliaProducto;

implementation

uses UFormIngresarFamilia, DmBD;

{$R *.DFM}

procedure TFormFamiliaProducto.EditarClick(Sender: TObject);
var
  Mensaje,s,maximo:String;
  Code,I:Integer;
  squery,prodfamreq,valor:String;
  cancel:Boolean;
begin
          ModuloBD.qSS_Q1.sql.Clear;
          ModuloBD.qSS_Q1.sql.Add('select * from  familia where id_familia='+qSS_Qfamilia.FieldByName('Id_Familia').AsString);
          ModuloBD.qSS_Q1.open;
          prodfamreq:=ModuloBD.qSS_Q1.fieldbyname('id_familia').AsString;

      squery:='Select * from familia where fambase='+prodfamreq;
       ModuloBD.qSS_Q1.sql.Clear;
       ModuloBD.qSS_Q1.sql.add(squery);
       ModuloBD.qSS_Q1.open;

       if not ModuloBD.qSS_Q1.Eof then
        begin
          Application.Title:='Aviso';
          ShowMessage('La familia requerida posee sub familias');
          Exit;
        end;


  if FormIngresarFamilia.Codigo.Text=qSS_Qfamilia.FieldByName('Id_Familia').AsString then
        BEGIN
           ShowMessage('La familia '+FormIngresarFamilia.Descripcion.Text+' No puede ser requerida de si misma');
           FormIngresarFamilia.SGProductos.rows[FormIngresarFamilia.SGProductos.row].Strings[6]:='';
           Exit;
        END;

    s:='select id_familia from familia where fambase='+qSS_Qfamilia.FieldByName('Id_Familia').AsString;
     ModuloBD.qSS_Q1.Close;
     ModuloBD.qSS_Q1.SQL.Clear;
     ModuloBD.qSS_Q1.SQL.Add(s);
     ModuloBD.qSS_Q1.Open;

     if not ModuloBD.qSS_Q1.Eof then
      begin
        ShowMessage('la familia Maestra posee Sub Familias');
        Exit;
      end;

    if FormIngresarFamilia.marca1 = 'Base' then
     begin
       FormIngresarFamilia.Base.ItemIndex:=FormIngresarFamilia.Base.Items.indexof(qSS_Qfamilia.FieldByName('Descripcion').AsString);
       Close;
     end;
    if FormIngresarFamilia.Marca1 = 'Requerida' then
     begin
       FormIngresarFamilia.Requerida.ItemIndex:=FormIngresarFamilia.Requerida.Items.indexof(qSS_Qfamilia.FieldByName('Descripcion').AsString);
       Close;
     end;
    if FormIngresarFamilia.Marca1 = 'ProdFam' then
     begin
       s:='select count(id_producto) as maximo from producto where id_familia = '+qSS_Qfamilia.FieldByName('Id_Familia').AsString;
       ModuloBD.qSS_Q1.Close;
       ModuloBD.qSS_Q1.SQL.Clear;
       ModuloBD.qSS_Q1.SQL.Add(s);
       ModuloBD.qSS_Q1.Open;
       maximo:=IntToStr(ModuloBD.qSS_Q1.FieldByName('maximo').AsInteger);

       if (maximo='0') or (maximo='') then
        Begin
          Showmessage ('la familia no posee productos');
          Exit;
        End;


       FormIngresarFamilia.SGProductos.rows[FormIngresarFamilia.SGProductos.row].Strings[FormIngresarFamilia.SGproductos.col]:=qSS_Qfamilia.FieldByName('Descripcion').AsString;
       Mensaje:='Ingrese el máximo de productos requeridos (disponibles '+Trim(maximo)+') para el producto: '+chr(13)
                +UpperCase(Txt_NomProducto.Text);
        valor:='';
        cancel := InputQuery('Familia Requerida',Mensaje ,valor );
  if cancel then
  begin
        FormIngresarFamilia.Txt_MaxProdFamReq.Text:=valor;
        if Trim(FormIngresarFamilia.Txt_MaxProdFamReq.Text) = '' then
          begin
             FormIngresarFamilia.Txt_MaxProdFamReq.Text:='0';
             FormIngresarFamilia.SGProductos.Rows[FormIngresarFamilia.SGProductos.Row].Strings[6]:='';
             ShowMessage('La cantidad de productos requeridos NO ES PERMITIDO');
             Exit;
          end;

       Val(FormIngresarFamilia.Txt_MaxProdFamReq.Text,I,Code);
       if Code <> 0 then begin
           ShowMessage('Debe ingresar sólo números');
           Exit;
       end
       else
           if FormIngresarFamilia.Txt_MaxProdFamReq.Text='0' then
            begin
               ShowMessage('La cantidad de productos requeridos NO ES PERMITIDO');
               Exit;
            end;

           if StrToInt(FormIngresarFamilia.Txt_MaxProdFamReq.Text) > StrToInt(maximo) then
             begin
               ShowMessage('La cantidad de productos requeridos NO DEBE EXCEDER EL MAXIMO PERMITIDO');
               Exit;
             end
           else
             begin
               FormIngresarFamilia.SGProductos.rows[FormIngresarFamilia.SGProductos.row].Strings[11]:=Trim(FormIngresarFamilia.Txt_MaxProdFamReq.Text);
               Close;
             end;
     end;
     end
    Else
     begin
       FormIngresarFamilia.Txt_MaxProdFamReq.Text:='0';
       FormIngresarFamilia.SGProductos.Rows[FormIngresarFamilia.SGProductos.Row].Strings[6]:='';
       Exit;
     end;


end;


procedure TFormFamiliaProducto.EBusExit(Sender: TObject);
var
  Coma:String;
begin
      Coma :=Char(39);
      if EBus.Text <> '' then
       begin
         qSS_Qfamilia.Filter:= 'Descripcion= ' + coma + Ebus.Text + '*' + coma;
         if qSS_Qfamilia.RecordCount <= 0 then
          begin
            ebus.SetFocus;
            qSS_Qfamilia.Filter:='';
            ebus.Clear;
          end
         else
             DBFamilia.SetFocus;
       end
      else
        begin
          ebus.Clear;
          qSS_Qfamilia.Filter:='';
        end;
end;

procedure TFormFamiliaProducto.RBNombreClick(Sender: TObject);
begin
     qSS_Qfamilia.sql.Clear;
     qSS_Qfamilia.sql.add('Select * from familia f, Grupomayor g,clase_producto c'
     +' where f.id_grupomayor=g.id_grupomayor'
     +' and f.clase=c.id_claseproducto'
     +' and f.clase=1'
     +' order by f.descripcion');
     qSS_Qfamilia.open;
end;

procedure TFormFamiliaProducto.RBCodigoClick(Sender: TObject);
begin
     qSS_Qfamilia.sql.Clear;
     qSS_Qfamilia.sql.add('Select * from familia f, Grupomayor g,clase_producto c'
     +' where f.id_grupomayor=g.id_grupomayor'
     +' and f.clase=c.id_claseproducto'
     +' and f.clase=1'
     +' order by f.id_familia');
     qSS_Qfamilia.open;
end;


procedure TFormFamiliaProducto.EBusChange(Sender: TObject);

begin
     qSS_Qfamilia.Filter:= 'Descripcion= ' + #39 + Ebus.Text + '*' + #39;
end;


procedure TFormFamiliaProducto.EBusKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
    DBFamilia.SetFocus;
end;

procedure TFormFamiliaProducto.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
   qSS_Qfamilia.close;
   Close;
end;

procedure TFormFamiliaProducto.FormActivate(Sender: TObject);
begin
  qSS_Qfamilia.Open;
  DBFamilia.SetFocus;
end;

procedure TFormFamiliaProducto.Button1Click(Sender: TObject);
begin
 FormIngresarFamilia.SGProductos.rows[FormIngresarFamilia.SGProductos.row].Strings[6]:='';
 close;
end;

procedure TFormFamiliaProducto.DBFamiliaKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
  Mensaje,s,maximo:String;
  Code,I:Integer;
begin
   if (Key in [VK_RETURN]) then
   begin
     if FormIngresarFamilia.marca1 = 'Base' then
     begin
       FormIngresarFamilia.Base.ItemIndex:=FormIngresarFamilia.Base.Items.indexof(QfamiliaDescripcion.AsString);
       Close;
     end;
    if FormIngresarFamilia.Marca1 = 'Requerida' then
     begin
       FormIngresarFamilia.Requerida.ItemIndex:=FormIngresarFamilia.Requerida.Items.indexof(QfamiliaDescripcion.AsString);
       Close;
     end;
    if FormIngresarFamilia.Marca1 = 'ProdFam' then
     begin
       s:='select count(id_producto) as maximo from producto where id_familia = '+QFamiliaId_Familia.AsString;
       ModuloBD.qSS_Q1.Close;
       ModuloBD.qSS_Q1.SQL.Clear;
       ModuloBD.qSS_Q1.SQL.Add(s);
       ModuloBD.qSS_Q1.Open;
       maximo:=IntToStr(ModuloBD.qSS_Q1.FieldByName('maximo').AsInteger);

       if (maximo='0') or (maximo='') then
        Begin
          Showmessage ('la familia no posee productos');
          Exit;
        End;

       FormIngresarFamilia.SGProductos.rows[FormIngresarFamilia.SGProductos.row].Strings[FormIngresarFamilia.SGproductos.col]:=QfamiliaDescripcion.AsString;
       Mensaje:='Ingrese el máximo de productos requeridos (disponibles '+Trim(maximo)+') para el producto: '+chr(13)
                +UpperCase(Txt_NomProducto.Text);
       FormFamiliaProducto.SendToBack;
       FormIngresarFamilia.Txt_MaxProdFamReq.Text:=InputBox('Familia Requerida',Mensaje, '');
       if Trim(FormIngresarFamilia.Txt_MaxProdFamReq.Text) = '' then
           FormIngresarFamilia.Txt_MaxProdFamReq.Text:=trim(maximo);

       Val(FormIngresarFamilia.Txt_MaxProdFamReq.Text,I,Code);
       if Code <> 0 then begin
           ShowMessage('Debe ingresar sólo números');
           Exit;
       end
       else
           if StrToInt(FormIngresarFamilia.Txt_MaxProdFamReq.Text) > StrToInt(maximo) then begin
               ShowMessage('La cantidad de productos requeridos NO DEBE EXCEDER EL MAXIMO PERMITIDO');
               Exit;
           end
           else begin
               FormIngresarFamilia.SGProductos.rows[FormIngresarFamilia.SGProductos.row].Strings[11]:=Trim(FormIngresarFamilia.Txt_MaxProdFamReq.Text);
               Close;
           end;
     end;
   end;
end;

end.
