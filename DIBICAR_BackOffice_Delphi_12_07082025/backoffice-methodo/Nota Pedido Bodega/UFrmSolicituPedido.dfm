object FrmSolicituPedido: TFrmSolicituPedido
  Left = 343
  Top = 257
  Caption = 'Solicitud Pedido'
  ClientHeight = 629
  ClientWidth = 1086
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnActivate = FormActivate
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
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
      Date = 43209.000000000000000000
      Time = 0.646642592590069400
      TabOrder = 2
      Visible = False
    end
    object BtnSalir: TcxButton
      Left = 416
      Top = 15
      Width = 33
      Height = 33
      Hint = 'Haga click para Salir'
      Cancel = True
      ModalResult = 2
      OptionsImage.Glyph.SourceDPI = 96
      OptionsImage.Glyph.Data = {
        424D360800000000000036000000280000002000000010000000010020000000
        000000000000C40E0000C40E0000000000000000000000808000008080000000
        00FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF0000
        00FF000000FF000000FF00808000008080000080800000808000008080007F7F
        7FFF7F7F7FFF7F7F7FFF7F7F7FFF7F7F7FFF7F7F7FFF7F7F7FFF7F7F7FFF7F7F
        7FFF7F7F7FFF7F7F7FFFFFFFFFFF008080000080800000808000008080000000
        00FF000080FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FF
        FFFF00FFFFFF000000FF00808000008080000080800000808000008080007F7F
        7FFF7F7F7FFF00808000FFFFFFFF008080000080800000808000008080000080
        8000008080007F7F7FFFFFFFFFFF008080000080800000808000008080000000
        00FF000080FF000080FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FF
        FFFF00FFFFFF000000FF00808000008080000080800000808000008080007F7F
        7FFFFFFFFFFF7F7F7FFF00808000FFFFFFFF0080800000808000008080000080
        8000008080007F7F7FFFFFFFFFFF008080000080800000808000008080000000
        00FF000080FF000080FF000080FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FF
        FFFF00FFFFFF000000FF00808000008080000080800000808000008080007F7F
        7FFFFFFFFFFF008080007F7F7FFF00808000FFFFFFFF00808000008080000080
        8000008080007F7F7FFFFFFFFFFF008080000080800000808000008080000000
        00FF000080FF000080FF000080FF000000FF00FFFFFF00FFFFFF00FFFFFF00FF
        FFFF00FFFFFF000000FF00808000008080000080800000808000008080007F7F
        7FFFFFFFFFFF00808000008080007F7F7FFFFFFFFFFF00808000008080000080
        8000008080007F7F7FFFFFFFFFFF008080000080800000808000008080000000
        00FF000080FF000080FF000080FF000000FF00FFFFFF00FFFFFF00FFFFFF00FF
        FFFF00FFFFFF000000FF00808000008080000080800000808000008080007F7F
        7FFFFFFFFFFF00808000008080007F7F7FFFFFFFFFFF00808000008080000080
        8000008080007F7F7FFFFFFFFFFF008080000080800000808000008080000000
        00FF000080FF000080FF000080FF000000FF00FFFFFF00FFFFFF00FFFFFF00FF
        FFFF00FFFFFF000000FF00808000008080000080800000808000008080007F7F
        7FFFFFFFFFFF00808000008080007F7F7FFFFFFFFFFF00808000008080000080
        8000008080007F7F7FFFFFFFFFFF008080000080800000808000008080000000
        00FF000080FF000080FF000080FF000000FF00FFFFFF00FFFFFF00FFFFFF00FF
        FFFF00FFFFFF000000FF00808000008080000080800000808000008080007F7F
        7FFFFFFFFFFF00808000008080007F7F7FFFFFFFFFFF00808000008080000080
        8000008080007F7F7FFFFFFFFFFF008080000080800000808000008080000000
        00FF000080FF000080FF000080FF000000FF00FFFFFF00FFFFFF00FFFFFF00FF
        FFFF00FFFFFF000000FF00808000008080000080800000808000008080007F7F
        7FFFFFFFFFFF00808000008080007F7F7FFFFFFFFFFF00808000008080000080
        8000008080007F7F7FFFFFFFFFFF008080000080800000808000008080000000
        00FF000080FF000080FF000080FF000000FF00FFFFFF00FFFFFF00FFFFFF00FF
        FFFF00FFFFFF000000FF00808000008080000080800000808000008080007F7F
        7FFFFFFFFFFF00808000008080007F7F7FFFFFFFFFFFFFFFFFFF008080000080
        8000008080007F7F7FFFFFFFFFFF008080000080800000808000008080000000
        00FF000080FF000080FF000080FF00FFFFFF000000FF00FFFFFF00FFFFFF00FF
        FFFF00FFFFFF000000FF00808000008080000080800000808000008080007F7F
        7FFFFFFFFFFF00808000008080007F7F7FFF7F7F7FFF00808000008080000080
        8000008080007F7F7FFFFFFFFFFF008080000080800000808000008080000000
        00FF000080FF000080FF000080FF000000FF00FFFFFF00FFFFFF00FFFFFF00FF
        FFFF00FFFFFF000000FF00808000008080000080800000808000008080007F7F
        7FFFFFFFFFFF00808000008080007F7F7FFFFFFFFFFF00808000008080000080
        8000008080007F7F7FFFFFFFFFFF008080000080800000808000008080000000
        00FF000080FF000080FF000080FF000000FF00FFFFFF00FFFFFF00FFFFFF00FF
        FFFF00FFFFFF000000FF00808000008080000080800000808000008080007F7F
        7FFFFFFFFFFF00808000FFFFFFFF7F7F7FFFFFFFFFFF00808000008080000080
        8000008080007F7F7FFFFFFFFFFF008080000080800000808000008080000000
        00FF000080FFFFFF00FF000080FF000000FF00FFFFFF00FFFFFF00FFFFFF00FF
        FFFF00FFFFFF000000FF00808000008080000080800000808000008080007F7F
        7FFFFFFFFFFF7F7F7FFFFFFFFFFF7F7F7FFFFFFFFFFF00808000008080000080
        8000008080007F7F7FFFFFFFFFFF008080000080800000808000008080000000
        00FF000080FFFFFF00FFFFFF00FF000000FF00FFFFFF00FFFFFF00FFFFFF00FF
        FFFF00FFFFFF000000FF00808000008080000080800000808000008080007F7F
        7FFFFFFFFFFF7F7F7FFF7F7F7FFF7F7F7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFF7F7F7FFFFFFFFFFF008080000080800000808000008080000000
        00FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF0000
        00FF000000FF000000FF00808000008080000080800000808000008080007F7F
        7FFF7F7F7FFF7F7F7FFF7F7F7FFF7F7F7FFF7F7F7FFF7F7F7FFF7F7F7FFF7F7F
        7FFF7F7F7FFF7F7F7FFF008080000080800000808000}
      OptionsImage.NumGlyphs = 2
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
      Width = 142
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
      Top = 20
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
      OnKeyPress = detallenotaKeyPress
      OnKeyUp = detallenotaKeyUp
      OnSelectCell = detallenotaSelectCell
      ColWidths = (
        105
        105
        105
        105
        105)
    end
    object sprocesar: TcxButton
      Left = 454
      Top = 165
      Width = 77
      Height = 33
      Caption = '&Procesar'
      TabOrder = 1
      OnClick = sprocesarClick
    end
    object Mostrar: TcxButton
      Left = 454
      Top = 68
      Width = 75
      Height = 33
      Caption = '&Imprimir'
      TabOrder = 2
      OnClick = MostrarClick
    end
    object Btnautorizar: TcxButton
      Left = 454
      Top = 117
      Width = 77
      Height = 33
      Caption = 'Autorizar'
      TabOrder = 3
      OnClick = BtnautorizarClick
    end
    object Button1: TcxButton
      Left = 454
      Top = 232
      Width = 75
      Height = 33
      Caption = 'Eliminar'
      TabOrder = 4
      OnClick = Button1Click
    end
    object Panel1: TPanel
      Left = 52
      Top = 149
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
  object PArticulos: TPanel
    Left = 576
    Top = 184
    Width = 530
    Height = 425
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
      Top = 13
      Width = 519
      Height = 295
      Caption = 'Seleccione el Articulo'
      TabOrder = 0
      object DBGrid1: TDBGrid
        Left = 6
        Top = 19
        Width = 500
        Height = 262
        DataSource = DataSource4
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        OnDblClick = DBGrid1DblClick
        Columns = <
          item
            Expanded = False
            FieldName = 'id'
            Title.Caption = 'Id Art'
            Width = 50
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'nombre'
            ReadOnly = True
            Title.Caption = 'NOMBRE ARTICULO'
            Width = 200
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'cantidad'
            ReadOnly = True
            Title.Caption = 'S. Origen'
            Width = 70
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'unidad'
            ReadOnly = True
            Title.Caption = 'UNIDAD'
            Width = 70
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'costo'
            ReadOnly = True
            Title.Caption = 'COSTO'
            Visible = True
          end>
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
    object Button2: TcxButton
      Left = 253
      Top = 338
      Width = 75
      Height = 25
      Caption = 'Cancelar'
      TabOrder = 2
      OnClick = Button2Click
    end
  end
  object Pl_Autoriza: TPanel
    Left = 134
    Top = 316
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
    object Btn_autoriza: TcxButton
      Left = 23
      Top = 87
      Width = 75
      Height = 25
      Caption = '&Autoriza'
      TabOrder = 2
      OnClick = Btn_autorizaClick
    end
    object Btn_Cancel: TcxButton
      Left = 124
      Top = 88
      Width = 75
      Height = 25
      Caption = '&Cancelar'
      TabOrder = 3
      OnClick = Btn_CancelClick
    end
  end
  object Grilla: TStringGrid
    Left = 551
    Top = 615
    Width = 439
    Height = 98
    DefaultRowHeight = 18
    FixedCols = 0
    RowCount = 2
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goEditing, goTabs]
    ScrollBars = ssVertical
    TabOrder = 4
    Visible = False
    ColWidths = (
      32
      175
      34
      48
      35)
  end
  object borigen: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    SQL.Strings = (
      'SELECT id_bodega,nombre'
      'FROM bodega where merma<>1 and externa<>1')
    Left = 696
    Top = 619
  end
  object origen: TDataSource
    DataSet = borigen
    Left = 760
    Top = 317
  end
  object bdestino: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    SQL.Strings = (
      'SELECT id_bodega,nombre'
      'FROM bodega where merma<>1')
    Left = 728
    Top = 472
  end
  object destino: TDataSource
    DataSet = bdestino
    Left = 712
    Top = 384
  end
  object DataSource1: TDataSource
    Left = 672
    Top = 376
  end
  object Query1: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 672
    Top = 560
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
    Left = 648
    Top = 200
  end
  object DataSource2: TDataSource
    Left = 760
    Top = 264
  end
  object QArticulos: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        ' select ar.id_articulo as id,ar.nombre as nombre,sb.cantidad as ' +
        'cantidad,'
      
        '      un.nombre as unidad,ar.precio as costo from articulo ar, u' +
        'nidad un, conversion_unid cu, stock_bodega sb '
      
        '      where ar.activo=1 and ar.id_articulo=cu.ID_ARTICULO and cu' +
        '.ID_UNID_INVENTARIO=un.ID_UNIDAD '
      
        '     and sb.id_bodega=1 and sb.ID_ARTICULO=ar.ID_ARTICULO and ar' +
        '.nombre like '#39'co%'#39';')
    Left = 773
    Top = 473
    object QArticulosid: TAutoIncField
      FieldName = 'id'
      ReadOnly = True
    end
    object QArticulosnombre: TWideStringField
      FieldName = 'nombre'
      Size = 200
    end
    object QArticuloscantidad: TBCDField
      FieldName = 'cantidad'
      DisplayFormat = '0.000'
      EditFormat = '0.000'
      Precision = 12
      Size = 2
    end
    object QArticulosunidad: TWideStringField
      FieldName = 'unidad'
      Size = 15
    end
    object QArticuloscosto: TBCDField
      FieldName = 'costo'
      DisplayFormat = '0.000'
      EditFormat = '0.000'
      Precision = 12
      Size = 2
    end
  end
  object DataSource3: TDataSource
    AutoEdit = False
    DataSet = QArticulos
    Left = 709
    Top = 265
  end
  object Query2: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 568
    Top = 552
  end
  object Smtp: TIdSMTP
    IOHandler = IdSSLIOHandlerSocketOpenSSL
    Port = 465
    SASLMechanisms = <>
    UseTLS = utUseImplicitTLS
    Left = 600
    Top = 200
  end
  object Query3: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 728
    Top = 600
  end
  object Query4: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 776
    Top = 539
  end
  object sql: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 558
    Top = 620
  end
  object Qrebaje: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 720
    Top = 536
  end
  object Query5: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 770
    Top = 595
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
    Left = 588
    Top = 482
  end
  object IdTCPClient1: TIdTCPClient
    ConnectTimeout = 0
    Port = 0
    ReadTimeout = -1
    Left = 576
    Top = 427
  end
  object QShowFactura: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 636
    Top = 618
  end
  object QlockFactura: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 620
    Top = 554
  end
  object Guardar: TSaveDialog
    DefaultExt = '*.xlsx'
    Left = 428
    Top = 621
  end
  object QExcel: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 596
    Top = 621
  end
  object QCosto: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 688
    Top = 472
  end
  object DataLocal: TDataSource
    Left = 712
    Top = 320
  end
  object CAbastecimiento: TIdHTTP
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
    Left = 584
    Top = 80
  end
  object DataSource4: TDataSource
    DataSet = QArticulos
    Left = 760
    Top = 384
  end
  object RESTClient: TRESTClient
    Accept = 'application/json'
    BaseURL = 'http://127.0.0.1:8080'
    ContentType = 'application/json'
    Params = <>
    SynchronizedEvents = False
    Left = 653
    Top = 16
  end
  object RESTRequest: TRESTRequest
    AssignedValues = [rvAccept]
    Accept = 'application/json'
    Client = RESTClient
    Params = <>
    Resource = 'employees'
    Response = RESTResponse
    SynchronizedEvents = False
    Left = 581
    Top = 16
  end
  object RESTResponse: TRESTResponse
    ContentType = 'application/json'
    Left = 725
    Top = 16
  end
  object Excel: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 472
    Top = 620
  end
  object memBorra: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 672
    Top = 80
    object memBorraid_articulo: TIntegerField
      FieldName = 'id_articulo'
    end
    object memBorracantidad: TFloatField
      FieldName = 'cantidad'
    end
  end
end
