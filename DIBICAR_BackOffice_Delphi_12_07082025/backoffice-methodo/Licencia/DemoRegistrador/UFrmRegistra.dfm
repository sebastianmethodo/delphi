object FrmRegistra: TFrmRegistra
  Left = 333
  Top = 213
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Programa para Calcular la LLave de Cliente(Registraci'#243'n)'
  ClientHeight = 302
  ClientWidth = 428
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label2: TLabel
    Left = 16
    Top = 19
    Width = 65
    Height = 13
    Caption = 'Organizaci'#243'n:'
  end
  object Label5: TLabel
    Left = 16
    Top = 167
    Width = 91
    Height = 13
    Caption = 'LLave o Password:'
  end
  object Label1: TLabel
    Left = 16
    Top = 68
    Width = 242
    Height = 13
    Caption = 'N'#250'mero ProductId de Windows de la Organizaci'#243'n:'
  end
  object Label3: TLabel
    Left = 16
    Top = 116
    Width = 205
    Height = 13
    Caption = 'N'#250'mero Serial de Disco Duro Organizaci'#243'n:'
  end
  object BotonGenLLave: TButton
    Left = 304
    Top = 181
    Width = 113
    Height = 25
    Caption = 'G&enerar LLave'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
    OnClick = BotonGenLLaveClick
  end
  object BotonSave: TButton
    Left = 160
    Top = 216
    Width = 105
    Height = 27
    Hint = 'Guarda Datos a Archivo'
    Caption = '&Guardar Datos'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 5
    OnClick = BotonSaveClick
  end
  object BotonSalir: TButton
    Left = 152
    Top = 272
    Width = 121
    Height = 27
    Cancel = True
    Caption = '&Salir a Windows'
    Default = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 6
    OnClick = BotonSalirClick
  end
  object Edit4: TEdit
    Left = 14
    Top = 182
    Width = 279
    Height = 21
    ReadOnly = True
    TabOrder = 3
  end
  object Edit2: TEdit
    Left = 14
    Top = 84
    Width = 279
    Height = 21
    CharCase = ecUpperCase
    TabOrder = 1
  end
  object Edit1: TEdit
    Left = 14
    Top = 36
    Width = 279
    Height = 21
    CharCase = ecUpperCase
    TabOrder = 0
  end
  object Edit3: TEdit
    Left = 14
    Top = 132
    Width = 279
    Height = 21
    CharCase = ecUpperCase
    TabOrder = 2
  end
  object BotonCargar: TButton
    Left = 296
    Top = 32
    Width = 129
    Height = 25
    Caption = 'Cargar Archivo de Texto'
    TabOrder = 7
    OnClick = BotonCargarClick
  end
  object OpenDialog: TOpenDialog
    DefaultExt = '*.txt'
    Left = 344
    Top = 120
  end
end
