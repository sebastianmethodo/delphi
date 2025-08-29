object Form1: TForm1
  Left = 192
  Top = 107
  Width = 253
  Height = 350
  Caption = 'Genera Tabla BOLETAS_TMP'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 56
    Top = 8
    Width = 130
    Height = 52
    Caption = 
      'Este procedimiento crea la tabla BOLETAS_TMP basandose en los da' +
      'tos de docto_cliente y tipo_docto.'
    WordWrap = True
  end
  object Label2: TLabel
    Left = 56
    Top = 88
    Width = 145
    Height = 89
    Caption = 
      'Si es un local que  usa Centralizador web, informe al encargado ' +
      'para ajustar los correlativos para que la tabla boleta suba corr' +
      'ectamente.'
    WordWrap = True
  end
  object Label3: TLabel
    Left = 56
    Top = 200
    Width = 145
    Height = 41
    Caption = 'Respalde su base de datos ante cualquier eventualiadad.'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clRed
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    WordWrap = True
  end
  object Boton: TButton
    Left = 32
    Top = 248
    Width = 177
    Height = 41
    Caption = 'Genera Tabla BOLETAS_TMP'
    TabOrder = 0
    OnClick = BotonClick
  end
  object Bar: TProgressBar
    Left = 1
    Top = 302
    Width = 241
    Height = 17
    Min = 0
    Max = 100
    Step = 1
    TabOrder = 1
  end
  object Q1: TQuery
    DatabaseName = 'bdpos'
    Left = 96
    Top = 168
  end
  object Database1: TDatabase
    Connected = True
    DatabaseName = 'bdpos'
    LoginPrompt = False
    SessionName = 'Default'
    Left = 168
    Top = 168
  end
  object Q2: TQuery
    DatabaseName = 'bdpos'
    Left = 56
    Top = 168
  end
  object Q3: TQuery
    DatabaseName = 'bdpos'
    Left = 136
    Top = 168
  end
end
