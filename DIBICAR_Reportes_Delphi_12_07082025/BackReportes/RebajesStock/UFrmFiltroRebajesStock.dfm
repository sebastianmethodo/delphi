object FrmFiltroRebajesStock: TFrmFiltroRebajesStock
  Left = 361
  Top = 152
  Width = 480
  Height = 469
  Caption = 'Filtros Rebajes v/s Stock'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Button1: TButton
    Left = 112
    Top = 344
    Width = 89
    Height = 33
    Caption = 'Procesar'
    TabOrder = 0
  end
  object Button2: TButton
    Left = 264
    Top = 344
    Width = 89
    Height = 33
    Caption = 'Salir'
    TabOrder = 1
    OnClick = Button2Click
  end
end
