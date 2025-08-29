object FrmFiltroRankingProd: TFrmFiltroRankingProd
  Left = 302
  Top = 134
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Filtro Reporte Ranking Productos'
  ClientHeight = 310
  ClientWidth = 566
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnCreate = FormCreate
  TextHeight = 13
  object Panel3: TPanel
    Left = 8
    Top = 3
    Width = 428
    Height = 72
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 278
      Top = 13
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label2: TLabel
      Left = 278
      Top = 43
      Width = 31
      Height = 13
      Caption = 'Hasta:'
    end
    object Label5: TLabel
      Left = 18
      Top = 27
      Width = 158
      Height = 13
      Caption = 'Seleccione la fecha de inicio y fin'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Desde: TDateTimePicker
      Left = 315
      Top = 8
      Width = 102
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.512032060192723300
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 315
      Top = 38
      Width = 102
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.512065046299540000
      TabOrder = 1
    end
    object chk_fechas: TCheckBox
      Left = 16
      Top = 8
      Width = 97
      Height = 17
      Caption = 'Por Fecha'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      State = cbChecked
      TabOrder = 2
    end
  end
  object GroupBox2: TGroupBox
    Left = 10
    Top = 81
    Width = 428
    Height = 40
    Caption = 'Fuente de Datos'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
    object rbHistoricos: TRadioButton
      Left = 72
      Top = 16
      Width = 113
      Height = 17
      Caption = 'Hist'#243'ricos'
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
    object rbOnline: TRadioButton
      Left = 264
      Top = 16
      Width = 113
      Height = 17
      Caption = 'En L'#237'nea'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = rbOnlineClick
    end
  end
  object Button1: TButton
    Left = 94
    Top = 248
    Width = 81
    Height = 33
    Caption = 'Procesar'
    TabOrder = 2
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 286
    Top = 248
    Width = 81
    Height = 33
    Caption = 'Salir'
    TabOrder = 3
    OnClick = Button2Click
  end
  object Panel4: TPanel
    Left = 8
    Top = 127
    Width = 428
    Height = 41
    BevelInner = bvLowered
    TabOrder = 4
    object Label6: TLabel
      Left = 176
      Top = 8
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
    object Chk_Todos: TCheckBox
      Left = 16
      Top = 8
      Width = 121
      Height = 17
      Caption = 'Reporte General'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = Chk_TodosClick
    end
  end
  object Panel9: TPanel
    Left = 8
    Top = 174
    Width = 428
    Height = 50
    BevelInner = bvLowered
    TabOrder = 5
    object chk_excel: TCheckBox
      Left = 16
      Top = 16
      Width = 118
      Height = 17
      Caption = 'Exportar a Excel'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
  end
  object Excel: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 506
    Top = 184
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 459
    Top = 176
  end
end
