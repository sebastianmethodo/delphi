unit UfrmHoraCierre;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, Mask, ExtCtrls, Grids,  Buttons,
  Db, shared, AdvObj, BaseGrid, AdvGrid, DmBD, Data.Win.ADODB, AdvUtil,
  cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus,
  cxButtons;

type
  TFrmHoraCierre = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Txt_idHoraCierre: TEdit;
    Cb_dia: TComboBox;
    Txt_HoraCierre: TMaskEdit;
    Label4: TLabel;
    GroupBox2: TGroupBox;
    btnEditar: TcxButton;
    btnNuevo: TcxButton;
    btnGrabar: TcxButton;
    btnSalir: TcxButton;
    Label5: TLabel;
    Txt_HoraApertura: TMaskEdit;
    Label7: TLabel;
    Label8: TLabel;
    CB_Intervalo: TComboBox;
    Button1: TcxButton;
    G: TAdvStringGrid;
    procedure btnSalirClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
    procedure btnNuevoClick(Sender: TObject);
    procedure GDblClick(Sender: TObject);
    procedure btnGrabarClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Procedure ActualizarGrilla;
    procedure LlenaGrid(grilla:TAdvStringGrid; Query:TADOQuery;  medidas:array of integer; cols_derecha: array of integer);
  end;

var
  FrmHoraCierre: TFrmHoraCierre;

implementation

{$R *.DFM}

Procedure TFrmHoraCierre.ActualizarGrilla;
var
  sql,sql2:string;
begin
  //llenamos la grilla
  sql:='select id_horacierre,nombre_dia,hora_apertura,hora_cierre from Hora_Cierre order by id_horacierre';
  PQueryADO(ModuloBD.qSS_Q1,sql,'o','Consulta Horas de Cierre');
  LlenaGrid(G, ModuloBD.qSS_Q1, [50,190,110,90], []);

  sql2:='select intervalo from Hora_Cierre order by id_horacierre';
  PQueryADO(ModuloBD.qSS_Q2,sql2,'o','Consulta Horas de Cierre');
  CB_Intervalo.ItemIndex:= CB_Intervalo.Items.IndexOf(ModuloBD.qSS_Q2.fieldbyname('intervalo').asstring);

    G.Cells[0,0]:='';
    G.Cells[1,0]:='DIA';
    G.Cells[2,0]:='HORA APERTURA';
    G.Cells[3,0]:='HORA CIERRE';

end;

procedure TFrmHoraCierre.LlenaGrid(grilla:TAdvStringGrid; Query:TADOQuery;  medidas:array of integer; cols_derecha: array of integer);
var i, j: integer;
    agregar:boolean;
    dato:string;
begin

  for i:= 1 to grilla.RowCount do begin
    grilla.Rows[i].Clear;
  end;
  grilla.RowCount:=2;
  grilla.ColCount:=ModuloBD.qSS_Query.FieldCount;
  grilla.FixedRows:=1;
  grilla.Fixedcols:=0;

  //----
  for i:=1 to grilla.ColCount-1 do begin
    grilla.ColWidths[i]:=50;
  //  grilla.CellFont[i,0].Style:=[fsBold];
  end;
  for i:=1 to high(medidas) do begin
    grilla.ColWidths[i]:=medidas[i];
  end;
  //----


  for i:=1 to high(cols_derecha) do begin
    //grilla.AlignCol[cols_derecha[i]]:=alRight;
    //grilla.AlignCell[cols_derecha[i],0]:=alRight;
  end;

  agregar:=false;
  j:=1;
  While not ModuloBD.qSS_Query.eof do begin
    for i:=0 to ModuloBD.qSS_Query.FieldCount-1 do begin
       dato:=ModuloBD.qSS_Query.Fields[i].asstring;
       grilla.Cells[i,j]:=dato;
//       grilla.CellFont[i,j].Style:=[];
    end;
    query.Next;
    if agregar then
      grilla.RowCount:=grilla.RowCount+1;
    j:=j+1;
    agregar:=true;
  end;
end;

procedure TFrmHoraCierre.btnSalirClick(Sender: TObject);
begin
    close;
end;

procedure TFrmHoraCierre.FormActivate(Sender: TObject);
begin
    g.ColWidths[0]:=0;
    Cb_dia.Items.Add('LUNES');
    Cb_dia.Items.Add('MARTES');
    Cb_dia.Items.Add('MIERCOLES');
    Cb_dia.Items.Add('JUEVES');
    Cb_dia.Items.Add('VIERNES');
    Cb_dia.Items.Add('SABADO');
    Cb_dia.Items.Add('DOMINGO');
    Cb_dia.Text:='LUNES';
    ActualizarGrilla;
end;

procedure TFrmHoraCierre.btnEditarClick(Sender: TObject);
var
sql2:string;
begin
     txt_idHoraCierre.Text:=G.Cells[0,G.Row];
     cb_dia.Text:=G.Cells[1,G.Row];
     txt_HoraApertura.Text:=G.Cells[2,G.Row];
     txt_HoraCierre.Text:=G.Cells[3,G.Row];

     sql2:='select intervalo from Hora_Cierre order by id_horacierre';
     PQueryADO(ModuloBD.qSS_Q2,sql2,'o','Consulta Horas de Cierre');
     CB_Intervalo.ItemIndex:= CB_Intervalo.Items.IndexOf(ModuloBD.qSS_Q2.fieldbyname('intervalo').asstring);


end;

procedure TFrmHoraCierre.btnNuevoClick(Sender: TObject);
begin
     txt_idHoraCierre.Text:='';
     cb_dia.Text:='';
     txt_horaapertura.Text:='';
     txt_horacierre.Text:='';
     CB_Intervalo.ItemIndex:= 0;
     cb_dia.SetFocus;
end;

procedure TFrmHoraCierre.GDblClick(Sender: TObject);
begin
     BtnEditar.Click;
end;

procedure TFrmHoraCierre.btnGrabarClick(Sender: TObject);
{procedimiento que almacena los horarios de cierre y apertura del local}
Var
    s,s2,id_HC,HH_ini,HH_fin:string;
    dias:array[0..6] of string;
    i:integer;
    Encontrado:boolean;
    H_ini,H_fin:TDateTime;
begin
    //Validaciones....
    dias[0]:='LUNES';
    dias[1]:='MARTES';
    dias[2]:='MIERCOLES';
    dias[3]:='JUEVES';
    dias[4]:='VIERNES';
    dias[5]:='SABADO';
    dias[6]:='DOMINGO';

    FormatSettings.ShortTimeFormat:='hh:mm:ss';
    FormatSettings.TimeSeparator:=':';

    Encontrado:=false;
    for i:=0 to 6 do
      if cb_dia.Text = dias[i] then
         Encontrado:=True;

    if Encontrado = False then begin
       ShowMessage('Día NO valido');
       Exit;
    end;

    if cb_dia.Text = '' then begin
       ShowMessage('Seleccione un día');
       Exit;
    end;

    if txt_horaapertura.Text = '  :  :  ' then begin
       ShowMessage('Debe especificar la hora de apertura');
       Exit;
    end;

    if txt_horacierre.Text = '  :  :  ' then begin
       ShowMessage('Debe especificar la hora de cierre');
       Exit;
    end;

    H_ini:=StrToTime(txt_horaapertura.text);
    DateTimeToString(HH_ini,'t',H_ini);
    //Showmessage(HH_ini);

    H_fin:=StrToTime(txt_horacierre.Text);
    DateTimeToString(HH_fin,'t',H_fin);
    //Showmessage(HH_fin);

    if (cb_intervalo.Text = '') then begin
       ShowMessage('Debe especificar un intervalo valido');
       Exit;
    end;

    if Trim(txt_horaapertura.Text) = Trim(txt_horacierre.Text) then begin
       ShowMessage('Error en las horas de apertura y cierre, NO deben ser iguales');
       Exit;
    end;

    //Fin validaciones....

    s:='select * from Hora_Cierre where nombre_dia = '''+cb_dia.Text+'''';
    PQueryADO(ModuloBD.qSS_Q1,s,'o','Buscando dia Hora_Cierre');

    if ModuloBD.qSS_Q1.Eof then begin
       s:='Insert into Hora_Cierre (nombre_dia,hora_cierre,hora_apertura) values ('
         +''''+cb_dia.text+''','''+txt_horacierre.Text+''','''+txt_horaapertura.Text+''')';
    end
    else begin
       id_HC:=ModuloBD.qSS_Q1.FieldbyName('id_horacierre').AsString;
       s:='update Hora_Cierre set hora_cierre = '''+txt_horacierre.text+''''
         +', hora_apertura = '''+txt_horaapertura.text+''' where id_horacierre = '+id_HC;
       //actualiza todos los dias con los minutos de la alarma
    end;
    s2:='update Hora_Cierre set intervalo='''+CB_Intervalo.text+'''';
    PQueryADO(ModuloBD.qSS_Q1,s,'e','Ingresando nuevo dia de Hora_Cierre');
    PQueryADO(ModuloBD.qSS_Q2,s2,'e','Actualizando la primera alarma y el intervalo');
    ActualizarGrilla;


end;

procedure TFrmHoraCierre.Button1Click(Sender: TObject);
Var
   s,id_dia:string;

begin
    id_dia:=G.Cells[0,G.row];
    if id_dia = '' then begin
       ShowMessage('No hay días para Eliminar');
       Exit;
    end;

    if MessageDlg('Esta seguro de eliminar?',mtWarning, [mbYes, mbNo], 0) = mrYes then begin
       s:='delete from hora_cierre where id_horacierre = '+id_dia;
       PQueryADO(ModuloBD.qSS_Q1,s,'e','Eliminando día');
       ActualizarGrilla;
    end;

end;

end.
