unit UFrmFiltroMermas;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, StdCtrls, DBCtrls, ComCtrls, ExtCtrls, QuickRpt, shared,
  Vcl.OleServer, ExcelXP, Variants, Data.Win.ADODB, Excel2000;

type
  TFrmFiltroMermas = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    Chk_Fecha: TCheckBox;
    Panel1: TPanel;
    Label3: TLabel;
    Chk_articulo: TCheckBox;
    Panel2: TPanel;
    Label4: TLabel;
    Cbx_RazonMerma: TDBLookupComboBox;
    chk_merma: TCheckBox;
    GroupBox1: TGroupBox;
    rbact: TRadioButton;
    rbhist: TRadioButton;
    Button1: TButton;
    Button2: TButton;
    DataSource2: TDataSource;
    cbarticulo: TDBLookupComboBox;
    Darticulo: TDataSource;
    Panel4: TPanel;
    Label6: TLabel;
    Cbx_BOrigen: TDBLookupComboBox;
    Chk_BOrigen: TCheckBox;
    DataSource1: TDataSource;
    QRCompositeReport1: TQRCompositeReport;
    Panel9: TPanel;
    chk_excel: TCheckBox;
    SaveDialog1: TSaveDialog;
    Excel: TExcelApplication;
    Qarticulo: TADOQuery;
    Q_Merma: TADOQuery;
    QBodega: TADOQuery;
    qrc_RepMerma: TQRCompositeReport;
    dsPeriodo: TDataSource;
    qPeriodo: TADOQuery;
    Panel7: TPanel;
    Label9: TLabel;
    Label10: TLabel;
    cbx_periodo: TDBLookupComboBox;
    Txt_NumPeriodo: TEdit;
    chk_periodo: TCheckBox;
    procedure Button2Click(Sender: TObject);
    procedure Chk_articuloClick(Sender: TObject);
    procedure chk_mermaClick(Sender: TObject);
    procedure Chk_FechaClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure Chk_BOrigenClick(Sender: TObject);
    procedure QRCompositeReport1AddReports(Sender: TObject);
    procedure HolaClick(Sender: TObject);
    procedure qrc_RepMermaAddReports(Sender: TObject);
    procedure cbx_periodoClick(Sender: TObject);
    procedure chk_periodoClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroMermas: TFrmFiltroMermas;

implementation

uses UFrmRptMermas,UFrmAyuda,UFrmFirma, DmBD, FuncionesGenericasMethodo;

{$R *.DFM}

procedure TFrmFiltroMermas.Button2Click(Sender: TObject);
begin

   if IsForm('TFrmRptMermas') then begin

      FreeAndNil(FrmRptMermas.QuickRep1);
      FreeAndNil(FrmRptMermas);

   end;

   Close;

end;

procedure TFrmFiltroMermas.cbx_periodoClick(Sender: TObject);
begin
    Txt_NumPeriodo.Text:=IntToStr(cbx_periodo.KeyValue);
end;

procedure TFrmFiltroMermas.Chk_articuloClick(Sender: TObject);
begin
    if Chk_Articulo.Checked then
        cbarticulo.Enabled:=true
    else
        cbarticulo.Enabled:=false;
end;

procedure TFrmFiltroMermas.chk_mermaClick(Sender: TObject);
begin
     if chk_merma.Checked then
        cbx_razonmerma.Enabled:=true
     else
        cbx_razonmerma.Enabled:=false;
end;

procedure TFrmFiltroMermas.chk_periodoClick(Sender: TObject);
begin
   if chk_periodo.Checked then begin
       chk_fecha.Checked:=false;
       desde.Enabled := False;
       hasta.Enabled := False;
       cbx_periodo.Enabled:=True;
       rbhist.Checked:=True;
   end
   else begin
       rbact.Checked:=True;
       chk_fecha.Checked:=True;
       cbx_periodo.Enabled:=False;
   end;
end;

procedure TFrmFiltroMermas.Chk_FechaClick(Sender: TObject);
begin
   if chk_fecha.Checked then begin
       chk_periodo.Checked:=False;
       desde.Enabled:=True;
       hasta.Enabled:=True;
   end
   else begin
       desde.Enabled:=False;
       hasta.Enabled:=False;
   end;
end;

procedure TFrmFiltroMermas.Button1Click(Sender: TObject);
Var
    Filtro_Fecha,Filtro_Articulo,Filtro_Merma,s,Tipo_Reporte,Filtro_Bodega:String;
    IdTransferencia,Fecha,IdBorigen,IdBdestino,IdMerma,Comentario,IdMov:string;
    Tipo, Descripcion, IdOperador, Hora, Nombre, IdArticulo, NomArticulo:string;
    IdUnidCompra, NomUnidad, NomBodega,Id_Bodega,s2,Filtro_Bodega2:string;
    Cant,CostoUnit,Devuelta:Real;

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

  FiltroPeriodo:string;
  IdMovAnt, IdMovActual: integer;
  IdPeriodoAnt:integer;
  FInicio,FTermino:TDate;
begin
      FormatSettings.THOUSANDSEPARATOR:=',';
      FormatSettings.DecimalSeparator:='.';
      FormatSettings.ShortDateFormat:='yyyy-mm-dd';

      Filtro_Fecha:='';
      Filtro_Articulo:='';
      Filtro_Merma:='';
      Filtro_Bodega:='';
      Filtro_Bodega2:='';
      Tipo_Reporte:='';
      FiltroPeriodo:='';

      if chk_fecha.Checked then
         Filtro_Fecha:=' and T.fecha >= '''+DateToStr(desde.DateTime)+''''
                      +' and T.fecha <= '''+DateToStr(hasta.DateTime)+'''';

      if chk_articulo.Checked then
         Filtro_Articulo:=' and DM.id_articulo = '+IntToStr(CbArticulo.keyValue);

      if chk_merma.Checked then
         Filtro_Merma:=' and M.id_merma = '+IntToStr(Cbx_RazonMerma.KeyValue);

      if Chk_BOrigen.Checked then begin
         Filtro_Bodega:=' and T.id_borigen = '+IntToStr(Cbx_BOrigen.KeyValue);
         Filtro_Bodega2:=' and T.id_bdestino = '+IntToStr(Cbx_BOrigen.KeyValue);
      end;

      FiltroPeriodo:='';
      if chk_periodo.Checked then begin
        if Trim(Txt_NumPeriodo.Text) = '' then begin
           ShowMessage('Debe seleccionar un periodo.');
           Exit;
        end;

        s:='select finicio, ftermino, id_mov from periodo where id_periodo='+Txt_NumPeriodo.Text;
        PQueryADO(ModuloBD.qSS, s, 'o', '');
        IdMovActual:=ModuloBD.qSS.FieldByName('id_mov').AsInteger;
        FInicio:=ModuloBD.qSS.FieldByName('finicio').AsDateTime;
        FTermino:=ModuloBD.qSS.FieldByName('ftermino').AsDateTime;

        IdPeriodoAnt:=StrToInt(Txt_NumPeriodo.Text)-1;
        {
            se corrige la validacion para incluir todos los ID_MOV desde el principio hasta el primer cierre de periodo
            19/04/2022
        }
        if IdPeriodoAnt = 0 then begin
           IdPeriodoAnt:=1;
           IdMovAnt:=0;
        end
        else begin
                s:='select id_mov from periodo where id_periodo='+IntToStr(IdPeriodoAnt);
                PQueryADO(ModuloBD.qSS, s, 'o', '');
                IdMovAnt:=ModuloBD.qSS.FieldByName('id_mov').AsInteger;
        end;

        FiltroPeriodo:=' and T.id_mov>'+IntToStr(IdMovAnt)+' and T.id_mov<'+IntToStr(IdMovActual);
        Desde.DateTime:=FInicio;
        Hasta.DateTime:=FTermino;
    end;

      if rbact.Checked then
         Tipo_Reporte:=' transferencia T inner join detalle_transferencia DT ';

      if rbhist.Checked then
         Tipo_Reporte:=' transferenciahist T inner join det_transferhist DT ';

      {
         Se cambia a la PK el numero de folio
         24/05/2022
      }

      s:='select T.id_transferencia as [NroFolio],T.fecha,T.id_borigen,T.id_bdestino,T.id_merma,T.comentario,T.id_mov, '
           +'M.tipo,M.descripcion,T.descripcion as [DescripTransferencia], DT.cantidad as Cant, T.id_operador, '
           +'convert(varchar,T.hora,8) as [hora], O.nombre, DM.id_articulo, '
           +'isnull(round(((DM.costounit/(1+(A.impuesto2/100)))*0.19)+DM.costounit,2),0) as costounit, '
           +'A.nombre as nom_articulo, CU.id_unid_inventario, U.nombre as nom_unidad, '
           +'B.nombre as nom_bodega '
           +'from '+Tipo_Reporte+' on DT.id_transferencia = T.id_transferencia '
           +'inner join merma M on T.id_merma = M.id_merma '
           +'inner join operador O on T.id_operador = O.id_operador '
           +'inner join detmovart DM on T.id_mov = DM.id_mov '
           //+'left join folio_inventario f on (T.ID_TRANSFERENCIA=f.ID_DOCUMENTO and T.id_mov=f.ID_MOV) '
           +'inner join articulo A on DM.id_articulo = A.id_articulo '
           +'inner join conversion_unid CU on A.id_articulo = CU.id_articulo '
           +'inner join unidad U on CU.id_unid_inventario = U.id_unidad '
           +'inner join bodega B on T.id_borigen = B.id_bodega '
           +'Where  DM.mov = -1 and DT.id_articulo = DM.id_articulo '
           +Filtro_Bodega
           +Filtro_Fecha
           +FiltroPeriodo
           +Filtro_Articulo
           +Filtro_Merma;

      FrmRptMermas.ADOQuery1.close;
      FrmRptMermas.ADOQuery1.sql.clear;
      FrmRptMermas.ADOQuery1.sql.add(s);
      FrmRptMermas.ADOQuery1.open;
      s_excel:=s;
      if FrmRptMermas.ADOQuery1.Eof then
         Showmessage('No existen datos para mostrar')
      else begin
              if chk_excel.Checked then begin
                  s:='select nombre, direccion,telefono from conf_sistema';
                  PQueryADO(ModuloBD.Q1,s,'o','seleccionando datos del local');
                  NombreLocal:=ModuloBD.Q1.fieldbyname('nombre').asstring;
                  DireccionLocal:=ModuloBD.Q1.fieldbyname('direccion').asstring;
                  TelefonoLocal:=ModuloBD.Q1.fieldbyname('telefono').asstring;

                  //Lo primero que hacemos antes de salir es guardarlo
                  FormatSettings.ShortDateFormat:='yyyymmdd';
                  Fechas:=DatetoStr(Desde.DateTime)+'_'+DatetoStr(Hasta.DateTime);
                  SaveDialog1.FileName:='Mermas'+Fechas+'.xls';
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
                        Hoja.Name := 'Mermas';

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
                        Hoja.Cells.Item[6, 1] := 'REPORTE DE MERMAS';
                        Hoja.Range['A6','M6'].Font.Bold := True;
                        Hoja.Range['A6','M6'].Font.Color := clBlack;
                        Hoja.Range['A6','M6'].MergeCells := True;
                        Hoja.Range['A6','M6'].Borders.Color := clBlack;
                        Hoja.Range['A6','M6'].Interior.Color := clMoneyGreen;
                        Hoja.Range['A6','M6'].HorizontalAlignment := xlCenter;

                        //ENCABEZADOS DE LOS DATOS
                        Hoja.Cells.Item[7, 1] := 'Bodega Origen';
                        Hoja.Range['A7','A7'].Font.Bold := True;
                        Hoja.Range['A7','A7'].Font.Color := clBlack;
                        Hoja.Range['A7','A7'].Borders.Color := clBlack;
                        Hoja.Range['A7','A7'].Interior.Color := clMoneyGreen;
                        Hoja.Range['A7','A7'].HorizontalAlignment := xlCenter;
                        Hoja.Range['A7','A7'].WrapText := True;

                        Hoja.Cells.Item[7, 2] := 'Tipo Merma';
                        Hoja.Range['B7','B7'].Font.Bold := True;
                        Hoja.Range['B7','B7'].Font.Color := clBlack;
                        Hoja.Range['B7','B7'].Borders.Color := clBlack;
                        Hoja.Range['B7','B7'].Interior.Color := clMoneyGreen;
                        Hoja.Range['B7','B7'].HorizontalAlignment := xlCenter;
                        Hoja.Range['B7','B7'].WrapText := True;

                        Hoja.Cells.Item[7, 3] := 'Descripciónn';
                        Hoja.Range['C7','C7'].Font.Bold := True;
                        Hoja.Range['C7','C7'].Font.Color := clBlack;
                        Hoja.Range['C7','C7'].Borders.Color := clBlack;
                        Hoja.Range['C7','C7'].Interior.Color := clMoneyGreen;
                        Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;
                        Hoja.Range['C7','C7'].WrapText := True;

                        Hoja.Cells.Item[7, 4] := 'Comentario';
                        Hoja.Range['D7','D7'].Font.Bold := True;
                        Hoja.Range['D7','D7'].Font.Color := clBlack;
                        Hoja.Range['D7','D7'].Borders.Color := clBlack;
                        Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
                        Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;
                        Hoja.Range['D7','D7'].WrapText := True;

                        Hoja.Cells.Item[7, 5] := 'Operador';
                        Hoja.Range['E7','E7'].Font.Bold := True;
                        Hoja.Range['E7','E7'].Font.Color := clBlack;
                        Hoja.Range['E7','E7'].Borders.Color := clBlack;
                        Hoja.Range['E7','E7'].Interior.Color := clMoneyGreen;
                        Hoja.Range['E7','E7'].HorizontalAlignment := xlCenter;
                        Hoja.Range['E7','E7'].WrapText := True;

                        Hoja.Cells.Item[7, 6] := 'Fecha';
                        Hoja.Range['F7','F7'].Font.Bold := True;
                        Hoja.Range['F7','F7'].Font.Color := clBlack;
                        Hoja.Range['F7','F7'].Borders.Color := clBlack;
                        Hoja.Range['F7','F7'].Interior.Color := clMoneyGreen;
                        Hoja.Range['F7','F7'].HorizontalAlignment := xlCenter;
                        Hoja.Range['F7','F7'].WrapText := True;

                        Hoja.Cells.Item[7, 7] := 'Hora';
                        Hoja.Range['G7','G7'].Font.Bold := True;
                        Hoja.Range['G7','G7'].Font.Color := clBlack;
                        Hoja.Range['G7','G7'].Borders.Color := clBlack;
                        Hoja.Range['G7','G7'].Interior.Color := clMoneyGreen;
                        Hoja.Range['G7','G7'].HorizontalAlignment := xlCenter;
                        Hoja.Range['G7','G7'].WrapText := True;

                        Hoja.Cells.Item[7, 8] := 'Código';
                        Hoja.Range['H7','H7'].Font.Bold := True;
                        Hoja.Range['H7','H7'].Font.Color := clBlack;
                        Hoja.Range['H7','H7'].Borders.Color := clBlack;
                        Hoja.Range['H7','H7'].Interior.Color := clMoneyGreen;
                        Hoja.Range['H7','H7'].HorizontalAlignment := xlCenter;
                        Hoja.Range['H7','H7'].WrapText := True;

                        Hoja.Cells.Item[7, 9] := 'Artículo';
                        Hoja.Range['I7','I7'].Font.Bold := True;
                        Hoja.Range['I7','I7'].Font.Color := clBlack;
                        Hoja.Range['I7','I7'].Borders.Color := clBlack;
                        Hoja.Range['I7','I7'].Interior.Color := clMoneyGreen;
                        Hoja.Range['I7','I7'].HorizontalAlignment := xlCenter;
                        Hoja.Range['I7','I7'].WrapText := True;

                        Hoja.Cells.Item[7, 10] := 'Cantidad';
                        Hoja.Range['J7','J7'].Font.Bold := True;
                        Hoja.Range['J7','J7'].Font.Color := clBlack;
                        Hoja.Range['J7','J7'].Borders.Color := clBlack;
                        Hoja.Range['J7','J7'].Interior.Color := clMoneyGreen;
                        Hoja.Range['J7','J7'].HorizontalAlignment := xlCenter;
                        Hoja.Range['J7','J7'].WrapText := True;

                        Hoja.Cells.Item[7, 11] := 'Unidad';
                        Hoja.Range['K7','K7'].Font.Bold := True;
                        Hoja.Range['K7','K7'].Font.Color := clBlack;
                        Hoja.Range['K7','K7'].Borders.Color := clBlack;
                        Hoja.Range['K7','K7'].Interior.Color := clMoneyGreen;
                        Hoja.Range['K7','K7'].HorizontalAlignment := xlCenter;
                        Hoja.Range['K7','K7'].WrapText := True;

                        Hoja.Cells.Item[7, 12] := 'Costo Unitario';
                        Hoja.Range['L7','L7'].Font.Bold := True;
                        Hoja.Range['L7','L7'].Font.Color := clBlack;
                        Hoja.Range['L7','L7'].Borders.Color := clBlack;
                        Hoja.Range['L7','L7'].Interior.Color := clMoneyGreen;
                        Hoja.Range['L7','L7'].HorizontalAlignment := xlCenter;
                        Hoja.Range['L7','L7'].WrapText := True;

                        Hoja.Cells.Item[7, 13] := 'Costo Total';
                        Hoja.Range['M7','M7'].Font.Bold := True;
                        Hoja.Range['M7','M7'].Font.Color := clBlack;
                        Hoja.Range['M7','M7'].Borders.Color := clBlack;
                        Hoja.Range['M7','M7'].Interior.Color := clMoneyGreen;
                        Hoja.Range['M7','M7'].HorizontalAlignment := xlCenter;
                        Hoja.Range['M7','M7'].WrapText := True;

                        //Determinamos los anchos de columnas
                        Hoja.Range['A1','A1'].ColumnWidth:= 21; {1}
                        Hoja.Range['B1','B1'].ColumnWidth:= 21; {2}
                        Hoja.Range['C1','C1'].ColumnWidth:= 38; {3}
                        Hoja.Range['D1','D1'].ColumnWidth:= 27; {4}
                        Hoja.Range['E1','E1'].ColumnWidth:= 14; {5}
                        Hoja.Range['F1','F1'].ColumnWidth:= 12; {6}
                        Hoja.Range['G1','G1'].ColumnWidth:= 9;  {7}
                        Hoja.Range['H1','H1'].ColumnWidth:= 9;  {8}
                        Hoja.Range['I1','I1'].ColumnWidth:= 35; {9}
                        Hoja.Range['J1','J1'].ColumnWidth:= 9;  {10}
                        Hoja.Range['K1','K1'].ColumnWidth:= 10; {11}
                        Hoja.Range['L1','L1'].ColumnWidth:= 10; {12}
                        Hoja.Range['M1','M1'].ColumnWidth:= 14; {13}

                        ModuloBD.Q3.Close;
                        ModuloBD.Q3.SQL.Clear;
                        ModuloBD.Q3.SQL.Add(s_excel);
                        ModuloBD.Q3.Open;

                        Fila:=8;
                        TotalCostoUnit:=0;
                        Total:=0;
                        while Not(ModuloBD.Q3.Eof) do begin
                           if (fila mod 2)=0 then
                              color:=clWhite
                           else
                              color:=clSilver;

                           TotalCostoUnit:=ModuloBD.Q3.FieldByName('costounit').AsFloat * ModuloBD.Q3.FieldByName('cant').AsFloat;
                           Total:=Total+TotalCostoUnit;

                           Hoja.Cells.Item[fila, 1] := ModuloBD.Q3.FieldByName('nom_bodega').AsString;
                           Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

                           Hoja.Cells.Item[fila, 2] := ModuloBD.Q3.FieldByName('tipo').AsString;
                           Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

                           Hoja.Cells.Item[fila, 3] := ModuloBD.Q3.FieldByName('DescripTransferencia').AsString;
                           Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

                           Hoja.Cells.Item[fila, 4] := ModuloBD.Q3.FieldByName('comentario').AsString;
                           Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

                           Hoja.Cells.Item[fila, 5] := ModuloBD.Q3.FieldByName('nombre').AsString;
                           Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

                           Hoja.Cells.Item[fila, 6] := ModuloBD.Q3.FieldByName('fecha').AsString;
                           Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

                           Hoja.Cells.Item[fila, 7] := ModuloBD.Q3.FieldByName('hora').AsString;
                           Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

                           Hoja.Cells.Item[fila, 8] := ModuloBD.Q3.FieldByName('id_articulo').AsString;
                           Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;

                           Hoja.Cells.Item[fila, 9] := ModuloBD.Q3.FieldByName('nom_articulo').AsString;
                           Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;

                           Hoja.Cells.Item[fila, 10] := ModuloBD.Q3.FieldByName('cant').AsString;
                           Hoja.Range['J'+inttostr(fila),'J'+inttostr(fila)].Interior.Color := color;

                           Hoja.Cells.Item[fila, 11] := ModuloBD.Q3.FieldByName('nom_unidad').AsString;
                           Hoja.Range['K'+inttostr(fila),'K'+inttostr(fila)].Interior.Color := color;

                           Hoja.Cells.Item[fila, 12] := ModuloBD.Q3.FieldByName('costounit').AsString;
                           Hoja.Range['L'+inttostr(fila),'L'+inttostr(fila)].Interior.Color := color;

                           Hoja.Cells.Item[fila, 13] := Format('%12.2f', [TotalCostoUnit]);
                           Hoja.Range['M'+inttostr(fila),'M'+inttostr(fila)].Interior.Color := color;

                           ModuloBD.Q3.Next;
                           Fila:=Fila+1;
                        end;

                        Hoja.Cells.Item[fila, 1] := 'TOTALES';
                        Hoja.Cells.Item[fila, 13] := Format('%12.2f', [Total]);

                        Excel.ActiveWorkbook.SaveAs( DestinoFile,
                                                  EmptyParam, EmptyParam, EmptyParam,
                                                  EmptyParam, EmptyParam, xlNoChange,
                                                  EmptyParam, EmptyParam, EmptyParam,
                                                  EmptyParam, 0);

                        Excel.Quit;
                        Excel.Disconnect;
                  end;
              end;

//           FrmRptMermas.QuickRep1.Preview;

           FrmRptMermas.qrc_RepMerma.Preview;

//            qrc_RepMerma.Preview;

      end;



end;

procedure TFrmFiltroMermas.FormActivate(Sender: TObject);
begin
   desde.DateTime:=Date;
   hasta.DateTime:=date;
end;

procedure TFrmFiltroMermas.FormClose(Sender: TObject; var Action: TCloseAction);
begin

   if IsForm('TFrmRptMermas') then begin

      FreeAndNil(FrmRptMermas.QuickRep1);
      FreeAndNil(FrmRptMermas);

   end;

end;

procedure TFrmFiltroMermas.Chk_BOrigenClick(Sender: TObject);
begin
   if Chk_BOrigen.Checked then
      Cbx_BOrigen.Enabled:=True
   else
      Cbx_BOrigen.Enabled:=False;
end;

procedure TFrmFiltroMermas.QRCompositeReport1AddReports(Sender: TObject);
begin
       QRCompositeReport1.Reports.Add(FrmRptMermas.QuickRep1);
       QRCompositeReport1.Reports.Add(FrmRptMermas.QuickRep2);
end;

procedure TFrmFiltroMermas.qrc_RepMermaAddReports(Sender: TObject);
begin

  qrc_RepMerma.Reports.add(FrmRptMermas.QuickRep1);
  qrc_RepMerma.Reports.add(FrmFirma.qrp_Firma);

end;

procedure TFrmFiltroMermas.HolaClick(Sender: TObject);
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
