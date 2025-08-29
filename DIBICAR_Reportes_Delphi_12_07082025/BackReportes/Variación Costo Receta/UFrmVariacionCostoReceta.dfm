object FrmFiltroVarCostoReceta: TFrmFiltroVarCostoReceta
  Left = 285
  Top = 226
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Reporte Variaci'#243'n Costo Receta'
  ClientHeight = 258
  ClientWidth = 412
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnActivate = FormActivate
  TextHeight = 13
  object Button1: TButton
    Left = 27
    Top = 184
    Width = 75
    Height = 28
    Caption = '&Procesar'
    TabOrder = 0
    OnClick = Button1Click
  end
  object Panel2: TPanel
    Left = 5
    Top = 4
    Width = 401
    Height = 65
    BevelInner = bvLowered
    TabOrder = 1
    object Label4: TLabel
      Left = 207
      Top = 16
      Width = 160
      Height = 13
      Caption = 'Seleccione la receta de su inter'#233's'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object receta: TDBLookupComboBox
      Left = 104
      Top = 32
      Width = 273
      Height = 21
      Enabled = False
      KeyField = 'ID_RECETA'
      ListField = 'NOMBRE'
      ListSource = DataSource1
      TabOrder = 0
    end
    object ChkReceta: TCheckBox
      Left = 8
      Top = 8
      Width = 97
      Height = 17
      Caption = 'Por Receta'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = ChkRecetaClick
    end
  end
  object Button2: TButton
    Left = 166
    Top = 184
    Width = 75
    Height = 28
    Caption = '&Salir'
    TabOrder = 2
    OnClick = Button2Click
  end
  object Panel4: TPanel
    Left = 5
    Top = 73
    Width = 401
    Height = 41
    BevelInner = bvLowered
    TabOrder = 3
    object Label6: TLabel
      Left = 160
      Top = 16
      Width = 235
      Height = 13
      Caption = 'Reporte con todos los datos hist'#243'ricos disponibles'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object ChkTodos: TCheckBox
      Left = 8
      Top = 8
      Width = 121
      Height = 17
      Caption = 'Reporte General'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      State = cbChecked
      TabOrder = 0
      OnClick = ChkTodosClick
    end
  end
  object GroupBox1: TGroupBox
    Left = 5
    Top = 120
    Width = 401
    Height = 45
    Caption = 'Reporte Ordenado Por'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 4
    object OrdenIdReceta: TRadioButton
      Left = 80
      Top = 19
      Width = 113
      Height = 17
      Caption = 'C'#243'digo receta'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      TabStop = True
    end
    object OrdenNombre: TRadioButton
      Left = 248
      Top = 19
      Width = 113
      Height = 17
      Caption = 'Nombre receta'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
  end
  object Hola: TButton
    Left = 304
    Top = 184
    Width = 75
    Height = 26
    Caption = 'Ayuda'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 5
  end
  object ProgressBar1: TProgressBar
    Left = 0
    Top = 239
    Width = 412
    Height = 19
    Align = alBottom
    Max = 250
    Step = 1
    TabOrder = 6
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 220
    Width = 412
    Height = 19
    Panels = <>
    Visible = False
  end
  object DataSource1: TDataSource
    DataSet = TblReceta
    Left = 448
    Top = 16
  end
  object TblReceta: TADOTable
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    TableName = 'receta'
    Left = 448
    Top = 72
    object TblRecetaID_RECETA: TIntegerField
      FieldName = 'ID_RECETA'
    end
    object TblRecetaNOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Size = 200
    end
    object TblRecetaVARIACION_COSTO: TBCDField
      FieldName = 'VARIACION_COSTO'
      Precision = 12
      Size = 2
    end
    object TblRecetaCOSTO_INICIAL: TBCDField
      FieldName = 'COSTO_INICIAL'
      Precision = 12
      Size = 2
    end
  end
end
