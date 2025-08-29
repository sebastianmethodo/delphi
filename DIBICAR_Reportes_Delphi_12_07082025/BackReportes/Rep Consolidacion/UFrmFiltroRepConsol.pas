unit UFrmFiltroRepConsol;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, ExtCtrls, Db, QuickRpt,Shared,decgral,gtCstDocEng,
  Data.Win.ADODB;

type
  TFrmFiltroRepConsol = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    desde: TDateTimePicker;
    Hasta: TDateTimePicker;
    BProcesa: TButton;
    Button2: TButton;
    Hola: TButton;
    ProgressBar1: TProgressBar;
    QRCompositeReport1: TQRCompositeReport;
    RBResumen: TRadioButton;
    RBGrafico: TRadioButton;
    chk_xls: TCheckBox;
    chk_pdf: TCheckBox;
    Button1: TButton;
    SS_ConfSistema: TADOTable;
    SS_ConfSistemaDIAFISCAL: TDateField;
    qrc_gestion: TQRCompositeReport;
    procedure BProcesaClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure QRCompositeReport1AddReports(Sender: TObject);
    procedure HastaExit(Sender: TObject);
    procedure qrc_gestionAddReports(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroRepConsol: TFrmFiltroRepConsol;

implementation

uses UFrmRptResumen, UFrmDetalleEgresos,UFrmDetalleDescuentos,
  DmBD, UfrmMenu, UFrmFirma;

{$R *.DFM}

procedure TFrmFiltroRepConsol.BProcesaClick(Sender: TObject);
var
  SQuery:String;
  MontoDAnul:Integer;
  NumProd:Integer;
  Neta,Ivas:Integer;
  TotalV,MontoProAnul,TotDesctos,Exentos,Ingresos,PagosXCaja,TotalCalculo:Integer;
  Consumos,Desctos,EgresosP:Integer;
  NumDoctos,Invitado,Precios,Mesas,Producto,Propinas,IngresoXVenta:Integer;
  s,Centro,Id_Trans:String;
  DesctoCI,VentaP,PorVenta,PorPersona,VentaC,TotalPorcentaje:Real;
  NumOrden,NumFacturas:Integer;
  MontoOrdenes,MontoFacturas,imp1facturas,imp2facturas:real;
  mesas_anul,IdMesaPedidoAnul:string;
  NombreExportacion,RangoFecha:string;
begin
    ProgressBar1.StepIt;
    FormatSettings.ShortDateFormat:='DD/MM/YYYY';
    FrmRptResumen.Fecha.Caption:='Desde:'+ fechaCh(Desde.Date)+'  Hasta:'+fechaCh(Hasta.Date);
    FormatSettings.ShortDateFormat:='MM/DD/YYYY';

    // Calculando Numero y Monto de Doctos Anulados
    SQuery:='Select Count(Id_TipoDocto) As Documentos,Sum(Monto) As MontO From Doctos_Anul'
               +' Where Fecha >='''+FechaBD(Desde.Date)+''' '
               +' And Fecha <='''+fechaBD(Hasta.Date)+'''';
    PQueryADO(ModuloBD.qSS,SQuery,'o','Numeros Documentos Anulados por Fecha');
    NumDoctos:=ModuloBD.qSS.FieldByName('Documentos').AsInteger;
    ProgressBar1.StepIt;
    MontoDAnul:=ModuloBD.qSS.FieldByName('Monto').AsInteger;

    //obtengo los ID_MESA anulados
    s:='select d.id_mesa, m.consumo, m.invitados from doctos_anul d '
          +' LEFT JOIN mesahist m on d.id_mesa = m.id_mesa '
          +' where d.fecha >= '''+FechaBD(Desde.Date)+''' and d.fecha <= '''+fechaBD(Hasta.Date)+'''';
    PQueryADO(ModuloBD.qSS,s,'o','Buscando ID_MESA en Doctos_Anul');
    mesas_anul:='(0,';
    while not ModuloBD.qSS.Eof do begin
         if (ModuloBD.qSS.FieldByName('consumo').AsInteger = 0) and (ModuloBD.qSS.FieldByName('invitados').AsInteger = 0) then
             mesas_anul:=mesas_anul + ModuloBD.qSS.FieldByName('id_mesa').AsString + ',';

         ModuloBD.qSS.Next;
    end;
    mesas_anul:=copy(mesas_anul,1,length(mesas_anul)-1)+') ';

    //Calculando Total de Ventas del Periodo
    SQuery:='Select Sum(Consumo) As TotalVenta,Sum(Descuento) as TotalDesc,'
                +' sum(Propina) as TotalPropinas'
                +' From MesaHist '
                +' Where Fecha >='''+FechaBD(Desde.Date)+''' '
                +' And Fecha <='''+FechaBD(Hasta.Date)+''''
                +' and id_mesa not in '+mesas_anul;
    PQueryADO(ModuloBD.qSS,Squery,'o','Total de Consumos del Periodo');
    ProgressBar1.StepIt;
    Consumos:=0;
    Propinas:=0;
    Desctos:=0;

    Consumos:=ModuloBD.qSS.FieldByName('TotalVenta').AsInteger;
    Propinas:=ModuloBD.qSS.FieldByName('TotalPropinas').AsInteger;
    Desctos:=ABS(ModuloBD.qSS.FieldByName('TotalDesc').AsInteger);

    //Calculo de Número de Mesas
    SQuery:='Select Count(Id_Mesa) As TotalMesas From MesaHist '
              +' Where Fecha >='''+FechaBD(Desde.Date)+''' And Fecha <='''+FechaBD(Hasta.Date)+''''
              +' and upper(tipo_docto)<>''S/D'' '
              +' And Numero<>999 and id_mesa not in '+mesas_anul;
    PQueryADO(ModuloBD.qSS,Squery,'o','Total de Mesas del Periodo');
    ProgressBar1.StepIt;
    Mesas:=0;
    Mesas:=ModuloBD.qSS.FieldByName('TotalMesas').AsInteger;

    TotalV:=0;
    TotalV:=Consumos-Desctos;
    if  TotalV=0 then begin
       ShowMessage('No existen datos con esa fecha');
       Exit;
    end
    else
        if (rbResumen.checked) then begin
             ProgressBar1.StepIt;
            //Calculando Ventas Netas y el IVA
            Neta:=Round(TotalV/((100+gIVA)/100));
            Ivas:=Round(TotalV-Neta);

            //Calculando Numero de Productos Anulados del Periodo, solo se consideraran los productos ELIMINADOS
            {
             se cambio el proceso original
             18/03/2019
             by A.N.
            }
            SQuery:='Select id_mesa From Operador_Transaccion Where Fecha >='''+FechaBD(Desde.Date)+''''
                      +' And Fecha <='''+FechaBD(Hasta.Date)+''' And Id_Tipo_Registro=65 ';
            PQueryADO(ModuloBD.qSS,Squery,'o','Numero de Productos Anulados del Periodo');
            ProgressBar1.StepIt;
            IdMesaPedidoAnul:='(0,';
            while Not(ModuloBD.qSS.Eof) do begin
               IdMesaPedidoAnul:=IdMesaPedidoAnul+ModuloBD.qSS.FieldByName('id_mesa').AsString + ',';
               ModuloBD.qSS.Next;
            end;
            IdMesaPedidoAnul:=copy(IdMesaPedidoAnul,1,length(IdMesaPedidoAnul)-1)+') ';

            NumProd:=0;
            MontoProAnul:=0;
            SQuery:='select sum(cantidad) as total_cantidad, sum(preciounit*cantidad) as total '
                      +'from pedido_anul where id_mesa in '+IdMesaPedidoAnul;
            PQueryADO(ModuloBD.qSS,Squery,'o','Numero de Productos Anulados del Periodo');
            ProgressBar1.StepIt;
            NumProd:=ModuloBD.qSS.FieldByName('total_cantidad').AsInteger;
            MontoProAnul:=ModuloBD.qSS.FieldByName('total').AsInteger;

            //Calculo de Número de Ordenes de Compra
            NumOrden:=0;
            MontoOrdenes:=0;
            SQuery:='Select Count(Id_Orden) As TotalOrden,SUM(Total_Orden) As TotalO From Orden'
                      +' Where (Fecha_Creacion >='''+FechaBD(Desde.Date)+''' '
                      +' And Fecha_Creacion <='''+FechaBD(Hasta.Date)+''')';
            PQueryADO(ModuloBD.qSS,Squery,'o','Numero de Ordenes de Compra');
            NumOrden:=ModuloBD.qSS.FieldByName('TotalOrden').AsInteger;
            MontoOrdenes:=ModuloBD.qSS.FieldByName('TotalO').AsInteger;
            ProgressBar1.StepIt;

            //Calculo de Número de Ordenes de Compra Historicas
            SQuery:='Select Count(Id_Orden) As TotalOrden,SUM(Total_Orden) As TotalO  From OrdenHist'
                      +' Where (Fecha_Creacion >='''+FechaBD(Desde.Date)+''' '
                      +' And Fecha_Creacion <='''+FechaBD(Hasta.Date)+''')';
            PQueryADO(ModuloBD.qSS,Squery,'o','Numero de Ordenes de Compra Historicas');
            NumOrden:=NumOrden+ModuloBD.qSS.FieldByName('TotalOrden').AsInteger;
            ProgressBar1.StepIt;
            MontoOrdenes:=MontoOrdenes+ModuloBD.qSS.FieldByName('TotalO').AsInteger;

            //Calculo de Número de Facturas
            NumFacturas:=0;
            imp1facturas:=0;
            imp2facturas:=0;
            SQuery:='Select Count(Id_Factura) As TotalFacturas,SUM(Total) As TotalFactura ,'
                       +' sum(imp1) as timp1, sum(imp2) as timp2'
                       +' From Factura'
                       +' Where (Fecha >='''+FechaBD(Desde.Date)+''' '
                       +' And Fecha <='''+FechaBD(Hasta.Date)+''')';
            PQueryADO(ModuloBD.qSS,Squery,'o','Numero de Facturas');
            NumFacturas:=ModuloBD.qSS.FieldByName('TotalFacturas').AsInteger;
            MontoFacturas:=ModuloBD.qSS.FieldByName('TotalFactura').AsInteger;
            imp1Facturas:=imp1Facturas+ModuloBD.qSS.FieldByName('timp1').AsInteger;
            imp2Facturas:=imp2Facturas+ModuloBD.qSS.FieldByName('timp2').AsInteger;
            ProgressBar1.StepIt;

            //Calculo de Número de Facturas Historicas
            SQuery:='Select Count(Id_Factura) As TotalFactura,SUM(Total) As TotalFacturas,'
                      +' sum(imp1) as timp1, sum(imp2) as timp2'
                      +' From FacturaHist'
                      +' Where (Fecha >='''+FechaBD(Desde.Date)+''' '
                      +' And Fecha <='''+FechaBD(Hasta.Date)+''')';
            PQueryADO(ModuloBD.qSS,Squery,'o','Numero de Facturas Historicas');
            NumFacturas:=NumFacturas+ModuloBD.qSS.FieldByName('TotalFactura').AsInteger;
            MontoFacturas:=MontoFacturas+ModuloBD.qSS.FieldByName('TotalFacturas').AsInteger;
            imp1Facturas:=imp1Facturas+ModuloBD.qSS.FieldByName('timp1').AsInteger;
            imp2Facturas:=imp2Facturas+ModuloBD.qSS.FieldByName('timp2').AsInteger;
            ProgressBar1.StepIt;

            //Calculo de Egresos

            SQuery:='Select Sum(Monto) As TotalEgresos From FPago_MesaHist F,Tipo_Pago T'
                         +' Where (F.Fecha >='''+FechaBD(Desde.Date)+''' '
                         +' And F.Fecha <='''+FechaBD(Hasta.Date)+''')'
                         +' And (F.Id_Mesa=-1)'
                         +' And ((F.Id_TipoPago=T.Id_TipoPago) And (T.Factor=4)) '
                         +' and F.id_mesa not in '+mesas_anul;
            PQueryADO(ModuloBD.qSS,Squery,'o','Total de Egresos del Periodo');
            ProgressBar1.StepIt;
            EgresosP:=0;
            EgresosP:=ModuloBD.qSS.FieldByName('TotalEgresos').AsInteger;

            PagosXCaja:=0;
            //Calculo de Monto de Facturas Historicas Pagadas con Caja Chica

            SQuery:='Select SUM(Total) As TotalPagos From FacturaHist'
                      +' Where (Fecha >='''+FechaBD(Desde.Date)+''' '
                      +' And Fecha <='''+FechaBD(Hasta.Date)+''')'
                      +' And TipoPago=''C''';
            PQueryADO(ModuloBD.qSS,Squery,'o','Monto de Facturas Historicas pagadas con caja chica');
            PagosXCaja:=ModuloBD.qSS.FieldByName('TotalPagos').AsInteger;
            ProgressBar1.StepIt;

            //Calculo de Monto de Facturas Pagadas con Caja Chica
            SQuery:='Select SUM(Total) As TotalPagos From Factura'
                      +' Where (Fecha >='''+FechaBD(Desde.Date)+''' '
                      +' And Fecha <='''+FechaBD(Hasta.Date)+''')'
                      +' And TipoPago=''C''';
            PQueryADO(ModuloBD.qSS,Squery,'o','Monto de Facturas Historicas pagadas con caja chica');
            PagosXCaja:=PagosXCaja+ModuloBD.qSS.FieldByName('TotalPagos').AsInteger;
            ProgressBar1.StepIt;

            ProgressBar1.StepIt;
            //Calculando Total de Ventas del Periodo de productos exentos
            SQuery:='Select Sum(PrecioUnit*Cantidad) As TotalExentos From VentaHist V,Producto P,Receta_Ingrediente R,Articulo A'
                      +' Where (V.Fecha >='''+FechaBD(Desde.Date)+''' '
                      +' And V.Fecha <='''+FechaBD(Hasta.Date)+''')'
                      +' And (V.Id_Producto=P.Id_Producto And P.Id_Receta=R.Id_Receta)'
                      +' And (R.Id_Articulo=A.Id_Articulo) And (A.Impuesto1='''')';
            //   PQueryADO(ModuloBD.qSS,Squery,'o','Total de Productos Exentos del Periodo');
            ProgressBar1.StepIt;
            Exentos:=0;
             // Exentos:=ModuloBD.qSS.FieldByName('TotalExentos').AsInteger;
            TotalCalculo:=TotalV-Exentos;

            SQuery:='select * from guia g, orden o,detalle_orden d  '
                        +' where g.id_orden=o.id_orden and o.id_orden=d.id_orden'
                        +' and g.id_factura is null';
            //   PQueryADO(ModuloBD.qSS,Squery,'o','Total de Productos Exentos del Periodo');
            ProgressBar1.StepIt;

            //Pegando Datos al Reporte Directamente
            with FrmRptResumen do begin
                  DocAnul.Caption:=IntToStr(NumDoctos);
                  MontoDocAnul.Caption:=Format('%12.0m',[StrToFloat(IntToStr(MontoDAnul))]);
                  Total.Caption:=Format('%12.0m',[StrToFloat(IntToStr(TotalCalculo))]);
                  Ivas:=Round(TotalCalculo/((100+gIVA)/100));
                  VentaNeta.Caption:=Format('%12.0m',[StrToFloat(IntToStr(Round(TotalCalculo/((100+gIVA)/100))))]);
                  Iva.Caption:=Format('%12.0m',[StrToFloat(IntToStr(TotalCalculo-Ivas))]); //IntToStr(Ivas);
                  Descuentos.Caption:=Format('%12.0m',[StrToFloat(IntToStr(ABS(Desctos)))]);//IntToStr(ABS(Desctos));
                  NumProdAnul.Caption:=IntToStr(NumProd);
                  MontoProdAnul.Caption:=Format('%12.0m',[StrToFloat(IntToStr(MontoProAnul))]); //IntToStr(MontoProAnul);
                  NOrden.Caption:=IntToStr(NumOrden);
                  MontoOrden.Caption:=Format('%12.0m',[StrToFloat(n2bd(MontoOrdenes))]);//IntToStr(MontoOrdenes);
                  NFacturas.Caption:=IntToStr(NumFacturas);
                  MFacturas.Caption:=Format('%12.0m',[StrToFloat(n2bd(MontoFacturas))]);//IntToStr(MontoFacturas);
                  IngresoXVenta:=Round(TotalV);
                  IngresoVta.Caption:=ventaneta.caption;
                  Compras.Caption:=Format('%12.0m',[StrToFloat(n2bd(MontoFacturas))]);
                  imp1fact.Caption:=Format('%12.0m',[StrToFloat(n2bd(imp1facturas))]);//IntToStr(MontoFacturas);
                  imp2fact.Caption:=Format('%12.0m',[StrToFloat(n2bd(imp2facturas))]);//IntToStr(MontoFacturas);
                  Totfact.Caption:=Format('%12.0m',[StrToFloat(n2bd(MontoFacturas+imp1facturas+imp2facturas))]);//IntToStr(MontoFacturas);
                  Mesa1.Caption:=IntToStr(Mesas);
                  IngresoXVenta:=round(TotalV-MontoFacturas)-round(Imp1facturas+imp2facturas);
                  //Utilidad.Caption:=Format('%12.0m',[StrToFloat(IntToStr(IngresoXVenta))]);
                  Utilidad.Caption:=format('%12.0m',[TotalCalculo/((100+gIVA)/100)-MontoFacturas]);
            end;

            //Borrando Tabla Temporal RptTempConsol
            Squery:='Delete From RptTempConsol';
            PQueryADO(ModuloBD.qSS,Squery,'e','Borrando Tabla Temporal');
            ProgressBar1.StepIt;

            //Obteniendo Centros de Ingreso
            SQuery:='select Id_CentroIngreso From Centro_Ingreso where id_centroingreso in '
                    +'(select distinct(centroingreso) from ventahist where fecha>='''+FechaBD(Desde.Date)+''' '
                    +' and fecha<='''+FechaBD(Hasta.Date)+''')';
            PQueryADO(ModuloBD.SS_Query1,Squery,'o','Obtencion de Centros Ingreso');
            ProgressBar1.StepIt;

            while (Not ModuloBD.SS_Query1.Eof) do begin
                  ProgressBar1.StepIt;
                  Centro:=ModuloBD.SS_Query1.FieldbyName('Id_CentroIngreso').AsString;
                  //Calculando Total de Venta del Periodo Incluyendo el IVA de ese Centro de Ingreso
                  SQuery:='Select count(Distinct M.Id_Mesa) as Mesas,sum(Consumo) as VentaP, '
                              +' sum(invitados) as Inv,sum(descuento) as Descto From MesaHist M'
                              +' Where (M.Fecha >='''+FechaBD(Desde.Date)+''' '
                              +' And M.Fecha <='''+FechaBD(Hasta.Date)+''')'
                              +' and M.id_centroIngreso='+ModuloBD.SS_Query1.FieldByName('id_CentroIngreso').asString
                              +' and upper(M.tipo_docto)<>''S/D'' '
                              +' and M.id_mesa not in '+mesas_anul;
                  PQueryADO(ModuloBD.qSS,Squery,'o','Total de Consumos para el Cálculo en relación al Centro de Ingreso');
                  VentaP:=ModuloBD.qSS.FieldByName('VentaP').AsFloat;//consumo
                  DesctoCI:=ModuloBD.qSS.FieldByName('Descto').AsFloat;
                  Invitado:=ModuloBD.qSS.FieldbyName('Inv').AsInteger;
                  Mesas:=ModuloBD.qSS.fieldbyname('Mesas').asInteger;
                  if Mesas > 0 then begin
                      // Se valida el valor de Invitado, ya que si el centro de ingreso no
                      // registra venta, el valor es ''0'', y cualquier división por ''0'' no existe
                      // por eso causa el ''floating point''. En consecuencia se deja sólo el valor
                      // de ''VentaP''. By Alex 04-02-2008
                      if Invitado > 0 then
                           PorPersona:=(VentaP + DesctoCI)/Invitado
                      else
                           PorPersona:=VentaP;

                      VentaC:=(VentaP-(DesctoCI*-1))/TotalV;
                      PorVenta:=VentaP/Mesas;
                  end
                  else begin
                        PorPersona:=0;
                        VentaC:=0;
                        PorVenta:=0;
                  end;
                  //Grabando Datos a la Tabla Temporal
                  ProgressBar1.StepIt;
                  squery:='insert into RptTempconsol (id_centroIngreso,consumo,descto,venta,'
                              +'Porcentaje,Invitados,PromPersona,PromVenta) values ('
                              +Centro+','
                              +N2BD(VentaP)+','
                              +n2bd(DesctoCI)+','
                              +n2bd(VentaP+DesctoCI)+','
                              +n2bd(TotalPorcentaje)+','
                              +n2bd(Invitado)+','
                              +n2bd(PorPersona)+','
                              +n2bd(PorVenta)+')';
                  PQueryADO(ModuloBD.qSS,Squery,'e','Total de Consumos para el Cálculo en relación al Centro de Ingreso');
                  ModuloBD.SS_Query1.Next;
            end;

            ProgressBar1.StepIt;
            FrmRptResumen.QRpt.Close;
            FrmRptResumen.QRpt.SQL.Clear;
            FrmRptResumen.QRpt.SQL.Add('Select * From RptTempConsol R, Centro_Ingreso C Where R.Id_CentroIngreso=C.Id_CentroIngreso');
            FrmRptResumen.QRpt.Open;

            FrmRptResumen.Query1.Close;
            FrmRptResumen.Query1.SQL.Clear;
            FrmRptResumen.Query1.SQL.Add('Select SUM(Venta) As TotalVentas From RptTempConsol');
            FrmRptResumen.Query1.Open;

            FrmRptResumen.Query2.Close;
            FrmRptResumen.Query2.SQL.Clear;
            FrmRptResumen.Query2.SQL.Add('Select SUM(Invitados) As TotaInvitados From RptTempConsol');
            FrmRptResumen.Query2.Open;

            Qrcompositereport1.Reports.Add(FrmRptResumen.QuickRep1);
            //Agregando Reporte Detalle de Egresos
            FrmDetalleEgresos.Q1.Close;
            FrmDetalleEgresos.Q1.sql.clear;
            s:='Select Descripcion, SUM(Monto) As Montos '
                  +' From FPago_MesaHist F, Tipo_Pago T Where F.Fecha >='''+fechabd(Desde.Date)+''''
                  +' And F.Fecha <='''+fechabd(Hasta.Date)+''''
                  +' And (F.Id_Mesa=-1) And ((F.Id_TipoPago=T.Id_TipoPago) And (T.Factor=4))'
                  +' Group By Descripcion';
            FrmDetalleEgresos.Q1.sql.add(s);
            FrmDetalleEgresos.Q1.Open;
            Qrcompositereport1.Reports.Add(FrmDetalleEgresos.QuickRep1);
            //Agregando Reporte de Detalle de Descuentos
            FrmDetalleDescuentos.Q1.Close;
            s:='Select Descripcion, SUM(Monto) As Montos From FPago_MesaHist F,MesaHist M, Tipo_Pago T'
                    +' Where M.Fecha >='''+fechabd(Desde.Date)+''''
                    +' And M.Fecha <='''+fechabd(Desde.Date)+''''
                    +' And ( M.Id_Mesa=F.Id_Mesa) '
                    +' And ((F.Id_TipoPago=T.Id_TipoPago) And (T.Factor=5))'
                    +' Group By Descripcion';
            FrmDetalleDescuentos.Q1.sql.clear;
            FrmDetalleDescuentos.Q1.sql.add(s);
            FrmDetalleDescuentos.Q1.Open;
            //Qrcompositereport1.Reports.Add(FrmDetalleDescuentos.QuickRep1);
        end;


    //FrmRptResumen.QuickRep1.Preview;
    qrc_gestion.Preview;

    //AQUI HABRIA KE PREGUNTAR SI SE EXPORTA EL REPORTE.


    if chk_xls.Checked then begin
        FormatSettings.ShortDateFormat:='yyyymmdd';
        RangoFecha:=DateToStr(desde.DateTime)+'-'+DateToStr(hasta.DateTime);

        MainForm.SaveDialog1.FileName:='RptGestion_'+RangoFecha;
        if MainForm.SaveDialog1.Execute then
            NombreExportacion:=MainForm.SaveDialog1.FileName;

        MainForm.gtExcelEngine1.Preferences.ShowSetupDialog:=True;
        MainForm.gtQRExportInterface1.DoBeginDoc:=False;
        MainForm.gtQRExportInterface1.DoEndDoc:=False;

        IgtDocumentEngine(MainForm.gtQRExportInterface1.Engine).FileName:=NombreExportacion;
        IgtDocumentEngine(MainForm.gtQRExportInterface1.Engine).BeginDoc;

        QRCompositeReport1.Prepare;
        MainForm.gtQRExportInterface1.RenderDocument(QRCompositeReport1,False);

        IgtDocumentEngine(MainForm.gtQRExportInterface1.Engine).EndDoc;
    end;

    if chk_pdf.Checked then begin
        FormatSettings.ShortDateFormat:='yyyymmdd';
        RangoFecha:=DateToStr(desde.DateTime)+'-'+DateToStr(hasta.DateTime);

        MainForm.sd_pdf.FileName:='RptGestion_'+RangoFecha;
        if MainForm.sd_pdf.Execute then
            NombreExportacion:=MainForm.sd_pdf.FileName;

        MainForm.gtPDFEngine1.Preferences.ShowSetupDialog:=True;
        MainForm.gtQRExportInterface2.DoBeginDoc:=False;
        MainForm.gtQRExportInterface2.DoEndDoc:=False;

        IgtDocumentEngine(MainForm.gtQRExportInterface2.Engine).FileName:=NombreExportacion;
        IgtDocumentEngine(MainForm.gtQRExportInterface2.Engine).BeginDoc;

        Try
          FrmFiltroRepConsol.Qrcompositereport1.Prepare;
          MainForm.gtQRExportInterface2.RenderDocument(FrmFiltroRepConsol.Qrcompositereport1,False);
        Except
        End;

        IgtDocumentEngine(MainForm.gtQRExportInterface2.Engine).EndDoc;
    end;

    ProgressBar1.Position:=0;
    FormatSettings.ShortDateFormat:='DD/MM/YYYY';
end;

procedure TFrmFiltroRepConsol.Button2Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmFiltroRepConsol.FormCreate(Sender: TObject);
begin
   FormatSettings.ShortDateFormat:='DD/MM/YYYY';
   SS_ConfSistema.Open;
   Desde.Date:=SS_ConfSistemaDiaFiscal.AsDateTime;
   Hasta.Date:=SS_ConfSistemaDiaFiscal.AsDateTime;
end;


procedure TFrmFiltroRepConsol.HastaExit(Sender: TObject);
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

procedure TFrmFiltroRepConsol.QRCompositeReport1AddReports(
  Sender: TObject);
begin
    if (RBResumen.checked) then begin
       Qrcompositereport1.Reports.Add(FrmRptResumen.QuickRep1);
    end;
    if (RBGRafico.checked) then begin
    end;
end;

procedure TFrmFiltroRepConsol.qrc_gestionAddReports(Sender: TObject);
begin
   qrc_gestion.Reports.Add(FrmRptResumen.QuickRep1);
   qrc_gestion.Reports.Add(FrmFirma.qrp_Firma);
end;

end.
