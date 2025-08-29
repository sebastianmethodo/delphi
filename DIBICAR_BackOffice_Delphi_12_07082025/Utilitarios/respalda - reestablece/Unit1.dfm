object Form1: TForm1
  Left = 192
  Top = 108
  Width = 226
  Height = 161
  Caption = 'Aplicacion de Respaldo.'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Button1: TButton
    Left = 67
    Top = 15
    Width = 75
    Height = 25
    Caption = 'Respaldar'
    TabOrder = 0
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 57
    Top = 55
    Width = 97
    Height = 25
    Caption = 'Reestablecer'
    TabOrder = 1
    OnClick = Button2Click
  end
  object Button3: TButton
    Left = 67
    Top = 95
    Width = 75
    Height = 25
    Caption = 'Salir'
    TabOrder = 2
    OnClick = Button3Click
  end
  object ListBox1: TListBox
    Left = 61
    Top = 43
    Width = 81
    Height = 17
    ItemHeight = 13
    TabOrder = 3
    Visible = False
  end
  object OpenDialog1: TOpenDialog
    DefaultExt = '.bck'
    Filter = 'Archivo de Respaldo (*.bck)|*.bck'
    Options = [ofHideReadOnly, ofPathMustExist, ofFileMustExist, ofEnableSizing]
    Left = 53
    Top = 11
  end
  object OpenDialog2: TOpenDialog
    Options = [ofHideReadOnly, ofAllowMultiSelect, ofPathMustExist, ofFileMustExist, ofEnableSizing]
    Left = 93
    Top = 11
  end
  object BackupFile1: TBackupFile
    Version = '5.10'
    BackupMode = bmAll
    CompressionLevel = clMax
    RestoreMode = rmAll
    MaxSize = 0
    SetArchiveFlag = False
    OnError = BackupFile1Error
    RestoreFullPath = False
    SaveFileID = False
    Left = 133
    Top = 11
  end
end
