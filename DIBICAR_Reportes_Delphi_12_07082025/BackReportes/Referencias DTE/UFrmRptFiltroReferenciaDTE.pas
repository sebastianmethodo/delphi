unit UFrmRptFiltroReferenciaDTE;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.DBCtrls,
  Vcl.OleServer, ExcelXP, Data.DB, Bde.DBTables, Vcl.ExtCtrls, shared;

type
  TFrmRptFiltroReferenciaDTE = class(TForm)
    Panel1: TPanel;
    Label3: TLabel;
    chk_cliente: TCheckBox;
    qExcel: TQuery;
    SaveDialog1: TSaveDialog;
    Excel: TExcelApplication;
    Panel9: TPanel;
    chk_excel: TCheckBox;
    Panel2: TPanel;
    Label4: TLabel;
    chk_caja: TCheckBox;
    Button1: TButton;
    Button2: TButton;
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    chk_fecha: TCheckBox;
    Panel4: TPanel;
    Label6: TLabel;
    chk_referencia: TCheckBox;
    Panel5: TPanel;
    Label7: TLabel;
    chk_dte: TCheckBox;
    Panel6: TPanel;
    Label8: TLabel;
    chk_rango: TCheckBox;
    cbx_clientes: TDBLookupComboBox;
    Txt_Desde: TEdit;
    Txt_Hasta: TEdit;
    dsCliente: TDataSource;
    qCliente: TQuery;
    qCaja: TQuery;
    qReferencia: TQuery;
    cbx_TipoDte: TComboBox;
    cbx_caja: TComboBox;
    Q1: TQuery;
    Q2: TQuery;
    cbx_referencia: TComboBox;
    Panel7: TPanel;
    Label9: TLabel;
    chk_modo_pago: TCheckBox;
    cbx_modo_pago: TComboBox;
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure chk_clienteClick(Sender: TObject);
    procedure chk_cajaClick(Sender: TObject);
    procedure chk_referenciaClick(Sender: TObject);
    procedure chk_dteClick(Sender: TObject);
    procedure chk_rangoClick(Sender: TObject);
    procedure hastaExit(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Txt_DesdeKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_HastaKeyPress(Sender: TObject; var Key: Char);
    procedure chk_modo_pagoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptFiltroReferenciaDTE: TFrmRptFiltroReferenciaDTE;

implementation

uses UFrmRptReferenciaDTE;

{$R *.dfm}

function ExtraeStr(cadena:string):string;
var
  i,Largo:integer;
  Resultado:string;
begin
   Largo:=Length(cadena);
   Resultado:='';
   for i:=1 to Largo do
      if Copy(cadena,i,1) = '-' then
        Break
      else
         Resultado:=Resultado+Copy(cadena,i,1);

   ExtraeStr:=Resultado;
end;

procedure TFrmRptFiltroReferenciaDTE.Button1Click(Sender: TObject);
var
  s:string;
  FiltroFechas,FiltroCliente,FiltroCaja:string;
  FiltroReferencia,FiltroDTE,FiltroRango:string;
  TipoDocumento,NumFolio,Rut:string;
  Neto,Iva,Total:real;
  FiltroFechaNC,FiltroClienteNC,FiltroCajaNC:string;
  Receptor,NombreCaja:string;
  FiltroModoPago,campos_select:string;
  Largo1,Largo2:integer;

  {Variables para Exportacion}
  Hoja:_WorkSheet;
  color:OleVariant;
  NombreLocal,DireccionLocal,TelefonoLocal:string;
  Fila:integer;
  DestinoFile,NombreFamilia,Fechas:string;
  s_excel:string;
  GeneroArchivo:Boolean;
  {-}
begin
  FiltroFechas:='';
  FiltroCliente:='';
  FiltroCaja:='';
  FiltroReferencia:='';
  FiltroDTE:='';
  FiltroRango:='';
  FiltroFechaNC:='';
  FiltroClienteNC:='';
  FiltroCajaNC:='';
  FiltroModoPago:='';

  FormatSettings.DateSeparator:='-';
  FormatSettings.ShortDateFormat:='yyyy-mm-dd';

  if chk_fecha.Checked then begin
    FiltroFechas:=' and dc.fecha>="'+DateToStr(desde.DateTime)+'" and dc.fecha<="'+DateToStr(hasta.DateTime)+'" ';
    FiltroFechaNC:=' and nc.fecha>="'+DateToStr(desde.DateTime)+'" and nc.fecha<="'+DateToStr(hasta.DateTime)+'" ';
  end;

  if chk_cliente.Checked then
    if cbx_clientes.Text = ''  then begin
        ShowMessage('Debe seleccionar al cliente');
        Exit;
    end
    else begin
           FiltroCliente:=' and dc.id_cliente='+IntTostr(cbx_clientes.KeyValue);
           FiltroClienteNC:=' and nc.id_cliente='+IntTostr(cbx_clientes.KeyValue);
    end;

  if chk_caja.Checked then
    if cbx_caja.Text = '' then begin
        ShowMessage('Debe seleccionar el nombre de la caja');
        Exit;
    end
    else begin
           FiltroCaja:=' and upper(t.documento) like "%'+UpperCase(cbx_caja.Text)+'" ';
           FiltroCajaNC:=' and upper(nc.nombre_caja)="'+UpperCase(cbx_caja.Text)+'" ';
    end;

  if chk_referencia.Checked then
    FiltroReferencia:=' and upper(r.tipo_referencia)="'+UpperCase(cbx_referencia.Text)+'" ';

  if chk_modo_pago.Checked then
    if cbx_modo_pago.Text = '' then begin
        ShowMessage('Debe seleccionar el modo de pago');
        Exit;
    end
    else
       FiltroModoPago:=' and upper(r.MODO_PAGO)="'+UpperCase(cbx_modo_pago.Text)+'" ';

  if chk_dte.Checked then
    if cbx_TipoDte.Text = '' then begin
        ShowMessage('Debe seleccionar el tipo de DTE');
        Exit;
    end;

  if chk_rango.Checked then begin
    if Trim(Txt_Desde.Text) = '' then begin
        ShowMessage('Debe seleccionar el rango "desde" de folios');
        Exit;
    end;

    if Trim(Txt_Hasta.Text) = '' then begin
        ShowMessage('Debe seleccionar el rango "hasta" de folios');
        Exit;
    end;

    if StrToFloat(Txt_Desde.Text) > StrToFloat(Txt_Hasta.Text) then begin
        ShowMessage('El rango de folios es incorrecto');
        Exit;
    end;

  end;

  s:='delete from rpt_dte_emitidos';
  PQuery(Q1,s,'e','');

  s:='select t.documento, dc.id_mesa, dc.ndocto, dc.monto, dc.fecha, dc.id_cliente, '
      +'c.nombre, c.rut, c.dv, r.modo_pago, IFNULL(r.fecha_vencimiento,"1900-01-01") '
      +'as fecha_vencimiento, r.tipo_referencia, r.folio_referencia, '
      +'IFNULL(r.fecha_referencia,"1900-01-01") as fecha_referencia, r.razon_observacion, '
      +'r.NOMBRE_CAJA '
      +'from tipo_docto t, docto_cliente dc LEFT JOIN referencias_dte r ON dc.id_mesa=r.id_mesa '
      +'LEFT JOIN clientes c ON dc.id_cliente=c.id_cliente '
      +'where dc.ID_TIPODOCTO=t.ID_TIPODOCTO and ndocto like "E%" '
      +FiltroFechas
      +FiltroCliente
      +FiltroCaja
      +FiltroReferencia
      +FiltroModoPago
      +' order by dc.fecha';
  PQuery(Q1,s,'o','');
  while Not(Q1.Eof) do begin
      TipoDocumento:=ExtraeSTr(Q1.FieldByName('documento').AsString);
      NumFolio:=Copy(Q1.FieldByName('ndocto').AsString,3,Length(Q1.FieldByName('ndocto').AsString)-2);
      if Q1.FieldByName('rut').AsString = '' then
         Rut:='66666666-6'
      else
         Rut:=Q1.FieldByName('rut').AsString+'-'+Q1.FieldByName('dv').AsString;

      if Q1.FieldByName('nombre').AsString = '' then
         Receptor:='Receptor No Electrónico'
      else
         Receptor:=Q1.FieldByName('nombre').AsString;

      if Trim(Q1.FieldByName('nombre_caja').AsString) = '' then begin
          Largo1:=Length(TipoDocumento);
          Largo2:=Length(Q1.FieldByName('documento').AsString);
          NombreCaja:=Copy(Q1.FieldByName('documento').AsString,Largo1+2,Largo2-Largo1);
      end
      else
         NombreCaja:=Trim(Q1.FieldByName('nombre_caja').AsString);


      Neto:=Q1.FieldByName('monto').AsFloat/1.19;
      Iva:=Q1.FieldByName('monto').AsFloat-Neto;
      Total:=Q1.FieldByName('monto').AsFloat;

      s:='insert into rpt_dte_emitidos (tipo_documento,folio,rut,razon_social,fecha_emision,monto_neto,'
          +'monto_iva,monto_total,caja,modo_pago,fecha_vencimiento,tipo_referencia,folio_referencia,'
          +'fecha_referencia,razon,id_mesa) values ('
          +'"'+TipoDocumento+'",'
          +'"'+NumFolio+'",'
          +'"'+Rut+'",'
          +'"'+Receptor+'",'
          +'"'+Q1.FieldByName('fecha').AsString+'",'
          +FloatToStr(Neto)+','
          +FloatToStr(Iva)+','
          +FloatToStr(Total)+','
          +'"'+NombreCaja+'",'
          +'"'+Q1.FieldByName('modo_pago').AsString+'",'
          +'"'+Q1.FieldByName('fecha_vencimiento').AsString+'",'
          +'"'+Q1.FieldByName('tipo_referencia').AsString+'",'
          +'"'+Q1.FieldByName('folio_referencia').AsString+'",'
          +'"'+Q1.FieldByName('fecha_referencia').AsString+'",'
          +'"'+Q1.FieldByName('razon_observacion').AsString+'",'
          +Q1.FieldByName('id_mesa').AsString+')';
      PQuery(Q2,s,'e','');

      Q1.Next;
  end;

  {
    Notas de Credito
    07/10/2019
  }
  if Not(chk_referencia.Checked) and Not(chk_modo_pago.Checked) then begin
      s:='select nc.id_cliente, nc.id_mesa, c.nombre, c.rut, c.dv, (nc.numero_folio_docto) as folio_referencia, nc.fecha, '
          +'(nc.monto+nc.descuento) as total, (nc.tipo_documento) as tipo_referencia, nc.tipo_pago, nc.motivo, '
          +'nc.NOMBRE_CAJA, (nc.numero_folio_nc) as numero_folio, o.NOMBRE as NomOperador '
          +'from operador o, nota_credito_docto_electronico nc left join clientes c  on nc.ID_CLIENTE=c.id_cliente '
          +'where o.ID_OPERADOR=nc.ID_OPERADOR '
          +FiltroFechaNC
          +FiltroClienteNC
          +FiltroCajaNC
          +' order by nc.fecha';
      PQuery(Q1,s,'o','');
      while Not(Q1.Eof) do begin
          TipoDocumento:='NOTA CREDITO';
          NumFolio:=Q1.FieldByName('numero_folio').AsString;
          if Q1.FieldByName('rut').AsString = '' then
            Rut:='66666666-6';

          if Q1.FieldByName('nombre').AsString = '' then
             Receptor:='Receptor No Electrónico'
          else
             Receptor:=Q1.FieldByName('nombre').AsString;

          Neto:=Q1.FieldByName('total').AsFloat/1.19;
          Iva:=Q1.FieldByName('total').AsFloat-Neto;
          Total:=Q1.FieldByName('total').AsFloat;

          s:='insert into rpt_dte_emitidos (tipo_documento,folio,rut,razon_social,fecha_emision,monto_neto,'
                +'monto_iva,monto_total,caja,modo_pago,fecha_vencimiento,tipo_referencia,folio_referencia,'
                +'fecha_referencia,razon,id_mesa) values ('
                +'"'+TipoDocumento+'",'
                +'"'+NumFolio+'",'
                +'"'+Rut+'",'
                +'"'+Receptor+'",'
                +'"'+Q1.FieldByName('fecha').AsString+'",'
                +FloatToStr(Neto)+','
                +FloatToStr(Iva)+','
                +FloatToStr(Total)+','
                +'"'+Q1.FieldByName('nombre_caja').AsString+'",'
                +'"'+Q1.FieldByName('tipo_pago').AsString+'",'
                +'"'+Q1.FieldByName('fecha').AsString+'",'
                +'"'+Q1.FieldByName('tipo_referencia').AsString+'",'
                +'"'+Q1.FieldByName('folio_referencia').AsString+'",'
                +'"'+Q1.FieldByName('fecha').AsString+'",'
                +'"'+Q1.FieldByName('motivo').AsString+'",'
                +Q1.FieldByName('id_mesa').AsString+')';
          PQuery(Q2,s,'e','');

          Q1.Next;
      end;
  end;

  if chk_dte.Checked then
    FiltroDTE:=' upper(tipo_documento)="'+UpperCase(cbx_TipoDTE.Text)+'" ';

  if chk_rango.Checked then
    FiltroRango:=' folio>='+Txt_Desde.Text+' and folio<='+Txt_Hasta.Text;

  campos_select:='tipo_documento, folio, rut, razon_social, fecha_emision, monto_neto, monto_iva, monto_total, caja, modo_pago, '
                  +'IF(fecha_vencimiento="1900-01-01","",fecha_vencimiento) as fecha_vencimiento, tipo_referencia, folio_referencia, '
                  +'IF(fecha_referencia="1900-01-01","",fecha_referencia) as fecha_referencia, razon, id_mesa ';
  if (FiltroDTE = '') and (FiltroRango = '') then
     s:='select '+campos_select+' from rpt_dte_emitidos'
  else
     if (FiltroDTE <> '') and (FiltroRango <> '') then
        s:='select '+campos_select+' from rpt_dte_emitidos where '+FiltroDTE+' and '+FiltroRango
     else
        if FiltroDTE <> '' then
           s:='select '+campos_select+' from rpt_dte_emitidos where '+FiltroDTE
        else
           if FiltroRango <> '' then
              s:='select '+campos_select+' from rpt_dte_emitidos where '+FiltroRango;


  s_excel:=s;
  Application.CreateForm(TFrmRptReferenciaDTE,FrmRptReferenciaDTE);
  FrmRptReferenciaDTE.Query1.SQL.Clear;
  FrmRptReferenciaDTE.Query1.SQL.Add(s);
  FrmRptReferenciaDTE.Query1.Open;
  if FrmRptReferenciaDTE.Query1.Eof then
    ShowMessage('No hay datos que mostrar')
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
              SaveDialog1.FileName:='DTE_emitidos_'+Fechas+'.xls';
              if SaveDialog1.Execute then begin
                DestinoFile:=SaveDialog1.FileName;
                GeneroArchivo:=True;
              end
              else
                 GeneroArchivo:=False;

              if GeneroArchivo then begin
                    FormatSettings.ShortDateFormat:='dd-mm-yyyy';
                    Fechas:=DateToStr(desde.DateTime)+' al '+DateToStr(hasta.DateTime);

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
                    Hoja.Name := 'DTE Emitidos';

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
                    Hoja.Cells.Item[6, 1] := 'REPORTE DTE EMITIDOS';
                    Hoja.Range['A6','P6'].Font.Bold := True;
                    Hoja.Range['A6','P6'].Font.Color := clBlack;
                    Hoja.Range['A6','P6'].MergeCells := True;
                    Hoja.Range['A6','P6'].Borders.Color := clBlack;
                    Hoja.Range['A6','P6'].Interior.Color := clMoneyGreen;
                    Hoja.Range['A6','P6'].HorizontalAlignment := xlCenter;

                    //ENCABEZADOS DE LOS DATOS
                    Hoja.Cells.Item[7, 1] := 'RUT';
                    Hoja.Range['A7','A7'].Font.Bold := True;
                    Hoja.Range['A7','A7'].Font.Color := clBlack;
                    Hoja.Range['A7','A7'].Borders.Color := clBlack;
                    Hoja.Range['A7','A7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['A7','A7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['A7','A7'].WrapText := True;

                    Hoja.Cells.Item[7, 2] := 'Razón Social';
                    Hoja.Range['B7','B7'].Font.Bold := True;
                    Hoja.Range['B7','B7'].Font.Color := clBlack;
                    Hoja.Range['B7','B7'].Borders.Color := clBlack;
                    Hoja.Range['B7','B7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['B7','B7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['B7','B7'].WrapText := True;

                    Hoja.Cells.Item[7, 3] := 'Tipo Documento';
                    Hoja.Range['C7','C7'].Font.Bold := True;
                    Hoja.Range['C7','C7'].Font.Color := clBlack;
                    Hoja.Range['C7','C7'].Borders.Color := clBlack;
                    Hoja.Range['C7','C7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['C7','C7'].WrapText := True;

                    Hoja.Cells.Item[7, 4] := 'Número Cuenta';
                    Hoja.Range['D7','D7'].Font.Bold := True;
                    Hoja.Range['D7','D7'].Font.Color := clBlack;
                    Hoja.Range['D7','D7'].Borders.Color := clBlack;
                    Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['D7','D7'].WrapText := True;

                    Hoja.Cells.Item[7, 5] := 'Folio';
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

                    Hoja.Cells.Item[7, 7] := 'Monto Neto';
                    Hoja.Range['G7','G7'].Font.Bold := True;
                    Hoja.Range['G7','G7'].Font.Color := clBlack;
                    Hoja.Range['G7','G7'].Borders.Color := clBlack;
                    Hoja.Range['G7','G7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['G7','G7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['G7','G7'].WrapText := True;

                    Hoja.Cells.Item[7, 8] := 'Monto IVA';
                    Hoja.Range['H7','H7'].Font.Bold := True;
                    Hoja.Range['H7','H7'].Font.Color := clBlack;
                    Hoja.Range['H7','H7'].Borders.Color := clBlack;
                    Hoja.Range['H7','H7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['H7','H7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['H7','H7'].WrapText := True;

                    Hoja.Cells.Item[7, 9] := 'Monto Total';
                    Hoja.Range['I7','I7'].Font.Bold := True;
                    Hoja.Range['I7','I7'].Font.Color := clBlack;
                    Hoja.Range['I7','I7'].Borders.Color := clBlack;
                    Hoja.Range['I7','I7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['I7','I7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['I7','I7'].WrapText := True;

                    Hoja.Cells.Item[7, 10] := 'Caja';
                    Hoja.Range['J7','J7'].Font.Bold := True;
                    Hoja.Range['J7','J7'].Font.Color := clBlack;
                    Hoja.Range['J7','J7'].Borders.Color := clBlack;
                    Hoja.Range['J7','J7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['J7','J7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['J7','J7'].WrapText := True;

                    Hoja.Cells.Item[7, 11] := 'Modo Pago';
                    Hoja.Range['K7','K7'].Font.Bold := True;
                    Hoja.Range['K7','K7'].Font.Color := clBlack;
                    Hoja.Range['K7','K7'].Borders.Color := clBlack;
                    Hoja.Range['K7','K7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['K7','K7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['K7','K7'].WrapText := True;

                    Hoja.Cells.Item[7, 12] := 'Fecha Vencimiento';
                    Hoja.Range['L7','L7'].Font.Bold := True;
                    Hoja.Range['L7','L7'].Font.Color := clBlack;
                    Hoja.Range['L7','L7'].Borders.Color := clBlack;
                    Hoja.Range['L7','L7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['L7','L7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['L7','L7'].WrapText := True;

                    Hoja.Cells.Item[7, 13] := 'Tipo Referencia';
                    Hoja.Range['M7','M7'].Font.Bold := True;
                    Hoja.Range['M7','M7'].Font.Color := clBlack;
                    Hoja.Range['M7','M7'].Borders.Color := clBlack;
                    Hoja.Range['M7','M7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['M7','M7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['M7','M7'].WrapText := True;

                    Hoja.Cells.Item[7, 14] := 'Folio Referencia';
                    Hoja.Range['N7','N7'].Font.Bold := True;
                    Hoja.Range['N7','N7'].Font.Color := clBlack;
                    Hoja.Range['N7','N7'].Borders.Color := clBlack;
                    Hoja.Range['N7','N7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['N7','N7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['N7','N7'].WrapText := True;

                    Hoja.Cells.Item[7, 15] := 'Fecha Referencia';
                    Hoja.Range['O7','O7'].Font.Bold := True;
                    Hoja.Range['O7','O7'].Font.Color := clBlack;
                    Hoja.Range['O7','O7'].Borders.Color := clBlack;
                    Hoja.Range['O7','O7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['O7','O7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['O7','O7'].WrapText := True;

                    Hoja.Cells.Item[7, 16] := 'Razón';
                    Hoja.Range['P7','P7'].Font.Bold := True;
                    Hoja.Range['P7','P7'].Font.Color := clBlack;
                    Hoja.Range['P7','P7'].Borders.Color := clBlack;
                    Hoja.Range['P7','P7'].Interior.Color := clMoneyGreen;
                    Hoja.Range['P7','P7'].HorizontalAlignment := xlCenter;
                    Hoja.Range['P7','P7'].WrapText := True;

                    //Determinamos los anchos de columnas
                    Hoja.Range['A1','A1'].ColumnWidth:= 11; {1}
                    Hoja.Range['B1','B1'].ColumnWidth:= 45; {2}
                    Hoja.Range['C1','C1'].ColumnWidth:= 17; {3}
                    Hoja.Range['D1','D1'].ColumnWidth:= 12;
                    Hoja.Range['E1','E1'].ColumnWidth:= 12;
                    Hoja.Range['F1','F1'].ColumnWidth:= 12;
                    Hoja.Range['G1','G1'].ColumnWidth:= 12;
                    Hoja.Range['H1','H1'].ColumnWidth:= 12;
                    Hoja.Range['I1','I1'].ColumnWidth:= 12;
                    Hoja.Range['J1','J1'].ColumnWidth:= 16;
                    Hoja.Range['K1','K1'].ColumnWidth:= 15;
                    Hoja.Range['L1','L1'].ColumnWidth:= 12;
                    Hoja.Range['M1','M1'].ColumnWidth:= 20;
                    Hoja.Range['N1','N1'].ColumnWidth:= 12;
                    Hoja.Range['O1','O1'].ColumnWidth:= 12;
                    Hoja.Range['P1','P1'].ColumnWidth:= 45;

                    Q1.Close;
                    Q1.SQL.Clear;
                    Q1.SQL.Add(s_excel);
                    Q1.Open;

                    Fila:=8;
                    while Not(Q1.Eof) do begin
                       if (fila mod 2)=0 then
                          color:=clWhite
                       else
                          color:=clSilver;

                       Hoja.Cells.Item[fila, 1] := Q1.FieldByName('rut').AsString;
                       Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 2] := Q1.FieldByName('razon_social').AsString;
                       Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 3] := Q1.FieldByName('tipo_documento').AsString;
                       Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 4] := Q1.FieldByName('id_mesa').AsString;
                       Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 5] := Q1.FieldByName('folio').AsString;
                       Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 6] := Q1.FieldByName('fecha_emision').AsString;
                       Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 7] := Q1.FieldByName('monto_neto').AsString;
                       Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 8] := Q1.FieldByName('monto_iva').AsString;
                       Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 9] := Q1.FieldByName('monto_total').AsString;
                       Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 10] := Q1.FieldByName('caja').AsString;
                       Hoja.Range['J'+inttostr(fila),'J'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 11] := Q1.FieldByName('modo_pago').AsString;
                       Hoja.Range['K'+inttostr(fila),'K'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 12] := Q1.FieldByName('fecha_vencimiento').AsString;
                       Hoja.Range['L'+inttostr(fila),'L'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 13] := Q1.FieldByName('tipo_referencia').AsString;
                       Hoja.Range['M'+inttostr(fila),'M'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 14] := Q1.FieldByName('folio_referencia').AsString;
                       Hoja.Range['N'+inttostr(fila),'N'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 15] := Q1.FieldByName('fecha_referencia').AsString;
                       Hoja.Range['O'+inttostr(fila),'O'+inttostr(fila)].Interior.Color := color;

                       Hoja.Cells.Item[fila, 16] := Q1.FieldByName('razon').AsString;
                       Hoja.Range['P'+inttostr(fila),'P'+inttostr(fila)].Interior.Color := color;

                       Q1.Next;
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
        FormatSettings.ShortDateFormat:='dd-mm-yyyy';
        Fechas:=DateToStr(desde.DateTime)+' al '+DateToStr(hasta.DateTime);

        FrmRptReferenciaDTE.fecha.Caption:='Desde '+fechas;
        FrmRptReferenciaDTE.QuickRep1.Preview;
 end;


end;

procedure TFrmRptFiltroReferenciaDTE.Button2Click(Sender: TObject);
begin
  Close;
end;


procedure TFrmRptFiltroReferenciaDTE.chk_cajaClick(Sender: TObject);
begin
    if chk_caja.Checked then
       cbx_caja.Enabled:=True
    else
       cbx_caja.Enabled:=False;
end;

procedure TFrmRptFiltroReferenciaDTE.chk_clienteClick(Sender: TObject);
begin
  if chk_cliente.Checked then
     cbx_clientes.Enabled:=True
  else
     cbx_clientes.Enabled:=False;
end;

procedure TFrmRptFiltroReferenciaDTE.chk_dteClick(Sender: TObject);
begin
    if chk_dte.Checked then
       cbx_TipoDte.Enabled:=True
    else
       cbx_TipoDte.Enabled:=False;
end;

procedure TFrmRptFiltroReferenciaDTE.chk_modo_pagoClick(Sender: TObject);
begin
    if chk_modo_pago.Checked then
       cbx_modo_pago.Enabled:=True
    else
       cbx_modo_pago.Enabled:=False;
end;

procedure TFrmRptFiltroReferenciaDTE.chk_rangoClick(Sender: TObject);
begin
    if chk_rango.Checked then begin
       Txt_Desde.Enabled:=True;
       Txt_Hasta.Enabled:=True;
       Txt_Desde.SetFocus;
    end
    else begin
           Txt_Desde.Enabled:=False;
           Txt_Hasta.Enabled:=False;
           Txt_Desde.Text:='';
           Txt_Hasta.Text:='';
    end;

end;

procedure TFrmRptFiltroReferenciaDTE.chk_referenciaClick(Sender: TObject);
begin
   if chk_referencia.Checked then
      cbx_referencia.Enabled:=True
   else
      cbx_referencia.Enabled:=False;
end;

procedure TFrmRptFiltroReferenciaDTE.FormCreate(Sender: TObject);
begin
  Desde.DateTime:=Date;
  Hasta.DateTime:=Date;
end;

procedure TFrmRptFiltroReferenciaDTE.FormShow(Sender: TObject);
var
  s:string;
begin
  Txt_Desde.Text:='';
  Txt_Hasta.Text:='';

  s:='select id_tipodocto, CAST(SUBSTRING(DOCUMENTO,8) as char) as nombre '
       +'from tipo_docto where upper(documento) LIKE "BOLETA%"';
  PQuery(qCaja,s,'o','');
  cbx_caja.Items.Add('');
  while not(qCaja.Eof) do begin
      cbx_caja.Items.Add(qCaja.FieldByName('nombre').AsString);

      qCaja.Next;
  end;
  cbx_caja.ItemIndex:=0;

  s:='select id_referencia, descripcion from referencia_sii where activo=1';
  PQuery(qReferencia,s,'o','');
  cbx_referencia.Items.Add('');
  while not(qReferencia.Eof) do begin
      cbx_referencia.Items.Add(qReferencia.FieldByName('descripcion').AsString);

      qReferencia.Next;
  end;
  cbx_referencia.ItemIndex:=0;


end;

procedure TFrmRptFiltroReferenciaDTE.hastaExit(Sender: TObject);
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


procedure TFrmRptFiltroReferenciaDTE.Txt_DesdeKeyPress(Sender: TObject;
  var Key: Char);
begin
    If not (key in ['0'..'9',chr(8)]) then key:=chr(0);
end;

procedure TFrmRptFiltroReferenciaDTE.Txt_HastaKeyPress(Sender: TObject;
  var Key: Char);
begin
    If not (key in ['0'..'9',chr(8)]) then key:=chr(0);
end;

end.


