unit UFrmeAsistenciaNuevoFuncio;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Mask, DBCtrls, Dmbd, shared, uFrmMAsistenciaFunciopas,
  Data.DB, dateutils, strutils,
  Data.Win.ADODB, Vcl.ExtCtrls, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TfrmeAsistenciaNuevoFuncio = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Salir: TcxButton;
    Grabar: TcxButton;
    txt_id: TEdit;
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
    Label4: TLabel;
    ednombre: TEdit;
    edrut: TEdit;
    Label12: TLabel;
    edgrado: TEdit;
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
    procedure edrutExit(Sender: TObject);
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
    function LastIdCliente: integer;

  end;

var
  frmeAsistenciaNuevoFuncio: TfrmeAsistenciaNuevoFuncio;
  edrutsinguion: string;

implementation

{$R *.DFM}

uses Main;

function TfrmeAsistenciaNuevoFuncio.LastIdCliente: integer;
begin
  result := 0;
  ModuloBD.qSS1.close;
  ModuloBD.qSS1.sql.Text := 'select IDENT_CURRENT(' + QuotedStr('clientes') +
    ') as lastid';
  ModuloBD.qSS1.open;
  result := ModuloBD.qSS1.Fieldbyname('lastid').AsInteger;

end;

function TfrmeAsistenciaNuevoFuncio.LastId: integer;
begin
  result := 0;
  ModuloBD.qSS1.close;
  ModuloBD.qSS1.sql.Text := 'select IDENT_CURRENT(' + QuotedStr('rancho_dias') +
    ') as lastid';
  ModuloBD.qSS1.open;
  result := ModuloBD.qSS1.Fieldbyname('lastid').AsInteger;

end;

procedure TfrmeAsistenciaNuevoFuncio.GrabarClick(Sender: TObject);
var
  xrut, dv, idranchodias, id_operador, S, s1, srut, id: string;
  idcliente, lun, mar, mie, jue, vie, sab, dom, hipo, norm, admin,
    opera: integer;
begin

  hipo := 0;
  norm := 0;
  admin := 0;
  opera := 0;
  totalhipo := 1;
  totalnormal := 1;

  if Trim(edrut.Text) = '' then
  begin
    ShowMessage('Debe indicar el RUT del funcionario');
    edrut.SetFocus;
    Exit;
  end;

  if Trim(txt_id.Text) = '' then
  begin
    ShowMessage('Debe indicar el codigo del funcionario');
    txt_id.SetFocus;
    Exit;
  end;

  if Trim(ednombre.Text) = '' then
  begin
    ShowMessage('Debe indicar el nombre del funcionario');
    ednombre.SetFocus;
    Exit;
  end;


// checkbox lunes
  if ckLun.Checked then
  begin
    case rgdieta.ItemIndex of
      0:
        begin
          signohipo := '+';
          s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
            + signohipo + inttostr(1) + ' WHERE NOMBRE_DIA=' +
            QuotedStr('LUNES');
          PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');
        end;

      1:
        begin
          signonormal := '+';
          s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
            + signonormal + inttostr(1) + ' WHERE NOMBRE_DIA=' +
            QuotedStr('LUNES');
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
            + signohipo + inttostr(1) + ' WHERE NOMBRE_DIA=' +
            QuotedStr('LUNES');
          PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

        end;

      1:
        begin
          signonormal := '-';
          s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
            + signonormal + inttostr(1) + ' WHERE NOMBRE_DIA=' +
            QuotedStr('LUNES');
          PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

        end;
    end;
  end;

  // checkbox martes
  if ckMar.Checked then
  begin
    case rgdieta.ItemIndex of
      0:
        begin
          signohipo := '+';
          s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
            + signohipo + inttostr(1) + ' WHERE NOMBRE_DIA=' +
            QuotedStr('MARTES');
          PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');
        end;

      1:
        begin
          signonormal := '+';
          s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
            + signonormal + inttostr(1) + ' WHERE NOMBRE_DIA=' +
            QuotedStr('MARTES');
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
            + signohipo + inttostr(1) + ' WHERE NOMBRE_DIA=' +
            QuotedStr('MARTES');
          PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

        end;

      1:
        begin
          signonormal := '-';
          s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
            + signonormal + inttostr(1) + ' WHERE NOMBRE_DIA=' +
            QuotedStr('MARTES');
          PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

        end;
    end;
  end;

  // checkbox miercoles
  if ckMie.Checked then
  begin
    case rgdieta.ItemIndex of
      0:
        begin
          signohipo := '+';
          s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
            + signohipo + inttostr(1) + ' WHERE NOMBRE_DIA=' +
            QuotedStr('MIERCOLES');
          PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');
        end;

      1:
        begin
          signonormal := '+';
          s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
            + signonormal + inttostr(1) + ' WHERE NOMBRE_DIA=' +
            QuotedStr('MIERCOLES');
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
            + signohipo + inttostr(1) + ' WHERE NOMBRE_DIA=' +
            QuotedStr('MIERCOLES');
          PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

        end;

      1:
        begin
          signonormal := '-';
          s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
            + signonormal + inttostr(1) + ' WHERE NOMBRE_DIA=' +
            QuotedStr('MIERCOLES');
          PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

        end;
    end;
  end;

  // checkbox jueves
  if ckJue.Checked then
  begin
    case rgdieta.ItemIndex of
      0:
        begin
          signohipo := '+';
          s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
            + signohipo + inttostr(1) + ' WHERE NOMBRE_DIA=' +
            QuotedStr('JUEVES');
          PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');
        end;

      1:
        begin
          signonormal := '+';
          s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
            + signonormal + inttostr(1) + ' WHERE NOMBRE_DIA=' +
            QuotedStr('JUEVES');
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
            + signohipo + inttostr(1) + ' WHERE NOMBRE_DIA=' +
            QuotedStr('JUEVES');
          PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

        end;

      1:
        begin
          signonormal := '-';
          s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
            + signonormal + inttostr(1) + ' WHERE NOMBRE_DIA=' +
            QuotedStr('JUEVES');
          PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

        end;
    end;
  end;

  // checkbox viernes
  if ckVie.Checked then
  begin
    case rgdieta.ItemIndex of
      0:
        begin
          signohipo := '+';
          s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
            + signohipo + inttostr(1) + ' WHERE NOMBRE_DIA=' +
            QuotedStr('VIERNES');
          PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');
        end;

      1:
        begin
          signonormal := '+';
          s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
            + signonormal + inttostr(1) + ' WHERE NOMBRE_DIA=' +
            QuotedStr('VIERNES');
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
            + signohipo + inttostr(1) + ' WHERE NOMBRE_DIA=' +
            QuotedStr('VIERNES');
          PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

        end;

      1:
        begin
          signonormal := '-';
          s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
            + signonormal + inttostr(1) + ' WHERE NOMBRE_DIA=' +
            QuotedStr('VIERNES');
          PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

        end;
    end;
  end;

  // checkbox sabado
  if ckSab.Checked then
  begin
    case rgdieta.ItemIndex of
      0:
        begin
          signohipo := '+';
          s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
            + signohipo + inttostr(1) + ' WHERE NOMBRE_DIA=' +
            QuotedStr('SABADO');
          PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');
        end;

      1:
        begin
          signonormal := '+';
          s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
            + signonormal + inttostr(1) + ' WHERE NOMBRE_DIA=' +
            QuotedStr('SABADO');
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
            + signohipo + inttostr(1) + ' WHERE NOMBRE_DIA=' +
            QuotedStr('SABADO');
          PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

        end;

      1:
        begin
          signonormal := '-';
          s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
            + signonormal + inttostr(1) + ' WHERE NOMBRE_DIA=' +
            QuotedStr('SABADO');
          PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

        end;
    end;
  end;

  // checkbox domingo
  if ckDom.Checked then
  begin
    case rgdieta.ItemIndex of
      0:
        begin
          signohipo := '+';
          s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
            + signohipo + inttostr(1) + ' WHERE NOMBRE_DIA=' +
            QuotedStr('DOMINGO');
          PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');
        end;

      1:
        begin
          signonormal := '+';
          s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
            + signonormal + inttostr(1) + ' WHERE NOMBRE_DIA=' +
            QuotedStr('DOMINGO');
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
            + signohipo + inttostr(1) + ' WHERE NOMBRE_DIA=' +
            QuotedStr('DOMINGO');
          PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

        end;

      1:
        begin
          signonormal := '-';
          s2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
            + signonormal + inttostr(1) + ' WHERE NOMBRE_DIA=' +
            QuotedStr('DOMINGO');
          PQueryADO(ModuloBD.qSS, s2, 'e', 'guardando en control ranchos dias');

        end;
    end;
  end;





  if (ckLun.Checked) then
    lun := 1
  else
    lun := 0;
  if (ckMar.Checked) then
    mar := 1
  else
    mar := 0;
  if (ckMie.Checked) then
    mie := 1
  else
    mie := 0;
  if (ckJue.Checked) then
    jue := 1
  else
    jue := 0;
  if (ckVie.Checked) then
    vie := 1
  else
    vie := 0;
  if (ckSab.Checked) then
    sab := 1
  else
    sab := 0;
  if (ckDom.Checked) then
    dom := 1
  else
    dom := 0;

  case rgdieta.ItemIndex of
    0:
      hipo := 1;
    1:
      norm := 1;
  end;

  case rgtipo.ItemIndex of
    0:
      admin := 1;
    1:
      opera := 1;
  end;

  dv := copy(edrutsinguion, length(Trim(edrutsinguion)), 1);
  xrut := copy(edrutsinguion, 1, length(Trim(edrutsinguion)) - 1);
  // BY HSB obtener ultimo cliente
  // idcliente:=
  S := 'INSERT INTO clientes (CODIGO,CODIGO_FUNCIONARIO,fecha_ingreso, nombre, RUT,DV,'
    + 'actividad,direccion,comuna,derecho_rancho,subida_cloud,GRADO_FUNCIONARIO,id_convenio, id_padre,tipo,activo) VALUES ('
    + QuotedStr(txt_id.Text) + ',' + QuotedStr(txt_id.Text) + ',' +
    QuotedStr(Fechabd(date)) + ',' + QuotedStr(ednombre.Text) + ',' +
    QuotedStr(xrut) + ',' + QuotedStr(dv) + ',' +
    QuotedStr('FUNCIONARIO CARABINEROS') + ',' + QuotedStr('S/D') + ',' +
    QuotedStr('S/C') + ',' + '1' + ',' + '0,' + QuotedStr(edgrado.Text) +',1,1,'+
    QuotedStr('Empleado') + ',' + '1' + ')';
  PQueryADO(ModuloBD.qSS, S, 'e', 'guardando asistencia funcionario');

  idcliente := LastIdCliente;

  srut := xrut + dv;

  If nuevo then
  begin
    idranchodias := inttostr(LastId + 1);
    S := 'INSERT INTO rancho_dias (ID_CLIENTE, RUT,lun, mar, mie, jue,vie, sab, dom,'
      + 'HIPOCALORICO,NORMAL, ADMINISTRATIVO,OPERATIVO) VALUES (' + '''' +
      inttostr(idcliente) + ''',' + QuotedStr(srut) + ',' + inttostr(lun) + ','
      + inttostr(mar) + ',' + inttostr(mie) + ',' + inttostr(jue) + ',' +
      inttostr(vie) + ',' + inttostr(sab) + ',' + inttostr(dom) + ',' +
      inttostr(hipo) + ',' + inttostr(norm) + ',' + inttostr(admin) + ',' +
      inttostr(opera) + ')';
    PQueryADO(ModuloBD.qSS, S, 'e', 'guardando asistencia funcionario');

    S := ' UPDATE clientes Set id_centrocosto=' +
      inttostr(cbcentrocosto.KeyValue) + ' WHERE id_cliente=' +
      inttostr(idcliente);
    PQueryADO(ModuloBD.qSS, S, 'e', 'guardando en clientes');

    // BY HSB modificado 19/04/2022 pedido por Jean-Alex
    // if cambioestado then
    // begin
//    if (ckLun.Checked) then
//    begin
//      S := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
//        + signohipo + inttostr(totalhipo) +
//        ',CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL' + signonormal +
//        inttostr(totalnormal) + ' WHERE NOMBRE_DIA=' + QuotedStr('LUNES');
//      PQueryADO(ModuloBD.qSS, S, 'e', 'guardando en control ranchos dias');
//
//    end;
//
//    if (ckMar.Checked) then
//    begin
//      S := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
//        + signohipo + inttostr(totalhipo) +
//        ',CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL' + signonormal +
//        inttostr(totalnormal) + ' WHERE NOMBRE_DIA=' + QuotedStr('MARTES');
//
//      PQueryADO(ModuloBD.qSS, S, 'e', 'guardando en control ranchos dias');
//    end;
//
//    if (ckMie.Checked) then
//    begin
//      S := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
//        + signohipo + inttostr(totalhipo) +
//        ',CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL ' + signonormal +
//        inttostr(totalnormal) + ' WHERE NOMBRE_DIA=' + QuotedStr('MIERCOLES');
//      PQueryADO(ModuloBD.qSS, S, 'e', 'guardando en control ranchos dias');
//
//    end;
//
//    if (ckJue.Checked) then
//    begin
//      S := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
//        + signohipo + inttostr(totalhipo) +
//        ',CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL' + signonormal +
//        inttostr(totalnormal) + ' WHERE NOMBRE_DIA=' + QuotedStr('JUEVES');
//
//      PQueryADO(ModuloBD.qSS, S, 'e', 'guardando en control ranchos dias');
//    end;
//
//    if (ckVie.Checked) then
//    begin
//
//      S := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
//        + signohipo + inttostr(totalhipo) +
//        ',CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL' + signonormal +
//        inttostr(totalnormal) + ' WHERE NOMBRE_DIA=' + QuotedStr('VIERNES');
//      PQueryADO(ModuloBD.qSS, S, 'e', 'guardando en control ranchos dias');
//    end;
//
//    if (ckSab.Checked) then
//    begin
//      S := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
//        + signohipo + inttostr(totalhipo) +
//        ',CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL' + signonormal +
//        inttostr(totalnormal) + ' WHERE NOMBRE_DIA=' + QuotedStr('SABADO');
//      PQueryADO(ModuloBD.qSS, S, 'e', 'guardando en control ranchos dias');
//
//    end;
//
//    if (ckDom.Checked) then
//    begin
//      S := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
//        + signohipo + inttostr(totalhipo) +
//        ',CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL' + signonormal +
//        inttostr(totalnormal) + ' WHERE NOMBRE_DIA=' + QuotedStr('DOMINGO');
//
//      PQueryADO(ModuloBD.qSS, S, 'e', 'guardando en control ranchos dias');
//    end;

    S := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=0' +
      ' WHERE CANT_PROGRAMADO_HIPO<0';
    PQueryADO(ModuloBD.qSS, S, 'e', 'guardando en control ranchos dias');

    S := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=0' +
      ' WHERE CANT_PROGRAMADO_NORMAL<0 ';
    PQueryADO(ModuloBD.qSS, S, 'e', 'guardando en control ranchos dias');
    /// /////////////////
    // cambioestado := False;
    // end;
    // Operador Transaccion
    PQueryADO(ModuloBD.qSS3, 'select * from operador where login = ''' +
      mainform.login + '''', 'o',
      'Operador que Inserta en Asistencia Funcionario');
    id_operador := ModuloBD.qSS3.Fieldbyname('id_operador').AsString;

    PQueryADO(ModuloBD.qSS3, 'insert into operador_transaccion' +
      ' (id_operador,login,id_tipo_registro,N_registro,fecha,observacion,hora,turno,NUMERO_IP)'
      + ' values(' + id_operador + ',' + #39 + mainform.login + #39 + ',' +
      inttostr(33) + ',' // Elimina NOTA CREDITO
      + idranchodias + ',' + #39 + Fechabd(date) + #39 + ',' + #39 +
      QuotedStr('') + QuotedStr('') + #39 + ',' + #39 + TimeToStr(time) + #39 +
      ',' + idranchodias + ',' + '''' + IP + ''')', 'e',
      'Insertar Asistencia Funcionario');

  end
  else
  begin
    S := ' UPDATE rancho_dias Set lun=' + inttostr(lun) + ',' + 'mar=' +
      inttostr(mar) + ',' + ' mie=' + inttostr(mie) + ',' + ' jue=' +
      inttostr(jue) + ',' + ' vie=' + inttostr(vie) + ',' + ' sab=' +
      inttostr(sab) + ',' + ' dom=' + inttostr(dom) + ',' + ' HIPOCALORICO=' +
      inttostr(hipo) + ',' + ' NORMAL=' + inttostr(norm) + ',' +
      ' ADMINISTRATIVO=' + inttostr(admin) + ',' + ' OPERATIVO=' +
      inttostr(opera) + ' WHERE ID_RANCHO_DIAS=' + txt_id.Text;
    PQueryADO(ModuloBD.qSS, S, 'e', 'guardando asistencia funcionario');

    S := ' UPDATE clientes Set id_centrocosto=' +
      inttostr(cbcentrocosto.KeyValue) + ' WHERE id_cliente=' +
      inttostr(idcliente);
    PQueryADO(ModuloBD.qSS, S, 'e', 'guardando en clientes');

    // BY HSB modificado 19/04/2022 pedido por Jean-Alex
    if cambioestado then
    begin
      if (ckLun.Checked) then
      begin
        S := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
          + signohipo + inttostr(totalhipo) +
          ',CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL' + signonormal +
          inttostr(totalnormal) + ' WHERE NOMBRE_DIA=' + QuotedStr('LUNES');
        PQueryADO(ModuloBD.qSS, S, 'e', 'guardando en control ranchos dias');

      end;

      if (ckMar.Checked) then
      begin
        S := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
          + signohipo + inttostr(totalhipo) +
          ',CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL' + signonormal +
          inttostr(totalnormal) + ' WHERE NOMBRE_DIA=' + QuotedStr('MARTES');

        PQueryADO(ModuloBD.qSS, S, 'e', 'guardando en control ranchos dias');
      end;

      if (ckMie.Checked) then
      begin
        S := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
          + signohipo + inttostr(totalhipo) +
          ',CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL ' + signonormal +
          inttostr(totalnormal) + ' WHERE NOMBRE_DIA=' + QuotedStr('MIERCOLES');
        PQueryADO(ModuloBD.qSS, S, 'e', 'guardando en control ranchos dias');

      end;

      if (ckJue.Checked) then
      begin
        S := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
          + signohipo + inttostr(totalhipo) +
          ',CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL' + signonormal +
          inttostr(totalnormal) + ' WHERE NOMBRE_DIA=' + QuotedStr('JUEVES');

        PQueryADO(ModuloBD.qSS, S, 'e', 'guardando en control ranchos dias');
      end;

      if (ckVie.Checked) then
      begin

        S := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
          + signohipo + inttostr(totalhipo) +
          ',CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL' + signonormal +
          inttostr(totalnormal) + ' WHERE NOMBRE_DIA=' + QuotedStr('VIERNES');
        PQueryADO(ModuloBD.qSS, S, 'e', 'guardando en control ranchos dias');
      end;

      if (ckSab.Checked) then
      begin
        S := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
          + signohipo + inttostr(totalhipo) +
          ',CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL' + signonormal +
          inttostr(totalnormal) + ' WHERE NOMBRE_DIA=' + QuotedStr('SABADO');
        PQueryADO(ModuloBD.qSS, S, 'e', 'guardando en control ranchos dias');

      end;

      if (ckDom.Checked) then
      begin
        S := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
          + signohipo + inttostr(totalhipo) +
          ',CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL' + signonormal +
          inttostr(totalnormal) + ' WHERE NOMBRE_DIA=' + QuotedStr('DOMINGO');

        PQueryADO(ModuloBD.qSS, S, 'e', 'guardando en control ranchos dias');
      end;

      S := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=0' +
        ' WHERE CANT_PROGRAMADO_HIPO<0';
      PQueryADO(ModuloBD.qSS, S, 'e', 'guardando en control ranchos dias');

      S := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=0' +
        ' WHERE CANT_PROGRAMADO_NORMAL<0 ';
      PQueryADO(ModuloBD.qSS, S, 'e', 'guardando en control ranchos dias');
      /// /////////////////
      cambioestado := False;
    end;
    // Operador Transaccion
    PQueryADO(ModuloBD.qSS3, 'select * from operador where login = ''' +
      mainform.login + '''', 'o',
      'Operador que modifica Asistencia Funcionario');
    id_operador := ModuloBD.qSS3.Fieldbyname('id_operador').AsString;

    PQueryADO(ModuloBD.qSS3, 'insert into operador_transaccion' +
      ' (id_operador,login,id_tipo_registro,N_registro,fecha,observacion,hora,turno,NUMERO_IP)'
      + ' values(' + id_operador + ',' + #39 + mainform.login + #39 + ',' +
      inttostr(33) + ',' // Elimina NOTA CREDITO
      + txt_id.Text + ',' + #39 + Fechabd(date) + #39 + ',' + #39 +
      QuotedStr('') + QuotedStr('') + #39 + ',' + #39 + TimeToStr(time) + #39 +
      ',' + txt_id.Text + ',' + '''' + IP + ''')', 'e',
      'Modificacion Asistencia Funcionario');

  end;
  FrmMAsistenciaFuncio.qSS_Q1.close;
  FrmMAsistenciaFuncio.qSS_Q1.open;
  close;

end;

function TfrmeAsistenciaNuevoFuncio.nombredia(mydate: TDateTime;
  nrodia: integer): boolean;
var
  LongDayNames: array [1 .. 7] of string;
  myday: string;
  i: integer;
begin
  result := False;
  LongDayNames[1] := 'Sunday';
  LongDayNames[2] := 'Monday';
  LongDayNames[3] := 'Tuesday';
  LongDayNames[4] := 'Wednesday';
  LongDayNames[5] := 'Thursday';
  LongDayNames[6] := 'Friday';
  LongDayNames[7] := 'Saturday';

  myday := LongDayNames[DayOfWeek(mydate)];
  if LongDayNames[nrodia] = myday then
    result := True
  else
    result := False;

end;

procedure TfrmeAsistenciaNuevoFuncio.rgdietaClick(Sender: TObject);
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

procedure TfrmeAsistenciaNuevoFuncio.SalirClick(Sender: TObject);
begin
  close;
end;

procedure TfrmeAsistenciaNuevoFuncio.ckDomClick(Sender: TObject);
begin

  if validar then
    if nombredia(now, 1) then
    begin
      ShowMessage('No puede Desactivar el dia actual');
      validar := False;
      ckDom.Checked := True;
      validar := True;

    end;

end;

procedure TfrmeAsistenciaNuevoFuncio.ckJueClick(Sender: TObject);
begin

  if validar then
    if nombredia(now, 5) then
    begin

      ShowMessage('No puede Desactivar el dia actual');
      validar := False;
      ckJue.Checked := True;
      validar := True;
    end;

end;

procedure TfrmeAsistenciaNuevoFuncio.ckLunClick(Sender: TObject);
begin

  if validar then
    if nombredia(now, 2) then
    begin
      ShowMessage('No puede Desactivar el dia actual');
      validar := False;
      ckLun.Checked := True;
      validar := True;
    end;

end;

procedure TfrmeAsistenciaNuevoFuncio.ckMarClick(Sender: TObject);
begin

  if validar then
    if nombredia(now, 3) then
    begin
      ShowMessage('No puede Desactivar el dia actual');
      validar := False;
      ckMar.Checked := True;
      validar := True;
    end;

end;

procedure TfrmeAsistenciaNuevoFuncio.ckMieClick(Sender: TObject);
begin

  if validar then
    if nombredia(now, 4) then
    begin
      ShowMessage('No puede Desactivar el dia actual');
      validar := False;
      ckMie.Checked := True;
      validar := True;
    end;

end;

procedure TfrmeAsistenciaNuevoFuncio.ckSabClick(Sender: TObject);
begin

  if validar then
    if nombredia(now, 7) then
    begin
      ShowMessage('No puede Desactivar el dia actual');
      validar := False;
      ckSab.Checked := True;
      validar := True;
    end;

end;

procedure TfrmeAsistenciaNuevoFuncio.ckVieClick(Sender: TObject);
begin

  if validar then
    if nombredia(now, 6) then
    begin
      ShowMessage('No puede Desactivar el dia actual');
      validar := False;
      ckVie.Checked := True;
      validar := True;
    end;
end;

procedure TfrmeAsistenciaNuevoFuncio.edrutExit(Sender: TObject);
var
  PosDV: integer;
  srut, sdv: string;
begin
  if edrut.Text <> '' then
  begin

    edrutsinguion := AnsiReplaceStr(Trim(edrut.Text), '-', '');
    if CheckRut(edrutsinguion) then
    begin

      PosDV := AnsiPos('-', Trim(edrut.Text));
      if PosDV > 1 then
      begin
        srut := copy(Trim(edrut.Text), 1, PosDV - 1);
        sdv := copy(Trim(edrut.Text), length(Trim(edrut.Text)), 1);
      end
      else begin

        srut := copy(Trim(edrut.Text), 1, length(Trim(edrut.Text)) - 1);
        sdv := copy(Trim(edrut.Text), length(Trim(edrut.Text)), 1);

      end;

      ModuloBD.QryExecute.close;
      ModuloBD.QryExecute.sql.Text := 'select rut,dv from clientes where rut=' +
        QuotedStr(srut) + ' and dv=' + QuotedStr(sdv);
      ModuloBD.QryExecute.open;
      if ModuloBD.QryExecute.RecordCount > 0 then
      begin
        ShowMessage('El RUT ya existe. Por Favor Intente Nuevamente.');
        edrut.SetFocus;
      end;

    end
    else
    begin
      // ShowMessage('');
      edrut.SetFocus;
    end;
  end;
end;

procedure TfrmeAsistenciaNuevoFuncio.FormActivate(Sender: TObject);
begin
  QryClientes.close;
  QryClientes.open;

  QryCentroCosto.close;
  QryCentroCosto.open;

  if nuevo then
  begin
    cbcentrocosto.Enabled := True;
    txt_id.SetFocus;

  end
  else
  begin
    cbcentrocosto.Enabled := False;
  end;
end;

procedure TfrmeAsistenciaNuevoFuncio.FormShow(Sender: TObject);
begin
  cambioestado := False;

end;

function TfrmeAsistenciaNuevoFuncio.Text2BD(S: String): String;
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

end.
