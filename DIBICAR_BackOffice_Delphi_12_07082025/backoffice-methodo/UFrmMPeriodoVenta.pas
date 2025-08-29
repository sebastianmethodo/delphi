unit UFrmMPeriodoVenta;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db, Buttons, ExtCtrls, DBTables, DmBD, shared,
  Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmMPeriodoVenta = class(TForm)
    Panel1: TPanel;
    Nuevo: TcxButton;
    Editar: TcxButton;
    Borrar: TcxButton;
    DataSource1: TDataSource;
    BtnSalir: TcxButton;
    DBGrid1: TDBGrid;
    GroupBox2: TGroupBox;
    EPatron: TEdit;
    GroupBox1: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    qSS_Q1: TADOQuery;
    qSS_Q1ID_PV: TAutoIncField;
    qSS_Q1NOMBRE: TWideStringField;
    qSS_Q1Horainicio: TStringField;
    qSS_Q1Horafin: TStringField;
    qSS_Q1lun: TIntegerField;
    qSS_Q1mar: TIntegerField;
    qSS_Q1mie: TIntegerField;
    qSS_Q1jue: TIntegerField;
    qSS_Q1vie: TIntegerField;
    qSS_Q1sab: TIntegerField;
    qSS_Q1dom: TIntegerField;
    procedure NuevoClick(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMPeriodoVenta: TFrmMPeriodoVenta;

implementation

uses ufrmePeriodoVenta;

{$R *.DFM}

procedure TFrmMPeriodoVenta.NuevoClick(Sender: TObject);
var
  s: String;
begin

   // BY HSB
   s := 'select codigo,valor,activo from parametro where codigo=244';

   ModuloBD.qSS_Query1.Close;
   ModuloBD.qSS_Query1.SQL.Clear;
   ModuloBD.qSS_Query1.SQL.add(s);
   ModuloBD.qSS_Query1.Open;

   if ModuloBD.qSS_Query1.FieldByName('valor').AsInteger = 1 then begin

      s := 'select conex_cloud from conf_sistema';

      ModuloBD.qSS_Query3.Close;
      ModuloBD.qSS_Query3.SQL.Clear;
      ModuloBD.qSS_Query3.SQL.add(s);
      ModuloBD.qSS_Query3.Open;

      if ModuloBD.qSS_Query3.FieldByName('conex_cloud').AsInteger = 1 then begin

        Application.Title := 'Aviso';
        ShowMessage('La Gestión de PERIODO DE VENTA debe ser por el Cloud.');
        Exit;

      end;

   end;

   Application.CreateForm(tfrmePeriodoVenta, frmePeriodoVenta);

   frmePeriodoVenta.Nuevo           := true;
   frmePeriodoVenta.ckLun.Checked   := False;
   frmePeriodoVenta.ckMar.Checked   := False;
   frmePeriodoVenta.ckMie.Checked   := False;
   frmePeriodoVenta.ckJue.Checked   := False;
   frmePeriodoVenta.ckVie.Checked   := False;
   frmePeriodoVenta.ckSab.Checked   := False;
   frmePeriodoVenta.ckDom.Checked   := False;
   frmePeriodoVenta.txt_id.text     := '';
   frmePeriodoVenta.txt_nombre.text := '';
   frmePeriodoVenta.hinicio.time    := StrToTime('0:00:00');
   frmePeriodoVenta.hfin.time       := StrToTime('0:00:00');

   frmePeriodoVenta.ShowModal;

   frmePeriodoVenta.Destroy;

end;

procedure TFrmMPeriodoVenta.EditarClick(Sender: TObject);
var
  s: String;
begin

   // BY HSB
   s := 'select codigo,valor,activo from parametro where codigo=244';

   ModuloBD.qSS_Query1.Close;
   ModuloBD.qSS_Query1.SQL.Clear;
   ModuloBD.qSS_Query1.SQL.add(s);
   ModuloBD.qSS_Query1.Open;

   if ModuloBD.qSS_Query1.FieldByName('valor').AsInteger = 1 then begin

      s := 'select conex_cloud from conf_sistema';

      ModuloBD.qSS_Query3.Close;
      ModuloBD.qSS_Query3.SQL.Clear;
      ModuloBD.qSS_Query3.SQL.add(s);
      ModuloBD.qSS_Query3.Open;

      if ModuloBD.qSS_Query3.FieldByName('conex_cloud').AsInteger = 1 then begin

         Application.Title := 'Aviso';
         ShowMessage('La Gestión de PERIODO DE VENTA debe ser por el Cloud.');
         Exit;

      end;

   end;

   Application.CreateForm(tfrmePeriodoVenta, frmePeriodoVenta);

   if   (qSS_Q1.FieldByName('lun').Value = 1)
   then frmePeriodoVenta.ckLun.Checked := true;

   if   (qSS_Q1.FieldByName('mar').Value = 1)
   then frmePeriodoVenta.ckMar.Checked := true;

   if   (qSS_Q1.FieldByName('mie').Value = 1)
   then frmePeriodoVenta.ckMie.Checked := true;

   if   (qSS_Q1.FieldByName('jue').Value = 1)
   then frmePeriodoVenta.ckJue.Checked := true;

   if   (qSS_Q1.FieldByName('vie').Value = 1)
   then frmePeriodoVenta.ckVie.Checked := true;

   if   (qSS_Q1.FieldByName('sab').Value = 1)
   then frmePeriodoVenta.ckSab.Checked := true;

   if   (qSS_Q1.FieldByName('dom').Value = 1)
   then frmePeriodoVenta.ckDom.Checked := true;

   frmePeriodoVenta.Nuevo           := False;
   frmePeriodoVenta.txt_id.text     := qSS_Q1ID_PV.AsString;
   frmePeriodoVenta.txt_nombre.text := qSS_Q1NOMBRE.AsString;
   frmePeriodoVenta.hinicio.time    := qSS_Q1Horainicio.Asdatetime;
   frmePeriodoVenta.hfin.time       := qSS_Q1Horafin.Asdatetime;

   frmePeriodoVenta.ShowModal;

   frmePeriodoVenta.Destroy;

end;

procedure TFrmMPeriodoVenta.FormShow(Sender: TObject);
begin

   qSS_Q1.SQL.Clear;
   qSS_Q1.SQL.add('SELECT ID_PV, NOMBRE, convert(varchar,Horainicio,8) as [Horainicio], ' +
                  'convert(varchar,Horafin,8) as [Horafin],lun,mar,mie,jue,vie,sab,dom FROM periodo_venta');
   qSS_Q1.Open;

end;

procedure TFrmMPeriodoVenta.BorrarClick(Sender: TObject);
var
  s: string;
begin

   if MessageDlg('Va a eliminar este Periodo de Venta. ¿Desea continuar?',
   mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

      s := 'SELECT count(*) as cuantos FROM producto WHERE id_pv=' + qSS_Q1ID_PV.AsString;
      PqueryADO(ModuloBD.qSS, s, 'o', 'guardando periodo venta');

      if ModuloBD.qSS.FieldByName('cuantos').AsInteger = 0 then begin

         s := 'DELETE FROM periodo_venta WHERE id_pv=' + qSS_Q1ID_PV.AsString;
         PqueryADO(ModuloBD.qSS, s, 'e', 'guardando periodo venta');

         qSS_Q1.Close;
         qSS_Q1.Open;

      end
      else begin

         ShowMessage('No se puede eliminar el período pues ' + chr(13) +
                     'está siendo utilizado por un producto.');

      end;

   end;

end;

procedure TFrmMPeriodoVenta.DBGrid1DblClick(Sender: TObject);
var
  s: string;
begin

   s := 'select count(id_pv) as cuantos from periodo_venta';
   PqueryADO(ModuloBD.qSS, s, 'o', '');

   if   ModuloBD.qSS.FieldByName('cuantos').AsInteger > 0
   then EditarClick(Sender);

end;

end.
