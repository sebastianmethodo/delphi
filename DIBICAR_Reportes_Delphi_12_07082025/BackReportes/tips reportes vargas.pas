FrmRptCierre.qrcierre.ExportToFilter(TQRCommaSeparatedFilter.Create('CPeriodo'+aux+'.xls'));


{TRASFERENCIAS}
procedure TFrmFiltroTrans.Button1Click(Sender: TObject);

{TRANSACCION OPERADOR}
procedure TFrmFiltroTransOper.Button1Click(Sender: TObject);

//Query Modificada
s:='select t.hora,t.id_mesa,t.fecha,t.observacion, t.id_operador, o.nombre, t.id_tipo_registro, r.nombre as "nombre tipo reg"
 from operador_transaccion t , operador o, tipo_registro r 
where t.id_operador=o.id_operador and  t.id_tipo_registro=r.id_tipo_registro    and t.fecha ="2012-04-16"  order by o.id_operador';


{FACTURAS DETALLE}
procedure TFrmFiltroFacturaD.Button1Click(Sender: TObject);

{STOCK MINIMO}
procedure TFrmFiltroSmin.Button1Click(Sender: TObject);

{FACTURAS RESUMEN}
procedure TFrmFiltroFacturaR.Button1Click(Sender: TObject);



Archivo_BAJA:=ExtractFilePath(ParamStr(0))+'Entrada\BAJA_'+FechaEnCurso+'.txt';
{-----------------------------------------------}


