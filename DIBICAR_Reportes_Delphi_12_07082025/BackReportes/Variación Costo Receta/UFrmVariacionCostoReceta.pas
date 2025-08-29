unit UFrmVariacionCostoReceta;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ComCtrls, StdCtrls, DBCtrls, ExtCtrls,ufrmutilitarios,
  Data.Win.ADODB, QuickRpt;

type
  TFrmFiltroVarCostoReceta = class(TForm)
    Button1: TButton;
    Panel2: TPanel;
    Label4: TLabel;
    receta: TDBLookupComboBox;
    ChkReceta: TCheckBox;
    Button2: TButton;
    Panel4: TPanel;
    Label6: TLabel;
    ChkTodos: TCheckBox;
    GroupBox1: TGroupBox;
    OrdenIdReceta: TRadioButton;
    OrdenNombre: TRadioButton;
    Hola: TButton;
    ProgressBar1: TProgressBar;
    DataSource1: TDataSource;
    StatusBar1: TStatusBar;
    TblReceta: TADOTable;
    TblRecetaID_RECETA: TIntegerField;
    TblRecetaNOMBRE: TWideStringField;
    TblRecetaVARIACION_COSTO: TBCDField;
    TblRecetaCOSTO_INICIAL: TBCDField;
    procedure Button2Click(Sender: TObject);
    procedure ChkRecetaClick(Sender: TObject);
    procedure ChkTodosClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroVarCostoReceta: TFrmFiltroVarCostoReceta;

implementation

uses UFrmRptVariacionCostoReceta, DmBD, UFrmFirma;

{$R *.dfm}

procedure TFrmFiltroVarCostoReceta.Button2Click(Sender: TObject);
begin
   Close;
end;

procedure TFrmFiltroVarCostoReceta.ChkRecetaClick(Sender: TObject);
begin

   if ChkReceta.Checked then begin

      ChkTodos.Checked := False;
      TblReceta.Active := True;
      Receta.Enabled   := True;

   end
   else begin

      TblReceta.Active:=False;
      Receta.Enabled:=False;

   end;


end;

procedure TFrmFiltroVarCostoReceta.ChkTodosClick(Sender: TObject);
begin

   if ChkTodos.Checked then begin

      ChkReceta.Checked := False;
      TblReceta.Active  := False;
      Receta.Enabled    := False;

   end;

end;

procedure TFrmFiltroVarCostoReceta.Button1Click(Sender: TObject);
var
   s, orden, FiltroReceta : string;
begin

   FiltroReceta := '';
   Orden := '';

   Progressbar1.Position := 0;

   if not(ChkReceta.Checked) and Not(ChkTodos.Checked) then begin

       ShowMessage('Debe seleccionar algún criterio de busqueda');
       Exit;

   end;

   if ChkReceta.Checked then begin

      ActualizarCostoReceta(IntToStr(receta.KeyValue));
      FiltroReceta := ' and r.id_receta = '+IntToStr(receta.KeyValue);

   end
   else begin

      StatusBar1.Visible    := True;
      StatusBar1.SimpleText := 'ACTUALIZANDO LOS COSTOS DE LA RECETA... ESPERE UN MOMENTO!!!';
      TblReceta.Active      := True;

      TblReceta.First;

      while not(TblReceta.Eof) do begin

         ActualizarCostoReceta(IntToStr(TblRecetaId_Receta.AsInteger));

         Progressbar1.StepIt;

         TblReceta.Next;

      end;

   end;

   if   OrdenIdReceta.Checked
   then Orden:=' order by r.id_receta'
   else Orden:=' order by [NomReceta]';

   s := 'select r.id_receta, r.nombre as [NomReceta], ROUND((r.costoporcion * 0.19)+r.costoporcion,2) as costoporcion, '
      + 'r.variacion_costo, ROUND((r.costo_inicial * 0.19)+r.costo_inicial,2) as costo_inicial, '
      + 'i.id_articulo, isnull(round(((i.costo/(1+(a.impuesto2/100)))*0.19)+i.costo,2),0) as costo, i.unidad, i.cantidad, '
      + 'isnull(round(((v.costo_articulo/(1+(a.impuesto2/100)))*0.19)+v.costo_articulo,2),0) as costo_articulo, '
      + 'a.nombre as [NomArticulo] '
      + 'from receta r, receta_ingrediente i, variacion_receta v, articulo a '
      + 'where r.id_receta = i.id_receta and r.id_receta = v.id_receta '
      + 'and i.id_articulo = v.id_articulo and v.id_articulo = a.id_articulo '
      + 'and r.costoporcion > (r.costo_inicial * (r.variacion_costo + 1)) '
      + 'and i.costo <> v.costo_articulo '
      + FiltroReceta
      + Orden;

   Application.CreateForm(TFrmRptVariacionCostoReceta,FrmRptVariacionCostoReceta);

   FrmRptVariacionCostoReceta.ADOQuery1.Close;
   FrmRptVariacionCostoReceta.ADOQuery1.SQL.Clear;
   FrmRptVariacionCostoReceta.ADOQuery1.SQL.Add(s);
   FrmRptVariacionCostoReceta.ADOQuery1.Open;

   Progressbar1.Position := 0;

   if   FrmRptVariacionCostoReceta.ADOQuery1.Eof
   then Showmessage('No existen datos para mostrar')
   else FrmRptVariacionCostoReceta.QuickRep1.Preview;

end;

procedure TFrmFiltroVarCostoReceta.FormActivate(Sender: TObject);
begin
      FrmRptVariacionCostoReceta.ADOTable1.open;
     StatusBar1.Visible:=False;
end;

end.
