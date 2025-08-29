object FrmAcepta: TFrmAcepta
  Left = 528
  Top = 230
  Caption = 'FrmAcepta'
  ClientHeight = 480
  ClientWidth = 1134
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Image1: TImage
    Left = 584
    Top = 24
    Width = 497
    Height = 229
  end
  object Memo1: TMemo
    Left = 16
    Top = 24
    Width = 529
    Height = 329
    TabOrder = 0
  end
  object Txt_IdMesa: TEdit
    Left = 16
    Top = 360
    Width = 121
    Height = 21
    TabOrder = 1
    Text = 'Txt_IdMesa'
  end
  object btn_imprime: TButton
    Left = 800
    Top = 358
    Width = 105
    Height = 25
    Caption = 'imprimir'
    TabOrder = 2
    Visible = False
    OnClick = btn_imprimeClick
  end
  object btn_separar: TButton
    Left = 8
    Top = 447
    Width = 75
    Height = 25
    Caption = 'separar'
    TabOrder = 3
    OnClick = btn_separarClick
  end
  object Txt_TipoDocto: TEdit
    Left = 16
    Top = 384
    Width = 121
    Height = 21
    TabOrder = 4
    Text = 'Txt_TipoDocto'
  end
  object Txt_Folio: TEdit
    Left = 152
    Top = 360
    Width = 121
    Height = 21
    TabOrder = 5
    Text = 'Txt_Folio'
  end
  object Txt_Vuelta: TEdit
    Left = 152
    Top = 384
    Width = 121
    Height = 21
    TabOrder = 6
    Text = 'Txt_Vuelta'
  end
  object Txt_RutPrinter: TEdit
    Left = 288
    Top = 360
    Width = 121
    Height = 21
    TabOrder = 7
    Text = 'Txt_RutPrinter'
    Visible = False
  end
  object Txt_GuiaSDX: TEdit
    Left = 288
    Top = 387
    Width = 121
    Height = 21
    TabOrder = 8
    Text = 'Txt_GuiaSDX'
  end
  object codigo: TBarcode2D_PDF417
    Image = Image1
    Stretch = True
    EccLevel = elEcc_Auto
    Left = 1032
    Top = 360
  end
end
