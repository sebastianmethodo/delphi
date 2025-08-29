object CostoUpdate: TCostoUpdate
  Left = 416
  Top = 286
  BorderIcons = []
  BorderStyle = bsDialog
  ClientHeight = 129
  ClientWidth = 326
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
    Top = 0
    Width = 279
    Height = 38
    Alignment = taCenter
    Caption = #191' Desea actualizar los Costos de las Recetas y Sub-Recetas ?'
    Font.Charset = ANSI_CHARSET
    Font.Color = clNavy
    Font.Height = -16
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    ParentFont = False
    Visible = False
    WordWrap = True
  end
  object PROGRESO: TLabel
    Left = 0
    Top = 72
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
  object Label2: TLabel
    Left = 0
    Top = 24
    Width = 317
    Height = 16
    Alignment = taCenter
    Caption = 'Actualizando Costos Recetas y SubRecetas...'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object ok: TBitBtn
    Left = 8
    Top = 0
    Width = 145
    Height = 41
    TabOrder = 0
    Visible = False
    OnClick = okClick
    Kind = bkOK
  end
  object Barra: TProgressBar
    Left = 3
    Top = 96
    Width = 318
    Height = 25
    Step = 1
    TabOrder = 1
  end
  object no: TBitBtn
    Left = 152
    Top = 0
    Width = 145
    Height = 41
    Caption = 'SALIR'
    TabOrder = 2
    Visible = False
    OnClick = noClick
    Kind = bkCancel
  end
  object Q1: TQuery
    DatabaseName = 'bdpos'
    Left = 104
    Top = 8
  end
  object Q2: TQuery
    DatabaseName = 'bdpos'
    Left = 136
    Top = 8
  end
  object Q3: TQuery
    DatabaseName = 'bdpos'
    Left = 168
    Top = 8
  end
  object Q4: TQuery
    DatabaseName = 'bdpos'
    Left = 200
    Top = 8
  end
end
