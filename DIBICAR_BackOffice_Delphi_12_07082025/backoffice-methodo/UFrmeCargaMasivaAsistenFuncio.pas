unit UFrmeCargaMasivaAsistenFuncio;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Mask, DBCtrls, Dmbd, shared, uFrmMAsistenciaFunciopas,
  Data.DB, dateutils,
  Data.Win.ADODB, Vcl.ExtCtrls, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TfrmeCargaMasivaAsistenFuncio = class(TForm)
    Salir: TcxButton;
    Grabar: TcxButton;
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
    rgfiltro: TRadioGroup;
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
    procedure rgfiltroClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    validar, nuevo: boolean;

    function nombredia(mydate: TDateTime; nrodia: integer): boolean;

  end;

var
  frmeCargaMasivaAsistenFuncio: TfrmeCargaMasivaAsistenFuncio;

implementation

{$R *.DFM}

uses Main;

procedure TfrmeCargaMasivaAsistenFuncio.GrabarClick(Sender: TObject);
var
  S, s1, signohipo, S2, signonormal: string;
  lun, mar, mie, jue, vie, sab, dom, tdieta: integer;
begin

  case rgfiltro.ItemIndex of
    0:
      begin
        if (ckLun.Checked) then
          lun := 1;
        if (ckMar.Checked) then
          mar := 1;
        if (ckMie.Checked) then
          mie := 1;
        if (ckJue.Checked) then
          jue := 1;
        if (ckVie.Checked) then
          vie := 1;
        if (ckSab.Checked) then
          sab := 1;
        if (ckDom.Checked) then
          dom := 1;

      end;
    1:
      begin

        if (ckLun.Checked) then
          lun := 0;
        if (ckMar.Checked) then
          mar := 0;
        if (ckMie.Checked) then
          mie := 0;
        if (ckJue.Checked) then
          jue := 0;
        if (ckVie.Checked) then
          vie := 0;
        if (ckSab.Checked) then
          sab := 0;
        if (ckDom.Checked) then
          dom := 0;

      end;
  end;

  QryClientes.Close;
  QryClientes.SQL.text :=
    'select * from clientes where DERECHO_RANCHO=1 and id_centrocosto=' +
    inttostr(cbcentrocosto.KeyValue);
  QryClientes.open;
  QryClientes.First;

  while not QryClientes.eof do
  begin

    s1 := 'select ID_RANCHO_DIAS,HIPOCALORICO, NORMAL,ID_CLIENTE from rancho_dias where ID_CLIENTE='
      + QryClientes.FieldByName('id_cliente').AsString;
    ModuloBD.qSS1.Close;
    ModuloBD.qSS1.SQL.text := s1;
    ModuloBD.qSS1.open;

    if ModuloBD.qSS1.FieldByName('HIPOCALORICO').AsInteger = 1 then
      tdieta := 0;

    if ModuloBD.qSS1.FieldByName('NORMAL').AsInteger = 1 then
      tdieta := 1;

    if (ckLun.Checked) then
    begin

      S := ' UPDATE rancho_dias Set lun=' + inttostr(lun) +
        ' WHERE ID_RANCHO_DIAS=' +
        inttostr(ModuloBD.qSS1.FieldByName('ID_RANCHO_DIAS').AsInteger);
      PQueryADO(ModuloBD.qSS, S, 'e',
        'Edicion carga masiva asistencia funcionario');

    end;


    // BY HSB 22/04/2022
    if ckLun.Checked then
    begin
      if rgfiltro.ItemIndex = 0 then
      begin
        case tdieta of
          0:
            begin
              signohipo := '+';
              S2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
                + signohipo + inttostr(1) + ' WHERE NOMBRE_DIA=' +
                quotedstr('LUNES');
              PQueryADO(ModuloBD.qSS, S2, 'e',
                'guardando en control ranchos dias');
            end;

          1:
            begin
              signonormal := '+';
              S2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
                + signonormal + inttostr(1) + ' WHERE NOMBRE_DIA=' +
                quotedstr('LUNES');
              PQueryADO(ModuloBD.qSS, S2, 'e',
                'guardando en control ranchos dias');

            end;

        end;

      end
      else
      begin
        case tdieta of
          0:
            begin
              signohipo := '-';
              S2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
                + signohipo + inttostr(1) + ' WHERE NOMBRE_DIA=' +
                quotedstr('LUNES');
              PQueryADO(ModuloBD.qSS, S2, 'e',
                'guardando en control ranchos dias');

            end;

          1:
            begin
              signonormal := '-';
              S2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
                + signonormal + inttostr(1) + ' WHERE NOMBRE_DIA=' +
                quotedstr('LUNES');
              PQueryADO(ModuloBD.qSS, S2, 'e',
                'guardando en control ranchos dias');

            end;
        end;
      end;

    end;

    if (ckMar.Checked) then
    begin

      S := ' UPDATE rancho_dias Set mar=' + inttostr(mar) +
        ' WHERE ID_RANCHO_DIAS=' +
        inttostr(ModuloBD.qSS1.FieldByName('ID_RANCHO_DIAS').AsInteger);
      PQueryADO(ModuloBD.qSS, S, 'e',
        'Edicion carga masiva asistencia funcionario');
    end;


    // BY HSB 22/04/2022
    if ckMar.Checked then
    begin
      if rgfiltro.ItemIndex = 0 then
      begin
        case tdieta of
          0:
            begin
              signohipo := '+';
              S2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
                + signohipo + inttostr(1) + ' WHERE NOMBRE_DIA=' +
                quotedstr('MARTES');
              PQueryADO(ModuloBD.qSS, S2, 'e',
                'guardando en control ranchos dias');
            end;

          1:
            begin
              signonormal := '+';
              S2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
                + signonormal + inttostr(1) + ' WHERE NOMBRE_DIA=' +
                quotedstr('MARTES');
              PQueryADO(ModuloBD.qSS, S2, 'e',
                'guardando en control ranchos dias');

            end;

        end;

      end
      else
      begin
        case tdieta of
          0:
            begin
              signohipo := '-';
              S2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
                + signohipo + inttostr(1) + ' WHERE NOMBRE_DIA=' +
                quotedstr('MARTES');
              PQueryADO(ModuloBD.qSS, S2, 'e',
                'guardando en control ranchos dias');

            end;

          1:
            begin
              signonormal := '-';
              S2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
                + signonormal + inttostr(1) + ' WHERE NOMBRE_DIA=' +
                quotedstr('MARTES');
              PQueryADO(ModuloBD.qSS, S2, 'e',
                'guardando en control ranchos dias');

            end;
        end;
      end;
    end;

    if (ckMie.Checked) then
    begin

      S := ' UPDATE rancho_dias Set mie=' + inttostr(mie) +
        ' WHERE ID_RANCHO_DIAS=' +
        inttostr(ModuloBD.qSS1.FieldByName('ID_RANCHO_DIAS').AsInteger);
      PQueryADO(ModuloBD.qSS, S, 'e',
        'Edicion carga masiva asistencia funcionario');
    end;

    // BY HSB 22/04/2022
    if ckMie.Checked then
    begin
      if rgfiltro.ItemIndex = 0 then
      begin
        case tdieta of
          0:
            begin
              signohipo := '+';
              S2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
                + signohipo + inttostr(1) + ' WHERE NOMBRE_DIA=' +
                quotedstr('MIERCOLES');
              PQueryADO(ModuloBD.qSS, S2, 'e',
                'guardando en control ranchos dias');
            end;

          1:
            begin
              signonormal := '+';
              S2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
                + signonormal + inttostr(1) + ' WHERE NOMBRE_DIA=' +
                quotedstr('MIERCOLES');
              PQueryADO(ModuloBD.qSS, S2, 'e',
                'guardando en control ranchos dias');

            end;

        end;

      end
      else
      begin
        case tdieta of
          0:
            begin
              signohipo := '-';
              S2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
                + signohipo + inttostr(1) + ' WHERE NOMBRE_DIA=' +
                quotedstr('MIERCOLES');
              PQueryADO(ModuloBD.qSS, S2, 'e',
                'guardando en control ranchos dias');

            end;

          1:
            begin
              signonormal := '-';
              S2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
                + signonormal + inttostr(1) + ' WHERE NOMBRE_DIA=' +
                quotedstr('MIERCOLES');
              PQueryADO(ModuloBD.qSS, S2, 'e',
                'guardando en control ranchos dias');

            end;
        end;
      end;

    end;

    if (ckJue.Checked) then
    begin

      S := ' UPDATE rancho_dias Set jue=' + inttostr(jue) +
        ' WHERE ID_RANCHO_DIAS=' +
        inttostr(ModuloBD.qSS1.FieldByName('ID_RANCHO_DIAS').AsInteger);
      PQueryADO(ModuloBD.qSS, S, 'e',
        'Edicion carga masiva asistencia funcionario');
    end;

    // BY HSB 22/04/2022
    if ckJue.Checked then
    begin
      if rgfiltro.ItemIndex = 0 then
      begin
        case tdieta of
          0:
            begin
              signohipo := '+';
              S2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
                + signohipo + inttostr(1) + ' WHERE NOMBRE_DIA=' +
                quotedstr('JUEVES');
              PQueryADO(ModuloBD.qSS, S2, 'e',
                'guardando en control ranchos dias');
            end;

          1:
            begin
              signonormal := '+';
              S2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
                + signonormal + inttostr(1) + ' WHERE NOMBRE_DIA=' +
                quotedstr('JUEVES');
              PQueryADO(ModuloBD.qSS, S2, 'e',
                'guardando en control ranchos dias');

            end;

        end;

      end
      else
      begin
        case tdieta of
          0:
            begin
              signohipo := '-';
              S2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
                + signohipo + inttostr(1) + ' WHERE NOMBRE_DIA=' +
                quotedstr('JUEVES');
              PQueryADO(ModuloBD.qSS, S2, 'e',
                'guardando en control ranchos dias');

            end;

          1:
            begin
              signonormal := '-';
              S2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
                + signonormal + inttostr(1) + ' WHERE NOMBRE_DIA=' +
                quotedstr('JUEVES');
              PQueryADO(ModuloBD.qSS, S2, 'e',
                'guardando en control ranchos dias');

            end;
        end;
      end;

    end;

    if (ckVie.Checked) then
    begin

      S := ' UPDATE rancho_dias Set vie=' + inttostr(vie) +
        ' WHERE ID_RANCHO_DIAS=' +
        inttostr(ModuloBD.qSS1.FieldByName('ID_RANCHO_DIAS').AsInteger);
      PQueryADO(ModuloBD.qSS, S, 'e',
        'Edicion carga masiva asistencia funcionario');
    end;

    // BY HSB 22/04/2022
    if ckVie.Checked then
    begin
      if rgfiltro.ItemIndex = 0 then
      begin
        case tdieta of
          0:
            begin
              signohipo := '+';
              S2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
                + signohipo + inttostr(1) + ' WHERE NOMBRE_DIA=' +
                quotedstr('VIERNES');
              PQueryADO(ModuloBD.qSS, S2, 'e',
                'guardando en control ranchos dias');
            end;

          1:
            begin
              signonormal := '+';
              S2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
                + signonormal + inttostr(1) + ' WHERE NOMBRE_DIA=' +
                quotedstr('VIERNES');
              PQueryADO(ModuloBD.qSS, S2, 'e',
                'guardando en control ranchos dias');

            end;

        end;

      end
      else
      begin
        case tdieta of
          0:
            begin
              signohipo := '-';
              S2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
                + signohipo + inttostr(1) + ' WHERE NOMBRE_DIA=' +
                quotedstr('VIERNES');
              PQueryADO(ModuloBD.qSS, S2, 'e',
                'guardando en control ranchos dias');

            end;

          1:
            begin
              signonormal := '-';
              S2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
                + signonormal + inttostr(1) + ' WHERE NOMBRE_DIA=' +
                quotedstr('VIERNES');
              PQueryADO(ModuloBD.qSS, S2, 'e',
                'guardando en control ranchos dias');

            end;
        end;
      end;

    end;

    if (ckSab.Checked) then
    begin

      S := ' UPDATE rancho_dias Set sab=' + inttostr(sab) +
        ' WHERE ID_RANCHO_DIAS=' +
        inttostr(ModuloBD.qSS1.FieldByName('ID_RANCHO_DIAS').AsInteger);
      PQueryADO(ModuloBD.qSS, S, 'e',
        'Edicion carga masiva asistencia funcionario');
    end;

    // BY HSB 22/04/2022
    if ckSab.Checked then
    begin
      if rgfiltro.ItemIndex = 0 then
      begin
        case tdieta of
          0:
            begin
              signohipo := '+';
              S2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
                + signohipo + inttostr(1) + ' WHERE NOMBRE_DIA=' +
                quotedstr('SABADO');
              PQueryADO(ModuloBD.qSS, S2, 'e',
                'guardando en control ranchos dias');
            end;

          1:
            begin
              signonormal := '+';
              S2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
                + signonormal + inttostr(1) + ' WHERE NOMBRE_DIA=' +
                quotedstr('SABADO');
              PQueryADO(ModuloBD.qSS, S2, 'e',
                'guardando en control ranchos dias');

            end;

        end;

      end
      else
      begin
        case tdieta of
          0:
            begin
              signohipo := '-';
              S2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
                + signohipo + inttostr(1) + ' WHERE NOMBRE_DIA=' +
                quotedstr('SABADO');
              PQueryADO(ModuloBD.qSS, S2, 'e',
                'guardando en control ranchos dias');

            end;

          1:
            begin
              signonormal := '-';
              S2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
                + signonormal + inttostr(1) + ' WHERE NOMBRE_DIA=' +
                quotedstr('SABADO');
              PQueryADO(ModuloBD.qSS, S2, 'e',
                'guardando en control ranchos dias');

            end;
        end;
      end;
    end;

    if (ckDom.Checked) then
    begin

      S := ' UPDATE rancho_dias Set dom=' + inttostr(dom) +
        ' WHERE ID_RANCHO_DIAS=' +
        inttostr(ModuloBD.qSS1.FieldByName('ID_RANCHO_DIAS').AsInteger);
      PQueryADO(ModuloBD.qSS, S, 'e',
        'Edicion carga masiva asistencia funcionario');
    end;

    // BY HSB 22/04/2022
    if ckDom.Checked then
    begin
      if rgfiltro.ItemIndex = 0 then
      begin
        case tdieta of
          0:
            begin
              signohipo := '+';
              S2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
                + signohipo + inttostr(1) + ' WHERE NOMBRE_DIA=' +
                quotedstr('DOMINGO');
              PQueryADO(ModuloBD.qSS, S2, 'e',
                'guardando en control ranchos dias');
            end;

          1:
            begin
              signonormal := '+';
              S2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
                + signonormal + inttostr(1) + ' WHERE NOMBRE_DIA=' +
                quotedstr('DOMINGO');
              PQueryADO(ModuloBD.qSS, S2, 'e',
                'guardando en control ranchos dias');

            end;

        end;

      end
      else
      begin
        case tdieta of
          0:
            begin
              signohipo := '-';
              S2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=CANT_PROGRAMADO_HIPO'
                + signohipo + inttostr(1) + ' WHERE NOMBRE_DIA=' +
                quotedstr('DOMINGO');
              PQueryADO(ModuloBD.qSS, S2, 'e',
                'guardando en control ranchos dias');

            end;

          1:
            begin
              signonormal := '-';
              S2 := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=CANT_PROGRAMADO_NORMAL'
                + signonormal + inttostr(1) + ' WHERE NOMBRE_DIA=' +
                quotedstr('DOMINGO');
              PQueryADO(ModuloBD.qSS, S2, 'e',
                'guardando en control ranchos dias');

            end;
        end;
      end;
    end;


    // Operador Transaccion
    { PQueryADO(ModuloBD.qSS3, 'select * from operador where login = ''' +
      mainform.login + '''', 'o',
      'Operador que modifica Asistencia Funcionario');
      id_operador := ModuloBD.qSS3.FieldByName('id_operador').AsString;

      PQueryADO(ModuloBD.qSS3, 'insert into operador_transaccion' +
      ' (id_operador,login,id_tipo_registro,N_registro,fecha,observacion,hora,turno,NUMERO_IP)'
      + ' values(' + id_operador + ',' + #39 + mainform.login + #39 + ',' +
      inttostr(33) + ',' // Elimina NOTA CREDITO
      + txt_id.Text + ',' + #39 + FechaBD(date) + #39 + ',' + #39 +
      quotedstr('') + quotedstr('') + #39 + ',' + #39 + TimeToStr(time) + #39 +
      ',' + txt_id.Text + ',' + '''' + IP + ''')', 'e',
      'Modificacion Asistencia Funcionario'); }

    QryClientes.next;
  end;

  S := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_HIPO=0' +
    ' WHERE CANT_PROGRAMADO_HIPO<0';
  PQueryADO(ModuloBD.qSS, S, 'e', 'guardando en control ranchos dias');

  S := ' UPDATE control_ranchos_diarios Set CANT_PROGRAMADO_NORMAL=0' +
    ' WHERE CANT_PROGRAMADO_NORMAL<0 ';
  PQueryADO(ModuloBD.qSS, S, 'e', 'guardando en control ranchos dias');

  FrmMAsistenciaFuncio.qSS_Q1.Close;
  FrmMAsistenciaFuncio.qSS_Q1.open;
  Close;
end;

function TfrmeCargaMasivaAsistenFuncio.nombredia(mydate: TDateTime;
  nrodia: integer): boolean;
var
  LongDayNames: array [1 .. 7] of string;
  myday: string;
  i: integer;
begin
  Result := false;
  LongDayNames[1] := 'Sunday';
  LongDayNames[2] := 'Monday';
  LongDayNames[3] := 'Tuesday';
  LongDayNames[4] := 'Wednesday';
  LongDayNames[5] := 'Thursday';
  LongDayNames[6] := 'Friday';
  LongDayNames[7] := 'Saturday';

  myday := LongDayNames[DayOfWeek(mydate)];
  if LongDayNames[nrodia] = myday then
    Result := True
  else
    Result := false;

end;

procedure TfrmeCargaMasivaAsistenFuncio.rgfiltroClick(Sender: TObject);
begin
  case rgfiltro.ItemIndex of
    0:
      validar := false;
    1:
      validar := True;
  end;
end;

procedure TfrmeCargaMasivaAsistenFuncio.SalirClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmeCargaMasivaAsistenFuncio.ckDomClick(Sender: TObject);
begin
  if validar then
    if nombredia(now, 1) then
    begin
      ShowMessage('No puede Desactivar el dia actual');
      validar := false;
      ckDom.Checked := false;
      validar := True;
    end;

end;

procedure TfrmeCargaMasivaAsistenFuncio.ckJueClick(Sender: TObject);
begin
  if validar then
    if nombredia(now, 5) then
    begin

      ShowMessage('No puede Desactivar el dia actual');
      validar := false;
      ckJue.Checked := false;
      validar := True;
    end;

end;

procedure TfrmeCargaMasivaAsistenFuncio.ckLunClick(Sender: TObject);
begin
  if validar then
    if nombredia(now, 2) then
    begin
      ShowMessage('No puede Desactivar el dia actual');
      validar := false;
      ckLun.Checked := false;
      validar := True;
    end;

end;

procedure TfrmeCargaMasivaAsistenFuncio.ckMarClick(Sender: TObject);
begin
  if validar then
    if nombredia(now, 3) then
    begin
      ShowMessage('No puede Desactivar el dia actual');
      validar := false;
      ckMar.Checked := false;
      validar := True;
    end;

end;

procedure TfrmeCargaMasivaAsistenFuncio.ckMieClick(Sender: TObject);
begin
  if validar then
    if nombredia(now, 4) then
    begin
      ShowMessage('No puede Desactivar el dia actual');
      validar := false;
      ckMie.Checked := false;
      validar := True;
    end;

end;

procedure TfrmeCargaMasivaAsistenFuncio.ckSabClick(Sender: TObject);
begin
  if validar then
    if nombredia(now, 7) then
    begin
      ShowMessage('No puede Desactivar el dia actual');
      validar := false;
      ckSab.Checked := false;
      validar := True;
    end;

end;

procedure TfrmeCargaMasivaAsistenFuncio.ckVieClick(Sender: TObject);
begin
  if validar then
    if nombredia(now, 6) then
    begin
      ShowMessage('No puede Desactivar el dia actual');
      validar := false;
      ckVie.Checked := false;
      validar := True;
    end;
end;

procedure TfrmeCargaMasivaAsistenFuncio.FormActivate(Sender: TObject);
begin

  QryCentroCosto.Close;
  QryCentroCosto.SQL.text :=
    'select * from centro_costo where activo=1 order by nombre';
  QryCentroCosto.open;
  validar := True;

end;

function TfrmeCargaMasivaAsistenFuncio.Text2BD(S: String): String;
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

end.
