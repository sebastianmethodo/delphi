unit UFormAcCambio1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db,  StdCtrls,
  cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFormAcCambio1 = class(TForm)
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
    BAceptar: TcxButton;
    BCancelar: TcxButton;
    Button1: TcxButton;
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
  FormAcCambio1: TFormAcCambio1;

implementation

uses UFormAcOrden1, UFormAcOrden, DmBD;

{$R *.DFM}

procedure TFormAcCambio1.FormActivate(Sender: TObject);
begin

   articulo.Caption := 'Modificaciones a Artículo ' + FormAcorden1.MemDbArtnombre.AsString;
   orden.Caption    := 'De la Orden N° ' + FormAcorden1.Orden.Text;
   prov.Caption     := 'Proveedor '+ FormAcorden1.Prov.Text;
   Pinicial.text    := FormatFloat('0.00', FormAcorden1.MemDbArtPrecio.AsFloat);
   pinicial.Enabled := False;
   Cinicial.Text    := FormatFloat('0.00', FormAcorden1.MemDbArtcantidad.AsFloat);
   Cinicial.Enabled := false;
   unidad.Text      := FormAcorden1.MemDbArtUnidad.AsString;
   unidad.Enabled   := false;
   pfinal.Text      := FormatFloat('0.00', FormAcorden1.MemDbArtprecio.AsFloat);
   cfinal.Text      := FormatFloat('0.00', FormAcorden1.MemDbArtcantidad.AsFloat);

end;

procedure TFormAcCambio1.BAceptarClick(Sender: TObject);
var

   EUnidad, s : string;

   i,code,totalorden : integer;

   Can,Prec : Real;

begin

   formatsettings.ShortDateFormat:='yyyy-mm-dd';

   if   cfinal.Text = '0'
   then Cfinal.Text :=Cinicial.Text;

   if (StrToFloat(Cfinal.Text) = StrToFloat(CInicial.Text))
   and (StrToFloat(Pfinal.Text)=StrToFloat(Pinicial.Text)) then begin

      ModalResult:=1;
      exit;

   end;

   Val(Cfinal.Text,Can,Code);

   if (Code <> 0) or (Can<0) then begin

      ShowMessage('Ingrese Sólo Números en Cantidad, mayores que cero');
      Cfinal.Text:=CInicial.Text;
      Cfinal.SetFocus;

   end
   else begin

      Val(Pfinal.Text,Prec,Code);

      if (Code <> 0) or (Prec<0) then begin

         ShowMessage('Ingrese Sólo Números en Precio, mayores que cero');
         Pfinal.Text:=PInicial.Text;
         Pfinal.SetFocus;

      end
      else begin

         s := 'Insert into Modorden (id_orden, Id_proveedor, id_articulo, nombre, Pinicial, pfinal, cinicial, cfinal, ucompra, fecha) values ('
            + FormAcorden1.Orden.Text + ','
            + FormAcorden1.qSS_QArtId_proveedor.AsString + ','
            + FormAcorden1.qSS_QArtId_articulo.AsString + ','
            + '''' + FormAcorden1.qSS_QArtNombre.AsString + ''','
            + Pinicial.Text + ','
            + Pfinal.Text + ','
            + Cinicial.Text + ','
            + Cfinal.Text + ','
            + '''' + unidad.Text + ''','
            + '''' + datetostr(date) + ''')';

         ModuloBD.qSS_qinserta.sql.Clear;
         ModuloBD.qSS_Qinserta.sql.Add(s);
         ModuloBD.qSS_qinserta.ExecSQL;

         ModuloBD.qSS_qestado.sql.Clear;
         ModuloBD.qSS_QEstado.sql.Add('select total_orden from orden where id_orden = ' + FormAcorden1.Orden.Text);
         ModuloBD.qSS_QEstado.open;

         totalorden := ModuloBD.qSS_qestado.fieldbyname('Total_orden').AsInteger;

         s := 'Update Orden set total_orden = ' +  Floattostr(totalorden - strtofloat(Pinicial.Text) * strtofloat(Cinicial.Text) +
                                                              strtofloat(Pfinal.Text)  * strtofloat(Cfinal.Text))
            + ' where Id_orden =' + FormAcorden1.Orden.Text;

         ModuloBD.qSS_Qestado.SQL.Clear;
         ModuloBD.qSS_Qestado.sql.Add(s);
         ModuloBD.qSS_Qestado.ExecSQL;

         FormAcorden1.qSS_QMod.close;
         FormAcorden1.qSS_QMod.open;

         Pinicial.Enabled:=true;
         Cinicial.Enabled:=true;

         Unidad.Enabled:=true;

         Pfinal.Clear;
         Cfinal.Clear;

         Formacorden1.Marca.Text := 'M';
         Formacorden1.modo       := 'U';

         modalresult:=1;

         ModuloBD.qSS_QInserta.close;

      end;

   end;

end;

procedure TFormAcCambio1.BCancelarClick(Sender: TObject);
begin

   modalresult:=1;
   ModuloBD.qSS_QInserta.close;

end;


procedure TFormAcCambio1.Button1Click(Sender: TObject);
begin

   Application.HelpJump('orden_de_compra');

end;

procedure TFormAcCambio1.PfinalExit(Sender: TObject);
var

   Code:Integer;
   i:real;

begin

   if (Pfinal.Text<>'') then begin

      Val(Pfinal.Text,i,Code);

      if (Code = 0) and (Pfinal.Text<>'') then begin

         if (i < 0) then begin

            ShowMessage('Ingrese Números Mayores que Cero');
            Pfinal.Text:='';
            Pfinal.SetFocus;

         end;

      end
      else
      if (Code <> 0) and (Pfinal.Text<>'') then begin

         ShowMessage('Ingrese Sólo Números, y Sin coma');
         Pfinal.Clear;
         Pfinal.SetFocus;

      end;

   end;

end;

procedure TFormAcCambio1.CfinalExit(Sender: TObject);
var

   Code:Integer;
   i:real;

begin

   if (Cfinal.Text<>'') then begin

      Val(Cfinal.Text,i,Code);
      if (Code = 0) and (Cfinal.Text<>'') then begin

         if (i < 0) then begin

            ShowMessage('Ingrese Números Mayores que Cero');
            Cfinal.Text:='';
            Cfinal.SetFocus;

         end;

      end
      else
      if (Code <> 0) and (Cfinal.Text<>'') then begin

         ShowMessage('Ingrese Sólo Números, y Sin coma');
         Cfinal.Clear;
         Cfinal.SetFocus;

      end;

   end;

end;

end.
