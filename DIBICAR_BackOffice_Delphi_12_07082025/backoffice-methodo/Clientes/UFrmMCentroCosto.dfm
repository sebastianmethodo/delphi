object FrmMCentroCosto: TFrmMCentroCosto
  Left = 335
  Top = 135
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Administrador de Centro de Costos'
  ClientHeight = 340
  ClientWidth = 382
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  Position = poDesktopCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object sgrid: TDBGrid
    Left = 7
    Top = 51
    Width = 370
    Height = 225
    Hint = 'Haga doble Click para Consulta de Tipos de Convenio'
    DataSource = DataSource1
    Options = [dgTitles, dgIndicator, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ParentShowHint = False
    ReadOnly = True
    ShowHint = True
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = EditarClick
    Columns = <
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'Id_CentroCosto'
        Title.Caption = 'Código Centro'
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'Id_Cliente'
        Title.Caption = 'Código de Cliente  '
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Nombre'
        Title.Caption = 'Nombre Centro de Costo'
        Visible = True
      end>
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 279
    Width = 185
    Height = 55
    Caption = 'Encontrar'
    TabOrder = 1
  end
  object EPatron: TEdit
    Left = 29
    Top = 300
    Width = 145
    Height = 21
    TabOrder = 2
    OnChange = EPatronChange
    OnExit = EPatronExit
    OnKeyDown = EPatronKeyDown
  end
  object GroupBox2: TGroupBox
    Left = 200
    Top = 280
    Width = 177
    Height = 55
    Caption = 'Ordenar Por'
    TabOrder = 3
    object RadioButton1: TRadioButton
      Left = 104
      Top = 22
      Width = 65
      Height = 17
      Hint = 'Haga Click aquí para Ordenar por Nombre de Centro de Costo'
      Caption = 'Nombre'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = RadioButton1Click
    end
    object RadioButton2: TRadioButton
      Left = 32
      Top = 22
      Width = 65
      Height = 17
      Hint = 'Haga Click aquí para Ordenar por Código de Centro de Costo'
      Caption = 'Código'
      Checked = True
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      TabStop = True
      OnClick = RadioButton2Click
    end
  end
  object Panel1: TPanel
    Left = 8
    Top = 0
    Width = 369
    Height = 49
    BevelOuter = bvLowered
    TabOrder = 4
    object Editar: TBitBtn
      Left = 56
      Top = 8
      Width = 33
      Height = 33
      Hint = 'Haga click para Consulta de Centro de Costo'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      TabStop = False
      OnClick = EditarClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333000000
        000033333377777777773333330FFFFFFFF03FF3FF7FF33F3FF700300000FF0F
        00F077F777773F737737E00BFBFB0FFFFFF07773333F7F3333F7E0BFBF000FFF
        F0F077F3337773F3F737E0FBFBFBF0F00FF077F3333FF7F77F37E0BFBF00000B
        0FF077F3337777737337E0FBFBFBFBF0FFF077F33FFFFFF73337E0BF0000000F
        FFF077FF777777733FF7000BFB00B0FF00F07773FF77373377373330000B0FFF
        FFF03337777373333FF7333330B0FFFF00003333373733FF777733330B0FF00F
        0FF03333737F37737F373330B00FFFFF0F033337F77F33337F733309030FFFFF
        00333377737FFFFF773333303300000003333337337777777333}
      NumGlyphs = 2
    end
    object Nuevo: TBitBtn
      Left = 16
      Top = 8
      Width = 33
      Height = 33
      Hint = 'Haga click para Ingresar Centro de Costo'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      TabStop = False
      OnClick = NuevoClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
        5555555FFFFFFFFFF5555550000000000555557777777777F5555550FFFFFFFF
        0555557F5FFFF557F5555550F0000FFF0555557F77775557F5555550FFFFFFFF
        0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
        0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
        0555557F5FFF5557F5555550F000FFFF0555557F77755FF7F5555550FFFFF000
        0555557F5FF5777755555550F00FF0F05555557F77557F7555555550FFFFF005
        5555557FFFFF7755555555500000005555555577777775555555555555555555
        5555555555555555555555555555555555555555555555555555}
      NumGlyphs = 2
    end
  end
  object BtnSalir: TBitBtn
    Left = 328
    Top = 8
    Width = 33
    Height = 33
    Hint = 'Haga click para Salir'
    ModalResult = 2
    ParentShowHint = False
    ShowHint = True
    TabOrder = 5
    TabStop = False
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
  object MainMenu1: TMainMenu
    Left = 208
    Top = 8
    object Menu1: TMenuItem
      Caption = 'Menu'
      OnClick = BtnSalirClick
      object Nuevo1: TMenuItem
        Caption = 'Nuevo'
        OnClick = NuevoClick
      end
      object Editar1: TMenuItem
        Caption = 'Editar'
        OnClick = EditarClick
      end
      object Borrar1: TMenuItem
        Caption = 'Borrar'
      end
      object Ayuda1: TMenuItem
        Caption = 'Ayuda'
        OnClick = Ayuda1Click
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object Salir1: TMenuItem
        Caption = 'Salir'
        OnClick = BtnSalirClick
      end
    end
  end
  object QCentroCosto: TQuery
    DatabaseName = 'BDPos'
    Filtered = True
    FilterOptions = [foCaseInsensitive]
    SQL.Strings = (
      'Select * From Centro_Costo'
      'Where Id_Cliente=:Cod'
      'Order By Id_CentroCosto')
    Left = 144
    Top = 8
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Cod'
        ParamType = ptUnknown
      end>
    object QCentroCostoId_CentroCosto: TIntegerField
      FieldName = 'Id_CentroCosto'
      Origin = 'BDPOS."Centro_Costo.DB".Id_CentroCosto'
    end
    object QCentroCostoId_Cliente: TIntegerField
      FieldName = 'Id_Cliente'
      Origin = 'BDPOS."Centro_Costo.DB".Id_Cliente'
    end
    object QCentroCostoNombre: TStringField
      FieldName = 'Nombre'
      Origin = 'BDPOS."Centro_Costo.DB".Nombre'
      Size = 50
    end
  end
  object DataSource1: TDataSource
    AutoEdit = False
    DataSet = QCentroCosto
    Left = 248
    Top = 8
  end
  object QWork: TQuery
    DatabaseName = 'BDPos'
    FilterOptions = [foCaseInsensitive]
    Left = 176
    Top = 8
  end
end
