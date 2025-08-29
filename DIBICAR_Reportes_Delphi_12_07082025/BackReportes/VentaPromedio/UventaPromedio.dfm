object frmVentaPromedio: TfrmVentaPromedio
  Left = 192
  Top = 107
  BorderStyle = bsDialog
  Caption = 'Reporte Venta Promedio'
  ClientHeight = 232
  ClientWidth = 377
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnShow = FormShow
  TextHeight = 13
  object btnProcesa: TButton
    Left = 169
    Top = 191
    Width = 97
    Height = 33
    Caption = 'Procesar'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    OnClick = btnProcesaClick
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 8
    Width = 361
    Height = 177
    Caption = 'Fecha'
    TabOrder = 1
    object Label1: TLabel
      Left = 16
      Top = 24
      Width = 37
      Height = 13
      Caption = 'Desde'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 184
      Top = 24
      Width = 34
      Height = 13
      Caption = 'Hasta'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object desde: TDateTimePicker
      Left = 16
      Top = 40
      Width = 137
      Height = 25
      Date = 38910.000000000000000000
      Time = 0.760075046302517900
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 184
      Top = 40
      Width = 137
      Height = 25
      Date = 38910.000000000000000000
      Time = 0.760166550899157300
      TabOrder = 1
    end
    object RadioGroup1: TRadioGroup
      Left = 8
      Top = 104
      Width = 145
      Height = 65
      Caption = 'Impuesto'
      TabOrder = 2
    end
    object rb_con: TRadioButton
      Left = 24
      Top = 120
      Width = 89
      Height = 25
      Caption = 'Con  I.V.A.'
      TabOrder = 3
    end
    object rb_sin: TRadioButton
      Left = 24
      Top = 144
      Width = 105
      Height = 17
      Caption = 'Sin  I.V.A.'
      Checked = True
      TabOrder = 4
      TabStop = True
    end
    object chkExcel: TCheckBox
      Left = 184
      Top = 124
      Width = 145
      Height = 17
      Caption = 'Exportar a Excel'
      TabOrder = 5
      OnClick = chkExcelClick
    end
  end
  object Button1: TButton
    Left = 272
    Top = 192
    Width = 97
    Height = 33
    Caption = 'Salir'
    TabOrder = 2
    OnClick = Button1Click
  end
end
