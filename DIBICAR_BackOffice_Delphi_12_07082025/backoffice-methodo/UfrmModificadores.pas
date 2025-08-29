unit UfrmModificadores;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Grids,  DB, DmBD, Shared, AdvObj, BaseGrid, AdvGrid, Data.Win.ADODB, AdvUtil,
  cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus,
  cxButtons;

type
  TFrmModificadores = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Txt_Nombre: TEdit;
    Label2: TLabel;
    Txt_minutos: TEdit;
    GroupBox2: TGroupBox;
    bt_nuevo: TcxButton;
    bt_graba: TcxButton;
    bt_elimina: TcxButton;
    bt_cancela: TcxButton;
    Txt_IdModificador: TEdit;
    Stg_Modificador: TAdvStringGrid;
    procedure bt_cancelaClick(Sender: TObject);
    procedure Txt_minutosKeyPress(Sender: TObject; var Key: Char);
    procedure bt_grabaClick(Sender: TObject);
    procedure bt_nuevoClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure LlenaGrilla(grilla:TAdvStringGrid; Query:TADOQuery;  medidas:array of integer; cols_derecha: array of integer);
    procedure Stg_ModificadorClick(Sender: TObject);
    procedure bt_eliminaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmModificadores: TFrmModificadores;

implementation

{$R *.dfm}

procedure TFrmModificadores.LlenaGrilla(grilla:TAdvStringGrid; Query:TADOQuery;  medidas:array of integer; cols_derecha: array of integer);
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


procedure TFrmModificadores.bt_cancelaClick(Sender: TObject);
begin
    Close;
end;

procedure TFrmModificadores.Txt_minutosKeyPress(Sender: TObject;
  var Key: Char);
begin
    If not (key in ['0'..'9',chr(8)]) then key:=chr(0);
end;

procedure TFrmModificadores.bt_grabaClick(Sender: TObject);
var
    s,IdModificador:string;
begin
    if Trim(Txt_Nombre.Text) = '' then begin
        ShowMessage('Debe ingresar el nombre');
        Exit;
    end;

    if Trim(Txt_Minutos.Text) = '' then begin
        ShowMessage('Debe ingresar los minutos de preparación');
        Exit;
    end;

    s:='select id_modificador, nombre from modificador where nombre = '''+Trim(Txt_Nombre.Text)+'''';
    PQueryADO(ModuloBD.qSS_QModificador,s,'o','');
    If ModuloBD.qSS_QModificador.FieldByName('nombre').AsString <> '' then begin
       IdModificador:=ModuloBD.qSS_QModificador.FieldByName('id_modificador').AsString;
       if MessageDlg('Modificador Existe. ¿desea actualizar?',mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
            s:='update modificador set tiempo_preparacion = '+Txt_Minutos.Text
                +' where id_modificador='+IdModificador;
            PQueryADO(ModuloBD.qSS_QModificador,s,'e','');
       end
    end
    else begin
          s:='insert into modificador (nombre, tiempo_preparacion) values ('
              +''''+Trim(Txt_Nombre.Text)+''','
              +Trim(Txt_Minutos.Text)+')';
          PQueryADO(ModuloBD.qSS_QModificador,s,'e','');
    end;

    s:='select id_modificador as ''CODIGO'', nombre as ''NOMBRE'', tiempo_preparacion as ''TIEMPO PREPARACION'''
          +' from modificador order by id_modificador';
    PQueryADO(ModuloBD.qSS_QModificador,s,'o','');
    LlenaGrilla(Stg_Modificador,ModuloBD.qSS_QModificador,[79,251,132],[]);
end;

procedure TFrmModificadores.bt_nuevoClick(Sender: TObject);
begin
    Txt_Nombre.Text:='';
    Txt_Minutos.Text:='';
    Txt_Nombre.SetFocus;
end;

procedure TFrmModificadores.FormCreate(Sender: TObject);
Var
    s:string;
begin
    s:='select id_modificador as ''CODIGO'', nombre as ''NOMBRE'', tiempo_preparacion as ''TIEMPO PREPARACION'''
          +' from modificador order by id_modificador';
    PQueryADO(ModuloBD.qSS_QModificador,s,'o','');
    LlenaGrilla(Stg_Modificador,ModuloBD.qSS_QModificador,[79,251,132],[])
end;

procedure TFrmModificadores.Stg_ModificadorClick(Sender: TObject);
begin
    if Stg_Modificador.Cells[0,Stg_Modificador.Row] <> '' then begin
           Txt_Nombre.Text:=Stg_Modificador.Cells[1,Stg_Modificador.Row];
           Txt_Minutos.Text:=Stg_Modificador.Cells[2,Stg_Modificador.Row];
           Txt_IdModificador.Text:=Stg_Modificador.Cells[0,Stg_Modificador.Row];
    end;
end;

procedure TFrmModificadores.bt_eliminaClick(Sender: TObject);
Var
    s:string;
begin
    if Trim(Txt_IdModificador.Text) <> '' then begin
        s:='select count(id_modificador) as cuantos from producto_modificador where id_modificador = '+Txt_IdModificador.Text;
        PQueryADO(ModuloBD.qSS_QModificador,s,'o','');

        If ModuloBD.qSS_QModificador.FieldByName('cuantos').AsInteger > 0 then begin
            ShowMessage('Imposible ELIMINAR. Este modificador tiene asoaciado PRODUCTOS.');
            Exit;
        end
        else begin
             s:='delete from modificador where id_modificador = '+Txt_IdModificador.Text;
             PQueryADO(ModuloBD.qSS_QModificador,s,'e','');
        end;

        s:='select id_modificador as ''CODIGO'', nombre as ''NOMBRE'', tiempo_preparacion as ''TIEMPO PREPARACION'''
             +' from modificador order by id_modificador';
        PQueryADO(ModuloBD.qSS_QModificador,s,'o','');
        LlenaGrilla(Stg_Modificador,ModuloBD.qSS_QModificador,[79,251,132],[]);
    end;
end;

end.
