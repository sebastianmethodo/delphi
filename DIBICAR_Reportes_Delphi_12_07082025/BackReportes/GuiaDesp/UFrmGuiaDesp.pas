unit UFrmGuiaDesp;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db, ExtCtrls, DBCtrls, Calendar,
  Mask, ComCtrls,DECGRAL, Vcl.OleServer, ExcelXP, Variants, Shared,
  Data.Win.ADODB, QuickRpt, Excel2000;

type
  TFrmGuiaDesp = class(TForm)
    Button1: TButton;
    Panel1: TPanel;
    Panel3: TPanel;
    Button2: TButton;
    DataSource1: TDataSource;
    guias: TDBLookupComboBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Panel4: TPanel;
    Label6: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    CheckBox1: TCheckBox;
    CheckBox3: TCheckBox;
    CheckBox4: TCheckBox;
    Panel5: TPanel;
    CheckBox5: TCheckBox;
    Label7: TLabel;
    proveedores: TDBLookupComboBox;
    DataSource3: TDataSource;
    GroupBox1: TGroupBox;
    rbact: TRadioButton;
    rbhist: TRadioButton;
    Hola: TButton;
    rb_guia: TRadioButton;
    rb_creacion: TRadioButton;
    Panel9: TPanel;
    chk_excel: TCheckBox;
    Excel: TExcelApplication;
    SaveDialog1: TSaveDialog;
    qGuia: TADOQuery;
    qProveedor: TADOQuery;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure checkbox1Click(Sender: TObject);
    procedure checkbox3Click(Sender: TObject);
    procedure checkbox4Click(Sender: TObject);
    procedure CheckBox5Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure CheckBox4MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox2MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox5MouseDown(Sender: TObject; Button: TMouseButton;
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
  FrmGuiaDesp: TFrmGuiaDesp;
  d:integer;
implementation

uses ufrmRptGuiasDetalle,UFrmAyuda, DmBD, UFrmFirma, FuncionesGenericasMethodo;



{$R *.DFM}

procedure TFrmGuiaDesp.Button1Click(Sender: TObject);
var
   s,check1,check2,check3,check5,Filtro: string;

   {Variables para Exportacion}
   Hoja:_WorkSheet;
   color:OleVariant;
   NombreLocal,DireccionLocal,TelefonoLocal:string;
   Fila:integer;
   DestinoFile,NombreFamilia,Fechas:string;
   SubTotal,SubTotalFlete:real;
   Estado, Unidad:string;
   GeneroArchivo:Boolean;
   {-}
begin
  check1:='';
  check2:='';
  check3:='';
  check5:='';
  Filtro:='Filtro: ';

  if (checkbox1.checked) then begin
      check1:=' and (g.Nguia='''+guias.Text+''')';
      Filtro:=Filtro + ' Guia nº '+guias.Text+'.   ';
  end;

  if (checkbox3.checked=true) then begin
      If rb_guia.Checked then
        check3:=' and (g.fecha between '''+FECHABD(desde.date)+''' and '''+FECHABD(hasta.date)+''')'
      else
        check3:=' and (g.fecha_sistema between '''+FECHABD(desde.date)+''' and '''+FECHABD(hasta.date)+''')';

      Filtro:=Filtro + ' Fecha Desde:'+FECHAch(desde.date)+' - Hasta:'+FECHAch(hasta.date)+'.   ';
  end;

  if (checkbox5.checked=true) then begin
      check5:=' and (p.id_proveedor='+IntToStr(proveedores.KeyValue)+')';
      Filtro:=Filtro + ' Prov: '+proveedores.Text+'.   ';
  end;

  If rbact.Checked then
    s:='select g.id_guia, g.nguia, g.fecha, IIF(g.estado=''S'',''NO ASOCIADA'',''ASOCIADA'') as estado, '
         +'g.id_proveedor, p.nombre as [NomOperador], d.id_articulo, d.cantidad, d.precio, '
         +'d.cantidad2, d.precio2,a.nombre, g.fletetotal, d.fleteunit, d.desc_monto, d.recargo_monto, u.nombre as unidad, '
         {
           Formulas obtenidas del backoffice
           08/06/2022
         }
         +'((d.precio2*d.cantidad2)-d.desc_monto)*((a.impuesto2/100)) as IMP2, '
         +'((d.precio2*d.cantidad2)-d.desc_monto+d.recargo_monto+d.fleteunit)*((a.impuesto1/100)) as IVA '
         +'from guia g, detalle_guia d, articulo a, proveedor p, unidad u, conversion_unid c '
         +'where g.id_guia=d.id_guia and d.id_articulo=a.id_articulo and g.id_proveedor=p.id_proveedor '
         +'and c.ID_UNID_COMPRA=u.ID_UNIDAD and d.id_articulo=c.id_articulo '
         +check1
         +check2
         +check3
         +check5
         +' order by p.id_proveedor,g.id_guia '
  else
    s:='select g.id_guia, g.nguia, g.fecha, IIF(g.estado=''S'',''NO ASOCIADA'',''ASOCIADA'') as estado, '
         +'g.id_proveedor, p.nombre as [NomOperador], d.id_articulo, d.cantidad, d.precio, '
         +'d.cantidad2, d.precio2,a.nombre, g.fletetotal, d.fleteunit, d.desc_monto, d.recargo_monto, u.nombre as unidad, '
         {
           Formulas obtenidas del backoffice
           08/06/2022
         }
         +'((d.precio2*d.cantidad2)-d.desc_monto)*((a.impuesto2/100)) as IMP2, '
         +'((d.precio2*d.cantidad2)-d.desc_monto+d.recargo_monto+d.fleteunit)*((a.impuesto1/100)) as IVA '
         +'from guiahist g, detalle_guiahist d, articulo a, proveedor p, unidad u, conversion_unid c '
         +'where g.id_guia=d.id_guia and d.id_articulo=a.id_articulo and g.id_proveedor=p.id_proveedor '
         +'and c.ID_UNID_COMPRA=u.ID_UNIDAD and d.id_articulo=c.id_articulo '
         +check1
         +check2
         +check3
         +check5
         +' order by p.id_proveedor,g.id_guia ';


  frmRptGuiaDetalle.Q1.sql.clear;
  frmRptGuiaDetalle.Q1.sql.add(s);
  frmRptGuiaDetalle.Q1.Open;

  frmRptGuiaDetalle.Filtro.caption:=Filtro;

  if not(frmRptGuiaDetalle.Q1.EOF) then begin
    if chk_excel.Checked then begin
          s:='select nombre, direccion,telefono from conf_sistema';
          PQueryADO(ModuloBD.Q3,s,'o','seleccionando datos del local');
          NombreLocal:=ModuloBD.Q3.fieldbyname('nombre').asstring;
          DireccionLocal:=ModuloBD.Q3.fieldbyname('direccion').asstring;
          TelefonoLocal:=ModuloBD.Q3.fieldbyname('telefono').asstring;

          //Lo primero que hacemos antes de salir es guardarlo
          FormatSettings.ShortDateFormat:='yyyymmdd';
          Fechas:=DatetoStr(Desde.DateTime)+'_'+DatetoStr(Hasta.DateTime);
          SaveDialog1.FileName:='Guias_Despacho'+Fechas+'.xls';
          if SaveDialog1.Execute then begin
            DestinoFile:=SaveDialog1.FileName;
            GeneroArchivo:=True;
          end
          else
             GeneroArchivo:=False;

          if GeneroArchivo then begin
                s:=FrmRptGuiaDetalle.Q1.SQL.Text;
                PQueryADO(ModuloBD.Q3,s,'o','');

                FormatSettings.ShortDateFormat:='dd-mm-yyyy';
                Fechas:=DatetoStr(Desde.DateTime)+' al '+DatetoStr(Hasta.DateTime);

                // Abrimos excel
                Excel.Connect;

                // Creamos un nuevo libro con tres hojas (predeterminado)
                Excel.Workbooks.Add( NULL, 0 );

                {
                  Con esto oculto el archivo que se esta generando
                  01/04/2020
                  by A.N.
                }
                Excel.Visible[0]:=False;

                // Apuntamos a la primera hoja y le cambiamos el nombre
                Hoja := Excel.Worksheets.Item[1] as _WorkSheet;
                Hoja.Name := 'Guias Despacho';

                //Generar el encabezado del archivo excel y determino propiedades gráficas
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

                Hoja.Cells.Item[4, 1] := 'Fecha: '+Fechas;
                Hoja.Range['A4','C4'].MergeCells := True;
                Hoja.Range['A4','C4'].Font.Bold := True;
                Hoja.Range['A4','C4'].Font.Color := clBlack;
                Hoja.Range['A4','C4'].Borders.Color := clBlack;
                Hoja.Range['A4','C4'].Interior.Color := clMoneyGreen;

                //TITULO DEL REPORTE
                Hoja.Cells.Item[6, 1] := 'GUIAS DE DESPACHO';
                Hoja.Range['A6','P6'].Font.Bold := True;
                Hoja.Range['A6','P6'].Font.Color := clBlack;
                Hoja.Range['A6','P6'].MergeCells := True;
                Hoja.Range['A6','P6'].Borders.Color := clBlack;
                Hoja.Range['A6','P6'].Interior.Color := clMoneyGreen;
                Hoja.Range['A6','P6'].HorizontalAlignment := xlCenter;

                //ENCABEZADOS DE LOS DATOS
                Hoja.Cells.Item[7, 1] := 'Nº GUIA';
                Hoja.Range['A7','A7'].Font.Bold := True;
                Hoja.Range['A7','A7'].Font.Color := clBlack;
                Hoja.Range['A7','A7'].Borders.Color := clBlack;
                Hoja.Range['A7','A7'].Interior.Color := clMoneyGreen;
                Hoja.Range['A7','A7'].HorizontalAlignment := xlCenter;
                Hoja.Range['A7','A7'].WrapText := True;

                Hoja.Cells.Item[7, 2] := 'FECHA';
                Hoja.Range['B7','B7'].Font.Bold := True;
                Hoja.Range['B7','B7'].Font.Color := clBlack;
                Hoja.Range['B7','B7'].Borders.Color := clBlack;
                Hoja.Range['B7','B7'].Interior.Color := clMoneyGreen;
                Hoja.Range['B7','B7'].HorizontalAlignment := xlCenter;
                Hoja.Range['B7','B7'].WrapText := True;

                Hoja.Cells.Item[7, 3] := 'GUIA ASOCIADA?';
                Hoja.Range['C7','C7'].Font.Bold := True;
                Hoja.Range['C7','C7'].Font.Color := clBlack;
                Hoja.Range['C7','C7'].Borders.Color := clBlack;
                Hoja.Range['C7','C7'].Interior.Color := clMoneyGreen;
                Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;
                Hoja.Range['C7','C7'].WrapText := True;

                Hoja.Cells.Item[7, 4] := 'NOMBRE PROVEEDOR';
                Hoja.Range['D7','D7'].Font.Bold := True;
                Hoja.Range['D7','D7'].Font.Color := clBlack;
                Hoja.Range['D7','D7'].Borders.Color := clBlack;
                Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
                Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;
                Hoja.Range['D7','D7'].WrapText := True;

                Hoja.Cells.Item[7, 5] := 'CODIGO ARTICULO';
                Hoja.Range['E7','E7'].Font.Bold := True;
                Hoja.Range['E7','E7'].Font.Color := clBlack;
                Hoja.Range['E7','E7'].Borders.Color := clBlack;
                Hoja.Range['E7','E7'].Interior.Color := clMoneyGreen;
                Hoja.Range['E7','E7'].HorizontalAlignment := xlCenter;
                Hoja.Range['E7','E7'].WrapText := True;

                Hoja.Cells.Item[7, 6] := 'NOMBRE ARTICULO';
                Hoja.Range['F7','F7'].Font.Bold := True;
                Hoja.Range['F7','F7'].Font.Color := clBlack;
                Hoja.Range['F7','F7'].Borders.Color := clBlack;
                Hoja.Range['F7','F7'].Interior.Color := clMoneyGreen;
                Hoja.Range['F7','F7'].HorizontalAlignment := xlCenter;
                Hoja.Range['F7','F7'].WrapText := True;

                Hoja.Cells.Item[7, 7] := 'UNIDAD';
                Hoja.Range['G7','G7'].Font.Bold := True;
                Hoja.Range['G7','G7'].Font.Color := clBlack;
                Hoja.Range['G7','G7'].Borders.Color := clBlack;
                Hoja.Range['G7','G7'].Interior.Color := clMoneyGreen;
                Hoja.Range['G7','G7'].HorizontalAlignment := xlCenter;
                Hoja.Range['G7','G7'].WrapText := True;

                Hoja.Cells.Item[7, 8] := 'CANTIDAD';
                Hoja.Range['H7','H7'].Font.Bold := True;
                Hoja.Range['H7','H7'].Font.Color := clBlack;
                Hoja.Range['H7','H7'].Borders.Color := clBlack;
                Hoja.Range['H7','H7'].Interior.Color := clMoneyGreen;
                Hoja.Range['H7','H7'].HorizontalAlignment := xlCenter;
                Hoja.Range['H7','H7'].WrapText := True;

                Hoja.Cells.Item[7, 9] := 'PRECIO';
                Hoja.Range['I7','I7'].Font.Bold := True;
                Hoja.Range['I7','I7'].Font.Color := clBlack;
                Hoja.Range['I7','I7'].Borders.Color := clBlack;
                Hoja.Range['I7','I7'].Interior.Color := clMoneyGreen;
                Hoja.Range['I7','I7'].HorizontalAlignment := xlCenter;
                Hoja.Range['I7','I7'].WrapText := True;

                Hoja.Cells.Item[7, 10] := 'DESCUENTO';
                Hoja.Range['J7','J7'].Font.Bold := True;
                Hoja.Range['J7','J7'].Font.Color := clBlack;
                Hoja.Range['J7','J7'].Borders.Color := clBlack;
                Hoja.Range['J7','J7'].Interior.Color := clMoneyGreen;
                Hoja.Range['J7','J7'].HorizontalAlignment := xlCenter;
                Hoja.Range['J7','J7'].WrapText := True;

                Hoja.Cells.Item[7, 11] := 'RECARGO';
                Hoja.Range['K7','K7'].Font.Bold := True;
                Hoja.Range['K7','K7'].Font.Color := clBlack;
                Hoja.Range['K7','K7'].Borders.Color := clBlack;
                Hoja.Range['K7','K7'].Interior.Color := clMoneyGreen;
                Hoja.Range['K7','K7'].HorizontalAlignment := xlCenter;
                Hoja.Range['K7','K7'].WrapText := True;

                Hoja.Cells.Item[7, 12] := 'FLETE UNITARIO';
                Hoja.Range['L7','L7'].Font.Bold := True;
                Hoja.Range['L7','L7'].Font.Color := clBlack;
                Hoja.Range['L7','L7'].Borders.Color := clBlack;
                Hoja.Range['L7','L7'].Interior.Color := clMoneyGreen;
                Hoja.Range['L7','L7'].HorizontalAlignment := xlCenter;
                Hoja.Range['L7','L7'].WrapText := True;

                Hoja.Cells.Item[7, 13] := 'SUBTOTAL FLETE';
                Hoja.Range['M7','M7'].Font.Bold := True;
                Hoja.Range['M7','M7'].Font.Color := clBlack;
                Hoja.Range['M7','M7'].Borders.Color := clBlack;
                Hoja.Range['M7','M7'].Interior.Color := clMoneyGreen;
                Hoja.Range['M7','M7'].HorizontalAlignment := xlCenter;
                Hoja.Range['M7','M7'].WrapText := True;

                Hoja.Cells.Item[7, 14] := 'IVA';
                Hoja.Range['N7','N7'].Font.Bold := True;
                Hoja.Range['N7','N7'].Font.Color := clBlack;
                Hoja.Range['N7','N7'].Borders.Color := clBlack;
                Hoja.Range['N7','N7'].Interior.Color := clMoneyGreen;
                Hoja.Range['N7','N7'].HorizontalAlignment := xlCenter;
                Hoja.Range['N7','N7'].WrapText := True;

                Hoja.Cells.Item[7, 15] := 'IMP2';
                Hoja.Range['O7','O7'].Font.Bold := True;
                Hoja.Range['O7','O7'].Font.Color := clBlack;
                Hoja.Range['O7','O7'].Borders.Color := clBlack;
                Hoja.Range['O7','O7'].Interior.Color := clMoneyGreen;
                Hoja.Range['O7','O7'].HorizontalAlignment := xlCenter;
                Hoja.Range['O7','O7'].WrapText := True;

                Hoja.Cells.Item[7, 16] := 'SUBTOTAL';
                Hoja.Range['P7','P7'].Font.Bold := True;
                Hoja.Range['P7','P7'].Font.Color := clBlack;
                Hoja.Range['P7','P7'].Borders.Color := clBlack;
                Hoja.Range['P7','P7'].Interior.Color := clMoneyGreen;
                Hoja.Range['P7','P7'].HorizontalAlignment := xlCenter;
                Hoja.Range['P7','P7'].WrapText := True;

                //Determinamos los anchos de columnas
                Hoja.Range['A1','A1'].ColumnWidth:= 11; {1}
                Hoja.Range['B1','B1'].ColumnWidth:= 11; {2}
                Hoja.Range['C1','C1'].ColumnWidth:= 10; {3}
                Hoja.Range['D1','D1'].ColumnWidth:= 60; {4}
                Hoja.Range['E1','E1'].ColumnWidth:= 10; {5}
                Hoja.Range['F1','F1'].ColumnWidth:= 40; {6}
                Hoja.Range['G1','G1'].ColumnWidth:= 12; {7}
                Hoja.Range['H1','H1'].ColumnWidth:= 11; {8}
                Hoja.Range['I1','I1'].ColumnWidth:= 12; {9}
                Hoja.Range['J1','J1'].ColumnWidth:= 12; {10}
                Hoja.Range['K1','K1'].ColumnWidth:= 12; {11}
                Hoja.Range['L1','L1'].ColumnWidth:= 12; {12}
                Hoja.Range['M1','M1'].ColumnWidth:= 12; {13}
                Hoja.Range['N1','N1'].ColumnWidth:= 12; {14}
                Hoja.Range['O1','O1'].ColumnWidth:= 12; {15}
                Hoja.Range['P1','P1'].ColumnWidth:= 12; {16}

                Fila:=8;
                while Not(ModuloBD.Q3.Eof) do begin
                   if (fila mod 2)=0 then
                      color:=clWhite
                   else
                      color:=clSilver;

                   if ModuloBD.Q3.FieldByName('estado').AsString = 'ASOCIADA' then
                      Estado:='SI'
                   else
                      Estado:='NO';


                   SubTotal:=(ModuloBD.Q3.FieldByName('cantidad2').AsFloat*ModuloBD.Q3.FieldByName('precio2').AsFloat)
                              +(ModuloBD.Q3.FieldByName('cantidad2').AsFloat*ModuloBD.Q3.FieldByName('fleteunit').AsFloat)
                              +ModuloBD.Q3.FieldByName('recargo_monto').AsFloat
                              +ModuloBD.Q3.FieldByName('imp2').AsFloat
                              +ModuloBD.Q3.FieldByName('iva').AsFloat
                              -ModuloBD.Q3.FieldByName('desc_monto').AsFloat;

                   SubTotalFlete:=ModuloBD.Q3.FieldByName('cantidad2').AsFloat*ModuloBD.Q3.FieldByName('fleteunit').AsFloat;

                   Hoja.Cells.Item[fila, 1] := ModuloBD.Q3.FieldByName('nguia').AsString;
                   Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

                   Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].NumberFormat:='@';
                   Hoja.Cells.Item[fila, 2] := ModuloBD.Q3.FieldByName('fecha').AsString;
                   Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

                   Hoja.Cells.Item[fila, 3] := Estado;
                   Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

                   Hoja.Cells.Item[fila, 4] := ModuloBD.Q3.FieldByName('nomoperador').AsString;
                   Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

                   Hoja.Cells.Item[fila, 5] := ModuloBD.Q3.FieldByName('id_articulo').AsString;
                   Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

                   Hoja.Cells.Item[fila, 6] := ModuloBD.Q3.FieldByName('nombre').AsString;
                   Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

                   Hoja.Cells.Item[fila, 7] := ModuloBD.Q3.FieldByName('unidad').AsString;
                   Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

                   Hoja.Cells.Item[fila, 8] := ModuloBD.Q3.FieldByName('cantidad2').AsString;
                   Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;

                   Hoja.Cells.Item[fila, 9] := ModuloBD.Q3.FieldByName('precio2').AsString;
                   Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;

                   Hoja.Cells.Item[fila, 10] := ModuloBD.Q3.FieldByName('desc_monto').AsString;
                   Hoja.Range['J'+inttostr(fila),'J'+inttostr(fila)].Interior.Color := color;

                   Hoja.Cells.Item[fila, 11] := ModuloBD.Q3.FieldByName('recargo_monto').AsString;
                   Hoja.Range['K'+inttostr(fila),'K'+inttostr(fila)].Interior.Color := color;

                   Hoja.Cells.Item[fila, 12] := ModuloBD.Q3.FieldByName('fleteunit').AsString;
                   Hoja.Range['L'+inttostr(fila),'L'+inttostr(fila)].Interior.Color := color;

                   Hoja.Cells.Item[fila, 13] := SubTotalFlete;
                   Hoja.Range['M'+inttostr(fila),'M'+inttostr(fila)].Interior.Color := color;

                   Hoja.Cells.Item[fila, 14] := ModuloBD.Q3.FieldByName('iva').AsString;
                   Hoja.Range['N'+inttostr(fila),'N'+inttostr(fila)].Interior.Color := color;

                   Hoja.Cells.Item[fila, 15] := ModuloBD.Q3.FieldByName('imp2').AsString;
                   Hoja.Range['O'+inttostr(fila),'O'+inttostr(fila)].Interior.Color := color;

                   Hoja.Cells.Item[fila, 16] := SubTotal;
                   Hoja.Range['P'+inttostr(fila),'P'+inttostr(fila)].Interior.Color := color;


                   ModuloBD.Q3.Next;
                   Fila:=Fila+1;
                end;


                Excel.ActiveWorkbook.SaveAs( DestinoFile,
                                             EmptyParam, EmptyParam, EmptyParam,
                                             EmptyParam, EmptyParam, xlNoChange,
                                             EmptyParam, EmptyParam, EmptyParam,
                                             EmptyParam, 0);

                Excel.Quit;
                Excel.Disconnect;
          end;
    end;

   frmRptGuiaDetalle.RPT1.preview;

//   qrc_GuiaDespa.Preview;

  end
  else
    showmessage('No Hay Datos Disponibles!!!');

  frmRptGuiaDetalle.Q1.close;
end;

 procedure TFrmGuiaDesp.Button2Click(Sender: TObject);
begin
close;
end;

procedure TFrmGuiaDesp.checkbox1Click(Sender: TObject);
var
  Orden,s:string;
begin

    if checkbox1.Checked then begin
       if rbact.Checked then
          Orden:=' guia '
       else
          Orden:=' guiahist ';

       s:='select id_guia, nguia from '+Orden;
       ModuloBD.SS_Query1.Close;
       ModuloBD.SS_Query1.SQL.Clear;
       ModuloBD.SS_Query1.SQL.Add(s);
       ModuloBD.SS_Query1.Open;
       Guias.Enabled:=True;
    end
    else
        Guias.Enabled:=False;

end;

procedure TFrmGuiaDesp.checkbox3Click(Sender: TObject);
begin
if d=0 then begin
if checkbox3.checked=true then
   begin
     desde.enabled:=true;
      hasta.enabled:=true;
   end else
   begin
     desde.enabled:=false;
     hasta.enabled:=false;
   end;
   checkbox4.checked:=false;
end;
end;

procedure TFrmGuiaDesp.checkbox4Click(Sender: TObject);
begin
if d=4 then begin
guias.Enabled:=false;
proveedores.Enabled:=false;
desde.enabled:=false;
hasta.enabled:=false;
checkbox1.checked:=false;
checkbox3.checked:=false;
checkbox5.checked:=false;
end;
end;

procedure TFrmGuiaDesp.CheckBox5Click(Sender: TObject);
begin
if d=0 then begin
if checkbox5.checked=true then
   proveedores.Enabled:=true else proveedores.Enabled:=false;
checkbox4.checked:=false;
end;
end;

procedure TFrmGuiaDesp.FormActivate(Sender: TObject);
begin
d:=4;
end;

procedure TFrmGuiaDesp.CheckBox4MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=4;
end;

procedure TFrmGuiaDesp.CheckBox1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmGuiaDesp.CheckBox2MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmGuiaDesp.CheckBox5MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmGuiaDesp.CheckBox3MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmGuiaDesp.FormCreate(Sender: TObject);
begin
desde.date:=Date;
hasta.date:=date;
end;


procedure TFrmGuiaDesp.HolaClick(Sender: TObject);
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
