unit UFormAcCambio;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Db;

type
  TFormAcCambio = class(TForm)
    GroupBox1: TGroupBox;
    Articulo: TLabel;
    Orden: TLabel;
    Prov: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Pinicial: TEdit;
    CInicial: TEdit;
    Unidad: TEdit;
    Pfinal: TEdit;
    Cfinal: TEdit;
    BAceptar: TButton;
    BCancelar: TButton;
    Button1: TButton;
    procedure FormActivate(Sender: TObject);
    procedure BAceptarClick(Sender: TObject);
    procedure BCancelarClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure PfinalExit(Sender: TObject);
    procedure CfinalExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormAcCambio: TFormAcCambio;

implementation

uses UFormAcOrden, DmBD;

{$R *.DFM}

procedure TFormAcCambio.FormActivate(Sender: TObject);
begin
     articulo.Caption:= 'Modificaciones a Artículo '
     + FormAcorden.qSS_QArtnombre.AsString;
     orden.Caption:= 'De la Orden N° ' + FormAcorden.Orden.Text;
     prov.Caption:= 'Proveedor '+ FormAcorden.Prov.Text;
     Pinicial.text:= FormAcorden.qSS_QArtPrecio.AsString;
     pinicial.Enabled:=False;
     Cinicial.Text:= FormAcorden.qSS_QArtCantidad.AsString;
     Cinicial.Enabled:=false;
     unidad.Text:=FormAcorden.qSS_QArtUnidad.AsString;
     unidad.Enabled:=false;
     pfinal.Text:= FormAcorden.qSS_QArtPrecio.AsString;
     cfinal.Text:=FormAcorden.qSS_QArtCantidad.AsString;
end;

procedure TFormAcCambio.BAceptarClick(Sender: TObject);
var
coma,EUnidad:string;
i,code,totalorden:integer;
Can,Prec:Real;
begin
       Coma:=char(39);
       if cfinal.Text ='0' then
       begin
            Cfinal.Text :=Cinicial.Text;
       end;
       if (StrToFloat(Cfinal.Text) = StrToFloat(CInicial.Text))
       and (StrToFloat(Pfinal.Text)=StrToFloat(Pinicial.Text)) then
       begin
            ModalResult:=1;
            exit;
       end;
       Val(Cfinal.Text,Can,Code);
       if (Code <> 0) or (Can<0) then
        begin
          ShowMessage('Ingrese Sólo Números en Cantidad, mayores que cero');
          Cfinal.Text:=CInicial.Text;
          Cfinal.SetFocus;
        end
       else
        begin
           Val(Pfinal.Text,Prec,Code);
           if (Code <> 0) or (Prec<0) then
            begin
              ShowMessage('Ingrese Sólo Números en Precio, mayores que cero');
              Pfinal.Text:=PInicial.Text;
              Pfinal.SetFocus;
            end
           else
             begin
                 Coma:=char(39);
                 ModuloBD.qSS_qinserta.sql.Clear;
                 ModuloBD.qSS_Qinserta.sql.Add('Insert into Modorden(id_orden,Id_proveedor,'
                 + 'id_articulo,nombre,Pinicial,pfinal,cinicial,cfinal,ucompra,fecha,marca)'
                 +'  values('
                 + coma + FormAcorden.Orden.Text + coma          + ','
                 + FormAcorden.qSS_QArtId_proveedor.AsString         + ','
                 + FormAcorden.qSS_QArtId_Articulo.AsString          + ','
                 + coma + FormAcorden.qSS_QArtNombre.AsString + coma + ','
                 + coma + Pinicial.Text                   + coma + ','
                 + coma + Pfinal.Text                     + coma + ','
                 + coma + Cinicial.Text                   + coma + ','
                 + coma + Cfinal.Text                     + coma + ','
                 + coma + unidad.Text                     + coma + ','
                 + coma + datetostr(date)                 + coma + ','
                 + '1'  +                                          ')');

                 ModuloBD.qSS_qinserta.ExecSQL;
                 ModuloBD.qSS_qestado.sql.Clear;
                 ModuloBD.qSS_QEstado.sql.Add('select total_orden from orden where id_orden ='
                 + FormAcorden.Orden.Text);
                 ModuloBD.qSS_QEstado.open;
                 totalorden:=ModuloBD.qSS_qestado.fieldbyname('Total_orden').AsInteger;
                 ModuloBD.qSS_Qestado.SQL.Clear;
                 ModuloBD.qSS_Qestado.sql.Add('Update Orden set '
                 + ' total_orden = ' +  Floattostr(totalorden -
                 strtoFloat(Pinicial.Text) * strtoFloat(Cinicial.Text)
                 + strtoFloat(Pfinal.Text)  * strtoFloat(Cfinal.Text))
                 + ' where Id_orden =' + FormAcorden.Orden.Text);
                 ModuloBD.qSS_Qestado.ExecSQL;
                 ModuloBD.qSS_QMod.close;
                 ModuloBD.qSS_QMod.open;
                 Pinicial.Enabled:=true;
                 Cinicial.Enabled:=true;
                 Unidad.Enabled:=true;
                 Pfinal.Clear;
                 Cfinal.Clear;
                 Formacorden.Marca.Text:='M';
                 modalresult:=1;
                 ModuloBD.qSS_QInserta.close;
             end;
        end;
end;


procedure TFormAcCambio.BCancelarClick(Sender: TObject);
begin
     ModuloBD.qSS_QInserta.close;
     modalresult:=1;
end;


procedure TFormAcCambio.Button1Click(Sender: TObject);
begin
Application.HelpJump('orden_de_compra');
end;

procedure TFormAcCambio.PfinalExit(Sender: TObject);
var
Code:Integer;
i:real;
begin
   if (Pfinal.Text<>'') then
    begin
       Val(Pfinal.Text,i,Code);
       if (Code = 0) and (Pfinal.Text<>'') then
        begin
           if (i < 0) then
             begin
               ShowMessage('Ingrese Números Mayores que Cero');
               Pfinal.Text:='';
               Pfinal.SetFocus;
             end;
        end
       else
        if (Code <> 0) and (Pfinal.Text<>'') then
         begin
           ShowMessage('Ingrese Sólo Números, y Sin coma');
           Pfinal.Clear;
           Pfinal.SetFocus;
         end;
    end;
end;

procedure TFormAcCambio.CfinalExit(Sender: TObject);
var
Code:Integer;
i:real;
begin
   if (Cfinal.Text<>'') then
    begin
       Val(Cfinal.Text,i,Code);
       if (Code = 0) and (Cfinal.Text<>'') then
        begin
           if (i < 0) then
             begin
               ShowMessage('Ingrese Números Mayores que Cero');
               Cfinal.Text:='';
               Cfinal.SetFocus;
             end;
        end
       else
        if (Code <> 0) and (Cfinal.Text<>'') then
         begin
           ShowMessage('Ingrese Sólo Números, y Sin coma');
           Cfinal.Clear;
           Cfinal.SetFocus;
         end;
    end;
end;

end.
