object frmSport: TfrmSport
  Left = 203
  Top = 106
  BorderIcons = [biSystemMenu]
  BorderStyle = bsDialog
  Caption = 'Actualizar'
  ClientHeight = 337
  ClientWidth = 356
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 8
    Top = 8
    Width = 64
    Height = 13
    Caption = 'Fecha Origen'
  end
  object Label2: TLabel
    Left = 136
    Top = 8
    Width = 69
    Height = 13
    Caption = 'Fecha Destino'
  end
  object Label3: TLabel
    Left = 8
    Top = 88
    Width = 193
    Height = 65
    AutoSize = False
    Caption = 
      'Esta rutina copia los precios de compra de la fecha de Origen a ' +
      'la Fecha Destino. con el checkbox activado, tambien copiara los ' +
      'precios en las fechas posteriores.'
    WordWrap = True
  end
  object Bevel1: TBevel
    Left = 8
    Top = 176
    Width = 337
    Height = 9
  end
  object Label4: TLabel
    Left = 8
    Top = 200
    Width = 155
    Height = 13
    Caption = 'id_moviemiento (cierre de perido)'
  end
  object Label5: TLabel
    Left = 8
    Top = 248
    Width = 193
    Height = 65
    AutoSize = False
    Caption = 
      'Esta rutina copia los precios de compra segun las facturas de es' +
      'e momento al movimiento de cierre de perido indicado arriba.'
    WordWrap = True
  end
  object Label6: TLabel
    Left = 264
    Top = 8
    Width = 48
    Height = 13
    Caption = 'id_articulo'
  end
  object Button1: TButton
    Left = 248
    Top = 112
    Width = 97
    Height = 41
    Caption = 'Procesar'
    TabOrder = 0
    OnClick = Button1Click
  end
  object fecha_origen: TDateTimePicker
    Left = 8
    Top = 24
    Width = 113
    Height = 25
    CalAlignment = dtaLeft
    Date = 39202.6155799653
    Time = 39202.6155799653
    DateFormat = dfShort
    DateMode = dmComboBox
    Kind = dtkDate
    ParseInput = False
    TabOrder = 1
  end
  object fecha_destino: TDateTimePicker
    Left = 136
    Top = 24
    Width = 113
    Height = 25
    CalAlignment = dtaLeft
    Date = 39202.6155799653
    Time = 39202.6155799653
    DateFormat = dfShort
    DateMode = dmComboBox
    Kind = dtkDate
    ParseInput = False
    TabOrder = 2
  end
  object chk_mayores: TCheckBox
    Left = 136
    Top = 56
    Width = 209
    Height = 25
    Caption = 'Procesar también las fechas posteriores'
    TabOrder = 3
  end
  object txt_id_mov: TEdit
    Left = 8
    Top = 216
    Width = 113
    Height = 21
    TabOrder = 4
  end
  object Button2: TButton
    Left = 248
    Top = 264
    Width = 97
    Height = 41
    Caption = 'Procesar'
    TabOrder = 5
    OnClick = Button2Click
  end
  object bar: TProgressBar
    Left = 8
    Top = 328
    Width = 337
    Height = 9
    Min = 0
    Max = 100
    Step = 1
    TabOrder = 6
  end
  object txt_articulo: TEdit
    Left = 264
    Top = 24
    Width = 81
    Height = 21
    TabOrder = 7
  end
  object Q1: TQuery
    DatabaseName = 'bdpos'
    Left = 24
    Top = 64
  end
  object Q2: TQuery
    DatabaseName = 'bdpos'
    Left = 56
    Top = 64
  end
  object Q3: TQuery
    DatabaseName = 'bdpos'
    Left = 88
    Top = 64
  end
end
