object FrmAccion: TFrmAccion
  Left = 363
  Top = 216
  Width = 322
  Height = 233
  Caption = 'Producci'#243'n Art'#237'culos Elaborados'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 8
    Top = 8
    Width = 297
    Height = 145
    Caption = 'Acci'#243'n a Realizar'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    object RdEdita: TRadioButton
      Left = 24
      Top = 32
      Width = 177
      Height = 17
      Caption = 'Editar Producci'#243'n'
      TabOrder = 0
    end
    object RdRinde: TRadioButton
      Left = 24
      Top = 72
      Width = 217
      Height = 17
      Caption = 'Ajustar Rendimiento'
      TabOrder = 1
    end
    object RdImprime: TRadioButton
      Left = 24
      Top = 112
      Width = 265
      Height = 17
      Caption = 'Imprimir Hoja de Rendimiento'
      TabOrder = 2
    end
  end
  object Button1: TButton
    Left = 48
    Top = 160
    Width = 97
    Height = 33
    Caption = 'Aceptar'
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 176
    Top = 160
    Width = 97
    Height = 33
    Caption = 'Cancelar'
    TabOrder = 2
    OnClick = Button2Click
  end
end
