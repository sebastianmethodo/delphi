object FrmFiltroProductoOrigen: TFrmFiltroProductoOrigen
  Left = 198
  Top = 108
  BorderStyle = bsDialog
  Caption = 'Productos Vendidos con Asociaci'#243'n de Origenes'
  ClientHeight = 429
  ClientWidth = 431
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Button1: TButton
    Left = 64
    Top = 362
    Width = 105
    Height = 33
    Caption = 'Procesar'
    TabOrder = 0
    OnClick = Button1Click
  end
  object RadioGroup1: TRadioGroup
    Left = 8
    Top = 8
    Width = 417
    Height = 70
    TabOrder = 1
  end
  object chk_familia: TCheckBox
    Left = 24
    Top = 32
    Width = 113
    Height = 17
    Caption = 'Familia'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
  end
  object cbx_Familia: TDBLookupComboBox
    Left = 147
    Top = 28
    Width = 262
    Height = 21
    KeyField = 'id_familia'
    ListField = 'descripcion'
    ListSource = DataSource4
    TabOrder = 3
  end
  object RadioGroup2: TRadioGroup
    Left = 8
    Top = 296
    Width = 417
    Height = 57
    Caption = 'Ordenar por'
    TabOrder = 4
  end
  object rb_producto: TRadioButton
    Left = 304
    Top = 322
    Width = 97
    Height = 17
    Caption = 'Producto'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 5
  end
  object rb_Origen: TRadioButton
    Left = 24
    Top = 317
    Width = 81
    Height = 25
    Caption = 'Origen'
    Checked = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 6
    TabStop = True
  end
  object RadioGroup3: TRadioGroup
    Left = 8
    Top = 80
    Width = 417
    Height = 73
    TabOrder = 7
  end
  object chk_producto: TCheckBox
    Left = 24
    Top = 112
    Width = 113
    Height = 17
    Caption = 'Producto'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 8
  end
  object cbx_producto: TDBLookupComboBox
    Left = 147
    Top = 108
    Width = 262
    Height = 21
    KeyField = 'id_producto'
    ListField = 'descripcion'
    ListSource = DataSource5
    TabOrder = 9
  end
  object Button2: TButton
    Left = 240
    Top = 362
    Width = 105
    Height = 33
    Caption = 'Cancelar'
    TabOrder = 10
    OnClick = Button2Click
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 160
    Width = 417
    Height = 57
    Caption = 'Opciones'
    TabOrder = 11
    object chk_vendido: TCheckBox
      Left = 16
      Top = 24
      Width = 185
      Height = 17
      Caption = 'S'#243'lo Productos Vendidos'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      State = cbChecked
      TabOrder = 0
    end
  end
  object GroupBox2: TGroupBox
    Left = 8
    Top = 224
    Width = 417
    Height = 65
    Caption = 'Informaci'#243'n'
    TabOrder = 12
    object rb_historica: TRadioButton
      Left = 296
      Top = 24
      Width = 105
      Height = 17
      Caption = 'Hist'#243'rica'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object rb_online: TRadioButton
      Left = 16
      Top = 24
      Width = 89
      Height = 17
      Caption = 'En L'#237'nea'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      TabStop = True
    end
  end
  object Bar: TProgressBar
    Left = 3
    Top = 408
    Width = 421
    Height = 17
    Step = 1
    TabOrder = 13
  end
  object Q1: TQuery
    DatabaseName = 'bdpos'
    Left = 152
    Top = 272
  end
  object DataSource1: TDataSource
    DataSet = Q1
    Left = 120
    Top = 272
  end
  object DataSource2: TDataSource
    DataSet = Q2
    Left = 112
    Top = 304
  end
  object Q2: TQuery
    DatabaseName = 'bdpos'
    Left = 144
    Top = 304
  end
  object DataSource3: TDataSource
    DataSet = Q3
    Left = 176
    Top = 304
  end
  object Q3: TQuery
    DatabaseName = 'bdpos'
    Left = 184
    Top = 272
  end
  object DataSource4: TDataSource
    DataSet = Qfam
    Left = 88
    Top = 40
  end
  object Qfam: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'SELECT id_familia, descripcion FROM familia ORDER BY descripcion')
    Left = 120
    Top = 40
  end
  object DataSource5: TDataSource
    DataSet = Qprod
    Left = 88
    Top = 120
  end
  object Qprod: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      
        'SELECT id_producto, descripcion FROM producto ORDER BY descripci' +
        'on')
    Left = 120
    Top = 120
  end
end
