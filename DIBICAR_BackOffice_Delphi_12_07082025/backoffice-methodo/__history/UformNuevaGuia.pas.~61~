unit UFormNuevaGuia;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, Db, StdCtrls, ExtCtrls, Data.Win.ADODB,
  cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFormNuevaGuia = class(TForm)
    DOrden: TDataSource;
    DBOrden: TDBGrid;
    Label1: TLabel;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Guia: TEdit;
    Buscar: TLabel;
    EBus: TEdit;
    BAceptar: TcxButton;
    BCancelar: TcxButton;
    Button2: TcxButton;
    Panel1: TPanel;
    qSS_SinGuia: TADOQuery;
    qSS_SinGuiaid_orden: TIntegerField;
    qSS_SinGuiaid_proveedor: TIntegerField;
    qSS_SinGuiafecha_creacion: TDateField;
    qSS_SinGuiaestado: TWideStringField;
    qSS_SinGuiaobservacion: TWideStringField;
    qSS_SinGuiafecha_modificacion: TDateField;
    qSS_SinGuiaid_operador: TIntegerField;
    qSS_SinGuiatotal_orden: TFloatField;
    qSS_SinGuianombre: TWideStringField;
    qSS_SinGuianorden: TIntegerField;

    procedure FormActivate(Sender: TObject);
    procedure BAceptarClick(Sender: TObject);
    procedure BCancelarClick(Sender: TObject);
    procedure BSalirClick(Sender: TObject);

    procedure EBusExit(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure GuiaExit(Sender: TObject);
    procedure EBusChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormNuevaGuia: TFormNuevaGuia;

implementation

uses UFormEOrd, UFormMGuia, UFrmAyuda, Main, FrmAlertaInvPausado, DmBD, shared;

{$R *.DFM}

procedure TFormNuevaGuia.FormActivate(Sender: TObject);
begin
  qSS_SinGuia.close;
  qSS_SinGuia.open;
end;

procedure TFormNuevaGuia.BAceptarClick(Sender: TObject);
var
  i, code: integer;
  s: string;
begin

   if USA_PAUSA_INVENTARIO then begin

      s := 'select cierre_iniciado from conf_sistema';

      ModuloBD.qSS_Qtransformacion.close;
      ModuloBD.qSS_Qtransformacion.SQL.Clear;
      ModuloBD.qSS_Qtransformacion.SQL.Add(s);
      ModuloBD.qSS_Qtransformacion.open;

      if ModuloBD.qSS_Qtransformacion.FieldByName('cierre_iniciado').AsInteger = 1 then begin

         Application.CreateForm(TUFrmAlertaInvPausado, UFrmAlertaInvPausado);
         UFrmAlertaInvPausado.ShowModal;
         UFrmAlertaInvPausado.Destroy;
         exit;

      end;

   end;

   i := 0;

   while i < 1 do begin

      Guia.Text := InputBox('Guias de Despacho', 'Ingrese Número de Guia :', '');

      if Length(trim(Guia.Text)) > 20 then begin

         ShowMessage('El numero de guia no puede ser mayor a 20 digitos');
         exit;

      end;

      if trim(Guia.Text) <> '' then begin

         s := 'select nguia from guia where id_proveedor = ' + trim(qSS_SinGuiaid_proveedor.AsString)
             +' and nguia = ' + quotedstr(trim(Guia.Text)) + ' and id_guiacentralizador is NULL';
         PQueryADO(ModuloBD.qSS, s, 'o', 'Consultando Nº guia si existe');

         if not ModuloBD.qSS.Eof then begin

            ShowMessage('El número de Guia ya existe para este proveedor, favor cambielo');
            Guia.Text := '';

         end;

      end;

      val(Guia.Text, i, code);

      if Guia.Text <> '' then begin

         if   i < 1
         then ShowMessage('Ingrese Números Mayores que Cero');

      end
      else begin

        i := 1;

        exit;

      end;

   end;

   if   Guia.Text = ''
   then exit;

   if qSS_SinGuiaid_orden.AsString < '0' then begin

      ShowMessage('No hay orden de compra');
      exit;

   end;

   ModuloBD.qSS_qsel.SQL.Clear;
   ModuloBD.qSS_qsel.SQL.Add('Select * from Guia g, orden o where g.Nguia='''+Guia.Text+''' and g.id_orden = o.id_orden'
                            +' and o.id_proveedor = ' + qSS_SinGuiaid_proveedor.AsString);
   ModuloBD.qSS_qsel.open;

   if ModuloBD.qSS_qsel.RecordCount > 0 then begin

      ShowMessage('Número de guía inválido. ' + chr(13)
                 +'El número de guía indicado ya existe.');

      exit;

   end;

   Application.CreateForm(TFormEOrd, FormEOrd);

   s := 'select od.id_articulo, o.id_proveedor, a.nombre, a.flete, od.precio, od.cantidad, od.FECHA_VENCIMIENTO, u.Nombre Unidad '
       +'from Orden o, Articulo A, conversion_unid C, unidad U, detalle_orden Od '
       +'where O.id_Orden =' + qSS_SinGuiaid_orden.AsString
       +' and o.id_orden= Od.id_orden and Od.Id_articulo = A.Id_Articulo '
       +'and A.Id_Articulo=c.id_articulo and C.id_unid_compra=u.id_unidad';

   FormEOrd.qSS_Qart.SQL.Clear;
   FormEOrd.qSS_Qart.SQL.Add(lowercase(s));

   FormEOrd.ShowModal;

   FormEOrd.free;

   EBus.Text := '';

end;

procedure TFormNuevaGuia.BCancelarClick(Sender: TObject);
begin
  Guia.Clear;
  formmguia.qss_QOrden.close;
  formmguia.qss_QOrden.open;
  Modalresult := 1;
  qSS_SinGuia.close;
  ModuloBD.qSS_qsel.close;
end;

procedure TFormNuevaGuia.BSalirClick(Sender: TObject);
begin
  Modalresult := 1;
end;

procedure TFormNuevaGuia.EBusExit(Sender: TObject);
var
  coma: string;
  i, code: integer;
begin
  coma := char(39);

  if (EBus.Text <> '') then
  begin
    val(EBus.Text, i, code);
    if (code = 0) and (EBus.Text <> '') then
    begin
      if (i < 0) then
      begin
        ShowMessage('Ingrese Números Mayores que Cero');
        EBus.Text := '';
        qSS_SinGuia.Filter := '';
        EBus.SetFocus;
        // Exit;
      end
      else
      begin
        qSS_SinGuia.Filter := 'id_orden = ' + EBus.Text;
        if qSS_SinGuia.RecordCount <= 0 then
        begin
          ShowMessage('No existe esa Orden');
          EBus.Text := '';
          qSS_SinGuia.Filter := '';
          EBus.SetFocus;
          // Exit;
        end;
      end;
    end
    else if (code <> 0) and (EBus.Text <> '') then
    begin
      ShowMessage('Ingrese Sólo Números');
      EBus.Clear;
      EBus.SetFocus;
      // Exit;
    end;
  end;
end;

procedure TFormNuevaGuia.Button2Click(Sender: TObject);
begin
  // Application.HelpJump('guia_despacho');
  Application.CreateForm(TFrmAyuda, FrmAyuda);
  FrmAyuda.ShowModal;
  FrmAyuda.Destroy;
end;

procedure TFormNuevaGuia.GuiaExit(Sender: TObject);
var
  coma: string;
  i, code: integer;
begin
  coma := char(39);
  if Guia.Text <> '' then
  begin
    val(Guia.Text, i, code);
    if (code = 0) and (Guia.Text <> '') then
    begin
      if (i < 0) then
      begin
        ShowMessage('Ingrese Números Mayores que Cero');
        Guia.Clear;
        Guia.SetFocus;
      end
      else
        exit;
    end
    else if (code <> 0) and (Guia.Text <> '') then
    begin
      ShowMessage('Ingrese Sólo Números');
      Guia.Clear;
      Guia.SetFocus;
    end;
  end;
end;

procedure TFormNuevaGuia.EBusChange(Sender: TObject);
begin
  qSS_SinGuia.Filtered := True;
  qSS_SinGuia.Filter := 'norden =' + #39 + EBus.Text + '*' + #39;;

  if qSS_SinGuia.Eof then
  begin
    qSS_SinGuia.Filtered := false;
    EBus.Text := '';
  end;
end;

end.
