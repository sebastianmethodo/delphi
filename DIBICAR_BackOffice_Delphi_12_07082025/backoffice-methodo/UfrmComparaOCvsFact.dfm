object FrmComparaOCvsFact: TFrmComparaOCvsFact
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Comparaci'#243'n OC vs Facturas/Gu'#237'as'
  ClientHeight = 387
  ClientWidth = 500
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  OnShow = FormShow
  TextHeight = 14
  object Label2: TLabel
    Left = 8
    Top = 68
    Width = 70
    Height = 14
    Caption = 'Fecha Desde'
  end
  object Label12: TLabel
    Left = 8
    Top = 113
    Width = 66
    Height = 14
    Caption = 'Fecha Hasta'
  end
  object txtfactudesde: TLabel
    Left = 150
    Top = 68
    Width = 101
    Height = 14
    Caption = 'Nro Factura Desde'
  end
  object txtfactuhasta: TLabel
    Left = 150
    Top = 113
    Width = 97
    Height = 14
    Caption = 'Nro Factura Hasta'
  end
  object txtnroguiadesde: TLabel
    Left = 150
    Top = 68
    Width = 84
    Height = 14
    Caption = 'Nro Gu'#237'a Desde'
  end
  object txtnroguiahasta: TLabel
    Left = 150
    Top = 113
    Width = 80
    Height = 14
    Caption = 'Nro Gu'#237'a Hasta'
  end
  object btnconsulta: TcxButton
    Left = 8
    Top = 255
    Width = 105
    Height = 41
    Caption = 'Consultar'
    TabOrder = 0
    OnClick = btnconsultaClick
  end
  object fdesde: TDateTimePicker
    Left = 8
    Top = 85
    Width = 100
    Height = 22
    Date = 37246.000000000000000000
    Time = 0.784881481500633500
    TabOrder = 1
  end
  object fhasta: TDateTimePicker
    Left = 8
    Top = 127
    Width = 100
    Height = 22
    Date = 37246.000000000000000000
    Time = 0.784861111096688500
    TabOrder = 2
  end
  object RadioGroup1: TRadioGroup
    Left = 8
    Top = 8
    Width = 185
    Height = 44
    Caption = 'Reporte '
    Columns = 2
    Items.Strings = (
      'Facturas'
      'Gu'#237'as')
    TabOrder = 3
    OnClick = RadioGroup1Click
  end
  object factudesde: TEdit
    Left = 150
    Top = 85
    Width = 87
    Height = 22
    TabOrder = 4
    Text = '1'
  end
  object factuhasta: TEdit
    Left = 150
    Top = 127
    Width = 87
    Height = 22
    TabOrder = 5
    Text = '1'
  end
  object guiadesde: TEdit
    Left = 150
    Top = 85
    Width = 87
    Height = 22
    TabOrder = 6
    Text = '1'
  end
  object guiahasta: TEdit
    Left = 150
    Top = 127
    Width = 87
    Height = 22
    TabOrder = 7
    Text = '1'
  end
  object chktodas: TCheckBox
    Left = 203
    Top = 27
    Width = 97
    Height = 17
    Caption = 'TODAS'
    TabOrder = 8
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 162
    Width = 281
    Height = 81
    TabOrder = 9
    object chkprov: TCheckBox
      Left = 7
      Top = 8
      Width = 97
      Height = 17
      Caption = 'Proveedor'
      TabOrder = 0
      OnClick = chkprovClick
    end
    object cbx_Prov: TDBLookupComboBox
      Left = 6
      Top = 31
      Width = 262
      Height = 22
      Cursor = crHandPoint
      KeyField = 'id_proveedor'
      ListField = 'nombre'
      ListSource = DSProv
      TabOrder = 1
    end
  end
  object GroupBox2: TGroupBox
    Left = 295
    Top = 162
    Width = 146
    Height = 81
    TabOrder = 10
    object edfolio: TEdit
      Left = 14
      Top = 31
      Width = 87
      Height = 22
      TabOrder = 0
      Text = '1'
    end
    object chkFolio: TCheckBox
      Left = 15
      Top = 8
      Width = 97
      Height = 17
      Caption = 'Folio'
      TabOrder = 1
      OnClick = chkFolioClick
    end
  end
  object qSS_OC: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    Left = 32
    Top = 296
  end
  object qSS_DifCab: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    Left = 80
    Top = 296
  end
  object qSS_DifDet: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    Left = 120
    Top = 296
  end
  object qSS_execute: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    Left = 160
    Top = 296
  end
  object qss_detalleOrden: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    Left = 200
    Top = 296
  end
  object qSS_DetalleFactu: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    Left = 240
    Top = 296
  end
  object qSS_DetalleGuia: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    Left = 280
    Top = 296
  end
  object Qprov: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT id_proveedor,nombre FROM proveedor')
    Left = 152
    Top = 245
    object Qprovid_proveedor: TAutoIncField
      FieldName = 'id_proveedor'
      ReadOnly = True
    end
    object Qprovnombre: TWideStringField
      FieldName = 'nombre'
      Size = 200
    end
  end
  object DSProv: TDataSource
    DataSet = Qprov
    Left = 196
    Top = 249
  end
end
