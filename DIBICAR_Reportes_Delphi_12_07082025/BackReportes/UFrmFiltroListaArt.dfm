object FrmFiltroListaArt: TFrmFiltroListaArt
  Left = 282
  Top = 191
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Filtro Listado Articulos'
  ClientHeight = 244
  ClientWidth = 408
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  TextHeight = 13
  object Button1: TButton
    Left = 83
    Top = 180
    Width = 81
    Height = 35
    Caption = 'Generar'
    TabOrder = 0
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 224
    Top = 180
    Width = 81
    Height = 35
    Caption = 'Salir'
    TabOrder = 1
    OnClick = Button2Click
  end
  object Panel3: TPanel
    Left = 3
    Top = 7
    Width = 401
    Height = 90
    BevelInner = bvLowered
    TabOrder = 2
    object Label1: TLabel
      Left = 24
      Top = 24
      Width = 179
      Height = 13
      Caption = 'Seleccione el orden del reporte'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object rdb_alfabetico: TRadioButton
      Left = 80
      Top = 56
      Width = 97
      Height = 17
      Caption = 'Alfabetico'
      Checked = True
      TabOrder = 0
      TabStop = True
    end
    object rdb_codigo: TRadioButton
      Left = 240
      Top = 56
      Width = 89
      Height = 17
      Caption = 'C'#243'digo'
      TabOrder = 1
    end
  end
  object Panel5: TPanel
    Left = 3
    Top = 103
    Width = 401
    Height = 65
    BevelInner = bvLowered
    TabOrder = 3
    object chk_excel: TCheckBox
      Left = 9
      Top = 24
      Width = 128
      Height = 17
      Caption = 'Exportar a Excel'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 227
    Width = 408
    Height = 17
    Panels = <>
    SimplePanel = True
    SizeGrip = False
    ExplicitTop = 223
    ExplicitWidth = 406
  end
  object qSS: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 352
    Top = 173
  end
  object Excel: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 368
    Top = 119
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 323
    Top = 116
  end
end
