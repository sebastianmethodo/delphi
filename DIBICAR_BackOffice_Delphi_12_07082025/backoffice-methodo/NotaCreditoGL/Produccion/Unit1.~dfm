object frmProduccionArticulos: TfrmProduccionArticulos
  Left = 281
  Top = 132
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Producci'#243'n de Art'#237'culos Elaborados'
  ClientHeight = 479
  ClientWidth = 719
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnActivate = FormActivate
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 8
    Top = 56
    Width = 212
    Height = 13
    Caption = 'Art'#237'culos con producci'#243'n de recetas:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label2: TLabel
    Left = 8
    Top = 24
    Width = 52
    Height = 13
    Caption = 'Bodega :'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lblMensaje: TLabel
    Left = 232
    Top = 8
    Width = 5
    Height = 13
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMaroon
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    Visible = False
  end
  object grpArticulos: TGroupBox
    Left = 112
    Top = 56
    Width = 521
    Height = 353
    Caption = 'Seleccione art'#237'culo'
    Color = clBtnFace
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
    TabOrder = 5
    Visible = False
    object GArticulos: TStringAlignGrid
      Left = 16
      Top = 48
      Width = 481
      Height = 233
      ColCount = 6
      Options = [goFixedVertLine, goFixedHorzLine, goRowSelect]
      ScrollBars = ssVertical
      TabOrder = 1
      OnDblClick = GArticulosDblClick
      OnKeyDown = GArticulosKeyDown
      OnKeyUp = GArticulosKeyUp
      ColWidths = (
        -1
        64
        64
        64
        64
        64)
      RowHeights = (
        18
        18
        24
        24
        24)
      Cells = (
        1
        0
        'ID'
        2
        0
        'Nombre'
        3
        0
        'Receta')
      PropCell = ()
      PropCol = ()
      PropRow = ()
      PropFixedCol = ()
      PropFixedRow = ()
    end
    object GroupBox1: TGroupBox
      Left = 264
      Top = 296
      Width = 233
      Height = 46
      Caption = 'Ordenado Por'
      TabOrder = 3
      object optCodigo: TRadioButton
        Left = 6
        Top = 20
        Width = 59
        Height = 17
        Caption = 'C'#243'digo'
        Checked = True
        TabOrder = 0
        TabStop = True
        OnClick = optCodigoClick
      end
      object optNombre: TRadioButton
        Left = 94
        Top = 20
        Width = 67
        Height = 17
        Caption = 'Nombre'
        TabOrder = 1
        OnClick = optNombreClick
      end
    end
    object GroupBox2: TGroupBox
      Left = 15
      Top = 296
      Width = 226
      Height = 46
      Caption = 'Encontrar'
      TabOrder = 2
      object EPatron: TEdit
        Left = 8
        Top = 17
        Width = 209
        Height = 21
        TabOrder = 0
        OnChange = EPatronExit
        OnKeyDown = EPatronKeyDown
      end
    end
    object BtnSalir: TBitBtn
      Left = 464
      Top = 8
      Width = 33
      Height = 33
      TabOrder = 0
      OnClick = BtnSalirClick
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
      NumGlyphs = 2
    end
  end
  object cbxBodegas: TDBLookupComboBox
    Left = 64
    Top = 20
    Width = 161
    Height = 21
    KeyField = 'id_bodega'
    ListField = 'nombre'
    ListSource = DBodegas
    TabOrder = 0
    OnClick = cbxBodegasClick
  end
  object btnProcesar: TBitBtn
    Left = 544
    Top = 424
    Width = 75
    Height = 25
    Caption = 'Procesar'
    Enabled = False
    TabOrder = 3
    OnClick = btnProcesarClick
    Glyph.Data = {
      DE010000424DDE01000000000000760000002800000024000000120000000100
      0400000000006801000000000000000000001000000000000000000000000000
      80000080000000808000800000008000800080800000C0C0C000808080000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
      3333333333333333333333330000333333333333333333333333F33333333333
      00003333344333333333333333388F3333333333000033334224333333333333
      338338F3333333330000333422224333333333333833338F3333333300003342
      222224333333333383333338F3333333000034222A22224333333338F338F333
      8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
      33333338F83338F338F33333000033A33333A222433333338333338F338F3333
      0000333333333A222433333333333338F338F33300003333333333A222433333
      333333338F338F33000033333333333A222433333333333338F338F300003333
      33333333A222433333333333338F338F00003333333333333A22433333333333
      3338F38F000033333333333333A223333333333333338F830000333333333333
      333A333333333333333338330000333333333333333333333333333333333333
      0000}
    NumGlyphs = 2
  end
  object btnCerrar: TBitBtn
    Left = 624
    Top = 424
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cerrar'
    TabOrder = 4
    OnClick = btnCerrarClick
    Glyph.Data = {
      DE010000424DDE01000000000000760000002800000024000000120000000100
      0400000000006801000000000000000000001000000000000000000000000000
      80000080000000808000800000008000800080800000C0C0C000808080000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
      3333333333333FFFFF333333000033333388888833333333333F888888FFF333
      000033338811111188333333338833FFF388FF33000033381119999111833333
      38F338888F338FF30000339119933331111833338F388333383338F300003391
      13333381111833338F8F3333833F38F3000039118333381119118338F38F3338
      33F8F38F000039183333811193918338F8F333833F838F8F0000391833381119
      33918338F8F33833F8338F8F000039183381119333918338F8F3833F83338F8F
      000039183811193333918338F8F833F83333838F000039118111933339118338
      F3833F83333833830000339111193333391833338F33F8333FF838F300003391
      11833338111833338F338FFFF883F83300003339111888811183333338FF3888
      83FF83330000333399111111993333333388FFFFFF8833330000333333999999
      3333333333338888883333330000333333333333333333333333333333333333
      0000}
    NumGlyphs = 2
  end
  object btnAgregar: TBitBtn
    Left = 520
    Top = 328
    Width = 89
    Height = 25
    Caption = 'Agregar fila'
    TabOrder = 1
    OnClick = btnAgregarClick
    NumGlyphs = 2
  end
  object btnEliminar: TBitBtn
    Left = 616
    Top = 328
    Width = 89
    Height = 25
    Caption = 'Eliminar fila'
    TabOrder = 2
    OnClick = btnEliminarClick
    Glyph.Data = {
      DE010000424DDE01000000000000760000002800000024000000120000000100
      0400000000006801000000000000000000001000000000000000000000000000
      80000080000000808000800000008000800080800000C0C0C000808080000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
      333333333333333333333333000033338833333333333333333F333333333333
      0000333911833333983333333388F333333F3333000033391118333911833333
      38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
      911118111118333338F3338F833338F3000033333911111111833333338F3338
      3333F8330000333333911111183333333338F333333F83330000333333311111
      8333333333338F3333383333000033333339111183333333333338F333833333
      00003333339111118333333333333833338F3333000033333911181118333333
      33338333338F333300003333911183911183333333383338F338F33300003333
      9118333911183333338F33838F338F33000033333913333391113333338FF833
      38F338F300003333333333333919333333388333338FFF830000333333333333
      3333333333333333333888330000333333333333333333333333333333333333
      0000}
    NumGlyphs = 2
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 458
    Width = 719
    Height = 21
    Panels = <>
  end
  object G: TStringAlignGrid
    Left = 8
    Top = 72
    Width = 697
    Height = 249
    ColCount = 15
    DefaultRowHeight = 18
    RowCount = 2
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goEditing, goTabs]
    TabOrder = 7
    OnClick = GClick
    OnKeyPress = GKeyPress
    OnKeyUp = GKeyUp
    OnAfterEdit = GAfterEdit
    ColWidths = (
      -1
      64
      64
      64
      64
      64
      64
      64
      64
      64
      59
      64
      70
      90
      25)
    Cells = (
      1
      0
      'ID Art.'
      2
      0
      'Nombre'
      3
      0
      'Bodega'
      5
      0
      'Bodega'
      7
      0
      'Cantidad'
      8
      0
      'Unidad'
      10
      0
      'Receta'
      12
      0
      'Cant.Real'
      13
      0
      '% Rendimiento'
      14
      1
      'Ver')
    PropCell = (
      1
      0
      6
      -2147483640
      -11
      'MS Sans Serif'
      0
      317290497
      0
      2
      0
      6
      -2147483640
      -11
      'MS Sans Serif'
      0
      317290497
      0
      3
      0
      6
      -2147483640
      -11
      'MS Sans Serif'
      0
      317290497
      0
      5
      0
      6
      -2147483640
      -11
      'MS Sans Serif'
      0
      317290497
      0
      7
      0
      6
      -2147483640
      -11
      'MS Sans Serif'
      0
      317290497
      0
      8
      0
      6
      -2147483640
      -11
      'MS Sans Serif'
      0
      317290497
      0
      9
      0
      6
      -2147483640
      -11
      'MS Sans Serif'
      0
      317290497
      0
      10
      0
      6
      -2147483640
      -11
      'MS Sans Serif'
      0
      317290497
      0
      12
      0
      6
      -2147483640
      -11
      'MS Sans Serif'
      0
      317290497
      0
      12
      1
      6
      0
      -11
      'MS Sans Serif'
      0
      317290496
      0
      13
      0
      6
      -16777208
      -11
      'MS Sans Serif'
      0
      317290497
      0
      14
      1
      6
      16711680
      -11
      'MS Sans Serif'
      0
      317290500
      0)
    PropCol = (
      8
      3
      1
      0
      10
      3
      1
      0
      12
      1
      2
      2
      2
      3
      2
      6
      0
      -11
      'MS Sans Serif'
      0
      317291520
      0
      14
      6
      16711680
      -11
      'MS Sans Serif'
      0
      317291524
      0)
    PropRow = ()
    PropFixedCol = ()
    PropFixedRow = ()
  end
  object memo1: TMemo
    Left = 240
    Top = 8
    Width = 465
    Height = 57
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMaroon
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    ScrollBars = ssVertical
    TabOrder = 8
    Visible = False
  end
  object chkActivarCodigoBarra: TCheckBox
    Left = 8
    Top = 376
    Width = 161
    Height = 17
    Caption = 'Activar c'#243'digo de barra'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 9
    OnClick = chkActivarCodigoBarraClick
  end
  object grpCodigoBarra: TGroupBox
    Left = 8
    Top = 393
    Width = 428
    Height = 57
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 10
    object lblCodigo: TLabel
      Left = 8
      Top = 23
      Width = 40
      Height = 13
      Caption = 'C'#243'digo'
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object txtCodigo: TEdit
      Left = 56
      Top = 21
      Width = 121
      Height = 21
      Enabled = False
      MaxLength = 100
      TabOrder = 0
      OnKeyDown = txtCodigoKeyDown
    end
    object btnEnter: TBitBtn
      Left = 192
      Top = 20
      Width = 89
      Height = 25
      Caption = 'Enter'
      Default = True
      Enabled = False
      TabOrder = 1
      OnClick = btnEnterClick
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333388F3333333333000033334224333333333333
        338338F3333333330000333422224333333333333833338F3333333300003342
        222224333333333383333338F3333333000034222A22224333333338F338F333
        8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
        33333338F83338F338F33333000033A33333A222433333338333338F338F3333
        0000333333333A222433333333333338F338F33300003333333333A222433333
        333333338F338F33000033333333333A222433333333333338F338F300003333
        33333333A222433333333333338F338F00003333333333333A22433333333333
        3338F38F000033333333333333A223333333333333338F830000333333333333
        333A333333333333333338330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object chkIngresarCantidad: TCheckBox
      Left = 288
      Top = 24
      Width = 129
      Height = 17
      Caption = 'Ingresar cantidad'
      Enabled = False
      TabOrder = 2
      OnClick = chkIngresarCantidadClick
    end
  end
  object Txt_IDMOV: TEdit
    Left = 472
    Top = 424
    Width = 57
    Height = 21
    TabOrder = 11
    Text = 'Txt_IDMOV'
    Visible = False
  end
  object chk_estadoprod: TCheckBox
    Left = 8
    Top = 336
    Width = 345
    Height = 17
    Caption = 'Marcar la producci'#243'n como PENDIENTE'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 12
  end
  object Txt_EstadoProd: TEdit
    Left = 472
    Top = 392
    Width = 57
    Height = 21
    TabOrder = 13
    Text = 'Txt_EstadoProd'
    Visible = False
  end
  object Txt_IdProduccion: TEdit
    Left = 536
    Top = 392
    Width = 65
    Height = 21
    TabOrder = 14
    Text = 'Txt_IdProduccion'
    Visible = False
  end
  object QBodegas: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'SELECT id_bodega,nombre FROM bodega '
      'WHERE ID_BODEGA<>0 and merma<>1'
      'ORDER BY nombre')
    Left = 144
    Top = 16
  end
  object DBodegas: TDataSource
    DataSet = QBodegas
    Left = 176
    Top = 16
  end
  object QArticulos: TQuery
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'SELECT '
      '  articulo.ID_ARTICULO,'
      '  articulo.NOMBRE "nombrearticulo",'
      '  unidad.ID_UNIDAD, '
      '  unidad.NOMBRE,'
      '  receta.NOMBRE "Receta",'
      '  receta.ID_RECETA'
      'FROM'
      '  articulo'
      
        '  INNER JOIN conversion_unid ON (articulo.ID_ARTICULO = conversi' +
        'on_unid.ID_ARTICULO)'
      
        '  INNER JOIN unidad ON (conversion_unid.ID_UNID_INVENTARIO = uni' +
        'dad.ID_UNIDAD)'
      '  INNER JOIN receta ON (receta.ID_RECETA = articulo.ID_RECETA)'
      'WHERE'
      '  articulo.ACTIVO=1 AND'
      '  articulo.ID_RECETA<>0'
      'ORDER BY articulo.NOMBRE')
    Left = 384
    Top = 152
  end
  object QStockRecetas: TQuery
    DatabaseName = 'bdpos'
    Left = 8
    Top = 24
  end
  object QConversion: TQuery
    DatabaseName = 'bdpos'
    Left = 200
    Top = 65528
  end
  object Q: TQuery
    DatabaseName = 'bdpos'
    Left = 416
    Top = 152
  end
  object Q1: TQuery
    DatabaseName = 'BDPOS'
    Left = 280
    Top = 16
  end
  object QBarra: TQuery
    DatabaseName = 'bdpos'
    Left = 448
    Top = 152
  end
end
