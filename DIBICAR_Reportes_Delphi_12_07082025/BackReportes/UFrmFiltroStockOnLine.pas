unit UFrmFiltroStockOnLine;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, StdCtrls, DBCtrls, ExtCtrls, Shared, Printers, Vcl.OleServer,
  ExcelXP, Variants, Data.Win.ADODB, QuickRpt, Excel2000;

type
  TFrmFiltroRptStockOnLine = class(TForm)
    Button1: TButton;
    Panel2: TPanel;
    bodega: TDBLookupComboBox;
    Chk_Bodega: TCheckBox;
    Button2: TButton;
    GroupBox1: TGroupBox;
    orden_nombre: TRadioButton;
    orden_codigo: TRadioButton;
    Panel1: TPanel;
    Chk_articulo: TCheckBox;
    cbarticulo: TDBLookupComboBox;
    DataSource2: TDataSource;
    Darticulo: TDataSource;
    Panel5: TPanel;
    chk_grupo: TCheckBox;
    cbx_grupo: TDBLookupComboBox;
    DS_Grupo: TDataSource;
    Button3: TButton;
    Panel3: TPanel;
    chk_ArtNoStock: TCheckBox;
    Panel9: TPanel;
    chk_excel: TCheckBox;
    Excel: TExcelApplication;
    SaveDialog1: TSaveDialog;
    qBodega: TADOQuery;
    qArt: TADOQuery;
    qGrupo: TADOQuery;
    qSS1: TADOQuery;
    qSS2: TADOQuery;
    procedure Button2Click(Sender: TObject);
    procedure Chk_BodegaClick(Sender: TObject);
    procedure Chk_articuloClick(Sender: TObject);
    procedure chk_grupoClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure HolaClick(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure PrintEncabezado;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

CONST
  DINNING=1;

  //TIPO DE IMPRESORA
  TMT88II=1;
  TMU200D=2;
  IBM4610=3;
  PTRSTD=4;
  SAMSUMG=5;
  SAMSUNG=6;
  SRP270=7;
  SRP270C=8;
  SRP270C2=9;
  SAMSUNG_ESP=10;
  EPSON_SRP=12;
  OTRO=13;

  horcomp='01:00:00';

  var
  FrmFiltroRptStockOnLine: TFrmFiltroRptStockOnLine;
  PrintType,Printidx,PrintHeight:integer;
  DiaFiscalR:String;

implementation

uses UFrmRptStockOnLine,UFrmAyuda,UFrmFirma, DmBD, UfrmMenu,FuncionesGenericasMethodo;

{$R *.DFM}

Function LocalPrintIdx(vPrinter:string):integer;
var

   vPName,lPrinter,Pname:string;
   i:integer;
   dPName:Pchar;

begin

   LocalPrintIdx:=-100;
   dPname:='0';

   with Printer do  begin

      for i:=0 to printers.count-1 do begin

         if StrRScan(Pchar(Printers[i]),'\')<>nil then begin

            //en W2000 y XP se comparten con \\
            vPName:=StrRScan(Pchar(Printers[i]),'\');
            GetMem(dPName,100*sizeof(char));
            //StrPLCopy(dPName,Printers[i],StrLen(Pchar(Printers[i]))-Strlen(Pchar(vPName)));
            PName:=Copy(Printers[i],StrLen(Pchar(Printers[i]))+2-Strlen(Pchar(vPName)),Strlen(Pchar(vPName)));
            vPrinter:=UpperCase(vPrinter);
            lPrinter:=PName;
            lPrinter:=UpperCase(lPrinter);

         end
         else begin

            vPName:=StrScan(Pchar(Printers[i]),' ');
            GetMem(dPName,100*sizeof(char));
            StrPLCopy(dPName,Printers[i],StrLen(Pchar(Printers[i]))-Strlen(Pchar(vPName))); //Linea Original
            vPrinter:=UpperCase(vPrinter);
            lPrinter:=dPName;
            lPrinter:=UpperCase(lPrinter);

         end;

         if (StrComp(pchar(lPrinter),pchar(vPrinter))=0) then begin

            LocalPrintIdx:=i;
            exit;

         end;

         freemem(dPname);

      end;

   end;

end;


Procedure TFrmFiltroRptStockOnLine.PrintEncabezado;
var

   Nombre,s,Dircliente,Direccion,Telefono,vOperador,Puntaje_actual:string;
   LPidx,i,dmax,lmax:integer;
   NumeroRut:string;
   id_cliente:integer;
   tmp_size:integer;
   tmp_font:string;

begin

   PrintIdx    := 0;
   PrintHeight := 10;

   s := 'select nombre,direccion,telefono,diafiscal from Conf_sistema';
   PQueryADO(ModuloBD.SS_Query1,s,'o','');

   nombre     := ModuloBD.SS_Query1.fieldbyname('nombre').asString;
   direccion  := ModuloBD.SS_Query1.fieldbyname('direccion').asString;
   telefono   := ModuloBD.SS_Query1.fieldbyname('telefono').asString;
   DiaFiscalR := ModuloBD.SS_Query1.fieldbyname('diafiscal').asString;

   s := 'select tipo from Impresora where UPPER(nombre)=''CUENTA''';
   PQueryADO(ModuloBD.SS_Query1,s,'o','');

   PrintType := ModuloBD.SS_Query1.fieldbyname('Tipo').asInteger;
   LPidx     := LocalPrintIdx('CUENTA');

   if (LPIdx<>-100) then begin  //IMPRESORA DEFINIDA EXISTE EN SISTEMA

      Printer.Printerindex := LPIdx;

      Case PrintType of

         TMT88II:
         begin

            PrintHeight:=10;
            Printer.canvas.font.name:='15 cpi';

         end;

         TMU200D:
         begin

            PrintHeight:=10;
            Printer.canvas.font.name:='13.3 cpi';

         end;

         IBM4610:
         begin

            PrintHeight:=10;
            Printer.canvas.font.name:='20 cpi';

         end;

         PTRSTD:
         begin

            PrintHeight:=20;
            Printer.canvas.font.name:=printer.Fonts[0];

         end;

         SAMSUMG:
         begin

            PrintHeight:=20;
            Printer.canvas.font.name:='13.3 cpi';

         end;

         SAMSUNG: Printer.canvas.font.name:='FontA1x1';

         SRP270:
         begin

            PrintHeight:=12;
            Printer.canvas.font.name:='FontA1x1';

         end;

         SRP270C2: Printer.canvas.font.name:='FontA1x1';

         SAMSUNG_ESP: Printer.canvas.font.name:='FontA1x1';

         else begin

               PrintHeight:=Printtype;
               Printer.canvas.font.name:=printer.Fonts[0];

         end;

      end;

   end;

   Printer.BeginDoc;

   PrintIdx:=PrintIdx+1;

   Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,Nombre);
   PrintIdx:=PrintIdx+1;

   Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,Direccion);
   PrintIdx:=PrintIdx+1;

   Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'FONO:'+Telefono);
   PrintIdx:=PrintIdx+1;

   Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'FECHA:'+DiaFiscalR);
   PrintIdx:=PrintIdx+15;

   if   PrintType=SAMSUNG
   then Printer.canvas.font.name:='FontB2x2';

   Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'S T O C K   E N   L I N E A');
   PrintIdx:=PrintIdx+20;

   if   PrintType=SAMSUNG
   then Printer.canvas.font.name:='FontA1x1';

end;

procedure TFrmFiltroRptStockOnLine.Button2Click(Sender: TObject);
begin

   close;

end;

procedure TFrmFiltroRptStockOnLine.Chk_BodegaClick(Sender: TObject);
begin

   if   Chk_Bodega.Checked = true
   then bodega.Enabled:=true
   else bodega.Enabled:=false;

end;

procedure TFrmFiltroRptStockOnLine.Chk_articuloClick(Sender: TObject);
begin

   if Chk_Articulo.Checked then begin

      cbarticulo.Enabled := true;
      chk_grupo.Checked  := false;
      cbx_grupo.Enabled  := false;

   end
   else cbarticulo.Enabled := false;

end;

procedure TFrmFiltroRptStockOnLine.chk_grupoClick(Sender: TObject);
begin

   if Chk_grupo.Checked = true then begin

      chk_articulo.Checked := false;
      cbarticulo.Enabled   := false;
      cbx_grupo.Enabled    := true;

   end
   else cbx_grupo.Enabled := false;

end;

procedure TFrmFiltroRptStockOnLine.Button1Click(Sender: TObject);
Var

   s, Filtro_bodega, Filtro_articulo, Filtro_grupo, orden, FiltroAllBodega, FiltroAllArticulo, FiltroAllGrupo, OrdenaRpt,
   NombreLocal, DireccionLocal, TelefonoLocal, DestinoFile, NombreFamilia, Fechas, Id_Operador : string;

   Hoja:_WorkSheet;

   color:OleVariant;

   Fila, IdTurno : integer;

   GeneroArchivo : boolean;

   StockActual : real;

begin

   Filtro_bodega     := '';
   Filtro_articulo   := '';
   Filtro_grupo      := '';
   FiltroAllBodega   := '';
   FiltroAllArticulo := '';
   FiltroAllGrupo    := '';
   OrdenaRpt         := '';

   FrmRptStockOnLine.sfiltro.Caption  := '';
   FrmRptStockOnLine.sfiltro2.Caption := '';
   FormatSettings.DateSeparator       := '/';
   FormatSettings.ShortDateFormat     := 'DD/MM/YYYY';
   FrmRptStockOnLine.fecha.Caption    := 'FECHA: '+DateToStr(date);

   if chk_bodega.Checked then begin

      Filtro_bodega   := ' and DT.id_bodega='+IntToStr(bodega.KeyValue);
      FiltroAllBodega := ' and s.id_bodega='+IntToStr(bodega.KeyValue);

      FrmRptStockOnLine.sfiltro.Caption := 'BODEGA: '+bodega.Text;

   end
   else FrmRptStockOnLine.sfiltro.Caption := 'BODEGA: TODAS';

   if chk_grupo.Checked then begin

      Filtro_grupo   := ' and A.id_grupo='+IntToStr(cbx_grupo.KeyValue);
      FiltroAllGrupo := ' and a.id_grupo='+IntToStr(cbx_grupo.KeyValue);

      FrmRptStockOnLine.sfiltro2.Caption := 'GRUPO: '+cbx_grupo.Text;

   end
   else FrmRptStockOnLine.sfiltro2.Caption := 'GRUPO: TODOS';

   if chk_articulo.Checked then begin

      Filtro_articulo   := ' and DT.id_articulo='+IntToStr(cbarticulo.KeyValue);
      FiltroAllArticulo := ' and a.id_articulo='+IntToStr(cbarticulo.KeyValue);

   end;

   if orden_nombre.Checked then begin

      orden     := ',A.nombre ';
      OrdenaRpt := ',r.nombre';

   end;

   if orden_codigo.Checked then begin

      orden     := ',DT.id_articulo ';
      OrdenaRpt := ',r.id_articulo';

   end;

   FormatSettings.DateSeparator   := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   s := 'select id_operador from operador where login='''+MainForm.login+'''';
   PQueryADO(ModuloBD.qSS,s,'o','');

   Id_Operador := ModuloBD.qSS.fieldbyname('id_operador').asstring;

   IdTurno := FnSelectTurno;

   if   GetIP(Host, IP, Err)
   then IP := IP
   else IP := '';

   s := 'INSERT INTO operador_transaccion (ID_OPERADOR, LOGIN, ID_TIPO_REGISTRO, FECHA, OBSERVACION, HORA, turno, NUMERO_IP) VALUES ('
      + id_operador + ','
      + '''' + mainform.login + ''','
      + '87,'
      + '''' + DateToStr(date) + ''','
      + '''El operador ' + mainform.login + ' generó un reporte de STOCK EN LINEA'','
      + '''' + TimeToStr(time) + ''','
      + IntToStr(IdTurno)+','
      + '''' + IP + ''')';
   PQueryADO(ModuloBD.qSS, s, 'e', '');

   s := 'DELETE FROM rptstockenlinea';
   PQueryADO(ModuloBD.Q1,s,'e','');

   s := 'select DT.id_articulo, A.nombre, A.precio, A.costoini, A.sinicial, B.nombre as Nombre_Bodega, GA.nombre as Nombre_Grupo, '
      + 'U.nombre as Nombre_Unidad, sum(DT.cantidad) as total_rebaje,DT.id_bodega, SB.cantidad '
      + 'from detmovart_tmp DT, stock_bodega SB, articulo A, grupo_articulos GA, conversion_unid CU, unidad U, bodega B '
      + 'where DT.id_articulo = SB.id_articulo and DT.id_bodega = SB.id_bodega and DT.id_articulo = A.id_articulo and A.id_grupo = GA.id_grupo and '
      + 'DT.id_articulo = CU.id_articulo and CU.id_unid_inventario = U.id_unidad and DT.id_bodega = B.id_bodega '
      + Filtro_bodega
      + Filtro_articulo
      + Filtro_grupo
      + ' group by DT.id_articulo, A.nombre, A.precio, A.costoini, A.sinicial, B.nombre, GA.nombre, U.nombre, DT.id_bodega, SB.cantidad, GA.id_grupo '
      + 'order by GA.id_grupo '+orden;
   PQueryADO(ModuloBD.Q1,s,'o','');

   while not(ModuloBD.Q1.Eof) do begin

      s := 'INSERT INTO rptstockenlinea (id_articulo, nombre, precio, costoini, sinicial, nombre_bodega, nombre_grupo, nombre_unidad, total_rebaje, id_bodega, cantidad) VALUES ('
         + ModuloBD.Q1.FieldByName('id_articulo').AsString + ','
         + '''' + ModuloBD.Q1.FieldByName('nombre').AsString + ''','
         + ModuloBD.Q1.FieldByName('precio').AsString + ','
         + ModuloBD.Q1.FieldByName('costoini').AsString + ','
         + ModuloBD.Q1.FieldByName('sinicial').AsString + ','
         + '''' + ModuloBD.Q1.FieldByName('nombre_bodega').AsString + ''','
         + '''' + ModuloBD.Q1.FieldByName('nombre_grupo').AsString + ''','
         + '''' + ModuloBD.Q1.FieldByName('nombre_unidad').AsString + ''','
         + ModuloBD.Q1.FieldByName('total_rebaje').AsString + ','
         + ModuloBD.Q1.FieldByName('id_bodega').AsString + ','
         + ModuloBD.Q1.FieldByName('cantidad').AsString + ')';

      PQueryADO(ModuloBD.SS_Query2, s, 'e', '');

      ModuloBD.Q1.Next;

   end;

   if chk_ArtNoStock.Checked then begin

      s := 'select a.id_articulo, a.nombre, a.precio, a.costoini, a.sinicial, b.nombre as Nombre_Bodega, ga.nombre as Nombre_Grupo, '
         + 'u.nombre as Nombre_Unidad, 0 as total_rebaje, s.id_bodega, s.cantidad '
         + 'from Articulo a, conversion_unid c, unidad u, Grupo_articulos ga, Stock_Bodega s, Bodega b '
         + 'where a.id_articulo=c.id_articulo and s.id_bodega=b.id_bodega and u.id_unidad=c.id_unid_inventario and ga.id_grupo=a.id_grupo '
         + 'and s.id_articulo=a.id_articulo and b.id_bodega <> 0 and b.merma <> 1 and b.externa = 0 '
         + FiltroAllBodega
         + FiltroAllGrupo
         + FiltroAllArticulo;
      PQueryADO(ModuloBD.Q1,s,'o','');

      while not(ModuloBD.Q1.Eof) do begin

         s := 'select nombre from rptstockenlinea where id_articulo='+ModuloBD.Q1.FieldByName('id_articulo').AsString
            + ' and id_bodega='+ModuloBD.Q1.FieldByName('id_bodega').AsString;
         PQueryADO(ModuloBD.SS_Query2,s,'o','');

         if ModuloBD.SS_Query2.FieldByName('nombre').AsString = '' then begin

            s := 'INSERT INTO rptstockenlinea (id_articulo, nombre, precio, costoini, sinicial, nombre_bodega, nombre_grupo, '
               + 'nombre_unidad, total_rebaje, id_bodega, cantidad) VALUES ('
               + ModuloBD.Q1.FieldByName('id_articulo').AsString + ','
               + '''' + ModuloBD.Q1.FieldByName('nombre').AsString + ''','
               + ModuloBD.Q1.FieldByName('precio').AsString + ','
               + ModuloBD.Q1.FieldByName('costoini').AsString + ','
               + ModuloBD.Q1.FieldByName('sinicial').AsString + ','
               + '''' + ModuloBD.Q1.FieldByName('nombre_bodega').AsString + ''','
               + '''' + ModuloBD.Q1.FieldByName('nombre_grupo').AsString + ''','
               + '''' + ModuloBD.Q1.FieldByName('nombre_unidad').AsString + ''','
               + ModuloBD.Q1.FieldByName('total_rebaje').AsString + ','
               + ModuloBD.Q1.FieldByName('id_bodega').AsString + ','
               + ModuloBD.Q1.FieldByName('cantidad').AsString + ')';

            PQueryADO(ModuloBD.SS_Query2,s,'e','');

         end;

         ModuloBD.Q1.Next;

      end;

   end;

   s := 'select id_articulo, sum(cantidad) as total, id_bodega '
      + 'from consolida_mermas '
      + 'group by id_articulo,id_bodega '
      + 'order by id_bodega,id_articulo';
   PQueryADO(qSS1,s,'o','');

   while not(qSS1.Eof) do begin

      s := 'update rptstockenlinea set total_rebaje=total_rebaje-'+qSS1.FieldByName('total').AsString
         + 'where id_articulo='+qSS1.FieldByName('id_articulo').AsString
         + ' and id_bodega='+qSS1.FieldByName('id_bodega').AsString;
      PQueryADO(qSS2,s,'e','');

      qSS1.Next;

   end;

   s := 'select r.id_articulo, r.nombre, ((r.precio/(1+(a.impuesto2/100)))*0.19)+r.precio as precio, '
      + '((r.costoini/(1+(a.impuesto2/100)))*0.19)+r.costoini as costoini, r.sinicial, r.nombre_bodega, '
      + 'r.nombre_grupo, r.nombre_unidad, r.total_rebaje, r.id_bodega, r.cantidad, a.IMPUESTO2 '
      + 'from rptstockenlinea r, articulo a '
      + 'where r.ID_ARTICULO=a.ID_ARTICULO '
      + 'order by r.id_bodega, r.nombre_grupo '+OrdenaRpt;

   FrmRptStockOnLine.ADOQuery1.Close;
   FrmRptStockOnLine.ADOQuery1.SQL.Clear;
   FrmRptStockOnLine.ADOQuery1.SQL.Add(s);
   FrmRptStockOnLine.ADOQuery1.Open;

   if FrmRptStockOnLine.ADOQuery1.Eof then begin

      ShowMessage('No existen datos disponibles');

   end
   else begin

      if chk_excel.Checked then begin

         s := 'select nombre, direccion,telefono from conf_sistema';
         PQueryADO(ModuloBD.Q3,s,'o','seleccionando datos del local');

         NombreLocal    := ModuloBD.Q3.fieldbyname('nombre').asstring;
         DireccionLocal := ModuloBD.Q3.fieldbyname('direccion').asstring;
         TelefonoLocal  := ModuloBD.Q3.fieldbyname('telefono').asstring;

         s := FrmRptStockOnLine.ADOQuery1.SQL.Text;
         PQueryADO(ModuloBD.Q3,s,'o','');

         FormatSettings.ShortDateFormat := 'yyyymmdd';
         Fechas := DatetoStr(Date);
         SaveDialog1.FileName := 'Listado_Stock_en_Linea'+Fechas+'.xls';

         if SaveDialog1.Execute then begin

            DestinoFile   := SaveDialog1.FileName;
            GeneroArchivo := True;

         end
         else GeneroArchivo:=False;

         if GeneroArchivo then begin

            Excel.Connect;

            Excel.Workbooks.Add( NULL, 0 );

            Excel.Visible[0]:=False;

            Hoja      := Excel.Worksheets.Item[1] as _WorkSheet;
            Hoja.Name := 'Listado Stock en Linea';

            Hoja.Cells.Item[1, 1] := NombreLocal;
            Hoja.Range['A1','B1'].MergeCells := True;
            Hoja.Range['A1','B1'].Font.Bold := True;
            Hoja.Range['A1','B1'].Font.Color := clBlack;
            Hoja.Range['A1','B1'].Borders.Color := clBlack;
            Hoja.Range['A1','B1'].Interior.Color := clMoneyGreen;//clLime;

            Hoja.Cells.Item[2, 1] := 'Dirección: '+DireccionLocal;
            Hoja.Range['A2','B2'].MergeCells := True;
            Hoja.Range['A2','B2'].Font.Bold := True;
            Hoja.Range['A2','B2'].Font.Color := clBlack;
            Hoja.Range['A2','B2'].Borders.Color := clBlack;
            Hoja.Range['A2','B2'].Interior.Color := clMoneyGreen;

            Hoja.Cells.Item[3, 1] := 'Telefono: '+TelefonoLocal;
            Hoja.Range['A3','B3'].MergeCells := True;
            Hoja.Range['A3','B3'].Font.Bold := True;
            Hoja.Range['A3','B3'].Font.Color := clBlack;
            Hoja.Range['A3','B3'].Borders.Color := clBlack;
            Hoja.Range['A3','B3'].Interior.Color := clMoneyGreen;

            Hoja.Cells.Item[4, 1] := 'Fecha: '+DatetoStr(Date);
            Hoja.Range['A4','B4'].MergeCells := True;
            Hoja.Range['A4','B4'].Font.Bold := True;
            Hoja.Range['A4','B4'].Font.Color := clBlack;
            Hoja.Range['A4','B4'].Borders.Color := clBlack;
            Hoja.Range['A4','B4'].Interior.Color := clMoneyGreen;

            Hoja.Cells.Item[6, 1] := 'LISTADO TOMA DE INVENTARIO - EN LINEA';
            Hoja.Range['A6','G6'].Font.Bold := True;
            Hoja.Range['A6','G6'].Font.Color := clBlack;
            Hoja.Range['A6','G6'].MergeCells := True;
            Hoja.Range['A6','G6'].Borders.Color := clBlack;
            Hoja.Range['A6','G6'].Interior.Color := clMoneyGreen;
            Hoja.Range['A6','G6'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[7, 1] := 'CODIGO ARTICULO';
            Hoja.Range['A7','A7'].Font.Bold := True;
            Hoja.Range['A7','A7'].Font.Color := clBlack;
            Hoja.Range['A7','A7'].Borders.Color := clBlack;
            Hoja.Range['A7','A7'].Interior.Color := clMoneyGreen;
            Hoja.Range['A7','A7'].HorizontalAlignment := xlCenter;
            Hoja.Range['A7','A7'].WrapText := True;

            Hoja.Cells.Item[7, 2] := 'NOMBRE ARTICULO';
            Hoja.Range['B7','B7'].Font.Bold := True;
            Hoja.Range['B7','B7'].Font.Color := clBlack;
            Hoja.Range['B7','B7'].Borders.Color := clBlack;
            Hoja.Range['B7','B7'].Interior.Color := clMoneyGreen;
            Hoja.Range['B7','B7'].HorizontalAlignment := xlCenter;
            Hoja.Range['B7','B7'].WrapText := True;

            Hoja.Cells.Item[7, 3] := 'UNIDAD';
            Hoja.Range['C7','C7'].Font.Bold := True;
            Hoja.Range['C7','C7'].Font.Color := clBlack;
            Hoja.Range['C7','C7'].Borders.Color := clBlack;
            Hoja.Range['C7','C7'].Interior.Color := clMoneyGreen;
            Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;

            Hoja.Cells.Item[7, 4] := 'NOMBRE GRUPO';
            Hoja.Range['D7','D7'].Font.Bold := True;
            Hoja.Range['D7','D7'].Font.Color := clBlack;
            Hoja.Range['D7','D7'].Borders.Color := clBlack;
            Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
            Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;
            Hoja.Range['D7','D7'].WrapText := True;

            Hoja.Cells.Item[7, 5] := 'CODIGO BODEGA';
            Hoja.Range['E7','E7'].Font.Bold := True;
            Hoja.Range['E7','E7'].Font.Color := clBlack;
            Hoja.Range['E7','E7'].Borders.Color := clBlack;
            Hoja.Range['E7','E7'].Interior.Color := clMoneyGreen;
            Hoja.Range['E7','E7'].HorizontalAlignment := xlCenter;
            Hoja.Range['E7','E7'].WrapText := True;

            Hoja.Cells.Item[7, 6] := 'NOMBRE BODEGA';
            Hoja.Range['F7','F7'].Font.Bold := True;
            Hoja.Range['F7','F7'].Font.Color := clBlack;
            Hoja.Range['F7','F7'].Borders.Color := clBlack;
            Hoja.Range['F7','F7'].Interior.Color := clMoneyGreen;
            Hoja.Range['F7','F7'].HorizontalAlignment := xlCenter;
            Hoja.Range['F7','F7'].WrapText := True;

            Hoja.Cells.Item[7, 7] := 'STOCK FINAL';
            Hoja.Range['G7','G7'].Font.Bold := True;
            Hoja.Range['G7','G7'].Font.Color := clBlack;
            Hoja.Range['G7','G7'].Borders.Color := clBlack;
            Hoja.Range['G7','G7'].Interior.Color := clMoneyGreen;
            Hoja.Range['G7','G7'].HorizontalAlignment := xlCenter;
            Hoja.Range['G7','G7'].WrapText := True;

            //Determinamos los anchos de columnas
            Hoja.Range['A1','A1'].ColumnWidth:= 11; {1}
            Hoja.Range['B1','B1'].ColumnWidth:= 42; {2}
            Hoja.Range['C1','C1'].ColumnWidth:= 13; {3}
            Hoja.Range['D1','D1'].ColumnWidth:= 24; {4}
            Hoja.Range['E1','E1'].ColumnWidth:= 10; {5}
            Hoja.Range['F1','F1'].ColumnWidth:= 24; {6}
            Hoja.Range['G1','G1'].ColumnWidth:= 12; {7}

            Fila := 8;

            while Not(ModuloBD.Q3.Eof) do begin

               if   (fila mod 2) = 0
               then color:=clWhite
               else color:=clSilver;

               StockActual := ModuloBD.Q3.FieldByName('cantidad').AsFloat+ModuloBD.Q3.FieldByName('total_rebaje').AsFloat;

               Hoja.Cells.Item[fila, 1] := ModuloBD.Q3.FieldByName('id_articulo').AsString;
               Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 2] := ModuloBD.Q3.FieldByName('nombre').AsString;
               Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 3] := ModuloBD.Q3.FieldByName('nombre_unidad').AsString;
               Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 4] := ModuloBD.Q3.FieldByName('nombre_grupo').AsString;
               Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 5] := ModuloBD.Q3.FieldByName('id_bodega').AsString;
               Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 6] := ModuloBD.Q3.FieldByName('nombre_bodega').AsString;
               Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

               Hoja.Cells.Item[fila, 7] := Format('%12.2f', [StockActual]);
               Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

               ModuloBD.Q3.Next;

               Fila := Fila+1;

            end;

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
                                         0);
            Excel.Quit;

            Excel.Disconnect;

         end;

      end;

      FrmRptStockOnLine.QuickRep1.Preview;

   end;

end;

procedure TFrmFiltroRptStockOnLine.HolaClick(Sender: TObject);
begin

   try

      if   not IsForm('TFrmAyuda')
      then Application.CreateForm(TFrmAyuda, FrmAyuda);

      FrmAyuda.ShowModal;

   finally

      FrmAyuda.Free;

   end;

end;

procedure TFrmFiltroRptStockOnLine.Button3Click(Sender: TObject);
Var

   s, Filtro_bodega, Filtro_articulo, Filtro_grupo, orden, OrdenaRpt, TituloCabecera, Punto, Linea, NombreArt, Unidad,
   NomBodega, Cantidad, Blancos, LineaDetalle, FiltroAllBodega, FiltroAllArticulo, FiltroAllGrupo, NomGrupo : string;

   CantBodega, CantRebaje : real;

   CambioTitulo : boolean;

begin

   Filtro_bodega     := '';
   Filtro_articulo   := '';
   Filtro_grupo      := '';
   FiltroAllBodega   := '';
   FiltroAllArticulo := '';
   FiltroAllGrupo    := '';
   OrdenaRpt         := '';
   Orden             := '';

   if chk_bodega.Checked then begin

      Filtro_bodega   := ' and DT.id_bodega = '+IntToStr(bodega.KeyValue);
      FiltroAllBodega := ' and s.id_bodega='+IntToStr(bodega.KeyValue);

   end;

   if chk_grupo.Checked then begin

      Filtro_grupo   := ' and A.id_grupo = '+IntToStr(cbx_grupo.KeyValue);
      FiltroAllGrupo := ' and a.id_grupo='+IntToStr(cbx_grupo.KeyValue);

   end;

   if chk_articulo.Checked then begin

      Filtro_articulo   := ' and DT.id_articulo = '+IntToStr(cbarticulo.KeyValue);
      FiltroAllArticulo := ' and a.id_articulo='+IntToStr(cbarticulo.KeyValue);

   end;

    if orden_nombre.Checked then begin

       orden     := ',A.nombre ';
       OrdenaRpt := ',nombre';

    end;

    if orden_codigo.Checked then begin

       orden     := ',DT.id_articulo ';
       OrdenaRpt := ',id_articulo';

    end;

   s := 'DELETE FROM rptstockenlinea';
   PQueryADO(ModuloBD.Q1,s,'e','');

   FormatSettings.DateSeparator   := '-';
   FormatSettings.ShortDateFormat := 'YYYY-MM-DD';

   s := 'select DT.id_articulo, A.nombre, A.precio, A.costoini, A.sinicial, B.nombre as Nombre_Bodega, GA.nombre as Nombre_Grupo, U.nombre as Nombre_Unidad, '
      + 'sum(DT.cantidad) as total_rebaje,DT.id_bodega, SB.cantidad '
      + 'from detmovart_tmp DT, stock_bodega SB, articulo A, grupo_articulos GA, conversion_unid CU, unidad U, bodega B '
      + 'where DT.id_articulo = SB.id_articulo and DT.id_bodega = SB.id_bodega and DT.id_articulo = A.id_articulo and A.id_grupo = GA.id_grupo '
      + 'and DT.id_articulo = CU.id_articulo and CU.id_unid_inventario = U.id_unidad and DT.id_bodega = B.id_bodega '
      + Filtro_bodega
      + Filtro_articulo
      + Filtro_grupo
      + ' group by DT.id_articulo, A.nombre, A.precio, A.costoini, A.sinicial, B.nombre, GA.nombre, U.nombre, DT.id_bodega, SB.cantidad '
      + 'order by GA.id_grupo,B.nombre'+orden;
   PQueryADO(ModuloBD.Q1,s,'o','');

   while not(ModuloBD.Q1.Eof) do begin

      s := 'INSERT INTO rptstockenlinea (id_articulo, nombre, precio, costoini, sinicial, nombre_bodega, nombre_grupo, nombre_unidad, '
         + 'total_rebaje, id_bodega, cantidad) VALUES ('
         + ModuloBD.Q1.FieldByName('id_articulo').AsString + ','
         + '''' + ModuloBD.Q1.FieldByName('nombre').AsString + ''','
         + ModuloBD.Q1.FieldByName('precio').AsString + ','
         + ModuloBD.Q1.FieldByName('costoini').AsString + ','
         + ModuloBD.Q1.FieldByName('sinicial').AsString + ','
         + '''' + ModuloBD.Q1.FieldByName('nombre_bodega').AsString + ''','
         + '''' + ModuloBD.Q1.FieldByName('nombre_grupo').AsString + ''','
         + '''' + ModuloBD.Q1.FieldByName('nombre_unidad').AsString + ''','
         + ModuloBD.Q1.FieldByName('total_rebaje').AsString + ','
         + ModuloBD.Q1.FieldByName('id_bodega').AsString + ','
         + ModuloBD.Q1.FieldByName('cantidad').AsString + ')';
      PQueryADO(ModuloBD.SS_Query2,s,'e','');

      ModuloBD.Q1.Next;

   end;

   if chk_ArtNoStock.Checked then begin

      s := 'select a.id_articulo, a.nombre, a.precio, a.costoini, a.sinicial, b.nombre as Nombre_Bodega, '
         + 'ga.nombre as Nombre_Grupo, u.nombre as Nombre_Unidad,0 as total_rebaje, s.id_bodega, s.cantidad '
         + 'from Articulo a, conversion_unid c, unidad u, Grupo_articulos ga, Stock_Bodega s, Bodega b '
         + 'where a.id_articulo=c.id_articulo and s.id_bodega=b.id_bodega and '
         + 'u.id_unidad=c.id_unid_inventario and ga.id_grupo=a.id_grupo and '
         + 's.id_articulo=a.id_articulo and b.id_bodega <> 0 and b.merma <> 1 and b.externa = 0 '
         + FiltroAllBodega
         + FiltroAllGrupo
         + FiltroAllArticulo;
      PQueryADO(ModuloBD.Q1,s,'o','');

      while not(ModuloBD.Q1.Eof) do begin

         s := 'select nombre from rptstockenlinea where id_articulo='+ModuloBD.Q1.FieldByName('id_articulo').AsString
            + ' and id_bodega='+ModuloBD.Q1.FieldByName('id_bodega').AsString;
         PQueryADO(ModuloBD.SS_Query2,s,'o','');

         if ModuloBD.SS_Query2.FieldByName('nombre').AsString = '' then begin

            s := 'INSERT INTO rptstockenlinea (id_articulo, nombre, precio, costoini, sinicial, nombre_bodega, nombre_grupo, nombre_unidad, '
               + 'total_rebaje, id_bodega, cantidad) VALUES ('
               + ModuloBD.Q1.FieldByName('id_articulo').AsString + ','
               + '''' + ModuloBD.Q1.FieldByName('nombre').AsString + ''','
               + ModuloBD.Q1.FieldByName('precio').AsString + ','
               + ModuloBD.Q1.FieldByName('costoini').AsString + ','
               + ModuloBD.Q1.FieldByName('sinicial').AsString + ','
               + '''' + ModuloBD.Q1.FieldByName('nombre_bodega').AsString + ''','
               + '''' + ModuloBD.Q1.FieldByName('nombre_grupo').AsString + ''','
               + '''' + ModuloBD.Q1.FieldByName('nombre_unidad').AsString + '''  ,'
               + ModuloBD.Q1.FieldByName('total_rebaje').AsString + ','
               + ModuloBD.Q1.FieldByName('id_bodega').AsString + ','
               + ModuloBD.Q1.FieldByName('cantidad').AsString + ')';
            PQueryADO(ModuloBD.SS_Query2,s,'e','');

         end;

         ModuloBD.Q1.Next;

      end;

   end;

   s := 'select nombre, nombre_unidad, nombre_bodega, nombre_grupo, cantidad, total_rebaje from rptstockenlinea order by nombre_grupo,nombre_bodega ' + OrdenaRpt;
   PQueryADO(ModuloBD.SS_Query2,s,'o','');

   if   ModuloBD.SS_Query2.Eof
   then ShowMessage('No hay datos que mostrar')
   else begin

      PrintEncabezado;

      Linea   := '----------------------------------------';
      Punto   := '.';
      Blancos := '                                      ';

      TituloCabecera := 'NOMBRE                  UNIDAD  CANTIDAD';

      NomBodega := Trim(ModuloBD.SS_Query2.FieldByName('nombre_bodega').AsString);
      NomGrupo  := Trim(ModuloBD.SS_Query2.FieldByName('nombre_grupo').AsString);

      Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,Linea);
      PrintIdx:=PrintIdx+1;

      Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'GRUPO: '+NomGrupo);
      PrintIdx:=PrintIdx+1;

      Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'BODEGA: '+NomBodega);
      PrintIdx:=PrintIdx+1;

      Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,Punto);
      PrintIdx:=PrintIdx+1;

      Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,TituloCabecera);
      PrintIdx:=PrintIdx+1;

      Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,Linea);
      PrintIdx:=PrintIdx+1;

      CambioTitulo := False;

      while not(ModuloBD.SS_Query2.Eof) do begin

         if NomBodega <> Trim(ModuloBD.SS_Query2.FieldByName('nombre_bodega').AsString) then begin

            NomBodega    := Trim(ModuloBD.SS_Query2.FieldByName('nombre_bodega').AsString);
            CambioTitulo := True;

         end;

         if NomGrupo <> Trim(ModuloBD.SS_Query2.FieldByName('nombre_grupo').AsString) then begin

            NomGrupo     := Trim(ModuloBD.SS_Query2.FieldByName('nombre_grupo').AsString);
            CambioTitulo := True;

         end;

         if CambioTitulo then begin

            Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,Linea);
            PrintIdx:=PrintIdx+1;

            Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'GRUPO: '+NomGrupo);
            PrintIdx:=PrintIdx+1;

            Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'BODEGA: '+NomBodega);
            PrintIdx:=PrintIdx+1;

            Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,Punto);
            PrintIdx:=PrintIdx+1;

            Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,TituloCabecera);
            PrintIdx:=PrintIdx+1;

            Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,Linea);
            PrintIdx:=PrintIdx+1;

            CambioTitulo := False;

         end;

         NombreArt  := Copy(ModuloBD.SS_Query2.FieldByName('nombre').AsString,1,22)+Blancos;
         Unidad     := Copy(ModuloBD.SS_Query2.FieldByName('nombre_unidad').AsString,1,5)+Blancos;
         CantBodega := ModuloBD.SS_Query2.FieldByName('cantidad').AsFloat;
         CantRebaje := ModuloBD.SS_Query2.FieldByName('total_rebaje').AsFloat;
         Cantidad   := Format('%12.2f',[CantBodega + CantRebaje]);

         LineaDetalle := Copy(NombreArt,1,24)+Copy(Unidad,1,8)+Trim(Cantidad);

         Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,LineaDetalle);
         PrintIdx:=PrintIdx+1;

         ModuloBD.SS_Query2.Next;

      end;

      Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,Linea);
      PrintIdx:=PrintIdx+5;

      Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,Blancos);

      Printer.EndDoc;

   end;

end;

end.
