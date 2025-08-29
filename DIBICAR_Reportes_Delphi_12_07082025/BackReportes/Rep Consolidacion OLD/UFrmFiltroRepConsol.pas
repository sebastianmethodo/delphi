unit UFrmFiltroRepConsol;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, ExtCtrls, Db, DBTables, QuickRpt,Shared,decgral,gtCstDocEng;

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
    Table1: TTable;
    Table1DiaFiscal: TDateField;
    QVacia: TQuery;
    QInserta: TQuery;
    Query1: TQuery;
    ProgressBar1: TProgressBar;
    QRCompositeReport1: TQRCompositeReport;
    RBResumen: TRadioButton;
    RBGrafico: TRadioButton;
    Query2: TQuery;
    chk_xls: TCheckBox;
    procedure BProcesaClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure QRCompositeReport1AddReports(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroRepConsol: TFrmFiltroRepConsol;

implementation

uses UFrmRptResumen, UFrmRptGraficoFam, UFrmRptGraficoVta, UFrmDetalleEgresos,UFrmDetalleDescuentos,
  DmBD, UfrmMenu;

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
  mesas_anul:string;
  NombreExportacion:string;
begin
    Application.CreateForm(TFrmRptResumen, FrmRptResumen);
    Application.CreateForm(TFrmDetalleEgresos, FrmDetalleEgresos);
    Application.CreateForm(TFrmDetalleDescuentos, FrmDetalleDescuentos);
    ProgressBar1.StepIt;
    FormatSettings.ShortDateFormat:='DD/MM/YYYY';
    FrmRptResumen.Fecha.Caption:='Desde:'+ fechaCh(Desde.Date)+'  Hasta:'+fechaCh(Hasta.Date);
    FormatSettings.ShortDateFormat:='MM/DD/YYYY';

    // Calculando Numero y Monto de Doctos Anulados
    QVacia.Close;
    QVacia.Sql.Clear;
    SQuery:='Select Count(Id_TipoDocto) As Documentos,Sum(Monto) As MontO From Doctos_Anul'
               +' Where Fecha >='+ Chr(39) + FechaBD(Desde.Date) + Chr(39)
               +' And Fecha <='+ Chr(39) + fechaBD(Hasta.Date) + Chr(39);
    PQuery(QVacia,SQuery,'o','Numeros Documentos Anulados por Fecha');
    NumDoctos:=QVacia.FieldByName('Documentos').AsInteger;
    ProgressBar1.StepIt;
    MontoDAnul:=QVacia.FieldByName('Monto').AsInteger;

    //obtengo los ID_MESA anulados
    QVacia.Close;
    QVacia.Sql.Clear;
    s:='select d.id_mesa, m.consumo, m.invitados from doctos_anul d '
          +' LEFT JOIN mesahist m on d.id_mesa = m.id_mesa '
          +' where d.fecha >= "'+FechaBD(Desde.Date)+'" and d.fecha <= "'+fechaBD(Hasta.Date)+'"';
    PQuery(QVacia,s,'o','Buscando ID_MESA en Doctos_Anul');
    mesas_anul:='(0,';
    while not QVacia.Eof do begin
         if (QVacia.FieldByName('consumo').AsInteger = 0) and (Qvacia.FieldByName('invitados').AsInteger = 0) then
             mesas_anul:=mesas_anul + QVacia.FieldByName('id_mesa').AsString + ',';

         QVacia.Next;
    end;
    mesas_anul:=copy(mesas_anul,1,length(mesas_anul)-1)+') ';

    //Calculando Total de Ventas del Periodo
    QVacia.Sql.Clear;
    SQuery:='Select Sum(Consumo) As TotalVenta,Sum(Descuento) as TotalDesc,'
                +' sum(Propina) as TotalPropinas'
                +' From MesaHist '
                +' Where Fecha >="'+FechaBD(Desde.Date)+'" '
                +' And Fecha <="'+FechaBD(Hasta.Date)+'"'
                +' and id_mesa not in '+mesas_anul;
    PQuery(QVacia,Squery,'o','Total de Consumos del Periodo');
    ProgressBar1.StepIt;
    Consumos:=0;
    Consumos:=QVacia.FieldByName('TotalVenta').AsInteger;
    Propinas:=QVacia.FieldByName('TotalPropinas').AsInteger;
    Desctos:=ABS(QVacia.FieldByName('TotalDesc').AsInteger);

    //Calculo de Número de Mesas
    QVacia.Sql.Clear;
    SQuery:='Select Count(Id_Mesa) As TotalMesas From MesaHist '
              +' Where Fecha >="'+FechaBD(Desde.Date)+'" And Fecha <="'+FechaBD(Hasta.Date)+'"'
              +' And Numero<>999 and id_mesa not in '+mesas_anul;
    PQuery(QVacia,Squery,'o','Total de Mesas del Periodo');
    ProgressBar1.StepIt;
    Mesas:=0;
    Mesas:=QVacia.FieldByName('TotalMesas').AsInteger;
    QVacia.close;

    TotalV:=0;
    TotalV:=Consumos-Desctos;


    if  TotalV=0 then
         ShowMessage('No existen datos con esa fecha')
    else
        if (rbResumen.checked) then begin
             ProgressBar1.StepIt;
            //Calculando Ventas Netas y el IVA
            Neta:=Round(TotalV/((100+gIVA)/100));
            Ivas:=Round(TotalV-Neta);

            //Calculando Numero de Productos Anulados del Periodo, solo se consideraran los productos ELIMINADOS
            QVacia.Close;
            QVacia.Sql.Clear;
            SQuery:='Select Count(Id_Tipo_Registro) As TotalP From Operador_Transaccion '
                      +' Where (Fecha >="'+FechaBD(Desde.Date)+'"'
                      +' And Fecha <="'+FechaBD(Hasta.Date)+'")'
                      +' And Id_Tipo_Registro=11 '
                      +' and observacion like "ELIMINA%"';
            PQuery(QVacia,Squery,'o','Numero de Productos Anulados del Periodo');
            ProgressBar1.StepIt;
            NumProd:=QVacia.FieldByName('TotalP').AsInteger;
            QVacia.Close;
            //Calculo de Monto de Productos Anulados
            QVacia.Sql.Clear;
            SQuery:='Select Id_Producto,id_transaccion From Operador_Transaccion'
                        +' Where (Fecha >="'+FechaBD(Desde.Date)+'"'
                        +' And Fecha <="'+FechaBD(Hasta.Date)+'")'
                        +' And Id_Tipo_Registro=11 '
                        +' And Id_Producto<> ""'
                        +' and observacion like "ELIMINA%"';
            PQuery(QVacia,Squery,'o','Numero de Productos Anulados del Periodo');
            ProgressBar1.StepIt;
            MontoProAnul:=0;
            QVacia.First;
            while Not QVacia.Eof do begin
                  ProgressBar1.StepIt;
                  //Calculando el Precio del Producto Anulado según Horario
                  Producto:=QVacia.FieldByName('Id_Producto').AsInteger;
                  Id_Trans:=QVacia.FieldByName('Id_Transaccion').AsString;
                  SQuery:=lowercase('Select Cp.Precio'
                                       +' From Producto P, Clase_Producto Cl, Clase_Prod_Cfg Cp, Periodo_Atencion Pe, Operador_Transaccion O'
                                       +' Where P.Id_Producto='+Chr(39)+ IntToStr(Producto) + Chr(39) +' And P.ClaseProducto=Cl.Id_ClaseProducto'
                                       +' And Cl.Id_ClaseProducto=Cp.Id_ClaseProducto And Cp.Id_PeriodoAtencion=Pe.Id_PeriodoAtencion'
                                       +' And O.Id_Transaccion='+Chr(39)+ Id_Trans +Chr(39)+ ' And O.Hora>=Pe.HoraInicio And O.Hora<=Pe.HoraFin');
                  PQuery(Query1,SQuery,'o','Obteniendo Precio1 o Precio2 del Producto Eliminado');
                  Precios:=Query1.FieldByName('Precio').AsInteger;
                  if Precios=1 then begin
                      SQuery:='Select Precio1 From Producto Where Id_Producto='+ Chr(39)+ IntToStr(Producto) + Chr(39);
                      PQuery(Query1,SQuery,'o','Obtencion del Precio del Producto');
                      MontoProAnul:=MontoProAnul+Query1.FieldByName('Precio1').AsInteger;
                  end
                  else begin //Precios=2
                        SQuery:='Select Precio2 From Producto Where Id_Producto='+ Chr(39) + IntToStr(Producto) + Chr(39);
                        PQuery(Query1,SQuery,'o','Obtencion del Precio del Producto');
                        MontoProAnul:=MontoProAnul+Query1.FieldByName('Precio2').AsInteger;
                  end;
                  Query1.close;
                  QVacia.Next;
            end;
            QVacia.close;

            //Calculo de Número de Ordenes de Compra
            NumOrden:=0;
            QVacia.Sql.Clear;
            SQuery:='Select Count(Id_Orden) As TotalOrden,SUM(Total_Orden) As TotalO From Orden'
                      +' Where (Fecha_Creacion >='+ Chr(39) + FechaBD(Desde.Date) + Chr(39)
                      +' And Fecha_Creacion <='+ Chr(39) + FechaBD(Hasta.Date) + Chr(39)+')';
            PQuery(QVacia,Squery,'o','Numero de Ordenes de Compra');
            NumOrden:=QVacia.FieldByName('TotalOrden').AsInteger;
            MontoOrdenes:=QVacia.FieldByName('TotalO').AsInteger;
            ProgressBar1.StepIt;
            QVacia.close;

            //Calculo de Número de Ordenes de Compra Historicas
            QVacia.Sql.Clear;
            SQuery:='Select Count(Id_Orden) As TotalOrden,SUM(Total_Orden) As TotalO  From OrdenHist'
                      +' Where (Fecha_Creacion >='+ Chr(39) + FechaBD(Desde.Date) + Chr(39)
                      +' And Fecha_Creacion <='+ Chr(39) + FechaBD(Hasta.Date) + Chr(39)+')';
            PQuery(QVacia,Squery,'o','Numero de Ordenes de Compra Historicas');
            NumOrden:=NumOrden+QVacia.FieldByName('TotalOrden').AsInteger;
            ProgressBar1.StepIt;
            MontoOrdenes:=MontoOrdenes+QVacia.FieldByName('TotalO').AsInteger;
            QVacia.close;

            //Calculo de Número de Facturas
            NumFacturas:=0;
            imp1facturas:=0;
            imp2facturas:=0;
            QVacia.Sql.Clear;
            SQuery:='Select Count(Id_Factura) As TotalFacturas,SUM(Total) As TotalFactura ,'
                       +' sum(imp1) as timp1, sum(imp2) as timp2'
                       +' From Factura'
                       +' Where (Fecha >='+ Chr(39) + FechaBD(Desde.Date) + Chr(39)
                       +' And Fecha <='+ Chr(39) + FechaBD(Hasta.Date) + Chr(39)+')';
            PQuery(QVacia,Squery,'o','Numero de Facturas');
            NumFacturas:=QVacia.FieldByName('TotalFacturas').AsInteger;
            MontoFacturas:=QVacia.FieldByName('TotalFactura').AsInteger;
            imp1Facturas:=imp1Facturas+QVacia.FieldByName('timp1').AsInteger;
            imp2Facturas:=imp2Facturas+QVacia.FieldByName('timp2').AsInteger;
            ProgressBar1.StepIt;
            QVacia.close;

            //Calculo de Número de Facturas Historicas
            QVacia.Sql.Clear;
            SQuery:='Select Count(Id_Factura) As TotalFactura,SUM(Total) As TotalFacturas,'
                      +' sum(imp1) as timp1, sum(imp2) as timp2'
                      +' From FacturaHist'
                      +' Where (Fecha >='+ Chr(39) + FechaBD(Desde.Date) + Chr(39)
                      +' And Fecha <='+ Chr(39) + FechaBD(Hasta.Date) + Chr(39)+')';
            PQuery(QVacia,Squery,'o','Numero de Facturas Historicas');
            NumFacturas:=NumFacturas+QVacia.FieldByName('TotalFactura').AsInteger;
            MontoFacturas:=MontoFacturas+QVacia.FieldByName('TotalFacturas').AsInteger;
            imp1Facturas:=imp1Facturas+QVacia.FieldByName('timp1').AsInteger;
            imp2Facturas:=imp2Facturas+QVacia.FieldByName('timp2').AsInteger;
            ProgressBar1.StepIt;
            QVacia.close;

            //Calculo de Egresos
            QVacia.Sql.Clear;
            SQuery:='Select Sum(Monto) As TotalEgresos From FPago_MesaHist F,Tipo_Pago T'
                         +' Where (F.Fecha >='+ Chr(39) + FechaBD(Desde.Date) + Chr(39)
                         +' And F.Fecha <='+ Chr(39) + FechaBD(Hasta.Date) + Chr(39)+')'
                         +' And (F.Id_Mesa=-1)'
                         +' And ((F.Id_TipoPago=T.Id_TipoPago) And (T.Factor=4)) '
                         +' and F.id_mesa not in '+mesas_anul;
            PQuery(QVacia,Squery,'o','Total de Egresos del Periodo');
            ProgressBar1.StepIt;
            EgresosP:=0;
            EgresosP:=QVacia.FieldByName('TotalEgresos').AsInteger;
            QVacia.close;

            PagosXCaja:=0;
            //Calculo de Monto de Facturas Historicas Pagadas con Caja Chica
            QVacia.Sql.Clear;
            SQuery:='Select SUM(Total) As TotalPagos From FacturaHist'
                      +' Where (Fecha >='+ Chr(39) + FechaBD(Desde.Date) + Chr(39)
                      +' And Fecha <='+ Chr(39) + FechaBD(Hasta.Date) + Chr(39)+')'
                      +' And TipoPago='+Chr(39)+'C'+Chr(39);
            PQuery(QVacia,Squery,'o','Monto de Facturas Historicas pagadas con caja chica');
            PagosXCaja:=QVacia.FieldByName('TotalPagos').AsInteger;
            ProgressBar1.StepIt;
            QVacia.close;

            //Calculo de Monto de Facturas Pagadas con Caja Chica
            QVacia.Sql.Clear;
            SQuery:='Select SUM(Total) As TotalPagos From Factura'
                      +' Where (Fecha >='+ Chr(39) + FechaBD(Desde.Date) + Chr(39)
                      +' And Fecha <='+ Chr(39) + FechaBD(Hasta.Date) + Chr(39)+')'
                      +' And TipoPago='+Chr(39)+'C'+Chr(39);
            PQuery(QVacia,Squery,'o','Monto de Facturas Historicas pagadas con caja chica');
            PagosXCaja:=PagosXCaja+QVacia.FieldByName('TotalPagos').AsInteger;
            ProgressBar1.StepIt;
            QVacia.close;

            ProgressBar1.StepIt;
            //Calculando Total de Ventas del Periodo de productos exentos
            QVacia.Sql.Clear;
            SQuery:='Select Sum(PrecioUnit*Cantidad) As TotalExentos From VentaHist V,Producto P,Receta_Ingrediente R,Articulo A'
                      +' Where (V.Fecha >='+ Chr(39) + FechaBD(Desde.Date) + Chr(39)
                      +' And V.Fecha <='+ Chr(39) + FechaBD(Hasta.Date) + Chr(39)+')'
                      +' And (V.Id_Producto=P.Id_Producto And P.Id_Receta=R.Id_Receta)'
                      +' And (R.Id_Articulo=A.Id_Articulo) And (A.Impuesto1='+Chr(39)+Chr(39)+')';
            //   PQuery(QVacia,Squery,'o','Total de Productos Exentos del Periodo');
            ProgressBar1.StepIt;
            Exentos:=0;
                  { TODO : Mejorar exentos }
            // Exentos:=QVacia.FieldByName('TotalExentos').AsInteger;
            TotalCalculo:=TotalV-Exentos;

            QVacia.Close;
            SQuery:='select * from guia g, orden o,detalle_orden d  '
                        +' where g.id_orden=o.id_orden and o.id_orden=d.id_orden'
                        +' and g.id_factura is null';
            //   PQuery(QVacia,Squery,'o','Total de Productos Exentos del Periodo');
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
            QVacia.Sql.Clear;
            Squery:='Delete From RptTempConsol';
            PQuery(Qvacia,Squery,'e','Borrando Tabla Temporal');
            ProgressBar1.StepIt;
            QVacia.close;

            //Obteniendo Centros de Ingreso
            SQuery:='Select Id_CentroIngreso From Centro_Ingreso';
            PQuery(Query1,Squery,'o','Obtencion de Centros Ingreso');
            ProgressBar1.StepIt;

            Query1.First;
            while (Not Query1.Eof) do begin
                  ProgressBar1.StepIt;
                  Centro:=Query1.FieldbyName('Id_CentroIngreso').AsString;
                  //Calculando Total de Venta del Periodo Incluyendo el IVA de ese Centro de Ingreso
                  QVacia.Sql.Clear;
                  SQuery:='Select count(Distinct M.Id_Mesa) as Mesas,sum(Consumo) as VentaP, '
                              +' sum(invitados) as Inv,sum(descuento) as Descto From MesaHist M'
                              +' Where (M.Fecha >='+ Chr(39) + FechaBD(Desde.Date) + Chr(39)
                              +' And M.Fecha <='+ Chr(39) + FechaBD(Hasta.Date) + Chr(39)+')'
                              +' and M.id_centroIngreso='+Query1.FieldByName('id_CentroIngreso').asString
                              +' and M.id_mesa not in '+mesas_anul;
                  PQuery(QVacia,Squery,'o','Total de Consumos para el Cálculo en relación al Centro de Ingreso');
                  VentaP:=QVacia.FieldByName('VentaP').AsFloat;//consumo
                  DesctoCI:=QVacia.FieldByName('Descto').AsFloat;
                  Invitado:=QVacia.FieldbyName('Inv').AsInteger;
                  Mesas:=Qvacia.fieldbyname('Mesas').asInteger;
                  if Mesas > 0 then begin
                      // Se valida el valor de Invitado, ya que si el centro de ingreso no
                      // registra venta, el valor es "0", y cualquier división por "0" no existe
                      // por eso causa el "floating point". En consecuencia se deja sólo el valor
                      // de "VentaP". By Alex 04-02-2008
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
                  PQuery(QVacia,Squery,'e','Total de Consumos para el Cálculo en relación al Centro de Ingreso');
                  Query1.Next;
            end;
            ProgressBar1.StepIt;
            FrmRptResumen.QRpt.Open;
            FrmRptResumen.Query1.Open;
            FrmRptResumen.Query2.Open;
            Qrcompositereport1.Reports.Add(FrmRptResumen.QuickRep1);
            //Agregando Reporte Detalle de Egresos
            FrmDetalleEgresos.Query1.Close;
            FrmDetalleEgresos.Query1.sql.clear;
            s:='Select Descripcion, SUM(Monto) As Montos '
                  +' From FPago_MesaHist F, Tipo_Pago T Where F.Fecha >="'
                  + fechabd(Desde.Date)+'"'
                  +' And F.Fecha <="'+fechabd(Hasta.Date)+'"'
                  +' And (F.Id_Mesa=-1) And ((F.Id_TipoPago=T.Id_TipoPago) And (T.Factor=4))'
                  +' Group By Descripcion';
            FrmDetalleEgresos.Query1.sql.add(s);
            FrmDetalleEgresos.Query1.Open;
            Qrcompositereport1.Reports.Add(FrmDetalleEgresos.QuickRep1);
            //Agregando Reporte de Detalle de Descuentos
            FrmDetalleDescuentos.Query1.Close;
            s:='Select Descripcion, SUM(Monto) As Montos From FPago_MesaHist F,MesaHist M, Tipo_Pago T'
                    +' Where M.Fecha >="'+fechabd(Desde.Date)+'"'
                    +' And M.Fecha <="'+fechabd(Desde.Date)+'"'
                    +' And ( M.Id_Mesa=F.Id_Mesa) '
                    +' And ((F.Id_TipoPago=T.Id_TipoPago) And (T.Factor=5))'
                    +' Group By Descripcion';
            FrmDetalleDescuentos.Query1.sql.clear;
            FrmDetalleDescuentos.Query1.sql.add(s);
            FrmDetalleDescuentos.Query1.Open;
            //Qrcompositereport1.Reports.Add(FrmDetalleDescuentos.QuickRep1);
        end;

    if (RbGrafico.checked) then begin
          //-------------------Formando Graficos
          Query1.sql.Clear;
          Query1.sql.Add('Delete From RptVtaMensual');
          Query1.ExecSQL;
          ProgressBar1.StepIt;
          Application.CreateForm(TFrmRptGraficoFam,FrmRptGraficoFam);
          Application.CreateForm(TFrmRptGraficoVta,FrmRptGraficoVta);
          FrmRptGraficoFam.Query2.CLOSE;
          FrmRptGraficoFam.Query2.sql.Clear;
          FrmRptGraficoFam.Query2.sql.Add('Select F.Descripcion, SUM(PrecioUnit*cantidad) as TotalMes'+
                                 ' From Familia F, Producto P, VentaHist V'+
                                 ' Where (F.Id_Familia=P.Id_Familia'+
                                 ' And P.Id_Producto=V.Id_Producto)'+
                                 ' And (V.Fecha>='+Chr(39)+FechaBD(Desde.Date)+Chr(39)+
                                 ' And V.Fecha<='+Chr(39)+FechaBD(Hasta.Date)+Chr(39)+')'+
                                 ' And F.Clase=1'+
                                 ' Group by F.Descripcion');
          ProgressBar1.StepIt;
          FrmRptGraficoFam.Query2.Open;

          ProgressBar1.StepIt;

          FrmrptGraficoVta.Query1.close;
          FrmrptGraficoVta.Query1.sql.Clear;
          FrmrptGraficoVta.Query1.Sql.Add('Select Fecha,SUM(PrecioUnit*Cantidad) As TotalVenta '
                      +'From VentaHist '
                      +'Where Fecha>='+Chr(39)+FechaBD(Desde.Date)+Chr(39)
                      +' And Fecha<='+Chr(39)+FechaBD(Hasta.Date)+Chr(39)+' Group By Fecha');
          ProgressBar1.StepIt;
          FrmrptGraficoVta.Query1.Open;
    end;


    Qrcompositereport1.Preview;

    //AQUI HABRIA KE PREGUNTAR SI SE EXPORTA EL REPORTE.
    if chk_xls.Checked then begin
        MainForm.SaveDialog1.Filter:='xls';
        MainForm.SaveDialog1.FileName:='RptGestion_';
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

    FrmRptResumen.free;
    FrmDetalleEgresos.free;
    FrmDetalledescuentos.free;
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
   Table1.Open;
   Desde.Date:=Table1DiaFiscal.AsDateTime;
   Hasta.Date:=Table1DiaFiscal.AsDateTime;
end;


procedure TFrmFiltroRepConsol.QRCompositeReport1AddReports(
  Sender: TObject);
begin
    if (RBResumen.checked) then begin
       Qrcompositereport1.Reports.Add(FrmRptResumen.QuickRep1);
    end;
    if (RBGRafico.checked) then begin
         Qrcompositereport1.Reports.Add(FrmRptGraficoFam.QR);
         Qrcompositereport1.Reports.Add(FrmRptGraficoVta.QR);
    end;
end;

end.
