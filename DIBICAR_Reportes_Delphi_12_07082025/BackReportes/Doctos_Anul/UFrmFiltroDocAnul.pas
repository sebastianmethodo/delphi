unit UFrmFiltroDocAnul;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Db, DBCtrls, ComCtrls, Grids, DBGrids, UfrmRptDocAnul,
  Data.Win.ADODB, QuickRpt;

type
  TFrmFiltroDocAnul = class(TForm)
    BProcesa: TButton;
    Button2: TButton;
    DataSource1: TDataSource;
    Panel4: TPanel;
    Label4: TLabel;
    CheckBox4: TCheckBox;
    DBTipo: TDBLookupComboBox;
    Panel3: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    CheckBox3: TCheckBox;
    Panel5: TPanel;
    Label7: TLabel;
    DBOperador: TDBLookupComboBox;
    CheckBox5: TCheckBox;
    DataSource2: TDataSource;
    Panel1: TPanel;
    CheckBox1: TCheckBox;
    Hola: TButton;
    Panel2: TPanel;
    chk_turno: TCheckBox;
    Label1: TLabel;
    Cb_turno: TComboBox;
    Operador: TADOQuery;
    Tdocto: TADOTable;
    TdoctoID_TIPODOCTO: TIntegerField;
    TdoctoDOCUMENTO: TWideStringField;
    procedure Button2Click(Sender: TObject);
    procedure BProcesaClick(Sender: TObject);
    procedure CheckBox4Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure CheckBox5Click(Sender: TObject);
    procedure CheckBox3Click(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure CheckBox4MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox5MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox3MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure HolaClick(Sender: TObject);
    procedure chk_turnoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    D:Integer;
  end;

var
  FrmFiltroDocAnul: TFrmFiltroDocAnul;

implementation

uses UFrmAyuda, DmBD,UFrmFirma, FuncionesGenericasMethodo;

{$R *.DFM}

procedure TFrmFiltroDocAnul.Button2Click(Sender: TObject);
begin
  close;
end;

procedure TFrmFiltroDocAnul.BProcesaClick(Sender: TObject);
var
  Check3,Check4,Check5, FiltroTurno,s: string;
begin
  Check3:='';
  Check4:='';
  Check5:='';
  FiltroTurno:='';
  FormatSettings.ShortDateFormat:='yyyy-mm-dd';
  if (Checkbox4.Checked=True) then
       Check4:=' and D.Id_TipoDocto='+IntToStr(TDoctoId_TipoDocto.Value);
  if (checkbox5.Checked=True) then
       Check5:=' and D.Id_Operador='+IntToStr(DBOperador.KeyValue);
  if (Checkbox3.Checked=True) then
       Check3:=' and (D.Fecha>='''+datetostr(desde.date)+''' and D.Fecha<='''+datetostr(hasta.date)+''')';
  if chk_turno.Checked then
       if cb_turno.Text <> '' then
          FiltroTurno:=' and D.id_turno = '+cb_turno.Text;


  s:='Select * From Doctos_anul D, Tipo_Docto T, Operador O '
      +'Where D.Id_TipoDocto=T.Id_TipoDocto And O.Id_Operador=D.Id_Operador'
      +Check3+Check4+Check5+FiltroTurno
      +' Order By D.Id_TipoDocto';
  FrmRptDocAnul.ADOQuery1.Close;
  FrmRptDocAnul.ADOQuery1.SQL.Clear;
  FrmRptDocAnul.ADOQuery1.SQL.Add(s);
  FrmRptDocAnul.ADOQuery1.open;


  if FrmRptDocAnul.ADOQuery1.EOF then
    showmessage('No hay Datos Disponibles!!!') else begin
    FrmRptDocAnul.adotable1.open;

    FrmRptDocAnul.quickrep1.preview;

//   qrc_DocAnul.Preview;

    end;
  FrmRptDocAnul.ADOQuery1.close;
  FrmRptDocAnul.adotable1.close;
end;

procedure TFrmFiltroDocAnul.CheckBox4Click(Sender: TObject);
begin
   if CheckBox4.Checked then
     begin
      DBTipo.Enabled:=True;
      CheckBox1.Checked:=False;
     end
   else
      DBTipo.Enabled:=False;
end;

procedure TFrmFiltroDocAnul.FormCreate(Sender: TObject);
begin
   FormatSettings.ShortDateFormat:='DD/MM/YYYY';
   desde.date:=Date;
   hasta.date:=Date;
   Operador.open;
   TDocto.open;
end;

procedure TFrmFiltroDocAnul.CheckBox5Click(Sender: TObject);
begin
   if D=0 then
    begin
      if CheckBox5.Checked then
        begin
          DBOperador.Enabled:=True;
          CheckBox1.Checked:=False;
        end
      else
        DBOperador.Enabled:=false;
      Checkbox1.Checked:=False;
    end;
end;

procedure TFrmFiltroDocAnul.CheckBox3Click(Sender: TObject);
begin
 if D=0 then
  begin
   if CheckBox3.Checked then
      begin
        Desde.Enabled:=True;
        Hasta.Enabled:=True;
        CheckBox1.Checked:=False;
      end
   else
    begin
       Desde.Enabled:=False;
       Hasta.Enabled:=False;
    end;
   Checkbox1.Checked:=False;
  end;
end;

procedure TFrmFiltroDocAnul.CheckBox1Click(Sender: TObject);
begin
  if D=4 then
   begin
         CheckBox3.Checked:=False;
         CheckBox4.Checked:=False;
         CheckBox5.Checked:=False;
         Desde.Enabled:=false;
         Hasta.Enabled:=False;
         DBTipo.Enabled:=False;
         DBOperador.Enabled:=False;
   end;
end;

procedure TFrmFiltroDocAnul.CheckBox4MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
D:=0;
end;

procedure TFrmFiltroDocAnul.CheckBox5MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
D:=0;
end;

procedure TFrmFiltroDocAnul.CheckBox3MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
D:=0;
end;

procedure TFrmFiltroDocAnul.CheckBox1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
D:=4;
end;

procedure TFrmFiltroDocAnul.HolaClick(Sender: TObject);
begin
   try
      if not IsForm('TFrmAyuda')
      then Application.CreateForm(TFrmAyuda, FrmAyuda);

      FrmAyuda.ShowModal;
   finally
      FrmAyuda.Free;
   end;
end;

procedure TFrmFiltroDocAnul.chk_turnoClick(Sender: TObject);
var
   s:string;
   Maximo,i:integer;
begin
   if chk_turno.Checked then begin
         FormatSettings.ShortDateFormat:='yyyy-mm-dd';
         s:='select max(id_turno) el_turno from turno where fecha >= '''+DateToStr(desde.DateTime)+''' '
            +' and fecha <='''+DateToStr(hasta.DateTime)+'''';
         ModuloBD.Q1.Close;
         ModuloBD.Q1.SQL.Clear;
         ModuloBD.Q1.SQL.Add(s);
         ModuloBD.Q1.Open;
         Maximo:=ModuloBD.Q1.FieldByName('el_turno').AsInteger;
         Cb_turno.Clear;
         for i:=1 to Maximo do
              Cb_turno.Items.Add(IntToStr(i));
   end
   else
         cb_turno.Clear;
end;

end.
