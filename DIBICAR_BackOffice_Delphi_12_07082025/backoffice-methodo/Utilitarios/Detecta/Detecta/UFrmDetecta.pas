unit UFrmDetecta;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, StdCtrls, ComCtrls;

type
  TFrmDetecta = class(TForm)
    BProcesa: TButton;
    BSale: TButton;
    QBusca: TQuery;
    QBuscaId_articulo: TIntegerField;
    QBuscaNombre: TStringField;
    QBuscaPrecio: TCurrencyField;
    QBuscaSinicial: TFloatField;
    QBuscaSmin: TFloatField;
    QBuscaSmax: TFloatField;
    QBuscaId_bodega: TIntegerField;
    QBuscaId_grupo: TIntegerField;
    QBuscaDescripcion: TStringField;
    QBuscaSfinal: TFloatField;
    QBuscaPeriodo: TIntegerField;
    QBuscaMarca: TIntegerField;
    QBuscaImpuesto1: TFloatField;
    QBuscaImpuesto2: TFloatField;
    Query1: TQuery;
    Query2: TQuery;
    Query3: TQuery;
    Query3MAXOFSecuencia: TIntegerField;
    QBusca2: TQuery;
    QBusca2Id_articulo: TIntegerField;
    QBusca2Nombre: TStringField;
    QBusca2Precio: TCurrencyField;
    QBusca2Sinicial: TFloatField;
    QBusca2Smin: TFloatField;
    QBusca2Smax: TFloatField;
    QBusca2Id_bodega: TIntegerField;
    QBusca2Id_grupo: TIntegerField;
    QBusca2Descripcion: TStringField;
    QBusca2Sfinal: TFloatField;
    QBusca2Periodo: TIntegerField;
    QBusca2Marca: TIntegerField;
    QBusca2Impuesto1: TFloatField;
    QBusca2Impuesto2: TFloatField;
    Query4: TQuery;
    procedure BSaleClick(Sender: TObject);
    procedure BProcesaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmDetecta: TFrmDetecta;
Procedure LimpiaReceta_ingrediente;
Procedure LimpiaSubReceta_ingrediente;
implementation

{$R *.DFM}

procedure TFrmDetecta.BSaleClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmDetecta.BProcesaClick(Sender: TObject);
var
  Arch:TextFile;
  Ingresado:Boolean;
  Unidad,Valor:String;
begin
   Query1.Close;
   LimpiaReceta_ingrediente;
   LimpiaSubReceta_ingrediente;
   BProcesa.Cursor:=crHourGlass;
   Query1.Sql.Clear;
   Query1.Sql.Add('SELECT * FROM Conversion_Unid C '
   +'WHERE (C.Id_Articulo Not IN (SELECT Id_Articulo FROM Articulo)) '
   +'Order By C.Id_Articulo');
   Query1.Open;
   AssignFile(Arch,'Conver.Txt');
   {$I-}
   Rewrite(Arch);
   {$I+}
   WriteLn(Arch,'Archivos de Conversion_Unid que no estan en Articulo y que fueron Borrados');
   WriteLn(Arch,' ');
   Query1.First;
   while Not Query1.Eof do
    begin
       Write(Arch,Query1.FieldByName('Id_Articulo').AsString);
       Write(Arch,'   '+Query1.FieldByName('Id_unid_compra').AsString);
       Write(Arch,'   '+Query1.FieldByName('Id_unid_inventario').AsString);
       Write(Arch,'   '+Query1.FieldByName('InvXCompra').AsString);
       Write(Arch,'   '+Query1.FieldByName('RecetaXInv').AsString);
       Write(Arch,'   '+Query1.FieldByName('Id_unid_receta').AsString);
       WriteLn(Arch,'   '+Query1.FieldByName('Precio').AsString);
       Query1.Next;
    end;
   Flush(Arch);
   CloseFile(Arch);

   Query1.Close;
   Query1.Sql.Clear;
   Query1.Sql.Add('DELETE FROM Conversion_Unid C'
          +' WHERE (C.Id_Articulo Not IN (SELECT Id_Articulo FROM Articulo))');
   Query1.ExecSQL;

   Query1.Close;
   Query1.Sql.Clear;
   Query1.Sql.Add('SELECT * FROM Stock_Bodega S '
   +'WHERE (S.Id_Articulo Not IN (SELECT Id_Articulo FROM Articulo)) '
   +'Order By S.Id_Articulo');
   Query1.Open;
   AssignFile(Arch,'Stock.Txt');
   {$I-}
   Rewrite(Arch);
   {$I+}
   WriteLn(Arch,'Archivos de Stock_Bodega que no estan en Articulo y que fueron Borrados');
   WriteLn(Arch,' ');
   Query1.First;
   while Not Query1.Eof do
    begin
       if Query1.FieldByName('Id_Bodega').AsString<>'' then
        begin
         Write(Arch,Query1.FieldByName('Id_Bodega').AsString);
         Write(Arch,'   '+Query1.FieldByName('Id_Articulo').AsString);
         Write(Arch,'   '+Query1.FieldByName('Cantidad').AsString);
         Write(Arch,'   '+Query1.FieldByName('Unid').AsString);
         Write(Arch,'   '+Query1.FieldByName('Nombre').AsString);
         WriteLn(Arch,'   '+Query1.FieldByName('Secuencia').AsString);
        end;
       Query1.Next;
    end;
   Flush(Arch);
   CloseFile(Arch);

   Query1.Close;
   Query1.Sql.Clear;
   Query1.Sql.Add('DELETE FROM Stock_Bodega S'
          +' WHERE (S.Id_Articulo Not IN (SELECT Id_Articulo FROM Articulo))');
   Query1.ExecSQL;
   Query1.Close;

   AssignFile(Arch,'Datos.Txt');
   {$I-}
   Rewrite(Arch);
   {$I+}
   WriteLn(Arch,'Revise los Datos en los siguientes Articulos');
   WriteLn(Arch,' ');
   QBusca.Open;
   QBusca.First;
   while Not QBusca.Eof do
    begin
      Query1.Close;
      Query1.Sql.clear;
      Query1.Sql.Add('Insert Into Conversion_Unid (Id_Articulo,Id_Unid_Compra,Id_Unid_Inventario,InvXCompra,RecetaXInv,Id_Unid_Receta,Precio) values ('
                    + QBuscaId_Articulo.AsString +  ','
                    + '7' + ','
                    + '7' + ','
                    + '1' + ','
                    + '1' + ','
                    + '7' + ','
                    + QBuscaPrecio.AsString +  ')');
      Query1.ExecSql;
      //Grabando a Archivo
      Write(Arch,QBuscaId_Articulo.AsString);
      WriteLn(Arch,'   '+ QBuscaNombre.AsString);

      Query2.Close;
      Query2.Sql.Clear;
      Query2.Sql.Add('SELECT * FROM Stock_Bodega S '
       +'WHERE S.Id_Articulo='+QBuscaId_Articulo.AsString);
      Query2.Open;
      Query2.First;
      if Query2.RecordCount<=0 then
       begin
          Query3.Close; //Obtencion de la Secuencia
          Query3.Open;

          Query1.Close;
          Query1.Sql.clear;
          Query1.Sql.Add('Insert Into Stock_Bodega (Id_Bodega,Id_Articulo,Cantidad,Unid,Nombre,Secuencia) values ('
                        + '1' +  ','
                        + QBuscaId_Articulo.AsString + ','
                        + QBuscaSInicial.AsString + ',"'
                        + 'Unidad' + '","'
                        + QBuscaNombre.AsString + '",'
                        +IntToStr(Query3.FieldbyName('MAX OF Secuencia').AsInteger+1)+')');
          Query1.ExecSql;
       end;
      QBusca.Next;
    end;
   QBusca.Close;
   QBusca2.Open;
   QBusca2.First;
   while Not QBusca2.Eof do
    begin
      Query2.Close;
      Query2.Sql.Clear;
      Query2.Sql.Add('SELECT * FROM Conversion_Unid C '
       +'WHERE C.Id_Articulo='+QBusca2Id_Articulo.AsString);
      Query2.Open;
      Valor:=Query2.FieldByName('Id_Unid_inventario').AsString;
      Query2.First;
      Ingresado:=False;
      if Query2.RecordCount<=0 then
       begin
          Ingresado:=True;
          Query1.Close;
          Query1.Sql.clear;
          Query1.Sql.Add('Insert Into Conversion_Unid (Id_Articulo,Id_Unid_Compra,Id_Unid_Inventario,InvXCompra,RecetaXInv,Id_Unid_Receta,Precio) values ('
                        + QBusca2Id_Articulo.AsString +  ','
                        + '7' + ','
                        + '7' + ','
                        + '1' + ','
                        + '1' + ','
                        + '7' + ','
                        + QBusca2Precio.AsString +  ')');
          Query1.ExecSql;
          Unidad:='1';
       end;
      Query3.Close; //Obtencion de la Secuencia
      Query3.Open;
      Query1.Close;
      Query1.Sql.clear;
      if Ingresado=False then
       begin
         Query4.Close;
         Query4.Sql.Clear;
         Query4.Sql.Add('Select * From Unidad Where Id_Unidad='+ Valor);
         Query4.Open;

         Query1.Sql.Add('Insert Into Stock_Bodega (Id_Bodega,Id_Articulo,Cantidad,Unid,Nombre,Secuencia) values ('
              + '1' +  ','
              + QBusca2Id_Articulo.AsString + ','
              + QBusca2SInicial.AsString + ',"'
              + Query4.FieldByName('Nombre').AsString + '","'
              + QBuscaNombre.AsString + '",'
              + IntToStr(Query3.FieldbyName('MAX OF Secuencia').AsInteger+1)+')');
         Query4.Close;
       end
      else
        Query1.Sql.Add('Insert Into Stock_Bodega (Id_Bodega,Id_Articulo,Cantidad,Unid,Nombre,Secuencia) values ('
              + '1' +  ','
              + QBusca2Id_Articulo.AsString + ','
              + QBusca2SInicial.AsString + ',"'
              + 'Unidad' + '","'
              + QBuscaNombre.AsString + '",'
              + IntToStr(Query3.FieldbyName('MAX OF Secuencia').AsInteger+1)+')');
      Query1.ExecSql;

      //Grabando a Archivo
      Write(Arch,QBusca2Id_Articulo.AsString);
      WriteLn(Arch,'   '+ QBusca2Nombre.AsString);
      QBusca2.Next;
    end;
   QBusca2.Close;

   QBusca.Close;
   QBusca2.Close;
   Query1.Close;
   Query2.Close;
   Flush(Arch);
   CloseFile(Arch);
   BProcesa.Cursor:=CrDefault;
   ShowMessage('Proceso Terminado');
end;

Procedure LimpiaReceta_ingrediente;
var  Arch:TextFile;

begin
   with FrmDetecta do begin
   Query1.Sql.Clear;
   Query1.Sql.Add('SELECT * FROM receta_ingrediente C '
   +'WHERE (C.Id_Articulo Not IN (SELECT Id_Articulo FROM Articulo)) '
   +'Order By C.Id_Articulo');
   Query1.Open;
   AssignFile(Arch,'Conver.Txt');
   {$I-}
   Rewrite(Arch);
   {$I+}
   WriteLn(Arch,'Registros de Receta_ingrediente que no estan en Articulo y que fueron Borrados');
   WriteLn(Arch,' ');
   Query1.First;
   while Not Query1.Eof do
    begin
       Write(Arch,Query1.FieldByName('Id_Articulo').AsString);
       Query1.Next;
    end;
   Flush(Arch);
   CloseFile(Arch);
   Query1.Close;
   Query1.Sql.Clear;
   Query1.Sql.Add('DELETE FROM Receta_ingrediente C'
          +' WHERE (C.Id_Articulo Not IN (SELECT Id_Articulo FROM Articulo))');
   Query1.ExecSQL;
   end;

end;

Procedure LimpiaSubReceta_ingrediente;
var  Arch:TextFile;

begin
   with FrmDetecta do begin
   Query1.Sql.Clear;
   Query1.Sql.Add('SELECT * FROM subreceta_ingrediente C '
   +'WHERE (C.Id_Articulo Not IN (SELECT Id_Articulo FROM Articulo)) '
   +'Order By C.Id_Articulo');
   Query1.Open;
   AssignFile(Arch,'Conver.Txt');
   {$I-}
   Rewrite(Arch);
   {$I+}
   WriteLn(Arch,'Registros de SubReceta_ingrediente que no estan en Articulo y que fueron Borrados');
   WriteLn(Arch,' ');
   Query1.First;
   while Not Query1.Eof do
    begin
       Write(Arch,Query1.FieldByName('Id_Articulo').AsString);
       Query1.Next;
    end;
   Flush(Arch);
   CloseFile(Arch);
   Query1.Close;
   Query1.Sql.Clear;
   Query1.Sql.Add('DELETE FROM SubReceta_ingrediente C'
          +' WHERE (C.Id_Articulo Not IN (SELECT Id_Articulo FROM Articulo))');
   Query1.ExecSQL;
   end;

end;

end.
