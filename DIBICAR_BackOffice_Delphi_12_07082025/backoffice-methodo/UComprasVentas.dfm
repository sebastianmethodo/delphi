object frmReporteComprasVentas: TfrmReporteComprasVentas
  Left = 351
  Top = 218
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  BorderWidth = 1
  Caption = 'Libro de Compras'
  ClientHeight = 163
  ClientWidth = 273
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  Scaled = False
  OnCreate = FormCreate
  TextHeight = 13
  object grpPrincipal: TGroupBox
    Left = 8
    Top = 8
    Width = 233
    Height = 97
    Caption = 'Seleccione mes e ingrese a'#241'o'
    TabOrder = 0
    object lblMes: TLabel
      Left = 16
      Top = 32
      Width = 20
      Height = 13
      Caption = 'Mes'
    end
    object lblAno: TLabel
      Left = 16
      Top = 62
      Width = 19
      Height = 13
      Caption = 'A'#241'o'
    end
    object cboMes: TComboBox
      Left = 48
      Top = 32
      Width = 97
      Height = 21
      Style = csDropDownList
      TabOrder = 0
      Items.Strings = (
        'Enero'
        'Febrero'
        'Marzo'
        'Abril'
        'Mayo'
        'Junio'
        'Julio'
        'Agosto'
        'Septiembre'
        'Octubre'
        'Noviembre'
        'Diciembre')
    end
    object txtAno: TEdit
      Left = 48
      Top = 59
      Width = 57
      Height = 21
      MaxLength = 4
      TabOrder = 1
      OnKeyPress = txtAnoKeyPress
    end
  end
  object btnCompras: TcxButton
    Left = 8
    Top = 119
    Width = 75
    Height = 25
    Caption = 'Exportar'
    TabOrder = 1
    OnClick = btnComprasClick
  end
  object btnCancelar: TcxButton
    Left = 166
    Top = 119
    Width = 75
    Height = 25
    Caption = 'Cancelar'
    OptionsImage.NumGlyphs = 2
    TabOrder = 2
    OnClick = btnCancelarClick
  end
  object ADOQuery1: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      '   SELECT '
      '            factura.FECHA, '
      '            factura.NFACTURA, '
      '            upper(proveedor.NOMBRE) as nombre, '
      '            proveedor.RUT, '
      '            proveedor.DV, '
      '            ROUND(factura.TOTAL,0) as A, '
      '            ROUND(factura.IMP1,0) as B, '
      '            ROUND(factura.IMP2,0) as C, '
      
        '            ROUND(factura.TOTAL,0)+ROUND(IMP1,0)+ROUND(IMP2,0) a' +
        's D '
      '          FROM '
      '            factura inner join proveedor on '
      '            factura.ID_PROVEEDOR=proveedor.ID_PROVEEDOR '
      '          WHERE '
      '            MONTH(factura.FECHA)='#39'06'#39' AND '
      '            YEAR(factura.FECHA)='#39'2020'#39' '
      '          UNION ALL '
      '          SELECT '
      '            facturahist.FECHA, '
      '            facturahist.NFACTURA, '
      '            upper(proveedor.NOMBRE) as nombre, '
      '            proveedor.RUT, '
      '            proveedor.DV, '
      '            ROUND(facturahist.TOTAL,0) as A, '
      '            ROUND(facturahist.IMP1,0) as B, '
      '            ROUND(facturahist.IMP2,0) as C, '
      
        '            ROUND(facturahist.TOTAL,0)+ROUND(IMP1,0)+ROUND(IMP2,' +
        '0) as D '
      '          FROM '
      '            facturahist inner join proveedor on '
      '            facturahist.ID_PROVEEDOR=proveedor.ID_PROVEEDOR '
      '          WHERE '
      '            MONTH(facturahist.FECHA)='#39'06'#39' AND '
      '            YEAR(facturahist.FECHA)='#39'2020'#39' '
      '          UNION ALL '
      '          SELECT'
      '          nota_credito.NC_FECHA,'
      '          nota_credito.NC_NDOCTO,'
      '          proveedor.NOMBRE,'
      '          proveedor.rut,'
      '          proveedor.dv,'
      
        '          ROUND(sum(detmovart.PrecioUnit* detmovart.Cant),0) AS ' +
        'A,'
      
        '          ROUND(sum((detmovart.PrecioUnit* detmovart.Cant)*(arti' +
        'culo.IMPUESTO1/100)),0) AS B,'
      
        '          ROUND(sum((detmovart.PrecioUnit* detmovart.Cant)*(arti' +
        'culo.IMPUESTO2/100)),0) AS C,'
      
        '          ROUND(sum(detmovart.PrecioUnit* detmovart.Cant),0)  + ' +
        'ROUND(sum((detmovart.PrecioUnit* detmovart.Cant)*(articulo.IMPUE' +
        'STO1/100)),0) + ROUND(sum((detmovart.PrecioUnit* detmovart.Cant)' +
        '*(articulo.IMPUESTO2/100)),0) AS D'
      '          FROM'
      '          detmovart'
      
        '          Inner Join nota_credito ON nota_credito.ID_MOV = detmo' +
        'vart.ID_mov AND nota_credito.NC_CLASE = detmovart.id_tipo'
      
        '          Inner Join articulo ON detmovart.ID_articulo = articul' +
        'o.ID_ARTICULO'
      
        '          Inner Join proveedor ON proveedor.id_proveedor = nota_' +
        'credito.ID_PROVEEDOR'
      '          WHERE'
      
        '          (nota_credito.NC_CLASE =  5 or nota_credito.NC_CLASE =' +
        '  6) and'
      '           MONTH(nota_credito.NC_FECHA)='#39'06'#39' AND'
      '            YEAR(nota_credito.NC_FECHA)='#39'2020'#39
      '          group by'
      '          proveedor.NOMBRE,'
      '          proveedor.rut,'
      '          proveedor.dv,'
      '          nota_credito.NC_FECHA,'
      '          nota_credito.NC_NDOCTO'
      '          UNION ALL '
      '          SELECT'
      '          nota_credito_hist.NC_FECHA,'
      '          nota_credito_hist.NC_NDOCTO,'
      '          proveedor.NOMBRE,'
      '          proveedor.rut,'
      '          proveedor.dv,'
      
        '          ROUND(sum(detmovart.PrecioUnit* detmovart.Cant),0) AS ' +
        'A,'
      
        '          ROUND(sum((detmovart.PrecioUnit* detmovart.Cant)*(arti' +
        'culo.IMPUESTO1/100)),0) AS B,'
      
        '          ROUND(sum((detmovart.PrecioUnit* detmovart.Cant)*(arti' +
        'culo.IMPUESTO2/100)),0) AS C,'
      
        '          ROUND(sum(detmovart.PrecioUnit* detmovart.Cant),0)  + ' +
        'ROUND(sum((detmovart.PrecioUnit* detmovart.Cant)*(articulo.IMPUE' +
        'STO1/100)),0) + ROUND(sum((detmovart.PrecioUnit* detmovart.Cant)' +
        '*(articulo.IMPUESTO2/100)),0) AS D'
      '          FROM'
      '          detmovart'
      
        '          Inner Join nota_credito_hist ON nota_credito_hist.ID_M' +
        'OV = detmovart.ID_mov AND nota_credito_hist.NC_CLASE = detmovart' +
        '.id_tipo'
      
        '          Inner Join articulo ON detmovart.ID_articulo = articul' +
        'o.ID_ARTICULO'
      
        '          Inner Join proveedor ON proveedor.id_proveedor = nota_' +
        'credito_hist.ID_PROVEEDOR'
      '          WHERE'
      
        '          (nota_credito_hist.NC_CLASE =  5 or nota_credito_hist.' +
        'NC_CLASE =  6) and'
      '          (detmovart.id_tipo =  5 or detmovart.id_tipo =  6) and'
      '           MONTH(nota_credito_hist.NC_FECHA)='#39'06'#39' AND'
      '            YEAR(nota_credito_hist.NC_FECHA)='#39'2020'#39
      '          group by'
      '          proveedor.NOMBRE,'
      '          proveedor.rut,'
      '          proveedor.dv,'
      '          nota_credito_hist.NC_FECHA,'
      '          nota_credito_hist.NC_NDOCTO;')
    Left = 264
    Top = 8
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '.csv'
    Filter = '*.csv|*.csv'
    Left = 264
    Top = 136
  end
  object qSS_DiaFiscal: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 264
    Top = 69
  end
end
