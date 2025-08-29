object formMain: TformMain
  Left = 223
  Top = 119
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Huella Digital'
  ClientHeight = 413
  ClientWidth = 673
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenu
  OldCreateOrder = False
  Position = poDesktopCenter
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Bevel1: TBevel
    Left = 8
    Top = 0
    Width = 404
    Height = 404
  end
  object image: TImage
    Left = 10
    Top = 2
    Width = 407
    Height = 399
    Stretch = True
  end
  object Lbl_Fecha: TLabel
    Left = 520
    Top = 280
    Width = 50
    Height = 13
    Caption = 'Lbl_Fecha'
    Visible = False
  end
  object Label1: TLabel
    Left = 424
    Top = 8
    Width = 210
    Height = 26
    Caption = 'Favor, coloque el dedo indice en el lecto de huella digital'
    WordWrap = True
  end
  object memoLog: TMemo
    Left = 7
    Top = 408
    Width = 498
    Height = 105
    ReadOnly = True
    ScrollBars = ssVertical
    TabOrder = 0
    Visible = False
  end
  object btEnroll: TButton
    Left = 424
    Top = 64
    Width = 97
    Height = 33
    Caption = 'Enrolar'
    Enabled = False
    TabOrder = 1
    OnClick = btEnrollClick
  end
  object btVerify: TButton
    Left = 423
    Top = 184
    Width = 81
    Height = 25
    Caption = 'Verify'
    Enabled = False
    TabOrder = 2
    Visible = False
    OnClick = btVerifyClick
  end
  object btIdentify: TButton
    Left = 423
    Top = 216
    Width = 81
    Height = 25
    Caption = 'Identify'
    Enabled = False
    TabOrder = 3
    Visible = False
    OnClick = btIdentifyClick
  end
  object btClearDB: TButton
    Left = 423
    Top = 296
    Width = 81
    Height = 25
    Caption = 'Clear database'
    TabOrder = 5
    Visible = False
    OnClick = btClearDBClick
  end
  object btClearLog: TButton
    Left = 423
    Top = 328
    Width = 81
    Height = 25
    Caption = 'Clear log'
    TabOrder = 6
    Visible = False
    OnClick = btClearLogClick
  end
  object ckBoxAutoIdentify: TCheckBox
    Left = 424
    Top = 360
    Width = 81
    Height = 17
    Caption = 'Auto identify'
    TabOrder = 7
    Visible = False
  end
  object ckAutoExtract: TCheckBox
    Left = 423
    Top = 384
    Width = 81
    Height = 17
    Caption = 'Auto Extract'
    Checked = True
    State = cbChecked
    TabOrder = 8
    Visible = False
  end
  object btExtract: TButton
    Left = 423
    Top = 248
    Width = 81
    Height = 25
    Caption = 'Extract template'
    Enabled = False
    TabOrder = 4
    Visible = False
    OnClick = btExtractClick
  end
  object Edit1: TEdit
    Left = 520
    Top = 256
    Width = 81
    Height = 21
    TabOrder = 9
    Visible = False
  end
  object Button1: TButton
    Left = 552
    Top = 64
    Width = 97
    Height = 33
    Caption = 'Cancelar'
    TabOrder = 10
    OnClick = Button1Click
  end
  object Txt_IdOp: TEdit
    Left = 424
    Top = 120
    Width = 81
    Height = 21
    TabOrder = 11
    Visible = False
  end
  object MainMenu: TMainMenu
    Left = 552
    Top = 224
    object mnImage: TMenuItem
      Caption = '&Image'
      Visible = False
      object mnImageSave: TMenuItem
        Caption = '&Save...'
        ShortCut = 16467
        OnClick = mnImageSaveClick
      end
      object mnImageLoad: TMenuItem
        Caption = '&Load...'
        ShortCut = 16460
        OnClick = mnImageLoadClick
      end
    end
    object mnOptions: TMenuItem
      Caption = '&Options...'
      ShortCut = 16463
      Visible = False
      OnClick = mnOptionsClick
    end
    object mnVersion: TMenuItem
      Caption = '&Version'
      Visible = False
      OnClick = mnVersionClick
    end
  end
  object OpenPictureDialog: TOpenPictureDialog
    Left = 512
    Top = 384
  end
  object SavePictureDialog: TSavePictureDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 544
    Top = 384
  end
  object Query1: TQuery
    DatabaseName = 'bdpos'
    Left = 520
    Top = 224
  end
end
