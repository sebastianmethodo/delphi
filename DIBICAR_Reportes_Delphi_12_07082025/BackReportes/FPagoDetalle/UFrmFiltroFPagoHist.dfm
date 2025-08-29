object FrmFiltroFPagoHist: TFrmFiltroFPagoHist
  Left = 225
  Top = 120
  Width = 317
  Height = 130
  Caption = 'Forma Pago Histórica'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnActivate = FormActivate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 24
    Top = 9
    Width = 118
    Height = 13
    Caption = 'Ingrese Fecha de Interés'
  end
  object Button1: TButton
    Left = 71
    Top = 52
    Width = 75
    Height = 26
    Caption = '&Procesar'
    TabOrder = 0
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 159
    Top = 52
    Width = 75
    Height = 26
    Caption = '&Salir'
    TabOrder = 1
    OnClick = Button2Click
  end
  object fecha: TDateTimePicker
    Left = 154
    Top = 5
    Width = 89
    Height = 21
    CalAlignment = dtaLeft
    Date = 36882.7837677083
    Time = 36882.7837677083
    DateFormat = dfShort
    DateMode = dmComboBox
    Kind = dtkDate
    ParseInput = False
    TabOrder = 2
  end
end
