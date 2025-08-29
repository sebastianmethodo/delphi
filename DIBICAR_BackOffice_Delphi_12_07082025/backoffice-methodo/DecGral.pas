unit DecGral;

{
   Migrado a SQL SERVER
   21/10/2020
   by A.N.
}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   StdCtrls,quickrpt,Db;

type
  TDmGral = class(TDataModule)

  private
    { Private declarations }
  public
    { Public declarations }
  end;

Const
  categoria=0;
  producto=1;
  BtnAncho=80;
  BtnAlto=50;
  MAX_PRIVILEGIOS=500;
  //Constantes para privilegios
  CERRAR_MESA=1;
  ELIMINAR_PRODUCTO=2;
  TOMAR_MESA_AJENA=3;
  EDICIONFACTURA=107;
  EDICIONVALECONSUMO=108;
  EDICIONNOTAAJUSTE=109;
  EDICION_ORDEN_COMPRA=152;
  //FORMAS DE PAGO
  EFECTIVO=1;
  CHEQUE=2;
  TARJETA_CREDITO=3;
  ASCII=['A','B','C','D','E','F','G','H','I','J','K','L','M','N','Ñ','O','P','Q','R','S','T','U','V','W','X','Y','Z',
          'a','b','c','d','e','f','g','h','i','j','k','l','m','n','ñ','o','p','q','r','s','t','u','v','w','x','y','z'];
  TPEFECTIVO=1;
  TPCONPROPINA=2;
  TPSINPROPINA=3;
  TPEGRESO=4;
  TPDESCUENTO=5;
  TPPROPINA=6;


function StrCp(i,j:integer;str:string):Pchar;
procedure SetPrivilegioBO(User,Pass:String);
procedure LlenarCombo(Combo:TComboBox;table,campo:string);
Procedure SetIngRecetas ;
Procedure ShowReport(Rpt:TQuickRep);
function FnNextIdMov:Longint;
function FnNextIdMesa:Longint;

var
  DmGral: TDmGral;
  usuario,mesa: integer;
  MesaActiva,IdMesaActiva,Operador,Nivel_Operador,Invitados:integer;
  Privilegio_Operador:array[1..MAX_PRIVILEGIOS] of boolean;

implementation

uses Main, DmBD;

{$R *.DFM}

procedure LlenarCombo(Combo:TComboBox;table,campo:string);
begin
 with ModuloBD.qSS do
 begin
   sql.clear;
   sql.add('select * from '+table);
   open;
   while not eof do
   begin
     Combo.items.add(Fieldbyname(Campo).Asstring);
     Next;
   end;
   close
 end;
end;

Procedure SetIngRecetas ;
begin
  //Generación de tabla temporal de ingredientes
  with  ModuloBD.qSS1 do
  begin
    //Limpio tabla temporal de ingredientes
    sql.clear;
    sql.add('delete from Rec_Ing_Tmp');
    execsql;
    //--------------------------------------
    sql.clear;
    sql.add('Select * from receta_ingrediente order by id_subreceta');
    open;
    while not eof do
    begin
      if (fieldbyname('id_subreceta').asString <> '') then
      begin
        ModuloBD.qSS2.sql.clear;
        ModuloBD.qSS2.sql.add('Select * from subreceta_ingrediente where id_subreceta='+fieldbyname('id_subreceta').asString);
        ModuloBD.qSS2.open;
        while not ModuloBD.qSS2.eof do
        begin
          ModuloBD.qSS3.sql.clear;
          ModuloBD.qSS3.sql.add('insert into rec_ing_tmp (id_receta,id_articulo,cantidad,costo) values '
                   +'('+ Fieldbyname('id_receta').asString +','
                   + ModuloBD.qSS2.Fieldbyname('id_articulo').asString +','
                   + FloatToStr(Fieldbyname('cantidad').asFloat*ModuloBD.qSS2.Fieldbyname('cantidad').asFloat) +','
                   + ModuloBD.qSS2.Fieldbyname('Costo').asString +')'
                   );
          ModuloBD.qSS3.execsql;
          ModuloBD.qSS2.next;
        end;
      end
      else
      begin
        ModuloBD.qSS3.sql.clear;
        ModuloBD.qSS3.sql.add('insert into rec_ing_tmp (id_receta,id_articulo,cantidad,costo) values '
                 +'('+ Fieldbyname('id_receta').asString +','
                 + Fieldbyname('id_articulo').asString +','
                 + FloatToStr(Fieldbyname('cantidad').asFloat) +','
                 + Fieldbyname('Costo').asString +')'
                 );
        ModuloBD.qSS3.execsql;

      end;
      next;
     end;
    end;
end;
function StrCp(i,j:integer;str:string):Pchar;
var aux:array[0..10]of char;
    k,l:integer;
begin
    l:=0;

    for k:=0 to Strlen(pchar(str)) do
    begin
      if ((k>=i) and (k<=j)) then
      begin
        aux[l]:=str[k];
        l:=l+1;
      end;
    end;
    aux[l]:=#0;
    StrCp:=aux;
end;



Procedure ShowReport(Rpt:TQuickRep);
begin
 formatsettings.ShortDateformat:='dd-mm-yyyy';
 rpt.preview;
 formatsettings.ShortDateFormat:='mm/dd/yyyy';
end;

procedure SetPrivilegioBO(User,Pass:String);
var

   i, j : integer;

   Nom, PerfilO, s : string;

begin

   s := 'Select * From Operador where (Login='''+User+''') And (Clave='''+Pass+''')';

   ModuloBD.qSS.Close;
   ModuloBD.qSS.SQL.Clear;
   ModuloBD.qSS.SQL.Add(s);
   ModuloBD.qSS.Open;

   PerfilO:=ModuloBD.qSS.FieldByName('Id_Perfil').AsString;

   s := 'Select * From Perfil_Privilegio T,Privilegio R where (T.Id_Perfil='+PerfilO+') And (T.id_privilegio=R.id_privilegio) '
      + 'And (R.Menu>0) And (R.Menu<14) '
      + 'Order by Menu,R.Id_Privilegio';

   ModuloBD.qSS.Close;
   ModuloBD.qSS.SQL.Clear;
   ModuloBD.qSS.SQL.Add(s);
   ModuloBD.qSS.Open;

   while not(ModuloBD.qSS.Eof) do begin

      for i:=0 to 3 do

      for j:=0 to MainForm.MainMenu1.Items[i].Count-1 do begin

         if   MainForm.MainMenu1.Items[i].Items[j].Caption[1]='&'
         then Nom:=Copy(MainForm.MainMenu1.Items[i][j].Caption,2,Length(MainForm.MainMenu1.Items[i][j].Caption))
         else Nom:= MainForm.MainMenu1.Items[i][j].Caption;

         if   StrComp(Pchar(Nom),pchar(ModuloBD.qSS.FieldByName('Caption').AsString))=0
         then MainForm.MainMenu1.Items[i][j].Enabled:=True;


      end;

      ModuloBD.qSS.Next;

   end;

end;



function FnNextIdMov:Longint;
begin
  with ModuloBD.qSS3 do begin
    sql.Clear;
    sql.Add('Select Max(id_mov) as id_mov from MovArt');
    open;
    if (fieldbyname('id_mov').asInteger)>0 then
       FnNextidMov:=fieldbyname('id_mov').asInteger+1
    else
       FnNextidMov:=1;
  end;
end;

function FnNextIdMesa:Longint;
begin
  with ModuloBD.qSS do begin
    sql.Clear;
    sql.Add('Select Max(id_mesa) as Nmesas from Mesa');
    open;
    if (fieldbyname('NMesas').asInteger)>0 then
       FnNextidMesa:=fieldbyname('NMesas').asInteger+1
    else begin
      sql.Clear;
      sql.Add('Select Max(id_mesa) as Nmesas from MesaHist');
      open;
      FnNextidMesa:=fieldbyname('NMesas').asInteger+1;
    end;
  end;
end;

end.
