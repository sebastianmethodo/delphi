object FrmFiltroVtaHorario: TFrmFiltroVtaHorario
  Left = 422
  Top = 239
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Reporte de Ventas por Horario'
  ClientHeight = 413
  ClientWidth = 386
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnCreate = FormCreate
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 8
    Top = 8
    Width = 369
    Height = 73
    TabOrder = 0
    object Label1: TLabel
      Left = 128
      Top = 14
      Width = 31
      Height = 13
      Caption = 'Desde'
    end
    object label2: TLabel
      Left = 248
      Top = 14
      Width = 28
      Height = 13
      Caption = 'Hasta'
    end
    object FechaDesde: TDateTimePicker
      Left = 128
      Top = 30
      Width = 97
      Height = 25
      Date = 38057.000000000000000000
      Time = 0.424403148201236000
      TabOrder = 0
    end
    object FechaHasta: TDateTimePicker
      Left = 248
      Top = 30
      Width = 97
      Height = 25
      Date = 38057.000000000000000000
      Time = 0.425681481501669600
      TabOrder = 1
    end
    object chkFecha: TCheckBox
      Left = 16
      Top = 24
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
      OnClick = chkFechaClick
    end
  end
  object GroupBox2: TGroupBox
    Left = 8
    Top = 81
    Width = 369
    Height = 68
    TabOrder = 1
    object Label3: TLabel
      Left = 248
      Top = 15
      Width = 28
      Height = 13
      Caption = 'Hasta'
    end
    object Label4: TLabel
      Left = 128
      Top = 16
      Width = 31
      Height = 13
      Caption = 'Desde'
    end
    object chkHora: TCheckBox
      Left = 16
      Top = 24
      Width = 105
      Height = 17
      Caption = 'Por Horas'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chkHoraClick
    end
    object cbHoraDesde: TComboBox
      Left = 128
      Top = 32
      Width = 81
      Height = 21
      Style = csDropDownList
      TabOrder = 1
      Items.Strings = (
        '06:00'
        '07:00'
        '08:00'
        '09:00'
        '10:00'
        '11:00'
        '12:00'
        '13:00'
        '14:00'
        '15:00'
        '16:00'
        '17:00'
        '18:00'
        '19:00'
        '20:00'
        '21:00'
        '22:00'
        '23:00'
        '00:00'
        '01:00'
        '02:00'
        '03:00'
        '04:00'
        '05:00'
        ''
        ''
        ''
        ' ')
    end
    object cbHoraHasta: TComboBox
      Left = 248
      Top = 31
      Width = 81
      Height = 21
      Style = csDropDownList
      TabOrder = 2
      Items.Strings = (
        '06:00'
        '07:00'
        '08:00'
        '09:00'
        '10:00'
        '11:00'
        '12:00'
        '13:00'
        '14:00'
        '15:00'
        '16:00'
        '17:00'
        '18:00'
        '19:00'
        '20:00'
        '21:00'
        '22:00'
        '23:00'
        '00:00'
        '01:00'
        '02:00'
        '03:00'
        '04:00'
        '05:00'
        ''
        ''
        '')
    end
  end
  object GroupBox3: TGroupBox
    Left = 8
    Top = 146
    Width = 369
    Height = 75
    TabOrder = 2
    object chkFamilia: TCheckBox
      Left = 16
      Top = 24
      Width = 97
      Height = 17
      Caption = 'Por Familia'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chkFamiliaClick
    end
    object cbFamilia: TDBLookupComboBox
      Left = 128
      Top = 32
      Width = 217
      Height = 21
      DropDownRows = 6
      KeyField = 'id_familia'
      ListField = 'descripcion'
      ListSource = DataSource1
      TabOrder = 1
      OnExit = cbFamiliaExit
    end
  end
  object Button1: TButton
    Left = 160
    Top = 312
    Width = 105
    Height = 33
    Caption = 'Aceptar'
    Default = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    OnClick = Button1Click
  end
  object GroupBox4: TGroupBox
    Left = 8
    Top = 227
    Width = 369
    Height = 73
    TabOrder = 4
    object chkProducto: TCheckBox
      Left = 16
      Top = 16
      Width = 97
      Height = 17
      Caption = 'Por Producto'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chkProductoClick
    end
    object cbProducto: TDBLookupComboBox
      Left = 128
      Top = 24
      Width = 217
      Height = 21
      DropDownRows = 6
      KeyField = 'descripcion'
      ListField = 'descripcion'
      ListSource = DataSource2
      TabOrder = 1
    end
  end
  object PB: TProgressBar
    Left = 0
    Top = 396
    Width = 386
    Height = 17
    Align = alBottom
    Step = 1
    TabOrder = 5
    ExplicitTop = 388
    ExplicitWidth = 384
  end
  object Button2: TButton
    Left = 272
    Top = 312
    Width = 105
    Height = 33
    Cancel = True
    Caption = 'Salir'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 6
    OnClick = Button2Click
  end
  object chkColor: TRadioButton
    Left = 24
    Top = 306
    Width = 113
    Height = 17
    Caption = 'En Colores'
    Checked = True
    TabOrder = 7
    TabStop = True
    Visible = False
  end
  object chkByN: TRadioButton
    Left = 24
    Top = 328
    Width = 113
    Height = 17
    Caption = 'Blanco y Negro'
    TabOrder = 8
    Visible = False
  end
  object cxgrilla_VentaPorHorario: TcxGrid
    Left = 396
    Top = 8
    Width = 1041
    Height = 200
    TabOrder = 9
    object cxgrilla_VentaPorHorarioDBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = ds_VentaPorHorario
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      object cxgrilla_VentaPorHorarioDBTableView1ID_MENUESPECIAL: TcxGridDBColumn
        Caption = 'C'#243'digo'
        DataBinding.FieldName = 'ID_MENUESPECIAL'
        DataBinding.IsNullValueType = True
        Width = 105
      end
      object cxgrilla_VentaPorHorarioDBTableView1DESCRIPCION: TcxGridDBColumn
        Caption = 'Descripcion'
        DataBinding.FieldName = 'DESCRIPCION'
        DataBinding.IsNullValueType = True
        Width = 260
      end
      object cxgrilla_VentaPorHorarioDBTableView1OPERADOR: TcxGridDBColumn
        Caption = 'Operador'
        DataBinding.FieldName = 'OPERADOR'
        DataBinding.IsNullValueType = True
        Width = 122
      end
      object cxgrilla_VentaPorHorarioDBTableView1FECHA: TcxGridDBColumn
        Caption = 'Fecha'
        DataBinding.FieldName = 'FECHA'
        DataBinding.IsNullValueType = True
        Width = 102
      end
      object cxgrilla_VentaPorHorarioDBTableView1ID_MESA: TcxGridDBColumn
        Caption = 'Mesa'
        DataBinding.FieldName = 'ID_MESA'
        DataBinding.IsNullValueType = True
        Width = 92
      end
      object cxgrilla_VentaPorHorarioDBTableView1CANTIDAD: TcxGridDBColumn
        Caption = 'Cantidad'
        DataBinding.FieldName = 'CANTIDAD'
        DataBinding.IsNullValueType = True
        Width = 108
      end
      object cxgrilla_VentaPorHorarioDBTableView1PRECIO: TcxGridDBColumn
        Caption = 'Precio'
        DataBinding.FieldName = 'PRECIO'
        DataBinding.IsNullValueType = True
        Width = 104
      end
      object cxgrilla_VentaPorHorarioDBTableView1DIFERENCIA: TcxGridDBColumn
        Caption = 'Diferencia'
        DataBinding.FieldName = 'DIFERENCIA'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object cxgrilla_VentaPorHorarioDBTableView1TOTAL: TcxGridDBColumn
        Caption = 'Total'
        DataBinding.FieldName = 'TOTAL'
        DataBinding.IsNullValueType = True
        Width = 119
      end
    end
    object cxgrilla_VentaPorHorarioLevel1: TcxGridLevel
      GridView = cxgrilla_VentaPorHorarioDBTableView1
    end
  end
  object DataSource1: TDataSource
    DataSet = Q1
    Left = 376
    Top = 174
  end
  object DataSource2: TDataSource
    DataSet = Q2
    Left = 376
    Top = 240
  end
  object Q1: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_familia,descripcion from familia order by descripcion')
    Left = 432
    Top = 176
    object Q1id_familia: TIntegerField
      FieldName = 'id_familia'
    end
    object Q1descripcion: TWideStringField
      FieldName = 'descripcion'
      Size = 50
    end
  end
  object Q2: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select id_producto, id_familia, descripcion from producto order ' +
        'by descripcion')
    Left = 432
    Top = 248
    object Q2id_producto: TIntegerField
      FieldName = 'id_producto'
    end
    object Q2id_familia: TIntegerField
      FieldName = 'id_familia'
    end
    object Q2descripcion: TWideStringField
      FieldName = 'descripcion'
      Size = 200
    end
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 1136
    Top = 239
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 840
    Top = 239
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 11055248
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      TextColor = clBlack
    end
    object cxStyle2: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = 7897176
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
    end
    object cxStyle3: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = 7897176
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
    end
    object cxStyle4: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 7897176
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      TextColor = clBlack
    end
    object cxStyle5: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = clWhite
      TextColor = clBlack
    end
    object cxStyle6: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = 11055248
      TextColor = clBlack
    end
    object cxStyle7: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = 14211272
      TextColor = clBlack
    end
    object cxStyle8: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 7897176
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      TextColor = clBlack
    end
    object cxStyle9: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 9345127
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      TextColor = clWhite
    end
    object cxStyle10: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 10397571
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      TextColor = clBlack
    end
    object cxStyle11: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = clWhite
      TextColor = 7897176
    end
    object cxStyle12: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 7897176
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      TextColor = clWhite
    end
    object TreeListStyleSheetEggplant: TcxTreeListStyleSheet
      Caption = 'Eggplant'
      Styles.Content = cxStyle5
      Styles.Inactive = cxStyle9
      Styles.Selection = cxStyle12
      Styles.BandBackground = cxStyle1
      Styles.BandHeader = cxStyle2
      Styles.ColumnFooter = cxStyle3
      Styles.ColumnHeader = cxStyle4
      Styles.ContentEven = cxStyle6
      Styles.ContentOdd = cxStyle7
      Styles.Footer = cxStyle8
      Styles.Indicator = cxStyle10
      Styles.Preview = cxStyle11
      BuiltIn = True
    end
  end
  object ds_VentaPorHorario: TDataSource
    Left = 760
    Top = 239
  end
  object SaveDialog2: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 680
    Top = 239
  end
end
