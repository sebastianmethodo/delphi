object FrmFiltroConsumoMesa: TFrmFiltroConsumoMesa
  Left = 329
  Top = 205
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Reporte Consumo Mesas'
  ClientHeight = 382
  ClientWidth = 523
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnActivate = FormActivate
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object Button1: TButton
    Left = 128
    Top = 332
    Width = 107
    Height = 37
    Caption = '&Procesar'
    TabOrder = 0
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 280
    Top = 332
    Width = 105
    Height = 37
    Caption = '&Salir'
    TabOrder = 1
    OnClick = Button2Click
  end
  object Panel4: TPanel
    Left = 8
    Top = 8
    Width = 505
    Height = 266
    BevelInner = bvLowered
    TabOrder = 2
    object Label4: TLabel
      Left = 112
      Top = 72
      Width = 55
      Height = 13
      Caption = 'Documento'
    end
    object Label5: TLabel
      Left = 366
      Top = 72
      Width = 70
      Height = 13
      Caption = 'N'#186' Documento'
    end
    object Label1: TLabel
      Left = 202
      Top = 16
      Width = 9
      Height = 13
      Caption = '---'
    end
    object CheckBox4: TCheckBox
      Left = 9
      Top = 91
      Width = 97
      Height = 17
      Caption = 'Documento'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = CheckBox4Click
    end
    object fecha: TDateTimePicker
      Left = 106
      Top = 13
      Width = 89
      Height = 25
      Date = 36882.000000000000000000
      Time = 0.783767708300729300
      TabOrder = 1
    end
    object CBNCuenta: TCheckBox
      Left = 16
      Top = 51
      Width = 97
      Height = 17
      Caption = 'N'#186' Cuenta'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = CheckBox4Click
    end
    object ENCuenta: TEdit
      Left = 106
      Top = 45
      Width = 121
      Height = 21
      TabOrder = 3
      OnKeyPress = ENCuentaKeyPress
    end
    object cbFecha: TCheckBox
      Left = 16
      Top = 18
      Width = 73
      Height = 17
      Caption = 'Fecha'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      OnClick = CheckBox4Click
    end
    object ndoc: TEdit
      Left = 366
      Top = 87
      Width = 121
      Height = 21
      TabOrder = 5
      OnKeyPress = ndocKeyPress
    end
    object fechafin: TDateTimePicker
      Left = 221
      Top = 13
      Width = 89
      Height = 25
      Date = 36882.000000000000000000
      Time = 0.783767708300729300
      TabOrder = 6
      OnExit = fechafinExit
    end
    object chk_Operador: TCheckBox
      Left = 17
      Top = 114
      Width = 81
      Height = 17
      Caption = 'Operador'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
    end
    object cbx_ope: TDBLookupComboBox
      Left = 104
      Top = 122
      Width = 385
      Height = 21
      KeyField = 'id_operador'
      ListField = 'nombre'
      ListSource = DSope
      TabOrder = 8
    end
    object chk_turno: TCheckBox
      Left = 16
      Top = 152
      Width = 89
      Height = 25
      Caption = 'Turno'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 9
    end
    object cbx_turno: TComboBox
      Left = 104
      Top = 152
      Width = 105
      Height = 21
      Style = csDropDownList
      TabOrder = 10
      Items.Strings = (
        '1'
        '2'
        '3'
        '4'
        '5')
    end
    object chk_folio: TCheckBox
      Left = 16
      Top = 187
      Width = 97
      Height = 17
      Caption = 'N'#186' Folio'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 11
      OnClick = chk_folioClick
    end
    object Txt_NumFolio: TEdit
      Left = 106
      Top = 183
      Width = 121
      Height = 21
      Enabled = False
      TabOrder = 12
      OnKeyPress = Txt_NumFolioKeyPress
    end
    object cbDocto: TDBLookupComboBox
      Left = 106
      Top = 87
      Width = 240
      Height = 21
      KeyField = 'id_tipodocto'
      ListField = 'documento'
      ListSource = DSdocto
      TabOrder = 13
    end
  end
  object pBAR: TProgressBar
    Left = 8
    Top = 310
    Width = 514
    Height = 16
    Max = 900
    Step = 1
    TabOrder = 3
  end
  object Panel1: TPanel
    Left = 8
    Top = 280
    Width = 514
    Height = 25
    BevelInner = bvLowered
    TabOrder = 4
    object RadioButton1: TRadioButton
      Left = 296
      Top = 5
      Width = 113
      Height = 17
      Caption = 'Datos On-line'
      TabOrder = 0
      OnClick = RadioButton1Click
    end
    object RadioButton2: TRadioButton
      Left = 80
      Top = 5
      Width = 113
      Height = 17
      Caption = 'Datos Hist'#243'ricos'
      Checked = True
      TabOrder = 1
      TabStop = True
      OnClick = RadioButton2Click
    end
  end
  object DSdocto: TDataSource
    DataSet = Qdocto
    Left = 504
    Top = 72
  end
  object DSope: TDataSource
    DataSet = Qope
    Left = 504
    Top = 120
  end
  object Qdocto: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_tipodocto,documento from tipo_docto order by documento')
    Left = 552
    Top = 72
  end
  object Qope: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'SELECT id_operador, nombre FROM operador WHERE activo=1 ORDER BY' +
        ' nombre')
    Left = 552
    Top = 128
  end
end
