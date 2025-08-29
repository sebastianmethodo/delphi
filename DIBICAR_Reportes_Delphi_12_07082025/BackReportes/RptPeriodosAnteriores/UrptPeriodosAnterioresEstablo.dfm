object frmPeriodosAnterioresEstablo: TfrmPeriodosAnterioresEstablo
  Left = 192
  Top = 107
  Caption = 'Seleccione Per'#237'odo'
  ClientHeight = 460
  ClientWidth = 481
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object sg1: TStringGrid
    Left = 8
    Top = 8
    Width = 297
    Height = 441
    ColCount = 3
    FixedCols = 0
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
    ScrollBars = ssVertical
    TabOrder = 0
    ColWidths = (
      70
      90
      95)
  end
  object Button1: TButton
    Left = 311
    Top = 8
    Width = 162
    Height = 30
    Caption = 'Ver Reporte'
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 311
    Top = 416
    Width = 162
    Height = 30
    Caption = 'Salir'
    TabOrder = 2
    OnClick = Button2Click
  end
  object Button3: TButton
    Left = 311
    Top = 80
    Width = 162
    Height = 30
    Caption = 'Exportar a Excel'
    TabOrder = 3
    OnClick = Button3Click
  end
  object GroupBox1: TGroupBox
    Left = 311
    Top = 116
    Width = 162
    Height = 145
    Caption = 'Filtro por Dieferancia   '
    TabOrder = 4
    object rdb_menor_cero: TRadioButton
      Left = 14
      Top = 27
      Width = 126
      Height = 17
      Caption = '&Diferencia < 0'
      TabOrder = 0
    end
    object rdb_mayor_cero: TRadioButton
      Left = 14
      Top = 55
      Width = 126
      Height = 17
      Caption = 'D&iferencia > 0'
      TabOrder = 1
    end
    object rdb_todos: TRadioButton
      Left = 14
      Top = 111
      Width = 126
      Height = 17
      Caption = '&Mostrar Todo'
      Checked = True
      TabOrder = 2
      TabStop = True
    end
    object rdb_igual_cero: TRadioButton
      Left = 14
      Top = 83
      Width = 126
      Height = 17
      Caption = 'Diferen&cia = 0'
      TabOrder = 3
    end
  end
  object Button4: TButton
    Left = 311
    Top = 44
    Width = 162
    Height = 30
    Caption = 'Solo Produccion'
    TabOrder = 5
    OnClick = Button4Click
  end
  object Button5: TButton
    Left = 311
    Top = 352
    Width = 162
    Height = 58
    Caption = 'Recalcular Rebajes Producciones y Mermas'
    TabOrder = 6
    OnClick = Button5Click
  end
  object Q1: TQuery
    DatabaseName = 'bdpos'
    Left = 128
    Top = 208
  end
  object Excel2: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 145
    Top = 136
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 225
    Top = 144
  end
  object Excel1: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 217
    Top = 232
  end
  object Q2: TQuery
    DatabaseName = 'bdpos'
    Left = 128
    Top = 264
  end
end
