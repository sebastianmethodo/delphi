object frmDetmovarthist: TfrmDetmovarthist
  Left = 391
  Top = 155
  BorderIcons = [biMinimize]
  BorderStyle = bsDialog
  Caption = 'Respaldo Historico Detmovart 1.1'
  ClientHeight = 321
  ClientWidth = 271
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMinimized
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 16
    Top = 8
    Width = 230
    Height = 16
    Caption = 'Mover movimientos desde el día:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label2: TLabel
    Left = 16
    Top = 68
    Width = 171
    Height = 16
    Caption = 'a la tabla detmovart_hist'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label3: TLabel
    Left = 16
    Top = 112
    Width = 227
    Height = 13
    Caption = 'La tabla detmovart_hist será creada si no existe.'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object progreso: TLabel
    Left = 3
    Top = 282
    Width = 41
    Height = 13
    Caption = 'progreso'
  end
  object Label4: TLabel
    Left = 120
    Top = 132
    Width = 145
    Height = 41
    AutoSize = False
    Caption = 
      'Traspasa registros uno a uno. Muestra avances en Barra de progre' +
      'so. Lento'
    WordWrap = True
  end
  object Label5: TLabel
    Left = 118
    Top = 188
    Width = 145
    Height = 41
    AutoSize = False
    Caption = 
      'Traspasa registros en bloques. No muestra avances en Barra de pr' +
      'ogreso. Rapido.'
    WordWrap = True
  end
  object Label6: TLabel
    Left = 30
    Top = 224
    Width = 71
    Height = 13
    Caption = '(recomendado)'
  end
  object tiempo: TLabel
    Left = 3
    Top = 270
    Width = 37
    Height = 13
    Caption = 'tiempo: '
  end
  object Label7: TLabel
    Left = 160
    Top = 36
    Width = 72
    Height = 16
    Caption = 'para atras'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object btn_modo1: TButton
    Left = 16
    Top = 136
    Width = 97
    Height = 33
    Caption = 'Iniciar Modo 1'
    TabOrder = 0
    OnClick = btn_modo1Click
  end
  object Fecha: TDateTimePicker
    Left = 16
    Top = 32
    Width = 137
    Height = 25
    CalAlignment = dtaLeft
    Date = 38853.8156034722
    Time = 38853.8156034722
    DateFormat = dfShort
    DateMode = dmComboBox
    Kind = dtkDate
    ParseInput = False
    TabOrder = 1
  end
  object Bar: TProgressBar
    Left = 3
    Top = 297
    Width = 265
    Height = 17
    Min = 0
    Max = 100
    Step = 13
    TabOrder = 2
  end
  object Button2: TButton
    Left = 168
    Top = 240
    Width = 97
    Height = 33
    Caption = 'Salir'
    TabOrder = 3
    OnClick = Button2Click
  end
  object btn_modo2: TButton
    Left = 16
    Top = 192
    Width = 97
    Height = 33
    Caption = 'Iniciar Modo 2'
    TabOrder = 4
    OnClick = btn_modo2Click
  end
  object Q1: TQuery
    DatabaseName = 'bdpos'
    Left = 16
    Top = 96
  end
  object Q2: TQuery
    DatabaseName = 'bdpos'
    Left = 56
    Top = 96
  end
  object bdpos: TDatabase
    DatabaseName = 'bdpos'
    LoginPrompt = False
    SessionName = 'Default'
    Left = 8
    Top = 176
  end
  object Timer1: TTimer
    OnTimer = Timer1Timer
    Left = 232
    Top = 64
  end
end
