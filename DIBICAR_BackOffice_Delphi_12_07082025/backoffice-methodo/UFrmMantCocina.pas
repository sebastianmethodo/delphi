unit UFrmMantCocina;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids,  StdCtrls, ExtCtrls, DB, Shared, AdvObj,
  BaseGrid, AdvGrid, DmBD, Data.Win.ADODB, AdvUtil, Vcl.Mask, cxGraphics,
  dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmMantCocina = class(TForm)
    GroupBox2: TGroupBox;
    Txt_Porcent: TLabeledEdit;
    Cb_Color: TColorBox;
    Label1: TLabel;
    GroupBox1: TGroupBox;

    Txt_Nombre: TLabeledEdit;
    GroupBox3: TGroupBox;
    Bt_graba: TcxButton;
    Bt_cancela: TcxButton;
    Button1: TcxButton;
    Txt_IdEstado: TEdit;
    Bt_Elimina: TcxButton;
    bt_nuevo: TcxButton;
    sg_muestra: TAdvStringGrid;
    St_estados: TAdvStringGrid;
    procedure Bt_cancelaClick(Sender: TObject);
    procedure Cb_ColorClick(Sender: TObject);
    procedure Txt_PorcentKeyPress(Sender: TObject; var Key: Char);
    procedure Button1Click(Sender: TObject);
    procedure Bt_grabaClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure LlenaGrilla(grilla:TAdvStringGrid; Query:TADOQuery;  medidas:array of integer; cols_derecha: array of integer);
    procedure St_EstadosClick(Sender: TObject);
    procedure Bt_EliminaClick(Sender: TObject);
    procedure bt_nuevoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMantCocina: TFrmMantCocina;
  SeleccioneColor:integer;

implementation

{$R *.dfm}

procedure TFrmMantCocina.Bt_cancelaClick(Sender: TObject);
begin
    Close;
end;

procedure TFrmMantCocina.Cb_ColorClick(Sender: TObject);
begin
    SG_Muestra.Rowcolor[1]:=Cb_Color.Selected;
    Sg_Muestra.colorsto[0,1]:=Cb_Color.Selected;
    SeleccioneColor:=1;
    Sg_Muestra.Repaint;
    Sg_Muestra.SetFocus;
    //ShowMessage(IntToStr(Cb_Color.Selected));
end;

procedure TFrmMantCocina.Txt_PorcentKeyPress(Sender: TObject;
  var Key: Char);
begin
      If not (key in ['0'..'9',chr(8),chr(46)]) then key:=chr(0);
end;

procedure TFrmMantCocina.LlenaGrilla(grilla:TAdvStringGrid; Query:TADOQuery;  medidas:array of integer; cols_derecha: array of integer);
var i, j: integer;
    agregar:boolean;
begin
  for i:= 0 to grilla.RowCount do begin
    grilla.Rows[i].Clear;
  end;
  grilla.RowCount:=2;
  grilla.ColCount:=ModuloBD.qSS_Query.FieldCount;
  grilla.FixedRows:=1;
  grilla.Fixedcols:=0;

  //----
  for i:=0 to grilla.ColCount-1 do begin
    grilla.ColWidths[i]:=50;
    //grilla.CellFont[i,0].Style:=[fsBold];
  end;
  for i:=0 to high(medidas) do begin
    grilla.ColWidths[i]:=medidas[i];
  end;
  //----

  for i := 0 to ModuloBD.qSS_Query.FieldCount - 1 do begin
    grilla.Cells[i,0]:=uppercase(copy(ModuloBD.qSS_Query.Fields[i].FieldName,1,1))+lowercase(copy(ModuloBD.qSS_Query.Fields[i].FieldName,2,length(ModuloBD.qSS_Query.Fields[i].FieldName)));
    //grilla.AlignCol[i]:=alLeft;
  end;

  for i:=0 to high(cols_derecha) do begin
    //grilla.AlignCol[cols_derecha[i]]:=alRight;
    //grilla.AlignCell[cols_derecha[i],0]:=alRight;
  end;

  agregar:=false;
  j:=1;
  While not ModuloBD.qSS_Query.eof do begin
    for i:=0 to ModuloBD.qSS_Query.FieldCount-1 do begin
      grilla.Cells[i,j]:=ModuloBD.qSS_Query.Fields[i].asstring;
      //grilla.CellFont[i,j].Style:=[];
    end;
    ModuloBD.qSS_Query.Next;
    if agregar then
      grilla.RowCount:=grilla.RowCount+1;
    j:=j+1;
    agregar:=true;
  end;
end;


procedure TFrmMantCocina.Button1Click(Sender: TObject);
begin
    SG_Muestra.Rowcolor[1]:=16711935;
    Sg_Muestra.Colorsto[0,1]:=16711935;
    Sg_Muestra.Repaint;
    Sg_Muestra.SetFocus;
end;

procedure TFrmMantCocina.Bt_grabaClick(Sender: TObject);
var
    s:string;
    Color:integer;
begin
    if Trim(Txt_Porcent.Text) = '' then begin
        ShowMessage('Debe indicar el porcentaje donde aplicara el color');
        Exit;
    end;

    if Trim(Txt_Nombre.Text) = '' then begin
        ShowMessage('Debe indicar el nombre del estado');
        Exit;
    end;

    if SeleccioneColor = 0 then
        Color:=16777215
    else
        Color:=Cb_Color.Selected;
        
    if Txt_IdEstado.Text = '' then begin
        s:='insert into estados_cocina (nombre,porcentaje,color) values ('
            +''''+Trim(Txt_Nombre.Text)+''','
            +Trim(Txt_Porcent.Text)+','
            +IntToStr(Color)+')';
        PQueryADO(ModuloBD.qSS_QCocinaEstados,s,'e','');
    end
    else begin
        s:='update estados_cocina set nombre='''+Trim(Txt_Nombre.Text)+''','
              +'porcentaje=' +Trim(Txt_Porcent.Text)+','
              +'color='+IntToStr(Color)
              +' where id_estado='+Txt_IdEstado.Text;
        PQueryADO(ModuloBD.qSS_QCocinaEstados,s,'e','');
    end;


    s:='select id_estado as ''CODIGO'', nombre as ''NOMBRE'', porcentaje as ''%'', '
          +'color as ''COLOR'' from estados_cocina order by id_estado';
    PQueryADO(ModuloBD.qSS_QCocinaEstados,s,'o','');
    LlenaGrilla(St_Estados,ModuloBD.qSS_QCocinaEstados,[65,330,60,-1],[])
end;

procedure TFrmMantCocina.FormCreate(Sender: TObject);
Var
    s:string;
begin
    SeleccioneColor:=0;
    s:='select id_estado as ''CODIGO'', nombre as ''NOMBRE'', porcentaje as ''%'', '
          +'color as ''COLOR'' from estados_cocina order by id_estado';
    PQueryADO(ModuloBD.qSS_QCocinaEstados,s,'o','');
    LlenaGrilla(St_Estados,ModuloBD.qSS_QCocinaEstados,[65,330,60,-1],[])
end;

procedure TFrmMantCocina.St_EstadosClick(Sender: TObject);
begin
     if St_Estados.Cells[0,St_Estados.Row] <> '' then begin
           Txt_IdEstado.Text:=St_Estados.Cells[0,St_Estados.Row];
           Txt_Porcent.Text:=St_Estados.Cells[2,St_Estados.Row];
           Txt_Nombre.Text:=St_Estados.Cells[1,St_Estados.Row];
           Cb_Color.Selected:=StrToInt(St_Estados.Cells[3,St_Estados.Row]);
           SG_Muestra.RowColor[1]:=StrToInt(St_Estados.Cells[3,St_Estados.Row]);
           Sg_Muestra.colorsto[0,1]:=StrToInt(St_Estados.Cells[3,St_Estados.Row]);
           Sg_Muestra.Repaint;
           Sg_Muestra.SetFocus;
     end;
end;

procedure TFrmMantCocina.Bt_EliminaClick(Sender: TObject);
var
    s:string;
begin
    if Txt_IdEstado.Text <> '' then
        If application.messagebox('¿Esta seguro?','Borrar Estado Cocina.',MB_YESNO)=IDYES then begin
            s:='delete from estados_cocina where id_estado='+Txt_IdEstado.Text;
            PQueryADO(ModuloBD.qSS_QCocinaEstados,s,'e','');

            s:='select id_estado as ''CODIGO'', nombre as ''NOMBRE'', porcentaje as ''%'', '
                  +'color as ''COLOR'' from estados_cocina order by id_estado';
            PQueryADO(ModuloBD.qSS_QCocinaEstados,s,'o','');
            LlenaGrilla(St_Estados,ModuloBD.qSS_QCocinaEstados,[65,330,60,-1],[])
        end;
end;

procedure TFrmMantCocina.bt_nuevoClick(Sender: TObject);
begin
    SeleccioneColor:=0;
    Txt_Porcent.Text:='';
    Txt_NOmbre.Text:='';
    Txt_IdEstado.Text:='';

    Txt_Porcent.SetFocus;
end;

end.
