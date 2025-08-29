object frmPeriodosAnteriores: TfrmPeriodosAnteriores
  Left = 192
  Top = 107
  Caption = 'Seleccione Per'#237'odo'
  ClientHeight = 481
  ClientWidth = 575
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnShow = FormShow
  TextHeight = 13
  object sg1: TStringGrid
    Left = 8
    Top = 8
    Width = 297
    Height = 409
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
    Left = 330
    Top = 8
    Width = 97
    Height = 33
    Caption = 'Ver Reporte'
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 330
    Top = 146
    Width = 97
    Height = 33
    Caption = 'Salir'
    TabOrder = 2
    OnClick = Button2Click
  end
  object Button3: TButton
    Left = 330
    Top = 47
    Width = 97
    Height = 33
    Caption = 'Exportar a Excel'
    TabOrder = 3
    OnClick = Button3Click
  end
  object GroupBox1: TGroupBox
    Left = 535
    Top = 26
    Width = 130
    Height = 153
    Caption = 'Filtro por Dieferancia   '
    TabOrder = 4
    Visible = False
    object RadioButton1: TRadioButton
      Left = 3
      Top = 28
      Width = 142
      Height = 22
      Caption = 'Diferencia M&ayor a 0'
      TabOrder = 0
      OnClick = RadioButton1Click
    end
    object RadioButton2: TRadioButton
      Left = 3
      Top = 48
      Width = 126
      Height = 17
      Caption = 'Diferencia M&enor a 0'
      TabOrder = 1
      OnClick = RadioButton2Click
    end
    object RadioButton3: TRadioButton
      Left = 3
      Top = 68
      Width = 113
      Height = 17
      Caption = '&Diferencia <=0'
      TabOrder = 2
      OnClick = RadioButton3Click
    end
    object RadioButton4: TRadioButton
      Left = 3
      Top = 88
      Width = 113
      Height = 17
      Caption = 'D&iferencia>=0'
      TabOrder = 3
      OnClick = RadioButton4Click
    end
    object RadioButton5: TRadioButton
      Left = 3
      Top = 128
      Width = 113
      Height = 17
      Caption = '&Mostrar Todo'
      TabOrder = 4
      OnClick = RadioButton5Click
    end
    object RadioButton6: TRadioButton
      Left = 3
      Top = 108
      Width = 113
      Height = 17
      Caption = 'Diferen&cia = 0'
      TabOrder = 5
      OnClick = RadioButton6Click
    end
  end
  object Button4: TButton
    Left = 354
    Top = 361
    Width = 97
    Height = 33
    Caption = 'Solo Produccion'
    TabOrder = 5
    Visible = False
    OnClick = Button4Click
  end
  object ProgressBar1: TProgressBar
    Left = 0
    Top = 464
    Width = 575
    Height = 17
    Align = alBottom
    TabOrder = 6
  end
  object chk_art_cero: TCheckBox
    Left = 311
    Top = 400
    Width = 250
    Height = 57
    Caption = 
      'Excluir art'#237'culos con costo igual a cero y sin movimiento en el ' +
      'periodo'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 7
    Visible = False
    WordWrap = True
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 225
    Top = 144
  end
  object Excel: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 320
    Top = 248
  end
  object Q1: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 312
    Top = 320
  end
end
