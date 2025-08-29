object FrmMRanchosDiarios: TFrmMRanchosDiarios
  Left = 368
  Top = 213
  Caption = 'Ranchos Diarios'
  ClientHeight = 360
  ClientWidth = 825
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnShow = FormShow
  TextHeight = 13
  object Panel1: TPanel
    Left = 8
    Top = 8
    Width = 809
    Height = 49
    BevelInner = bvLowered
    BevelOuter = bvNone
    TabOrder = 0
    object BtnSalir: TBitBtn
      Left = 760
      Top = 8
      Width = 33
      Height = 33
      Hint = 'Haga click para Salir'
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
      TabOrder = 0
    end
  end
  object Nuevo: TBitBtn
    Left = 16
    Top = 16
    Width = 35
    Height = 33
    Hint = 'Haga click para Ingresar Per'#237'odo de Atenci'#243'n'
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
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
    OnClick = NuevoClick
  end
  object Editar: TBitBtn
    Left = 56
    Top = 16
    Width = 35
    Height = 33
    Hint = 'Haga click para Consulta de Per'#237'odo de Atenci'#243'n'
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
    ParentShowHint = False
    ShowHint = True
    TabOrder = 2
    OnClick = EditarClick
  end
  object Borrar: TBitBtn
    Left = 95
    Top = 16
    Width = 35
    Height = 33
    Hint = 'Haga click para Borrar Per'#237'odo de Atenci'#243'n'
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000120B0000120B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333000000000
      3333333777777777F3333330F77777703333333733F3F3F73F33330FF0808077
      0333337F37F7F7F37F33330FF0807077033333733737F73F73F330FF77808707
      703337F37F37F37F37F330FF08807807703037F37F37F37F37F700FF08808707
      700377F37337F37F377330FF778078077033373F73F7F3733733330FF0808077
      0333337F37F7F7F37F33330FF08070770333337FF7F7F7FF7F33330000000000
      03333377777777777F33330F888777770333337FFFFFFFFF7F33330000000000
      033333777777777773333333307770333333333337FFF7F33333333330000033
      3333333337777733333333333333333333333333333333333333}
    NumGlyphs = 2
    ParentShowHint = False
    ShowHint = True
    TabOrder = 3
    OnClick = BorrarClick
  end
  object DBGrid1: TDBGrid
    Left = 6
    Top = 62
    Width = 811
    Height = 219
    Hint = 'Haga doble click para Consulta de Perf'#237'l'
    DataSource = DataSource1
    Options = [dgTitles, dgIndicator, dgColumnResize, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ParentShowHint = False
    ReadOnly = True
    ShowHint = True
    TabOrder = 4
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = DBGrid1DblClick
    Columns = <
      item
        Expanded = False
        FieldName = 'ID'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'FECHA'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NOMBRE_DIA'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CANT_PROGRAMADO_HIPO'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CANT_PROGRAMADO_NORMAL'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CANT_CONSUMO_HIPO'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CANT_CONSUMO_NORMAL'
        Visible = True
      end>
  end
  object GroupBox2: TGroupBox
    Left = 6
    Top = 292
    Width = 159
    Height = 48
    Caption = 'Buscar por Nombre'
    TabOrder = 5
    object EPatron: TEdit
      Left = 7
      Top = 17
      Width = 146
      Height = 21
      TabOrder = 0
      OnChange = EPatronChange
    end
  end
  object GroupBox1: TGroupBox
    Left = 166
    Top = 292
    Width = 395
    Height = 48
    Caption = 'Filtro Por'
    TabOrder = 6
    object RadioButton1: TRadioButton
      Left = 10
      Top = 19
      Width = 55
      Height = 17
      Caption = 'C'#243'digo'
      Checked = True
      TabOrder = 0
      TabStop = True
    end
    object RadioButton2: TRadioButton
      Left = 98
      Top = 19
      Width = 63
      Height = 17
      Caption = 'Fecha'
      TabOrder = 1
    end
    object RadioButton3: TRadioButton
      Left = 178
      Top = 19
      Width = 119
      Height = 17
      Caption = 'Nombre Dia'
      TabOrder = 2
    end
  end
  object DataSource1: TDataSource
    DataSet = qSS_Q1
    Left = 412
    Top = 21
  end
  object qSS_Q1: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select * from control_ranchos_diarios order by fecha')
    Left = 152
    Top = 120
    object qSS_Q1ID: TAutoIncField
      FieldName = 'ID'
      ReadOnly = True
    end
    object qSS_Q1FECHA: TDateField
      FieldName = 'FECHA'
    end
    object qSS_Q1NOMBRE_DIA: TStringField
      FieldName = 'NOMBRE_DIA'
      Size = 50
    end
    object qSS_Q1CANT_PROGRAMADO_HIPO: TIntegerField
      FieldName = 'CANT_PROGRAMADO_HIPO'
    end
    object qSS_Q1CANT_PROGRAMADO_NORMAL: TIntegerField
      FieldName = 'CANT_PROGRAMADO_NORMAL'
    end
    object qSS_Q1CANT_CONSUMO_HIPO: TIntegerField
      FieldName = 'CANT_CONSUMO_HIPO'
    end
    object qSS_Q1CANT_CONSUMO_NORMAL: TBCDField
      FieldName = 'CANT_CONSUMO_NORMAL'
      Precision = 12
      Size = 2
    end
  end
end
