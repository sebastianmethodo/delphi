unit UFrmMTransferencias;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db,  StdCtrls, ExtCtrls, Grids, DBGrids, Buttons,Sndkey32, Menus,shared,
  Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, cxButtons;

type
  TFrmMTransferencias = class(TForm)
    Marca: TEdit;
    Panel1: TPanel;
    Editar: TcxButton;
    Nuevo: TcxButton;
    BtnSalir: TcxButton;
    Borrar: TcxButton;
    DBtransferencia: TDBGrid;
    RadioGroup1: TRadioGroup;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    Dtrans: TDataSource;
    MainMenu1: TMainMenu;
    Menu1: TMenuItem;
    Nuevo1: TMenuItem;
    Editar1: TMenuItem;
    Borrar1: TMenuItem;
    Ayuda1: TMenuItem;
    N1: TMenuItem;
    Salir1: TMenuItem;
    qSS_Qtrans: TADOQuery;
    qSS_Qtransid_transferencia: TAutoIncField;
    qSS_Qtransid_mov: TIntegerField;
    qSS_Qtransfecha: TDateField;
    qSS_Qtransdescripcion: TWideStringField;
    qSS_Qtransnombre: TWideStringField;
    qSS_Qtransnombre_1: TWideStringField;
    qSS_Qtransid_merma: TIntegerField;
    procedure NuevoClick(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure DBtransferenciaKeyPress(Sender: TObject; var Key: Char);
    procedure Ayuda1Click(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
  public
        modo:string;
        Contador:Integer;
    { Public declarations }
  end;

var
  FrmMTransferencias: TFrmMTransferencias;
  CierraVentana:boolean;

implementation

uses UFrmTransferencias, UFrmDevolucionMerma, DmBD, UFrmAcepta, DecGral;

{$R *.DFM}


procedure TFrmMTransferencias.NuevoClick(Sender: TObject);
var

 Mayor1,Mayor2:Integer;

begin

   HABILITADO_FOLIADOR:=False;

   if USA_FOLIADOR_AUTOMATICO then begin

      FrmAcepta.Txt_TipoDocto.text:='52';
      FrmAcepta.Validar.click;

      if   HABILITADO_FOLIADOR=False
      then Exit;

   end;

   Application.CreateForm(TFrmTransferencias, FrmTransferencias);

   modo:='Nuevo';

   FrmTransferencias.ShowModal;

   qSS_Qtrans.close;
   qSS_Qtrans.open;

   FrmTransferencias.Destroy;

end;

procedure TFrmMTransferencias.BtnSalirClick(Sender: TObject);
var
    s:string;
begin

 s:=habilita_campos;
     PQueryADO(ModuloBD.qSS_QCierraFn,s,'e','');
     CierraVentana:=True;
     qSS_Qtrans.active:=false;
     close;
end;

procedure TFrmMTransferencias.FormActivate(Sender: TObject);
begin
    CierraVentana:=False;
    FormatSettings.ShortdateFormat:=VSDFRPT;
    qSS_QTrans.active:=false;
    qSS_QTrans.active:=true;
end;

procedure TFrmMTransferencias.DBtransferenciaKeyPress(Sender: TObject;
  var Key: Char);
begin
         if key=chr(13) then FrmMTransferencias.EditarClick(Sender);
end;


procedure TFrmMTransferencias.Ayuda1Click(Sender: TObject);
begin
Application.HelpJump('ejemplo');
end;

procedure TFrmMTransferencias.RadioButton1Click(Sender: TObject);
begin

  qSS_QTrans.Close;
  qSS_Qtrans.sql.clear;
  qSS_QTrans.sql.add('select t.id_transferencia,t.id_mov,t.fecha,t.descripcion,b.nombre,bb.nombre, t.id_merma '
                 +'from transferencia t, bodega b , bodega bb '
                 +'where  t.id_borigen=b.id_bodega '
                 +'and t.id_bdestino=bb.id_bodega '
                 +'order by id_transferencia desc');
  qSS_QTrans.open;



end;

procedure TFrmMTransferencias.RadioButton2Click(Sender: TObject);
begin

  qSS_QTrans.Close;
  qSS_Qtrans.sql.clear;
  qSS_QTrans.sql.add('select t.id_transferencia,t.id_mov,t.fecha,t.descripcion,b.nombre,bb.nombre, t.id_merma '
                 +'from transferencia t, bodega b , bodega bb '
                 +'where  t.id_borigen=b.id_bodega '
                 +'and t.id_bdestino=bb.id_bodega '
                 +' order by t.fecha desc');
  qSS_QTrans.open;


end;

procedure TFrmMTransferencias.EditarClick(Sender: TObject);
var

   s:string;
   fila:TStringList;
   i:integer;

begin

   if not TienePrivilegio(Operador, 274) then begin

      Showmessage('No tiene privilegios para realizar esta operacion.!');
      exit;

   end;

   Contador := 0;
   FrmMTransferencias.modo := 'Editar';

   if qSS_Qtrans.RecordCount > 0 then begin

      if qSS_QtransId_merma.AsInteger > 0 then begin

         Application.CreateForm(TFrmAjusteMerma, FrmAjusteMerma);

         s := 'select T.id_transferencia,T.id_mov,T.fecha,T.descripcion, T.id_borigen, '
             +'T.id_bdestino,DT.id_articulo, DT.cantidad, DM.costounit,DM.id_centroingreso, '
             +'A.nombre, B.nombre as NomBodega '
             +'from transferencia T, detalle_transferencia DT, detmovart DM,articulo A, bodega B '
             +'where T.id_transferencia='+qSS_QtransId_Transferencia.AsString+' and T.id_transferencia = DT.id_transferencia '
             +'and DT.id_articulo=A.id_articulo and DT.id_articulo=DM.id_articulo '
             +'and T.id_mov=DM.id_mov and T.id_borigen=B.id_bodega';

         ModuloBD.qSS_Q1.Close;
         ModuloBD.qSS_Q1.SQL.Clear;
         ModuloBD.qSS_Q1.SQL.Add(s);
         ModuloBD.qSS_Q1.Open;

         i := 1;

         FrmAjusteMerma.Fecha.Text               := ModuloBD.qSS_Q1.Fieldbyname('fecha').asstring;
         FrmAjusteMerma.BodegaOrigen.Text        := ModuloBD.qSS_Q1.Fieldbyname('NomBodega').asstring;
         FrmAjusteMerma.Txt_IdMov.Text           := ModuloBD.qSS_Q1.Fieldbyname('id_mov').asstring;
         FrmAjusteMerma.Txt_IdTransferencia.Text := ModuloBD.qSS_Q1.Fieldbyname('id_transferencia').asstring;
         FrmAjusteMerma.IdBodega.Text            := ModuloBD.qSS_Q1.Fieldbyname('id_borigen').asstring;
         FrmAjusteMerma.IdCentroIngreso.Text     := ModuloBD.qSS_Q1.Fieldbyname('id_centroingreso').asstring;
         FrmAjusteMerma.IdBodegaOrigen.Text      := ModuloBD.qSS_Q1.Fieldbyname('id_bdestino').asstring;

         while not ModuloBD.qSS_Q1.Eof do begin

            fila := TStringList.Create;

            with fila do begin

               Add(ModuloBD.qSS_Q1.Fieldbyname('id_articulo').asstring);
               Add(ModuloBD.qSS_Q1.Fieldbyname('nombre').asstring);
               Add(Format('%12.3f',[ModuloBD.qSS_Q1.Fieldbyname('cantidad').asFloat]));
               Add(Format('%12.3f',[ModuloBD.qSS_Q1.Fieldbyname('costounit').asFloat]));

            end;

            FrmAjusteMerma.Grid.Rows[i]  := fila;
            FrmAjusteMerma.Grid.RowCount := FrmAjusteMerma.Grid.RowCount+1;

            fila.free;

            i:=i+1;

            ModuloBD.qSS_Q1.Next;

         end;

         FrmAjusteMerma.ShowModal;
         FrmAjusteMerma.Destroy;

      end
      else begin

         Application.CreateForm(TFrmTransferencias, FrmTransferencias);

         FrmTransferencias.Imprimir.Visible := True;

         FrmTransferencias.sgrid.Visible := False;

         FrmTransferencias.sgriddest.Visible := False;

         FrmTransferencias.CHAceptada.Visible := False;

         FrmTransferencias.cbguia.Visible := False;

         FrmTransferencias.exp_excel.Visible := False;

         FrmTransferencias.GB_mermas.Visible := False;

         FrmTransferencias.BitBtn1.Visible := False;

         FrmTransferencias.Elimina.Visible := False;

         FrmTransferencias.grpCodigoBarra.Visible := False;

         FrmTransferencias.chkActivarCodigoBarra.Visible := False;

         FrmTransferencias.ShowModal;

         FrmTransferencias.Destroy;

      end;

   end
   else Showmessage('No existen trasferencias');

end;

procedure TFrmMTransferencias.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin

   if (CanClose) and not(CierraVentana) then begin

      ShowMessage('Favor, cierre la ventana de Transferencias de forma correcta.'+chr(13)
                 +'                                ¡¡Muchas Gracias!!');

      CanClose:=False;

   end;

end;

end.
