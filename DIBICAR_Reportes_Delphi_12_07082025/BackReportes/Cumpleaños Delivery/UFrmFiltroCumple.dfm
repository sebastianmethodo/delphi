object FrmFiltroCumple: TFrmFiltroCumple
  Left = 274
  Top = 128
  Caption = 'Filtro Reporte Cumplea'#241'os'
  ClientHeight = 250
  ClientWidth = 508
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Panel3: TPanel
    Left = 2
    Top = 3
    Width = 428
    Height = 142
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 262
      Top = 15
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label2: TLabel
      Left = 262
      Top = 45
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
    object Label3: TLabel
      Left = 16
      Top = 80
      Width = 400
      Height = 39
      Caption = 
        'Seleccione el rango de fechas, para buscar los registros que cum' +
        'plan con el criterio de "cumplea'#241'os" en este periodo. La busqued' +
        'a s'#243'lo debe considerar dias dentro de un mes.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object Label4: TLabel
      Left = 16
      Top = 64
      Width = 26
      Height = 13
      Caption = 'Nota:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Desde: TDateTimePicker
      Left = 304
      Top = 10
      Width = 113
      Height = 25
      Date = 36411.512032060190000000
      Time = 36411.512032060190000000
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 304
      Top = 40
      Width = 113
      Height = 25
      Date = 36411.512065046300000000
      Time = 36411.512065046300000000
      TabOrder = 1
      OnExit = hastaExit
    end
    object chk_fecha: TCheckBox
      Left = 16
      Top = 8
      Width = 153
      Height = 17
      Caption = 'Por Fecha Cumplea'#241'os'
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
    object Txt_Cantidad: TEdit
      Left = 288
      Top = 112
      Width = 121
      Height = 21
      TabOrder = 3
      Visible = False
    end
    object Txt_Query: TEdit
      Left = 160
      Top = 112
      Width = 121
      Height = 21
      TabOrder = 4
      Visible = False
    end
  end
  object Button1: TButton
    Left = 24
    Top = 160
    Width = 89
    Height = 30
    Caption = 'Procesar'
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 144
    Top = 160
    Width = 145
    Height = 30
    Caption = 'Envia correo saludo'
    TabOrder = 2
    OnClick = Button2Click
  end
  object Button3: TButton
    Left = 320
    Top = 160
    Width = 89
    Height = 30
    Caption = 'Salir'
    TabOrder = 3
    OnClick = Button3Click
  end
  object Query1: TQuery
    DatabaseName = 'bdpos'
    Left = 66
    Top = 115
  end
  object IdSMTP1: TIdSMTP
    SASLMechanisms = <>
    Left = 440
    Top = 16
  end
  object IdMessage1: TIdMessage
    AttachmentEncoding = 'MIME'
    BccList = <>
    CCList = <>
    Encoding = meMIME
    FromList = <
      item
      end>
    Recipients = <>
    ReplyTo = <>
    ConvertPreamble = True
    Left = 440
    Top = 72
  end
  object Query2: TQuery
    DatabaseName = 'bdpos'
    Left = 440
    Top = 112
  end
end
