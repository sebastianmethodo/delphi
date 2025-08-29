unit UFormActualizaProv;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Db, Grids, DBGrids, Mask, Menus, Data.Win.ADODB, cxGraphics,
  dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, cxButtons;

type
  TFormActualizaProv = class(TForm)
    GroupBox1: TGroupBox;
    MainMenu1: TMainMenu;
    Menu1: TMenuItem;
    Guardar1: TMenuItem;
    Borrar1: TMenuItem;
    Rotulo: TLabel;
    Giro: TLabel;
    Comuna: TLabel;
    Ciudad: TLabel;
    Telefonos: TLabel;
    Opcion2: TLabel;
    Enom: TEdit;
    EGiro: TEdit;
    ECom: TEdit;
    MOp1: TMaskEdit;
    Eciu: TEdit;
    MOp2: TMaskEdit;
    GroupBox2: TGroupBox;
    Label2: TLabel;
    Label3: TLabel;
    RutCon: TLabel;
    Telefono1: TLabel;
    Telefono2: TLabel;
    CRut: TMaskEdit;
    Fono1: TMaskEdit;
    Fono2: TMaskEdit;
    Label4: TLabel;
    DBProductos: TDBGrid;
    Actualiza: TcxButton;
    Cancela: TcxButton;
    NuevoPro: TcxButton;
    DProductos: TDataSource;
    DvCon: TLabel;
    CDv: TMaskEdit;
    Salir2: TMenuItem;
    Borrar: TcxButton;
    N1: TMenuItem;
    Borrar2: TMenuItem;
    Ingreso: TLabel;
    MIngreso: TMaskEdit;
    MModifica: TMaskEdit;
    Modificacion: TLabel;
    Mrut: TMaskEdit;
    Rut: TLabel;
    Label1: TLabel;
    MDv: TMaskEdit;
    Direccion: TLabel;
    Edir: TEdit;
    Nombre: TLabel;
    CNom: TEdit;
    Button1: TcxButton;
    txt_proveedor: TEdit;
    qSS_QProductos: TADOQuery;
    qSS_QLlena: TADOQuery;
    qSS_QLlena1: TADOQuery;
    qSS_QLlenaid_proveedor: TAutoIncField;
    qSS_QLlenaRUT: TIntegerField;
    qSS_QLlenaDV: TWideStringField;
    qSS_QLlenaNOMBRE: TWideStringField;
    qSS_QLlenaGIRO: TWideStringField;
    qSS_QLlenaDIRECCION: TWideStringField;
    qSS_QLlenaCOMUNA: TWideStringField;
    qSS_QLlenaCIUDAD: TWideStringField;
    qSS_QLlenaTELEFONO_OP1: TWideStringField;
    qSS_QLlenaTELEFONO_OP2: TWideStringField;
    qSS_QLlenaFECHA_INGRESO: TWideStringField;
    qSS_QLlenaFECHA_MOD: TDateField;
    qSS_QLlenaid_local: TIntegerField;
    qSS_QLlenaSUBIDA_CLOUD: TIntegerField;
    qSS_QLlena1id_contacto: TAutoIncField;
    qSS_QLlena1ID_PROVEEDOR: TIntegerField;
    qSS_QLlena1RUT: TWideStringField;
    qSS_QLlena1NOMBRE: TWideStringField;
    qSS_QLlena1TELEFONO1: TWideStringField;
    qSS_QLlena1TELEFONO2: TWideStringField;
    qSS_QProductosId_proveedor: TAutoIncField;
    qSS_QProductosid_articulo: TAutoIncField;
    qSS_QProductosNombre: TWideStringField;
    qSS_QProductosprecio: TFloatField;
    qSS_QProductosSinicial: TFloatField;
    qSS_QProductosSmin: TFloatField;
    qSS_QProductosSmax: TFloatField;
    qSS_QProductosDescripcion: TWideStringField;
    procedure FormActivate(Sender: TObject);
    procedure NuevoProClick(Sender: TObject);
    procedure ActualizaClick(Sender: TObject);
    procedure Borrar1Click(Sender: TObject);
    procedure Salir2Click(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure CRutExit(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    function Text2BD(S: String): String;
    procedure EnomExit(Sender: TObject);
    procedure EdirExit(Sender: TObject);
    procedure EGiroExit(Sender: TObject);
    procedure EComExit(Sender: TObject);
    procedure EciuExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Id: String;
  end;

var
  FormActualizaProv: TFormActualizaProv;

implementation

uses UFrmMProv, UFormAGProductos, UFrmAyuda, DmBD;

{$R *.DFM}

procedure TFormActualizaProv.FormActivate(Sender: TObject);
var
  Dest, dest1: array [0 .. 9] of Char;
  S, coma, Rut: string;
  i, code: integer;
begin
  FormatSettings.ShortDateFormat := 'YYYY-MM-DD';
  FormatSettings.DateSeparator := '-';

  coma := Char(39);

  Mrut.text := FormMProv.DBProv.Fields[1].Asstring;
  // Mrut.Enabled:=false;
  MDv.text := FormMProv.DBProv.Fields[2].Asstring;
  // Mdv.Enabled:=false;
  Enom.text := FormMProv.DBProv.Fields[0].Asstring;
  EGiro.text := FormMProv.DBProv.Fields[3].Asstring;
  Edir.text := FormMProv.DBProv.Fields[4].Asstring;
  ECom.text := FormMProv.DBProv.Fields[5].Asstring;
  Eciu.text := FormMProv.DBProv.Fields[6].Asstring;
  MOp1.text := FormMProv.qSS_QProvTELEFONO_OP1.Asstring;
  MOp2.text := FormMProv.qSS_QProvTELEFONO_OP2.Asstring;
  MIngreso.text := FormMProv.qSS_QProvFECHA_INGRESO.Asstring;
  MModifica.text := FormMProv.qSS_QProvFECHA_MOD.Asstring;

  qSS_QLlena.sql.Clear;
  qSS_QLlena.sql.Add('Select * from Proveedor where Rut= ' + Mrut.text);
  qSS_QLlena.Open;
  if qSS_QLlenaid_proveedor.Asstring = '' then
  begin
    Id := '0';
  end
  else
  begin
    Id := qSS_QLlenaid_proveedor.Asstring;
    txt_proveedor.text := Id;
  end;

  qSS_QLlena1.sql.Clear;
  qSS_QLlena1.sql.Add('Select * from Contacto where ID_proveedor = ' + coma +
    Id + coma);
  qSS_QLlena1.Open;
  Rut := qSS_QLlena1RUT.Asstring;
  CRut.Clear;
  CDv.Clear;
  if Rut > '' then
  begin
    StrLCopy(Dest, Pchar(Rut), length(qSS_QLlena1RUT.Asstring) - 1);
    CRut.text := Dest;
    StrLCopy(Dest, Pchar(Rut), length(qSS_QLlena1RUT.Asstring));
    CDv.text := Dest[length(qSS_QLlena1RUT.Asstring) - 1];
  end;
  CNom.Clear;
  CNom.text := qSS_QLlena1.FieldByName('Nombre').Asstring;
  Fono1.Clear;
  Fono1.text := qSS_QLlena1.FieldByName('Telefono1').Asstring;
  Fono2.Clear;
  Fono2.text := qSS_QLlena1.FieldByName('Telefono2').Asstring;
  qSS_QProductos.close;
  qSS_QProductos.Parameters[0].Value := strtoint(Id);
  qSS_QProductos.Open;

  // BY HSB
  GroupBox1.Enabled := True;
  GroupBox2.Enabled := True;
  S := 'select codigo,valor,activo from parametro where codigo=244';
  ModuloBD.qSS_Query1.close;
  ModuloBD.qSS_Query1.sql.Clear;
  ModuloBD.qSS_Query1.sql.Add(S);
  ModuloBD.qSS_Query1.Open;

  if ModuloBD.qSS_Query1.FieldByName('valor').AsInteger = 1 then
  begin

    S := 'select conex_cloud from conf_sistema';
    ModuloBD.qSS_Query3.close;
    ModuloBD.qSS_Query3.sql.Clear;
    ModuloBD.qSS_Query3.sql.Add(S);
    ModuloBD.qSS_Query3.Open;

    if ModuloBD.qSS_Query3.FieldByName('conex_cloud').AsInteger = 1 then
    begin
      GroupBox1.Enabled := False;
      GroupBox2.Enabled := False;
      // Application.Title := 'Aviso';
      // ShowMessage('Conexión cloud reestablecida' + chr(13) +
      // 'Debe crear los ARTÍCULOS desde la Web.');
      Application.Title := 'Aviso';
      ShowMessage('La Edición de PROVEEDORES debe ser por el Cloud.');
      Exit;
    end;

  end;

end;

procedure TFormActualizaProv.NuevoProClick(Sender: TObject);
var
  Id, coma: string;
begin

   coma := Char(39);

   if qSS_QProductosId_proveedor.AsInteger = 0 then
   begin
   end;

   qSS_QLlena.close;
   Formagproductos.qSS_QProd.close;
   Formagproductos.qSS_QProd.sql.Text := 'Select P.Id_proveedor,A.id_articulo,A.Nombre,AP.precio AS precio, A.Sinicial,A.Smin, A.Smax, A.Descripcion, ultprecio AS ultprecio '
                                       + 'from Articulo A, Proveedor P, ArtProv AP '
                                       + 'Where  P.id_proveedor = '+FormActualizaProv.id+' and '
                                       + 'AP.Id_proveedor = P.Id_proveedor and '
                                       + 'A.id_articulo = AP.ID_articulo';

   Formagproductos.qSS_QProd.Open;
   Formagproductos.showmodal;
   qSS_QLlena.sql.Clear;

   qSS_QLlena.sql.Add('Select * from Proveedor where Rut= ' + Mrut.text);

   qSS_QLlena.Open;

   Id := qSS_QLlena.FieldByName('Id_proveedor').Asstring;
   qSS_QProductos.close;
   qSS_QProductos.Parameters[0].Value := strtoint(Id);
   qSS_QProductos.Open;

end;

procedure TFormActualizaProv.ActualizaClick(Sender: TObject);
var
  busca, coma, Id: string;
begin

  busca := Mrut.text;
  coma := Char(39);
  ModuloBD.qSS_QAct.sql.Clear;
  ModuloBD.qSS_QAct.sql.Add('Update Proveedor set ' + 'Nombre =' + coma +
    Enom.text + coma + ',' + 'Giro =' + coma + EGiro.text + coma + ',' +
    'Direccion =' + coma + Edir.text + coma + ',' + 'Comuna=' + coma + ECom.text
    + coma + ',' + 'Ciudad=' + coma + Eciu.text + coma + ',' + 'Telefono_Op1 ='
    + coma + MOp1.text + coma + ',' + 'Telefono_Op2=' + coma + MOp2.text + coma
    + ',' + 'Rut = ' + coma + Mrut.text + coma + ',' + 'Dv = ' + coma + MDv.text
    + coma + ', SUBIDA_CLOUD=0' + ' Where id_proveedor=' + txt_proveedor.text);
  // QAct.SQL.Text;
  ModuloBD.qSS_QAct.ExecSQL;
  qSS_QLlena.sql.Clear;
  qSS_QLlena.sql.Add('Select * from Proveedor where id_proveedor= ' +
    txt_proveedor.text);
  qSS_QLlena.Open;
  Id := qSS_QLlena.FieldByName('Id_proveedor').Asstring;
  if (CRut.text <> '') and (CNom.text <> '') then
  begin
    ModuloBD.qSS_Qborra.sql.Clear;
    ModuloBD.qSS_Qborra.sql.Add
      ('Select * from contacto where id_proveedor =' + Id);
    ModuloBD.qSS_Qborra.Open;
    if ModuloBD.qSS_Qborra.RecordCount = 0 then
    begin
      ModuloBD.qSS_QAct.sql.Clear;
      ModuloBD.qSS_QAct.sql.Add
        ('insert into Contacto(id_proveedor,Rut,Nombre,Telefono1,Telefono2)' +
        ' values(' + Id + ',' + coma + CRut.text + CDv.text + coma + ',' + coma
        + CNom.text + coma + ',' + coma + Fono1.text + coma + ',' + coma +
        Fono2.text + coma + ')');
      ModuloBD.qSS_QAct.ExecSQL;
      FormMProv.qSS_QProv.sql.Clear;
      FormMProv.qSS_QProv.sql.Add('Select * from proveedor');
      FormMProv.qSS_QProv.Open;
    end
    else
    begin
      // BY HSB se agrego SUBIDA_CLOUD=0
      ModuloBD.qSS_QAct.sql.Clear;
      ModuloBD.qSS_QAct.sql.Add('Update Contacto set ' + 'Rut =' + coma +
        CRut.text + CDv.text + coma + ',' + 'Nombre =' + coma + CNom.text + coma
        + ',' + 'Telefono1 =' + coma + Fono1.text + coma + ',' + 'Telefono2=' +
        coma + Fono2.text + coma + ', SUBIDA_CLOUD=0' +
        'Where ID_proveedor=' + Id);
      ModuloBD.qSS_QAct.ExecSQL;
      FormMProv.qSS_QProv.close;
      FormMProv.qSS_QProv.Open;
    End;
  end;

  // modalresult:=1;
  qSS_QProductos.close;
  qSS_QLlena.close;
  qSS_QLlena1.close;
  ModuloBD.qSS_QAct.close;
  ModuloBD.qSS_Qborra.close;
  FormActualizaProv.close;
  FormMProv.qSS_QProv.close;
  FormMProv.qSS_QProv.Open;

end;

procedure TFormActualizaProv.Borrar1Click(Sender: TObject);
begin
  Modalresult := 1;
end;

procedure TFormActualizaProv.Salir2Click(Sender: TObject);
begin
  Modalresult := 1;
  qSS_QProductos.close;
  qSS_QLlena.close;
  qSS_QLlena1.close;
  ModuloBD.qSS_QAct.close;
  ModuloBD.qSS_Qborra.close;
  // FormMProv.show;
  FormActualizaProv.close;
end;

procedure TFormActualizaProv.BorrarClick(Sender: TObject);
begin
  if qSS_QProductos.RecordCount <= 0 then
  begin
    ShowMessage('No hay articulos para borrar');
    Exit;
  end;
  ModuloBD.qSS_Qborra.sql.Clear;
  ModuloBD.qSS_Qborra.sql.Add('delete from artprov where id_articulo=' +
    qSS_QProductosid_articulo.Asstring + ' and id_proveedor=' +
    qSS_QProductosId_proveedor.Asstring);
  ModuloBD.qSS_Qborra.ExecSQL;
  qSS_QProductos.close;
  qSS_QProductos.Open;
end;

procedure TFormActualizaProv.CRutExit(Sender: TObject);
var
  coma: string;
  Dest: array [0 .. 11] of Char;
  Hola: Pchar;
  j, i, r, code: integer;
begin
  Val(CRut.text, i, code);
  if code <> 0 then
  begin
    ShowMessage('Rut Contacto invalido');
    Exit;
  end;
  Dest[1] := '1';
  Dest[2] := '2';
  Dest[3] := '3';
  Dest[4] := '4';
  Dest[5] := '5';
  Dest[6] := '6';
  Dest[7] := '7';
  Dest[8] := '8';
  Dest[9] := '9';
  Dest[10] := 'k';
  Dest[11] := '0';
  j := (i div 1) mod 10 * 2;
  j := j + (i div 10) mod 10 * 3;
  j := j + (i div 100) mod 10 * 4;
  j := j + (i div 1000) mod 10 * 5;
  j := j + (i div 10000) mod 10 * 6;
  j := j + (i div 100000) mod 10 * 7;
  j := j + (i div 1000000) mod 10 * 2;
  j := j + (i div 10000000) mod 10 * 3;
  r := 11 - (j mod 11);
  if Dest[r] <> CDv.text then
  begin
    ShowMessage('Rut proveedor invalido');
    CRut.SetFocus;
  end;

end;

function TFormActualizaProv.Text2BD(S: String): String;
var
  i, Largo: integer;
  M: Char;
  Palabra: String;
begin
  Palabra := '';
  i := 1;
  Largo := length(S);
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

procedure TFormActualizaProv.Button1Click(Sender: TObject);
begin
  // Application.HelpJump('proveedores');
  Application.CreateForm(TFrmAyuda, FrmAyuda);
  FrmAyuda.showmodal;
  FrmAyuda.Destroy;
end;

procedure TFormActualizaProv.EnomExit(Sender: TObject);
begin
  Enom.text := Trim(Text2BD(Enom.text));
end;

procedure TFormActualizaProv.EdirExit(Sender: TObject);
begin
  Edir.text := Trim(Text2BD(Edir.text));
end;

procedure TFormActualizaProv.EGiroExit(Sender: TObject);
begin
  EGiro.text := Trim(Text2BD(EGiro.text));
end;

procedure TFormActualizaProv.EComExit(Sender: TObject);
begin
  ECom.text := Trim(Text2BD(ECom.text));
end;

procedure TFormActualizaProv.EciuExit(Sender: TObject);
begin
  Eciu.text := Trim(Text2BD(Eciu.text));
end;

end.
