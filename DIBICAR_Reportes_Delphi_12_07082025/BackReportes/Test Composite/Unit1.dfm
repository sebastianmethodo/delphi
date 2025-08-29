object Form1: TForm1
  Left = 192
  Top = 116
  Width = 928
  Height = 480
  Caption = 'Form1'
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
    Left = 56
    Top = 232
    Width = 137
    Height = 33
    Caption = 'Button1'
    TabOrder = 0
  end
  object Button2: TButton
    Left = 256
    Top = 232
    Width = 153
    Height = 33
    Caption = 'Button2'
    TabOrder = 1
    OnClick = Button2Click
  end
  object QRCompositeReport1: TQRCompositeReport
    Options = []
    PrinterSettings.Copies = 1
    PrinterSettings.OutputBin = Auto
    PrinterSettings.Duplex = False
    PrinterSettings.FirstPage = 0
    PrinterSettings.LastPage = 0
    PrinterSettings.UseStandardprinter = False
    PrinterSettings.UseCustomBinCode = False
    PrinterSettings.CustomBinCode = 0
    PrinterSettings.ExtendedDuplex = 0
    PrinterSettings.UseCustomPaperCode = False
    PrinterSettings.CustomPaperCode = 0
    PrinterSettings.PrintMetaFile = False
    PrinterSettings.PrintQuality = 0
    PrinterSettings.Collate = 0
    PrinterSettings.ColorOption = 0
    PrinterSettings.Orientation = poPortrait
    PrinterSettings.PaperSize = Letter
    Left = 176
    Top = 88
  end
  object Database1: TDatabase
    AliasName = 'BDPOS'
    DatabaseName = 'bdpos'
    LoginPrompt = False
    Params.Strings = (
      'USER=ODBC@localhost'
      'PASSWORD=zeus532meth')
    SessionName = 'Default'
    Left = 120
    Top = 32
  end
end
