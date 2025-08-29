object frmEditarProduccion: TfrmEditarProduccion
  Left = 202
  Top = 258
  BorderStyle = bsDialog
  Caption = 'Editar Producci'#243'n'
  ClientHeight = 227
  ClientWidth = 785
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnActivate = FormActivate
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 432
    Top = 8
    Width = 345
    Height = 185
    Caption = 'Puede modificar la cantidad'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 24
      Width = 36
      Height = 13
      Caption = 'Id_Mov'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 16
      Top = 48
      Width = 50
      Height = 13
      Caption = 'Id_Articulo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 16
      Top = 96
      Width = 85
      Height = 13
      Caption = 'Cantidad Prod.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 16
      Top = 72
      Width = 77
      Height = 13
      Caption = 'Nombre Art'#237'culo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 16
      Top = 120
      Width = 50
      Height = 13
      Caption = 'Id_Receta'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 16
      Top = 144
      Width = 75
      Height = 13
      Caption = 'Nombre Receta'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object lblUnidad: TLabel
      Left = 168
      Top = 100
      Width = 5
      Height = 13
    end
    object txt5: TEdit
      Left = 112
      Top = 144
      Width = 217
      Height = 21
      Color = clBtnFace
      Enabled = False
      TabOrder = 0
    end
    object txt1: TEdit
      Left = 112
      Top = 48
      Width = 49
      Height = 21
      Color = clBtnFace
      Enabled = False
      TabOrder = 1
    end
    object txt2: TEdit
      Left = 112
      Top = 72
      Width = 217
      Height = 21
      Color = clBtnFace
      Enabled = False
      TabOrder = 2
    end
    object txt4: TEdit
      Left = 112
      Top = 120
      Width = 49
      Height = 21
      Color = clBtnFace
      Enabled = False
      TabOrder = 3
    end
    object txt0: TEdit
      Left = 112
      Top = 24
      Width = 49
      Height = 21
      Color = clBtnFace
      Enabled = False
      TabOrder = 4
    end
    object txtCantidad: TEdit
      Left = 112
      Top = 96
      Width = 49
      Height = 21
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      MaxLength = 8
      ParentFont = False
      TabOrder = 5
      OnExit = txtCantidadExit
      OnKeyPress = txtCantidadKeyPress
    end
    object txtIDUnidad: TEdit
      Left = 280
      Top = 96
      Width = 49
      Height = 21
      Color = clBtnFace
      Enabled = False
      TabOrder = 6
      Visible = False
    end
  end
  object btnCancelar: TBitBtn
    Left = 702
    Top = 197
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Salir'
    TabOrder = 1
    OnClick = btnCancelarClick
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
  object btnGrabar: TBitBtn
    Left = 622
    Top = 197
    Width = 75
    Height = 25
    Caption = 'Grabar'
    TabOrder = 2
    OnClick = btnGrabarClick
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
  object grpArticulos: TGroupBox
    Left = 8
    Top = 8
    Width = 417
    Height = 212
    Caption = 'Receta'
    Color = clSilver
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
    TabOrder = 3
    object GA: TStringAlignGrid
      Left = 8
      Top = 16
      Width = 401
      Height = 185
      Options = [goFixedVertLine, goFixedHorzLine, goRowSelect]
      ScrollBars = ssVertical
      TabOrder = 1
      ColWidths = (
        -1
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
    object BtnSalir: TBitBtn
      Left = 464
      Top = 16
      Width = 33
      Height = 33
      TabOrder = 0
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
  object GNum: TStringAlignGrid
    Left = 288
    Top = 24
    Width = 129
    Height = 120
    ColCount = 1
    FixedCols = 0
    RowCount = 2
    FixedRows = 0
    TabOrder = 5
    Visible = False
    PropCell = ()
    PropCol = ()
    PropRow = ()
    PropFixedCol = ()
    PropFixedRow = ()
  end
  object GTemp: TStringAlignGrid
    Left = 8
    Top = 88
    Width = 409
    Height = 129
    TabOrder = 4
    Visible = False
    PropCell = ()
    PropCol = ()
    PropRow = ()
    PropFixedCol = ()
    PropFixedRow = ()
  end
  object Q1: TQuery
    DatabaseName = 'bdpos'
    Left = 416
  end
  object QConversion: TQuery
    DatabaseName = 'bdpos'
    Left = 456
  end
  object QPrecio: TQuery
    DatabaseName = 'bdpos'
    Left = 496
  end
  object Q2: TQuery
    DatabaseName = 'bdpos'
    Left = 448
    Top = 192
  end
  object Q3: TQuery
    DatabaseName = 'bdpos'
    Left = 480
    Top = 192
  end
end
