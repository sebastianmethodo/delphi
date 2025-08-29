unit UFrmFiltroCentroEntrega;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.DBCtrls, Vcl.ComCtrls, Vcl.StdCtrls, shared,
  Vcl.ExtCtrls, Data.DB, Vcl.OleServer, ExcelXP, Data.Win.ADODB,
  Excel2000;

type
  TFrmFiltroCentroEntrega = class(TForm)
    Panel3: TPanel;
    Label5: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    chk_fecha: TCheckBox;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    Panel1: TPanel;
    Label3: TLabel;
    chk_centroentrega: TCheckBox;
    cbx_centroentrega: TDBLookupComboBox;
    Button1: TButton;
    Button2: TButton;
    Panel4: TPanel;
    Label6: TLabel;
    chk_general: TCheckBox;
    dsCentroEntrega: TDataSource;
    Excel: TExcelApplication;
    SaveDialog1: TSaveDialog;
    StatusBar1: TStatusBar;
    Panel2: TPanel;
    chk_orden: TCheckBox;
    ADOQuery1: TADOQuery;
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure chk_centroentregaClick(Sender: TObject);
    procedure chk_generalClick(Sender: TObject);
    procedure chk_fechaClick(Sender: TObject);
    procedure hastaExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroCentroEntrega: TFrmFiltroCentroEntrega;

implementation

{$R *.dfm}

uses DmBD;

procedure TFrmFiltroCentroEntrega.Button1Click(Sender: TObject);
var

   s, FiltroFechas, FiltroCentroEntrega, FiltroFechaCostos, FiltroCentroEntregaCostos, NombreLocal, DireccionLocal,
   TelefonoLocal, DestinoFile, Fechas, RangoMaximo, RangoMaximoNuevo, IdCentroEntrega, FechaRPT : string;

   LetrasExcel, LetrasExcelNuevo, ArregloFechas : Array of string;

   LETRAS1, LETRAS2 : TCharArray;

   Costo, TotalXFila, TotalXColumna, TotalFinalXFila : real;

   Hoja, Hoja2 : _WorkSheet;

   color : OleVariant;

   Fila, Columna, i, j, IDX, IDX2, ColumnaDeTotales, NumeroVenta, NumeroEventos : integer;

   GeneroArchivo:Boolean;

begin

   LETRAS1 := ['A','B','C','D','E','F','G','H','I','J','K','L','M','N','O','P','Q','R','S','T','U','V','W','X','Y','Z'];

   LETRAS2 := ['A','B','C','D','E','F','G','H','I','J','K','L','M','N','O','P','Q','R','S','T','U','V','W','X','Y','Z'];

   SetLength(LetrasExcel, 700);

   IDX:=0;

   for i := 2 to High(LETRAS1) do begin

      LetrasExcel[IDX] := LETRAS1[i];

      IDX := IDX+1;

   end;

   for i := 0 to High(LETRAS1) do

   for j := 0 to High(LETRAS2) do begin

      LetrasExcel[IDX] := LETRAS1[i]+LETRAS2[j];

      IDX := IDX+1;

   end;


   SetLength(LetrasExcelNuevo, 750);

   IDX := 0;

   for i := 0 to High(LETRAS1) do begin

      LetrasExcelNuevo[IDX] := LETRAS1[i];

      IDX := IDX+1;

   end;

   for i := 0 to High(LETRAS1) do

   for j := 0 to High(LETRAS2) do begin

      LetrasExcelNuevo[IDX] := LETRAS1[i]+LETRAS2[j];

      IDX := IDX+1;

   end;

   FiltroFechas              := '';
   FiltroCentroEntrega       := '';
   FiltroFechaCostos         := '';
   FiltroCentroEntregaCostos := '';

   FormatSettings.DateSeparator   := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   if not(chk_fecha.Checked) then begin

      ShowMessage('Debe seleccionar el rango de fechas que desea consultar!');

      Exit;

   end;

   FormatSettings.ShortDateFormat := 'yyyymmdd';

   Fechas := DatetoStr(Desde.DateTime)+'_'+DatetoStr(Hasta.DateTime);

   SaveDialog1.FileName := 'VentaCentroEntrega'+Fechas+'.xls';

   if SaveDialog1.Execute then begin

      DestinoFile := SaveDialog1.FileName;

      GeneroArchivo := True;

   end
   else GeneroArchivo:=False;

   if GeneroArchivo then begin

      if chk_fecha.Checked then begin

          FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

          FiltroFechas      := ' fecha>='''+DateToStr(desde.DateTime)+''' and fecha<='''+DateToStr(hasta.DateTime)+''' ';

          FiltroFechaCostos := ' and v.fecha>='''+DateToStr(desde.DateTime)+''' and v.fecha<='''+DateToStr(hasta.DateTime)+''' ';

      end;


      if chk_centroentrega.Checked then begin

         FiltroCentroEntrega       := ' and id_centroentrega='+IntToStr(cbx_centroentrega.KeyValue)+' ';

         FiltroCentroEntregaCostos := ' and v.id_centroentrega='+IntToStr(cbx_centroentrega.KeyValue)+' ';

      end;

      StatusBar1.SimpleText := 'PROCESANDO........... ESPERE POR FAVOR.';

      s := 'delete from rptvtacentro_entrega';

      PQueryADO(ModuloBD.Q1,s,'e','');

      s := 'select distinct(fecha) as fecha from ventahist where '
         + FiltroFechas
         + FiltroCentroEntrega
         + ' Order by fecha';

      PQueryADO(ModuloBD.Q1,s,'o','');

      NumeroVenta := ModuloBD.Q1.RecordCount;

      s := 'select id, id_producto, id_centroentrega from ventahist_eventos where '+FiltroFechas;

      PQueryADO(ModuloBD.Q1,s,'o','');

      while not (ModuloBD.Q1.Eof) do begin

         if ModuloBD.Q1.FieldByName('id_centroentrega').AsString='' then begin

            s := 'select c.id_centroentrega '
               + 'from producto p inner join clase_prod_cfg c on p.CLASEPRODUCTO=c.ID_CLASEPRODUCTO '
               + 'where p.id_producto='+ModuloBD.Q1.FieldByName('id_producto').AsString+' and c.ID_PERIODOATENCION=1';

            PQueryADO(ModuloBD.Q2,s,'o','');

            s := 'update ventahist_eventos set id_centroentrega='+ModuloBD.Q2.FieldByName('id_centroentrega').AsString
               + ' where id='+ModuloBD.Q1.FieldByName('id').AsString
               + ' and id_producto='+ModuloBD.Q1.FieldByName('id_producto').AsString;

            PQueryADO(ModuloBD.Q2,s,'e','');

         end;

         ModuloBD.Q1.Next;

      end;

      s := 'select distinct(fecha) as fecha from ventahist_eventos where '
         + FiltroFechas
         + FiltroCentroEntrega
         + ' Order by fecha';

      PQueryADO(ModuloBD.Q1,s,'o','');

      NumeroEventos := ModuloBD.Q1.RecordCount;

      if (NumeroVenta = 0) and (NumeroEventos = 0) then begin

          ShowMessage('No se encontraron registros para la fecha seleccionada');
          Exit;

      end;

      SetLength(ArregloFechas, (NumeroVenta+NumeroEventos));

      s := 'delete from tmpcentroentrega';

      PQueryADO(ModuloBD.Q1,s,'e','');

      s := 'select distinct(fecha) as fecha from ventahist_eventos where '
         + FiltroFechas
         + FiltroCentroEntrega
         + ' UNION ALL '
         + 'select distinct(fecha) as fecha from ventahist where '
         + FiltroFechas
         + FiltroCentroEntrega
         + ' Order by fecha';

      PQueryADO(ModuloBD.Q1,s,'o','');

      while not(ModuloBD.Q1.Eof) do begin

         s := 'select id from tmpcentroentrega where fecha='''+ModuloBD.Q1.FieldByName('fecha').AsString+'''';

         PQueryADO(ModuloBD.Q2,s,'o','');

         if ModuloBD.Q2.FieldByName('id').AsString = '' then begin

            s := 'insert into tmpcentroentrega (fecha) values ('''+ModuloBD.Q1.FieldByName('fecha').AsString+''')';

            PQueryADO(ModuloBD.Q2,s,'e','');

         end;

         ModuloBD.Q1.Next;

      end;

      s := 'select fecha from tmpcentroentrega order by id';

      PQueryADO(ModuloBD.Q1,s,'o','');

      IDX := 0;

      while not(ModuloBD.Q1.Eof) do begin

         ArregloFechas[IDX] := ModuloBD.Q1.FieldByName('fecha').AsString;

         IDX := IDX+1;

         ModuloBD.Q1.Next;

      end;

      s := 'select id_centroentrega from centro_entrega where upper(descripcion)<>''SIN CENTRO ENTREGA'' '
         + FiltroCentroEntrega
         + ' order by id_centroentrega';

      PQueryADO(ModuloBD.Q1,s,'o','');

      while not(ModuloBD.Q1.Eof) do begin

         IdCentroEntrega := ModuloBD.Q1.FieldByName('id_centroentrega').AsString;

         for I := 0 to (IDX-1) do

         if ArregloFechas[I] <> '' then begin

            s := 'insert into rptvtacentro_entrega (id_centroentrega, monto, fecha) values ('
               + IdCentroEntrega+',0,'
               + ''''+ArregloFechas[I]+''')';

            PQueryADO(ModuloBD.Q2,s,'e','');

         end;

         ModuloBD.Q1.Next;

      end;

      RangoMaximo := LetrasExcel[IDX-1];

      s := 'select sum(preciounit*cantidad) as total, fecha, id_centroentrega from ventahist '
         + 'where '
         + FiltroFechas
         + FiltroCentroEntrega
         + ' group by fecha, id_centroentrega';

      PQueryADO(ModuloBD.Q1,s,'o','');

      while not(ModuloBD.Q1.Eof) do begin

         s := 'update rptvtacentro_entrega set monto='
            + ModuloBD.Q1.FieldByName('total').AsString
            + ' where id_centroentrega='+ModuloBD.Q1.FieldByName('id_centroentrega').AsString
            + ' and fecha='''+ModuloBD.Q1.FieldByName('fecha').AsString+'''';

         PQueryADO(ModuloBD.Q2,s,'e','');

         ModuloBD.Q1.Next;

      end;

      s := 'select sum(preciounit*cantidad) as total, fecha, id_centroentrega from ventahist_eventos '
         + 'where '
         + FiltroFechas
         + ' group by fecha, id_centroentrega';

      PQueryADO(ModuloBD.Q1,s,'o','');

      while not(ModuloBD.Q1.Eof) do begin

         s := 'update rptvtacentro_entrega set monto=monto+'
            + ModuloBD.Q1.FieldByName('total').AsString
            + ' where id_centroentrega='+ModuloBD.Q1.FieldByName('id_centroentrega').AsString
            + ' and fecha='''+ModuloBD.Q1.FieldByName('fecha').AsString+'''';

         PQueryADO(ModuloBD.Q2,s,'e','');

         ModuloBD.Q1.Next;

      end;

      s := 'select sum(r.costoporcion*v.cantidad) as total, v.fecha, v.id_centroentrega '
         + 'from ventahist v, producto p LEFT JOIN receta r ON p.id_receta=r.id_receta '
         + ' where v.id_producto=p.id_producto '
         + FiltroFechaCostos
         + FiltroCentroEntregaCostos
         + ' group by v.fecha, v.id_centroentrega';

      PQueryADO(ModuloBD.Q1,s,'o','');

      while not(ModuloBD.Q1.Eof) do begin

         if   ModuloBD.Q1.FieldByName('total').AsString = ''
         then Costo:=0
         else Costo:=ModuloBD.Q1.FieldByName('total').AsFloat*1.19;

         s := 'update rptvtacentro_entrega set costo='
            + FloatToStr(Costo)
            + ' where id_centroentrega='+ModuloBD.Q1.FieldByName('id_centroentrega').AsString
            + ' and fecha='''+ModuloBD.Q1.FieldByName('fecha').AsString+'''';

         PQueryADO(ModuloBD.Q2,s,'e','');

         ModuloBD.Q1.Next;

      end;

      s := 'select sum(total_costo) as total, fecha, id_centroentrega from ventahist_eventos '
         + 'where '
         + FiltroFechas
         + ' group by fecha, id_centroentrega';

      PQueryADO(ModuloBD.Q1,s,'o','');

      while not(ModuloBD.Q1.Eof) do begin

         if   ModuloBD.Q1.FieldByName('total').AsString = ''
         then Costo:=0
         else Costo:=ModuloBD.Q1.FieldByName('total').AsFloat*1.19;

         s := 'update rptvtacentro_entrega set costo=costo+'
            + FloatToStr(Costo)
            + ' where id_centroentrega='+ModuloBD.Q1.FieldByName('id_centroentrega').AsString
            + ' and fecha='''+ModuloBD.Q1.FieldByName('fecha').AsString+'''';

         PQueryADO(ModuloBD.Q2,s,'e','');

         ModuloBD.Q1.Next;

      end;

      s := 'select nombre, direccion,telefono from conf_sistema';

      PQueryADO(ModuloBD.Q1,s,'o','seleccionando datos del local');

      NombreLocal    := ModuloBD.Q1.fieldbyname('nombre').asstring;
      DireccionLocal := ModuloBD.Q1.fieldbyname('direccion').asstring;
      TelefonoLocal  := ModuloBD.Q1.fieldbyname('telefono').asstring;

      FormatSettings.ShortDateFormat := 'dd-mm-yyyy';

      Fechas := DatetoStr(Desde.DateTime)+' al '+DatetoStr(Hasta.DateTime);

      Excel.Connect;

      Excel.Workbooks.Add( NULL, 0 );

      Excel.Visible[0]:=False;

      Excel.Sheets.Add(NULL,Excel.Sheets[Excel.Sheets.Count] as _WorkSheet,NULL, NULL, 0);

      Hoja := Excel.Worksheets.Item[1] as _WorkSheet;

      Hoja.Name := 'Venta Centro Entrega';

      Hoja2 := Excel.Worksheets.Item[2] as _WorkSheet;

      Hoja2.Name := 'Costos Centro Entrega';

      Hoja.Cells.Item[1, 1] := NombreLocal;
      Hoja.Range['A1','C1'].MergeCells := True;
      Hoja.Range['A1','C1'].Font.Bold := True;
      Hoja.Range['A1','C1'].Font.Color := clBlack;
      Hoja.Range['A1','C1'].Borders.Color := clBlack;
      Hoja.Range['A1','C1'].Interior.Color := clMoneyGreen;//clLime;

      Hoja.Cells.Item[2, 1] := 'Dirección: '+DireccionLocal;
      Hoja.Range['A2','C2'].MergeCells := True;
      Hoja.Range['A2','C2'].Font.Bold := True;
      Hoja.Range['A2','C2'].Font.Color := clBlack;
      Hoja.Range['A2','C2'].Borders.Color := clBlack;
      Hoja.Range['A2','C2'].Interior.Color := clMoneyGreen;

      Hoja.Cells.Item[3, 1] := 'Telefono: '+TelefonoLocal;
      Hoja.Range['A3','C3'].MergeCells := True;
      Hoja.Range['A3','C3'].Font.Bold := True;
      Hoja.Range['A3','C3'].Font.Color := clBlack;
      Hoja.Range['A3','C3'].Borders.Color := clBlack;
      Hoja.Range['A3','C3'].Interior.Color := clMoneyGreen;

      Hoja.Cells.Item[4, 1] := 'Fechas: '+Fechas;
      Hoja.Range['A4','C4'].MergeCells := True;
      Hoja.Range['A4','C4'].Font.Bold := True;
      Hoja.Range['A4','C4'].Font.Color := clBlack;
      Hoja.Range['A4','C4'].Borders.Color := clBlack;
      Hoja.Range['A4','C4'].Interior.Color := clMoneyGreen;

      {HOJA 2: COSTOS}
      Hoja2.Cells.Item[1, 1] := NombreLocal;
      Hoja2.Range['A1','C1'].MergeCells := True;
      Hoja2.Range['A1','C1'].Font.Bold := True;
      Hoja2.Range['A1','C1'].Font.Color := clBlack;
      Hoja2.Range['A1','C1'].Borders.Color := clBlack;
      Hoja2.Range['A1','C1'].Interior.Color := clMoneyGreen;//clLime;

      Hoja2.Cells.Item[2, 1] := 'Dirección: '+DireccionLocal;
      Hoja2.Range['A2','C2'].MergeCells := True;
      Hoja2.Range['A2','C2'].Font.Bold := True;
      Hoja2.Range['A2','C2'].Font.Color := clBlack;
      Hoja2.Range['A2','C2'].Borders.Color := clBlack;
      Hoja2.Range['A2','C2'].Interior.Color := clMoneyGreen;

      Hoja2.Cells.Item[3, 1] := 'Telefono: '+TelefonoLocal;
      Hoja2.Range['A3','C3'].MergeCells := True;
      Hoja2.Range['A3','C3'].Font.Bold := True;
      Hoja2.Range['A3','C3'].Font.Color := clBlack;
      Hoja2.Range['A3','C3'].Borders.Color := clBlack;
      Hoja2.Range['A3','C3'].Interior.Color := clMoneyGreen;

      Hoja2.Cells.Item[4, 1] := 'Fechas: '+fechas;
      Hoja2.Range['A4','C4'].MergeCells := True;
      Hoja2.Range['A4','C4'].Font.Bold := True;
      Hoja2.Range['A4','C4'].Font.Color := clBlack;
      Hoja2.Range['A4','C4'].Borders.Color := clBlack;
      Hoja2.Range['A4','C4'].Interior.Color := clMoneyGreen;

      if chk_orden.Checked then begin

         Fila    := 6;
         Columna := 2;

         s := 'select descripcion from centro_entrega where upper(descripcion)<>''SIN CENTRO ENTREGA'' '
            + FiltroCentroEntrega
            + ' order by id_centroentrega';

         PQueryADO(ModuloBD.Q1,s,'o','');

         while not(ModuloBD.Q1.Eof) do begin

            Hoja.Cells.Item[Fila, Columna] := UpperCase(ModuloBD.Q1.FieldByName('descripcion').AsString);

            Columna := Columna+1;

            ModuloBD.Q1.Next;

         end;

         Hoja.Cells.Item[Fila, Columna] := 'TOTALES';

         ColumnaDeTotales := Columna;

         IDX2 := Columna-1;

         RangoMaximoNuevo := LetrasExcelNuevo[IDX2];

         Fila    := 6;

         Columna := 1;

         Hoja.Cells.Item[Fila, Columna] := 'FECHA';

         Fila := 7;

         for I := 0 to (IDX-1) do

         if ArregloFechas[I] <> '' then begin

            Hoja.Cells.Item[Fila, Columna] := ArregloFechas[I];

            Fila := Fila+1;

         end;

         Hoja.Cells.Item[Fila, Columna] := 'TOTALES';

         Hoja.Range['A1','A1'].ColumnWidth := 10;

         for I := 1 to IDX2
         do  Hoja.Range[LetrasExcelNuevo[I]+'1',LetrasExcelNuevo[I]+'1'].ColumnWidth := 20;

         s := 'select id_centroentrega from centro_entrega where upper(descripcion)<>''SIN CENTRO ENTREGA'' '
            + FiltroCentroEntrega
            + ' order by id_centroentrega';

         PQueryADO(ModuloBD.Q1,s,'o','');

         Columna := 2;

         while not(ModuloBD.Q1.Eof) do begin

            s := 'select monto, fecha from rptvtacentro_entrega where id_centroentrega='
               + ModuloBD.Q1.FieldByName('id_centroentrega').AsString
               + ' order by fecha';

            PQueryADO(ModuloBD.Q2,s,'o','');

            Fila := 7;

            TotalXColumna := 0;

            while not(ModuloBD.Q2.Eof) do begin

               TotalXColumna := TotalXColumna+RoundN(ModuloBD.Q2.FieldByName('monto').AsFloat);

               Hoja.Cells.Item[Fila, Columna] := RoundN(ModuloBD.Q2.FieldByName('monto').AsFloat);

               if   (Fila mod 2)=0
               then color := clWhite
               else color := clSilver;

               Hoja.Range['A'+IntToStr(Fila),RangoMaximoNuevo+IntToStr(Fila)].Interior.Color := color;

               Fila := Fila+1;

               ModuloBD.Q2.Next;

            end;

            Hoja.Cells.Item[Fila, Columna] := Format('%12.2f', [TotalXColumna]);

            Columna:=Columna+1;

            ModuloBD.Q1.Next;

         end;

         s := 'select sum(monto) as total from rptvtacentro_entrega group by fecha';

         PQueryADO(ModuloBD.Q1,s,'o','');

         Fila := 7;

         TotalFinalXFila := 0;

         while Not(ModuloBD.Q1.Eof) do begin

            TotalXFila := ModuloBD.Q1.FieldByName('total').AsFloat;

            TotalFinalXFila := TotalFinalXFila+TotalXFila;

            Hoja.Cells.Item[Fila, ColumnaDeTotales] := Format('%12.2f', [TotalXFila]);

            Fila := Fila+1;

            ModuloBD.Q1.Next;

         end;

         Hoja.Cells.Item[Fila, ColumnaDeTotales]:=Format('%12.2f', [TotalFinalXFila]);

         Fila := 6;

         Columna := 2;

         s := 'select descripcion from centro_entrega where upper(descripcion)<>''SIN CENTRO ENTREGA'' '
            + FiltroCentroEntrega
            + ' order by id_centroentrega';

         PQueryADO(ModuloBD.Q1,s,'o','');

         while not(ModuloBD.Q1.Eof) do begin

            Hoja2.Cells.Item[Fila, Columna] := UpperCase(ModuloBD.Q1.FieldByName('descripcion').AsString);

            Columna := Columna+1;

            ModuloBD.Q1.Next;

         end;

         Hoja2.Cells.Item[Fila, Columna] := 'TOTALES';

         ColumnaDeTotales := Columna;

         IDX2 := Columna-1;

         RangoMaximoNuevo := LetrasExcelNuevo[IDX2];

         Fila := 6;

         Columna := 1;

         Hoja2.Cells.Item[Fila, Columna] := 'FECHA';

         Fila := 7;

         for I := 0 to (IDX-1) do

         if ArregloFechas[I] <> '' then begin

            Hoja2.Cells.Item[Fila, Columna] := ArregloFechas[I];

            Fila := Fila+1;

         end;

         Hoja2.Cells.Item[Fila, Columna] := 'TOTALES';

         Hoja2.Range['A1','A1'].ColumnWidth:=10;

         for I := 1 to IDX2
         do  Hoja2.Range[LetrasExcelNuevo[I]+'1',LetrasExcelNuevo[I]+'1'].ColumnWidth:=20;

         s := 'select id_centroentrega from centro_entrega where upper(descripcion)<>''SIN CENTRO ENTREGA'' '
            + FiltroCentroEntrega
            + ' order by id_centroentrega';

         PQueryADO(ModuloBD.Q1,s,'o','');

         Columna := 2;

         while not(ModuloBD.Q1.Eof) do begin

            s := 'select costo, fecha from rptvtacentro_entrega where id_centroentrega='
               + ModuloBD.Q1.FieldByName('id_centroentrega').AsString
               + ' order by fecha';

            PQueryADO(ModuloBD.Q2,s,'o','');

            Fila := 7;

            TotalXColumna := 0;

            while not(ModuloBD.Q2.Eof) do begin

               TotalXColumna := TotalXColumna+ModuloBD.Q2.FieldByName('costo').AsFloat;

               Hoja2.Cells.Item[Fila, Columna] := ModuloBD.Q2.FieldByName('costo').AsFloat;

               if   (Fila mod 2)=0
               then color := clWhite
               else color := clSilver;

               Hoja2.Range['A'+IntToStr(Fila),RangoMaximoNuevo+IntToStr(Fila)].Interior.Color := color;

               Fila := Fila+1;

               ModuloBD.Q2.Next;

            end;

            Hoja2.Cells.Item[Fila, Columna] := Format('%12.2f', [TotalXColumna]);

            Columna := Columna+1;

            ModuloBD.Q1.Next;

         end;

         s := 'select sum(costo) as total from rptvtacentro_entrega group by fecha';

         PQueryADO(ModuloBD.Q1,s,'o','');

         Fila := 7;

         TotalFinalXFila := 0;

         while not(ModuloBD.Q1.Eof) do begin

            TotalXFila := ModuloBD.Q1.FieldByName('total').AsFloat;

            TotalFinalXFila := TotalFinalXFila+TotalXFila;

            Hoja2.Cells.Item[Fila, ColumnaDeTotales] := Format('%12.2f', [TotalXFila]);

            Fila := Fila+1;

            ModuloBD.Q1.Next;

         end;

         Hoja2.Cells.Item[Fila, ColumnaDeTotales]:=Format('%12.2f', [TotalFinalXFila]);

      end
      else begin

         Hoja.Range['A1','A1'].ColumnWidth := 7;
         Hoja.Range['B1','B1'].ColumnWidth := 25;

         Columna := 3;
         Fila    := 6;

         Hoja.Cells.Item[Fila, 1] := 'Código';
         Hoja.Cells.Item[Fila, 2] := 'Centro Entrega (Centro Costo)';

         for I := 0 to (Idx-1) do

         if ArregloFechas[I] <> '' then begin

            Hoja.Cells.Item[Fila, Columna] := ArregloFechas[I];

            Columna := Columna+1;

         end;

         Hoja.Cells.Item[Fila, Columna] := 'TOTALES';

         s := 'select id_centroentrega, descripcion from centro_entrega where upper(descripcion)<>''SIN CENTRO ENTREGA'' '
            + FiltroCentroEntrega
            + ' order by id_centroentrega';

         PQueryADO(ModuloBD.Q1,s,'o','');

         Fila := 7;

         while not(ModuloBD.Q1.Eof) do begin

            if   (Fila mod 2)=0
            then color:=clWhite
            else color:=clSilver;

            Hoja.Cells.Item[Fila, 1] := ModuloBD.Q1.FieldByName('id_centroentrega').AsString;

            Hoja.Range['A'+inttostr(Fila),'A'+inttostr(Fila)].Interior.Color := color;

            Hoja.Cells.Item[Fila, 2] := ModuloBD.Q1.FieldByName('descripcion').AsString;

            Hoja.Range['B'+inttostr(Fila),'B'+inttostr(Fila)].Interior.Color := color;

            Fila := Fila+1;

            ModuloBD.Q1.Next;

         end;

         s := 'select id_centroentrega from centro_entrega where upper(descripcion)<>''SIN CENTRO ENTREGA'' '
            + FiltroCentroEntrega
            + ' order by id_centroentrega';

         PQueryADO(ModuloBD.Q1,s,'o','');

         Fila := 7;

         while not(ModuloBD.Q1.Eof) do begin

            if   (Fila mod 2)=0
            then color:=clWhite
            else color:=clSilver;

            s := 'select id_centroentrega, monto, fecha '
               + 'from rptvtacentro_entrega '
               + 'where id_centroentrega='+ModuloBD.Q1.FieldByName('id_centroentrega').AsString
               + ' order by fecha';

            PQueryADO(ModuloBD.Q2,s,'o','');

            Columna := 3;

            TotalXFila := 0;

            while not(ModuloBD.Q2.Eof) do begin

               TotalXFila := TotalXFila+RoundN(ModuloBD.Q2.FieldByName('monto').AsFloat);

               Hoja.Cells.Item[Fila, Columna] := RoundN(ModuloBD.Q2.FieldByName('monto').AsFloat);

               Hoja.Range['C'+inttostr(Fila),RangoMaximo+inttostr(Fila)].Interior.Color := color;

               Columna := Columna+1;

               ModuloBD.Q2.Next;

            end;

            Hoja.Cells.Item[Fila, Columna] := Format('%12.2f', [TotalXFila]);

            Fila := Fila+1;

            ModuloBD.Q1.Next;

         end;

         Hoja.Cells.Item[Fila, 2] := 'TOTALES';

         s := 'select sum(monto) as total, fecha from rptvtacentro_entrega group by fecha';

         PQueryADO(ModuloBD.Q1,s,'o','');

         Columna := 3;

         TotalXFila := 0;

         while Not(ModuloBD.Q1.Eof) do begin

            TotalXFila := TotalXFila+RoundN(ModuloBD.Q1.FieldByName('total').AsFloat);

            Hoja.Cells.Item[Fila, Columna] := RoundN(ModuloBD.Q1.FieldByName('total').AsFloat);

            Columna := Columna+1;

            ModuloBD.Q1.Next;

         end;

         Hoja.Cells.Item[Fila, Columna] := Format('%12.2f', [TotalXFila]);

         Columna := 3;

         Fila := 6;

         Hoja2.Cells.Item[Fila, 1] := 'Código';
         Hoja2.Cells.Item[Fila, 2] := 'Centro Entrega (Centro Costo)';

         for I := 0 to (Idx-1) do

         if ArregloFechas[I] <> '' then begin

            Hoja2.Cells.Item[Fila, Columna] := ArregloFechas[I];

            Columna := Columna+1;

         end;

         Hoja2.Cells.Item[Fila, Columna] := 'TOTALES';

         s := 'select id_centroentrega, descripcion from centro_entrega where upper(descripcion)<>''SIN CENTRO ENTREGA'' '
            + FiltroCentroEntrega
            + ' order by id_centroentrega';

         PQueryADO(ModuloBD.Q1,s,'o','');

         Fila:=7;

         while not(ModuloBD.Q1.Eof) do begin

            if   (Fila mod 2)=0
            then color:=clWhite
            else color:=clSilver;

            Hoja2.Cells.Item[Fila, 1] := ModuloBD.Q1.FieldByName('id_centroentrega').AsString;

            Hoja2.Range['A'+inttostr(Fila),'A'+inttostr(Fila)].Interior.Color := color;

            Hoja2.Cells.Item[Fila, 2] := ModuloBD.Q1.FieldByName('descripcion').AsString;

            Hoja2.Range['B'+inttostr(Fila),'B'+inttostr(Fila)].Interior.Color := color;

            Fila := Fila+1;

            ModuloBD.Q1.Next;

         end;

         s := 'select id_centroentrega from centro_entrega where upper(descripcion)<>''SIN CENTRO ENTREGA'' '
            + FiltroCentroEntrega
            + ' order by id_centroentrega';

         PQueryADO(ModuloBD.Q1,s,'o','');

         Fila := 7;

         while not(ModuloBD.Q1.Eof) do begin

            if   (Fila mod 2)=0
            then color:=clWhite
            else color:=clSilver;

            s := 'select id_centroentrega, costo, fecha '
               + 'from rptvtacentro_entrega '
               + 'where id_centroentrega='+ModuloBD.Q1.FieldByName('id_centroentrega').AsString
               + ' order by fecha';

            PQueryADO(ModuloBD.Q2,s,'o','');

            Columna := 3;

            TotalXFila := 0;

            while not(ModuloBD.Q2.Eof) do begin

               TotalXFila := TotalXFila+ModuloBD.Q2.FieldByName('costo').AsFloat;

               Hoja2.Cells.Item[Fila, Columna] := ModuloBD.Q2.FieldByName('costo').AsFloat;

               Hoja2.Range['C'+inttostr(Fila),RangoMaximo+inttostr(Fila)].Interior.Color := color;

               Columna := Columna+1;

               ModuloBD.Q2.Next;

            end;

            Hoja2.Cells.Item[Fila, Columna] := Format('%12.2f', [TotalXFila]);

            Fila := Fila+1;

            ModuloBD.Q1.Next;

         end;

         Hoja2.Cells.Item[Fila, 2] := 'TOTALES';

         s := 'select sum(costo) as total, fecha from rptvtacentro_entrega group by fecha';

         PQueryADO(ModuloBD.Q1,s,'o','');

         Columna := 3;

         TotalXFila := 0;

         while Not(ModuloBD.Q1.Eof) do begin

            TotalXFila := TotalXFila+ModuloBD.Q1.FieldByName('total').AsFloat;

            Hoja2.Cells.Item[Fila, Columna] := ModuloBD.Q1.FieldByName('total').AsFloat;

            Columna := Columna+1;

            ModuloBD.Q1.Next;

         end;

         Hoja2.Cells.Item[Fila, Columna] := Format('%12.2f', [TotalXFila]);

      end;

      StatusBar1.SimpleText:='TERMINADO.';

      Excel.ActiveWorkbook.SaveAs( DestinoFile,
                                   EmptyParam,
                                   EmptyParam,
                                   EmptyParam,
                                   EmptyParam,
                                   EmptyParam,
                                   xlNoChange,
                                   EmptyParam,
                                   EmptyParam,
                                   EmptyParam,
                                   EmptyParam,
                                   0 );

      Excel.Quit;

      Excel.Disconnect;

   end;

end;

procedure TFrmFiltroCentroEntrega.Button2Click(Sender: TObject);
begin
  Close;
end;


procedure TFrmFiltroCentroEntrega.chk_centroentregaClick(Sender: TObject);
begin

  if   chk_centroentrega.Checked
  then cbx_centroentrega.Enabled:=True
  else cbx_centroentrega.Enabled:=False;

end;

procedure TFrmFiltroCentroEntrega.chk_fechaClick(Sender: TObject);
begin

  if   chk_fecha.Checked
  then chk_general.Checked:=False
  else chk_general.Checked:=true;

end;

procedure TFrmFiltroCentroEntrega.chk_generalClick(Sender: TObject);
begin

  if   chk_general.Checked
  then chk_fecha.Checked:=False
  else chk_fecha.Checked:=True;

end;

procedure TFrmFiltroCentroEntrega.FormCreate(Sender: TObject);
begin
  Desde.DateTime:=Date;
  Hasta.DateTime:=Date;
end;

procedure TFrmFiltroCentroEntrega.hastaExit(Sender: TObject);
Var
   fecha1,fecha2:string;
   dia1,dia2:TDateTime;
begin
   FormatSettings.DateSeparator := '-';
   FormatSettings.ShortDateFormat:='yyyy-mm-dd';

   Fecha1:=DateToStr(desde.DateTime);
   Fecha2:=DateToStr(hasta.DateTime);
   dia1:=EncodeDate(strtoint(copy(Fecha1,1,4)),
                                    strtoint(copy(Fecha1,6,2)),
                                    strtoint(copy(Fecha1,9,2)));
   dia2:=EncodeDate(strtoint(copy(Fecha2,1,4)),
                                    strtoint(copy(Fecha2,6,2)),
                                    strtoint(copy(Fecha2,9,2)));

   if dia2<dia1 then begin
       Showmessage('La fecha "hasta" no puede ser menor que la fecha "desde"');
       hasta.SetFocus;
   end;
end;

end.
