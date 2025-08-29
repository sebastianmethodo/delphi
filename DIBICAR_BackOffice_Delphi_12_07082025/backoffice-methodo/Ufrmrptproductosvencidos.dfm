object rptproductosvencidos: Trptproductosvencidos
  Left = 0
  Top = 0
  Caption = 'rptproductosvencidos'
  ClientHeight = 735
  ClientWidth = 832
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Scaled = False
  TextHeight = 13
  object QuickRep1: TQuickRep
    Left = 30
    Top = 32
    Width = 794
    Height = 1123
    ShowingPreview = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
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
    Units = MM
    Zoom = 100
    PrevFormStyle = fsNormal
    PreviewInitialState = wsMaximized
    PreviewWidth = 500
    PreviewHeight = 500
    PrevInitialZoom = qrZoomToFit
    PreviewDefaultSaveType = stQRP
    PreviewLeft = 0
    PreviewTop = 0
    object QRBand1: TQRBand
      Left = 38
      Top = 38
      Width = 718
      Height = 91
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        240.770833333333300000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbTitle
      object QRLabel1: TQRLabel
        Left = 320
        Top = 16
        Width = 391
        Height = 31
        Size.Values = (
          82.020833333333330000
          846.666666666666700000
          42.333333333333330000
          1034.520833333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Articulos Elaborados Por Vencer'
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
        FontSize = 19
      end
      object QRDBText1: TQRDBText
        Left = 24
        Top = 16
        Width = 58
        Height = 17
        Size.Values = (
          44.979166666666670000
          63.500000000000000000
          42.333333333333330000
          153.458333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = tSSTable1
        DataField = 'NOMBRE'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRDBText2: TQRDBText
        Left = 24
        Top = 39
        Width = 71
        Height = 17
        Size.Values = (
          44.979166666666670000
          63.500000000000000000
          103.187500000000000000
          187.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = tSSTable1
        DataField = 'DIRECCION'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRDBText3: TQRDBText
        Left = 24
        Top = 62
        Width = 70
        Height = 17
        Size.Values = (
          44.979166666666670000
          63.500000000000000000
          164.041666666666700000
          185.208333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = tSSTable1
        DataField = 'TELEFONO'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
    end
    object QRBand2: TQRBand
      Left = 38
      Top = 129
      Width = 718
      Height = 33
      AlignToBottom = False
      TransparentBand = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ForceNewColumn = False
      ForceNewPage = False
      ParentFont = False
      Size.Values = (
        87.312500000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbColumnHeader
      object QRLabel2: TQRLabel
        Left = 2
        Top = 6
        Width = 33
        Height = 17
        Size.Values = (
          44.979166666666670000
          5.291666666666667000
          15.875000000000000000
          87.312500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Folio'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel3: TQRLabel
        Left = 58
        Top = 6
        Width = 52
        Height = 17
        Size.Values = (
          44.979166666666670000
          153.458333333333300000
          15.875000000000000000
          137.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Cod, Art'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel4: TQRLabel
        Left = 134
        Top = 6
        Width = 51
        Height = 30
        Size.Values = (
          79.375000000000000000
          354.541666666666700000
          15.875000000000000000
          134.937500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Nombre'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel5: TQRLabel
        Left = 371
        Top = 6
        Width = 43
        Height = 17
        Size.Values = (
          44.979166666666670000
          981.604166666666700000
          15.875000000000000000
          113.770833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Estado'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel6: TQRLabel
        Left = 479
        Top = 6
        Width = 58
        Height = 17
        Size.Values = (
          44.979166666666670000
          1267.354166666667000000
          15.875000000000000000
          153.458333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Cantidad'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel7: TQRLabel
        Left = 650
        Top = 6
        Width = 49
        Height = 17
        Size.Values = (
          44.979166666666670000
          1719.791666666667000000
          15.875000000000000000
          129.645833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'F. Venc'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
    end
    object QRBand3: TQRBand
      Left = 38
      Top = 162
      Width = 718
      Height = 24
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        63.500000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbDetail
      object QRDBText4: TQRDBText
        Left = 58
        Top = 1
        Width = 52
        Height = 17
        Size.Values = (
          44.979166666666670000
          153.458333333333300000
          2.645833333333333000
          137.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataField = 'ID_ARTICULO'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRDBText5: TQRDBText
        Left = 134
        Top = 6
        Width = 231
        Height = 17
        Size.Values = (
          44.979166666666670000
          354.541666666666700000
          15.875000000000000000
          611.187500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataField = 'NOMBRE'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRDBText6: TQRDBText
        Left = 371
        Top = 6
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          981.604166666666800000
          15.875000000000000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataField = 'ESTADO'
        Mask = '#,0.00'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRDBText7: TQRDBText
        Left = 490
        Top = 6
        Width = 47
        Height = 17
        Size.Values = (
          44.979166666666670000
          1296.458333333333000000
          15.875000000000000000
          124.354166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataField = 'cantidad'
        Mask = '#,0.'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRDBText8: TQRDBText
        Left = 632
        Top = 6
        Width = 77
        Height = 17
        Size.Values = (
          44.979166666666670000
          1672.166666666667000000
          15.875000000000000000
          203.729166666666700000)
        XLColumn = 0
        XLNumFormat = nfDateTime
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataField = 'vencimiento'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRDBText10: TQRDBText
        Left = 2
        Top = 4
        Width = 42
        Height = 17
        Size.Values = (
          44.979166666666670000
          5.291666666666667000
          10.583333333333330000
          111.125000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = tSSTable1
        DataField = 'folio'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRDBText9: TQRDBText
        Left = 543
        Top = 6
        Width = 74
        Height = 17
        Size.Values = (
          44.979166666666670000
          1436.687500000000000000
          15.875000000000000000
          195.791666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataField = 'unidad'
        Mask = '#,0.'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
    end
    object QRBand4: TQRBand
      Left = 38
      Top = 216
      Width = 718
      Height = 126
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        333.375000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
    end
    object QRBand5: TQRBand
      Left = 38
      Top = 186
      Width = 718
      Height = 30
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        79.375000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageFooter
      object QRSysData3: TQRSysData
        Left = 116
        Top = 5
        Width = 68
        Height = 19
        Size.Values = (
          50.270833333333330000
          306.916666666666700000
          13.229166666666670000
          179.916666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        Data = qrsDateTime
        Text = ''
        Transparent = False
        ExportAs = exptText
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object Pnumber: TQRSysData
        Left = 682
        Top = 5
        Width = 46
        Height = 18
        Size.Values = (
          47.625000000000000000
          1804.458333333333000000
          13.229166666666670000
          121.708333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        Color = clWhite
        Data = qrsPageNumber
        Text = ''
        Transparent = False
        ExportAs = exptText
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel8: TQRLabel
        Left = 670
        Top = 5
        Width = 32
        Height = 17
        Size.Values = (
          44.979166666666670000
          1772.708333333333000000
          13.229166666666670000
          84.666666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Pag.:'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel9: TQRLabel
        Left = 6
        Top = 5
        Width = 101
        Height = 17
        Size.Values = (
          44.979166666666670000
          15.875000000000000000
          13.229166666666670000
          267.229166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Fecha Impresi'#243'n:'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRSysData1: TQRSysData
        Left = 310
        Top = 5
        Width = 72
        Height = 17
        Size.Values = (
          44.979166666666670000
          820.208333333333300000
          13.229166666666670000
          190.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        Data = qrsReportTitle
        Text = ''
        Transparent = False
        ExportAs = exptText
        VerticalAlignment = tlTop
        FontSize = 10
      end
    end
  end
  object tSSTable1: TADOTable
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    TableName = 'conf_sistema'
    Left = 88
    Top = 16
    object tSSTable1ID_CONF: TAutoIncField
      FieldName = 'ID_CONF'
      ReadOnly = True
    end
    object tSSTable1RUT: TWideStringField
      FieldName = 'RUT'
      Size = 12
    end
    object tSSTable1NOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Size = 200
    end
    object tSSTable1DIRECCION: TWideStringField
      FieldName = 'DIRECCION'
      Size = 200
    end
    object tSSTable1sincronizador: TIntegerField
      FieldName = 'sincronizador'
    end
    object tSSTable1TELEFONO: TWideStringField
      FieldName = 'TELEFONO'
    end
    object tSSTable1FAX: TWideStringField
      FieldName = 'FAX'
    end
    object tSSTable1email: TWideStringField
      FieldName = 'email'
      Size = 250
    end
    object tSSTable1LOGO: TBlobField
      FieldName = 'LOGO'
    end
    object tSSTable1RUTCONTACTO: TWideStringField
      FieldName = 'RUTCONTACTO'
      Size = 12
    end
    object tSSTable1CONTACTO: TWideStringField
      FieldName = 'CONTACTO'
      Size = 100
    end
    object tSSTable1TEL_CONTACTO: TWideStringField
      FieldName = 'TEL_CONTACTO'
      Size = 15
    end
    object tSSTable1OBSERVACION: TWideStringField
      FieldName = 'OBSERVACION'
      Size = 200
    end
    object tSSTable1DIAFISCAL: TDateField
      FieldName = 'DIAFISCAL'
    end
    object tSSTable1COMISION: TFloatField
      FieldName = 'COMISION'
    end
    object tSSTable1ERROR: TWideStringField
      FieldName = 'ERROR'
      FixedChar = True
      Size = 1
    end
    object tSSTable1IMP: TFloatField
      FieldName = 'IMP'
    end
    object tSSTable1PIE1: TWideStringField
      FieldName = 'PIE1'
      Size = 50
    end
    object tSSTable1PIE2: TWideStringField
      FieldName = 'PIE2'
      Size = 50
    end
    object tSSTable1PIE3: TWideStringField
      FieldName = 'PIE3'
      Size = 50
    end
    object tSSTable1PIE4: TWideStringField
      FieldName = 'PIE4'
      Size = 50
    end
    object tSSTable1PIE5: TWideStringField
      FieldName = 'PIE5'
      Size = 50
    end
    object tSSTable1PIE6: TWideStringField
      FieldName = 'PIE6'
      Size = 50
    end
    object tSSTable1PIE7: TWideStringField
      FieldName = 'PIE7'
      Size = 50
    end
    object tSSTable1PIE8: TWideStringField
      FieldName = 'PIE8'
      Size = 50
    end
    object tSSTable1PIE9: TWideStringField
      FieldName = 'PIE9'
      Size = 200
    end
    object tSSTable1PIE10: TWideStringField
      FieldName = 'PIE10'
      Size = 200
    end
    object tSSTable1CUENTACIERRE: TIntegerField
      FieldName = 'CUENTACIERRE'
    end
    object tSSTable1BD: TIntegerField
      FieldName = 'BD'
    end
    object tSSTable1version: TIntegerField
      FieldName = 'version'
    end
    object tSSTable1codigo: TWideStringField
      FieldName = 'codigo'
      Size = 5
    end
    object tSSTable1w: TIntegerField
      FieldName = 'w'
    end
    object tSSTable1costeo: TIntegerField
      FieldName = 'costeo'
    end
    object tSSTable1arqueo: TIntegerField
      FieldName = 'arqueo'
    end
    object tSSTable1IVA: TFloatField
      FieldName = 'IVA'
    end
    object tSSTable1nservidor: TWideStringField
      FieldName = 'nservidor'
      Size = 30
    end
    object tSSTable1id_local: TIntegerField
      FieldName = 'id_local'
    end
    object tSSTable1glosa_convenio: TWideStringField
      FieldName = 'glosa_convenio'
      Size = 30
    end
    object tSSTable1pie_adicional: TWideMemoField
      FieldName = 'pie_adicional'
      BlobType = ftWideMemo
    end
    object tSSTable1FOLIO: TIntegerField
      FieldName = 'FOLIO'
    end
    object tSSTable1CIERRE_INICIADO: TIntegerField
      FieldName = 'CIERRE_INICIADO'
    end
    object tSSTable1cierre_turno: TIntegerField
      FieldName = 'cierre_turno'
    end
    object tSSTable1cierre_diario: TIntegerField
      FieldName = 'cierre_diario'
    end
    object tSSTable1PRECIERRE: TIntegerField
      FieldName = 'PRECIERRE'
    end
    object tSSTable1NOMBRE_CLIENTE: TWideStringField
      FieldName = 'NOMBRE_CLIENTE'
      Size = 50
    end
    object tSSTable1RUT_CLIENTE: TIntegerField
      FieldName = 'RUT_CLIENTE'
    end
    object tSSTable1DV_CLIENTE: TWideStringField
      FieldName = 'DV_CLIENTE'
      FixedChar = True
      Size = 1
    end
    object tSSTable1VALOR_TIPO_CAMBIO: TFloatField
      FieldName = 'VALOR_TIPO_CAMBIO'
    end
    object tSSTable1FOLIO_MONITOR: TIntegerField
      FieldName = 'FOLIO_MONITOR'
    end
    object tSSTable1COMUNA: TWideStringField
      FieldName = 'COMUNA'
      Size = 30
    end
    object tSSTable1CIUDAD: TWideStringField
      FieldName = 'CIUDAD'
      Size = 30
    end
    object tSSTable1ACTIVIDAD_ECONOMICA: TWideStringField
      FieldName = 'ACTIVIDAD_ECONOMICA'
      Size = 30
    end
    object tSSTable1ID_LOCAL_SII: TIntegerField
      FieldName = 'ID_LOCAL_SII'
    end
    object tSSTable1RUT_DOCTO_ELECTRONICO: TIntegerField
      FieldName = 'RUT_DOCTO_ELECTRONICO'
    end
    object tSSTable1DV_DOCTO_ELECTRONICO: TWideStringField
      FieldName = 'DV_DOCTO_ELECTRONICO'
      FixedChar = True
      Size = 1
    end
    object tSSTable1NOMBRE_DOCTO_ELECTRONICO: TWideStringField
      FieldName = 'NOMBRE_DOCTO_ELECTRONICO'
      Size = 200
    end
    object tSSTable1GIRO_DOCTO_ELECTRONICO: TWideStringField
      FieldName = 'GIRO_DOCTO_ELECTRONICO'
      Size = 200
    end
    object tSSTable1CARPETA_DOCTO_ELECTRONICO: TWideStringField
      FieldName = 'CARPETA_DOCTO_ELECTRONICO'
      Size = 250
    end
    object tSSTable1OFICINA_SII_DOCTO_ELECTRONICO: TWideStringField
      FieldName = 'OFICINA_SII_DOCTO_ELECTRONICO'
      Size = 60
    end
    object tSSTable1RESOLUCION_SII: TWideStringField
      FieldName = 'RESOLUCION_SII'
      Size = 60
    end
    object tSSTable1URL_CONSULTA_BOLETA: TWideStringField
      FieldName = 'URL_CONSULTA_BOLETA'
      Size = 200
    end
    object tSSTable1URL_SERVICIO_SCOTIAPESOS: TWideStringField
      FieldName = 'URL_SERVICIO_SCOTIAPESOS'
      Size = 200
    end
    object tSSTable1CASA_MATRIZ_DTE: TWideStringField
      FieldName = 'CASA_MATRIZ_DTE'
      Size = 200
    end
    object tSSTable1CALLE_CASA_MATRIZ_DTE: TWideStringField
      FieldName = 'CALLE_CASA_MATRIZ_DTE'
      Size = 200
    end
    object tSSTable1COMUNA_CASA_MATRIZ_DTE: TWideStringField
      FieldName = 'COMUNA_CASA_MATRIZ_DTE'
      Size = 200
    end
    object tSSTable1CIUDAD_CASA_MATRIZ_DTE: TWideStringField
      FieldName = 'CIUDAD_CASA_MATRIZ_DTE'
      Size = 200
    end
    object tSSTable1URL_FACTURACION_ACEPTA: TWideStringField
      FieldName = 'URL_FACTURACION_ACEPTA'
      Size = 200
    end
    object tSSTable1URL_ECOMMERCE: TWideStringField
      FieldName = 'URL_ECOMMERCE'
      Size = 200
    end
    object tSSTable1URL_SERVIDOR_IMPRESION: TWideStringField
      FieldName = 'URL_SERVIDOR_IMPRESION'
      Size = 100
    end
    object tSSTable1PUERTO_SERVIDOR_IMPRESION: TWideStringField
      FieldName = 'PUERTO_SERVIDOR_IMPRESION'
      Size = 10
    end
    object tSSTable1URL_SERVIDOR_SUBE_CLOUD: TWideStringField
      FieldName = 'URL_SERVIDOR_SUBE_CLOUD'
      Size = 200
    end
    object tSSTable1tiempo_alert_1: TIntegerField
      FieldName = 'tiempo_alert_1'
    end
    object tSSTable1tiempo_alert_2: TIntegerField
      FieldName = 'tiempo_alert_2'
    end
    object tSSTable1tiempo_alert_3: TIntegerField
      FieldName = 'tiempo_alert_3'
    end
    object tSSTable1SUBE_COSTOS_STOCK: TIntegerField
      FieldName = 'SUBE_COSTOS_STOCK'
    end
    object tSSTable1COMUNA_LOCAL: TWideStringField
      FieldName = 'COMUNA_LOCAL'
      Size = 200
    end
    object tSSTable1CIUDAD_LOCAL: TWideStringField
      FieldName = 'CIUDAD_LOCAL'
      Size = 200
    end
    object tSSTable1CODIGO_VERSION: TWideStringField
      FieldName = 'CODIGO_VERSION'
      Size = 10
    end
    object tSSTable1ruta_transformacion: TWideStringField
      FieldName = 'ruta_transformacion'
      Size = 250
    end
    object tSSTable1VERSION_MINIMA_TABLET: TWideStringField
      FieldName = 'VERSION_MINIMA_TABLET'
      Size = 50
    end
    object tSSTable1VERSION_ACTUAL_TABLET: TWideStringField
      FieldName = 'VERSION_ACTUAL_TABLET'
      Size = 50
    end
    object tSSTable1ESTADO_CLIENTE_PAGO: TIntegerField
      FieldName = 'ESTADO_CLIENTE_PAGO'
    end
    object tSSTable1FBH_ID: TIntegerField
      FieldName = 'FBH_ID'
    end
    object tSSTable1id_cloud: TWideStringField
      FieldName = 'id_cloud'
      Size = 700
    end
    object tSSTable1v_servicios_bajada: TWideStringField
      FieldName = 'v_servicios_bajada'
    end
    object tSSTable1v_servicios_subida: TWideStringField
      FieldName = 'v_servicios_subida'
    end
    object tSSTable1url_onepay: TWideStringField
      FieldName = 'url_onepay'
      Size = 250
    end
    object tSSTable1URL_SERVIDOR_BAJA_CLOUD: TWideStringField
      FieldName = 'URL_SERVIDOR_BAJA_CLOUD'
      Size = 200
    end
    object tSSTable1estado_sincronizacion: TIntegerField
      FieldName = 'estado_sincronizacion'
    end
    object tSSTable1ultima_sincronizacion: TDateTimeField
      FieldName = 'ultima_sincronizacion'
    end
    object tSSTable1CONEX_CLOUD: TIntegerField
      FieldName = 'CONEX_CLOUD'
    end
    object tSSTable1URL_SERVIDOR_WS: TWideStringField
      FieldName = 'URL_SERVIDOR_WS'
      Size = 200
    end
    object tSSTable1CIERREDIAFISCAL: TDateField
      FieldName = 'CIERREDIAFISCAL'
    end
    object tSSTable1KEY_AUTORIZACION_TBK: TWideStringField
      FieldName = 'KEY_AUTORIZACION_TBK'
      Size = 500
    end
    object tSSTable1URL_POS_TBK: TWideStringField
      FieldName = 'URL_POS_TBK'
      Size = 200
    end
    object tSSTable1CAMPO_DOCUMENTO_MAQUIPAN: TWideStringField
      FieldName = 'CAMPO_DOCUMENTO_MAQUIPAN'
      Size = 30
    end
    object tSSTable1CAMPO_DOCUMENTO_TRANSBANK: TWideStringField
      FieldName = 'CAMPO_DOCUMENTO_TRANSBANK'
      Size = 30
    end
    object tSSTable1SUBIDA_CLOUD: TIntegerField
      FieldName = 'SUBIDA_CLOUD'
    end
    object tSSTable1ZONA_HORARIA: TWideStringField
      FieldName = 'ZONA_HORARIA'
      Size = 40
    end
    object tSSTable1URL_TIMEZONE_API: TWideStringField
      FieldName = 'URL_TIMEZONE_API'
      Size = 200
    end
    object tSSTable1DIFERENCIA_MIN_WAR: TIntegerField
      FieldName = 'DIFERENCIA_MIN_WAR'
    end
    object tSSTable1DIFERENCIA_MIN_APK: TIntegerField
      FieldName = 'DIFERENCIA_MIN_APK'
    end
    object tSSTable1URL_CENTRAL: TWideStringField
      FieldName = 'URL_CENTRAL'
      Size = 60
    end
    object tSSTable1URL_SERVICIO_IMPRESION: TWideStringField
      FieldName = 'URL_SERVICIO_IMPRESION'
      Size = 200
    end
    object tSSTable1CHK_TABLAS_INVENTARIO: TIntegerField
      FieldName = 'CHK_TABLAS_INVENTARIO'
    end
    object tSSTable1URL_API_FUNCIONARIOS_PDV: TStringField
      FieldName = 'URL_API_FUNCIONARIOS_PDV'
      Size = 200
    end
    object tSSTable1ID_COMISION: TStringField
      FieldName = 'ID_COMISION'
      Size = 100
    end
    object tSSTable1API_KEY_FUNCIONARIOS: TStringField
      FieldName = 'API_KEY_FUNCIONARIOS'
      Size = 200
    end
    object tSSTable1URL_API_HOTELES_PDV: TStringField
      FieldName = 'URL_API_HOTELES_PDV'
      Size = 200
    end
    object tSSTable1API_KEY_HOTELES: TStringField
      FieldName = 'API_KEY_HOTELES'
      Size = 200
    end
    object tSSTable1TOKEN_HOTELES: TStringField
      FieldName = 'TOKEN_HOTELES'
      Size = 200
    end
    object tSSTable1URL_UPLOAD_FILE: TStringField
      FieldName = 'URL_UPLOAD_FILE'
      Size = 200
    end
    object tSSTable1URL_API_GASTRONOMICO: TStringField
      FieldName = 'URL_API_GASTRONOMICO'
      Size = 200
    end
    object tSSTable1URL_MANUALES: TStringField
      FieldName = 'URL_MANUALES'
      Size = 100
    end
    object tSSTable1UBICACION_APP_RESERVA: TStringField
      FieldName = 'UBICACION_APP_RESERVA'
      Size = 100
    end
    object tSSTable1CARPETA_ARCHIVO_RESPALDO_LISTADO_CIERREPERIODO: TStringField
      FieldName = 'CARPETA_ARCHIVO_RESPALDO_LISTADO_CIERREPERIODO'
      Size = 100
    end
    object tSSTable1UBICACION_ARCHIVO_BAT: TStringField
      FieldName = 'UBICACION_ARCHIVO_BAT'
      Size = 100
    end
  end
end
