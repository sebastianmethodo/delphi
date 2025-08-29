unit UFrmFiltroRazEliminacion;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, StdCtrls, ComCtrls, DBCtrls, ExtCtrls, Data.Win.ADODB, QuickRpt;

type
  TFrmFiltroRazEliminacion = class(TForm)
    Panel2: TPanel;
    Label4: TLabel;
    ChBOperador: TCheckBox;
    operador: TDBLookupComboBox;
    Panel4: TPanel;
    Label6: TLabel;
    CheckBox4: TCheckBox;
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    ChBFecha: TCheckBox;
    Button1: TButton;
    Button2: TButton;
    Panel1: TPanel;
    tipo_razon: TCheckBox;
    Hola: TButton;
    DataSource2: TDataSource;
    Label3: TLabel;
    DataSource1: TDataSource;
    nombre_razones: TDBLookupComboBox;
    Panel5: TPanel;
    Label7: TLabel;
    chk_accion: TCheckBox;
    cbx_accion: TComboBox;
    operadores: TADOQuery;
    razon: TADOQuery;
    procedure Button2Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure ChBOperadorClick(Sender: TObject);
    procedure tipo_razonClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure CheckBox4Click(Sender: TObject);
    procedure ChBFechaClick(Sender: TObject);
    procedure HolaClick(Sender: TObject);
    procedure chk_accionClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroRazEliminacion: TFrmFiltroRazEliminacion;

implementation

uses UFrmRptRazonesEliminacion, UFrmAyuda, DmBD, UFrmFirma, FuncionesGenericasMethodo;

{$R *.DFM}

procedure TFrmFiltroRazEliminacion.Button2Click(Sender: TObject);
begin
   close;
end;

procedure TFrmFiltroRazEliminacion.FormActivate(Sender: TObject);
begin
    desde.DateTime:=date;
    hasta.DateTime:=date;
    
end;

procedure TFrmFiltroRazEliminacion.ChBOperadorClick(Sender: TObject);
begin
     if ChBOperador.Checked=true then  begin
        operador.Enabled:=true;
        CheckBox4.Checked:=false;
     end   
     else
        operador.Enabled:=false;
end;

procedure TFrmFiltroRazEliminacion.tipo_razonClick(Sender: TObject);
begin
   if tipo_razon.Checked then begin
       nombre_razones.Enabled:=true;
       CheckBox4.Checked:=false;
   end    
   else
       nombre_razones.Enabled:=false;
end;

procedure TFrmFiltroRazEliminacion.Button1Click(Sender: TObject);
var
   s:string;
   Filtro_Operador,Filtro_Fecha,Filtro_Razon:string;
   FiltroTipoAccion:string;
begin

    Application.CreateForm(TFrmRptRazonesEliminacion,FrmRptRazonesEliminacion);
    Filtro_Operador:='';
    Filtro_Fecha:='';
    Filtro_Razon:='';
    FiltroTipoAccion:='';
    FormatSettings.DateSeparator:='-';
    FormatSettings.ShortDateFormat:='YYYY-MM-DD';

    If ChBOperador.Checked = true then
       if operador.Text <> '' then
           Filtro_Operador:=' and O.id_operador = '+IntToStr(operador.KeyValue)
       else begin
           ShowMessage('Debe seleccionar al operador');
           exit;
       end;


    If ChBFecha.Checked = true then
        Filtro_Fecha:=' and DC.fecha >= '''+DateToStr(desde.DateTime)+''' and DC.fecha <= '''+DateToStr(hasta.DateTime)+'''';

    If Tipo_Razon.Checked = true then
       if nombre_razones.Text <> '' then
          Filtro_Razon:=' and R.id_razon = '+IntToStr(nombre_razones.KeyValue)
       else begin
           ShowMessage('Debe seleccionar la razón de eliminación');
           exit;
       end;

    if chk_accion.Checked then
        if cbx_accion.Text = '' then begin
            ShowMessage('Debe seleccionar el TIPO de ACCION!!!');
            Exit;
        end
        else
            FiltroTipoAccion:=' and PA.tipo_accion='''+cbx_accion.Text+''' ';

    s:='select PA.id_operador, PA.id_mesa, PA.id_producto, convert(varchar,PA.hora,8) as [hora], PA.id_razon, '
      +'P.descripcion as nombre_producto, '
      +'O.nombre, '
      +'R.descripcion as nombre_razon, '
      +'DC.id_turno, DC.fecha, PA.tipo_accion '
      +'from pedido_anul PA, '
      +'operador O, '
      +'razones R, '
      +'mesahist DC, '  //ANTES ESTABA DOCTO_CLIENTE
      +'producto P '
      +'where PA.id_razon = R.id_razon and PA.id_operador = O.id_operador '
      +'and PA.id_mesa = DC.id_mesa and PA.id_producto = P.id_producto '
      +Filtro_Operador
      +Filtro_Fecha
      +Filtro_Razon
      +FiltroTipoAccion
      +' order by R.id_razon,PA.id_mesa';

    FrmRptRazonesEliminacion.ADOQuery1.Close;
    FrmRptRazonesEliminacion.ADOQuery1.SQL.Clear;
    FrmRptRazonesEliminacion.ADOQuery1.SQL.Add(s);
    FrmRptRazonesEliminacion.ADOQuery1.Open;

    if FrmRptRazonesEliminacion.ADOQuery1.Eof then
        ShowMessage('No Existen datos para mostrar')
    else
        //FrmRptRazonesEliminacion.RPT1.Preview;
        FrmRptRazonesEliminacion.RPT1.Preview;
end;

procedure TFrmFiltroRazEliminacion.CheckBox4Click(Sender: TObject);
begin
   if CheckBox4.Checked = true then begin
      ChbFecha.Checked:=false;
      ChBoperador.Checked:=false;
      Tipo_Razon.Checked:=false;
      operador.Enabled:=false;
      nombre_razones.Enabled:=false;
   end;
end;

procedure TFrmFiltroRazEliminacion.ChBFechaClick(Sender: TObject);
begin
    if ChBFecha.Checked = true then
        CheckBox4.Checked:=false;
end;

procedure TFrmFiltroRazEliminacion.HolaClick(Sender: TObject);
begin
   try
      if not IsForm('TFrmAyuda')
      then Application.CreateForm(TFrmAyuda, FrmAyuda);

      FrmAyuda.ShowModal;
   finally
      FrmAyuda.Free;
   end;
end;

procedure TFrmFiltroRazEliminacion.chk_accionClick(Sender: TObject);
begin
  if chk_accion.Checked then
      cbx_accion.Enabled:=True
  else
      cbx_accion.Enabled:=False;
end;

end.
