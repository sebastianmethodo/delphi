unit UFrmMArqueoCaja;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, QuickRpt, StdCtrls, DBCtrls, ComCtrls, ExtCtrls,
  Buttons, Grids,  dblookup, AdvObj, BaseGrid, AdvGrid, Vcl.DBGrids,
  Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmMArqueoCaja = class(TForm)
    GroupBox1: TGroupBox;
    Panel1: TPanel;
    Chk_turno: TCheckBox;
    cbxTurno: TComboBox;
    GridArqueo_caja: TStringGrid;
    cbxFecha: TDateTimePicker;
    BtnBuscar: TcxButton;
    ChkCaja: TCheckBox;
    cbx_caja: TComboBox;
    Label1: TLabel;
    GroupBox2: TGroupBox;
    btnGrabar: TcxButton;
    btnSalir: TcxButton;
    qSS_qTurno: TADOQuery;
    tSSTable1: TADOTable;
    procedure btnSalirClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BtnBuscarClick(Sender: TObject);
    procedure Chk_turnoClick(Sender: TObject);
    procedure btnGrabarClick(Sender: TObject);
    procedure GridArqueo_cajaKeyPress(Sender: TObject; var Key: Char);
    procedure GridArqueo_cajaSelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure GridArqueo_cajaExit(Sender: TObject);
    procedure GridArqueo_cajaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure GridArqueo_cajaKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ChkCajaClick(Sender: TObject);
    procedure cbxFechaClick(Sender: TObject);
    procedure cbxFechaExit(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMArqueoCaja: TFrmMArqueoCaja;
  arrayIdFormaPago : array of string;

implementation

uses Main, DmBD;

{$R *.dfm}

procedure TFrmMArqueoCaja.btnSalirClick(Sender: TObject);

Begin
  Close;
end;

procedure TFrmMArqueoCaja.cbxFechaClick(Sender: TObject);
var
s,fecha1:String;
begin

end;

procedure TFrmMArqueoCaja.cbxFechaExit(Sender: TObject);
var
s,fecha1:String;
begin
fecha1:=DateToStr(cbxFecha.date);
  s:='SELECT DISTINCT id_turno '
  +'FROM cierre_caja '
  +'WHERE fecha='''+fecha1+''' '
  +'ORDER BY id_turno ASC';
      qSS_qTurno.Close;
      qSS_qTurno.SQL.Clear;
      qSS_qTurno.SQL.Add(s);
      qSS_qTurno.Open;

   While not qSS_qTurno.Eof do
    begin
      cbxTurno.Items.Add(qSS_qTurno.Fields[0].Text);
      qSS_qTurno.Next;
    end;

end;

procedure TFrmMArqueoCaja.ChkCajaClick(Sender: TObject);
var
s:String;
begin
 if ChkCaja.Checked then
  begin
  cbx_caja.Items.Clear;
  cbx_caja.Enabled:=true;
  s:='SELECT DISTINCT nombre_caja frOM cierre_caja ORDER BY nombre_caja ASC';
      ModuloBD.qSS_Qcaja.Close;
      ModuloBD.qSS_Qcaja.SQL.Clear;
      ModuloBD.qSS_Qcaja.SQL.Add(s);
      ModuloBD.qSS_Qcaja.Open;

   While not ModuloBD.qSS_Qcaja.Eof do
    begin
      cbx_caja.Items.Add(ModuloBD.qSS_Qcaja.Fields[0].Text);
      ModuloBD.qSS_qcaja.Next;
    end;
  end
 Else
  begin
    cbx_caja.Items.Clear;
    cbx_caja.Enabled:=False;
    cbx_caja.Text:='';
  end;

end;

procedure TFrmMArqueoCaja.FormCreate(Sender: TObject);
var s, fecha1: string;
fila:TStringList;
begin
{MOD: Alejandra Sandoval 03.02.2010
OBS: Cuando se crea el formulario, se configuran los turnos}

   fila := TStringList.Create;
            with fila do begin
               Add('');
               Add('Turno');
               Add('Caja');
               Add('Forma Pago');
               Add('Monto Sistema');
               Add('Monto Caja');
               Add('Diferencia');
            end;
   GridArqueo_caja.Rows[0]:=fila;

  GridArqueo_caja.ColWidths[0]:=-1;
  GridArqueo_caja.ColWidths[1]:=40;
  GridArqueo_caja.ColWidths[2]:=100;
  GridArqueo_caja.ColWidths[3]:=150;
  GridArqueo_caja.ColWidths[4]:=90;
  GridArqueo_caja.ColWidths[5]:=90;
  GridArqueo_caja.ColWidths[6]:=90;
  cbxFecha.Date:=date;
  FormatSettings.ShortDateFormat:='YYYY-MM-DD';
  fecha1:=DateToStr(cbxFecha.Date);

  cbxTurno.Items.Clear;
  cbxTurno.Enabled:=true;
  s:='SELECT DISTINCT nombre_caja frOM cierre_caja ORDER BY nombre_caja ASC';
      ModuloBD.qSS_Qcaja.Close;
      ModuloBD.qSS_Qcaja.SQL.Clear;
      ModuloBD.qSS_Qcaja.SQL.Add(s);
      ModuloBD.qSS_Qcaja.Open;

   While not qSS_qTurno.Eof do
    begin
      cbx_caja.Items.Add(ModuloBD.qSS_Qcaja.Fields[0].Text);
      ModuloBD.qSS_Qcaja.Next;
    end;
end;

{MOD: Alejandra Sandoval 03.02.2010
OBS: Función que carga los turnos del arqueo de forma dinámica según
la fecha seleccionada}
//Proceso para borrar fila de la nueva grilla !
//*******************************************************************
procedure BorraFila(RowNumber: Integer; Grid: TAdvStringGrid);
var
i: Integer;
begin
Grid.Row := RowNumber;
for i := RowNumber to Grid.RowCount - 1 do
end;
//*******************************************************************

procedure TFrmMArqueoCaja.BtnBuscarClick(Sender: TObject);
var
  s, valorFecha, CondTurno,CondCaja: string;
  fila:TStringList;
  i, lineas:integer;
begin
 for I :=1 to GridArqueo_caja.RowCount -1 do
  begin
    GridArqueo_caja.Rows[i].Clear;
  end;



  FormatSettings.ShortDateFormat:='YYYY-MM-DD';
  valorFecha:=DateToStr(cbxFecha.Date);

  {--------validaciones--------}

 if (Chk_turno.Checked) then
  begin
    if trim(cbxTurno.text)='' then
        begin
            ShowMessage('Debe seleccionar un turno');
            Exit;
        end
    else
        CondTurno:=' and cc.id_turno='+cbxTurno.text;
  end;


  if (ChkCaja.Checked) then
  begin
       if trim(cbx_caja.text)='' then
        begin
            ShowMessage('Debe seleccionar un Caja');
            Exit;
        end
    else
        CondCaja:=' and cc.nombre_caja='''+cbx_caja.text+''' ';
  end;

 s:='SELECT cc.id_turno,cc.nombre_caja,cc.id_tipopago, tp.nombre, cc.montosistema, cc.montocaja, cc.diferencia, '
  +'(select count(cc.id) from cierre_caja cc,tipo_pago t1 where cc.id_tipopago=t1.id_tipopago '
  +'and cc.fecha='''+valorFecha+''''+CondTurno+CondCaja+') as registros '
  +'FROM cierre_caja cc, tipo_pago tp  WHERE  cc.id_tipopago=tp.id_tipopago and cc.fecha='''+valorFecha+''''+CondTurno+CondCaja+' Order by nombre_caja';
  ModuloBD.qSS_QArqueo.Close;
  ModuloBD.qSS_QArqueo.SQL.Clear;
  ModuloBD.qSS_QArqueo.SQL.Add(s);
  ModuloBD.qSS_QArqueo.Open;

  GridArqueo_caja.rowcount:=ModuloBD.qSS_QArqueo.FieldByName('registros').AsInteger+1;


  if (ModuloBD.qSS_QArqueo.Eof) then
      begin
          ShowMessage('No hay datos a mostrar');

          if GridArqueo_caja.Enabled then
            GridArqueo_caja.Enabled:=False;
          Exit;
      end;
    i:=1;
   GridArqueo_caja.Enabled:=True;

   fila := TStringList.Create;
            with fila do begin
               Add('');
               Add('Turno');
               Add('Caja');
               Add('Forma Pago');
               Add('Monto Sistema');
               Add('Monto Caja');
               Add('Diferencia');
            end;
   GridArqueo_caja.Rows[0]:=fila;
   Fila.Free;
     for i:= 1 to ModuloBD.qSS_QArqueo.RecordCount do
         begin
      fila := TStringList.Create;
      with fila do begin
          Add(ModuloBD.qSS_QArqueo.Fieldbyname('id_tipopago').asstring);
          Add(ModuloBD.qSS_QArqueo.Fieldbyname('id_turno').asstring);
          Add(ModuloBD.qSS_QArqueo.Fieldbyname('nombre_caja').asstring);
          Add(ModuloBD.qSS_QArqueo.Fieldbyname('nombre').asstring);
          Add(Format('%12.0f',[ModuloBD.qSS_QArqueo.Fieldbyname('montosistema').asFloat]));
          Add(Format('%12.0f',[ModuloBD.qSS_QArqueo.Fieldbyname('montocaja').asFloat]));
          Add(Format('%12.0f',[ModuloBD.qSS_QArqueo.Fieldbyname('diferencia').asFloat]));
      end;
       GridArqueo_caja.Rows[i]:=fila;
       fila.Free;
       ModuloBD.qSS_QArqueo.next;
      End;

end;

procedure TFrmMArqueoCaja.Chk_turnoClick(Sender: TObject);
var
s,fecha1:String;
begin
fecha1:=DateToStr(cbxFecha.date);
  if (Chk_turno.Checked) then
  begin
  cbxTurno.Items.Clear;
  cbxTurno.Enabled:=true;
  s:='SELECT DISTINCT id_turno '
  +'FROM cierre_caja '
  +'WHERE fecha='''+fecha1+''' '
  +'ORDER BY id_turno ASC';
      qSS_qTurno.Close;
      qSS_qTurno.SQL.Clear;
      qSS_qTurno.SQL.Add(s);
      qSS_qTurno.Open;

   While not qSS_qTurno.Eof do
    begin
      cbxTurno.Items.Add(qSS_qTurno.Fields[0].Text);
      qSS_qTurno.Next;
    end;
  end

  else
   begin
    cbxTurno.Enabled:=false;
    cbxTurno.Text:='';
   end;
end;

{MOD: Alejandra Sandoval 04.02.2010        <
OBS: Actualiza los montos de caja y diferencia en la tabla cierre_caja}
procedure TFrmMArqueoCaja.btnGrabarClick(Sender: TObject);
var
s, fecha, montoCaja, diferencia, CondTurno: string;
lineas, turno,j,i : Integer;
begin
if GridArqueo_caja.Rows[1].strings[0]='' then
  begin
   ShowMessage('No existe información que editar'+chr(13)+'para el día '+DateToStr(cbxFecha.Date));
   exit;
  end;


    if MessageDlg('La información ingresada '+ #13+#13+'¿ESTÁ CORRECTA?',mtCustom, [mbYes, mbNo], 0) = mrNo then
        begin
              exit;
        end;

for I := 1 to GridArqueo_caja.RowCount-1 do
  begin

     s:='update cierre_caja set subida_cloud=0,montocaja='''+trim(GridArqueo_caja.Rows[i].strings[5])+''',diferencia='''+GridArqueo_caja.Rows[i].strings[6]+''' '
     +' where id_tipopago='+GridArqueo_caja.Rows[i].strings[0]
        +' And fecha='''+DateToStr(cbxFecha.date)+''' And id_turno='+GridArqueo_caja.Rows[i].strings[1]+' AND nombre_caja='''+GridArqueo_caja.Rows[i].strings[2]+'''';
         ModuloBD.qSS_qUpdate.Close;
         ModuloBD.qSS_qUpdate.SQL.Clear;
         ModuloBD.qSS_qUpdate.SQL.Add(s);
         ModuloBD.qSS_qUpdate.ExecSQL;
  end;
 Close;
end;

procedure TFrmMArqueoCaja.GridArqueo_cajaExit(Sender: TObject);
begin
 if GridArqueo_caja.Cells[5,GridArqueo_caja.row]='' then
     GridArqueo_caja.Cells[5,GridArqueo_caja.row]:='0';
end;

procedure TFrmMArqueoCaja.GridArqueo_cajaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if GridArqueo_caja.Row=0 then
   exit;

 if GridArqueo_caja.Cells[5,GridArqueo_caja.row]='' then
     GridArqueo_caja.Cells[5,GridArqueo_caja.row]:='0';

GridArqueo_caja.Cells[6,GridArqueo_caja.row]:=Format('%12.0f',[StrToFloat(GridArqueo_caja.Cells[4,GridArqueo_caja.row])
     -StrToFloat(GridArqueo_caja.Cells[5,GridArqueo_caja.row])]);
end;

procedure TFrmMArqueoCaja.GridArqueo_cajaKeyPress(Sender: TObject;
  var Key: Char);
begin
trim(GridArqueo_caja.Cells[5,GridArqueo_caja.Row]);

if GridArqueo_caja.Row=0 then
  begin
   GridArqueo_caja.Cells[0,0]:='';
   GridArqueo_caja.Cells[1,0]:='Turno';
   GridArqueo_caja.Cells[2,0]:='Caja';
   GridArqueo_caja.Cells[3,0]:='Forma Pago';
   GridArqueo_caja.Cells[4,0]:='Monto Sistema';
   GridArqueo_caja.Cells[5,0]:='Monto Caja';
   GridArqueo_caja.Cells[6,0]:='Diferencia';
   exit;
  end;

if Length(trim(GridArqueo_caja.Cells[5,GridArqueo_caja.Row]))>9 then
   begin
      ShowMessage('mayor a 11 caracteres');
      key:=chr(0);
   end;

If GridArqueo_caja.col=5 then
  begin
    If not (key in ['0'..'9',chr(8)]) then
    key:=chr(0);
  end;
end;

procedure TFrmMArqueoCaja.GridArqueo_cajaKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
if GridArqueo_caja.Row=0 then
   exit;

 if GridArqueo_caja.Cells[5,GridArqueo_caja.row]='' then
     GridArqueo_caja.Cells[5,GridArqueo_caja.row]:='0';


GridArqueo_caja.Cells[6,GridArqueo_caja.row]:=Format('%12.0f',[StrToFloat(GridArqueo_caja.Cells[4,GridArqueo_caja.row])
     -StrToFloat(GridArqueo_caja.Cells[5,GridArqueo_caja.row])]);
end;

procedure TFrmMArqueoCaja.GridArqueo_cajaSelectCell(Sender: TObject; ACol,
  ARow: Integer; var CanSelect: Boolean);
begin
if GridArqueo_caja.Row=0 then
   exit;

  case ACol of
  0: GridArqueo_caja.options:=[goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine,goTabs];
  1: GridArqueo_caja.options:=[goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine,goTabs];
  2: GridArqueo_caja.options:=[goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine,goTabs];
  3: GridArqueo_caja.Options:=[goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine,goTabs];
  4: GridArqueo_caja.options:=[goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine,goTabs];
  5: GridArqueo_caja.options:=[goEditing,goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine,goTabs];
  6: GridArqueo_caja.options:=[goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine,goTabs];
  end;
end;
end.
