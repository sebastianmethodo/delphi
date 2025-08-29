unit UFrmPeriodicidadArticulos;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DBCtrls, ExtCtrls, DB, Grids, DBGrids,
  Shared, AdvObj, BaseGrid, AdvGrid, Data.Win.ADODB, AdvUtil, cxGraphics,
  dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmPeriodicidadArticulos = class(TForm)
    Button1: TcxButton;
    Button2: TcxButton;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    rdb_AllArt: TRadioButton;
    rdb_GrpArt: TRadioButton;
    Label1: TLabel;
    Txt_busca: TEdit;
    Button3: TcxButton;
    Button4: TcxButton;
    GroupBox3: TGroupBox;
    rdb_diario: TRadioButton;
    rdb_semanal: TRadioButton;
    rdb_mensual: TRadioButton;
    pnl_semanal: TPanel;
    Label2: TLabel;
    pnl_mensual: TPanel;
    Label3: TLabel;
    cbx_numdia: TComboBox;
    DataSource1: TDataSource;
    DataSource2: TDataSource;
    cbx_GrpArt: TDBLookupComboBox;
    DBGrid1: TDBGrid;
    chk_lu: TCheckBox;
    chk_ma: TCheckBox;
    chk_mie: TCheckBox;
    chk_jue: TCheckBox;
    chk_vie: TCheckBox;
    chk_sab: TCheckBox;
    chk_dmg: TCheckBox;
    gr_art: TAdvStringGrid;
    Button5: TcxButton;
    qSS_Query1: TADOQuery;
    qSS_Query2: TADOQuery;
    qSS_Art_inventario: TADOQuery;
    procedure Button2Click(Sender: TObject);
    procedure rdb_diarioClick(Sender: TObject);
    procedure rdb_semanalClick(Sender: TObject);
    procedure rdb_mensualClick(Sender: TObject);
    procedure rdb_AllArtClick(Sender: TObject);
    procedure rdb_GrpArtClick(Sender: TObject);
    procedure Txt_buscaChange(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure LimpiaGrilla;
    procedure Button4Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure gr_artClick(Sender: TObject);
    procedure llenacasilla;
    procedure Button5Click(Sender: TObject);
    procedure gr_artDblClickCell(Sender: TObject; ARow, ACol: Integer);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmPeriodicidadArticulos: TFrmPeriodicidadArticulos;

implementation

uses DmBD, UFrmMinventarioParcial;

{$R *.dfm}
Var
 j:integer;

procedure TFrmPeriodicidadArticulos.LimpiaGrilla;
var
  i:integer;
begin
  For i:= 1 to gr_art.RowCount do begin
    gr_art.Rows[i].Clear;
  end;
  gr_art .RowCount:=2;
end;

procedure TFrmPeriodicidadArticulos.Button2Click(Sender: TObject);
begin
    close;
end;

procedure TFrmPeriodicidadArticulos.rdb_diarioClick(Sender: TObject);
begin
    if rdb_diario.Checked then begin
        pnl_semanal.Visible:=False;
        pnl_mensual.Visible:=False;
    end;
end;

procedure TFrmPeriodicidadArticulos.rdb_semanalClick(Sender: TObject);
begin

    llenacasilla;
    if rdb_semanal.Checked then begin
        pnl_semanal.Visible:=True;
        pnl_mensual.Visible:=False;
    end;
end;

procedure TFrmPeriodicidadArticulos.rdb_mensualClick(Sender: TObject);
begin
    if rdb_mensual.Checked then begin
        pnl_semanal.Visible:=False;
        pnl_mensual.Visible:=True;
    end;
end;

procedure TFrmPeriodicidadArticulos.rdb_AllArtClick(Sender: TObject);
begin
    if rdb_AllArt.Checked then begin
        qSS_Query1.Active:=True;
        qSS_Query2.Active:=False;
        dbgrid1.Refresh;
    end;
end;

procedure TFrmPeriodicidadArticulos.rdb_GrpArtClick(Sender: TObject);
begin
    if rdb_GrpArt.Checked then begin
        qSS_Query1.Active:=False;
        qSS_Query2.Active:=True;
    end;
end;

procedure TFrmPeriodicidadArticulos.Txt_buscaChange(Sender: TObject);
var
    s:string;
begin
    if Txt_busca.Text <> '' then begin
        s:='select id_articulo, nombre from articulo '
            +' where activo=1 and nombre like ''%'+Txt_busca.Text+'%'' '
            +' order by nombre';
        qSS_Query1.Active:=True;
        qSS_Query1.Close;
        qSS_Query1.SQL.Clear;
        qSS_Query1.SQL.Add(s);
        qSS_Query1.Open;
        dbgrid1.Refresh;
    end;
end;

procedure TFrmPeriodicidadArticulos.Button3Click(Sender: TObject);
var
    fila:TStringList;
    i,maxfilaart,MaxFila,cont,FilaActual:integer;
    s,art:string;
begin
 if rdb_GrpArt.Checked=False then
  begin
     if rdb_AllArt.Checked=False then
      begin
       ShowMessage('Debe Seleccionar un Grupo Articulos y/o Algun Articulo....!!');
                        exit;
      end;
  end;

 if rdb_GrpArt.Checked then begin
       maxfilaart:=0;
    if cbx_GrpArt.Text='' then
      begin
           ShowMessage('Debe Seleccionar un Grupo Articulos.....!!');
                        exit;
      end;

  end
  else
  begin
     art:=dbgrid1.Fields[0].AsString;
     maxfilaart:=gr_art.RowCount;
    end;

     while maxfilaart>=1  do
         begin
            if gr_art.Rows[maxfilaart].Strings[0]=art then
             begin
                      ShowMessage('El Artículo '+gr_art.Rows[maxfilaart].Strings[1]+' , ya fue asignado en el'+chr(13)
                            +'Listado de periocidad...!!');
                        exit;
             end;
            maxfilaart:=maxfilaart-1;
         end;

    if rdb_AllArt.Checked then begin
        MaxFila:=gr_art.RowCount - 1;
        fila := TStringList.Create;
        with fila do begin
            Add(dbgrid1.Fields[0].AsString);
            Add(dbgrid1.Fields[1].AsString);
        end;
        gr_art.Rows[MaxFila]:=fila;
        gr_art.RowCount:=gr_art.RowCount+1;
        fila.Free;

    end;

    if rdb_GrpArt.Checked then begin
        LimpiaGrilla;
        s:='select id_articulo, nombre from articulo where activo=1 and id_grupo='+IntToStr(cbx_GrpArt.KeyValue);
        PQueryADO(ModuloBD.qSS,s,'o','');
        MaxFila:=1;
        while not ModuloBD.qSS.Eof do begin
            fila := TStringList.Create;
            with fila do begin
                Add(ModuloBD.qSS.FieldByName('id_articulo').AsString);
                Add(ModuloBD.qSS.FieldByName('nombre').AsString);
            end;
            gr_art.Rows[MaxFila]:=fila;
            gr_art.RowCount:=gr_art.RowCount+1;
            fila.Free;

            MaxFila:=MaxFila + 1;
            ModuloBD.qSS.Next;
        end;
    end;

if j<1 then
  begin
    llenacasilla;
    j:=j+1;
  end
 Else
  begin
   chk_dmg.Checked:=False;
   chk_lu.Checked:=False;
   chk_ma.Checked:=False;
   chk_mie.Checked:=False;
   chk_jue.Checked:=False;
   chk_vie.Checked:=False;
   chk_sab.Checked:=False;
   rdb_diario.Checked:=False;
   rdb_mensual.Checked:=False;
   rdb_semanal.Checked:=False;
   pnl_semanal.Visible:=False;
  end;
end;

procedure TFrmPeriodicidadArticulos.Button4Click(Sender: TObject);
var
    fila:TStringList;
    i,MaxFila:integer;
    s:string;
begin
        LimpiaGrilla;
        s:='select id_articulo, nombre from articulo where activo=1';
        PQueryADO(ModuloBD.qSS,s,'o','');
        MaxFila:=1;
        while not ModuloBD.qSS.Eof do begin
            fila := TStringList.Create;
            with fila do begin
                Add(ModuloBD.qSS.FieldByName('id_articulo').AsString);
                Add(ModuloBD.qSS.FieldByName('nombre').AsString);
            end;
            gr_art.Rows[MaxFila]:=fila;
            gr_art.RowCount:=gr_art.RowCount+1;
            fila.Free;

            MaxFila:=MaxFila + 1;
            ModuloBD.qSS.Next;
        end;
end;

procedure TFrmPeriodicidadArticulos.Button5Click(Sender: TObject);
var
idxpro,indice,i: integer;
fila:TStringList;
begin

  gr_art.Rows[gr_art.Row].Clear;
  i:=gr_art.RowCount-1;
  idxpro:=i;

  for i:=gr_art.Row to gr_art.RowCount do //Recorro desde la fila selccionada
    begin
          gr_art.Rows[i]:=gr_art.Rows[i+1];//Copia en la fila de arriba la fila de abajo
    end;
gr_art.RowCount:=gr_art.RowCount-1;
end;

procedure TFrmPeriodicidadArticulos.FormCreate(Sender: TObject);
begin
    gr_art.ColWidths[0]:=0;
    gr_art.Cells[1,0]:='NOMBRE';
    j:=0;
end;

procedure TFrmPeriodicidadArticulos.gr_artClick(Sender: TObject);
begin
   llenacasilla;
End;

procedure TFrmPeriodicidadArticulos.gr_artDblClickCell(Sender: TObject; ARow,
  ACol: Integer);
var
idxpro,indice,i: integer;
fila:TStringList;
begin
  gr_art.Rows[gr_art.Row].Clear;
  i:=gr_art.RowCount-1;
  idxpro:=i;

  for i:=gr_art.Row to gr_art.RowCount do //Recorro desde la fila selccionada
    begin
          gr_art.Rows[i]:=gr_art.Rows[i+1];//Copia en la fila de arriba la fila de abajo
    end;
gr_art.RowCount:=gr_art.RowCount-1;
end;

procedure TFrmPeriodicidadArticulos.Button1Click(Sender: TObject);
var
    s,tipo_inventario,lapso:string;
    i,j:integer;
    ArregloDias:array [0..6] of integer;
    SeleccionoDias:Boolean;
begin

    for i:=0 to 6 do
      ArregloDias[i]:=0;

    if rdb_diario.Checked then begin
        tipo_inventario:='1';
        lapso:='0';
    end
    else if rdb_semanal.Checked then begin
           tipo_inventario:='2';

           SeleccionoDias:=False;

           if chk_lu.Checked then begin
              ArregloDias[0]:=2;
              SeleccionoDias:=True;
           end;

           if chk_ma.Checked then begin
              ArregloDias[1]:=3;
              SeleccionoDias:=True;
           end;

           if chk_mie.Checked then begin
              ArregloDias[2]:=4;
              SeleccionoDias:=True;
           end;

           if chk_jue.Checked then begin
              ArregloDias[3]:=5;
              SeleccionoDias:=True;
           end;

           if chk_vie.Checked then begin
              ArregloDias[4]:=6;
              SeleccionoDias:=True;
           end;

           if chk_sab.Checked then begin
              ArregloDias[5]:=7;
              SeleccionoDias:=True;
           end;

           if chk_dmg.Checked then begin
              ArregloDias[6]:=1;
              SeleccionoDias:=True;
           end;

           if NOT(SeleccionoDias) then begin
               ShowMessage('Debe seleccionar al menos un día');
               Exit;
           end;
    end
    else if rdb_mensual.Checked then begin
           tipo_inventario:='3';

           if cbx_numdia.Text = '' then begin
               ShowMessage('Debe seleccionar el número del día del mes');
               Exit;
           end;
           lapso:=cbx_numdia.Text;
    end;


     if tipo_inventario='' then
    begin
     showmessage ('Debe seleccionar al menos 1 peridocidad de inventario');
     exit;
    end;


   for i:=1 to gr_art.RowCount-1 do
       if gr_art.Rows[i].Strings[0] <> '' then begin
        s:='delete from articulo_inventario where id_articulo='''+gr_art.Rows[i].Strings[0]+''' and '
        +'tipo_inventario='''+tipo_inventario+'''';
          qSS_Art_inventario.Close;
          qSS_Art_inventario.SQL.Clear;
          qSS_Art_inventario.SQL.Add(s);
          qSS_Art_inventario.ExecSQL;

         if tipo_inventario='2' then
           begin
             s:='delete from articulo_inventario where id_articulo='''+gr_art.Rows[i].Strings[0]+''' and '
             +'tipo_inventario=1';
             qSS_Art_inventario.Close;
             qSS_Art_inventario.SQL.Clear;
             qSS_Art_inventario.SQL.Add(s);
             qSS_Art_inventario.ExecSQL;
            end
           Else if tipo_inventario='1' then
            begin
             s:='delete from articulo_inventario where id_articulo='''+gr_art.Rows[i].Strings[0]+''' and '
             +'tipo_inventario=2';
             qSS_Art_inventario.Close;
             qSS_Art_inventario.SQL.Clear;
             qSS_Art_inventario.SQL.Add(s);
             qSS_Art_inventario.ExecSQL;

            end;
        end;

   for i:=1 to gr_art.RowCount-1 do
       if gr_art.Rows[i].Strings[0] <> '' then begin
           if tipo_inventario = '2' then begin
               for j:=0 to 6 do
                  if ArregloDias[j] <> 0 then begin
                       s:='insert into articulo_inventario (id_articulo,tipo_inventario,lapso) values ('
                              +gr_art.Rows[i].Strings[0]+','
                              +tipo_inventario+','
                              +IntToStr(ArregloDias[j])+')';
                       PQueryADO(ModuloBD.qSS,s,'e','');
                  end;
           end
           else begin
                 s:='insert into articulo_inventario (id_articulo,tipo_inventario,lapso) values ('
                        +gr_art.Rows[i].Strings[0]+','
                        +tipo_inventario+','
                        +lapso+')';
                 PQueryADO(ModuloBD.qSS,s,'e','');
           end;
       end;

    FrmMinventarioParcial.qSS_qInvParcial.Close;
    FrmMinventarioParcial.qSS_qInvParcial.Open;
    Close;
end;

procedure TFrmPeriodicidadArticulos.Llenacasilla;
Var
 s,id_art,nombre_art,semanal:string;
 dia_art,i:integer;
begin
   id_Art:='';
   nombre_art:='';
   chk_dmg.Checked:=False;
   chk_lu.Checked:=False;
   chk_ma.Checked:=False;
   chk_mie.Checked:=False;
   chk_jue.Checked:=False;
   chk_vie.Checked:=False;
   chk_sab.Checked:=False;

   if rdb_semanal.Checked=True then
         semanal:='and tipo_inventario=''2''';

  id_art:=gr_art.Cells[0,gr_art.Row];
  nombre_art:=gr_art.Cells[1,gr_art.Row];

  s:='Select tipo_inventario,id_articulo,lapso from articulo_inventario where id_Articulo='''+id_art+''' '+semanal+'';
  qSS_Art_inventario.Close;
  qSS_Art_inventario.SQL.Clear;
  qSS_Art_inventario.SQL.Add(s);
  qSS_Art_inventario.Open;

  if qSS_Art_inventario.FieldByName('tipo_inventario').AsString='2' then
    Begin
      rdb_semanal.Checked:=True;
      rdb_mensual.Checked:=False;
      rdb_diario.Checked:=false;

      while qSS_Art_inventario.Eof=False do
         Begin
           dia_art:=Strtoint(qSS_Art_inventario.FieldByName('lapso').AsString);

            case dia_art of
               1:Begin
                  chk_dmg.Checked:=True
                 End;
               2:Begin
                  chk_lu.Checked:=True
                 End;
               3:Begin
                  chk_ma.Checked:=True
                 End;
               4:Begin
                  chk_mie.Checked:=True
                 End;
               5:Begin
                  chk_jue.Checked:=True
                 End;
               6:Begin
                  chk_vie.Checked:=True
                 End;
               7:Begin
                  chk_sab.Checked:=True
                 End;
              end;
           qSS_Art_inventario.Next;
        End;
     End;

   if qSS_Art_inventario.FieldByName('tipo_inventario').AsString='1' then
    Begin
      rdb_semanal.Checked:=False;
      rdb_mensual.Checked:=False;
      rdb_diario.Checked:=True;
     End;

   if qSS_Art_inventario.FieldByName('tipo_inventario').AsString='3' then
    Begin
      rdb_semanal.Checked:=False;
      rdb_mensual.Checked:=True;
      rdb_diario.Checked:=false;
     End;
End;
end.
