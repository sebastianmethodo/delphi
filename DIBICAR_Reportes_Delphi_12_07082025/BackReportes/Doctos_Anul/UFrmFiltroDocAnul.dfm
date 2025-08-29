object FrmFiltroDocAnul: TFrmFiltroDocAnul
  Left = 336
  Top = 163
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Reporte de Documentos Anulados'
  ClientHeight = 375
  ClientWidth = 409
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnCreate = FormCreate
  TextHeight = 13
  object BProcesa: TButton
    Left = 15
    Top = 335
    Width = 75
    Height = 25
    Caption = '&Procesar'
    TabOrder = 0
    OnClick = BProcesaClick
  end
  object Button2: TButton
    Left = 159
    Top = 335
    Width = 75
    Height = 25
    Caption = '&Salir'
    TabOrder = 1
    OnClick = Button2Click
  end
  object Panel4: TPanel
    Left = 0
    Top = 81
    Width = 401
    Height = 65
    BevelInner = bvLowered
    TabOrder = 2
    object Label4: TLabel
      Left = 142
      Top = 19
      Width = 228
      Height = 13
      Caption = 'Seleccione el Tipo  de Documento de su Inter'#233's'
    end
    object CheckBox4: TCheckBox
      Left = 8
      Top = 8
      Width = 121
      Height = 17
      Caption = 'Tipo Documento'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = CheckBox4Click
      OnMouseDown = CheckBox4MouseDown
    end
    object DBTipo: TDBLookupComboBox
      Left = 227
      Top = 35
      Width = 145
      Height = 21
      Enabled = False
      KeyField = 'Id_TipoDocto'
      ListField = 'Documento'
      ListSource = DataSource1
      TabOrder = 1
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 4
    Width = 401
    Height = 74
    BevelInner = bvLowered
    TabOrder = 3
    object Label2: TLabel
      Left = 222
      Top = 19
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label3: TLabel
      Left = 222
      Top = 43
      Width = 31
      Height = 13
      Caption = 'Hasta:'
    end
    object Label5: TLabel
      Left = 10
      Top = 51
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
    object desde: TDateTimePicker
      Left = 264
      Top = 10
      Width = 124
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.462368981498002500
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 264
      Top = 40
      Width = 124
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.463322569397860200
      TabOrder = 1
    end
    object CheckBox3: TCheckBox
      Left = 8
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
      OnClick = CheckBox3Click
      OnMouseDown = CheckBox3MouseDown
    end
  end
  object Panel5: TPanel
    Left = 0
    Top = 148
    Width = 401
    Height = 65
    BevelInner = bvLowered
    TabOrder = 4
    object Label7: TLabel
      Left = 198
      Top = 16
      Width = 174
      Height = 13
      Caption = 'Seleccione el Operador de su inter'#233's'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object DBOperador: TDBLookupComboBox
      Left = 227
      Top = 32
      Width = 145
      Height = 21
      Enabled = False
      KeyField = 'id_operador'
      ListField = 'Nombre'
      ListSource = DataSource2
      TabOrder = 0
    end
    object CheckBox5: TCheckBox
      Left = 8
      Top = 8
      Width = 97
      Height = 17
      Caption = 'Operador'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = CheckBox5Click
      OnMouseDown = CheckBox5MouseDown
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 282
    Width = 401
    Height = 41
    BevelInner = bvLowered
    TabOrder = 5
    object CheckBox1: TCheckBox
      Left = 8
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
      OnClick = CheckBox1Click
      OnMouseDown = CheckBox1MouseDown
    end
  end
  object Hola: TButton
    Left = 313
    Top = 335
    Width = 75
    Height = 25
    Caption = 'Ayuda'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 6
    OnClick = HolaClick
  end
  object Panel2: TPanel
    Left = 0
    Top = 214
    Width = 401
    Height = 65
    BevelInner = bvLowered
    TabOrder = 7
    object Label1: TLabel
      Left = 286
      Top = 16
      Width = 80
      Height = 13
      Caption = 'Seleccione turno'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_turno: TCheckBox
      Left = 8
      Top = 8
      Width = 89
      Height = 17
      Caption = 'Turno'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_turnoClick
    end
    object Cb_turno: TComboBox
      Left = 256
      Top = 32
      Width = 113
      Height = 21
      Style = csDropDownList
      TabOrder = 1
      Items.Strings = (
        '1'
        '2'
        '3'
        '4'
        '5'
        '6'
        '7'
        '8'
        '9'
        '10')
    end
  end
  object DataSource1: TDataSource
    DataSet = Tdocto
    Left = 416
    Top = 89
  end
  object DataSource2: TDataSource
    DataSet = Operador
    Left = 408
    Top = 156
  end
  object Operador: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    SQL.Strings = (
      
        'select id_operador,nombre from operador where activo=1 order by ' +
        'nombre')
    Left = 456
    Top = 158
  end
  object Tdocto: TADOTable
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    TableName = 'tipo_docto'
    Left = 464
    Top = 88
    object TdoctoID_TIPODOCTO: TIntegerField
      FieldName = 'ID_TIPODOCTO'
    end
    object TdoctoDOCUMENTO: TWideStringField
      FieldName = 'DOCUMENTO'
      Size = 200
    end
  end
end
