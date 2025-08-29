object FrmSolicituPedido: TFrmSolicituPedido
  Left = 343
  Top = 257
  Caption = 'Solicitud Pedido'
  ClientHeight = 665
  ClientWidth = 921
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnActivate = FormActivate
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox2: TGroupBox
    Left = 0
    Top = 0
    Width = 545
    Height = 158
    Caption = 'Nota Pedido'
    TabOrder = 0
    object Comentario: TLabel
      Left = 8
      Top = 74
      Width = 62
      Height = 13
      Caption = 'Comentario :'
    end
    object Label2: TLabel
      Left = 8
      Top = 49
      Width = 75
      Height = 13
      Caption = 'Bodega Destino'
    end
    object Label1: TLabel
      Left = 8
      Top = 20
      Width = 71
      Height = 13
      Caption = 'Bodega Origen'
    end
    object Label4: TLabel
      Left = 256
      Top = 20
      Width = 36
      Height = 13
      Caption = 'Fecha :'
      Visible = False
    end
    object Estado: TLabel
      Left = 186
      Top = 138
      Width = 33
      Height = 13
      Caption = 'Estado'
      Color = clInactiveCaption
      ParentColor = False
    end
    object Label3: TLabel
      Left = 12
      Top = 138
      Width = 73
      Height = 13
      Caption = 'N'#176' Nota Pedido'
      Visible = False
    end
    object Label9: TLabel
      Left = 8
      Top = 98
      Width = 67
      Height = 13
      Caption = 'Observaci'#243'n :'
    end
    object Edit1: TEdit
      Left = 89
      Top = 71
      Width = 429
      Height = 21
      MaxLength = 50
      TabOrder = 4
    end
    object bodegad: TDBLookupComboBox
      Left = 89
      Top = 44
      Width = 141
      Height = 21
      KeyField = 'id_bodega'
      ListField = 'nombre'
      ListSource = destino
      TabOrder = 1
    end
    object bodegao: TDBLookupComboBox
      Left = 88
      Top = 17
      Width = 141
      Height = 21
      KeyField = 'id_bodega'
      ListField = 'nombre'
      ListSource = origen
      TabOrder = 0
    end
    object DateTimePicker1: TDateTimePicker
      Left = 298
      Top = 16
      Width = 94
      Height = 21
      Date = 43209.646642592590000000
      Time = 43209.646642592590000000
      TabOrder = 2
      Visible = False
    end
    object BtnSalir: TBitBtn
      Left = 416
      Top = 15
      Width = 33
      Height = 33
      Hint = 'Haga click para Salir'
      Cancel = True
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00330000000000
        03333377777777777F333301BBBBBBBB033333773F3333337F3333011BBBBBBB
        0333337F73F333337F33330111BBBBBB0333337F373F33337F333301110BBBBB
        0333337F337F33337F333301110BBBBB0333337F337F33337F333301110BBBBB
        0333337F337F33337F333301110BBBBB0333337F337F33337F333301110BBBBB
        0333337F337F33337F333301110BBBBB0333337F337FF3337F33330111B0BBBB
        0333337F337733337F333301110BBBBB0333337F337F33337F333301110BBBBB
        0333337F3F7F33337F333301E10BBBBB0333337F7F7F33337F333301EE0BBBBB
        0333337F777FFFFF7F3333000000000003333377777777777333}
      ModalResult = 2
      NumGlyphs = 2
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = BtnSalirClick
    end
    object Chk_Autoriza: TCheckBox
      Left = 256
      Top = 43
      Width = 136
      Height = 17
      Caption = 'Cerrar y Autorizar'
      TabOrder = 5
      Visible = False
      OnClick = Chk_AutorizaClick
    end
    object npedido: TEdit
      Left = 91
      Top = 135
      Width = 88
      Height = 21
      Color = clBtnFace
      Enabled = False
      TabOrder = 6
      Text = 'npedido'
      Visible = False
    end
    object Expor_Excel: TCheckBox
      Left = 306
      Top = 138
      Width = 97
      Height = 17
      Caption = 'Exportar a Excel'
      TabOrder = 7
    end
    object Edit2: TEdit
      Left = 89
      Top = 95
      Width = 429
      Height = 21
      MaxLength = 50
      TabOrder = 8
    end
  end
  object GroupBox3: TGroupBox
    Left = 0
    Top = 164
    Width = 545
    Height = 460
    Caption = 'Detalle Pedido'
    TabOrder = 1
    object detallenota: TStringGrid
      Left = 12
      Top = 28
      Width = 436
      Height = 405
      DefaultColWidth = 105
      DefaultRowHeight = 15
      FixedCols = 0
      RowCount = 500
      ScrollBars = ssVertical
      TabOrder = 0
      OnClick = detallenotaClick
      OnKeyDown = detallenotaKeyDown
      OnKeyUp = detallenotaKeyUp
      OnSelectCell = detallenotaSelectCell
      ColWidths = (
        105
        105
        105
        105
        105)
    end
    object sprocesar: TButton
      Left = 454
      Top = 165
      Width = 77
      Height = 33
      Caption = '&Procesar'
      TabOrder = 1
      OnClick = sprocesarClick
    end
    object Mostrar: TButton
      Left = 454
      Top = 68
      Width = 75
      Height = 33
      Caption = '&Imprimir'
      TabOrder = 2
      OnClick = MostrarClick
    end
    object Btnautorizar: TButton
      Left = 454
      Top = 117
      Width = 77
      Height = 33
      Caption = 'Autorizar'
      TabOrder = 3
      OnClick = BtnautorizarClick
    end
    object Button1: TButton
      Left = 454
      Top = 232
      Width = 75
      Height = 25
      Caption = 'Eliminar'
      TabOrder = 4
      OnClick = Button1Click
    end
    object Panel1: TPanel
      Left = 52
      Top = 147
      Width = 304
      Height = 41
      TabOrder = 5
      Visible = False
      object Label22: TLabel
        Left = 16
        Top = 16
        Width = 262
        Height = 13
        Caption = 'Procesando la informaci'#243'n espere un momento .........'
      end
    end
  end
  object Pl_Autoriza: TPanel
    Left = 134
    Top = 320
    Width = 222
    Height = 121
    TabOrder = 3
    Visible = False
    object Label5: TLabel
      Left = 23
      Top = 32
      Width = 36
      Height = 13
      Caption = 'Usuario'
    end
    object Label6: TLabel
      Left = 21
      Top = 61
      Width = 46
      Height = 13
      Caption = 'Password'
    end
    object Label7: TLabel
      Left = 47
      Top = 7
      Width = 120
      Height = 13
      Caption = 'Autorizacion Nota Pedido'
    end
    object usuario_autoriza: TEdit
      Left = 78
      Top = 24
      Width = 121
      Height = 21
      TabOrder = 0
    end
    object pass_autoriza: TEdit
      Left = 78
      Top = 52
      Width = 121
      Height = 21
      PasswordChar = '*'
      TabOrder = 1
    end
    object Btn_autoriza: TButton
      Left = 23
      Top = 87
      Width = 75
      Height = 25
      Caption = '&Autoriza'
      TabOrder = 2
      OnClick = Btn_autorizaClick
    end
    object Btn_Cancel: TButton
      Left = 124
      Top = 88
      Width = 75
      Height = 25
      Caption = '&Cancelar'
      TabOrder = 3
      OnClick = Btn_CancelClick
    end
  end
  object PArticulos: TPanel
    Left = 8
    Top = 209
    Width = 481
    Height = 375
    Caption = 'PArticulos'
    TabOrder = 2
    Visible = False
    object Label8: TLabel
      Left = 48
      Top = 314
      Width = 32
      Height = 13
      Caption = 'Buscar'
    end
    object GroupBox1: TGroupBox
      Left = 5
      Top = 11
      Width = 470
      Height = 286
      Caption = 'Seleccione el Articulo'
      TabOrder = 0
      object NArticulos: TAdvStringGrid
        Left = 3
        Top = 25
        Width = 459
        Height = 258
        Cursor = crDefault
        DrawingStyle = gdsClassic
        FixedCols = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        ScrollBars = ssBoth
        TabOrder = 0
        OnDblClick = NarticulosDblClick
        HoverRowCells = [hcNormal, hcSelected]
        ActiveCellFont.Charset = DEFAULT_CHARSET
        ActiveCellFont.Color = clWindowText
        ActiveCellFont.Height = -11
        ActiveCellFont.Name = 'Tahoma'
        ActiveCellFont.Style = [fsBold]
        ControlLook.FixedGradientHoverFrom = clGray
        ControlLook.FixedGradientHoverTo = clWhite
        ControlLook.FixedGradientDownFrom = clGray
        ControlLook.FixedGradientDownTo = clSilver
        ControlLook.DropDownHeader.Font.Charset = DEFAULT_CHARSET
        ControlLook.DropDownHeader.Font.Color = clWindowText
        ControlLook.DropDownHeader.Font.Height = -11
        ControlLook.DropDownHeader.Font.Name = 'Tahoma'
        ControlLook.DropDownHeader.Font.Style = []
        ControlLook.DropDownHeader.Visible = True
        ControlLook.DropDownHeader.Buttons = <>
        ControlLook.DropDownFooter.Font.Charset = DEFAULT_CHARSET
        ControlLook.DropDownFooter.Font.Color = clWindowText
        ControlLook.DropDownFooter.Font.Height = -11
        ControlLook.DropDownFooter.Font.Name = 'Tahoma'
        ControlLook.DropDownFooter.Font.Style = []
        ControlLook.DropDownFooter.Visible = True
        ControlLook.DropDownFooter.Buttons = <>
        Filter = <>
        FilterDropDown.Font.Charset = DEFAULT_CHARSET
        FilterDropDown.Font.Color = clWindowText
        FilterDropDown.Font.Height = -11
        FilterDropDown.Font.Name = 'Tahoma'
        FilterDropDown.Font.Style = []
        FilterDropDown.TextChecked = 'Checked'
        FilterDropDown.TextUnChecked = 'Unchecked'
        FilterDropDownClear = '(All)'
        FilterEdit.TypeNames.Strings = (
          'Starts with'
          'Ends with'
          'Contains'
          'Not contains'
          'Equal'
          'Not equal'
          'Larger than'
          'Smaller than'
          'Clear')
        FixedRowHeight = 22
        FixedFont.Charset = DEFAULT_CHARSET
        FixedFont.Color = clWindowText
        FixedFont.Height = -11
        FixedFont.Name = 'Tahoma'
        FixedFont.Style = [fsBold]
        FloatFormat = '%.2f'
        HoverButtons.Buttons = <>
        HoverButtons.Position = hbLeftFromColumnLeft
        PrintSettings.DateFormat = 'dd/mm/yyyy'
        PrintSettings.Font.Charset = DEFAULT_CHARSET
        PrintSettings.Font.Color = clWindowText
        PrintSettings.Font.Height = -11
        PrintSettings.Font.Name = 'Tahoma'
        PrintSettings.Font.Style = []
        PrintSettings.FixedFont.Charset = DEFAULT_CHARSET
        PrintSettings.FixedFont.Color = clWindowText
        PrintSettings.FixedFont.Height = -11
        PrintSettings.FixedFont.Name = 'Tahoma'
        PrintSettings.FixedFont.Style = []
        PrintSettings.HeaderFont.Charset = DEFAULT_CHARSET
        PrintSettings.HeaderFont.Color = clWindowText
        PrintSettings.HeaderFont.Height = -11
        PrintSettings.HeaderFont.Name = 'Tahoma'
        PrintSettings.HeaderFont.Style = []
        PrintSettings.FooterFont.Charset = DEFAULT_CHARSET
        PrintSettings.FooterFont.Color = clWindowText
        PrintSettings.FooterFont.Height = -11
        PrintSettings.FooterFont.Name = 'Tahoma'
        PrintSettings.FooterFont.Style = []
        PrintSettings.PageNumSep = '/'
        SearchFooter.FindNextCaption = 'Find &next'
        SearchFooter.FindPrevCaption = 'Find &previous'
        SearchFooter.Font.Charset = DEFAULT_CHARSET
        SearchFooter.Font.Color = clWindowText
        SearchFooter.Font.Height = -11
        SearchFooter.Font.Name = 'Tahoma'
        SearchFooter.Font.Style = []
        SearchFooter.HighLightCaption = 'Highlight'
        SearchFooter.HintClose = 'Close'
        SearchFooter.HintFindNext = 'Find next occurrence'
        SearchFooter.HintFindPrev = 'Find previous occurrence'
        SearchFooter.HintHighlight = 'Highlight occurrences'
        SearchFooter.MatchCaseCaption = 'Match case'
        SortSettings.DefaultFormat = ssAutomatic
        Version = '7.6.2.0'
      end
    end
    object epatron: TEdit
      Left = 86
      Top = 311
      Width = 219
      Height = 21
      TabOrder = 1
      Text = 'epatron'
      OnChange = EPatronChange
    end
    object Button2: TButton
      Left = 253
      Top = 338
      Width = 75
      Height = 25
      Caption = 'Cancelar'
      TabOrder = 2
      OnClick = Button2Click
    end
  end
  object origen: TDataSource
    DataSet = qSS_borigen
    Left = 504
    Top = 5
  end
  object destino: TDataSource
    DataSet = qSS_bdestino
    Left = 240
    Top = 8
  end
  object DataSource1: TDataSource
    Left = 112
    Top = 8
  end
  object Mensaje: TIdMessage
    AttachmentEncoding = 'UUE'
    BccList = <>
    CCList = <>
    Encoding = meDefault
    FromList = <
      item
      end>
    Recipients = <>
    ReplyTo = <>
    ConvertPreamble = True
    Left = 224
    Top = 376
  end
  object DataSource2: TDataSource
    Left = 112
    Top = 64
  end
  object DataSource3: TDataSource
    AutoEdit = False
    Left = 621
    Top = 297
  end
  object Smtp: TIdSMTP
    IOHandler = IdSSLIOHandlerSocketOpenSSL
    Port = 465
    SASLMechanisms = <>
    UseTLS = utUseImplicitTLS
    Left = 304
    Top = 320
  end
  object IdSSLIOHandlerSocketOpenSSL: TIdSSLIOHandlerSocketOpenSSL
    Destination = ':465'
    MaxLineAction = maException
    Port = 465
    DefaultPort = 0
    SSLOptions.Method = sslvSSLv23
    SSLOptions.SSLVersions = [sslvSSLv2, sslvSSLv3]
    SSLOptions.Mode = sslmUnassigned
    SSLOptions.VerifyMode = []
    SSLOptions.VerifyDepth = 0
    Left = 92
    Top = 282
  end
  object IdTCPClient1: TIdTCPClient
    ConnectTimeout = 0
    IPVersion = Id_IPv4
    Port = 0
    ReadTimeout = -1
    Left = 368
    Top = 187
  end
  object Excel: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 412
    Top = 317
  end
  object Guardar: TSaveDialog
    DefaultExt = '*.xlsx'
    Left = 388
    Top = 413
  end
  object DataLocal: TDataSource
    DataSet = qSS_QLocales
    Left = 576
    Top = 24
  end
  object CAbastecimiento: TIdHTTP
    AllowCookies = True
    ProxyParams.BasicAuthentication = False
    ProxyParams.ProxyPort = 0
    Request.ContentLength = -1
    Request.ContentRangeEnd = -1
    Request.ContentRangeStart = -1
    Request.ContentRangeInstanceLength = -1
    Request.Accept = 'text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8'
    Request.BasicAuthentication = False
    Request.UserAgent = 'Mozilla/3.0 (compatible; Indy Library)'
    Request.Ranges.Units = 'bytes'
    Request.Ranges = <>
    HTTPOptions = [hoForceEncodeParams]
    Left = 568
    Top = 208
  end
  object qSS_bdestino: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT id_bodega,nombre'
      'FROM bodega where merma<>1')
    Left = 248
    Top = 64
  end
  object qSS_QLocales: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    SQL.Strings = (
      'select id_local,nombre from locales_central')
    Left = 608
    Top = 48
  end
  object qSS_borigen: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT id_bodega,nombre'
      'FROM bodega where merma<>1 and externa<>1')
    Left = 456
    Top = 24
  end
  object qSS_QArticulos: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      'ar.id_articulo,ar.NOMBRE,un.NOMBRE'
      'FROM'
      'articulo ar,unidad un,conversion_unid cu'
      'WHERE'
      
        'ar.id_articulo=cu.ID_ARTICULO and id_unid_inventario=un.ID_UNIDA' +
        'D'
      'ORDER BY ar.NOMBRE asc;')
    Left = 32
    Top = 569
  end
end
