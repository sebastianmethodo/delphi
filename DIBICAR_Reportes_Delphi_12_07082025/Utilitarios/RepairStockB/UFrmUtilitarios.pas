unit UFrmUtilitarios;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, StdCtrls, ComCtrls, Buttons, ExtCtrls, dmbd;

type
  TFrmUtilitarios = class(TForm)
    RepairStock: TButton;
    FamiliaVenta: TButton;
    pbar: TProgressBar;
    CIngBodega: TButton;
    VentaHist: TButton;
    Button2: TButton;
    BitBtn1: TBitBtn;
    Button3: TButton;
    Button4: TButton;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    check: TCheckBox;
    CUnidad: TButton;
    SBodega: TButton;
    SBodegaart: TButton;
    GroupBox1: TGroupBox;
    Button12: TButton;
    id_familia: TEdit;
    Label3: TLabel;
    Button13: TButton;
    Panel1: TPanel;
    art: TEdit;
    Label2: TLabel;
    Detmovart_art: TButton;
    Panel2: TPanel;
    Label1: TLabel;
    eid_mov: TEdit;
    fid_mov: TEdit;
    DetMovArt_Mov: TButton;
    Buttonprod: TButton;
    Panel3: TPanel;
    idp: TEdit;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    sport: TButton;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    bt_recalcula_receta: TButton;
    txt_id_receta: TEdit;
    chk_actualiza_receta: TCheckBox;
    Label7: TLabel;
    procedure BitBtn1Click(Sender: TObject);
    procedure checkClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;
type cuenta=record
  id_mesa,consumo,descuento,fpago,pedido:real;
end;
var
  FrmUtilitarios: TFrmUtilitarios;
  Ctas:array[1..10000] of cuenta;

Function FnCostoActualArtparcial(id_articulo,id_mov:integer):real;
function N2BD(number:real):string;
Procedure Stock_bodegaArt(id_articulo:integer);
Procedure DetmovartArt(id_articulo,id_movi,id_movf:integer);
Procedure DetmovartArtStock(id_articulo,id_movi,id_movf:integer);
Procedure DetmovartenStock(id_articulo,id_movi,id_movf:integer);
procedure ActualizarCostoReceta(id_receta:string);

const
  BDPARADOX=1;
  BDMYSQL=2;
  CPM=1;
  CPP=2;
  CLIFO=3;
  TMA_CIERRE=0;
  TMA_FACTURA=1;
  TMA_GUIA=4;
  TMA_PRODUCCION=21;
  TMA_REBAJE=10;
  TMA_CONSUMO_DIRECTO=3;
  TMA_REBAJE_INVENTARIO=10;
  TRANSFERENCIA=2;
  //GENERALES
  NOTA_CREDITO=0;
  NOTA_DEBITO=1;
  NOTA_AJUSTE=8;
  //SUBCLASIFICACIONES
  NOTA_CREDITO_CANT=5;
  NOTA_CREDITO_PREC=6;
  NOTA_DEBITO_CANT=11;
  NOTA_DEBITO_PREC=7;
  NOTA_AJUSTE_CANT=8;
  NOTA_AJUSTE_PREC=12;

implementation

uses shared;

{$R *.DFM}

procedure TFrmUtilitarios.BitBtn1Click(Sender: TObject);
begin
Application.Terminate;
end;

procedure TFrmUtilitarios.checkClick(Sender: TObject);
begin
desde.enabled:=check.Checked;
hasta.enabled:=check.Checked;
end;

function N2BD(number:real):string;
begin
  n2bd:=Format('%12.2f',[number]);
end;

Procedure Stock_bodegaArt(id_articulo:integer);
var
  s,nart,fId_mov:string;
  Id_movCp:integer;
begin//STOCK_BODEGA
    FormatSettings.decimalseparator:='.';

   ModuloBD.qSS_Source.sql.clear;
   ModuloBD.qSS_Source.sql.add('update Stock_bodega set cantidad=0, subida_cloud=0 where id_articulo='
         +IntToStr(id_articulo));
   ModuloBD.qSS_Source.execsql;

   s:='select id_mov from movart where tipo=0';
   PQueryADO(ModuloBD.qSS_Source,s,'o','Edición Artículo:seleccionando max secuencia');

   fid_mov:='';
   if not ModuloBD.qSS_Source.Eof then begin
     ModuloBD.qSS_Source.Last;
     Id_movCp:=ModuloBD.qSS_Source.fieldbyname('id_mov').asinteger;
     fid_mov:= ' and id_mov>='+ IntToStr(id_movcp)+' ';
   end;

   ModuloBD.qSS_Source.sql.clear;
   ModuloBD.qSS_Source.sql.add('select MAX(id_mov) id_mov,id_articulo,id_bodega from detmovart '
   +' where id_articulo='+IntToStr(id_articulo)
   + fid_mov
   +' group by id_articulo,id_bodega');
   ModuloBD.qSS_Source.open;
   while not ModuloBD.qSS_Source.eof do begin
      ModuloBD.qSS_Stock.sql.clear;
      ModuloBD.SS_Query1.sql.clear;
      ModuloBD.SS_Query1.sql.add('select saldo from detmovart where id_mov='
      +ModuloBD.qSS_Source.fieldbyname('id_mov').asstring
      +' and id_articulo='+ModuloBD.qSS_Source.fieldbyname('id_articulo').asstring
      +' and id_bodega='+ModuloBD.qSS_Source.fieldbyname('id_bodega').asstring
      );
      ModuloBD.SS_Query1.open;
      ModuloBD.SS_Query1.Last;

      s:='select * from stock_bodega where id_bodega='+ModuloBD.qSS_Source.fieldbyname('id_bodega').asstring
       +' and id_articulo='+ModuloBD.qSS_Source.fieldbyname('id_articulo').asstring;
      PQueryADO(ModuloBD.qSS_Stock,s,'o','PTransferArtBodega');
      if not (ModuloBD.qSS_Stock.eof) then begin
        s:='update stock_bodega set cantidad='+ ModuloBD.SS_Query1.fieldbyname('saldo').asString+', subida_cloud=0 '
        +' where id_articulo='+ModuloBD.qSS_Source.fieldbyname('id_articulo').asstring
        +' and id_bodega='+ModuloBD.qSS_Source.fieldbyname('id_bodega').asstring
        ;
        PQueryADO(ModuloBD.qSS_Stock,s,'e','PTransferArtBodega');
    end else begin
         if trim(ModuloBD.qSS_Source.fieldbyname('id_bodega').asstring)<>'0' then begin
           s:='select * from articulo where id_articulo='+   ModuloBD.qSS_Source.fieldbyname('id_articulo').asstring;
           PQueryADO(ModuloBD.qSS_Stock,s,'o','PTransferArtBodega');
           nart:=ModuloBD.qSS_Stock.fieldbyname('nombre').asString;
           s:='insert into Stock_bodega (id_bodega,id_articulo,nombre,cantidad)'
              +' values ('
              + ModuloBD.qSS_Source.fieldbyname('id_bodega').asstring+','
              + ModuloBD.qSS_Source.fieldbyname('id_articulo').asstring+','''
              + nart+''','
              + ModuloBD.SS_Query1.fieldbyname('saldo').asString
              +')';

            PQueryADO(ModuloBD.qSS_Stock,s,'e','PTransferArtBodega');
          end;

      end;

      ModuloBD.qSS_Source.NEXT;
   end;
end;

Function FnCostoActualArt(id_articulo:integer):real;
var Precio,InvxCompra,scant,spq,REcetaxInv,imp1,imp2:real;
    squery:string;

begin
       squery:='select max(id_mov) as id_mov, id_articulo from detmovart where id_articulo='
           +IntToStr(id_Articulo) +' group by id_articulo';
       ModuloBD.qSS_Source.sql.clear;
       ModuloBD.qSS_Source.sql.add(squery);
       ModuloBD.qSS_Source.open;
      if (ModuloBD.qSS_Source.fieldbyname('id_mov').asString<>'') then begin
      squery:='select CostoUnit from detmovart where id_mov='
           +ModuloBD.qSS_Source.fieldbyname('id_mov').asstring
           +' and id_articulo='+IntToStr(id_Articulo);
       ModuloBD.qSS_Source.sql.clear;
       ModuloBD.qSS_Source.sql.add(squery);
       ModuloBD.qSS_Source.open;
       if ModuloBD.qSS_Source.fieldbyname('CostoUnit').asFloat >0 then
         FnCostoActualart:=ModuloBD.qSS_Source.fieldbyname('CostoUnit').asFloat
       else FnCostoActualart:=0;
      end
      else
        FnCostoActualart:=0;
end;

Function FnCostoActualArtparcial(id_articulo,id_mov:integer):real;
var Precio,InvxCompra,scant,spq,REcetaxInv,imp1,imp2:real;
    squery:string;

begin
       squery:='select max(id_mov) as id_mov, id_articulo from detmovart where id_articulo='
           +IntToStr(id_Articulo) +' and id_mov<='+IntToStr(id_mov)+' group by id_articulo';
       ModuloBD.qSS_Source.sql.clear;
       ModuloBD.qSS_Source.sql.add(squery);
       ModuloBD.qSS_Source.open;
      if (ModuloBD.qSS_Source.fieldbyname('id_mov').asString<>'') then begin
      squery:='select CostoUnit from detmovart where id_mov='
           +ModuloBD.qSS_Source.fieldbyname('id_mov').asstring
           +' and id_articulo='+IntToStr(id_Articulo);
       ModuloBD.qSS_Source.sql.clear;
       ModuloBD.qSS_Source.sql.add(squery);
       ModuloBD.qSS_Source.open;
       if ModuloBD.qSS_Source.fieldbyname('CostoUnit').asFloat >0 then
         FnCostoActualartparcial:=ModuloBD.qSS_Source.fieldbyname('CostoUnit').asFloat
       else FnCostoActualartParcial:=0;
      end
      else
        FnCostoActualartParcial:=0;
end;

Procedure DetmovartArt(id_articulo,id_movi,id_movf:integer);
var id_bodega,id_mov:integer;
        costoUnitant,CPP,saldo,stock,stockant,debe,haber:real;
        s,fid_mov:string;
begin
    FormatSettings.decimalseparator:='.';
    if (id_movf<>0) then
      fid_mov:=' and id_mov<='+intToStr(id_movf)
    else fid_mov:='';
   ModuloBD.qSS_Stock.close;
   ModuloBD.qSS_Source.close;
   ModuloBD.qSS_Source.sql.clear;
   ModuloBD.qSS_Source.sql.add('SELECT ID_ARTICULO,id_bodega,id_mov,id_detmovart,enstock,stockant,cant,debe,haber,saldo,costounit '
   +'FROM DETMOVART'
   +' where id_mov>='+intToStr(id_movi)
   + fid_mov
   +' and id_articulo='+intToStr(id_articulo)
      +' order BY ID_ARTICULO,id_bodega,id_mov,id_detmovart');
   ModuloBD.qSS_Source.open;
   id_articulo:=ModuloBD.qSS_Source.fieldbyname('id_articulo').asinteger;
   id_bodega:=ModuloBD.qSS_Source.fieldbyname('id_bodega').asinteger;
   saldo:=ModuloBD.qSS_Source.fieldbyname('saldo').asfloat;
   //stockant:=ModuloBD.qSS_Source.fieldbyname('stockant').asfloat;
   stockant:=0;
   debe:=ModuloBD.qSS_Source.fieldbyname('debe').asfloat;
   haber:=ModuloBD.qSS_Source.fieldbyname('haber').asfloat;
   CostoUnitant:=ModuloBD.qSS_Source.fieldbyname('CostoUnit').asfloat;
   id_mov:=ModuloBD.qSS_Source.fieldbyname('id_detmovart').asinteger;
   stock:=ModuloBD.qSS_Source.fieldbyname('enstock').asfloat;
   //cpp:=FnCostoActualArtParcial(ModuloBD.qSS_Source.fieldbyname('id_articulo').asinteger,ModuloBD.qSS_Source.fieldbyname('id_mov').asinteger);
   while not ModuloBD.qSS_Source.eof do begin
   try
   frmutilitarios.pbar.stepit;
   except
   end;
      if (ModuloBD.qSS_Source.fieldbyname('id_articulo').asinteger<>id_articulo) or
           (ModuloBD.qSS_Source.fieldbyname('id_bodega').asinteger<>id_bodega) then begin
         id_articulo:=ModuloBD.qSS_Source.fieldbyname('id_articulo').asinteger;
         id_bodega:=ModuloBD.qSS_Source.fieldbyname('id_bodega').asinteger;
         CostoUnitant:=ModuloBD.qSS_Source.fieldbyname('CostoUnit').asfloat;
         saldo:=ModuloBD.qSS_Source.fieldbyname('saldo').asfloat;
         stockant:=saldo;//ModuloBD.qSS_Source.fieldbyname('saldo').asfloat;
         debe:=ModuloBD.qSS_Source.fieldbyname('debe').asfloat;
         haber:=ModuloBD.qSS_Source.fieldbyname('haber').asfloat;
         id_mov:=ModuloBD.qSS_Source.fieldbyname('id_detmovart').asinteger;
         stock:=ModuloBD.qSS_Source.fieldbyname('enstock').asfloat;
      end
      else begin
      ModuloBD.qSS_Stock.sql.clear;
      s:='update detmovart set saldo=debe-haber+'
      +n2bd(stockant)+',stockant='+n2bd(stockant)
      //+','
      //+' costoUnitant='+n2bd(CostoUnitAnt)+','
      //+ 'CostoUnit='+n2bd(cpp)
       +'where id_articulo='+ModuloBD.qSS_Source.fieldbyname('id_articulo').asstring
       +' and id_bodega='+ModuloBD.qSS_Source.fieldbyname('id_bodega').asstring
       +'and id_Detmovart='+ModuloBD.qSS_Source.fieldbyname('id_detmovart').asstring;
       stockant:=stockant+ModuloBD.qSS_Source.fieldbyname('debe').asfloat-ModuloBD.qSS_Source.fieldbyname('haber').asfloat;
      PQueryADO(ModuloBD.qSS_Stock,s,'e','Edición Artículo:seleccionando max secuencia');
        //ModuloBD.qSS_Stock.execsql;

      end;
      ModuloBD.qSS_Source.NEXT;
   end;
end;

procedure ActualizarCostoReceta(id_receta:string);
var

   s,tmp, conversion:string;
   CostoPromArt:real; hay_subreceta:boolean;

begin

   s := 'select id_subreceta from receta_ingrediente where id_receta='+id_receta+' and id_subreceta is not null';

   ModuloBD.qSS4.SQL.clear;
   ModuloBD.qSS4.sql.add(s);
   ModuloBD.qSS4.open;

   hay_subreceta := false;

   ModuloBD.qSS4.first;

   While not ModuloBD.qSS4.Eof do begin

      hay_subreceta := true;

      s := 'SELECT id_articulo FROM subreceta_ingrediente WHERE '
          +' id_subreceta='+ModuloBD.qSS4.fieldbyname('id_subreceta').asstring+' and '
          +' id_articulo is not null and '
          +' id_articulo <> ''''';

      ModuloBD.qSS2.SQL.clear;
      ModuloBD.qSS2.sql.Add(s);
      ModuloBD.qSS2.Open;

      While not ModuloBD.qSS2.eof do begin

         s := ' SELECT conversion_unid.RECETAXINV, articulo.precio FROM articulo'
             +' Inner Join conversion_unid ON articulo.ID_ARTICULO = conversion_unid.ID_ARTICULO'
             +' WHERE articulo.ID_ARTICULO = '+ModuloBD.qSS2.fieldbyname('id_articulo').asstring;

         ModuloBD.qSS3.sql.clear;
         ModuloBD.qSS3.sql.add(s);
         ModuloBD.qSS3.open;

         if   not ModuloBD.qSS3.eof
         then CostoPromArt := ModuloBD.qSS3.fieldbyname('precio').asfloat / ModuloBD.qSS3.fieldbyname('recetaxinv').asfloat
         else CostoPromArt := 0;

         s := 'UPDATE subreceta_ingrediente SET costo=round(('+ FloatToStr(CostoPromArt)+' * cantidad) ,2) WHERE id_articulo='+ModuloBD.qSS2.fieldbyname('id_articulo').asstring+' AND id_subreceta = '+ModuloBD.qSS4.fieldbyname('id_subreceta').asstring;

         ModuloBD.qSS3.sql.clear;
         ModuloBD.qSS3.sql.add(s);
         ModuloBD.qSS3.execSql;

         ModuloBD.qSS2.next;

      end;


      ModuloBD.qSS4.next;


   end;

   if hay_subreceta then begin

      s := 'select id_subreceta from receta_ingrediente where id_receta='''+id_receta+''' and id_subreceta is not null';

      ModuloBD.qSS4.SQL.clear;
      ModuloBD.qSS4.sql.add(s);
      ModuloBD.qSS4.open;

      while not ModuloBD.qSS4.Eof do begin

         s := 'SELECT sum(costo) as suma FROM subreceta_ingrediente WHERE id_subreceta='+ModuloBD.qSS4.fieldbyname('id_subreceta').asstring;

         ModuloBD.qSS2.SQL.clear;
         ModuloBD.qSS2.sql.Add(s);
         ModuloBD.qSS2.Open;

         if (not ModuloBD.qSS2.eof) and (trim(ModuloBD.qSS2.fieldbyname('suma').asstring)<>'') then begin

            s := 'UPDATE subreceta SET costoporcion=round(('+ ModuloBD.qSS2.fieldbyname('suma').asstring +'/porciones) ,2) WHERE id_subreceta='+ModuloBD.qSS4.fieldbyname('id_subreceta').asstring;

            ModuloBD.qSS3.sql.clear;
            ModuloBD.qSS3.sql.add(s);
            ModuloBD.qSS3.execSql;

         end;

         ModuloBD.qSS4.Next;

      end;

   end;

   s := 'select id_receta from receta where id_receta='''+id_receta+'''';

   ModuloBD.qSS4.SQL.clear;
   ModuloBD.qSS4.sql.add(s);
   ModuloBD.qSS4.open;

   ModuloBD.qSS4.first;

   While not ModuloBD.qSS4.Eof do begin

      s := 'SELECT id_articulo FROM receta_ingrediente WHERE '
          +' id_receta='+ModuloBD.qSS4.fieldbyname('id_receta').asstring+' and '
          +' id_articulo is not null and '
          +' id_articulo <> ''''';

      ModuloBD.qSS2.SQL.clear;
      ModuloBD.qSS2.sql.Add(s);
      ModuloBD.qSS2.Open;

      While not ModuloBD.qSS2.eof do begin

         s := ' SELECT conversion_unid.RECETAXINV, articulo.precio FROM articulo'
             +' Inner Join conversion_unid ON articulo.ID_ARTICULO = conversion_unid.ID_ARTICULO'
             +' WHERE articulo.ID_ARTICULO = '+ModuloBD.qSS2.fieldbyname('id_articulo').asstring;

         ModuloBD.qSS3.sql.clear;
         ModuloBD.qSS3.sql.add(s);
         ModuloBD.qSS3.open;

         if   not ModuloBD.qSS3.eof
         then CostoPromArt := ModuloBD.qSS3.fieldbyname('precio').asfloat / ModuloBD.qSS3.fieldbyname('recetaxinv').asfloat
         else CostoPromArt := 0;

         s := 'UPDATE receta_ingrediente SET costo=round(('+ FloatToStr(CostoPromArt)+' * cantidad) ,2), subida_cloud=0 '
             +'WHERE id_articulo='+ModuloBD.qSS2.fieldbyname('id_articulo').asstring+' AND id_receta = '+ModuloBD.qSS4.fieldbyname('id_receta').asstring;

         ModuloBD.qSS3.sql.clear;
         ModuloBD.qSS3.sql.add(s);
         ModuloBD.qSS3.execSql;

         ModuloBD.qSS2.next;

      end;

      s := 'SELECT id_subreceta FROM receta_ingrediente WHERE id_receta='+ModuloBD.qSS4.fieldbyname('id_receta').asstring+' and id_subreceta is not null and id_subreceta <> ''''';

      ModuloBD.qSS2.SQL.clear;
      ModuloBD.qSS2.sql.Add(s);
      ModuloBD.qSS2.Open;

      While not ModuloBD.qSS2.eof do begin

         s := 'SELECT costoporcion FROM subreceta WHERE id_subreceta='+ModuloBD.qSS2.fieldbyname('id_subreceta').asstring;

         ModuloBD.qSS3.sql.clear;
         ModuloBD.qSS3.sql.add(s);
         ModuloBD.qSS3.open;

         if (not ModuloBD.qSS3.eof) and (trim(ModuloBD.qSS3.fieldbyname('costoporcion').asstring)<>'') then begin

            s := 'UPDATE receta_ingrediente SET costo=round(('+ ModuloBD.qSS3.fieldbyname('costoporcion').asstring +' * cantidad) ,2), subida_cloud=0 WHERE id_receta='+ModuloBD.qSS4.fieldbyname('id_receta').asstring+' AND id_subreceta = '+ModuloBD.qSS2.fieldbyname('id_subreceta').asstring;

            ModuloBD.qSS3.sql.clear;
            ModuloBD.qSS3.sql.add(s);
            ModuloBD.qSS3.execSql;

         end;

         ModuloBD.qSS2.next;

      end;


      s := 'SELECT sum(costo) as suma FROM receta_ingrediente WHERE id_receta='+ModuloBD.qSS4.fieldbyname('id_receta').asstring;

      ModuloBD.qSS2.SQL.clear;
      ModuloBD.qSS2.sql.Add(s);
      ModuloBD.qSS2.Open;

      if (not ModuloBD.qSS2.eof) and (trim(ModuloBD.qSS2.fieldbyname('suma').asstring)<>'') then begin

         s := 'UPDATE receta SET costoporcion=round(('+ ModuloBD.qSS2.fieldbyname('suma').asstring +'/porciones) ,2), subida_cloud=0 WHERE id_receta='+ModuloBD.qSS4.fieldbyname('id_receta').asstring;

         ModuloBD.qSS3.sql.clear;
         ModuloBD.qSS3.sql.add(s);
         ModuloBD.qSS3.execSql;

      end;

      ModuloBD.qSS4.next;

   end;

end;

Procedure DetmovartenStock(id_articulo,id_movi,id_movf:integer);
var id_bodega,id_boddestino,mov,id_mov,id_bodorigen,id_tipo, el_articulo:integer;
        preciounit,costoUnitant,precio,CPP,cant,saldo,invxcompra,stock,stockant,saldoant,debe,haber, ultimo_precio:real;
        s,fid_mov,vPrecioUnit,bdestino,borigen:string;
  imp2,campo_preciounit_anterior:real;
  conversion, impuesto2:integer;
begin
    el_articulo:=id_articulo;

    FormatSettings.decimalseparator:='.';

    if (id_movf<>0) then
      fid_mov:=' and D.id_mov<='+intToStr(id_movf)
    else fid_mov:='';
   ModuloBD.qSS_Stock.close;
   ModuloBD.qSS_Source.close;


   ModuloBD.qSS_Source.sql.clear;
   ModuloBD.qSS_Source.sql.add('SELECT M.tipo,D.bdestino,D.borigen,ID_ARTICULO,id_bodega,D.id_mov,id_detmovart,D.mov, '
   +' D.id_bodorigen,D.id_boddestino,D.enstock,stockant,cant,debe,haber,saldo,costounit,preciounit '
   +' FROM DETMOVART D,MOVART M'
   +' where D.id_mov=M.id_mov and D.id_mov>='+intToStr(id_movi)
   + fid_mov
   +' and id_articulo='+intToStr(id_articulo)+' and M.tipo = 8 order by id_mov desc');
   ModuloBD.qSS_Source.open;

   if not ModuloBD.qSS_Source.Eof then
      id_movi:=ModuloBD.qSS_Source.fieldbyname('id_mov').asinteger;

   ModuloBD.qSS_Source.Close;

   ModuloBD.qSS_Source.sql.clear;
   ModuloBD.qSS_Source.sql.add('SELECT M.tipo,D.bdestino,D.borigen,ID_ARTICULO,id_bodega,D.id_mov,id_detmovart,D.mov, '
   +' D.id_bodorigen,D.id_boddestino,D.enstock,stockant,cant,debe,haber,saldo,costounit,preciounit '
   +' FROM DETMOVART D,MOVART M'
   +' where D.id_mov=M.id_mov and D.id_mov>='+intToStr(id_movi)
   + fid_mov
   +' and id_articulo='+intToStr(id_articulo)
   +' order BY id_mov,id_bodega,id_detmovart');
   ModuloBD.qSS_Source.open;                         //corregir tipo 3, consumpo directo

   id_articulo:=ModuloBD.qSS_Source.fieldbyname('id_articulo').asinteger;
   id_bodega:=ModuloBD.qSS_Source.fieldbyname('id_bodega').asinteger;
   saldo:=ModuloBD.qSS_Source.fieldbyname('saldo').asfloat;
   stockant:=ModuloBD.qSS_Source.fieldbyname('stockant').asfloat;
   //stockant:=saldo;
   bdestino:=ModuloBD.qSS_Source.fieldbyname('bdestino').asstring;
   borigen:=ModuloBD.qSS_Source.fieldbyname('borigen').asstring;
   debe:=ModuloBD.qSS_Source.fieldbyname('debe').asfloat;
   haber:=ModuloBD.qSS_Source.fieldbyname('haber').asfloat;
   CostoUnitant:=ModuloBD.qSS_Source.fieldbyname('CostoUnit').asfloat;
   id_mov:=-1;
   stock:=ModuloBD.qSS_Source.fieldbyname('enstock').asfloat;
   //stock:=ModuloBD.qSS_Source.fieldbyname('saldo').asfloat;
   cpp:=CostoUnitant;
   ModuloBD.qSS_Source.next;
   saldoant:=0;

   s:='select impuesto2 from articulo where id_articulo='+intTostr(id_articulo);
   PQueryADO(ModuloBD.qSS5,s,'o','Edición Artículo');

   if not ModuloBD.qSS5.eof then
     imp2:=ModuloBD.qSS5.fieldbyname('impuesto2').asfloat/100
   else
     imp2:=0;



   while not ModuloBD.qSS_Source.eof do begin
      ModuloBD.qSS_Stock.sql.clear;
      bdestino:=ModuloBD.qSS_Source.fieldbyname('bdestino').asstring;
      borigen:=ModuloBD.qSS_Source.fieldbyname('borigen').asstring;



      if borigen='PRODUCCION' then begin
        s:=' select id_receta from articulo where id_articulo='+ModuloBD.qSS_Source.fieldbyname('id_articulo').asstring;
        PQueryADO(ModuloBD.Q1,s,'o','buscando costo receta');
        if not ModuloBD.Q1.eof then begin
            preciounit:=ModuloBD.qSS_Source.fieldbyname('Preciounit').asfloat; // ya no se actualizara la historia pasada con el costo actual de la receta, decidido en oh salad
        end else
          preciounit:=ModuloBD.qSS_Source.fieldbyname('Preciounit').asfloat;
      end else
        preciounit:=ModuloBD.qSS_Source.fieldbyname('Preciounit').asfloat;

      debe:=ModuloBD.qSS_Source.fieldbyname('debe').asfloat;
      haber:=ModuloBD.qSS_Source.fieldbyname('haber').asfloat;
      mov:=ModuloBD.qSS_Source.fieldbyname('mov').asinteger;
      id_bodorigen:=ModuloBD.qSS_Source.fieldbyname('id_bodorigen').asinteger;
      id_boddestino:=ModuloBD.qSS_Source.fieldbyname('id_boddestino').asinteger;

      stockant:=stock;
      cant:=ModuloBD.qSS_Source.fieldbyname('cant').asfloat;
      id_tipo:=ModuloBD.qSS_Source.fieldbyname('tipo').asinteger;


      id_mov:=ModuloBD.qSS_Source.fieldbyname('id_mov').asinteger;
      saldo:=saldo+ModuloBD.qSS_Source.fieldbyname('debe').asfloat-ModuloBD.qSS_Source.fieldbyname('haber').asfloat;

      if (id_bodorigen=0) or (id_boddestino=0) or (borigen='REBJ.PRODUCCION') then begin
        stock:=stock+ModuloBD.qSS_Source.fieldbyname('debe').asfloat-ModuloBD.qSS_Source.fieldbyname('haber').asfloat;
      end
      else if ((bdestino='CIERRE PERIODO')  or (borigen='CIERRE PERIODO'))and (id_mov=ModuloBD.qSS_Source.fieldbyname('id_mov').asinteger) then begin    //CIERRE PERIODO
        saldo:=ModuloBD.qSS_Source.fieldbyname('saldo').asfloat;
        //Stock:=stock+ModuloBD.qSS_Source.fieldbyname('cant').asfloat;
        Stock:=Stock;
        debe:=cant;
        cpp:=CostoUnitant;
      end else if ((bdestino='CIERRE PERIODO') or (borigen='CIERRE PERIODO')) and (id_mov<>ModuloBD.qSS_Source.fieldbyname('id_mov').asinteger) then begin    //CIERRE PERIODO
        saldo:=ModuloBD.qSS_Source.fieldbyname('cant').asfloat;
        Stock:=stock+saldo;
        debe:=cant;
        cpp:=CostoUnitant;
      end else begin
        if id_tipo <> TRANSFERENCIA then
          Stock:=stock+ModuloBD.qSS_Source.fieldbyname('cant').asfloat;
      end;

      //-----
    //  vprecioUnit:='';
      { TODO : DetmovartenStock }
      s:='select * from conversion_unid where id_articulo='
            +InttoStr(id_articulo);
      PQueryADO(ModuloBD.qSS_Stock,s,'o','Edición Artículo:seleccionando max secuencia');
      invxcompra:=ModuloBD.qSS_Stock.fieldbyname('invxcompra').asFloat;

      if (stock <> 0) then
           if (stockant<=0) then begin

             case id_tipo of

               TMA_FACTURA, TMA_GUIA:
                               begin
                                 vprecioUnit:='';
                                 cpp:=ModuloBD.qSS_Source.fieldbyname('Preciounit').asfloat * (1+imp2);
                               end;
               TMA_PRODUCCION: begin
                                If (borigen='PRODUCCION') then begin
                                  vprecioUnit:='';
                                end;

                                If (borigen='REBJ.PRODUCCION') then begin
                                  vprecioUnit:='';
                                end;
                              end;
               else begin
                      vprecioUnit:='';
                    end;

             end;
           end else
              case id_tipo of
              TRANSFERENCIA,10: begin
                             vprecioUnit:=' ,PrecioUnit= '+n2bd(cpp/(1+imp2));
                             PrecioUnit:=cpp/(1+imp2);
                             end;

              TMA_PRODUCCION: begin
                                If (borigen='PRODUCCION') then begin
                                  vprecioUnit:='';
                                end;

                                If (borigen='REBJ.PRODUCCION') then begin
                                  vprecioUnit:='';
                                end;
                              end;

              NOTA_DEBITO_CANT: begin
                             //vprecioUnit:=' ,PrecioUnit= '+n2bd(cpp);
                             vprecioUnit:=' ,PrecioUnit= '+n2bd(campo_preciounit_anterior);
                             PrecioUnit:=cpp;

                             //         cpp:=(stockant*cpp+(preciounit*(1+imp2))*cant)/stock;
                             end;
              NOTA_CREDITO_PREC, NOTA_CREDITO_CANT: begin
                              vprecioUnit:='';
                              cpp:=(stockant*cpp+(preciounit*(1+imp2))*cant)/stock;
                             end;
              NOTA_DEBITO_PREC: begin
                              vprecioUnit:='';
                              cpp:=(stockant*cpp+(preciounit*(1+imp2))*cant)/stock;
                             end;
              NOTA_AJUSTE_CANT: begin
                              //Segun nueva formula no hacer nada si es un ajuste de bodega 25/04/2008 - Alex.
                              //vprecioUnit:=' ,PrecioUnit= '+n2bd(campo_preciounit_anterior); //Linea aterior a la fecha antes mencionada
                              vprecioUnit:='';
                              //vprecioUnit:=' ,PrecioUnit= '+n2bd(cpp);
                              //PrecioUnit:=cpp;
                             end;
              NOTA_AJUSTE_PREC: begin
                              vprecioUnit:=' ,PrecioUnit= '+n2bd(campo_preciounit_anterior);
                              cpp:=(stockant*cpp+(preciounit*(1+imp2))*cant)/stock;
                             end;
              TMA_CONSUMO_DIRECTO: begin
                              vprecioUnit:=' ,PrecioUnit= '+n2bd(campo_preciounit_anterior);
                              //cpp:=(stockant*cpp+(preciounit*(1+imp2))*cant)/stock;
                             end;
              else         begin
                              //cpp:=(stockant*cpp+preciounit*(debe-haber))/stock; //antes
                              if ((bdestino<>'CIERRE PERIODO')  and (borigen<>'CIERRE PERIODO')) then begin
                                vprecioUnit:='';
                                cpp:=(stockant*cpp+(preciounit*(1+imp2))*(debe-haber))/stock;   // despues del 2006-12-19
                              end;
                           end;
              end;
      s:='update detmovart set enstock='+n2bd(stock)
      + ' , CostoUnit='+n2bd(cpp)
      + vPrecioUnit
      +' where id_articulo='+ModuloBD.qSS_Source.fieldbyname('id_articulo').asstring
      +' and id_bodega='+ModuloBD.qSS_Source.fieldbyname('id_bodega').asstring
      +' and id_Detmovart='+ModuloBD.qSS_Source.fieldbyname('id_detmovart').asstring;

      if (bdestino<>'CIERRE PERIODO') and (id_tipo <> NOTA_AJUSTE_CANT)  then //validación agregada cuando es NOTA_AJUSTE_CANT, que no haga nada 25/04/2008 - Alex
        PQueryADO(ModuloBD.qSS_Stock,s,'e','Edición Artículo:seleccionando max secuencia');

      stockant:=stockant+ModuloBD.qSS_Source.fieldbyname('debe').asfloat-ModuloBD.qSS_Source.fieldbyname('haber').asfloat;
      saldoant:=saldo;
      campo_preciounit_anterior:=ModuloBD.qSS_Source.fieldbyname('preciounit').asfloat;
      CostoUnitant:=ModuloBD.qSS_Source.fieldbyname('CostoUnit').asfloat;

      ModuloBD.qSS_Source.NEXT;
   end;


   s:='update articulo set Precio='''+n2BD(cpp)+''' where id_articulo='+ intTostr(el_articulo);
   PQueryADO(ModuloBD.qSS_Stock,s,'e','Edición Artículo:seleccionando max secuencia');


   s:=' SELECT conversion_unid.INVXCOMPRA, articulo.impuesto2 FROM articulo '
     +' Inner Join conversion_unid ON articulo.ID_ARTICULO = conversion_unid.ID_ARTICULO'
     +' WHERE articulo.ID_ARTICULO =  '''+intTostr(el_articulo)+'''';

   PQueryADO(ModuloBD.qSS_Stock,s,'o','Edición Artículo:seleccionando max secuencia');
   if not ModuloBD.qSS_Stock.eof then begin
     conversion:=ModuloBD.qSS_Stock.fieldbyname('invxcompra').asinteger;
     impuesto2:=ModuloBD.qSS_Stock.fieldbyname('impuesto2').asinteger;
   end else begin
     conversion:=1;
     impuesto2:=0;
   end;
   Stock_bodegaArt(id_articulo);

end;

Procedure DetmovartArtStock(id_articulo,id_movi,id_movf:integer);
var
  id_bodega,id_boddestino,mov,id_mov,id_bodorigen:integer;
  preciounit,costoUnitant,precio,CPP,saldo,stock,stockant,debe,haber:real;
  s,fid_mov,vPrecioUnit,bdestino,borigen, periodo, el_stock,
  stock_bodegas, ultimo_id_detmovart, ultimo_saldo, diferencia:string;
begin
  FormatSettings.decimalseparator:='.';
  if (id_movf<>0) then
     fid_mov:=' and id_mov<='+intToStr(id_movf)
  else
     fid_mov:='';

  ModuloBD.qSS_Stock.close;
  ModuloBD.qSS_Source.close;

  ModuloBD.qSS_Source.sql.clear;
  ModuloBD.qSS_Source.sql.add(' SELECT id_periodo from periodo where id_mov='+intToStr(id_movi));
  ModuloBD.qSS_Source.open;
  If not ModuloBD.qSS_Source.eof then
     if trim(ModuloBD.qSS_Source.fieldbyname('id_periodo').asstring) <> '' then
       periodo:=ModuloBD.qSS_Source.fieldbyname('id_periodo').asstring
     else begin
       ModuloBD.qSS_Source.sql.clear;
       ModuloBD.qSS_Source.sql.add(' SELECT max(id_periodo) as id_periodo from periodo');
       ModuloBD.qSS_Source.open;

       If not ModuloBD.qSS_Source.eof then
         if trim(ModuloBD.qSS_Source.fieldbyname('id_periodo').asstring) <> '' then
           periodo:=ModuloBD.qSS_Source.fieldbyname('id_periodo').asstring
         else
           periodo:='1';
     end

   else begin
     ModuloBD.qSS_Source.sql.clear;
     ModuloBD.qSS_Source.sql.add(' SELECT max(id_periodo) as id_periodo from periodo');
     ModuloBD.qSS_Source.open;

     If not ModuloBD.qSS_Source.eof then
       if trim(ModuloBD.qSS_Source.fieldbyname('id_periodo').asstring) <> '' then
         periodo:=ModuloBD.qSS_Source.fieldbyname('id_periodo').asstring
       else
         periodo:='1';
   end;


   ModuloBD.qSS_Source.sql.clear;
   ModuloBD.qSS_Source.sql.add(' SELECT sfinal from rptstockper where id_articulo='+intToStr(id_articulo)+' and '
                  +' id_periodo='+periodo);
   ModuloBD.qSS_Source.open;

   If not ModuloBD.qSS_Source.eof then
     if trim(ModuloBD.qSS_Source.fieldbyname('sfinal').asstring) <> '' then
       el_stock:=ModuloBD.qSS_Source.fieldbyname('sfinal').asstring
     else
       el_stock:='0'
   else begin
     ModuloBD.qSS_Source.sql.clear;
     ModuloBD.qSS_Source.sql.add(' SELECT sinicial from articulo where id_articulo='+intToStr(id_articulo));
     ModuloBD.qSS_Source.open;

     if not ModuloBD.qSS_Source.eof then
       el_stock:=ModuloBD.qSS_Source.fieldbyname('sinicial').asstring
     else
       el_stock:='0';
   end;



   ModuloBD.qSS_Source.sql.clear;
   ModuloBD.qSS_Source.sql.add(' SELECT * from detmovart where id_articulo='+intToStr(id_articulo)+' and '
                  +' id_mov='+intToStr(id_movi)+' order by id_bodega');
   ModuloBD.qSS_Source.open;

   if not ModuloBD.qSS_Source.eof then begin
     //el_stock:=ModuloBD.qSS_Source.fieldbyname('enstock').asstring;
     stock_bodegas:='0.0';

     while not ModuloBD.qSS_Source.eof do begin
       stock_bodegas:=Format('%12.2f',[strToFloat(stock_bodegas) + ModuloBD.qSS_Source.fieldbyname('saldo').asfloat]);
       ModuloBD.qSS_Stock.sql.clear;
       ModuloBD.qSS_Stock.sql.add('update detmovart set enstock='''+el_stock+''' '
       +' where id_detmovart='+ModuloBD.qSS_Source.fieldbyname('id_detmovart').asstring);
       ModuloBD.qSS_Stock.execsql;

       ultimo_id_detmovart:=ModuloBD.qSS_Source.fieldbyname('id_detmovart').asstring;
       ultimo_saldo:=ModuloBD.qSS_Source.fieldbyname('saldo').asstring;

       ModuloBD.qSS_Source.next;
     end;

     diferencia:=Format('%12.2f',[strtoFloat(el_stock) - strToFloat(stock_bodegas) + strtoFloat(ultimo_saldo)]);
     ModuloBD.qSS_Stock.sql.clear;
     ModuloBD.qSS_Stock.sql.add('update detmovart set saldo='''+diferencia+''', cant='''+diferencia+''' where id_detmovart='+ultimo_id_detmovart);
     ModuloBD.qSS_Stock.execsql;
   end;


   //---------------------------------------



   ModuloBD.qSS_Source.sql.clear;
   ModuloBD.qSS_Source.sql.add('SELECT bdestino,borigen,ID_ARTICULO,id_bodega,'
   +' id_mov,id_detmovart,mov,id_bodorigen,id_boddestino,enstock,stockant,cant,debe,haber,saldo,costounit,preciounit '
   +' FROM DETMOVART'
   +' where id_mov>='+intToStr(id_movi)
   + fid_mov
   +' and id_articulo='+intToStr(id_articulo)
   //+' order BY id_mov,id_bodega,id_detmovart'); //Linea agrega por Alex. 28/04/2008
   +' order BY id_bodega,id_mov,id_detmovart');
   ModuloBD.qSS_Source.open;
   //showmessage(ModuloBD.qSS_Source.sql.text);
   id_articulo:=ModuloBD.qSS_Source.fieldbyname('id_articulo').asinteger;
   id_bodega:=ModuloBD.qSS_Source.fieldbyname('id_bodega').asinteger;
   saldo:=ModuloBD.qSS_Source.fieldbyname('saldo').asfloat;
   stockant:=ModuloBD.qSS_Source.fieldbyname('stockant').asfloat;
   //stockant:=saldo;
   bdestino:=ModuloBD.qSS_Source.fieldbyname('bdestino').asstring;
   borigen:=ModuloBD.qSS_Source.fieldbyname('borigen').asstring;
   debe:=ModuloBD.qSS_Source.fieldbyname('debe').asfloat;
   haber:=ModuloBD.qSS_Source.fieldbyname('haber').asfloat;
   CostoUnitant:=ModuloBD.qSS_Source.fieldbyname('CostoUnit').asfloat;
   id_mov:=-1;

   stock:=ModuloBD.qSS_Source.fieldbyname('enstock').asfloat;
   stockant:=stock;

   cpp:=CostoUnitant;
   ModuloBD.qSS_Source.next;
   while not ModuloBD.qSS_Source.eof do begin

      ModuloBD.qSS_Stock.sql.clear;
      bdestino:=ModuloBD.qSS_Source.fieldbyname('bdestino').asstring;
      borigen:=ModuloBD.qSS_Source.fieldbyname('borigen').asstring;
      debe:=ModuloBD.qSS_Source.fieldbyname('debe').asfloat;
      haber:=ModuloBD.qSS_Source.fieldbyname('haber').asfloat;
      mov:=ModuloBD.qSS_Source.fieldbyname('mov').asinteger;
      id_bodorigen:=ModuloBD.qSS_Source.fieldbyname('id_bodorigen').asinteger;
      id_boddestino:=ModuloBD.qSS_Source.fieldbyname('id_boddestino').asinteger;
      preciounit:=ModuloBD.qSS_Source.fieldbyname('Preciounit').asfloat;
      stockant:=stock;

      if(id_bodega<>ModuloBD.qSS_Source.fieldbyname('id_bodega').asinteger) then
        saldo:=ModuloBD.qSS_Source.fieldbyname('cant').asfloat
      else
        saldo:=saldo+ModuloBD.qSS_Source.fieldbyname('debe').asfloat-ModuloBD.qSS_Source.fieldbyname('haber').asfloat;

      id_bodega:=ModuloBD.qSS_Source.fieldbyname('id_bodega').asinteger;
      id_mov:=ModuloBD.qSS_Source.fieldbyname('id_mov').asinteger;

      if (id_bodorigen=0) or (id_boddestino=0)then
        stock:=stock+ModuloBD.qSS_Source.fieldbyname('debe').asfloat-ModuloBD.qSS_Source.fieldbyname('haber').asfloat;
      if ((bdestino='CIERRE PERIODO')  or (borigen='CIERRE PERIODO'))and (id_mov=ModuloBD.qSS_Source.fieldbyname('id_mov').asinteger) then begin    //CIERRE PERIODO
        saldo:=ModuloBD.qSS_Source.fieldbyname('cant').asfloat;
        Stock:=stock+ModuloBD.qSS_Source.fieldbyname('cant').asfloat;
      end;
      if ((bdestino='CIERRE PERIODO') or (borigen='CIERRE PERIODO')) and (id_mov<>ModuloBD.qSS_Source.fieldbyname('id_mov').asinteger) then begin    //CIERRE PERIODO
        saldo:=ModuloBD.qSS_Source.fieldbyname('cant').asfloat;
        Stock:=stock+saldo;
      end;


      //comentado este codigo ya que no modificaba el campo enstock de la detmovart
      //cuando se editaba una factura, lo que estaba incorrecto
      //28/04/2008. Alex

      s:='update detmovart set '
      +'  saldo='+ n2bd(saldo)
       +' where id_articulo='+ModuloBD.qSS_Source.fieldbyname('id_articulo').asstring
       +' and id_bodega='+ModuloBD.qSS_Source.fieldbyname('id_bodega').asstring
       +' and id_Detmovart='+ModuloBD.qSS_Source.fieldbyname('id_detmovart').asstring;
      //Fin comentario

       stockant:=stockant+ModuloBD.qSS_Source.fieldbyname('debe').asfloat-ModuloBD.qSS_Source.fieldbyname('haber').asfloat;
      PQueryADO(ModuloBD.qSS_Stock,s,'e','Edición Artículo:seleccionando max secuencia');
      ModuloBD.qSS_Source.NEXT;
   end;

end;

Procedure DetmovartCostoArt(id_articulo,id_mov:integer);
var id_bodega:integer;
        costoUnitant,CPP,saldo,stock,stockant,debe,haber:real;
        s:string;

begin
    FormatSettings.decimalseparator:='.';

   ModuloBD.qSS_Stock.close;
   ModuloBD.qSS_Source.close;
   ModuloBD.qSS_Source.sql.clear;
   ModuloBD.qSS_Source.sql.add('SELECT ID_ARTICULO,id_bodega,precioUnit,id_detmovart,enstock,stockant,cant,debe,haber,saldo,costounit '
   +'FROM DETMOVART'
   +' where id_mov>='+intToStr(id_mov)
   +' and id_articulo='+intToStr(id_articulo)
   +' and mov=1 and Id_bodorigen=0'
      +' order BY ID_ARTICULO,id_detmovart,stockant,enstock,cant,debe,haber,saldo,costounit');
   ModuloBD.qSS_Source.open;
   id_articulo:=ModuloBD.qSS_Source.fieldbyname('id_articulo').asinteger;
   id_bodega:=ModuloBD.qSS_Source.fieldbyname('id_bodega').asinteger;
   saldo:=ModuloBD.qSS_Source.fieldbyname('saldo').asfloat;
   //stockant:=ModuloBD.qSS_Source.fieldbyname('stockant').asfloat;
   stockant:=saldo;
   debe:=ModuloBD.qSS_Source.fieldbyname('debe').asfloat;
   haber:=ModuloBD.qSS_Source.fieldbyname('haber').asfloat;
   CostoUnitant:=ModuloBD.qSS_Source.fieldbyname('CostoUnit').asfloat;
   id_mov:=ModuloBD.qSS_Source.fieldbyname('id_detmovart').asinteger;
   stock:=ModuloBD.qSS_Source.fieldbyname('enstock').asfloat;
   //cpp:=FnCostoActualArtParcial(ModuloBD.qSS_Source.fieldbyname('id_articulo').asinteger,ModuloBD.qSS_Source.fieldbyname('id_mov').asinteger);
   while not ModuloBD.qSS_Source.eof do begin
      if (ModuloBD.qSS_Source.fieldbyname('id_articulo').asinteger<>id_articulo)  then begin
         id_articulo:=ModuloBD.qSS_Source.fieldbyname('id_articulo').asinteger;
         id_bodega:=ModuloBD.qSS_Source.fieldbyname('id_bodega').asinteger;
         CostoUnitant:=ModuloBD.qSS_Source.fieldbyname('CostoUnit').asfloat;
         saldo:=ModuloBD.qSS_Source.fieldbyname('saldo').asfloat;
         stockant:=saldo;//ModuloBD.qSS_Source.fieldbyname('saldo').asfloat;
         debe:=ModuloBD.qSS_Source.fieldbyname('debe').asfloat;
         haber:=ModuloBD.qSS_Source.fieldbyname('haber').asfloat;
         id_mov:=ModuloBD.qSS_Source.fieldbyname('id_detmovart').asinteger;
         stock:=ModuloBD.qSS_Source.fieldbyname('enstock').asfloat;
      end
      else begin
      ModuloBD.qSS_Stock.sql.clear;
      stock:=stock+ModuloBD.qSS_Source.fieldbyname('debe').asfloat-ModuloBD.qSS_Source.fieldbyname('haber').asfloat;
      s:='update detmovart set enstock='+n2bd(stock)
      //+','
      //+' costoUnitant='+n2bd(CostoUnitAnt)+','
      //+ 'CostoUnit='+n2bd(cpp)
       +'where id_articulo='+ModuloBD.qSS_Source.fieldbyname('id_articulo').asstring
       +' and id_bodega='+ModuloBD.qSS_Source.fieldbyname('id_bodega').asstring
       +'and id_Detmovart='+ModuloBD.qSS_Source.fieldbyname('id_detmovart').asstring;
       stockant:=stockant+ModuloBD.qSS_Source.fieldbyname('debe').asfloat-ModuloBD.qSS_Source.fieldbyname('haber').asfloat;
      PQueryADO(ModuloBD.qSS_Stock,s,'e','Edición Artículo:seleccionando max secuencia');
        //ModuloBD.qSS_Stock.execsql;

      end;
      ModuloBD.qSS_Source.NEXT;
   end;
end;

procedure TFrmUtilitarios.FormShow(Sender: TObject);
begin
  art.SetFocus;
end;

end.





