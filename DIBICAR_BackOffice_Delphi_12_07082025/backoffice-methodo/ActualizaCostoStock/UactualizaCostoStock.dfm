object frmActualizaCostoStock: TfrmActualizaCostoStock
  Tag = 249
  Left = 316
  Top = 298
  BorderIcons = [biSystemMenu]
  BorderStyle = bsDialog
  Caption = 'Actualizaci'#243'n Costo, Stock, Precio al Inicio de Per'#237'odo'
  ClientHeight = 304
  ClientWidth = 496
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnShow = FormShow
  TextHeight = 13
  object Label1: TLabel
    Left = 8
    Top = 8
    Width = 361
    Height = 16
    Caption = 'Este cambio se aplicar'#225' al inicio del per'#237'odo actual.'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMaroon
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Panel1: TPanel
    Left = 8
    Top = 32
    Width = 481
    Height = 225
    TabOrder = 0
    object Label2: TLabel
      Left = 8
      Top = 8
      Width = 51
      Height = 13
      Caption = 'ID Art'#237'culo'
    end
    object Label3: TLabel
      Left = 96
      Top = 8
      Width = 37
      Height = 13
      Caption = 'Nombre'
    end
    object Label4: TLabel
      Left = 180
      Top = 104
      Width = 99
      Height = 13
      Caption = 'Inicio de Per'#237'odo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lbl_stock: TLabel
      Left = 8
      Top = 130
      Width = 185
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Stock'
    end
    object lbl_compra: TLabel
      Left = 8
      Top = 155
      Width = 185
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Precio Compra'
    end
    object lbl_costo: TLabel
      Left = 8
      Top = 180
      Width = 185
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Costo'
    end
    object Label8: TLabel
      Left = 297
      Top = 104
      Width = 71
      Height = 13
      Caption = 'Actualmente'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label9: TLabel
      Left = 395
      Top = 104
      Width = 61
      Height = 13
      Caption = 'Cambiar a:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGreen
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label10: TLabel
      Left = 8
      Top = 72
      Width = 148
      Height = 13
      Caption = #218'ltimo Cierre de Per'#237'odo: '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGreen
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lbl_ultimocierre: TLabel
      Left = 160
      Top = 72
      Width = 249
      Height = 25
      AutoSize = False
      Caption = 'lbl_ultimocierre'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clTeal
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object txt_id: TEdit
      Left = 8
      Top = 24
      Width = 73
      Height = 21
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGray
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      Text = 'txt_id'
    end
    object txt_nombre: TEdit
      Left = 96
      Top = 24
      Width = 313
      Height = 21
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGray
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      Text = 'txt_nombre'
    end
    object Panel2: TPanel
      Left = 8
      Top = 56
      Width = 401
      Height = 4
      TabOrder = 2
    end
    object txt_stock1: TEdit
      Left = 200
      Top = 128
      Width = 73
      Height = 21
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGray
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      Text = 'txt_stock1'
    end
    object txt_costo1: TEdit
      Left = 200
      Top = 176
      Width = 73
      Height = 21
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGray
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      Text = 'txt_costo1'
    end
    object txt_compra1: TEdit
      Left = 200
      Top = 152
      Width = 73
      Height = 21
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGray
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      Text = 'txt_compra1'
    end
    object txt_stock2: TEdit
      Left = 296
      Top = 128
      Width = 73
      Height = 21
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGray
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 6
      Text = 'txt_stock2'
    end
    object txt_compra2: TEdit
      Left = 296
      Top = 152
      Width = 73
      Height = 21
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGray
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 7
      Text = 'txt_compra2'
    end
    object txt_costo2: TEdit
      Left = 296
      Top = 176
      Width = 73
      Height = 21
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGray
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 8
      Text = 'txt_costo2'
    end
    object txt_stock3: TEdit
      Left = 392
      Top = 128
      Width = 73
      Height = 21
      TabOrder = 9
      Text = 'txt_stock3'
    end
    object txt_compra3: TEdit
      Left = 392
      Top = 152
      Width = 73
      Height = 21
      TabOrder = 10
      Text = 'txt_compra3'
    end
    object txt_costo3: TEdit
      Left = 392
      Top = 176
      Width = 73
      Height = 21
      TabOrder = 11
      Text = 'txt_costo3'
    end
  end
  object btn_aplicar: TButton
    Left = 296
    Top = 264
    Width = 97
    Height = 33
    Caption = 'Aplicar'
    TabOrder = 1
    OnClick = btn_aplicarClick
  end
  object Button2: TButton
    Left = 400
    Top = 264
    Width = 89
    Height = 33
    Caption = 'Cancelar'
    TabOrder = 2
    OnClick = Button2Click
  end
end
