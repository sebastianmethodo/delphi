unit UFrmFiltroNotasAjuste;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.OleServer, Shared,
  ExcelXP, Vcl.DBCtrls, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ExtCtrls, Data.Win.ADODB,
  QuickRpt, Excel2000;

type
  TFrmFiltroNotasAjuste = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    chk_fecha: TCheckBox;
    Button2: TButton;
    Button1: TButton;
    Panel1: TPanel;
    Label3: TLabel;
    chk_idmov: TCheckBox;
    Txt_IdMov: TEdit;
    Panel2: TPanel;
    Label4: TLabel;
    cbx_BodNotaAjuste: TDBLookupComboBox;
    chk_bodega: TCheckBox;
    Panel5: TPanel;
    chk_ndocu: TCheckBox;
    Panel9: TPanel;
    chk_excel: TCheckBox;
    SaveDialog1: TSaveDialog;
    Txt_NumDoc: TEdit;
    Label6: TLabel;
    ds_Bodega: TDataSource;
    qBodega: TADOQuery;
    Q1: TADOQuery;
    Panel6: TPanel;
    Label8: TLabel;
    rdb_detalle: TRadioButton;
    rdb_resumen: TRadioButton;
    Panel7: TPanel;
    Label9: TLabel;
    Label10: TLabel;
    cbx_periodo: TDBLookupComboBox;
    Txt_NumPeriodo: TEdit;
    chk_periodo: TCheckBox;
    qPeriodo: TADOQuery;
    dsPeriodo: TDataSource;
    GroupBox1: TGroupBox;
    rdb_actuales: TRadioButton;
    rdb_historicos: TRadioButton;
    Excel: TExcelApplication;
    procedure FormCreate(Sender: TObject);
    procedure chk_bodegaClick(Sender: TObject);
    procedure chk_idmovClick(Sender: TObject);
    procedure chk_ndocuClick(Sender: TObject);
    procedure hastaExit(Sender: TObject);
    procedure Txt_IdMovKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_NumDocKeyPress(Sender: TObject; var Key: Char);
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure chk_periodoClick(Sender: TObject);
    procedure chk_fechaClick(Sender: TObject);
    procedure cbx_periodoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroNotasAjuste: TFrmFiltroNotasAjuste;

implementation

uses UFrmRptNotaAjuste, UFrmFirma, DmBD, UFrmRptNotaAjuste_v2, UFrmRptNotaAjuste_v3, FuncionesGenericasMethodo;

{$R *.dfm}


procedure TFrmFiltroNotasAjuste.Button1Click(Sender: TObject);
var

   s, FiltroFechas, FiltroMov, FiltroDocumento, FiltroBodega, FiltroTabla, DetalleTabla, NombreLocal, DireccionLocal,
   TelefonoLocal, DestinoFile, NombreFamilia, Fechas, s_excel, FiltroPeriodo, NumeroFolioAjuste, NombreOpSolicita,
   NombreOpAutoriza : string;

   Imp1, Imp2, IVA, Total, CostoUnitOLD, CostoUnitNEW, CantOLD, CantNEW, Diferencia, ValorizaDiferencia, TotalValorizado : real;

   IdNotaCredito, IdMovAnt, IdMovActual, IdPeriodoAnt, Fila : integer;

   Primero, GeneroArchivo : Boolean;

   Hoja : _WorkSheet;

   color : OleVariant;

   FInicio, FTermino : TDate;

begin


   Application.CreateForm(TFrmRptNotaAjuste_v2, FrmRptNotaAjuste_v2);

   Application.CreateForm(TFrmRptNotaAjuste_v3, FrmRptNotaAjuste_v3);

   FormatSettings.DateSeparator   := '-';
   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   FiltroFechas    := '';
   FiltroMov       := '';
   FiltroDocumento := '';
   FiltroBodega    := '';
   FiltroTabla     := '';
   FiltroPeriodo   := '';

   if   chk_fecha.Checked
   then FiltroFechas := ' and n.nc_fecha>='''+DateToStr(desde.DateTime)+''' and n.nc_fecha<='''+DateToStr(hasta.DateTime)+''' ';

   if   chk_bodega.Checked
   then FiltroBodega := ' and d.id_bodega='+IntToStr(cbx_BodNotaAjuste.KeyValue);

   if chk_idmov.Checked then begin

      if Trim(Txt_IdMov.Text) = '' then begin

         ShowMessage('Debe ingresar el Número de Movimiento');

         Exit;

      end;

      FiltroMov := ' and d.id_mov='+Trim(Txt_IdMov.Text);

   end;

   if chk_ndocu.Checked then begin

      if Trim(Txt_NumDoc.Text) = '' then begin

         ShowMessage('Debe ingresar el Número de Movimiento');

         Exit;

      end;

      FiltroDocumento := ' and n.nc_ndocto='+Trim(Txt_NumDoc.Text);

   end;

   FiltroPeriodo := '';

   if chk_periodo.Checked then begin

      if Trim(Txt_NumPeriodo.Text) = '' then begin

         ShowMessage('Debe seleccionar un periodo.');

         Exit;

      end;

      s := 'select finicio, ftermino, id_mov from periodo where id_periodo='+Txt_NumPeriodo.Text;

      PQueryADO(ModuloBD.qSS, s, 'o', '');

      IdMovActual := ModuloBD.qSS.FieldByName('id_mov').AsInteger;
      FInicio     := ModuloBD.qSS.FieldByName('finicio').AsDateTime;
      FTermino    := ModuloBD.qSS.FieldByName('ftermino').AsDateTime;

      IdPeriodoAnt := StrToInt(Txt_NumPeriodo.Text)-1;

      if IdPeriodoAnt = 0 then begin

         IdPeriodoAnt := 1;
         IdMovAnt     := 0;

      end
      else begin

         s := 'select id_mov from periodo where id_periodo='+IntToStr(IdPeriodoAnt);

         PQueryADO(ModuloBD.qSS, s, 'o', '');

         IdMovAnt := ModuloBD.qSS.FieldByName('id_mov').AsInteger;

      end;

      FiltroPeriodo  := ' and n.id_mov>'+IntToStr(IdMovAnt)+' and n.id_mov<'+IntToStr(IdMovActual);
      Desde.DateTime := FInicio;
      Hasta.DateTime := FTermino;

   end;

   s := 'delete from rptajustebodega';

   PQueryADO(ModuloBD.Q1,s,'e','');

   if rdb_actuales.Checked then begin

      FiltroTabla  := ' nota_credito n,';
      DetalleTabla := ' detalle_nc dnc ';

   end
   else begin

      FiltroTabla  := ' nota_credito_hist n,';
      DetalleTabla := ' detalle_nc_hist dnc ';

   end;

   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   s := 'select n.ID_NOTACREDITO,d.ID_mov,d.id_tipo,d.bdestino, n.nc_ndocto, n.nc_fecha, p.nombre as n_proveedor,'
      + 'abs(cant) as cantabs, p.RUT, p.DV, n.ID_OPERADOR, n.descripcion, o.NOMBRE as [NomOperador], '
      + 'n.FOLIO_AJUSTE_BODEGA as NumFolio, n.ID_OPERADOR_SOLICITA, n.ID_OPERADOR_AUTORIZA '
      + 'from detmovart d,'
      + FiltroTabla
      + ' proveedor p, articulo a, operador o '
      + 'where a.id_articulo=d.id_articulo and n.id_proveedor = p.id_proveedor '
      + 'and n.ID_OPERADOR=o.ID_OPERADOR and n.NC_clase=8 and n.ID_MOV=d.ID_mov '
      + FiltroFechas
      + FiltroMov
      + FiltroDocumento
      + FiltroBodega
      + FiltroPeriodo
      + ' order by n.ID_NOTACREDITO';

   PQueryADO(ModuloBD.Q1,s,'o','');

   IdNotaCredito := ModuloBD.Q1.FieldByName('id_notacredito').AsInteger;
   Primero       := True;

   while not(ModuloBD.Q1.Eof) do begin

      if   ModuloBD.Q1.FieldByName('ID_OPERADOR_SOLICITA').AsString = ''
      then NombreOpSolicita := ''
      else begin

         s := 'select nombre from operador where id_operador='+ModuloBD.Q1.FieldByName('ID_OPERADOR_SOLICITA').AsString;

         PQueryADO(ModuloBD.Q2,s,'o','');

         NombreOpSolicita := ModuloBD.Q2.FieldByName('nombre').AsString;

      end;

      if   ModuloBD.Q1.FieldByName('ID_OPERADOR_AUTORIZA').AsString = ''
      then NombreOpAutoriza := ''
      else begin

         s := 'select nombre from operador where id_operador='+ModuloBD.Q1.FieldByName('ID_OPERADOR_AUTORIZA').AsString;

         PQueryADO(ModuloBD.Q2,s,'o','');

         NombreOpAutoriza := ModuloBD.Q2.FieldByName('nombre').AsString;

      end;

      if (IdNotaCredito <> ModuloBD.Q1.FieldByName('id_notacredito').AsInteger) or (Primero) then begin

         s := 'SELECT dnc.ID_NOTACREDITO,  dnc.id_articulo,  dnc.DNC_PRECIOUNIT, dnc.DNC_CANTIDAD, dnc.ID_PROVEEDOR, '
            + 'dnc.id_detallenc, dnc.DNC_DIFERENCIA, dnc.DNC_PRECIOUNIT_MODIFICADO, dnc.DNC_CANTIDAD_NUEVA, a.NOMBRE,'
            + 'u.ABREV, a.impuesto2 '
            + 'FROM '
            + DetalleTabla+' LEFT OUTER JOIN articulo a ON (dnc.id_articulo = a.ID_ARTICULO) '
            + 'LEFT OUTER JOIN conversion_unid cu ON (a.ID_ARTICULO = cu.ID_ARTICULO) '
            + 'LEFT OUTER JOIN unidad u ON (cu.ID_UNID_INVENTARIO = u.ID_UNIDAD) '
            + 'WHERE dnc.id_notacredito='+ModuloBD.Q1.FieldByName('id_notacredito').AsString;

         PQueryADO(ModuloBD.Q2,s,'o','');

         while not(ModuloBD.Q2.Eof) do begin

            if   ModuloBD.Q2.FieldByName('DNC_CANTIDAD_NUEVA').AsString <> ''
            then CantNEW := ModuloBD.Q2.FieldByName('DNC_CANTIDAD_NUEVA').AsFloat
            else CantNEW := 0;

            if   ModuloBD.Q2.FieldByName('DNC_CANTIDAD').AsString <> ''
            then CantOLD := ModuloBD.Q2.FieldByName('DNC_CANTIDAD').AsFloat
            else CantOLD := 0;

            if   ModuloBD.Q2.FieldByName('DNC_PRECIOUNIT').AsString <> ''
            then CostoUnitOLD := ModuloBD.Q2.FieldByName('DNC_PRECIOUNIT').AsFloat
            else CostoUnitOLD := 0;

            if   ModuloBD.Q2.FieldByName('DNC_PRECIOUNIT_MODIFICADO').AsString <> ''
            then CostoUnitNEW := ModuloBD.Q2.FieldByName('DNC_PRECIOUNIT_MODIFICADO').AsFloat
            else CostoUnitNEW := 0;

            if   ModuloBD.Q1.FieldByName('NumFolio').AsString = ''
            then NumeroFolioAjuste := '0'
            else NumeroFolioAjuste := ModuloBD.Q1.FieldByName('NumFolio').AsString;

            Diferencia := CantNEW-CantOLD;

            ValorizaDiferencia := (CantNEW-CantOLD)*CostoUnitOLD + (CostoUnitNEW-CostoUnitOLD)*CantNEW;
            IVA                := ValorizaDiferencia/(1+(ModuloBD.Q2.FieldByName('impuesto2').AsFloat/100))*0.19;

            s := 'insert into rptajustebodega (id_mov,bdestino,costounit,cantidad,id_articulo,nombre_articulo,abrev,numero_docto_nc,'
               + 'fecha_nc,nombre_proveedor,rut_proveedor,dv_proveedor,nro_folio,cantidad_nueva,diferencia_cantidad,'
               + 'costounit_modificado,diferencia_costounit,imp1,descripcion,id_operador,nombre_operador,'
               + 'nombre_op_solicita,nombre_op_autoriza) values ('
               + ModuloBD.Q1.FieldByName('id_mov').AsString+','
               + ''''+ModuloBD.Q1.FieldByName('bdestino').AsString+''','
               + FloatToStr(CostoUnitOLD)+','
               + FloatToStr(CantOLD)+','
               + ModuloBD.Q2.FieldByName('id_articulo').AsString+','
               + ''''+ModuloBD.Q2.FieldByName('NOMBRE').AsString+''','
               + ''''+ModuloBD.Q2.FieldByName('abrev').AsString+''','
               + ''''+ModuloBD.Q1.FieldByName('nc_ndocto').AsString+''','
               + ''''+ModuloBD.Q1.FieldByName('nc_fecha').AsString+''','
               + ''''+ModuloBD.Q1.FieldByName('n_proveedor').AsString+''','
               + ''''+ModuloBD.Q1.FieldByName('rut').AsString+''','
               + ''''+ModuloBD.Q1.FieldByName('dv').AsString+''','
               + NumeroFolioAjuste+','
               + FloatToStr(CantNEW)+','
               + FloatToStr(Diferencia)+','
               + FloatToStr(CostoUnitNEW)+','
               + '0,'
               + FloatToStr(IVA)+','
               + ''''+ModuloBD.Q1.FieldByName('descripcion').AsString+''','
               + ModuloBD.Q1.FieldByName('id_operador').AsString+','
               + ''''+ModuloBD.Q1.FieldByName('NomOperador').AsString+''','
               + ''''+NombreOpSolicita+''','
               + ''''+NombreOpAutoriza+''')';

            PQueryADO(ModuloBD.Q3,s,'e','');

            ModuloBD.Q2.Next;

         end;

         Primero := False;

         IdNotaCredito := ModuloBD.Q1.FieldByName('id_notacredito').AsInteger;

      end;

      ModuloBD.Q1.Next;

   end;

   s := 'select id_mov,bdestino,costounit,cantidad,nombre_articulo, abrev,numero_docto_nc,fecha_nc,'
      + 'nombre_proveedor,id_articulo,rut_proveedor,dv_proveedor,nro_folio,cantidad_nueva,'
      + 'diferencia_cantidad,costounit_modificado,diferencia_costounit,imp1,descripcion,'
      + 'nombre_operador,nombre_op_solicita,nombre_op_autoriza from rptajustebodega';

   s_excel := s;

   if rdb_detalle.Checked then begin

      FrmRptNotaAjuste_v2.qSS_Query1.SQL.Clear;
      FrmRptNotaAjuste_v2.qSS_Query1.SQL.Add(s);
      FrmRptNotaAjuste_v2.qSS_Query1.Open;

      FormatSettings.ShortDateFormat    := 'dd-mm-yyyy';
      FrmRptNotaAjuste_v2.fecha.Caption := 'Desde: '+DateToStr(desde.DateTime)+' hasta: '+DateToStr(hasta.DateTime);

      if   FrmRptNotaAjuste_v2.qSS_Query1.Eof
      then ShowMessage('No existen datos para mostrar')
      else begin

         if chk_excel.Checked then begin

            s := 'select nombre, direccion,telefono from conf_sistema';

            PQueryADO(ModuloBD.Q1,s,'o','seleccionando datos del local');

            NombreLocal    := ModuloBD.Q1.fieldbyname('nombre').asstring;
            DireccionLocal := ModuloBD.Q1.fieldbyname('direccion').asstring;
            TelefonoLocal  := ModuloBD.Q1.fieldbyname('telefono').asstring;

            FormatSettings.ShortDateFormat := 'yyyymmdd';

            Fechas := DatetoStr(Desde.DateTime)+'_'+DatetoStr(Hasta.DateTime);

            SaveDialog1.FileName := 'AjusteBodega'+Fechas+'.xlsx';

            if SaveDialog1.Execute then begin

               DestinoFile   := SaveDialog1.FileName;
               GeneroArchivo := True;

            end
            else GeneroArchivo:=False;

            if GeneroArchivo then begin

               FormatSettings.ShortDateFormat:='dd-mm-yyyy';
               Fechas:=DateToStr(desde.DateTime)+' al '+DateToStr(hasta.DateTime);

               Excel.Connect;

               Excel.Workbooks.Add( NULL, 0 );

               Excel.Visible[0]:=False;

               Hoja := Excel.Worksheets.Item[1] as _WorkSheet;

               Hoja.Name := 'Ajuste de Bodega';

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

               Hoja.Cells.Item[4, 1] := 'Fechas: '+Fechas;
               Hoja.Range['A4','C4'].MergeCells := True;
               Hoja.Range['A4','C4'].Font.Bold := True;
               Hoja.Range['A4','C4'].Font.Color := clBlack;
               Hoja.Range['A4','C4'].Borders.Color := clBlack;
               Hoja.Range['A4','C4'].Interior.Color := clMoneyGreen;

               //TITULO DEL REPORTE
               Hoja.Cells.Item[6, 1] := 'REPORTE AJUSTE DE BODEGA';
               Hoja.Range['A6','S6'].Font.Bold := True;
               Hoja.Range['A6','S6'].Font.Color := clBlack;
               Hoja.Range['A6','S6'].MergeCells := True;
               Hoja.Range['A6','S6'].Borders.Color := clBlack;
               Hoja.Range['A6','S6'].Interior.Color := clMoneyGreen;
               Hoja.Range['A6','S6'].HorizontalAlignment := xlCenter;

               //ENCABEZADOS DE LOS DATOS
               Hoja.Cells.Item[7, 1] := 'Nº Movimiento';
               Hoja.Range['A7','A7'].Font.Bold := True;
               Hoja.Range['A7','A7'].Font.Color := clBlack;
               Hoja.Range['A7','A7'].Borders.Color := clBlack;
               Hoja.Range['A7','A7'].Interior.Color := clMoneyGreen;
               Hoja.Range['A7','A7'].HorizontalAlignment := xlCenter;
               Hoja.Range['A7','A7'].WrapText := True;

               Hoja.Cells.Item[7, 2] := 'Nombre Proveedor';
               Hoja.Range['B7','B7'].Font.Bold := True;
               Hoja.Range['B7','B7'].Font.Color := clBlack;
               Hoja.Range['B7','B7'].Borders.Color := clBlack;
               Hoja.Range['B7','B7'].Interior.Color := clMoneyGreen;
               Hoja.Range['B7','B7'].HorizontalAlignment := xlCenter;
               Hoja.Range['B7','B7'].WrapText := True;

               Hoja.Cells.Item[7, 3] := 'Bodega Ajuste';
               Hoja.Range['C7','C7'].Font.Bold := True;
               Hoja.Range['C7','C7'].Font.Color := clBlack;
               Hoja.Range['C7','C7'].Borders.Color := clBlack;
               Hoja.Range['C7','C7'].Interior.Color := clMoneyGreen;
               Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;
               Hoja.Range['C7','C7'].WrapText := True;

               Hoja.Cells.Item[7, 4] := 'Nº Documento';
               Hoja.Range['D7','D7'].Font.Bold := True;
               Hoja.Range['D7','D7'].Font.Color := clBlack;
               Hoja.Range['D7','D7'].Borders.Color := clBlack;
               Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
               Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;
               Hoja.Range['D7','D7'].WrapText := True;

               Hoja.Cells.Item[7, 5] := 'Fecha';
               Hoja.Range['E7','E7'].Font.Bold := True;
               Hoja.Range['E7','E7'].Font.Color := clBlack;
               Hoja.Range['E7','E7'].Borders.Color := clBlack;
               Hoja.Range['E7','E7'].Interior.Color := clMoneyGreen;
               Hoja.Range['E7','E7'].HorizontalAlignment := xlCenter;
               Hoja.Range['E7','E7'].WrapText := True;

               Hoja.Cells.Item[7, 6] := 'Nro. Folio';
               Hoja.Range['F7','F7'].Font.Bold := True;
               Hoja.Range['F7','F7'].Font.Color := clBlack;
               Hoja.Range['F7','F7'].Borders.Color := clBlack;
               Hoja.Range['F7','F7'].Interior.Color := clMoneyGreen;
               Hoja.Range['F7','F7'].HorizontalAlignment := xlCenter;
               Hoja.Range['F7','F7'].WrapText := True;

               Hoja.Cells.Item[7, 7] := 'Código artículo';
               Hoja.Range['G7','G7'].Font.Bold := True;
               Hoja.Range['G7','G7'].Font.Color := clBlack;
               Hoja.Range['G7','G7'].Borders.Color := clBlack;
               Hoja.Range['G7','G7'].Interior.Color := clMoneyGreen;
               Hoja.Range['G7','G7'].HorizontalAlignment := xlCenter;
               Hoja.Range['G7','G7'].WrapText := True;

               Hoja.Cells.Item[7, 8] := 'Nombre';
               Hoja.Range['H7','H7'].Font.Bold := True;
               Hoja.Range['H7','H7'].Font.Color := clBlack;
               Hoja.Range['H7','H7'].Borders.Color := clBlack;
               Hoja.Range['H7','H7'].Interior.Color := clMoneyGreen;
               Hoja.Range['H7','H7'].HorizontalAlignment := xlCenter;
               Hoja.Range['H7','H7'].WrapText := True;

               Hoja.Cells.Item[7, 9] := 'Unidad';
               Hoja.Range['I7','I7'].Font.Bold := True;
               Hoja.Range['I7','I7'].Font.Color := clBlack;
               Hoja.Range['I7','I7'].Borders.Color := clBlack;
               Hoja.Range['I7','I7'].Interior.Color := clMoneyGreen;
               Hoja.Range['I7','I7'].HorizontalAlignment := xlCenter;
               Hoja.Range['I7','I7'].WrapText := True;

               Hoja.Cells.Item[7, 10] := 'Descripción ajuste';
               Hoja.Range['J7','J7'].Font.Bold := True;
               Hoja.Range['J7','J7'].Font.Color := clBlack;
               Hoja.Range['J7','J7'].Borders.Color := clBlack;
               Hoja.Range['J7','J7'].Interior.Color := clMoneyGreen;
               Hoja.Range['J7','J7'].HorizontalAlignment := xlCenter;
               Hoja.Range['J7','J7'].WrapText := True;

               Hoja.Cells.Item[7, 11] := 'Nombre operador Solicita';
               Hoja.Range['K7','K7'].Font.Bold := True;
               Hoja.Range['K7','K7'].Font.Color := clBlack;
               Hoja.Range['K7','K7'].Borders.Color := clBlack;
               Hoja.Range['K7','K7'].Interior.Color := clMoneyGreen;
               Hoja.Range['K7','K7'].HorizontalAlignment := xlCenter;
               Hoja.Range['K7','K7'].WrapText := True;

               Hoja.Cells.Item[7, 12] := 'Nombre operador Autoriza';
               Hoja.Range['L7','L7'].Font.Bold := True;
               Hoja.Range['L7','L7'].Font.Color := clBlack;
               Hoja.Range['L7','L7'].Borders.Color := clBlack;
               Hoja.Range['L7','L7'].Interior.Color := clMoneyGreen;
               Hoja.Range['L7','L7'].HorizontalAlignment := xlCenter;
               Hoja.Range['L7','L7'].WrapText := True;

               Hoja.Cells.Item[7, 13] := 'Cantidad Original';
               Hoja.Range['M7','M7'].Font.Bold := True;
               Hoja.Range['M7','M7'].Font.Color := clBlack;
               Hoja.Range['M7','M7'].Borders.Color := clBlack;
               Hoja.Range['M7','M7'].Interior.Color := clMoneyGreen;
               Hoja.Range['M7','M7'].HorizontalAlignment := xlCenter;
               Hoja.Range['M7','M7'].WrapText := True;

               Hoja.Cells.Item[7, 14] := 'Nueva Cantidad';
               Hoja.Range['N7','N7'].Font.Bold := True;
               Hoja.Range['N7','N7'].Font.Color := clBlack;
               Hoja.Range['N7','N7'].Borders.Color := clBlack;
               Hoja.Range['N7','N7'].Interior.Color := clMoneyGreen;
               Hoja.Range['N7','N7'].HorizontalAlignment := xlCenter;
               Hoja.Range['N7','N7'].WrapText := True;

               Hoja.Cells.Item[7, 15] := 'Diferencia';
               Hoja.Range['O7','O7'].Font.Bold := True;
               Hoja.Range['O7','O7'].Font.Color := clBlack;
               Hoja.Range['O7','O7'].Borders.Color := clBlack;
               Hoja.Range['O7','O7'].Interior.Color := clMoneyGreen;
               Hoja.Range['O7','O7'].HorizontalAlignment := xlCenter;
               Hoja.Range['O7','O7'].WrapText := True;

               Hoja.Cells.Item[7, 16] := 'Costo Unitario';
               Hoja.Range['P7','P7'].Font.Bold := True;
               Hoja.Range['P7','P7'].Font.Color := clBlack;
               Hoja.Range['P7','P7'].Borders.Color := clBlack;
               Hoja.Range['P7','P7'].Interior.Color := clMoneyGreen;
               Hoja.Range['P7','P7'].HorizontalAlignment := xlCenter;
               Hoja.Range['P7','P7'].WrapText := True;

               Hoja.Cells.Item[7, 17] := 'Costo Modificado';
               Hoja.Range['Q7','Q7'].Font.Bold := True;
               Hoja.Range['Q7','Q7'].Font.Color := clBlack;
               Hoja.Range['Q7','Q7'].Borders.Color := clBlack;
               Hoja.Range['Q7','Q7'].Interior.Color := clMoneyGreen;
               Hoja.Range['Q7','Q7'].HorizontalAlignment := xlCenter;
               Hoja.Range['Q7','Q7'].WrapText := True;

               Hoja.Cells.Item[7, 18] := 'IVA';
               Hoja.Range['R7','R7'].Font.Bold := True;
               Hoja.Range['R7','R7'].Font.Color := clBlack;
               Hoja.Range['R7','R7'].Borders.Color := clBlack;
               Hoja.Range['R7','R7'].Interior.Color := clMoneyGreen;
               Hoja.Range['R7','R7'].HorizontalAlignment := xlCenter;
               Hoja.Range['R7','R7'].WrapText := True;

               Hoja.Cells.Item[7, 19] := 'Diferencia Valorizada';
               Hoja.Range['S7','S7'].Font.Bold := True;
               Hoja.Range['S7','S7'].Font.Color := clBlack;
               Hoja.Range['S7','S7'].Borders.Color := clBlack;
               Hoja.Range['S7','S7'].Interior.Color := clMoneyGreen;
               Hoja.Range['S7','S7'].HorizontalAlignment := xlCenter;
               Hoja.Range['S7','S7'].WrapText := True;

               //Determinamos los anchos de columnas
               Hoja.Range['A1','A1'].ColumnWidth:= 12; {1}
               Hoja.Range['B1','B1'].ColumnWidth:= 25; {2}
               Hoja.Range['C1','C1'].ColumnWidth:= 20; {3}
               Hoja.Range['D1','D1'].ColumnWidth:= 15; {4}
               Hoja.Range['E1','E1'].ColumnWidth:= 12; {5}
               Hoja.Range['F1','F1'].ColumnWidth:= 14; {6}
               Hoja.Range['G1','G1'].ColumnWidth:= 12; {7}
               Hoja.Range['H1','H1'].ColumnWidth:= 35; {8}
               Hoja.Range['I1','I1'].ColumnWidth:= 10; {9}
               Hoja.Range['J1','J1'].ColumnWidth:= 30; {15}
               Hoja.Range['K1','K1'].ColumnWidth:= 25; {16}
               Hoja.Range['L1','L1'].ColumnWidth:= 25; {10}
               Hoja.Range['M1','M1'].ColumnWidth:= 12; {11}
               Hoja.Range['N1','N1'].ColumnWidth:= 12; {12}
               Hoja.Range['O1','O1'].ColumnWidth:= 12; {13}
               Hoja.Range['P1','P1'].ColumnWidth:= 12; {14}
               Hoja.Range['Q1','Q1'].ColumnWidth:= 12; {15}
               Hoja.Range['R1','R1'].ColumnWidth:= 12; {16}
               Hoja.Range['S1','S1'].ColumnWidth:= 12; {16}

               ModuloBD.Q1.Close;
               ModuloBD.Q1.SQL.Clear;
               ModuloBD.Q1.SQL.Add(s_excel);
               ModuloBD.Q1.Open;

               Fila            := 8;
               TotalValorizado := 0;

               while not(ModuloBD.Q1.Eof) do begin

                  if   (fila mod 2)=0
                  then color:=clWhite
                  else color:=clSilver;

                  Total := (ModuloBD.Q1.FieldByName('cantidad_nueva').AsFloat-ModuloBD.Q1.FieldByName('cantidad').AsFloat)*ModuloBD.Q1.FieldByName('costounit').AsFloat
                           +(ModuloBD.Q1.FieldByName('costounit').AsFloat-ModuloBD.Q1.FieldByName('costounit_modificado').AsFloat)*ModuloBD.Q1.FieldByName('cantidad_nueva').AsFloat;

                  IVA := ModuloBD.Q1.FieldByName('imp1').AsFloat;

                  TotalValorizado := TotalValorizado+(Total+IVA);

                  Hoja.Cells.Item[fila, 1] := ModuloBD.Q1.FieldByName('id_mov').AsString;
                  Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 2] := ModuloBD.Q1.FieldByName('nombre_proveedor').AsString;
                  Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 3] := ModuloBD.Q1.FieldByName('bdestino').AsString;
                  Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 4] := ModuloBD.Q1.FieldByName('numero_docto_nc').AsString;
                  Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

                  Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].NumberFormat:='@';
                  Hoja.Cells.Item[fila, 5] := ModuloBD.Q1.FieldByName('fecha_nc').AsString;
                  Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 6] := ModuloBD.Q1.FieldByName('nro_folio').AsString;
                  Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 7] := ModuloBD.Q1.FieldByName('id_articulo').AsString;
                  Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 8] := ModuloBD.Q1.FieldByName('nombre_articulo').AsString;
                  Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 9] := ModuloBD.Q1.FieldByName('abrev').AsString;
                  Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 10] := ModuloBD.Q1.FieldByName('descripcion').AsString;
                  Hoja.Range['J'+inttostr(fila),'J'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 11] := ModuloBD.Q1.FieldByName('nombre_op_solicita').AsString;
                  Hoja.Range['K'+inttostr(fila),'K'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 12] := ModuloBD.Q1.FieldByName('nombre_op_autoriza').AsString;
                  Hoja.Range['L'+inttostr(fila),'L'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 13] := Format('%12.2f', [ModuloBD.Q1.FieldByName('cantidad').AsFloat]);
                  Hoja.Range['M'+inttostr(fila),'M'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 14] := Format('%12.2f', [ModuloBD.Q1.FieldByName('cantidad_nueva').AsFloat]);
                  Hoja.Range['N'+inttostr(fila),'N'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 15] :=  Format('%12.2f', [ModuloBD.Q1.FieldByName('diferencia_cantidad').AsFloat]);
                  Hoja.Range['O'+inttostr(fila),'O'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 16] := Format('%12.2f', [ModuloBD.Q1.FieldByName('costounit').AsFloat]);
                  Hoja.Range['P'+inttostr(fila),'P'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 17] := Format('%12.2f', [ModuloBD.Q1.FieldByName('costounit_modificado').AsFloat]);
                  Hoja.Range['Q'+inttostr(fila),'Q'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 18] := Format('%12.2f', [IVA]);
                  Hoja.Range['R'+inttostr(fila),'R'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 19] := Format('%12.2f', [Total+IVA]);
                  Hoja.Range['S'+inttostr(fila),'S'+inttostr(fila)].Interior.Color := color;

                  ModuloBD.Q1.Next;

                  Fila:=Fila+1;

               end;

               Hoja.Cells.Item[fila, 1] := 'TOTALES';
               Hoja.Cells.Item[fila, 19] := Format('%12.2f', [TotalValorizado]);

               Excel.ActiveWorkbook.SaveAs(DestinoFile,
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

         FrmRptNotaAjuste_v2.QuickRep1.Preview;

      end;

   end;


   if rdb_resumen.Checked then begin

      s := 'select id_mov,bdestino,costounit,cantidad,nombre_articulo, abrev,numero_docto_nc,'
         + 'fecha_nc,nombre_proveedor,id_articulo,rut_proveedor,dv_proveedor,nro_folio,cantidad_nueva,'
         + 'diferencia_cantidad,costounit_modificado,diferencia_costounit,imp1,descripcion,nombre_operador,'
         + 'nombre_op_solicita,nombre_op_autoriza '
         + 'from rptajustebodega '
         + 'order by bdestino, fecha_nc, nombre_articulo, nro_folio';

      FrmRptNotaAjuste_v3.qSS_Query1.SQL.Clear;
      FrmRptNotaAjuste_v3.qSS_Query1.SQL.Add(s);
      FrmRptNotaAjuste_v3.qSS_Query1.Open;

      s_excel := s;

      if   FrmRptNotaAjuste_v3.qSS_Query1.Eof
      then ShowMessage('No existen datos para mostrar')
      else begin

         FormatSettings.ShortDateFormat := 'dd-mm-yyyy';

         FrmRptNotaAjuste_v3.fecha.Caption := 'Desde: '+DateToStr(desde.DateTime)+' hasta: '+DateToStr(hasta.DateTime);

         if chk_excel.Checked then begin

            s:='select nombre, direccion,telefono from conf_sistema';

            PQueryADO(ModuloBD.Q1,s,'o','seleccionando datos del local');

            NombreLocal    := ModuloBD.Q1.fieldbyname('nombre').asstring;
            DireccionLocal := ModuloBD.Q1.fieldbyname('direccion').asstring;
            TelefonoLocal  := ModuloBD.Q1.fieldbyname('telefono').asstring;

            //Lo primero que hacemos antes de salir es guardarlo
            FormatSettings.ShortDateFormat:='yyyymmdd';

            Fechas:=DatetoStr(Desde.DateTime)+'_'+DatetoStr(Hasta.DateTime);

            SaveDialog1.FileName:='AjusteBodega_Resumen_'+Fechas+'.xlsx';

            if SaveDialog1.Execute then begin

               DestinoFile:=SaveDialog1.FileName;

               GeneroArchivo:=True;

            end
            else GeneroArchivo:=False;

            if GeneroArchivo then begin

               FormatSettings.ShortDateFormat := 'dd-mm-yyyy';
               Fechas := DateToStr(desde.DateTime)+' al '+DateToStr(hasta.DateTime);

               Excel.Connect;

               Excel.Workbooks.Add( NULL, 0 );

               Excel.Visible[0]:=False;

               Hoja := Excel.Worksheets.Item[1] as _WorkSheet;

               Hoja.Name := 'Ajuste de Bodega';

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

               Hoja.Cells.Item[4, 1] := 'Fechas: '+Fechas;
               Hoja.Range['A4','C4'].MergeCells := True;
               Hoja.Range['A4','C4'].Font.Bold := True;
               Hoja.Range['A4','C4'].Font.Color := clBlack;
               Hoja.Range['A4','C4'].Borders.Color := clBlack;
               Hoja.Range['A4','C4'].Interior.Color := clMoneyGreen;

               //TITULO DEL REPORTE
               Hoja.Cells.Item[6, 1] := 'REPORTE RESUMEN AJUSTE DE BODEGA';
               Hoja.Range['A6','I6'].Font.Bold := True;
               Hoja.Range['A6','I6'].Font.Color := clBlack;
               Hoja.Range['A6','I6'].MergeCells := True;
               Hoja.Range['A6','I6'].Borders.Color := clBlack;
               Hoja.Range['A6','I6'].Interior.Color := clMoneyGreen;
               Hoja.Range['A6','I6'].HorizontalAlignment := xlCenter;

               //ENCABEZADOS DE LOS DATOS
               Hoja.Cells.Item[7, 1] := 'Bodega Ajuste';
               Hoja.Range['A7','A7'].Font.Bold := True;
               Hoja.Range['A7','A7'].Font.Color := clBlack;
               Hoja.Range['A7','A7'].Borders.Color := clBlack;
               Hoja.Range['A7','A7'].Interior.Color := clMoneyGreen;
               Hoja.Range['A7','A7'].HorizontalAlignment := xlCenter;
               Hoja.Range['A7','A7'].WrapText := True;

               Hoja.Cells.Item[7, 2] := 'Código artículo';
               Hoja.Range['B7','B7'].Font.Bold := True;
               Hoja.Range['B7','B7'].Font.Color := clBlack;
               Hoja.Range['B7','B7'].Borders.Color := clBlack;
               Hoja.Range['B7','B7'].Interior.Color := clMoneyGreen;
               Hoja.Range['B7','B7'].HorizontalAlignment := xlCenter;
               Hoja.Range['B7','B7'].WrapText := True;

               Hoja.Cells.Item[7, 3] := 'Nombre artículo';
               Hoja.Range['C7','C7'].Font.Bold := True;
               Hoja.Range['C7','C7'].Font.Color := clBlack;
               Hoja.Range['C7','C7'].Borders.Color := clBlack;
               Hoja.Range['C7','C7'].Interior.Color := clMoneyGreen;
               Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;
               Hoja.Range['C7','C7'].WrapText := True;

               Hoja.Cells.Item[7, 4] := 'Nombre unidad';
               Hoja.Range['D7','D7'].Font.Bold := True;
               Hoja.Range['D7','D7'].Font.Color := clBlack;
               Hoja.Range['D7','D7'].Borders.Color := clBlack;
               Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
               Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;
               Hoja.Range['D7','D7'].WrapText := True;

               Hoja.Cells.Item[7, 5] := 'Fecha';
               Hoja.Range['E7','E7'].Font.Bold := True;
               Hoja.Range['E7','E7'].Font.Color := clBlack;
               Hoja.Range['E7','E7'].Borders.Color := clBlack;
               Hoja.Range['E7','E7'].Interior.Color := clMoneyGreen;
               Hoja.Range['E7','E7'].HorizontalAlignment := xlCenter;
               Hoja.Range['E7','E7'].WrapText := True;

               Hoja.Cells.Item[7, 6] := 'Nro. Folio';
               Hoja.Range['F7','F7'].Font.Bold := True;
               Hoja.Range['F7','F7'].Font.Color := clBlack;
               Hoja.Range['F7','F7'].Borders.Color := clBlack;
               Hoja.Range['F7','F7'].Interior.Color := clMoneyGreen;
               Hoja.Range['F7','F7'].HorizontalAlignment := xlCenter;
               Hoja.Range['F7','F7'].WrapText := True;

               Hoja.Cells.Item[7, 7] := 'Operador Solicta';
               Hoja.Range['G7','G7'].Font.Bold := True;
               Hoja.Range['G7','G7'].Font.Color := clBlack;
               Hoja.Range['G7','G7'].Borders.Color := clBlack;
               Hoja.Range['G7','G7'].Interior.Color := clMoneyGreen;
               Hoja.Range['G7','G7'].HorizontalAlignment := xlCenter;
               Hoja.Range['G7','G7'].WrapText := True;

               Hoja.Cells.Item[7, 8] := 'Operador Autoriza';
               Hoja.Range['H7','H7'].Font.Bold := True;
               Hoja.Range['H7','H7'].Font.Color := clBlack;
               Hoja.Range['H7','H7'].Borders.Color := clBlack;
               Hoja.Range['H7','H7'].Interior.Color := clMoneyGreen;
               Hoja.Range['H7','H7'].HorizontalAlignment := xlCenter;
               Hoja.Range['H7','H7'].WrapText := True;


               Hoja.Cells.Item[7, 9] := 'Valorización ajuste';
               Hoja.Range['I7','I7'].Font.Bold := True;
               Hoja.Range['I7','I7'].Font.Color := clBlack;
               Hoja.Range['I7','I7'].Borders.Color := clBlack;
               Hoja.Range['I7','I7'].Interior.Color := clMoneyGreen;
               Hoja.Range['I7','I7'].HorizontalAlignment := xlCenter;
               Hoja.Range['I7','I7'].WrapText := True;

               //Determinamos los anchos de columnas
               Hoja.Range['A1','A1'].ColumnWidth:= 21; {1}
               Hoja.Range['B1','B1'].ColumnWidth:= 10; {2}
               Hoja.Range['C1','C1'].ColumnWidth:= 36; {3}
               Hoja.Range['D1','D1'].ColumnWidth:= 10; {4}
               Hoja.Range['E1','E1'].ColumnWidth:= 12; {5}
               Hoja.Range['F1','F1'].ColumnWidth:= 10; {6}
               Hoja.Range['G1','G1'].ColumnWidth:= 30; {7}
               Hoja.Range['H1','H1'].ColumnWidth:= 30; {8}
               Hoja.Range['I1','I1'].ColumnWidth:= 16; {8}

               ModuloBD.Q1.Close;
               ModuloBD.Q1.SQL.Clear;
               ModuloBD.Q1.SQL.Add(s_excel);
               ModuloBD.Q1.Open;

               Fila            := 8;
               TotalValorizado := 0;

               while not(ModuloBD.Q1.Eof) do begin

                  if   (fila mod 2)=0
                  then color:=clWhite
                  else color:=clSilver;

                  Total := (ModuloBD.Q1.FieldByName('cantidad_nueva').AsFloat-ModuloBD.Q1.FieldByName('cantidad').AsFloat)*ModuloBD.Q1.FieldByName('costounit').AsFloat
                           +(ModuloBD.Q1.FieldByName('costounit').AsFloat-ModuloBD.Q1.FieldByName('costounit_modificado').AsFloat)*ModuloBD.Q1.FieldByName('cantidad_nueva').AsFloat;

                  IVA := ModuloBD.Q1.FieldByName('imp1').AsFloat;

                  TotalValorizado := TotalValorizado+(Total+IVA);

                  Hoja.Cells.Item[fila, 1] := ModuloBD.Q1.FieldByName('bdestino').AsString;
                  Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 2] := ModuloBD.Q1.FieldByName('id_articulo').AsString;
                  Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 3] := ModuloBD.Q1.FieldByName('nombre_articulo').AsString;
                  Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 4] := ModuloBD.Q1.FieldByName('abrev').AsString;
                  Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

                  Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].NumberFormat:='@';
                  Hoja.Cells.Item[fila, 5] := ModuloBD.Q1.FieldByName('fecha_nc').AsString;
                  Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 6] := ModuloBD.Q1.FieldByName('nro_folio').AsString;
                  Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 7] := ModuloBD.Q1.FieldByName('nombre_op_solicita').AsString;
                  Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 8] := ModuloBD.Q1.FieldByName('nombre_op_autoriza').AsString;
                  Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 9] := Format('%12.2f', [Total+IVA]);
                  Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;

                  ModuloBD.Q1.Next;

                  Fila:=Fila+1;

               end;

               Hoja.Cells.Item[fila, 1] := 'TOTALES';
               Hoja.Cells.Item[fila, 9] := Format('%12.2f', [TotalValorizado]);

               Excel.ActiveWorkbook.SaveAs(DestinoFile,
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

         FrmRptNotaAjuste_v3.QuickRep1.Preview;

      end;

   end;

   if IsForm('TFrmRptNotaAjuste_v2')
   then FreeAndNil(FrmRptNotaAjuste_v2);

   if IsForm('TFrmRptNotaAjuste_v3')
   then FreeAndNil(FrmRptNotaAjuste_v3);

end;

procedure TFrmFiltroNotasAjuste.Button2Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmFiltroNotasAjuste.cbx_periodoClick(Sender: TObject);
begin
   Txt_NumPeriodo.Text:=IntToStr(cbx_periodo.KeyValue);
end;

procedure TFrmFiltroNotasAjuste.chk_bodegaClick(Sender: TObject);
begin

   if   chk_bodega.Checked
   then cbx_BodNotaAjuste.Enabled:=True
   else cbx_BodNotaAjuste.Enabled:=False;

end;

procedure TFrmFiltroNotasAjuste.chk_fechaClick(Sender: TObject);
begin

   if chk_fecha.Checked then begin

      chk_periodo.Checked := False;
      desde.Enabled       := True;
      hasta.Enabled       := True;

   end
   else begin

      desde.Enabled := False;
      hasta.Enabled := False;

   end;

end;

procedure TFrmFiltroNotasAjuste.chk_idmovClick(Sender: TObject);
begin

   if chk_idmov.Checked then begin

      Txt_IdMov.Enabled := True;

      Txt_IdMov.SetFocus;

   end
   else begin

      Txt_IdMov.Enabled := False;

      Txt_IdMov.Text := '';

   end;

end;

procedure TFrmFiltroNotasAjuste.chk_ndocuClick(Sender: TObject);
begin
    if chk_ndocu.Checked then begin
        Txt_NumDoc.Enabled:=True;
        Txt_NumDoc.SetFocus;
    end
    else begin
        Txt_NumDoc.Enabled:=False;
        Txt_NumDoc.Text:='';
    end;
end;

procedure TFrmFiltroNotasAjuste.chk_periodoClick(Sender: TObject);
begin
   if chk_periodo.Checked then begin
       chk_fecha.Checked:=false;
       desde.Enabled := False;
       hasta.Enabled := False;
       cbx_periodo.Enabled:=True;
       rdb_historicos.Checked:=True;
   end
   else begin
       rdb_actuales.Checked:=True;
       chk_fecha.Checked:=True;
       cbx_periodo.Enabled:=False;
   end;
end;

procedure TFrmFiltroNotasAjuste.FormCreate(Sender: TObject);
begin
    Desde.DateTime:=Date;
    Hasta.DateTime:=Date;
end;

procedure TFrmFiltroNotasAjuste.hastaExit(Sender: TObject);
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
       Showmessage('La fecha ''hasta'' no puede ser menor que la fecha ''desde''');
       hasta.SetFocus;
   end;
end;

procedure TFrmFiltroNotasAjuste.Txt_IdMovKeyPress(Sender: TObject;
  var Key: Char);
begin
  If not (key in ['0'..'9',chr(8)]) then key:=chr(0);
end;

procedure TFrmFiltroNotasAjuste.Txt_NumDocKeyPress(Sender: TObject;
  var Key: Char);
begin
  If not (key in ['0'..'9',chr(8)]) then key:=chr(0);
end;

end.
