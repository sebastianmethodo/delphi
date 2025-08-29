unit UFormEProv;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UIProv, Menus, StdCtrls, Mask, Db,  DBCtrls, Data.Win.ADODB, cxGraphics,
  dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, cxButtons;

type
  TFormEProv = class(TFormIProv)
    Salir1: TMenuItem;
    N1: TMenuItem;
    Button2: TcxButton;
    cbx_ciudad: TDBLookupComboBox;
    cbx_comuna: TDBLookupComboBox;
    DataSource1: TDataSource;
    DataSource2: TDataSource;
    qSS_QCom: TADOQuery;
    qSS_QCiu: TADOQuery;
    qSS_QComciu_sec_codigo: TWideStringField;
    qSS_QComciu_sec_nombre: TWideStringField;
    qSS_QCiuciu_prin_nombre: TWideStringField;
    qSS_QCiuciu_prin_codigo: TWideStringField;
    procedure Salir1Click(Sender: TObject);
    procedure BGuardarClick(Sender: TObject);
    procedure BBorrarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure MRutExit(Sender: TObject);
    procedure MRutCExit(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cbx_ciudadClick(Sender: TObject);
    function Text2BD(S: String): String;
    procedure ENomExit(Sender: TObject);
    procedure EdirExit(Sender: TObject);
    procedure EGiroExit(Sender: TObject);
    procedure ENomCExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Id_Prov: String;
  end;

var
  FormEProv: TFormEProv;

implementation

uses UFrmMProv, UFrmMArticulos, UFormPro,
  UFormAGProductos, UFrmAyuda, DmBD;

{$R *.DFM}

function Devuelve(rut: string): string;
var
  largo_rut, cantidad_ceros: integer;
  rut_c_ceros, rut_x: string;
begin
  largo_rut := Length(trim(rut));
  rut_x := rut;
  cantidad_ceros := 9 - largo_rut;
  Case cantidad_ceros of
    9:
      rut_x := '000000000';
    8:
      begin
        rut_c_ceros := trim(rut_x);
        rut_x := '00000000' + rut_c_ceros;
      end;
    7:
      begin
        rut_c_ceros := trim(rut_x);
        rut_x := '0000000' + rut_c_ceros;
      end;
    6:
      begin
        rut_c_ceros := trim(rut_x);
        rut_x := '000000' + rut_c_ceros;
      end;
    5:
      begin
        rut_c_ceros := trim(rut_x);
        rut_x := '00000' + rut_c_ceros;
      end;
    4:
      begin
        rut_c_ceros := trim(rut_x);
        rut_x := '0000' + rut_c_ceros;
      end;
    3:
      begin
        rut_c_ceros := trim(rut_x);
        rut_x := '000' + rut_c_ceros;
      end;
    2:
      begin
        rut_c_ceros := trim(rut_x);
        rut_x := '00' + rut_c_ceros;
      end;
    1:
      begin
        rut_c_ceros := trim(rut_x);
        rut_x := '0' + rut_c_ceros;
      end;
  end;
  Devuelve := trim(rut_x);
end;

function Calcula_digito(rut: string): string;
var
  suma, c, resto, digito, i: integer;
  caracter, valor_digito: string;

begin
  suma := 0;
  c := 4;
  for i := 1 to 9 do
  begin
    caracter := copy(trim(rut), i, 1);
    suma := (strtoint(caracter) * c) + suma;
    if c = 2 then
      c := 8;
    c := c - 1;
  end;
  resto := suma mod 11;
  digito := 11 - resto;
  if digito = 10 then
    Calcula_digito := 'K'
  else if digito = 11 then
    Calcula_digito := '0'
  else
    Calcula_digito := inttostr(digito);

end;

procedure TFormEProv.Salir1Click(Sender: TObject);
begin
  inherited;

  Modalresult := 1;
end;

procedure TFormEProv.BGuardarClick(Sender: TObject);
var

  coma, valor, S : string;
  Dest: array [0 .. 11] of Char;
  Hola: pchar;
  w: TFormprod;
  j, i, r, code: integer;

begin

   formatsettings.ShortDateFormat := 'YYYY-MM-DD';
   formatsettings.DateSeparator := '-';

   // Nuevas validaciones
   if trim(ENom.Text) = '' then begin

     ShowMessage('Falta el Nombre del Proveedor');
     ENom.SetFocus;
     Exit;

   end;

   if trim(MRut.Text) = '' then begin

     ShowMessage('Falta el RUT del Proveedor');
     MRut.SetFocus;
     Exit;

   end;

   if trim(Edir.Text) = '' then begin

     ShowMessage('Falta la Dirección del Proveedor');
     Edir.SetFocus;
     Exit;

   end;

   if trim(EGiro.Text) = '' then begin

     ShowMessage('Falta el GIRO del Proveedor');
     EGiro.SetFocus;
     Exit;

   end;

   if cbx_ciudad.Text = '' then begin

     ShowMessage('Falta la CIUDAD del Proveedor');
     cbx_ciudad.SetFocus;
     Exit;

   end;

   if cbx_comuna.Text = '' then begin

     ShowMessage('Falta la COMUNA del Proveedor');
     cbx_comuna.SetFocus;
     Exit;

   end;

   if (MFono1.Text = '') and (MFono2.Text = '') then begin

     ShowMessage('Debe por lo menos, especificar un teléfono');
     MFono1.SetFocus;
     Exit;

   end;

   // Fin validaciones

   if MessageDlg('¿Seguro desea guardar?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

      coma := Char(39);

      ModuloBD.qSS_qguarda.sql.Clear;
      ModuloBD.qSS_qguarda.sql.Add('Select * from proveedor where rut =' + MRut.Text);
      ModuloBD.qSS_qguarda.open;

      if ModuloBD.qSS_qguarda.RecordCount > 0 then begin

        ShowMessage('Proveedor ya existe');
        Exit;

      end;

      S := 'insert into Proveedor (rut, dv, Nombre, Giro, Direccion, Comuna, Ciudad, Telefono_Op1, Telefono_Op2, Fecha_ingreso) values ( '
          + MRut.Text + ','
          + '''' + EDv.Text + ''','
          + '''' + ENom.Text + ''','
          + '''' + EGiro.Text + ''','
          + '''' + Edir.Text + ''','
          + '''' + cbx_comuna.Text + ''','
          + '''' + cbx_ciudad.Text + ''','
          + '''' + MFono1.Text + ''','
          + '''' + MFono2.Text + ''','
          + '''' + Mfecha.Text + ''')';

      ModuloBD.qSS_qguarda.sql.Clear;
      ModuloBD.qSS_qguarda.sql.Add(s);
      ModuloBD.qSS_qguarda.execsql;

      ModuloBD.qSS_QLee.sql.Clear;
      ModuloBD.qSS_QLee.sql.Add('Select * from Proveedor where Rut=' + MRut.Text);
      ModuloBD.qSS_QLee.open;

      Id_Prov := ModuloBD.qSS_QLee.FieldByName('Id_proveedor').AsString;

      s := 'insert into Contacto (Id_proveedor, rut, Nombre, Telefono1, Telefono2) values ('
          + ModuloBD.qSS_QLee.FieldByName('Id_proveedor').AsString + ','
          + '''' + MRutc.Text + EDvc.Text + ''','
          + '''' + ENomC.Text + ''','
          + '''' + Fono1.Text + ''','
          + '''' + Fono2.Text + ''')';

      ModuloBD.qSS_qguarda.sql.Clear;
      ModuloBD.qSS_qguarda.sql.Add(s);
      ModuloBD.qSS_qguarda.execsql;

      Formprod.Showmodal;

      Formprod.Destroy;

      Application.CreateForm(TFormprod, Formprod);

      ENom.Clear;
      MRut.Clear;
      EDv.Clear;
      EGiro.Clear;
      Edir.Clear;
      ECom.Clear;
      ECiu.Clear;
      MFono1.Clear;
      MFono2.Clear;
      MRutc.Clear;
      EDvc.Clear;
      ENomC.Clear;
      Fono1.Clear;
      Fono2.Clear;

      FormMProv.qSS_QProv.sql.Clear;
      FormMProv.qSS_QProv.sql.Add('Select * from Proveedor');
      FormMProv.qSS_QProv.open;

      Modalresult := 1;

   end;

   ModuloBD.qSS_Query1.close;
   ModuloBD.qSS_QLee.close;
   ModuloBD.qSS_qguarda.close;

end;

procedure TFormEProv.BBorrarClick(Sender: TObject);
begin
  inherited;

  MRut.Clear;
  EDv.Clear;
  ENom.Clear;
  EGiro.Clear;
  Edir.Clear;
  ECom.Clear;
  ECiu.Clear;
  MFono1.Clear;
  MFono2.Clear;
  MRutc.Clear;
  EDvc.Clear;
  ENomC.Clear;
  Fono1.Clear;
  Fono2.Clear;
  Modalresult := 1;
  ModuloBD.qSS_Query1.close;
  ModuloBD.qSS_QLee.close;
  ModuloBD.qSS_qguarda.close;

end;

procedure TFormEProv.FormActivate(Sender: TObject);
begin
  inherited;
  ENom.SetFocus;
end;

procedure TFormEProv.MRutExit(Sender: TObject);
var
  rut_tmp: string;
begin
  rut_tmp := Devuelve(trim(MRut.Text));
  EDv.Text := Calcula_digito(rut_tmp);
end;

procedure TFormEProv.MRutCExit(Sender: TObject);
var
  rut_tmp: string;
begin
  rut_tmp := Devuelve(trim(MRutc.Text));
  EDvc.Text := Calcula_digito(rut_tmp);
end;

procedure TFormEProv.Button2Click(Sender: TObject);
begin
  // Application.HelpJump('proveedores');
  Application.CreateForm(TFrmAyuda, FrmAyuda);
  FrmAyuda.Showmodal;
  FrmAyuda.Destroy;
end;

procedure TFormEProv.FormCreate(Sender: TObject);
begin
  inherited;
  formatsettings.ShortDateFormat := 'DD-MM-YYYY';
end;

procedure TFormEProv.FormShow(Sender: TObject);
begin
  inherited;

  if not qSS_QCiu.Active then
    qSS_QCiu.Active := True;

end;

procedure TFormEProv.cbx_ciudadClick(Sender: TObject);
var
  S: string;
begin
  inherited;

  S := 'SELECT ciu_sec_codigo,ciu_sec_nombre FROM ciudad WHERE ciu_prin_codigo='''
    + cbx_ciudad.KeyValue + ''' ORDER BY ciu_sec_nombre';

  qSS_QCom.sql.Clear;
  qSS_QCom.sql.Add(S);
  qSS_QCom.open;
end;

function TFormEProv.Text2BD(S: String): String;
var
  i, Largo: integer;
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

procedure TFormEProv.ENomExit(Sender: TObject);
begin
  inherited;
  ENom.Text := trim(Text2BD(ENom.Text));
end;

procedure TFormEProv.EdirExit(Sender: TObject);
begin
  inherited;
  Edir.Text := trim(Text2BD(Edir.Text));
end;

procedure TFormEProv.EGiroExit(Sender: TObject);
begin
  inherited;
  EGiro.Text := trim(Text2BD(EGiro.Text));
end;

procedure TFormEProv.ENomCExit(Sender: TObject);
begin
  inherited;

  ENomC.Text := trim(Text2BD(ENomC.Text));
end;

end.
