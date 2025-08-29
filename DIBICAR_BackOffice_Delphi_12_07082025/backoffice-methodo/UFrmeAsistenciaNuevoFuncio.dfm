object frmeAsistenciaNuevoFuncio: TfrmeAsistenciaNuevoFuncio
  Left = 307
  Top = 187
  Caption = 'Editor Asistencia Nuevos Funcionarios'
  ClientHeight = 409
  ClientWidth = 453
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnActivate = FormActivate
  OnShow = FormShow
  TextHeight = 13
  object Label1: TLabel
    Left = 10
    Top = 14
    Width = 41
    Height = 14
    Caption = 'C'#243'digo:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object Label2: TLabel
    Left = 95
    Top = 14
    Width = 47
    Height = 14
    Caption = 'Nombre:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object Label3: TLabel
    Left = 164
    Top = 64
    Width = 79
    Height = 14
    Caption = 'Departamento'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object Label4: TLabel
    Left = 8
    Top = 66
    Width = 27
    Height = 14
    Caption = 'RUT:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object Label12: TLabel
    Left = 8
    Top = 105
    Width = 36
    Height = 14
    Caption = 'Grado:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object Salir: TcxButton
    Left = 232
    Top = 345
    Width = 75
    Height = 25
    Caption = '&Salir'
    TabOrder = 9
    OnClick = SalirClick
  end
  object Grabar: TcxButton
    Left = 130
    Top = 345
    Width = 75
    Height = 25
    Caption = '&Grabar'
    TabOrder = 8
    OnClick = GrabarClick
  end
  object txt_id: TEdit
    Left = 8
    Top = 34
    Width = 81
    Height = 24
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    Text = 'txt_id'
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 213
    Width = 425
    Height = 105
    Caption = 'DIAS ASISTENCIA '
    TabOrder = 5
    object Label5: TLabel
      Left = 16
      Top = 35
      Width = 35
      Height = 13
      Caption = 'Lunes'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label6: TLabel
      Left = 70
      Top = 35
      Width = 39
      Height = 13
      Caption = 'Martes'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label7: TLabel
      Left = 125
      Top = 35
      Width = 55
      Height = 13
      Caption = 'Miercoles'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label8: TLabel
      Left = 191
      Top = 35
      Width = 41
      Height = 13
      Caption = 'Jueves'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label9: TLabel
      Left = 245
      Top = 35
      Width = 43
      Height = 13
      Caption = 'Viernes'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label10: TLabel
      Left = 301
      Top = 35
      Width = 44
      Height = 13
      Caption = 'Sabado'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label11: TLabel
      Left = 361
      Top = 35
      Width = 50
      Height = 13
      Caption = 'Domingo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object ckLun: TCheckBox
      Left = 25
      Top = 51
      Width = 25
      Height = 17
      TabOrder = 0
      OnClick = ckLunClick
    end
    object ckMar: TCheckBox
      Left = 80
      Top = 51
      Width = 25
      Height = 17
      TabOrder = 1
      OnClick = ckMarClick
    end
    object ckMie: TCheckBox
      Left = 143
      Top = 51
      Width = 25
      Height = 17
      TabOrder = 2
      OnClick = ckMieClick
    end
    object ckJue: TCheckBox
      Left = 205
      Top = 51
      Width = 25
      Height = 17
      TabOrder = 3
      OnClick = ckJueClick
    end
    object ckSab: TCheckBox
      Left = 315
      Top = 51
      Width = 25
      Height = 17
      TabOrder = 4
      OnClick = ckSabClick
    end
    object ckVie: TCheckBox
      Left = 259
      Top = 51
      Width = 25
      Height = 17
      TabOrder = 5
      OnClick = ckVieClick
    end
    object ckDom: TCheckBox
      Left = 377
      Top = 51
      Width = 25
      Height = 17
      TabOrder = 6
      OnClick = ckDomClick
    end
  end
  object cbcentrocosto: TDBLookupComboBox
    Left = 164
    Top = 81
    Width = 269
    Height = 21
    KeyField = 'ID_CENTROCOSTO'
    ListField = 'NOMBRE'
    ListSource = DataSource2
    TabOrder = 3
  end
  object rgdieta: TRadioGroup
    Left = 10
    Top = 149
    Width = 222
    Height = 51
    Caption = 'DIETA'
    Columns = 2
    Items.Strings = (
      'Hipocalorico'
      'Normal')
    TabOrder = 6
    OnClick = rgdietaClick
  end
  object rgtipo: TRadioGroup
    Left = 238
    Top = 150
    Width = 195
    Height = 50
    Caption = 'TIPO'
    Columns = 2
    Items.Strings = (
      'Administrativo'
      'Operativo')
    TabOrder = 7
  end
  object ednombre: TEdit
    Left = 95
    Top = 34
    Width = 338
    Height = 21
    TabOrder = 1
  end
  object edrut: TEdit
    Left = 8
    Top = 82
    Width = 153
    Height = 21
    TabOrder = 2
    OnExit = edrutExit
  end
  object edgrado: TEdit
    Left = 8
    Top = 121
    Width = 224
    Height = 21
    TabOrder = 4
  end
  object QryClientes: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_cliente, nombre from clientes where derecho_rancho=1')
    Left = 309
    Top = 80
    object QryClientesnombre: TWideStringField
      FieldName = 'nombre'
      Size = 250
    end
    object QryClientesid_cliente: TAutoIncField
      FieldName = 'id_cliente'
      ReadOnly = True
    end
  end
  object DataSource1: TDataSource
    DataSet = QryClientes
    Left = 360
    Top = 80
  end
  object QryCentroCosto: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select * from centro_costo')
    Left = 309
    Top = 112
    object QryCentroCostoID_CENTROCOSTO: TAutoIncField
      FieldName = 'ID_CENTROCOSTO'
      ReadOnly = True
    end
    object QryCentroCostoID_CLIENTE: TIntegerField
      FieldName = 'ID_CLIENTE'
    end
    object QryCentroCostoNOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Size = 50
    end
    object QryCentroCostoACTIVO: TIntegerField
      FieldName = 'ACTIVO'
    end
    object QryCentroCostocodigo: TWideStringField
      FieldName = 'codigo'
      Size = 25
    end
  end
  object DataSource2: TDataSource
    DataSet = QryCentroCosto
    Left = 360
    Top = 120
  end
end
