unit UFrmNuevoTipoCarta;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, cxGraphics, dxUIAClasses,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxTextEdit, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, Vcl.Menus, cxButtons, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TFrmNuevoTipoCarta = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Lbl_CodigoSoftland: TLabel;
    txt_IdTipoCarta: TcxTextEdit;
    txt_nombre: TcxTextEdit;
    txt_codigo: TcxTextEdit;
    GroupBox2: TGroupBox;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    GroupBox1: TGroupBox;
    cbx_familia: TcxLookupComboBox;
    bt_agrega: TcxButton;
    bt_elimina: TcxButton;
    bt_cancelar: TcxButton;
    bt_grabar: TcxButton;
    qFamilia: TADOQuery;
    DataSource1: TDataSource;
    memFamilia: TFDMemTable;
    memEliminados: TFDMemTable;
    memFamiliaid_tipocarta: TStringField;
    memFamiliaid_familia: TStringField;
    memFamilianombre: TStringField;
    ds_familia: TDataSource;
    cxGrid1DBTableView1id_tipocarta: TcxGridDBColumn;
    cxGrid1DBTableView1id_familia: TcxGridDBColumn;
    cxGrid1DBTableView1nombre: TcxGridDBColumn;
    memEliminadosid_familia: TStringField;
    memEliminadosnombre_familia: TStringField;
    procedure bt_cancelarClick(Sender: TObject);
    procedure bt_agregaClick(Sender: TObject);
    procedure bt_grabarClick(Sender: TObject);
    procedure bt_eliminaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }

    Edita : boolean;

    ID_COMISION : string;

  end;

var
  FrmNuevoTipoCarta: TFrmNuevoTipoCarta;

implementation

uses UFrmMTipoCarta, DmBD, UFrmAyuda, shared;

{$R *.dfm}

procedure TFrmNuevoTipoCarta.bt_agregaClick(Sender: TObject);
var

   s, id_familia : string;

begin

   s := 'select id_familia from detalle_tipo_carta where id_tipo_carta = ' + txt_IdTipoCarta.Text
      + ' and id_familia = ' + IntToSTr(cbx_familia.Editvalue);

   PQueryADO(ModuloBD.qSS, s, 'o', '');

   if ModuloBD.qSS.RecordCount = 0 then begin

      id_familia := IntToSTr(cbx_familia.Editvalue);

      if memFamilia.Locate('id_familia', id_familia ) then  begin

        ShowMessage('Esta familia ' + cbx_familia.Text + ', ya se encuentra en la grilla para agragar a la tipo carta.');

      end
      else begin

         memFamilia.Append;

         memFamiliaid_tipocarta.ASString := txt_IdTipoCarta.Text;
         memFamiliaid_familia.AsString   := id_familia;
         memFamilianombre.AsString       := cbx_familia.Text;

         PQueryADO(ModuloBD.qSS, s, 'o', '');

         memFamilia.Post;

      end;

   end
   else begin

      ShowMessage('Esta familia ' + cbx_familia.Text + ', ya se encuentra en la tipo carta.');

      Exit;

   end;


end;

procedure TFrmNuevoTipoCarta.bt_cancelarClick(Sender: TObject);
begin

   Close;

end;

procedure TFrmNuevoTipoCarta.bt_eliminaClick(Sender: TObject);
var

   s : string;

begin

   if cxGrid1DBTableView1.DataController.RecordCount > 0 then begin

      VALOR_RESPUESTA := MessageDlg('VA A ELIMINAR LA FAMILIA: ' + memFamilianombre.AsString + ' DEL TIPO DE CARTA' + #13#13 + ' ¿ESTA SEGURO?',
                         mtConfirmation, [mbYes, mbNo], 0);


      if (VALOR_RESPUESTA <> 1) and (VALOR_RESPUESTA <> 6) then begin

         Exit;

      end;

      memEliminados.Append;

      memEliminadosid_familia.AsString := memFamiliaid_familia.AsString;

      memEliminadosnombre_familia.AsString := memFamilianombre.AsString;

      memEliminados.Post;

      memFamilia.Delete;

   end;

end;

procedure TFrmNuevoTipoCarta.bt_grabarClick(Sender: TObject);
var

   s : string;

begin

   if trim(txt_nombre.Text) = '' then begin

      ShowMessage('Debe ingresar el nombre del tipo carta.');

      Exit;

   end;

   if not(Edita) then begin

      s := 'SET IDENTITY_INSERT tipo_carta ON;'
         + 'insert into tipo_carta (id_tipo_carta, nombre, codigo, subida_cloud, id_comision, centralizado) values ('
         + txt_IdTipoCarta.Text + ','
         + '''' + txt_Nombre.Text + ''','
         + '''' + txt_Codigo.Text + ''','
         + '0,'
         + '''' + ID_COMISION + ''','
         + '0);'
         + 'SET IDENTITY_INSERT tipo_carta OFF';

      PQueryADO(ModuloBD.qSS1, s, 'e', '');

   end
   else begin

      s := 'update tipo_carta set nombre = ''' + txt_Nombre.Text + ''','
         + 'codigo = ''' + txt_Codigo.Text + ''','
         + 'subida_cloud = 0, '
         + 'id_comision = ''' + ID_COMISION + ''','
         + 'centralizado = 0 '
         + 'where id_tipo_carta = ' + txt_IdTipoCarta.Text;

      PQueryADO(ModuloBD.qSS1, s, 'e', '');

   end;

   // actualizamos el detalle tipo carta
   memFamilia.First;

   memFamilia.BeginBatch();

   memFamilia.DisableControls;

   while not(memFamilia.Eof) do begin

      s := 'select id_familia from detalle_tipo_carta where id_tipo_carta = ' + txt_IdTipoCarta.Text
         + ' and id_familia = ' + memFamiliaid_familia.AsString;

      PQueryADO(ModuloBD.qSS, s, 'o', '');

      if ModuloBD.qSS.RecordCount = 0 then begin

         s := 'insert into detalle_tipo_carta (id_tipo_carta, id_familia, subida_cloud, id_comision, centralizado) values ('
            + memFamiliaid_tipocarta.AsString + ','
            + memFamiliaid_familia.AsString + ','
            + '0,'
            + '''' + ID_COMISION + ''','
            + '0)';

         PQueryADO(ModuloBD.qSS1, s, 'e', '');

      end;

      memFamilia.Next;

   end;

   memFamilia.EndBatch;

   memFamilia.EnableControls;

   // eliminamos de la detalle tipo carta
   memEliminados.First;

   memEliminados.BeginBatch();

   memEliminados.DisableControls;

   while not(memEliminados.Eof) do begin

      s := 'delete from detalle_tipo_carta where id_familia = ' + memEliminadosid_familia.AsString
         + ' and id_tipo_carta = ' +  txt_IdTipoCarta.Text;

      PQueryADO(ModuloBD.qSS1, s, 'e', '');

      memEliminados.Next;

   end;

   memEliminados.EndBatch;

   memEliminados.EnableControls;

   FrmMTipoCarta.qSS_TipoCarta.Close;

   FrmMTipoCarta.qSS_TipoCarta.Open;

   FrmMTipoCarta.DBGrid1.Refresh;

   Close;

end;

procedure TFrmNuevoTipoCarta.FormShow(Sender: TObject);
var

   s : string;

begin

   memFamilia.close;
   memFamilia.open;
   memFamilia.EmptyDataSet;

   memEliminados.close;
   memEliminados.open;
   memEliminados.EmptyDataSet;

   qFamilia.Active := True;

   s := 'select id_comision from conf_sistema';

   PQueryADO(ModuloBD.qSS, s, 'o', '');

   ID_COMISION := ModuloBD.qSS.FieldByName('id_comision').AsString;

   if Edita then begin

      s := 'select d.id_tipo_carta, d.id_familia, f.DESCRIPCION '
         + 'from detalle_tipo_carta d inner join familia f on d.ID_FAMILIA=f.id_familia '
         + 'where d.ID_TIPO_CARTA = ' + txt_IdTipoCarta.Text;

      PQueryADO(ModuloBD.qSS, s, 'o', '');

      while not(ModuloBD.qSS.Eof) do begin

         memFamilia.Append;

         memFamiliaid_tipocarta.ASString := ModuloBD.qSS.FieldByName('id_tipo_carta').AsString;
         memFamiliaid_familia.AsString   := ModuloBD.qSS.FieldByName('id_familia').AsString;
         memFamilianombre.AsString       := ModuloBD.qSS.FieldByName('descripcion').AsString;

         memFamilia.Post;

         ModuloBD.qSS.Next;

      end;

   end;

end;

end.
