object FrmSelecPrivilegio: TFrmSelecPrivilegio
  Left = 343
  Top = 208
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Selecci'#243'n de Privilegios'
  ClientHeight = 230
  ClientWidth = 627
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnActivate = FormActivate
  TextHeight = 13
  object Lista: TCheckListBox
    Left = 8
    Top = 8
    Width = 485
    Height = 171
    ItemHeight = 17
    TabOrder = 0
    OnClickCheck = ListaClickCheck
  end
  object BAcepta: TButton
    Left = 427
    Top = 192
    Width = 89
    Height = 25
    Caption = '&Aceptar'
    TabOrder = 1
    OnClick = BAceptaClick
  end
  object BCancela: TButton
    Left = 523
    Top = 192
    Width = 89
    Height = 25
    Caption = '&Cancelar'
    TabOrder = 2
    OnClick = BCancelaClick
  end
  object Gp: TGroupBox
    Left = 499
    Top = 120
    Width = 113
    Height = 59
    Caption = 'Seleccionados'
    TabOrder = 3
    object Dato: TLabel
      Left = 38
      Top = 25
      Width = 36
      Height = 13
      Caption = '0 de 15'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
  end
  object BAll: TButton
    Left = 499
    Top = 56
    Width = 113
    Height = 25
    Caption = '&Seleccionar Todo'
    TabOrder = 4
    OnClick = BAllClick
  end
  object BUnAll: TButton
    Left = 499
    Top = 88
    Width = 113
    Height = 25
    Caption = '&DeSeleccionar Todo'
    TabOrder = 5
    OnClick = BUnAllClick
  end
  object DBImage1: TDBImage
    Left = 500
    Top = 8
    Width = 64
    Height = 41
    DataField = 'Logo'
    DataSource = MainForm.DataSource1
    Enabled = False
    Stretch = True
    TabOrder = 6
  end
end
