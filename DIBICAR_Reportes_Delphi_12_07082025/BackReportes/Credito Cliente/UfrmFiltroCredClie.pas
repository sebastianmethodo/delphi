unit UfrmFiltroCredClie;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, DBCtrls, ComCtrls, Db, DBTables, decgral, shared, Variants,
  Vcl.OleServer, ExcelXP;

type
  TFrmFiltroCredClie = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    CheckBox3: TCheckBox;
    Button1: TButton;
    Button2: TButton;
    Label1: TLabel;
    Label2: TLabel;
    hasta: TDateTimePicker;
    desde: TDateTimePicker;
    DBLookupComboBox1: TDBLookupComboBox;
    ComboBox1: TComboBox;
    Qcliente: TQuery;
    DataSource1: TDataSource;
    Qclienteid_cliente: TIntegerField;
    QclienteRUT: TStringField;
    QclienteNOMBRE: TStringField;
    QclienteAPELLIDOS: TStringField;
    QclienteACTIVIDAD: TStringField;
    QclienteDIRECCION: TStringField;
    QclienteCOMUNA: TStringField;
    QclienteCIUDAD: TStringField;
    QclienteTELEFONO_CASA: TStringField;
    QclienteTELEFONO_OF: TStringField;
    QclienteOBSERVACIONES: TStringField;
    QclienteFECHA_INGRESO: TDateField;
    QclienteFECHA_MODIFICACION: TDateField;
    QclienteTOPE_CREDITO: TFloatField;
    QclienteID_CONVENIO: TIntegerField;
    QclienteID_PADRE: TIntegerField;
    QclienteTIPO: TStringField;
    QclienteID_CENTROCOSTO: TIntegerField;
    QclienteNROTARJETA: TStringField;
    QclienteINIBLOQ: TDateField;
    QclienteFINBLOQ: TDateField;
    QclienteBLOQUEADO: TFloatField;
    QclienteCDIARIO: TIntegerField;
    QclienteRAZONBLOQ: TStringField;
    QclienteDV: TStringField;
    QclienteTOPE_CONSUMO: TFloatField;
    QclienteACTIVO: TIntegerField;
    QclienteUSA_DELIVERY: TIntegerField;
    Qclientesobregiro: TIntegerField;
    QclienteCUMPLE: TDateField;
    QclienteTIPO_PUNTAJE: TIntegerField;
    QclientePUNTAJE: TIntegerField;
    QclienteEMAIL: TStringField;
    QclienteCREDITO_RESTRINGIDO: TIntegerField;
    QclienteCREDITO_LIBRE: TIntegerField;
    Qclientesocio: TIntegerField;
    Qclienteid_operador: TIntegerField;
    QclienteH_INI_BLOQUEO: TTimeField;
    QclienteH_FIN_BLOQUEO: TTimeField;
    Panel9: TPanel;
    chk_excel: TCheckBox;
    SaveDialog1: TSaveDialog;
    Q3: TQuery;
    Excel: TExcelApplication;
    Q1: TQuery;
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure CheckBox2Click(Sender: TObject);
    procedure CheckBox3Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroCredClie: TFrmFiltroCredClie;

implementation
uses ufrmrptcredclie;
{$R *.DFM}

procedure TFrmFiltroCredClie.Button2Click(Sender: TObject);
begin
qcliente.close;
close;
end;

procedure TFrmFiltroCredClie.Button1Click(Sender: TObject);
var
  sqlfecha,sqlcliente,sqlestado,sql,s:string;

  {Variables para Exportacion}
  Hoja:_WorkSheet;
  color:OleVariant;
  NombreLocal,DireccionLocal,TelefonoLocal:string;
  Fila:integer;
  DestinoFile,NombreFamilia,Fechas:string;
  s_excel:string;
  Total:real;
  TotalCostoUnit:real;
  GeneroArchivo:Boolean;
  {-}
begin
sqlfecha:='';
sqlcliente:='';
sqlestado:='';
Application.CreateForm(TfrmrptCredClie, frmrptCredClie);
frmrptCredClie.fecha.Caption:='';
     if (CheckBox1.Checked) then
     begin
        sqlfecha:=' and cc.fecha>="'+fechabd(desde.date)+'" and cc.fecha<="'+fechabd(hasta.date)+'" ';
        frmrptCredClie.fecha.Caption:=fechach(desde.date)+' - '+fechach(hasta.date);
     end;

     if (CheckBox2.Checked) then
        sqlcliente:=' and c.id_cliente='+QclienteID_Cliente.AsString;

     if (CheckBox3.Checked) then
        if (ComboBox1.Text='Pagados') then
                sqlestado:=' and pagado=1 '
        else
                sqlestado:=' and pagado=0 ';

     s:='select cc.id_credito, cc.fecha, cc.pagado, cc.monto, c.nombre, m.id_mesa, m.numero, '
           +'m.ndoc, m.tipo_docto '
           +'from credito_cliente cc, clientes c, mesahist m '
           +'where c.id_cliente=cc.id_cliente and '
           +'m.id_mesa=cc.id_mesa '+sqlcliente+sqlfecha+sqlestado
           +' order by cc.fecha';
     frmrptCredClie.Query1.sql.Clear;
     frmrptCredClie.Query1.sql.Add(s);
     frmrptCredClie.Query1.open;
     s_excel:=s;
     if FrmRptCredClie.Query1.Eof then
       Showmessage('No existen datos para mostrar')
     else begin
         if chk_excel.Checked then begin
           s:='select nombre, direccion,telefono from conf_sistema';
           PQuery(Q1,s,'o','seleccionando datos del local');
           NombreLocal:=Q1.fieldbyname('nombre').asstring;
           DireccionLocal:=Q1.fieldbyname('direccion').asstring;
           TelefonoLocal:=Q1.fieldbyname('telefono').asstring;

           //Lo primero que hacemos antes de salir es guardarlo
           FormatSettings.ShortDateFormat:='yyyymmdd';
           Fechas:=DatetoStr(Desde.DateTime)+'_'+DatetoStr(Hasta.DateTime);
           SaveDialog1.FileName:='CreditoClientes'+Fechas+'.xls';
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
                 Hoja.Name := 'Credito Cliente';

                 //Generar el encabezado del archivo excel y determino propiedades gráficas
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

                 Hoja.Cells.Item[4, 1] := 'Fechas: '+Fechas;
                 Hoja.Range['A4','B4'].MergeCells := True;
                 Hoja.Range['A4','B4'].Font.Bold := True;
                 Hoja.Range['A4','B4'].Font.Color := clBlack;
                 Hoja.Range['A4','B4'].Borders.Color := clBlack;
                 Hoja.Range['A4','B4'].Interior.Color := clMoneyGreen;

                 //TITULO DEL REPORTE
                 Hoja.Cells.Item[6, 1] := 'CREDITO CLIENTE';
                 Hoja.Range['A6','H6'].Font.Bold := True;
                 Hoja.Range['A6','H6'].Font.Color := clBlack;
                 Hoja.Range['A6','H6'].MergeCells := True;
                 Hoja.Range['A6','H6'].Borders.Color := clBlack;
                 Hoja.Range['A6','H6'].Interior.Color := clMoneyGreen;
                 Hoja.Range['A6','H6'].HorizontalAlignment := xlCenter;

                 //ENCABEZADOS DE LOS DATOS
                 Hoja.Cells.Item[7, 1] := 'Fecha';
                 Hoja.Range['A7','A7'].Font.Bold := True;
                 Hoja.Range['A7','A7'].Font.Color := clBlack;
                 Hoja.Range['A7','A7'].Borders.Color := clBlack;
                 Hoja.Range['A7','A7'].Interior.Color := clMoneyGreen;
                 Hoja.Range['A7','A7'].HorizontalAlignment := xlCenter;
                 Hoja.Range['A7','A7'].WrapText := True;

                 Hoja.Cells.Item[7, 2] := 'Nombre';
                 Hoja.Range['B7','B7'].Font.Bold := True;
                 Hoja.Range['B7','B7'].Font.Color := clBlack;
                 Hoja.Range['B7','B7'].Borders.Color := clBlack;
                 Hoja.Range['B7','B7'].Interior.Color := clMoneyGreen;
                 Hoja.Range['B7','B7'].HorizontalAlignment := xlCenter;
                 Hoja.Range['B7','B7'].WrapText := True;

                 Hoja.Cells.Item[7, 3] := 'Nº Cuenta';
                 Hoja.Range['C7','C7'].Font.Bold := True;
                 Hoja.Range['C7','C7'].Font.Color := clBlack;
                 Hoja.Range['C7','C7'].Borders.Color := clBlack;
                 Hoja.Range['C7','C7'].Interior.Color := clMoneyGreen;
                 Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;
                 Hoja.Range['C7','C7'].WrapText := True;

                 Hoja.Cells.Item[7, 4] := 'Nº Mesa';
                 Hoja.Range['D7','D7'].Font.Bold := True;
                 Hoja.Range['D7','D7'].Font.Color := clBlack;
                 Hoja.Range['D7','D7'].Borders.Color := clBlack;
                 Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
                 Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;
                 Hoja.Range['D7','D7'].WrapText := True;

                 Hoja.Cells.Item[7, 5] := 'Nº Docto';
                 Hoja.Range['E7','E7'].Font.Bold := True;
                 Hoja.Range['E7','E7'].Font.Color := clBlack;
                 Hoja.Range['E7','E7'].Borders.Color := clBlack;
                 Hoja.Range['E7','E7'].Interior.Color := clMoneyGreen;
                 Hoja.Range['E7','E7'].HorizontalAlignment := xlCenter;
                 Hoja.Range['E7','E7'].WrapText := True;

                 Hoja.Cells.Item[7, 6] := 'Tipo Documento';
                 Hoja.Range['F7','F7'].Font.Bold := True;
                 Hoja.Range['F7','F7'].Font.Color := clBlack;
                 Hoja.Range['F7','F7'].Borders.Color := clBlack;
                 Hoja.Range['F7','F7'].Interior.Color := clMoneyGreen;
                 Hoja.Range['F7','F7'].HorizontalAlignment := xlCenter;
                 Hoja.Range['F7','F7'].WrapText := True;

                 Hoja.Cells.Item[7, 7] := 'Monto';
                 Hoja.Range['G7','G7'].Font.Bold := True;
                 Hoja.Range['G7','G7'].Font.Color := clBlack;
                 Hoja.Range['G7','G7'].Borders.Color := clBlack;
                 Hoja.Range['G7','G7'].Interior.Color := clMoneyGreen;
                 Hoja.Range['G7','G7'].HorizontalAlignment := xlCenter;
                 Hoja.Range['G7','G7'].WrapText := True;

                 Hoja.Cells.Item[7, 8] := 'Estado';
                 Hoja.Range['H7','H7'].Font.Bold := True;
                 Hoja.Range['H7','H7'].Font.Color := clBlack;
                 Hoja.Range['H7','H7'].Borders.Color := clBlack;
                 Hoja.Range['H7','H7'].Interior.Color := clMoneyGreen;
                 Hoja.Range['H7','H7'].HorizontalAlignment := xlCenter;
                 Hoja.Range['H7','H7'].WrapText := True;

                 //Determinamos los anchos de columnas
                 Hoja.Range['A1','A1'].ColumnWidth:= 12; {1}
                 Hoja.Range['B1','B1'].ColumnWidth:= 47; {2}
                 Hoja.Range['C1','C1'].ColumnWidth:= 12; {3}
                 Hoja.Range['D1','D1'].ColumnWidth:= 9;  {4}
                 Hoja.Range['E1','E1'].ColumnWidth:= 10; {5}
                 Hoja.Range['F1','F1'].ColumnWidth:= 14; {6}
                 Hoja.Range['G1','G1'].ColumnWidth:= 11; {7}
                 Hoja.Range['H1','H1'].ColumnWidth:= 13; {8}

                 Q3.Close;
                 Q3.SQL.Clear;
                 Q3.SQL.Add(s_excel);
                 Q3.Open;

                 Fila:=8;
                 TotalCostoUnit:=0;
                 Total:=0;
                 while Not(Q3.Eof) do begin
                    if (fila mod 2)=0 then
                      color:=clWhite
                    else
                      color:=clSilver;

                    Hoja.Cells.Item[fila, 1] := Q3.FieldByName('fecha').AsString;
                    Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

                    Hoja.Cells.Item[fila, 2] := Q3.FieldByName('nombre').AsString;
                    Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

                    Hoja.Cells.Item[fila, 3] := Q3.FieldByName('id_mesa').AsString;
                    Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

                    Hoja.Cells.Item[fila, 4] := Q3.FieldByName('numero').AsString;
                    Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

                    Hoja.Cells.Item[fila, 5] := Q3.FieldByName('ndoc').AsString;
                    Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

                    Hoja.Cells.Item[fila, 6] := Q3.FieldByName('tipo_docto').AsString;
                    Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

                    Hoja.Cells.Item[fila, 7] := Q3.FieldByName('monto').AsString;
                    Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

                    if Q3.FieldByName('pagado').AsString='0' then
                      Hoja.Cells.Item[fila, 8] := 'IMPAGAS'
                    else
                      Hoja.Cells.Item[fila, 8] := 'PAGADAS';
                    Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;

                    Q3.Next;
                    Fila:=Fila+1;
                 end;

                 Excel.ActiveWorkbook.SaveAs( DestinoFile,
                                              EmptyParam, EmptyParam, EmptyParam,
                                              EmptyParam, EmptyParam, xlNoChange,
                                              EmptyParam, EmptyParam, EmptyParam,
                                              EmptyParam, EmptyParam, 0);

                 Excel.Quit;
                 Excel.Disconnect;
           end;
         end;

         showreport(frmrptCredClie.QuickRep1);
     end;
end;

procedure TFrmFiltroCredClie.CheckBox2Click(Sender: TObject);
begin
  qcliente.open;
  DBLookupComboBox1.Enabled:=CheckBox2.Checked;
end;

procedure TFrmFiltroCredClie.CheckBox3Click(Sender: TObject);
begin
   ComboBox1.Enabled:=CheckBox3.Checked;
end;

procedure TFrmFiltroCredClie.FormCreate(Sender: TObject);
begin
desde.date:=date;
hasta.date:=date;
end;

end.
