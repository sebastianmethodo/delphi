unit UFrmESubRecetas;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UFrmSubRecetas, StdCtrls, Buttons, Grids,DecGral, DBGrids, Db, SndKey32,shared,
  Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmESubRecetas = class(TFrmSubRecetas)
    FCreacion: TLabel;
    LblFCreacion: TLabel;
    LblFModificacion: TLabel;
    FModificacion: TLabel;
    IDReceta: TLabel;
    LidReceta: TLabel;
    GroupBox1: TGroupBox;
    procedure FormActivate(Sender: TObject);
    procedure EPrecioChange(Sender: TObject);
    procedure EPorcionesChange(Sender: TObject);
    procedure UnidadChange(Sender: TObject);
    procedure SgIngredientesKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure SgIngredientesSelectCell(Sender: TObject; Col, Row: Integer;
      var CanSelect: Boolean);
    procedure BtnSalirClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BtnAceptarClick(Sender: TObject);
    procedure HolaClick(Sender: TObject);
    procedure BtnAgregarClick(Sender: TObject);
    procedure SgIngredientesMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure BtnEliminarClick(Sender: TObject);
    procedure EPorcionesExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    SwOk:Boolean;
  end;

var
  FrmESubRecetas: TFrmESubRecetas;

procedure ActualizaTotales;

implementation

uses Main, UFrmMArticulos, DmBD, UFrmMSubRecetas;

{$R *.DFM}

procedure ActualizaTotales;
var
 i:integer;
 RCostoTotal, RCostoPorcion:Real;
begin
  RCostoTotal:=0;

  for i:=1 to FrmESubRecetas.sgingredientes.rowcount-1 do
  begin
    if FrmESubRecetas.sgingredientes.rows[i].strings[4] <> '' then
    RCostoTotal:=RCostoTotal+StrToFloat(FrmESubRecetas.sgingredientes.rows[i].strings[4]);
  end;
  RCostoPorcion:=RCostoTotal/StrToFloat(FrmESubRecetas.EPorciones.text);
  FrmESubRecetas.CostoPorcion.caption:=Format('%12.2f',[RCostoPorcion]);
  FrmESubRecetas.CostoTotal.caption:=Format('%12.2f',[RCostoTotal]);
end;

procedure TFrmESubRecetas.FormActivate(Sender: TObject);
var sg:TStringList;
begin
Sg := TStringList.Create;
  with sg do begin
        Add('Código');
        Add('Nombre');
        Add('Cantidad');
        Add('Unidad');
        Add('Total');
  end;
  sgingredientes.Rows[0]:=sg;
  sg.free;
  LlenarCombo(cbunidProd,'Unidad','Abrev');

  PQueryADO(modulobd.qSS,'SELECT abrev FROM unidad WHERE id_unidad ='''+eunidad.caption+'''','o','Editando Subreceta');
  CbUnidProd.itemindex:=CbUnidProd.items.indexof(modulobd.qSS.FieldByName('abrev').AsString);


  ActualizaTotales;
  if sgingredientes.RowCount > 2 then
    sgingredientes.row:=sgingredientes.row+1
  else
    sgingredientes.row:=1;
  SwOk:=False;
end;

procedure TFrmESubRecetas.EPrecioChange(Sender: TObject);
begin
ActualizaTotales;

end;

procedure TFrmESubRecetas.EPorcionesChange(Sender: TObject);
begin
  If trim(EPorciones.Text) <> '' then ActualizaTotales;
end;

procedure TFrmESubRecetas.UnidadChange(Sender: TObject);
Var costo,imp1,imp2:real;
    CantReceta,PrecioArtIni,InvXCompra,RecetaXInv:Real;
    Entero:Integer;
    SwEntero:Boolean;
    Largo:Integer;
    Cantidad:String;
    Numero,Code:Integer;
begin
    if sgingredientes.rows[sgingredientes.row].strings[2] = '' then
     exit; //Si no se ha ingresado cantidad
  Entero:=1;
  SwEntero:=True;
  Largo:=(Length(sgingredientes.rows[sgingredientes.row].strings[2]));
  while (Entero<=Largo) and SwEntero do
   begin
      Cantidad:=sgingredientes.rows[sgingredientes.row].strings[2][Entero];
      if (Cantidad <> '.') and (Cantidad <> ',') then
       begin
          Val(Cantidad,Numero,Code);
          if (Code <> 0) then
            SwEntero:=False
          else
            Inc(Entero);
       end
      else
        Inc(Entero);
   end;
   if SwEntero=False then
     begin
       ShowMessage('Ingrese sólo números');
       SgIngredientes.Col:=SgIngredientes.Col-1;
       sgingredientes.rows[sgingredientes.row].strings[2]:='';
       SgIngredientes.SetFocus;
     end
   else
    if (sgingredientes.rows[sgingredientes.row].strings[0] <> '')
        and (sgingredientes.rows[sgingredientes.row].strings[1] <> '') then
     begin
        CantReceta:=StrToFLoat(sgingredientes.rows[sgingredientes.row].strings[2]);
        with ModuloBD.qSS_QueryArt do
        begin
          sql.clear;
          sql.add(' select a.impuesto1,a.impuesto2,a.id_articulo, c.InvXCompra,c.RecetaXInv,c.invxutilizable, a.Precio from conversion_unid c, articulo a '
                  + ' where a.Id_articulo=c.Id_articulo '
                  + ' and a.id_articulo=' + sgingredientes.rows[sgingredientes.row].strings[0]);
          open;
          imp1:=Fieldbyname('impuesto1').AsFloat/100;
          imp2:=Fieldbyname('impuesto2').AsFloat/100;
          InvXCompra:=Fieldbyname('InvXCompra').AsFloat;
if USA_DESPERDICIO then
     if Fieldbyname('invxutilizable').AsFloat=0 Then
        RecetaXInv:=Fieldbyname('RecetaXInv').AsFloat
     Else
        RecetaXInv:=Fieldbyname('invxutilizable').AsFloat
Else
          RecetaXInv:=Fieldbyname('RecetaXInv').AsFloat;

          PrecioArtIni:=Fieldbyname('Precio').AsFloat;
          close;

          costo:=CantReceta*(PrecioArtIni)/(RecetaXInv);

          sgingredientes.rows[sgingredientes.row].strings[4]:=Format('%12.2f',[Costo]);
        end;
        ACtualizaTotales;
        if chkActivarCodigoBarra.Checked then begin
            sgingredientes.rowcount:=sgingredientes.rowcount+1;
            sgingredientes.row:=sgingredientes.row+1;
            SgIngredientes.col:=4;
            txtCodigo.SetFocus;
        end
        else begin
            SgIngredientes.col:=2;
            BtnAgregar.SetFocus;
        end;

     end;
end;

procedure TFrmESubRecetas.SgIngredientesKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
  Sw:Boolean;
  SwSub:Boolean;
  Sw2:Boolean;
  Code,I:Integer;
  Entero,Largo,Numero,ColAnt,RowAnt:Integer;
  SwEntero:Boolean;
  Cantidad,s:String;
  float:extended;
  errorresul:integer;
begin
   SwOk:=False;
   Sw:=False;
   SwSub:=False;
   Sw2:=False;
   if  (Key in [VK_TAB]) then
    begin
           if (sgingredientes.col=0) and (sgingredientes.rows[sgingredientes.row].strings[0]<>'') then
            begin
               Val(sgingredientes.rows[sgingredientes.row].strings[0],I,Code);
               if Code <> 0 then
                 begin
                   ShowMessage('Código debe ser Numérico');
                   sgingredientes.Col:=4;
                   sgingredientes.rows[sgingredientes.row].strings[0]:='';
                 end
               else
                begin
                   s:= 'select id_articulo,nombre  from articulo a '
                   + ' where'
                   + ' a.id_articulo=' + sgingredientes.rows[sgingredientes.row].strings[0];
                   PQueryADO(ModuloBD.qSS,s,'o','Edición Artículo:seleccionando max secuencia');
                   if not ModuloBD.qSS.eof then begin
                          sgingredientes.rows[sgingredientes.row].strings[1]:=
                          MOduloBd.qSS.FieldByName('nombre').AsString;
                          Sw:=True;
                          SwOk:=True;
                   end;
                   if Sw=True then
                     begin

                       s:= 'select c.id_unid_receta from conversion_unid c, articulo a '
                       + ' where a.Id_articulo=c.Id_articulo '
                       + ' and a.id_articulo=' + sgingredientes.rows[sgingredientes.row].strings[0] ;
                       PQueryADO(ModuloBD.qSS,s,'o','Edición Artículo:seleccionando max secuencia');
                       s:='select u.Abrev from Unidad u where u.Id_unidad ='+
                              ModuloBD.qSS.FieldByName('id_unid_receta').AsString;
                       PQueryADO(ModuloBD.qSS_QueryArt,s,'o','Edición Artículo:seleccionando max secuencia');

                       ModuloBD.qSS_QueryArt.open;
                       unidad.clear;
                       while not ModuloBD.qSS_QueryArt.eof do
                        begin
                         Unidad.items.add(ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').Asstring);
                         Unidad.text:=ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').Asstring;
                         sgingredientes.rows[sgingredientes.row].strings[3]:=ModuloBD.qSS_QueryArt.Fieldbyname('Abrev').Asstring;
                         ModuloBD.qSS_QueryArt.Next;
                        end;
                       ModuloBD.qSS_QueryArt.Close;
                     end;//if sw=true
                   SgIngredientes.col:=1;
                   SgIngredientes.SetFocus;
                end;//else if code <> 0 then
            end;// if (sgingredientes.col=0) then
       if (sgingredientes.col=1) and (sgingredientes.rows[sgingredientes.row].strings[1] <> '') then
        begin
           s:='select id_articulo,nombre  from articulo a '
             +'where a.nombre =''' + sgingredientes.rows[sgingredientes.row].strings[1]+'''';
           PQueryADO(ModuloBD.qSS,s,'o','Edición Artículo');
           if not MOduloBd.qSS.eof then begin
             sgingredientes.rows[sgingredientes.row].strings[0]:=MOduloBd.qSS.fieldByName('id_articulo').asstring;
             sgingredientes.rows[sgingredientes.row].strings[1]:=MOduloBd.qSS.fieldByName('nombre').asstring;

             s:= 'select c.id_unid_receta from conversion_unid c, articulo a '
               + 'where a.Id_articulo=c.Id_articulo '
               + 'and a.id_articulo=' + sgingredientes.rows[sgingredientes.row].strings[0] ;
             PQueryADO(ModuloBD.qSS,s,'o','Edición Artículo');
             s:= 'select u.Abrev from Unidad u where u.Id_unidad ='
               + ModuloBD.qSS.fieldbyname('id_unid_receta').asString;
             PQueryADO(ModuloBD.qSS_QueryArt,s,'o','Edición Artículo');
             sgingredientes.rows[sgingredientes.row].strings[3]:=ModuloBD.qSS_QueryArt.FieldByName('Abrev').asstring;
             exit;
           end;

           if (Sw=False) then
            begin
              SgIngredientes.Cells[4,Sgingredientes.Row]:='';
              FrmMArticulos.Epatron.text:= sgingredientes.rows[sgingredientes.row].strings[1];
              FrmMArticulos.RadioButton2.Checked:=True;

              FrmMArticulos.ShowModal;
              FrmMArticulos.Epatron.text:='';
            end;
           SgIngredientes.col:=1;
           SgIngredientes.SetFocus;
        end
       else
         if (sgingredientes.col=1) and (sgingredientes.rows[sgingredientes.row].strings[1] ='') then
          begin
            //SgIngredientes.Col:=0;
            SgIngredientes.Cells[4,Sgingredientes.Row]:='';
            FrmMArticulos.ShowModal;
            if sgingredientes.rows[sgingredientes.row].strings[1]<>'' then
              begin
                SgIngredientes.Col:=1;
                 SwOk:=True;
              end
            else
               SgIngredientes.Col:=0;
            SgIngredientes.SetFocus;
          end;
       if (sgingredientes.col=2) and (sgingredientes.rows[sgingredientes.row].strings[2] <> '') then
        begin
          //Validando punto flotante
          Entero:=1;
          SwEntero:=True;
          Largo:=(Length(sgingredientes.rows[sgingredientes.row].strings[2]));
          while (Entero<=Largo) and SwEntero do
           begin
              Cantidad:=sgingredientes.rows[sgingredientes.row].strings[2][Entero];
              if (Cantidad <> '.') {and (Cantidad <> ',')} then
               begin
                  Val(Cantidad,Numero,Code);
                  if (Code <> 0) then
                    SwEntero:=False
                  else
                    Inc(Entero);
               end
              else
                Inc(Entero);
           end;//while
           if SwEntero=False then
             begin
               ShowMessage('Ingrese sólo números y sin coma');
               SgIngredientes.Col:=1;
               sgingredientes.rows[sgingredientes.row].strings[2]:='';
               SgIngredientes.SetFocus;
             end
           else
              if (SwEntero) and (sgingredientes.rows[sgingredientes.row].strings[0] <> '')
              and (sgingredientes.rows[sgingredientes.row].strings[1] <> '') then
                    UnidadChange(Sender)
            else
              if (sgingredientes.rows[sgingredientes.row].strings[0]= '') then
                begin
                  ShowMessage('Ingrese Código');
                  SgIngredientes.Col:=0;
                  SgIngredientes.SetFocus;
                end
              else
                if (sgingredientes.rows[sgingredientes.row].strings[1]= '') then
                  begin
                    ShowMessage('Ingrese Nombre');
                    SgIngredientes.Col:=0;
                    SgIngredientes.SetFocus;
                  end;
        end
       else
        val(sgingredientes.rows[sgingredientes.row].strings[2], float, ErrorResul);

        if (sgingredientes.col=2)and(ErrorResul <> 0) then
                begin
                   ShowMessage('Error');
                   SgIngredientes.Col:=1;
                   SgIngredientes.SetFocus;
                end;

        if (sgingredientes.col=2)and(StrToFloat(sgingredientes.rows[sgingredientes.row].strings[2]) <= 0) then
                begin
                   ShowMessage('Error');
                   SgIngredientes.Col:=1;
                   SgIngredientes.SetFocus;
                end;


        if (sgingredientes.col=3) and (sgingredientes.rows[sgingredientes.row].strings[3]='') then
         begin
           ShowMessage('Ingrese Correctamente los Datos');
           sgingredientes.rows[sgingredientes.row].strings[0]:='';
           sgingredientes.rows[sgingredientes.row].strings[1]:='';
           sgingredientes.rows[sgingredientes.row].strings[2]:='';
           SgIngredientes.Col:=0;
           SgIngredientes.SetFocus;
         end;
        if (sgingredientes.col=2) and (sgingredientes.rows[sgingredientes.row].strings[3]='') then
         begin
           ShowMessage('Ingrese Correctamente los Datos');
           sgingredientes.rows[sgingredientes.row].strings[0]:='';
           sgingredientes.rows[sgingredientes.row].strings[1]:='';
           sgingredientes.rows[sgingredientes.row].strings[2]:='';
           SgIngredientes.Col:=0;
           SgIngredientes.SetFocus;
         end;
    end;//if ((Key in [VK_TAB]) then
end;


procedure TFrmESubRecetas.SgIngredientesSelectCell(Sender: TObject; Col,
  Row: Integer; var CanSelect: Boolean);
begin
  case Col of
  0: sgingredientes.options:=[goEditing,goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine,goTabs];
  1: sgingredientes.options:=[goEditing,goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine,goTabs];
  2: sgingredientes.options:=[goEditing,goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine,goTabs];
  3: begin
        sgingredientes.options:=[goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine,goTabs];
        if SwOk then
         FrmESubRecetas.UnidadChange(Sender);
      end;
  else
     sgingredientes.options:=[goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine,goTabs];
  end;


end;

procedure TFrmESubRecetas.BtnSalirClick(Sender: TObject);
begin
close;
FrmMsubrecetas.sgrid.enabled:=true;
end;

procedure TFrmESubRecetas.FormShow(Sender: TObject);
begin
 // inherited;
  _FrmESubRecetas:=true;
  
    //LLENO COMBO CON UNIDAD DE PRODUCCION
    if (FrmESubRecetas.eunidad.caption <> '') then
       with ModuloBD.qSS do
       begin
       SQL.clear;
       SQL.Add('select Abrev from Unidad where id_unidad='+FrmESubRecetas.eunidad.caption);
       open;
       FrmESubRecetas.CbUnidProd.itemindex:=FrmESubRecetas.CbUnidProd.items.indexof(Fieldbyname('Abrev').asString);
       end;
end;

procedure TFrmESubRecetas.BtnAceptarClick(Sender: TObject);
var
   i,id_receta,code:integer;
   FCreacion,FModificacion:String;
begin

      FormatSettings.ShortDateFormat:='YYYY-MM-DD';
      FormatSettings.DateSeparator := '-';

  If trim(enombre.text)='' then begin
    showmessage('Debe especificar el nombre de la SubReceta.');
    exit;
  end;

  If trim(sgIngredientes.Cells[0,1])='' then begin
    showmessage('Debe especificar al menos un articulo.');
    exit;
  end;

  if EUnidad.caption = '' then
  begin
       showmessage('Elija unidad de produccion');
       CbUnidProd.SetFocus
  end
  else
  begin
  FCreacion:=DateToStr(Date);
  FModificacion:=DateToStr(Date);
  if ((eNombre.text='')) then
    begin
      showmessage('Ingrese nombre Subreceta');
      enombre.setfocus;
      exit;
    end;
  if ((eporciones.text='') or (eporciones.text='0')) then
  begin
    showmessage('Ingrese Nº Porciones');
    eporciones.setfocus;
    exit;
  end;
  //VALIDA INGREDIENTES ANTES DE CONTINUAR
  if not IngredientesValidos(SGingredientes) then exit;

  with ModuloBD.qSS do
  begin
    SQL.clear;
    SQL.Add('update Subreceta set '
    + ' descripcion = ' + #39 + edescripcion.text + #39 +  ','
    + ' porciones= ' + eporciones.text + ','
    + ' FCreacion= ' + #39 + FCreacion  + #39 + ','
    + ' FModificacion= ' + #39 + FModificacion + #39 + ','
    + ' CostoPorcion= ' + CostoPorcion.Caption + ','
    + ' Precio= ' + '0' + ','
    + ' UnidProd= ' + EUnidad.Caption + ' where id_subreceta= ' + idReceta.caption
    );
    execsql;
    id_receta:=StrToInt(idReceta.caption);
    sql.Clear;
    SQL.Add('delete from subreceta_ingrediente where id_subreceta = '+ IntToStr(Id_receta));
    ExecSQL;
    for i:=1 to sgingredientes.RowCount-1 do
    begin
       SQL.clear;
       if (sgingredientes.Rows[i].strings[1] <> '') then
       begin
          SQL.Add('insert into Subreceta_ingrediente(Id_subreceta,id_articulo,cantidad,unidad,costo) values ('
                        +IntToStr(Id_receta)+','
                        +sgingredientes.Rows[i].strings[0]+','
                        +sgingredientes.Rows[i].strings[2]+','''
                        +sgingredientes.Rows[i].strings[3]+''','
                        +sgingredientes.Rows[i].strings[4]
                        +')');
          execsql;
       end;//if
       close;
    end;//for
  end;

modalresult:=1;
FrmMSubRecetas.qSS_QSub.Active:=true;
end;
end;


procedure TFrmESubRecetas.HolaClick(Sender: TObject);
begin
Application.HelpJump('subrecetas');
end;

procedure TFrmESubRecetas.BtnAgregarClick(Sender: TObject);
begin
  inherited;
  if (sgingredientes.rows[sgingredientes.row].strings[0]<>'') then
   begin

      sgingredientes.rowcount:=sgingredientes.rowcount+1;
      sgingredientes.row:=sgingredientes.row+1;
      SgIngredientes.col:=0;
      SgIngredientes.SetFocus;
   end;
end;

procedure TFrmESubRecetas.SgIngredientesMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  sgingredientes.col:=0;
end;

procedure TFrmESubRecetas.BtnEliminarClick(Sender: TObject);
var i:integer;
begin
    for i:= sgingredientes.row to sgingredientes.rowcount -1 do
     begin
          sgingredientes.rows[i]:=sgingredientes.rows[i+1];
     end;
    if SgIngredientes.RowCount > 2 then
        SgIngredientes.RowCount:=SgIngredientes.RowCount-1;
    ActualizaTotales;
    Sgingredientes.Col:=0;
    Sgingredientes.SetFocus;

end;

procedure TFrmESubRecetas.EPorcionesExit(Sender: TObject);
begin
  //inherited;

  If (trim(EPorciones.Text) = '') or (trim(EPorciones.Text) = '0') then begin
    Showmessage('El rendimiento debe ser mayor que cero.');
    EPorciones.Text:='1';
    ActualizaTotales;
    EPorciones.setfocus;
  end;

  If trim(EPorciones.Text) <> '' then


end;

procedure TFrmESubRecetas.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  _FrmESubRecetas:=false;
end;

procedure TFrmESubRecetas.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 // inherited;

end;

end.

