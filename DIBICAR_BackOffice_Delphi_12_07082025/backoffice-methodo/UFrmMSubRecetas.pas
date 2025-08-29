unit UFrmMSubRecetas;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UFrmMtpl, Menus, Grids, StdCtrls, Buttons, ExtCtrls, DBGrids, Db,
  DecGral, shared, Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, cxButtons;

type
  TFrmMSubRecetas = class(TFrmMtpl)
    sgrid: TDBGrid;

    DataSource1: TDataSource;

    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    Ayuda1: TMenuItem;
    qSS_QSub: TADOQuery;
    qSS_QSubid_subreceta: TAutoIncField;
    qSS_QSubnombre: TWideStringField;
    qSS_QSubdescripcion: TWideStringField;
    qSS_QSubunidprod: TIntegerField;
    procedure FormActivate(Sender: TObject);
    procedure NuevoClick(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
    procedure sgridDblClick(Sender: TObject);
    procedure sgridKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure EditarClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure EPatronChange(Sender: TObject);
    procedure EPatronExit(Sender: TObject);
    procedure EPatronKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Ayuda1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMSubRecetas: TFrmMSubRecetas;

implementation

uses main, DmBD, UFrmSubRecetas, UReceta, UFrmERecetas, UFrmESubRecetas,
  UFrmConsumodirecto;

{$R *.DFM}

procedure TFrmMSubRecetas.FormActivate(Sender: TObject);
begin
  qSS_Qsub.close;
  qSS_qSub.Open;

end;

procedure TFrmMSubRecetas.NuevoClick(Sender: TObject);
begin
   FrmMSubRecetas.Hide;
   Application.CreateForm(TFrmSubRecetas, FrmSubRecetas);
   FrmSubRecetas.Showmodal;
   FrmSubRecetas.destroy;
   FrmMSubRecetas.show;

end;

procedure TFrmMSubRecetas.BtnSalirClick(Sender: TObject);
begin
 close;
end;

procedure TFrmMSubRecetas.sgridDblClick(Sender: TObject);
var aux:string;
cont,filaactual,j:Integer;
begin
   if qSS_QSub.RecordCount=0 then
   begin
     Application.MessageBox('¡Primero debe seleccionar la subreceta!','Error',
     MB_OK+MB_ICONEXCLAMATION);
     Exit;
   end;

   if (_FrmRecetas) then
   begin
    with FrmRecetas do
    begin
      sgingredientes.rows[sgingredientes.row].strings[1]:=sgrid.fields[0].asString;
      sgingredientes.rows[sgingredientes.row].strings[2]:=sgrid.fields[1].asString;
      /// VALIDO EL INGRESO POR NOMBRE
       FilaActual:=FrmRecetas.SgIngredientes.Row;
       cont:=0;
      For j:=1 to FrmRecetas.SgIngredientes.RowCount -1 do
         if (Trim(FrmRecetas.Sgingredientes.Rows[FilaActual].strings[1]) = Trim(FrmRecetas.Sgingredientes.Rows[j].strings[1]))
           and (Uppercase(FrmRecetas.Sgingredientes.Rows[j].strings[0])='R') then
            Cont:=Cont+1;

      if Cont > 1 then begin

                   ShowMessage('Esta Receta ya fue ingresada');
                   FrmRecetas.Sgingredientes.Rows[FilaActual].strings[1]:='';
                   FrmRecetas.Sgingredientes.Rows[FilaActual].strings[2]:='';
         Exit;
      end;

      if (sgingredientes.rows[sgingredientes.row].strings[0]='R') then
      begin
        ModuloBD.qSS_QueryArt.sql.clear;
        ModuloBD.qSS_QueryArt.sql.add('select UnidProd from SubReceta where id_subreceta='''+ sgrid.fields[0].asString+'''');
        ModuloBD.qSS_QueryArt.open;
        aux:=ModuloBD.qSS_QueryArt.fieldbyname('UnidProd').asstring;

        ModuloBD.qSS_QueryArt.sql.clear;
        ModuloBD.qSS_QueryArt.sql.add('select Abrev from Unidad where Id_unidad='''+aux+'''');
        ModuloBD.qSS_QueryArt.open;

        unidad.clear;
        while not ModuloBD.qSS_QueryArt.eof do
        begin
         Unidad.items.add(ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').Asstring);
         Unidad.text:=ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').Asstring;
         sgingredientes.rows[sgingredientes.row].strings[4]:=ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').Asstring;
         sgingredientes.rows[sgingredientes.row].strings[6]:=aux;
         ModuloBD.qSS_QueryArt.Next;
        end;
        //sgingredientes.rowcount:=sgingredientes.rowcount+1;
      end;
    end;
     FrmMSubRecetas.BtnSalirClick(sender);
   end
   else
    if (_FrmERecetas) then
      begin
       with FrmERecetas do
       begin
         sgingredientes.rows[sgingredientes.row].strings[1]:=sgrid.fields[0].asString;
         sgingredientes.rows[sgingredientes.row].strings[2]:=sgrid.fields[1].asString;
                 /// VALIDO EL INGRESO POR NOMBRE
       FilaActual:=FrmERecetas.SgIngredientes.Row;
       cont:=0;
      For j:=1 to FrmERecetas.SgIngredientes.RowCount -1 do
         if (Trim(FrmERecetas.Sgingredientes.Rows[FilaActual].strings[1]) = Trim(FrmERecetas.Sgingredientes.Rows[j].strings[1]))
           and (Uppercase(FrmRecetas.Sgingredientes.Rows[j].strings[0])='R') then
            Cont:=Cont+1;

      if Cont > 1 then begin

                   ShowMessage('Esta Receta ya fue ingresada');
                    FrmERecetas.Sgingredientes.Rows[FilaActual].strings[1]:='';
                    FrmERecetas.Sgingredientes.Rows[FilaActual].strings[2]:='';
         Exit;
      end;

         if (sgingredientes.rows[sgingredientes.row].strings[0]='R') then
         begin
           ModuloBD.qSS_QueryArt.sql.clear;
           ModuloBD.qSS_QueryArt.sql.add('select UnidProd from SubReceta where id_subreceta='''+sgrid.fields[0].asString+'''');
           ModuloBD.qSS_QueryArt.open;
           aux:=ModuloBD.qSS_QueryArt.fieldbyname('UnidProd').asstring;

           ModuloBD.qSS_QueryArt.sql.clear;
           ModuloBD.qSS_QueryArt.sql.add('select Abrev from Unidad where Id_unidad='''+aux+'''');
           ModuloBD.qSS_QueryArt.open;

           unidad.clear;
           while not ModuloBD.qSS_QueryArt.eof do
           begin
            Unidad.items.add(ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').Asstring);
            Unidad.text:=ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').Asstring;
            sgingredientes.rows[sgingredientes.row].strings[4]:=ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').Asstring;
            sgingredientes.rows[sgingredientes.row].strings[6]:=aux;

            ModuloBD.qSS_QueryArt.Next;
           end;
           //sgingredientes.rowcount:=sgingredientes.rowcount+1;
         end;
       end;
       FrmMSubRecetas.BtnSalirClick(sender);
   end
   else //edito la subreceta
     FrmMSubRecetas.EditarClick(sender);

end;

procedure TFrmMSubRecetas.sgridKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) then FrmMSubRecetas.sgridDblClick(sender);
end;

procedure TFrmMSubRecetas.EditarClick(Sender: TObject);
var
   receta:TstringList;
   i:integer;
   Costo,Cantidad:real;
begin
  if qSS_QSub.RecordCount=0 then
  begin
    Application.MessageBox('¡Primero debe seleccionar la subreceta!','Error',
    MB_OK+MB_ICONEXCLAMATION);
    Exit;
  end;

   if not TienePrivilegio(Operador,198) then begin
         Showmessage('Usted NO tiene privilegios para '+chr(13)
                    +'Editar SUB-RECETAS!!!');
         exit;
   end;

//  inherited;
  frmmsubrecetas.hide;
 // modalresult:=1;
  
  if (_FrmRecetas) then
  begin
       modalresult:=1;
       ModuloBD.qSS_QBusca.sql.Clear;

       If trim(qSS_QSubunidprod.AsString)<>'' then
         ModuloBD.qSS_QBusca.sql.Add('Select abrev from unidad where id_unidad='+ qSS_QSubunidprod.AsString)
       else
         ModuloBD.qSS_QBusca.sql.Add('Select abrev from unidad where id_unidad='+ qSS_QSubunidprod.AsString);

       ModuloBD.qSS_QBusca.open;
       FrmRecetas.SgIngredientes.Cells[4,FrmRecetas.SgIngredientes.row]:=ModuloBD.qSS_QBusca.fieldbyname('abrev').AsString;
       FrmRecetas.SgIngredientes.Cells[1,FrmRecetas.SgIngredientes.row]:=qSS_QSubid_subreceta.AsString;
       FrmRecetas.SgIngredientes.Cells[2,FrmRecetas.SgIngredientes.row]:=qSS_QSubnombre.AsString;
       if FrmRecetas.SgIngredientes.RowCount -1 = FrmRecetas.SgIngredientes.row then
          FrmRecetas.sgingredientes.rowcount:=FrmRecetas.sgingredientes.rowcount+1;
       FrmRecetas.SgIngredientes.col:=3;
  end
  else
  if (_FrmERecetas) then
  begin
       modalresult:=1;
       ModuloBD.qSS_QBusca.sql.Clear;
       ModuloBD.qSS_QBusca.sql.Add('Select abrev from unidad where id_unidad='
       + qSS_QSubunidprod.AsString);
       ModuloBD.qSS_QBusca.open;
       FrmeRecetas.SgIngredientes.Cells[4,FrmeRecetas.SgIngredientes.row]:=ModuloBD.qSS_QBusca.fieldbyname('abrev').AsString;
       FrmeRecetas.SgIngredientes.Cells[1,FrmeRecetas.SgIngredientes.row]:=qSS_QSubid_subreceta.AsString;
       FrmeRecetas.SgIngredientes.Cells[2,FrmeRecetas.SgIngredientes.row]:=qSS_QSubnombre.AsString;
       if FrmeRecetas.SgIngredientes.RowCount -1 = FrmeRecetas.SgIngredientes.row then
          FrmeRecetas.sgingredientes.rowcount:=FrmeRecetas.sgingredientes.rowcount+1;
       FrmeRecetas.SgIngredientes.col:=3;
  end
  else
  if (_FrmConsumodirecto) then
  begin
       modalresult:=1;
       ModuloBD.qSS_QBusca.sql.Clear;
       ModuloBD.qSS_QBusca.sql.Add('Select abrev from unidad where id_unidad='
       + qSS_QSubunidprod.AsString);
       ModuloBD.qSS_QBusca.open;
       FrmConsumodirecto.SgIngredientes.Cells[4,FrmConsumodirecto.SgIngredientes.row]:=ModuloBD.qSS_QBusca.fieldbyname('abrev').AsString;
       FrmConsumodirecto.SgIngredientes.Cells[1,FrmConsumodirecto.SgIngredientes.row]:=qSS_QSubid_subreceta.AsString;
       FrmConsumodirecto.SgIngredientes.Cells[2,FrmConsumodirecto.SgIngredientes.row]:=qSS_QSubnombre.AsString;
       if FrmConsumodirecto.SgIngredientes.RowCount -1 = FrmConsumodirecto.SgIngredientes.row then
          FrmConsumodirecto.sgingredientes.rowcount:=FrmConsumodirecto.sgingredientes.rowcount+1;
       FrmConsumodirecto.SgIngredientes.col:=2;
  end
  else
  begin
     Application.CreateForm(TFrmESubRecetas, FrmESubRecetas);
     i:=1;
     with ModuloBD.qSS_QueryRec do
     begin
       sql.clear;
       sql.add('select s.porciones,s.nombre as srnombre,s.descripcion,s.precio,s.UnidProd,s.Fcreacion,s.Fmodificacion,'
       +' a.id_articulo as id_articulo, a.nombre as anombre,i.cantidad, i.costo,i.unidad '
              +'from Subreceta_ingrediente i, articulo a, Subreceta s where i.Id_subreceta='
                       +sgrid.fields[0].asString
                       +' and i.Id_subreceta=s.Id_subreceta and i.id_articulo=a.id_articulo'
                       );
       open;
       FrmESubRecetas.enombre.text:=Fieldbyname('srnombre').asstring;
       FrmESubRecetas.enombre.enabled:=false;
       FrmESubrecetas.IDReceta.caption:=sgrid.fields[0].asString;
       FrmESubRecetas.edescripcion.text:=Fieldbyname('descripcion').asstring;
       FrmESubRecetas.eUnidad.caption:=Fieldbyname('UnidProd').asstring;

       PqueryADO(Modulobd.qSS,'SELECT nombre FROM unidad WHERE id_unidad='''+Fieldbyname('UnidProd').asstring+'''','o','modificando subreceta');
       FrmESubRecetas.CbUnidProd.Text:=moduloBD.qSS.fieldbyname('nombre').asstring;


       FrmESubRecetas.FCreacion.caption:=Fieldbyname('Fcreacion').asstring;
       FrmESubRecetas.FModificacion.caption:=Fieldbyname('FModificacion').asstring;
       FrmESubRecetas.ePorciones.text:=Fieldbyname('Porciones').asstring;
       while not eof do
       begin
          Costo:=FnCostoPromArtRec(Fieldbyname('id_articulo').asinteger);
          Cantidad:=Fieldbyname('cantidad').asFloat;
          Receta := TStringList.Create;
          with receta do begin
            Add(Fieldbyname('id_articulo').asstring);
            Add(Fieldbyname('anombre').asstring);
            Add(Fieldbyname('cantidad').asstring);
            Add(Fieldbyname('unidad').asstring);
            Add(Format('%12.2f',[Costo*cantidad]));
          end;

          FrmESubRecetas.sgingredientes.Rows[i]:=receta;

          FrmESubRecetas.sgingredientes.RowCount:=FrmESubRecetas.sgingredientes.RowCount+1;
          FrmESubRecetas.sgingredientes.row:=FrmESubRecetas.sgingredientes.row+1;
          receta.free;
          i:=i+1;
          Next;
       end;

       if FrmESubRecetas.sgingredientes.RowCount > 2 then
       begin
         FrmESubRecetas.sgingredientes.RowCount:=FrmESubRecetas.sgingredientes.RowCount-1;
         FrmESubRecetas.sgingredientes.row:=FrmESubRecetas.sgingredientes.row-1;
       end;
       FrmESubRecetas.ShowModal;
       FrmESubRecetas.destroy;

     end;
   end; //else

   frmmsubrecetas.show;
end;
//end;

procedure TFrmMSubRecetas.BorrarClick(Sender: TObject);
begin
  inherited;

  if qSS_QSub.RecordCount=0 then
   begin
     Application.MessageBox('¡Primero debe seleccionar la subreceta!','Error',
     MB_OK+MB_ICONEXCLAMATION);
     Exit;
   end;

  if MessageDlg('¿Borrar subreceta y sus ingredientes ?',mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
       ModuloBD.qSS_QBorra.sql.Clear;
       ModuloBD.qSS_QBorra.sql.Add('delete from subreceta_ingrediente where id_Subreceta = '
       + qSS_QSub.fieldbyname('id_subreceta').asstring);
       ModuloBD.qSS_QBorra.ExecSQL;
       ModuloBD.qSS_QBorra.sql.Clear;
       ModuloBD.qSS_QBorra.sql.Add('delete from subreceta where id_Subreceta = '
       + qSS_QSub.fieldbyname('id_subreceta').asstring);
       ModuloBD.qSS_QBorra.ExecSQL;
       qSS_QSub.close;
       qSS_QSub.open;
  end;
end;



procedure TFrmMSubRecetas.RadioButton2Click(Sender: TObject);
begin
  inherited;
  qSS_QSub.sql.Clear;
  qSS_QSub.sql.Add('select id_subreceta,nombre,descripcion,unidprod   from SubReceta order by nombre');
  qSS_QSub.open;
end;

procedure TFrmMSubRecetas.RadioButton1Click(Sender: TObject);
begin
  inherited;
  qSS_QSub.sql.Clear;
  qSS_QSub.sql.Add('select id_subreceta,nombre,descripcion,unidprod from SubReceta order by id_subreceta');
  qSS_QSub.open;
end;

procedure TFrmMSubRecetas.EPatronChange(Sender: TObject);
var
  s:string;
begin
  inherited;
  s:='select id_subreceta,nombre,descripcion ,unidprod from SubReceta '
      +' WHERE nombre LIKE ''%'+EPatron.Text+'%'' order by nombre';
  qSS_QSub.SQL.Clear;
  qSS_QSub.SQL.Add(s);
  qSS_QSub.Open;
  sgrid.Refresh;

end;

procedure TFrmMSubRecetas.EPatronExit(Sender: TObject);
begin
  inherited;
    if EPatron.Text ='' then
     qSS_QSub.Filter:='';
end;

procedure TFrmMSubRecetas.EPatronKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
     sgrid.SetFocus;

end;


procedure TFrmMSubRecetas.Ayuda1Click(Sender: TObject);
begin
Application.HelpJump('ejemplo');
end;

end.
