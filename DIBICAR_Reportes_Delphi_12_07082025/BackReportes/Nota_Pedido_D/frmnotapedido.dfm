object FNotaPedido: TFNotaPedido
  Left = 0
  Top = 0
  Caption = 'FNotaPedido'
  ClientHeight = 700
  ClientWidth = 984
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Scaled = False
  TextHeight = 15
  object QuickRep3: TQuickRep
    Left = 2
    Top = 1
    Width = 992
    Height = 1403
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    ShowingPreview = False
    DataSet = ADOQuery1
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -21
    Font.Name = 'Arial'
    Font.Style = []
    Functions.Strings = (
      'PAGENUMBER'
      'COLUMNNUMBER'
      'REPORTTITLE')
    Functions.DATA = (
      '0'
      '0'
      #39#39)
    Options = [FirstPageHeader, LastPageFooter]
    Page.Columns = 1
    Page.Orientation = poPortrait
    Page.PaperSize = A4
    Page.Continuous = False
    Page.Values = (
      100.000000000000000000
      2970.000000000000000000
      100.000000000000000000
      2100.000000000000000000
      100.000000000000000000
      100.000000000000000000
      0.000000000000000000)
    PrinterSettings.Copies = 1
    PrinterSettings.OutputBin = Auto
    PrinterSettings.Duplex = False
    PrinterSettings.FirstPage = 0
    PrinterSettings.LastPage = 0
    PrinterSettings.UseStandardprinter = False
    PrinterSettings.UseCustomBinCode = False
    PrinterSettings.CustomBinCode = 0
    PrinterSettings.ExtendedDuplex = 0
    PrinterSettings.UseCustomPaperCode = False
    PrinterSettings.CustomPaperCode = 0
    PrinterSettings.PrintMetaFile = False
    PrinterSettings.MemoryLimit = 1000000
    PrinterSettings.PrintQuality = 0
    PrinterSettings.Collate = 0
    PrinterSettings.ColorOption = 0
    PrintIfEmpty = True
    SnapToGrid = True
    Units = Pixels
    Zoom = 100
    PrevFormStyle = fsNormal
    PreviewInitialState = wsNormal
    PreviewWidth = 500
    PreviewHeight = 500
    PrevInitialZoom = qrZoomToFit
    PreviewDefaultSaveType = stPDF
    PreviewLeft = 0
    PreviewTop = 0
    object QRBand1: TQRBand
      Left = 47
      Top = 47
      Width = 898
      Height = 120
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = True
      Size.Values = (
        254.000000000000000000
        1900.766666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbTitle
      object QRDBText1: TQRDBText
        Left = 128
        Top = 12
        Width = 89
        Height = 25
        Size.Values = (
          52.916666666666670000
          270.933333333333300000
          25.400000000000000000
          188.383333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = ADOTable1
        DataField = 'NOMBRE'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -20
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 12
      end
      object QRDBText2: TQRDBText
        Left = 130
        Top = 38
        Width = 83
        Height = 38
        Size.Values = (
          80.433333333333330000
          275.166666666666700000
          80.433333333333330000
          175.683333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = ADOTable1
        DataField = 'DIRECCION'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 9
      end
      object QRDBText3: TQRDBText
        Left = 132
        Top = 62
        Width = 81
        Height = 20
        Size.Values = (
          42.333333333333330000
          279.400000000000000000
          131.233333333333300000
          171.450000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = ADOTable1
        DataField = 'TELEFONO'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 9
      end
      object QRLabel8: TQRLabel
        Left = 466
        Top = 12
        Width = 421
        Height = 31
        Size.Values = (
          65.616666666666670000
          986.366666666666700000
          25.400000000000000000
          891.116666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Reporte Nota de pedido Pendientes'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -25
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 15
      end
      object QRDBImage1: TQRDBImage
        Left = 15
        Top = 7
        Width = 97
        Height = 103
        Size.Values = (
          218.016666666666700000
          31.750000000000000000
          14.816666666666670000
          205.316666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        DataField = 'LOGO'
        DataSet = ADOTable1
        Stretch = True
      end
      object fecha: TQRLabel
        Left = 582
        Top = 62
        Width = 293
        Height = 23
        Size.Values = (
          48.683333333333330000
          1231.900000000000000000
          131.233333333333300000
          620.183333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'fecha'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
    end
    object QRBand2: TQRBand
      Left = 47
      Top = 167
      Width = 898
      Height = 42
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        88.900000000000000000
        1900.766666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbColumnHeader
    end
    object QRGroup1: TQRGroup
      Left = 47
      Top = 209
      Width = 898
      Height = 50
      Margins.Left = 4
      Margins.Top = 4
      Margins.Right = 4
      Margins.Bottom = 4
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        105.833333333333300000
        1900.766666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'ADOQuery1.id_pedido'
      Master = QuickRep3
      ReprintOnNewPage = False
    end
  end
  object ADOQuery1: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    CommandTimeout = 120
    Parameters = <>
    SQL.Strings = (
      
        'SELECT bo.NOMBRE AS Bodega_Origen, np.hora_ingreso, np.hora_auto' +
        'rizacion, np.fecha_ingreso, np.fecha_aceptacion, '
      
        'o_ing_np.nombre AS operador_ingresa, o_aut_np.nombre AS operador' +
        '_autoriza, a.ID_ARTICULO, a.NOMBRE AS NombreArticulo, '
      'npd.id_pedido, '
      'bd.NOMBRE AS Bodega_Destino, '
      ' a.precio AS costo, SUM(npd.cantidad) AS Cantidad_Solicitada, '
      
        'ROUND((a.precio * SUM(npd.cantidad)), 2) AS Total, u.ABREV AS Un' +
        'idad, COALESCE(s.cantidad,0) AS Stock_Origen, '
      
        'ROUND(CASE WHEN SUM(npd.cantidad) - COALESCE(s.cantidad,0) > 0 T' +
        'HEN SUM(npd.cantidad) - COALESCE(s.cantidad,0) ELSE 0 END, 2) '
      'AS Deficit '
      'FROM nota_pedido np'
      
        'INNER JOIN nota_pedido_detalle npd ON np.id_pedido = npd.id_pedi' +
        'do '
      'INNER JOIN articulo a ON npd.id_articulo = a.ID_ARTICULO '
      'INNER JOIN bodega bo ON np.bodega_origen = bo.ID_BODEGA '
      'INNER JOIN bodega bd ON np.bodega_destino = bd.ID_BODEGA '
      
        'INNER JOIN operador o_ing_np ON np.op_ingresa = o_ing_np.id_oper' +
        'ador '
      
        'LEFT JOIN operador o_aut_np ON np.op_autoriza = o_aut_np.id_oper' +
        'ador '
      'LEFT JOIN conversion_unid cu ON a.ID_ARTICULO = cu.ID_ARTICULO '
      'LEFT JOIN unidad u ON cu.ID_UNID_INVENTARIO = u.ID_UNIDAD '
      
        'LEFT JOIN stock_bodega s ON npd.id_articulo = s.ID_ARTICULO AND ' +
        'np.bodega_origen = s.ID_BODEGA'
      'WHERE np.ELIMINADO = 0 '
      '  AND np.estado = 0  '
      
        'GROUP BY bo.NOMBRE, bd.NOMBRE, np.hora_ingreso, np.hora_autoriza' +
        'cion, np.fecha_ingreso, np.fecha_aceptacion, o_ing_np.nombre, '
      
        'o_aut_np.nombre, a.ID_ARTICULO, a.NOMBRE, npd.id_pedido, a.preci' +
        'o, u.ABREV, s.cantidad  '
      'ORDER BY id_pedido;')
    Left = 128
    Top = 8
  end
  object ADOTable1: TADOTable
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    TableName = 'conf_sistema'
    Left = 64
    Top = 8
    object ADOTable1ID_CONF: TAutoIncField
      FieldName = 'ID_CONF'
      ReadOnly = True
    end
    object ADOTable1RUT: TWideStringField
      FieldName = 'RUT'
      Size = 12
    end
    object ADOTable1NOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Size = 50
    end
    object ADOTable1DIRECCION: TWideStringField
      FieldName = 'DIRECCION'
      Size = 200
    end
    object ADOTable1TELEFONO: TWideStringField
      FieldName = 'TELEFONO'
    end
    object ADOTable1FAX: TWideStringField
      FieldName = 'FAX'
    end
    object ADOTable1email: TWideStringField
      FieldName = 'email'
      Size = 250
    end
    object ADOTable1LOGO: TBlobField
      FieldName = 'LOGO'
    end
    object ADOTable1RUTCONTACTO: TWideStringField
      FieldName = 'RUTCONTACTO'
      Size = 12
    end
    object ADOTable1CONTACTO: TWideStringField
      FieldName = 'CONTACTO'
      Size = 50
    end
    object ADOTable1TEL_CONTACTO: TWideStringField
      FieldName = 'TEL_CONTACTO'
      Size = 15
    end
    object ADOTable1OBSERVACION: TWideStringField
      FieldName = 'OBSERVACION'
      Size = 200
    end
    object ADOTable1DIAFISCAL: TDateField
      FieldName = 'DIAFISCAL'
    end
  end
end
