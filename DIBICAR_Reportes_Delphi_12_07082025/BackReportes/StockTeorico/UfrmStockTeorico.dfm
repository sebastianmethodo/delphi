object FrmStockTeorico: TFrmStockTeorico
  Left = 414
  Top = 303
  Caption = 'FrmStockTeorico'
  ClientHeight = 92
  ClientWidth = 312
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object lblperiodo: TLabel
    Left = 24
    Top = 8
    Width = 54
    Height = 13
    Caption = 'Periodo N'#186':'
  end
  object Label1: TLabel
    Left = 24
    Top = 40
    Width = 37
    Height = 13
    Caption = 'Desde: '
  end
  object lblDesde: TLabel
    Left = 72
    Top = 40
    Width = 45
    Height = 13
    Caption = 'Desde: '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lblHasta: TLabel
    Left = 184
    Top = 40
    Width = 45
    Height = 13
    Caption = 'Desde: '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label3: TLabel
    Left = 136
    Top = 40
    Width = 31
    Height = 13
    Caption = 'Hasta:'
  end
  object BitBtn1: TBitBtn
    Left = 72
    Top = 64
    Width = 75
    Height = 25
    Caption = '&Aceptar'
    TabOrder = 0
    OnClick = BitBtn1Click
  end
  object BitBtn2: TBitBtn
    Left = 152
    Top = 64
    Width = 75
    Height = 25
    Caption = '&Cancelar'
    TabOrder = 1
  end
  object cbPeriodo: TComboBox
    Left = 96
    Top = 8
    Width = 49
    Height = 21
    Style = csDropDownList
    TabOrder = 2
  end
end
