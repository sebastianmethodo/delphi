object CostoUpdate: TCostoUpdate
  Left = 213
  Top = 195
  BorderIcons = []
  BorderStyle = bsDialog
  ClientHeight = 176
  ClientWidth = 315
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
  object Label1: TLabel
    Left = 8
    Top = 16
    Width = 297
    Height = 49
    Alignment = taCenter
    Caption = '¿ Desea actualizar los Costos de las Recetas y Sub-Recetas ?'
    Font.Charset = ANSI_CHARSET
    Font.Color = clNavy
    Font.Height = -16
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    ParentFont = False
    WordWrap = True
  end
  object PROGRESO: TLabel
    Left = 8
    Top = 128
    Width = 70
    Height = 13
    Caption = 'PROGRESO'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMaroon
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object ok: TBitBtn
    Left = 8
    Top = 72
    Width = 145
    Height = 41
    TabOrder = 0
    OnClick = okClick
    Kind = bkOK
  end
  object Barra: TProgressBar
    Left = 11
    Top = 144
    Width = 291
    Height = 25
    Min = 0
    Max = 100
    Step = 1
    TabOrder = 1
  end
  object no: TBitBtn
    Left = 160
    Top = 72
    Width = 145
    Height = 41
    Caption = 'SALIR'
    TabOrder = 2
    OnClick = noClick
    Kind = bkCancel
  end
  object Q1: TQuery
    DatabaseName = 'bdpos'
    Left = 104
    Top = 96
  end
  object Q2: TQuery
    DatabaseName = 'bdpos'
    Left = 136
    Top = 96
  end
  object Q3: TQuery
    DatabaseName = 'bdpos'
    Left = 168
    Top = 96
  end
  object Q4: TQuery
    DatabaseName = 'bdpos'
    Left = 200
    Top = 96
  end
end
