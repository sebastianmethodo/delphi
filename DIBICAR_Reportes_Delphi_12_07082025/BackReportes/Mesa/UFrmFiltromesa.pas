unit UFrmFiltromesa;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db, UFrmRptmesa, ExtCtrls, DBCtrls, Calendar,
  Mask, ComCtrls,DecGral, Vcl.OleServer, ExcelXP, Shared, Variants;

type
  TFrmFiltroMesa = class(TForm)
    Button1: TButton;
    Panel3: TPanel;
    Button2: TButton;
    Label5: TLabel;
    desde: TDateTimePicker;
    Hola: TButton;
    Label1: TLabel;
    Label2: TLabel;
    hasta: TDateTimePicker;
    Excel2: TExcelApplication;
    SaveDialog1: TSaveDialog;
    Panel4: TPanel;
    chk_excel: TCheckBox;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure CheckBox4MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox2MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox3MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FormCreate(Sender: TObject);
    procedure HolaClick(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroMesa: TFrmFiltroMesa;
  d:integer;
implementation

uses DmBD,UFrmAyuda, FuncionesGenericasMethodo;


{$R *.DFM}


Function Ano(fecha:String):String;
var
   aux:String;
   i: integer;
begin
   for i:=1 to 2 do
   begin
     while(fecha[1]<>'/')do
     delete(fecha,1,1);
     delete(fecha,1,1);
   end;
   aux:=copy(fecha,1,length(fecha));
   Result:=aux;
end;

Function Mes(fecha:String):String;
var
   aux:String;
begin
   aux:='';
   while(fecha[1]<>'/')do
   delete(fecha,1,1);
   delete(fecha,1,1);
   aux:=copy(fecha,1,pos('/',fecha)-1);
   if length(aux)<2 then aux:='0'+aux;
   Result:=aux;
end;

Function Dia(fecha:String):String;
var
   aux:String;
begin
   aux:='';
   aux:=copy(fecha,1,pos('/',fecha)-1);
   if length(aux)<2 then aux:='0'+aux;
   Result:=aux;
end;

procedure TFrmFiltroMesa.Button1Click(Sender: TObject);
var
  FBD,Frep,FHasta: string;
  s:string;
  TotalPropina:real;
  UltimoID,UltimoPropinaEfectivo:integer;

  {Variables para Exportacion}
  Hoja:_WorkSheet;
  color:OleVariant;
  NombreLocal,DireccionLocal,TelefonoLocal:string;
  Fila:integer;
  DestinoFile,NombreFamilia,Fechas:string;
  GeneroArchivo:Boolean;
  {-}
begin
  FBD:=FechaBD(Desde.DateTime);
  FRep:=FechaCh(Desde.DateTime);
  FHasta:=FechaCh(Hasta.DateTime);
  FrmRptMesa.fecha.caption:='';
  FrmRptmesa.ADOQuery1.close;
  FrmRptMesa.fecha.caption:='Día Reporte: '+FRep+' al '+FHasta;
  TotalPropina:=0;
  FormatSettings.DateSeparator:= '-';
  FormatSettings.ShortDateFormat:='yyyy-mm-dd';

  s:='delete from rptdetallemesas';
  PQueryADO(ModuloBD.SS_Query1,s,'e','');

  //totales finales
  s:='SELECT  Sum(Consumo) C,Sum(Descuento) D,Sum(Propina) P'
       +' FROM mesahist m,operador o'
       +' where m.creador=o.id_operador '
       +' and m.fecha>='''+DateToStr(Desde.DateTime)+''' and m.fecha<='''+DateToStr(Hasta.DateTime)+'''';
  PQueryADO(ModuloBD.qSS,s,'o','');
  FrmRptmesa.TConsumo.caption:=Format('%-m',[ModuloBD.qSS.fieldbyname('C').asFloat]);
  FrmRptmesa.TDescuento.caption:=Format('%-m',[ModuloBD.qSS.fieldbyname('D').asFloat]);
  TotalPropina:=ModuloBD.qSS.fieldbyname('P').asFloat;

  s:='select sum(monto_propina) as total from control_propinas_hist '
      +'where fecha>='''+DateToStr(Desde.DateTime)+''' and fecha<='''+DateToStr(Hasta.DateTime)+'''';
  PQueryADO(ModuloBD.qSS,s,'o','');
  TotalPropina:=TotalPropina+ModuloBD.qSS.fieldbyname('total').asFloat;

  FrmRptmesa.TPropina.caption:=Format('%-m',[TotalPropina]);

  s:='SELECT  m.id_mesa, m.numero, m.fecha, m.invitados, m.abierta, m.cerrada, m.consumo, '
         +' m.descuento, m.propina, m.tipo_docto, m.ndoc, o.nombre, t.descripcion, f.monto, '
         +' t.ID_TIPOPAGO as id_tipopago '
         +' FROM mesahist m,operador o,fpago_mesahist f,'
         +' tipo_pago t where m.creador=o.id_operador and f.id_mesa=m.id_mesa and'
         +' f.id_tipopago=t.id_tipopago and f.fecha=m.fecha '
         +' and f.fecha>='''+DateToStr(Desde.DateTime)+''' and f.fecha<='''+DateToStr(Hasta.DateTime)+''' '
         +' UNION ALL '
         +' select m.id_mesa, m.numero, m.fecha, m.invitados, m.abierta, m.cerrada, m.consumo,  '
         +' m.descuento, t.monto_propina as propina, m.tipo_docto, m.ndoc, o.nombre, ''PROPINA EFECTIVO'' as descripcion, '
         +' t.MONTO_PROPINA as monto, ''1100'' as id_tipopago '
         +' from mesahist m, operador o, control_propinas_hist t '
         +' where m.creador=o.id_operador and m.id_mesa=t.id_mesa and m.fecha>='''+DateToStr(Desde.DateTime)+''' '
         +' and m.fecha<='''+DateToStr(Hasta.DateTime)+''' '
         +' order by fecha,id_mesa,tipo_docto,id_tipopago,ndoc';
  PQueryADO(ModuloBD.SS_Query1,s,'o','');
  while Not(ModuloBD.SS_Query1.Eof) do begin
     if UpperCase(ModuloBD.SS_Query1.FieldByName('descripcion').AsString) = 'PROPINA EFECTIVO' then
       UltimoPropinaEfectivo:=UltimoID;

     s:='insert into rptdetallemesas (numero_mesa,fecha,invitados,operador,id_mesa,ndocto,abierta,cerrada,'
           +'consumo,descuento,propina,tipo_docto,id_tipopago,tipo_pago,monto_pagado,monto_propina) '
           +' values ('
           +ModuloBD.SS_Query1.FieldByName('numero').AsString+','
           +''''+ModuloBD.SS_Query1.FieldByName('fecha').AsString+''','
           +ModuloBD.SS_Query1.FieldByName('invitados').AsString+','
           +''''+ModuloBD.SS_Query1.FieldByName('nombre').AsString+''','
           +ModuloBD.SS_Query1.FieldByName('id_mesa').AsString+','
           +ModuloBD.SS_Query1.FieldByName('ndoc').AsString+','
           +''''+ModuloBD.SS_Query1.FieldByName('abierta').AsString+''','
           +''''+ModuloBD.SS_Query1.FieldByName('cerrada').AsString+''','
           +ModuloBD.SS_Query1.FieldByName('consumo').AsString+','
           +ModuloBD.SS_Query1.FieldByName('descuento').AsString+','
           +ModuloBD.SS_Query1.FieldByName('propina').AsString+','
           +''''+ModuloBD.SS_Query1.FieldByName('tipo_docto').AsString+''','
           +ModuloBD.SS_Query1.FieldByName('id_tipopago').AsString+','
           +''''+ModuloBD.SS_Query1.FieldByName('descripcion').AsString+''','
           +ModuloBD.SS_Query1.FieldByName('monto').AsString+','
           +ModuloBD.SS_Query1.FieldByName('propina').AsString+')';
     PQueryADO(ModuloBD.SS_Query2,s,'e','');

     s:='SELECT @@IDENTITY AS ultimo';
     PQueryADO(ModuloBD.qSS,s,'o','');
     UltimoID:=ModuloBD.qSS.FieldByName('ultimo').AsInteger;

     if UpperCase(ModuloBD.SS_Query1.FieldByName('descripcion').AsString) = 'PROPINA EFECTIVO' then begin
         s:='update rptdetallemesas set propina='+ModuloBD.SS_Query1.FieldByName('monto').AsString
              +' where id_rptdetallemesas='+IntToStr(UltimoPropinaEfectivo);
         PQueryADO(ModuloBD.SS_Query2,s,'e','');
     end;


     ModuloBD.SS_Query1.Next;
  end;

  s:='select * from rptdetallemesas';
  FrmRptmesa.ADOQuery1.sql.clear;
  FrmRptmesa.ADOQuery1.sql.add(s);
  FrmRptmesa.ADOQuery1.open;

  if FrmRptmesa.ADOQuery1.EOF then
       showmessage('No hay Datos Disponibles para la fecha seleccionada')
  else begin
          if chk_excel.Checked then begin
              s:='select nombre, direccion,telefono from conf_sistema';
              PQueryADO(ModuloBD.Q1,s,'o','seleccionando datos del local');
              NombreLocal:=ModuloBD.Q1.fieldbyname('nombre').asstring;
              DireccionLocal:=ModuloBD.Q1.fieldbyname('direccion').asstring;
              TelefonoLocal:=ModuloBD.Q1.fieldbyname('telefono').asstring;

              //Lo primero que hacemos antes de salir es guardarlo
              FormatSettings.ShortDateFormat:='yyyymmdd';
              SaveDialog1.FileName:='Detalle_Venta'+DatetoStr(desde.DateTime)+'_'+DateToStr(hasta.DateTime)+'.xls';
              if SaveDialog1.Execute then begin
                DestinoFile:=SaveDialog1.FileName;
                GeneroArchivo:=True;
              end
              else
                 GeneroArchivo:=False;

              if GeneroArchivo then begin
                    FormatSettings.ShortDateFormat:='dd-mm-yyyy';
                    Fechas:=DatetoStr(Desde.DateTime)+' al '+DatetoStr(Hasta.DateTime);

                    // Abrimos excel
                    Excel2.Connect;

                    // Creamos un nuevo libro con tres hojas (predeterminado)
                    Excel2.Workbooks.Add( NULL, 0 );

                    {
                      Con esto oculto el archivo que se esta generando
                      01/04/2020
                      by A.N.
                    }
                    Excel2.Visible[0]:=False;


                    // Apuntamos a la primera hoja y le cambiamos el nombre
                    Hoja := Excel2.Worksheets.Item[1] as _WorkSheet;
                    Hoja.Name := 'Detalle Mesa';

                    //Generar el encabezado del archivo excel y determino propiedades gráficas
                    Hoja.Cells.Item[1, 1] := NombreLocal;
                    Hoja.Range['A1','D1'].MergeCells := True;
                    Hoja.Range['A1','D1'].Font.Bold := True;
                    Hoja.Range['A1','D1'].Font.Color := clBlack;
                    Hoja.Range['A1','D1'].Borders.Color := clBlack;
                    Hoja.Range['A1','D1'].Interior.Color := clMoneyGreen;//clLime;

                    Hoja.Cells.Item[2, 1] := 'Dirección: '+DireccionLocal;
                    Hoja.Range['A2','D2'].MergeCells := True;
                    Hoja.Range['A2','D2'].Font.Bold := True;
                    Hoja.Range['A2','D2'].Font.Color := clBlack;
                    Hoja.Range['A2','D2'].Borders.Color := clBlack;
                    Hoja.Range['A2','D2'].Interior.Color := clMoneyGreen;

                    Hoja.Cells.Item[3, 1] := 'Telefono: '+TelefonoLocal;
                    Hoja.Range['A3','D3'].MergeCells := True;
                    Hoja.Range['A3','D3'].Font.Bold := True;
                    Hoja.Range['A3','D3'].Font.Color := clBlack;
                    Hoja.Range['A3','D3'].Borders.Color := clBlack;
                    Hoja.Range['A3','D3'].Interior.Color := clMoneyGreen;

                    Hoja.Cells.Item[4, 1] := 'Fecha: '+Fechas;
                    Hoja.Range['A4','D4'].MergeCells := True;
                    Hoja.Range['A4','D4'].Font.Bold := True;
                    Hoja.Range['A4','D4'].Font.Color := clBlack;
                    Hoja.Range['A4','D4'].Borders.Color := clBlack;
                    Hoja.Range['A4','D4'].Interior.Color := clMoneyGreen;


                    //TITULO DEL REPORTE
                    Hoja.Cells.Item[6, 1] := 'DETALLE DE MESAS';
                    Hoja.Range['A6','N6'].Font.Bold := True;
                    Hoja.Range['A6','N6'].Font.Color := clBlack;
                    Hoja.Range['A6','N6'].MergeCells := True;
                    Hoja.Range['A6','N6'].Borders.Color := clBlack;
                    Hoja.Range['A6','N6'].Interior.Color := clMoneyGreen;
                    Hoja.Range['A6','N6'].HorizontalAlignment := xlCenter;

                    //ENCABEZADOS DE LOS DATOS
                    Hoja.Cells.Item[7, 1] := 'Nº MESA';
                    Hoja.Range['A7','A7'].Font.Bold := True;
                    Hoja.Range['A7','A7'].Font.Color := clBlack;
                    Hoja.Range['A7','A7'].Borders.Color := clBlack;
                    Hoja.Range['A7','A7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['A7','A7'].HorizontalAlignment := xlCenter;

                    Hoja.Cells.Item[7, 2] := 'FECHA';
                    Hoja.Range['B7','B7'].Font.Bold := True;
                    Hoja.Range['B7','B7'].Font.Color := clBlack;
                    Hoja.Range['B7','B7'].Borders.Color := clBlack;
                    Hoja.Range['B7','B7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['B7','B7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['B7','B7'].WrapText := True;

                    Hoja.Cells.Item[7, 3] := 'Nº INV.';
                    Hoja.Range['C7','C7'].Font.Bold := True;
                    Hoja.Range['C7','C7'].Font.Color := clBlack;
                    Hoja.Range['C7','C7'].Borders.Color := clBlack;
                    Hoja.Range['C7','C7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;

                    Hoja.Cells.Item[7, 4] := 'OPERADOR';
                    Hoja.Range['D7','D7'].Font.Bold := True;
                    Hoja.Range['D7','D7'].Font.Color := clBlack;
                    Hoja.Range['D7','D7'].Borders.Color := clBlack;
                    Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['D7','D7'].WrapText := True;

                    Hoja.Cells.Item[7, 5] := 'Nº CUENTA';
                    Hoja.Range['E7','E7'].Font.Bold := True;
                    Hoja.Range['E7','E7'].Font.Color := clBlack;
                    Hoja.Range['E7','E7'].Borders.Color := clBlack;
                    Hoja.Range['E7','E7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['E7','E7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['E7','E7'].WrapText := True;


                    Hoja.Cells.Item[7, 6] := 'APERTURA';
                    Hoja.Range['F7','F7'].Font.Bold := True;
                    Hoja.Range['F7','F7'].Font.Color := clBlack;
                    Hoja.Range['F7','F7'].Borders.Color := clBlack;
                    Hoja.Range['F7','F7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['F7','F7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['F7','F7'].WrapText := True;

                    Hoja.Cells.Item[7, 7] := 'CIERRE';
                    Hoja.Range['G7','G7'].Font.Bold := True;
                    Hoja.Range['G7','G7'].Font.Color := clBlack;
                    Hoja.Range['G7','G7'].Borders.Color := clBlack;
                    Hoja.Range['G7','G7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['G7','G7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['G7','G7'].WrapText := True;

                    Hoja.Cells.Item[7, 8] := 'CONSUMO';
                    Hoja.Range['H7','H7'].Font.Bold := True;
                    Hoja.Range['H7','H7'].Font.Color := clBlack;
                    Hoja.Range['H7','H7'].Borders.Color := clBlack;
                    Hoja.Range['H7','H7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['H7','H7'].HorizontalAlignment := xlCenter;

                    Hoja.Cells.Item[7, 9] := 'DESCUENTO';
                    Hoja.Range['I7','I7'].Font.Bold := True;
                    Hoja.Range['I7','I7'].Font.Color := clBlack;
                    Hoja.Range['I7','I7'].Borders.Color := clBlack;
                    Hoja.Range['I7','I7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['I7','I7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['I7','I7'].WrapText := True;

                    Hoja.Cells.Item[7, 10] := 'PROPINA';
                    Hoja.Range['J7','J7'].Font.Bold := True;
                    Hoja.Range['J7','J7'].Font.Color := clBlack;
                    Hoja.Range['J7','J7'].Borders.Color := clBlack;
                    Hoja.Range['J7','J7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['J7','J7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['J7','J7'].WrapText := True;

                    Hoja.Cells.Item[7, 11] := 'NOMBRE DOCUMENTO';
                    Hoja.Range['K7','K7'].Font.Bold := True;
                    Hoja.Range['K7','K7'].Font.Color := clBlack;
                    Hoja.Range['K7','K7'].Borders.Color := clBlack;
                    Hoja.Range['K7','K7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['K7','K7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['K7','K7'].WrapText := True;

                    Hoja.Cells.Item[7, 12] := 'Nº DOCTO';
                    Hoja.Range['L7','L7'].Font.Bold := True;
                    Hoja.Range['L7','L7'].Font.Color := clBlack;
                    Hoja.Range['L7','L7'].Borders.Color := clBlack;
                    Hoja.Range['L7','L7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['L7','L7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['L7','L7'].WrapText := True;

                    Hoja.Cells.Item[7, 13] := 'FORMAS DE PAGO';
                    Hoja.Range['M7','M7'].Font.Bold := True;
                    Hoja.Range['M7','M7'].Font.Color := clBlack;
                    Hoja.Range['M7','M7'].Borders.Color := clBlack;
                    Hoja.Range['M7','M7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['M7','M7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['M7','M7'].WrapText := True;

                    Hoja.Cells.Item[7, 14] := 'MONTO';
                    Hoja.Range['N7','N7'].Font.Bold := True;
                    Hoja.Range['N7','N7'].Font.Color := clBlack;
                    Hoja.Range['N7','N7'].Borders.Color := clBlack;
                    Hoja.Range['N7','N7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['N7','N7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['N7','N7'].WrapText := True;

                    //Determinamos los anchos de columnas
                    Hoja.Range['A1','A1'].ColumnWidth:= 13; {1}
                    Hoja.Range['B1','B1'].ColumnWidth:= 11; {2}
                    Hoja.Range['C1','C1'].ColumnWidth:= 8.5;{3}
                    Hoja.Range['D1','D1'].ColumnWidth:= 25; {4}
                    Hoja.Range['E1','E1'].ColumnWidth:= 12; {5}
                    Hoja.Range['F1','F1'].ColumnWidth:= 11; {6}
                    Hoja.Range['G1','G1'].ColumnWidth:= 11; {7}
                    Hoja.Range['H1','H1'].ColumnWidth:= 12; {8}
                    Hoja.Range['I1','I1'].ColumnWidth:= 12; {9}
                    Hoja.Range['J1','J1'].ColumnWidth:= 12; {10}
                    Hoja.Range['K1','K1'].ColumnWidth:= 22; {11}
                    Hoja.Range['L1','L1'].ColumnWidth:= 14; {12}
                    Hoja.Range['M1','M1'].ColumnWidth:= 19; {13}
                    Hoja.Range['N1','N1'].ColumnWidth:= 12; {14}
                    Fila:=8;
                    while Not(FrmRptmesa.ADOQuery1.Eof) do begin
                       if (Fila mod 2)=0 then
                          color:=clWhite
                       else
                          color:=clSilver;

                       Hoja.Cells.Item[fila, 1] := FrmRptmesa.ADOQuery1.FieldByName('numero_mesa').AsString;
                       Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 2] :=  FrmRptmesa.ADOQuery1.FieldByName('fecha').AsString;
                       Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 3] := FrmRptmesa.ADOQuery1.FieldByName('invitados').AsString;;
                       Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 4] := FrmRptmesa.ADOQuery1.FieldByName('operador').AsString;
                       Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 5] := FrmRptmesa.ADOQuery1.FieldByName('id_mesa').AsString;
                       Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 6] := FrmRptmesa.ADOQuery1.FieldByName('abierta').AsString;
                       Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 7] := FrmRptmesa.ADOQuery1.FieldByName('cerrada').AsString;
                       Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 8] := FrmRptmesa.ADOQuery1.FieldByName('consumo').AsString;
                       Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 9] := FrmRptmesa.ADOQuery1.FieldByName('descuento').AsString;
                       Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 10] := FrmRptmesa.ADOQuery1.FieldByName('propina').AsString;
                       Hoja.Range['J'+inttostr(fila),'J'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 11] := FrmRptmesa.ADOQuery1.FieldByName('tipo_docto').AsString;
                       Hoja.Range['K'+inttostr(fila),'K'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 12] := FrmRptmesa.ADOQuery1.FieldByName('ndocto').AsString;
                       Hoja.Range['L'+inttostr(fila),'L'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 13] := FrmRptmesa.ADOQuery1.FieldByName('tipo_pago').AsString;
                       Hoja.Range['M'+inttostr(fila),'M'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 14] := FrmRptmesa.ADOQuery1.FieldByName('monto_pagado').AsString;
                       Hoja.Range['N'+inttostr(fila),'N'+inttostr(fila)].Interior.Color := color;

                       FrmRptmesa.ADOQuery1.Next;
                       Fila:=Fila+1;
                    end;

                    Excel2.ActiveWorkbook.SaveAs( DestinoFile,
                                                  EmptyParam, EmptyParam, EmptyParam,
                                                  EmptyParam, EmptyParam, xlNoChange,
                                                  EmptyParam, EmptyParam, EmptyParam,
                                                  EmptyParam, EmptyParam, 0);

                    Excel2.Quit;
                    Excel2.Disconnect;
              end;
          end;
          FrmRptmesa.quickrep1.preview;
  end;
  FrmRptmesa.ADOQuery1.close;
  frmrptmesa.ADOTable1.close;
end;

 procedure TFrmFiltroMesa.Button2Click(Sender: TObject);
begin
close;
end;

procedure TFrmFiltroMesa.FormActivate(Sender: TObject);
begin
FrmRptmesa.ADOTable1.open;
FormatSettings.ShortDateFormat:='DD/MM/YYYY';
end;

procedure TFrmFiltroMesa.CheckBox4MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=4;
end;

procedure TFrmFiltroMesa.CheckBox1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroMesa.CheckBox2MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroMesa.CheckBox3MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroMesa.FormCreate(Sender: TObject);
begin
    Application.CreateForm(TFrmRptMesa,FrmRptMesa);
    Desde.DateTime:=Date;
    Hasta.DateTime:=Date;
end;

procedure TFrmFiltroMesa.HolaClick(Sender: TObject);
begin
   try
      if not IsForm('TFrmAyuda')
      then Application.CreateForm(TFrmAyuda, FrmAyuda);

      FrmAyuda.ShowModal;
   finally
      FrmAyuda.Free;
   end;
end;

end.
