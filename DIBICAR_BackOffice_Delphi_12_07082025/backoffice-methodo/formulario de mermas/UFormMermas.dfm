object frmMerma_main: TfrmMerma_main
  Left = 443
  Top = 119
  AutoScroll = False
  Caption = 'Configuración de razones de mermas'
  ClientHeight = 516
  ClientWidth = 521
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
  object Label4: TLabel
    Left = 8
    Top = 152
    Width = 273
    Height = 14
    Caption = 'Para editar haga doble clic o ENTER sobre un item:'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object GroupBox2: TGroupBox
    Left = 8
    Top = 8
    Width = 497
    Height = 137
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 80
      Width = 56
      Height = 13
      Caption = 'Descripción'
    end
    object Label2: TLabel
      Left = 16
      Top = 48
      Width = 21
      Height = 13
      Caption = 'Tipo'
    end
    object Label3: TLabel
      Left = 16
      Top = 24
      Width = 55
      Height = 13
      Caption = 'ID Merma'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object txtDescripcion: TEdit
      Left = 80
      Top = 77
      Width = 345
      Height = 21
      TabOrder = 0
    end
    object txtID: TEdit
      Left = 80
      Top = 21
      Width = 49
      Height = 21
      Color = clMenu
      Enabled = False
      TabOrder = 1
    end
    object txtAccion: TEdit
      Left = 152
      Top = 21
      Width = 49
      Height = 21
      TabOrder = 2
      Visible = False
    end
    object ckComentario: TCheckBox
      Left = 80
      Top = 112
      Width = 113
      Height = 17
      Caption = 'Asocia comentario'
      TabOrder = 3
    end
    object ckActivo: TCheckBox
      Left = 208
      Top = 112
      Width = 97
      Height = 17
      Caption = 'Activo'
      TabOrder = 4
    end
    object txtTipo: TEdit
      Left = 80
      Top = 48
      Width = 233
      Height = 21
      TabOrder = 5
    end
  end
  object GM: TStringAlignGrid
    Left = 7
    Top = 176
    Width = 497
    Height = 297
    ColCount = 4
    DefaultRowHeight = 17
    ScrollBars = ssVertical
    TabOrder = 1
    OnDblClick = btnEditarClick
    ColWidths = (
      -2
      64
      64
      64)
    RowHeights = (
      17
      17
      17
      17
      17)
    Cells = (
      1
      0
      'ID'
      2
      0
      'Tipo'
      3
      0
      'Descripción')
    PropCell = (
      1
      0
      3
      1
      0)
    PropCol = ()
    PropRow = ()
    PropFixedCol = ()
    PropFixedRow = ()
  end
  object btnEditar: TBitBtn
    Left = 152
    Top = 480
    Width = 75
    Height = 25
    Caption = 'Editar'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
    OnClick = btnEditarClick
  end
  object btnNuevo: TBitBtn
    Left = 232
    Top = 480
    Width = 75
    Height = 25
    Caption = 'Nuevo'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 3
    OnClick = btnNuevoClick
  end
  object btnGrabar: TBitBtn
    Left = 312
    Top = 480
    Width = 75
    Height = 25
    Caption = 'Grabar'
    Default = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 4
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
  object btnSalir: TBitBtn
    Left = 395
    Top = 480
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Salir'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 5
    OnClick = btnSalirClick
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
  object QMermas: TQuery
    DatabaseName = 'BDPOS'
    Left = 208
  end
  object QMaximo2: TQuery
    DatabaseName = 'BDPOS'
    Left = 256
  end
  object QDetalles: TQuery
    DatabaseName = 'BDPOS'
    Left = 296
  end
end
