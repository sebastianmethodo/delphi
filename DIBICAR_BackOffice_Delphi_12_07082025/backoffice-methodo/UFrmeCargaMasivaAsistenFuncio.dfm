object frmeCargaMasivaAsistenFuncio: TfrmeCargaMasivaAsistenFuncio
  Left = 307
  Top = 187
  Caption = 'Carga Masiva Dias por Departamento'
  ClientHeight = 301
  ClientWidth = 453
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnActivate = FormActivate
  TextHeight = 13
  object Label3: TLabel
    Left = 8
    Top = 16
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
  object Salir: TcxButton
    Left = 220
    Top = 265
    Width = 75
    Height = 25
    Caption = '&Salir'
    TabOrder = 1
    OnClick = SalirClick
  end
  object Grabar: TcxButton
    Left = 118
    Top = 265
    Width = 75
    Height = 25
    Caption = '&Grabar'
    TabOrder = 0
    OnClick = GrabarClick
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 133
    Width = 425
    Height = 105
    Caption = 'DIAS ASISTENCIA '
    TabOrder = 2
    object Label5: TLabel
      Left = 40
      Top = 36
      Width = 15
      Height = 13
      Caption = 'Lu'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label6: TLabel
      Left = 70
      Top = 36
      Width = 18
      Height = 13
      Caption = 'Ma'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label7: TLabel
      Left = 100
      Top = 36
      Width = 14
      Height = 13
      Caption = 'Mi'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label8: TLabel
      Left = 130
      Top = 36
      Width = 14
      Height = 13
      Caption = 'Ju'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label9: TLabel
      Left = 160
      Top = 36
      Width = 12
      Height = 13
      Caption = 'Vi'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label10: TLabel
      Left = 190
      Top = 36
      Width = 16
      Height = 13
      Caption = 'Sa'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label11: TLabel
      Left = 220
      Top = 36
      Width = 17
      Height = 13
      Caption = 'Do'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object ckLun: TCheckBox
      Left = 40
      Top = 50
      Width = 25
      Height = 17
      TabOrder = 0
      OnClick = ckLunClick
    end
    object ckMar: TCheckBox
      Left = 70
      Top = 50
      Width = 25
      Height = 17
      TabOrder = 1
      OnClick = ckMarClick
    end
    object ckMie: TCheckBox
      Left = 100
      Top = 50
      Width = 25
      Height = 17
      TabOrder = 2
      OnClick = ckMieClick
    end
    object ckJue: TCheckBox
      Left = 130
      Top = 50
      Width = 25
      Height = 17
      TabOrder = 3
      OnClick = ckJueClick
    end
    object ckSab: TCheckBox
      Left = 190
      Top = 50
      Width = 25
      Height = 17
      TabOrder = 4
      OnClick = ckSabClick
    end
    object ckVie: TCheckBox
      Left = 160
      Top = 50
      Width = 25
      Height = 17
      TabOrder = 5
      OnClick = ckVieClick
    end
    object ckDom: TCheckBox
      Left = 220
      Top = 50
      Width = 25
      Height = 17
      TabOrder = 6
      OnClick = ckDomClick
    end
  end
  object cbcentrocosto: TDBLookupComboBox
    Left = 8
    Top = 35
    Width = 269
    Height = 21
    KeyField = 'ID_CENTROCOSTO'
    ListField = 'NOMBRE'
    ListSource = DataSource2
    TabOrder = 3
  end
  object rgfiltro: TRadioGroup
    Left = 8
    Top = 72
    Width = 195
    Height = 50
    Caption = 'FILTRO '
    Columns = 2
    Items.Strings = (
      'Activar'
      'DesActivar')
    TabOrder = 4
    OnClick = rgfiltroClick
  end
  object QryClientes: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_cliente, nombre from clientes where derecho_rancho=1')
    Left = 381
    Top = 64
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
    Left = 304
    Top = 56
  end
  object QryCentroCosto: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select * from centro_costo')
    Left = 357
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
    Left = 296
  end
end
