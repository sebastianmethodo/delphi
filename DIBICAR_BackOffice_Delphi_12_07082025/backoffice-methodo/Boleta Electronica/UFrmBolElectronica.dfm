object FrmBolElectronica: TFrmBolElectronica
  Left = 192
  Top = 116
  Caption = 'Test Boleta Electronica v2'
  ClientHeight = 476
  ClientWidth = 1370
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  TextHeight = 13
  object Image1: TImage
    Left = 632
    Top = 48
    Width = 497
    Height = 329
  end
  object Button1: TButton
    Left = 96
    Top = 368
    Width = 121
    Height = 33
    Caption = 'Test'
    TabOrder = 0
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 320
    Top = 368
    Width = 121
    Height = 33
    Caption = 'Terminar'
    TabOrder = 1
    OnClick = Button2Click
  end
  object Memo1: TMemo
    Left = 48
    Top = 40
    Width = 497
    Height = 297
    TabOrder = 2
  end
  object Txt_RutEmpresa: TEdit
    Left = 1160
    Top = 88
    Width = 121
    Height = 21
    TabOrder = 3
  end
  object Txt_DVEmpresa: TEdit
    Left = 1160
    Top = 120
    Width = 121
    Height = 21
    TabOrder = 4
  end
  object Txt_TipoDocto: TEdit
    Left = 1160
    Top = 152
    Width = 121
    Height = 21
    TabOrder = 5
  end
  object Txt_Folio: TEdit
    Left = 1160
    Top = 184
    Width = 121
    Height = 21
    TabOrder = 6
  end
  object Txt_Fecha: TEdit
    Left = 1160
    Top = 216
    Width = 121
    Height = 21
    TabOrder = 7
  end
  object Txt_Total: TEdit
    Left = 1160
    Top = 248
    Width = 121
    Height = 21
    TabOrder = 8
  end
  object Txt_NombreEmpresa: TEdit
    Left = 1160
    Top = 280
    Width = 121
    Height = 21
    TabOrder = 9
  end
  object Txt_RutCliente: TEdit
    Left = 1160
    Top = 312
    Width = 121
    Height = 21
    TabOrder = 10
  end
  object Txt_DVCliente: TEdit
    Left = 1160
    Top = 344
    Width = 121
    Height = 21
    TabOrder = 11
  end
  object Txt_NombreCliente: TEdit
    Left = 1160
    Top = 376
    Width = 121
    Height = 21
    TabOrder = 12
  end
  object Txt_IdMesa: TEdit
    Left = 1160
    Top = 424
    Width = 121
    Height = 21
    TabOrder = 13
  end
  object Txt_GeneraTxt: TEdit
    Left = 1056
    Top = 400
    Width = 73
    Height = 21
    TabOrder = 14
  end
  object Txt_NotaCredito: TEdit
    Left = 968
    Top = 400
    Width = 73
    Height = 21
    TabOrder = 15
  end
  object codigo: TpsBarcode
    Left = 640
    Top = 56
    Width = 481
    Height = 309
    BackgroundColor = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -21
    Font.Name = 'Arial'
    Font.Style = []
    BarcodeSymbology = bcEan13
    LinesColor = clBlack
    BarCode = '9771210107001'
    CaptionUpper.Visible = True
    CaptionUpper.Font.Charset = DEFAULT_CHARSET
    CaptionUpper.Font.Color = clWindowText
    CaptionUpper.Font.Height = -13
    CaptionUpper.Font.Name = 'Arial'
    CaptionUpper.Font.Style = []
    CaptionUpper.AutoSize = True
    CaptionUpper.Alignment = taLeftJustify
    CaptionUpper.AutoCaption = False
    CaptionUpper.MaxHeight = 25
    CaptionUpper.ParentFont = False
    CaptionUpper.LineSpacing = 0
    CaptionUpper.BgColor = clNone
    CaptionBottom.Visible = True
    CaptionBottom.Font.Charset = DEFAULT_CHARSET
    CaptionBottom.Font.Color = clWindowText
    CaptionBottom.Font.Height = -13
    CaptionBottom.Font.Name = 'Arial'
    CaptionBottom.Font.Style = []
    CaptionBottom.AutoSize = True
    CaptionBottom.Alignment = taLeftJustify
    CaptionBottom.AutoCaption = False
    CaptionBottom.MaxHeight = 25
    CaptionBottom.ParentFont = False
    CaptionBottom.LineSpacing = 0
    CaptionBottom.BgColor = clNone
    CaptionHuman.Visible = True
    CaptionHuman.Font.Charset = DEFAULT_CHARSET
    CaptionHuman.Font.Color = clWindowText
    CaptionHuman.Font.Height = -13
    CaptionHuman.Font.Name = 'Arial'
    CaptionHuman.Font.Style = []
    CaptionHuman.AutoSize = True
    CaptionHuman.Alignment = taLeftJustify
    CaptionHuman.AutoCaption = False
    CaptionHuman.MaxHeight = 25
    CaptionHuman.ParentFont = False
    CaptionHuman.LineSpacing = 0
    CaptionHuman.BgColor = clNone
    Params.GS1.FNC1InputType = gs1Separators
    Params.GS1.FNC1Type = fnc1None
    Params.PDF417.Mode = psPDF417Alphanumeric
    Params.PDF417.SecurityLevel = psPDF417AutoEC
    Params.PDF417.FileSize = 0
    Params.PDF417.Kind = pkStandard
    Params.PDF417.Checksum = 0
    Params.PDF417.UseMacro = False
    Params.DataMatrix.Encoding = dmeAutomatic
    Params.DataMatrix.Version = psDMAutomatic
    Params.QRCode.EccLevel = QrEccLevelM
    Params.QRCode.Mode = QrAutomatic
    Params.QRCode.MicroQR = False
    Params.QRCode.Version = 0
    Params.QRCode.Mask = 0
    Params.QRCode.Checksum = 0
    Options = [boTransparent, boSecurity, boStartStopLines, boAddOnUp, boEnableEditor, boAutoSize, boAutoHint, boAutoCheckDigit, boEditorAfterCreate]
    ErrorInfo.Mode = emDrawErrorString
  end
end
