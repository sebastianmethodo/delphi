object FrmProdVerIngreFalta: TFrmProdVerIngreFalta
  Left = 368
  Top = 213
  Caption = 'Produccion - Ingredientes Faltantes'
  ClientHeight = 360
  ClientWidth = 825
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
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
  object Editar: TBitBtn
    Left = 24
    Top = 16
    Width = 35
    Height = 33
    Hint = 'Generar Nota de Pedido'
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
    TabOrder = 1
    OnClick = EditarClick
  end
  object DBGrid1: TDBGrid
    Left = 6
    Top = 62
    Width = 811
    Height = 290
    Hint = 'Haga doble click para Consulta de Perf'#237'l'
    DataSource = DataSource1
    Options = [dgTitles, dgIndicator, dgColumnResize, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ParentShowHint = False
    ReadOnly = True
    ShowHint = True
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'codart'
        Title.Caption = 'COD.ART'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'nombreart'
        Title.Caption = 'NOMBRE'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'cantidadfalta'
        Title.Caption = 'CANTIDAD'
        Visible = True
      end>
  end
  object DataSource1: TDataSource
    DataSet = MemIngreFalta
    Left = 412
    Top = 21
  end
  object MemIngreFalta: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 96
    Top = 144
    object MemIngreFaltacodart: TIntegerField
      FieldName = 'codart'
    end
    object MemIngreFaltanombreart: TStringField
      FieldName = 'nombreart'
      Size = 100
    end
    object MemIngreFaltacantidadfalta: TFloatField
      FieldName = 'cantidadfalta'
    end
    object MemIngreFaltaUnidad: TStringField
      FieldName = 'Unidad'
      Size = 40
    end
  end
end
