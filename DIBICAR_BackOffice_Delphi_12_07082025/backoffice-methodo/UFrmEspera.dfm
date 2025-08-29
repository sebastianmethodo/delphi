object FrmEspera: TFrmEspera
  Left = 438
  Top = 295
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Espere por Favor..............'
  ClientHeight = 40
  ClientWidth = 301
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 1
    Top = 1
    Width = 300
    Height = 39
    BevelInner = bvLowered
    TabOrder = 0
    object Barra: TProgressBar
      Left = 5
      Top = 8
      Width = 289
      Height = 25
      Min = 0
      Max = 1000
      TabOrder = 0
    end
  end
end
