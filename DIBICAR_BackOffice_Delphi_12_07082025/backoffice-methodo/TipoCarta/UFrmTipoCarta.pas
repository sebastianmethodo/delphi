unit UFrmTipoCarta;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, Db,  DBGrids, Grids, Menus, shared,
  Data.Win.ADODB, Vcl.ExtCtrls, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, cxButtons;

type
  TFrmTipoCarta = class(TForm)
    Grabar: TcxButton;
    GroupBox2: TGroupBox;
    DataSource1: TDataSource;
    Label1: TLabel;
    Label2: TLabel;
    PopupMenu1: TPopupMenu;
    GroupBox1: TGroupBox;
    Button1: TcxButton;
    Button2: TcxButton;
    btnCancelar: TcxButton;
    Eliminar1: TMenuItem;
    Lbl_CodigoSoftland: TLabel;
    DBGrid1: TDBGrid;
    qSS_TipoCarta: TADOQuery;
    qSS_TipoCartaID_TIPO_CARTA: TAutoIncField;
    qSS_TipoCartaNOMBRE: TStringField;
    qSS_TipoCartaCODIGO: TStringField;
    qSS_TipoCartaSUBIDA_CLOUD: TIntegerField;
    qSS_TipoCartaDetalle: TADOQuery;
    qSS_TipoCartaDetalleID_DETALLE_TIPO_CARTA: TAutoIncField;
    qSS_TipoCartaDetalleID_TIPO_CARTA: TIntegerField;
    qSS_TipoCartaDetalleID_FAMILIA: TIntegerField;
    qSS_TipoCartaDetalleSUBIDA_CLOUD: TIntegerField;
    Qss_Familia: TADOQuery;
    Qss_FamiliaID_FAMILIA: TIntegerField;
    Qss_FamiliaNOMBRE: TWideStringField;
    Qss_FamiliaDESCRIPCION: TWideStringField;
    Qss_FamiliaCLASE: TIntegerField;
    Qss_FamiliaFAMBASE: TIntegerField;
    Qss_FamiliaFAMREQ: TIntegerField;
    Qss_FamiliaID_GRUPOMAYOR: TIntegerField;
    Qss_FamiliaID_GRUPOREPORTE: TIntegerField;
    Qss_FamiliaMAX_DESCUENTO: TLargeintField;
    Qss_FamiliaEXENTA: TIntegerField;
    Qss_FamiliaHAPPYHOUR: TIntegerField;
    Qss_FamiliaMAXREQ: TIntegerField;
    Qss_FamiliaAGRUPA_PRODUCTOS: TIntegerField;
    Qss_FamiliaCENTRO_COSTO: TWideStringField;
    Qss_FamiliaEXTRA: TIntegerField;
    Qss_FamiliaFAMILIA_PRINCIPAL_VC: TIntegerField;
    Qss_FamiliaID_COCINERO: TIntegerField;
    Qss_FamiliaACCESORIOS_DELY: TIntegerField;
    Qss_FamiliaDESPACHO_DELY: TIntegerField;
    Qss_FamiliaIMPRIME_HORA_PRECUENTA: TIntegerField;
    Qss_FamiliaPROPINA_COMPANIA: TIntegerField;
    Qss_FamiliaFAMILIA_COVER: TIntegerField;
    Qss_Familiatablet: TIntegerField;
    Qss_Familiaprioridad: TIntegerField;
    Qss_FamiliaSUBIDA_CLOUD: TIntegerField;
    Qss_FamiliaACTIVO: TIntegerField;
    Qss_FamiliaELIMINADO: TIntegerField;
    qSS_TipoCartaDetalleDescFamilia: TStringField;
    dsrfami: TDataSource;
    edid: TDBEdit;
    dsrtipocarta: TDataSource;
    edbnombre: TDBEdit;
    codigo: TDBEdit;
    cbxfamilia: TComboBox;
    procedure CancelarClick(Sender: TObject);
    procedure GrabarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure Eliminar1Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    modo: string;
    idcab: integer;
    function FillFamilia(ItemsList: TStrings): Int32;
  end;

var
  FrmTipoCarta: TFrmTipoCarta;
  pfil, pcol, ffil, fcol: integer;
  f, c: integer;
  numero: integer;
  numerofilas, numerocolumnas, rowheight, colwidth: integer;

implementation

uses UfrmMBodega, DmBD, UFrmAyuda;
{$R *.DFM}

procedure TFrmTipoCarta.Button1Click(Sender: TObject);
var
  s: string;
  idfamilia: integer;
begin

   if qSS_TipoCarta.State = Dsinsert then begin

     qSS_TipoCarta.post;

     s := 'SELECT SCOPE_IDENTITY() AS ultimo';

     PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Tipo Carta Detalle');

     idcab := ModuloBD.qSS.fieldbyname('ultimo').asinteger;

   end;

   s := 'SELECT id_familia from familia where descripcion=' +  quotedstr(cbxfamilia.Text);

   PQueryADO(ModuloBD.qSS, s, 'o', '');

   idfamilia := ModuloBD.qSS.fieldbyname('id_familia').asinteger;

   // BY HSB para que no se repita la familia
   s := 'select * From detalle_tipo_carta where ID_TIPO_CARTA=' + inttostr(idcab) + ' and ID_FAMILIA='+ inttostr(idfamilia);

   PQueryADO(ModuloBD.qSS, s, 'o', '');

   if ModuloBD.qSS.RecordCount>0 then begin

      ShowMessage('La familia ya existe!. Intente con otra por favor.');
      exit;

   end;

   s := 'insert into detalle_tipo_carta (ID_TIPO_CARTA,ID_FAMILIA) values (' + inttostr(idcab) + ',' + inttostr(idfamilia) + ')';

   PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt');

   qSS_TipoCartaDetalle.Close;
   qSS_TipoCartaDetalle.sql.Text := 'select * From detalle_tipo_carta where ID_TIPO_CARTA=' + inttostr(idcab);
   qSS_TipoCartaDetalle.open;

end;

procedure TFrmTipoCarta.Button2Click(Sender: TObject);
begin
  if MessageDlg('VA A ELIMINAR UN REGISTRO' + #13#13 + ' ¿ESTA SEGURO?',
    mtConfirmation, [mbYes, mbNo], 0) = mrNo then
    exit;

  // Borro detalle
  { PQueryADO(ModuloBD.qSS_Q1,
    'delete from detalle_tipo_carta where ID_DETALLE_TIPO_CARTA= ' +
    qSS_TipoCartaDetalleID_DETALLE_TIPO_CARTA, 'e', 'Borrando Tipo Carta Detalle');
  }
  qSS_TipoCartaDetalle.Delete;

end;

procedure TFrmTipoCarta.CancelarClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmTipoCarta.GrabarClick(Sender: TObject);
begin

   if edbnombre.Text = '' then begin

      ShowMessage('Debe ingresar un nombre de carta');

      edbnombre.SetFocus;

      Exit;

   end;

   if   (qSS_TipoCarta.State = Dsinsert) or (qSS_TipoCarta.State = dsEdit)
   then qSS_TipoCarta.post;

   Close;

end;

function TFrmTipoCarta.FillFamilia(ItemsList: TStrings): Int32;
begin

   Result := 0;

   ItemsList.BeginUpdate;

   // crear sql para llenar combobox
   while not Qss_Familia.eof do begin

      ItemsList.Add(Trim(Qss_Familia.fieldbyname('DESCRIPCION').AsString));

      Qss_Familia.Next;

   end;

   Result := Qss_Familia.RecordCount;

   ItemsList.EndUpdate;

end;

procedure TFrmTipoCarta.FormActivate(Sender: TObject);
begin

   Qss_Familia.Close;
   Qss_Familia.open;

   FillFamilia(cbxfamilia.Items);

   if modo = 'I' then begin

     qSS_TipoCarta.Close;
     qSS_TipoCarta.open;
     qSS_TipoCartaDetalle.Close;
     qSS_TipoCartaDetalle.sql.Text := 'select * From detalle_tipo_carta where 1=2';
     qSS_TipoCartaDetalle.open;
     qSS_TipoCarta.Insert;
     edbnombre.SetFocus;

   end
   else begin

     qSS_TipoCarta.Edit;
     qSS_TipoCartaDetalle.sql.Text := 'select * From detalle_tipo_carta where ID_TIPO_CARTA='+inttostr(idcab);
     qSS_TipoCartaDetalle.open;

   end;

end;

procedure TFrmTipoCarta.btnCancelarClick(Sender: TObject);
begin

   qSS_TipoCarta.Cancel;

   Close;

end;

procedure TFrmTipoCarta.Eliminar1Click(Sender: TObject);
begin

   Button2.Click;

end;

end.
