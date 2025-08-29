unit UFrmeAsistenciaFuncio;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Mask, DBCtrls, Dmbd, shared, uFrmMAsistenciaFunciopas,
  Data.DB, dateutils,
  Data.Win.ADODB, Vcl.ExtCtrls, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TfrmeAsistenciaFuncio = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Salir: TcxButton;
    Grabar: TcxButton;
    txt_id: TEdit;
    cbfuncionario: TDBLookupComboBox;
    QryClientes: TADOQuery;
    GroupBox1: TGroupBox;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    ckLun: TCheckBox;
    ckMar: TCheckBox;
    ckMie: TCheckBox;
    ckJue: TCheckBox;
    ckSab: TCheckBox;
    ckVie: TCheckBox;
    ckDom: TCheckBox;
    DataSource1: TDataSource;
    QryClientesnombre: TWideStringField;
    QryClientesid_cliente: TAutoIncField;
    Label3: TLabel;
    cbcentrocosto: TDBLookupComboBox;
    QryCentroCosto: TADOQuery;
    QryCentroCostoID_CENTROCOSTO: TAutoIncField;
    QryCentroCostoID_CLIENTE: TIntegerField;
    QryCentroCostoNOMBRE: TWideStringField;
    QryCentroCostoACTIVO: TIntegerField;
    QryCentroCostocodigo: TWideStringField;
    DataSource2: TDataSource;
    rgdieta: TRadioGroup;
    rgtipo: TRadioGroup;
    procedure GrabarClick(Sender: TObject);
    procedure SalirClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    function Text2BD(S: String): String;
    procedure ckLunClick(Sender: TObject);
    procedure ckMarClick(Sender: TObject);
    procedure ckMieClick(Sender: TObject);
    procedure ckJueClick(Sender: TObject);
    procedure ckVieClick(Sender: TObject);
    procedure ckSabClick(Sender: TObject);
    procedure ckDomClick(Sender: TObject);
    procedure rgdietaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    validar, nuevo, cambioestado: boolean;
    totalhipo, totalnormal: integer;
    signohipo, signonormal: string;
    s2: string;

    function nombredia(mydate: TDateTime; nrodia: integer): boolean;
    function LastId: integer;

  end;

var
  frmeAsistenciaFuncio: TfrmeAsistenciaFuncio;

implementation

{$R *.DFM}

uses Main;

function TfrmeAsistenciaFuncio.LastId: integer;
begin
  result := 0;
  ModuloBD.qSS1.close;
  ModuloBD.qSS1.sql.Text := 'select IDENT_CURRENT(' + QuotedStr('rancho_dias') +
    ') as lastid';
  ModuloBD.qSS1.open;
  result := ModuloBD.qSS1.Fieldbyname('lastid').AsInteger;

end;

procedure TfrmeAsistenciaFuncio.GrabarClick(Sender: TObject);
var

   idranchodias,id_operador, S, s1, srut, id: string;

   lun, mar, mie, jue, vie, sab, dom, hipo, norm, admin, opera: integer;

begin

   hipo := 0;
   norm := 0;
   admin := 0;
   opera := 0;
   totalhipo := 1;
   totalnormal := 1;

   if   Trim(cbfuncionario.Text) = ''
   then begin

      ShowMessage('Debe indicar el nombre del funcionario');
      cbfuncionario.SetFocus;
      Exit;

   end;

   if   (ckLun.Checked)
   then lun := 1
   else lun := 0;

   if   (ckMar.Checked)
   then mar := 1
   else mar := 0;

   if   (ckMie.Checked)
   then mie := 1
   else mie := 0;

   if   (ckJue.Checked)
   then jue := 1
   else jue := 0;

   if   (ckVie.Checked)
   then vie := 1
   else vie := 0;

   if   (ckSab.Checked)
   then sab := 1
   else sab := 0;

   if   (ckDom.Checked)
   then dom := 1
   else dom := 0;

   case rgdieta.ItemIndex of

      0 : hipo := 1;
      1 : norm := 1;

   end;

   case rgtipo.ItemIndex of

      0 : admin := 1;
      1 : opera := 1;

   end;

   s1 := 'select rut,dv from clientes where id_cliente='+inttostr(cbfuncionario.KeyValue);

   ModuloBD.qSS1.Close;
   ModuloBD.qSS1.SQL.Text := s1;
   ModuloBD.qSS1.open;

   srut := ModuloBD.qSS1.FieldByName('rut').AsString + ModuloBD.qSS1.FieldByName('dv').AsString;

   if   nuevo
   then begin

      idranchodias:=inttostr(LastID+1);

      S := 'INSERT INTO rancho_dias (ID_CLIENTE, RUT,lun, mar, mie, jue,vie, sab, dom,'
          +'HIPOCALORICO,NORMAL, ADMINISTRATIVO,OPERATIVO) VALUES ('
          + '''' + inttostr(cbfuncionario.KeyValue) + ''','
          + quotedstr(srut) + ','
          + inttostr(lun) + ','
          + inttostr(mar) + ','
          + inttostr(mie) + ','
          + inttostr(jue) + ','
          + inttostr(vie) + ','
          + inttostr(sab) + ','
          + inttostr(dom) + ','
          + inttostr(hipo) + ','
          + inttostr(norm) + ','
          + inttostr(admin) + ','
          + inttostr(opera) + ')';
      PQueryADO(ModuloBD.qSS, S, 'e', 'guardando asistencia funcionario');

      S := ' UPDATE clientes Set id_centrocosto=' +
      inttostr(cbcentrocosto.KeyValue) + ' WHERE id_cliente=' +
      inttostr(cbfuncionario.KeyValue);
      PQueryADO(ModuloBD.qSS, S, 'e', 'guardando en clientes');


      PQueryADO(ModuloBD.qSS3, 'select * from operador where login = ''' + mainform.login + '''', 'o', 'Operador que Inserta en Asistencia Funcionario');

      id_operador := ModuloBD.qSS3.FieldByName('id_operador').AsString;

      PQueryADO(ModuloBD.qSS3, 'insert into operador_transaccion'
                             + ' (id_operador,login,id_tipo_registro,N_registro,fecha,observacion,hora,turno,NUMERO_IP)'
                             + ' values('
                             + id_operador + ','
                             + #39 + mainform.login + #39 + ','
                             + inttostr(33) + ',' // Elimina NOTA CREDITO
                             + idranchodias + ','
                             + #39 + FechaBD(date) + #39 + ','
                             + #39 + quotedstr('') + quotedstr('') + #39 + ','
                             + #39 + TimeToStr(time) + #39 + ','
                             + idranchodias + ','
                             + '''' + IP + ''')', 'e', 'Insertar Asistencia Funcionario');

   end
   else
   begin

      S := ' UPDATE rancho_dias Set lun=' + inttostr(lun) + ','
         + 'mar=' + inttostr(mar) + ','
         + 'mie=' + inttostr(mie) + ','
         + 'jue=' + inttostr(jue) + ','
         + 'vie=' + inttostr(vie) + ','
         + 'sab=' + inttostr(sab) + ','
         + 'dom=' + inttostr(dom) + ','
         + 'HIPOCALORICO=' + inttostr(hipo) + ','
         + 'NORMAL=' + inttostr(norm) + ','
         + 'ADMINISTRATIVO=' + inttostr(admin) + ','
         + 'OPERATIVO=' + inttostr(opera)
         + ' WHERE ID_RANCHO_DIAS=' + txt_id.Text;
      PQueryADO(ModuloBD.qSS, S, 'e', 'guardando asistencia funcionario');

      S := ' UPDATE clientes Set id_centrocosto=' + inttostr(cbcentrocosto.KeyValue)
         + ' WHERE id_cliente=' + inttostr(cbfuncionario.KeyValue);
      PQueryADO(ModuloBD.qSS, S, 'e', 'guardando en clientes');


      // Operador Transaccion
      PQueryADO(ModuloBD.qSS3, 'select * from operador where login = '''+mainform.login+'''', 'o', 'Operador que modifica Asistencia Funcionario');
      id_operador := ModuloBD.qSS3.FieldByName('id_operador').AsString;

      PQueryADO(ModuloBD.qSS3, 'insert into operador_transaccion'
                              +' (id_operador,login,id_tipo_registro,N_registro,fecha,observacion,hora,turno,NUMERO_IP)'
                              +' values('
                              + id_operador + ','
                              + #39 + mainform.login + #39
                              + ',' + inttostr(33) + ',' // Elimina NOTA CREDITO
                              + txt_id.Text + ','
                              + #39 + FechaBD(date) + #39 + ','
                              + #39 + quotedstr('') + quotedstr('') + #39
                              + ',' + #39 + TimeToStr(time) + #39 + ','
                              + txt_id.Text + ','
                              + '''' + IP + ''')', 'e', 'Modificacion Asistencia Funcionario');

   end;


   // Aqui se debe actualizar la tabla de control_ranchos_diarios - 12/06/2023
   // lunes
   s :='select sum(normal) as normal from rancho_dias where lun=1';
   PQueryADO(ModuloBD.qSS, s, 'o', '');

   s := 'update control_ranchos_diarios set cant_programado_normal='+FloatToStr(ModuloBD.qSS.FieldByName('normal').AsFloat)
       +' where upper(nombre_dia)=''LUNES'' ';
   PQueryADO(ModuloBD.qSS, s, 'e', '');

   // martes
   s := 'select sum(normal) as normal from rancho_dias where mar=1';
   PQueryADO(ModuloBD.qSS, s, 'o', '');

   s := 'update control_ranchos_diarios set cant_programado_normal='+FloatToStr(ModuloBD.qSS.FieldByName('normal').AsFloat)
       +' where upper(nombre_dia)=''MARTES'' ';
   PQueryADO(ModuloBD.qSS, s, 'e', '');

   // miercoles
   s := 'select sum(normal) as normal from rancho_dias where mie=1';
   PQueryADO(ModuloBD.qSS, s, 'o', '');

   s := 'update control_ranchos_diarios set cant_programado_normal='+FloatToStr(ModuloBD.qSS.FieldByName('normal').AsFloat)
       +' where upper(nombre_dia)=''MIERCOLES'' ';
   PQueryADO(ModuloBD.qSS, s, 'e', '');

   // jueves
   s := 'select sum(normal) as normal from rancho_dias where jue=1';
   PQueryADO(ModuloBD.qSS, s, 'o', '');

   s := 'update control_ranchos_diarios set cant_programado_normal='+FloatToStr(ModuloBD.qSS.FieldByName('normal').AsFloat)
       +' where upper(nombre_dia)=''JUEVES'' ';
   PQueryADO(ModuloBD.qSS, s, 'e', '');

   // viernes
   s := 'select sum(normal) as normal from rancho_dias where vie=1';
   PQueryADO(ModuloBD.qSS, s, 'o', '');

   s := 'update control_ranchos_diarios set cant_programado_normal='+FloatToStr(ModuloBD.qSS.FieldByName('normal').AsFloat)
       +' where upper(nombre_dia)=''VIERNES'' ';
   PQueryADO(ModuloBD.qSS, s, 'e', '');

   // sabado
   s := 'select sum(normal) as normal from rancho_dias where sab=1';
   PQueryADO(ModuloBD.qSS, s, 'o', '');

   s := 'update control_ranchos_diarios set cant_programado_normal='+FloatToStr(ModuloBD.qSS.FieldByName('normal').AsFloat)
       +' where upper(nombre_dia)=''SABADO'' ';
   PQueryADO(ModuloBD.qSS, s, 'e', '');

   // domingo
   s := 'select sum(normal) as normal from rancho_dias where dom=1';
   PQueryADO(ModuloBD.qSS, s, 'o', '');

   s := 'update control_ranchos_diarios set cant_programado_normal='+FloatToStr(ModuloBD.qSS.FieldByName('normal').AsFloat)
       +' where upper(nombre_dia)=''DOMINGO'' ';
   PQueryADO(ModuloBD.qSS, s, 'e', '');


   // hipocaloricos
   // lunes
   s := 'select sum(hipocalorico) as hipo from rancho_dias where lun=1';
   PQueryADO(ModuloBD.qSS, s, 'o', '');

   s := 'update control_ranchos_diarios set cant_programado_hipo='+FloatToStr(ModuloBD.qSS.FieldByName('hipo').AsFloat)
       +' where upper(nombre_dia)=''LUNES'' ';
   PQueryADO(ModuloBD.qSS, s, 'e', '');

   // martes
   s := 'select sum(hipocalorico) as hipo from rancho_dias where mar=1';
   PQueryADO(ModuloBD.qSS, s, 'o', '');

   s := 'update control_ranchos_diarios set cant_programado_hipo='+FloatToStr(ModuloBD.qSS.FieldByName('hipo').AsFloat)
       +' where upper(nombre_dia)=''MARTES'' ';
   PQueryADO(ModuloBD.qSS, s, 'e', '');

   // miercoles
   s := 'select sum(hipocalorico) as hipo from rancho_dias where mie=1';
   PQueryADO(ModuloBD.qSS, s, 'o', '');

   s := 'update control_ranchos_diarios set cant_programado_hipo='+FloatToStr(ModuloBD.qSS.FieldByName('hipo').AsFloat)
       +' where upper(nombre_dia)=''MIERCOLES'' ';
   PQueryADO(ModuloBD.qSS, s, 'e', '');

   // jueves
   s := 'select sum(hipocalorico) as hipo from rancho_dias where jue=1';
   PQueryADO(ModuloBD.qSS, s, 'o', '');

   s := 'update control_ranchos_diarios set cant_programado_hipo='+FloatToStr(ModuloBD.qSS.FieldByName('hipo').AsFloat)
       +' where upper(nombre_dia)=''JUEVES'' ';
   PQueryADO(ModuloBD.qSS, s, 'e', '');

   // viernes
   s := 'select sum(hipocalorico) as hipo from rancho_dias where vie=1';
   PQueryADO(ModuloBD.qSS, s, 'o', '');

   s := 'update control_ranchos_diarios set cant_programado_hipo='+FloatToStr(ModuloBD.qSS.FieldByName('hipo').AsFloat)
       +' where upper(nombre_dia)=''VIERNES'' ';
   PQueryADO(ModuloBD.qSS, s, 'e', '');

   // sabado
   s := 'select sum(hipocalorico) as hipo from rancho_dias where sab=1';
   PQueryADO(ModuloBD.qSS, s, 'o', '');

   s := 'update control_ranchos_diarios set cant_programado_hipo='+FloatToStr(ModuloBD.qSS.FieldByName('hipo').AsFloat)
       +' where upper(nombre_dia)=''SABADO'' ';
   PQueryADO(ModuloBD.qSS, s, 'e', '');

   // domingo
   s := 'select sum(hipocalorico) as hipo from rancho_dias where dom=1';
   PQueryADO(ModuloBD.qSS, s, 'o', '');

   s := 'update control_ranchos_diarios set cant_programado_hipo='+FloatToStr(ModuloBD.qSS.FieldByName('hipo').AsFloat)
       +' where upper(nombre_dia)=''DOMINGO'' ';
   PQueryADO(ModuloBD.qSS, s, 'e', '');


   // ultimos update en la control_ranchos_diarios
   s := 'update control_ranchos_diarios set cant_consumo_hipo=0';
   PQueryADO(ModuloBD.qSS, s, 'e', '');

   s := 'update control_ranchos_diarios set cant_consumo_normal=0';
   PQueryADO(ModuloBD.qSS, s, 'e', '');


   FrmMAsistenciaFuncio.qSS_Q1.Close;
   FrmMAsistenciaFuncio.qSS_Q1.open;

   Close;

end;

function TfrmeAsistenciaFuncio.nombredia(mydate: TDateTime;
  nrodia: integer): boolean;
var

   LongDayNames: array [1 .. 7] of string;
   myday: string;
   i: integer;

begin

   Result := False;
   LongDayNames[1] := 'Sunday';
   LongDayNames[2] := 'Monday';
   LongDayNames[3] := 'Tuesday';
   LongDayNames[4] := 'Wednesday';
   LongDayNames[5] := 'Thursday';
   LongDayNames[6] := 'Friday';
   LongDayNames[7] := 'Saturday';

   myday := LongDayNames[DayOfWeek(mydate)];

   if   LongDayNames[nrodia] = myday
   then Result := True
   else Result := False;

end;

procedure TfrmeAsistenciaFuncio.rgdietaClick(Sender: TObject);
begin

   case rgdieta.ItemIndex of

      0:
      begin

         signohipo := '+';
         signonormal := '-';
         cambioestado := True;

      end;

      1:
      begin

         signohipo := '-';
         signonormal := '+';
         cambioestado := True;

      end;

   end;

end;

procedure TfrmeAsistenciaFuncio.SalirClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmeAsistenciaFuncio.ckDomClick(Sender: TObject);
begin

   if   ckDom.Checked
   then begin

      case rgdieta.ItemIndex of

         0:
         begin

            signohipo := '+';

            s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
                 + signohipo + inttostr(1)
                 +' WHERE NOMBRE_DIA=' + quotedstr('DOMINGO');
            PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

         end;

         1:
         begin

            signonormal := '+';

            s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
                 + signonormal + inttostr(1)
                 +' WHERE NOMBRE_DIA=' + quotedstr('DOMINGO');
            PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

         end;

      end;

   end
   else
   begin

      case rgdieta.ItemIndex of

         0:
         begin

            signohipo := '-';

            s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
                 + signohipo + inttostr(1)
                 +' WHERE NOMBRE_DIA=' + quotedstr('DOMINGO');
            PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

         end;

         1:
         begin

            signonormal := '-';

            s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
                 + signonormal + inttostr(1)
                 +' WHERE NOMBRE_DIA=' + quotedstr('DOMINGO');
            PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

         end;

      end;

   end;

   if validar then
      if   nombredia(now, 1)
      then begin

         ShowMessage('No puede Desactivar el dia actual');
         validar := False;
         ckDom.Checked := True;
         validar := True;

      end;

end;

procedure TfrmeAsistenciaFuncio.ckJueClick(Sender: TObject);
begin

   if   ckJue.Checked
   then begin

      case rgdieta.ItemIndex of

         0:
         begin

            signohipo := '+';

            s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
                 + signohipo + inttostr(1)
                 +' WHERE NOMBRE_DIA=' + quotedstr('JUEVES');
            PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

         end;

         1:
         begin

            signonormal := '+';

            s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
                 + signonormal + inttostr(1)
                 +' WHERE NOMBRE_DIA=' + quotedstr('JUEVES');
            PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

         end;

      end;

   end
   else
   begin

      case rgdieta.ItemIndex of

         0:
         begin

            signohipo := '-';

            s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
                 + signohipo + inttostr(1)
                 +' WHERE NOMBRE_DIA=' + quotedstr('JUEVES');
            PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

         end;

         1:
         begin

            signonormal := '-';

            s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
                 + signonormal + inttostr(1)
                 +' WHERE NOMBRE_DIA=' + quotedstr('JUEVES');
            PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

         end;

      end;

   end;

   if validar then
      if nombredia(now, 5)
      then begin

         ShowMessage('No puede Desactivar el dia actual');
         validar := False;
         ckJue.Checked := True;
         validar := True;

      end;

end;

procedure TfrmeAsistenciaFuncio.ckLunClick(Sender: TObject);
begin

   if   ckLun.Checked
   then begin

      case rgdieta.ItemIndex of

         0:
         begin

            signohipo := '+';

            s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
                 + signohipo + inttostr(1)
                 +' WHERE NOMBRE_DIA=' + quotedstr('LUNES');
            PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

         end;

         1:
         begin

            signonormal := '+';

            s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
                 + signonormal + inttostr(1)
                 +' WHERE NOMBRE_DIA=' + quotedstr('LUNES');
            PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

         end;

      end;

   end
   else
   begin

      case rgdieta.ItemIndex of

         0:
         begin

            signohipo := '-';

            s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
                 + signohipo + inttostr(1)
                 +' WHERE NOMBRE_DIA=' + quotedstr('LUNES');
            PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

         end;

         1:
         begin

            signonormal := '-';

            s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
                 + signonormal + inttostr(1)
                 +' WHERE NOMBRE_DIA=' + quotedstr('LUNES');
            PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

         end;

      end;

   end;

   if validar then
      if nombredia(now, 2)
      then begin

         ShowMessage('No puede Desactivar el dia actual');
         validar := False;
         ckLun.Checked := True;
         validar := True;

      end;

end;

procedure TfrmeAsistenciaFuncio.ckMarClick(Sender: TObject);
begin

   if   ckMar.Checked
   then begin

      case rgdieta.ItemIndex of

         0:
         begin

            signohipo := '+';

            s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
                 + signohipo + inttostr(1)
                 +' WHERE NOMBRE_DIA=' + quotedstr('MARTES');
            PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

         end;

         1:
         begin

            signonormal := '+';

            s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
                 + signonormal + inttostr(1)
                 +' WHERE NOMBRE_DIA=' + quotedstr('MARTES');
            PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

         end;

      end;

   end
   else
   begin

      case rgdieta.ItemIndex of

         0:
         begin

            signohipo := '-';

            s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
                 + signohipo + inttostr(1)
                 +' WHERE NOMBRE_DIA=' + quotedstr('MARTES');
            PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

         end;

         1:
         begin

            signonormal := '-';

            s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
                 + signonormal + inttostr(1)
                 +' WHERE NOMBRE_DIA=' + quotedstr('MARTES');
            PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

         end;

      end;

   end;

   if validar then
      if nombredia(now, 3)
      then begin

         ShowMessage('No puede Desactivar el dia actual');
         validar := False;
         ckMar.Checked := True;
         validar := True;

      end;

end;

procedure TfrmeAsistenciaFuncio.ckMieClick(Sender: TObject);
begin

   if   ckMie.Checked
   then begin

      case rgdieta.ItemIndex of

         0:
         begin

            signohipo := '+';

            s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
                 + signohipo + inttostr(1)
                 +' WHERE NOMBRE_DIA=' + quotedstr('MIERCOLES');
            PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

         end;

         1:
         begin

            signonormal := '+';

            s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
                 + signonormal + inttostr(1)
                 +' WHERE NOMBRE_DIA=' + quotedstr('MIERCOLES');
            PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

         end;

      end;

   end
   else
   begin

      case rgdieta.ItemIndex of

         0:
         begin

            signohipo := '-';

            s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
                 + signohipo + inttostr(1)
                 +' WHERE NOMBRE_DIA=' + quotedstr('MIERCOLES');
            PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

         end;

         1:
         begin

            signonormal := '-';

            s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
                 + signonormal + inttostr(1)
                 +' WHERE NOMBRE_DIA=' + quotedstr('MIERCOLES');
            PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

         end;

      end;

   end;

   if validar then
      if   nombredia(now, 4)
      then begin

         ShowMessage('No puede Desactivar el dia actual');
         validar := False;
         ckMie.Checked := True;
         validar := True;

      end;

end;

procedure TfrmeAsistenciaFuncio.ckSabClick(Sender: TObject);
begin

   if   ckSab.Checked
   then begin

      case rgdieta.ItemIndex of

         0:
         begin

            signohipo := '+';

            s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
                 + signohipo + inttostr(1)
                 +' WHERE NOMBRE_DIA=' + quotedstr('SABADO');
            PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

         end;

         1:
         begin

            signonormal := '+';

            s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
                 + signonormal + inttostr(1)
                 +' WHERE NOMBRE_DIA=' + quotedstr('SABADO');
            PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

         end;

      end;

   end
   else
   begin

      case rgdieta.ItemIndex of

         0:
         begin

            signohipo := '-';

            s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
                 + signohipo + inttostr(1)
                 +' WHERE NOMBRE_DIA=' + quotedstr('SABADO');
            PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

         end;

         1:
         begin

            signonormal := '-';

            s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
                 + signonormal + inttostr(1)
                 +' WHERE NOMBRE_DIA=' + quotedstr('SABADO');
            PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

         end;

      end;

   end;

   if validar then
      if   nombredia(now, 7)
      then begin

         ShowMessage('No puede Desactivar el dia actual');
         validar := False;
         ckSab.Checked := True;
         validar := True;

      end;

end;

procedure TfrmeAsistenciaFuncio.ckVieClick(Sender: TObject);
begin

   if   ckVie.Checked
   then begin

      case rgdieta.ItemIndex of

         0:
         begin

            signohipo := '+';

            s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
                 + signohipo + inttostr(1)
                 +' WHERE NOMBRE_DIA=' + quotedstr('VIERNES');
            PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

         end;

         1:
         begin

            signonormal := '+';

            s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
                 + signonormal + inttostr(1)
                 +' WHERE NOMBRE_DIA=' + quotedstr('VIERNES');
            PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

         end;

      end;

   end
   else
   begin

      case rgdieta.ItemIndex of

         0:
         begin

            signohipo := '-';

            s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
                 + signohipo + inttostr(1)
                 +' WHERE NOMBRE_DIA=' + quotedstr('VIERNES');
            PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

         end;

         1:
         begin

            signonormal := '-';

            s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
                 + signonormal + inttostr(1)
                 +' WHERE NOMBRE_DIA=' + quotedstr('VIERNES');
            PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

         end;

      end;

   end;

   if validar then
      if   nombredia(now, 6)
      then begin

         ShowMessage('No puede Desactivar el dia actual');
         validar := False;
         ckVie.Checked := True;
         validar := True;

      end;

end;

procedure TfrmeAsistenciaFuncio.FormActivate(Sender: TObject);
begin

   QryClientes.Close;
   QryClientes.open;

   QryCentroCosto.Close;
   QryCentroCosto.open;

   if   nuevo
   then begin

      cbfuncionario.Enabled := True;
      cbcentrocosto.Enabled := True;
      txt_id.Enabled := False;
      cbfuncionario.SetFocus;

   end
   else
   begin

      cbfuncionario.Enabled := False;
      cbcentrocosto.Enabled := False;

   end;

end;

procedure TfrmeAsistenciaFuncio.FormShow(Sender: TObject);
begin

   cambioestado := False;

end;

function TfrmeAsistenciaFuncio.Text2BD(S: String): String;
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

      if   ((((Ord(M) >= 33) and (Ord(M) <= 41) and (Ord(M) <> 37)) or
           ((Ord(M) >= 58) and (Ord(M) <= 64))) or
           (((Ord(M) >= 91) and (Ord(M) <= 96)) or ((M = '¿') or (M = '¡'))) or
           (((Ord(M) >= 123) and (Ord(M) <= 163)) or ((Ord(M) >= 166) and
           (Ord(M) <= 208)))) or
           ((((Ord(M) >= 210) and (Ord(M) <= 240)) or ((Ord(M) >= 242) and
           (Ord(M) <= 254))))
      then begin

         Palabra := M + Palabra;
         Delete(S, i, 1); // Borra del String S, la Posicion I un caracter
         Dec(Largo); // Disminuye el Tamaño(Cifra) del String S

      end
      else Inc(i);

   end;

   Text2BD := S;

end;

end.
