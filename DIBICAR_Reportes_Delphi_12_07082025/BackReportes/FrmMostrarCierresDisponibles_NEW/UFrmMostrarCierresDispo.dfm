object FrmMostrarCierresDispo: TFrmMostrarCierresDispo
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Reportes Disponibles'
  ClientHeight = 644
  ClientWidth = 950
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 272
    Top = 303
    Width = 54
    Height = 13
    Caption = 'BUSQUEDA'
  end
  object DBGrid1: TDBGrid
    Left = 8
    Top = 221
    Width = 633
    Height = 377
    DataSource = DataSource1
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    OnDblClick = DBGrid1DblClick
    Columns = <
      item
        Expanded = False
        FieldName = 'FECHA'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CAJA'
        Width = 279
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ID_CIERRE'
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'ID_OPERADOR'
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'HORA_INICIO'
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'HORA_FIN'
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'TIPO_CIERRE'
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'SUBIDA_CLOUD'
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'ID_TURNO'
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'NUMERO_FOLIO'
        Visible = True
      end>
  end
  object RadioGroup1: TRadioGroup
    Left = 647
    Top = 266
    Width = 129
    Height = 73
    Caption = 'BUSCAR POR '
    Items.Strings = (
      'FECHA'
      'CAJA'
      'NRO. FOLIO')
    TabOrder = 1
    Visible = False
    OnClick = RadioGroup1Click
  end
  object Edcaja: TEdit
    Left = 647
    Top = 239
    Width = 225
    Height = 21
    TabOrder = 2
    Text = 'Edcaja'
    Visible = False
    OnChange = EdcajaChange
  end
  object edfecha: TDateTimePicker
    Left = 659
    Top = 345
    Width = 89
    Height = 25
    Date = 36518.618606597220000000
    Time = 36518.618606597220000000
    TabOrder = 3
    Visible = False
    OnExit = edfechaExit
  end
  object Button1: TButton
    Left = 197
    Top = 604
    Width = 75
    Height = 30
    Caption = 'Buscar'
    TabOrder = 4
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 354
    Top = 604
    Width = 75
    Height = 30
    Caption = 'Volver'
    TabOrder = 5
    OnClick = Button2Click
  end
  object Panel3: TPanel
    Left = 79
    Top = 8
    Width = 489
    Height = 65
    BevelInner = bvLowered
    TabOrder = 6
    object Label2: TLabel
      Left = 302
      Top = 10
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label3: TLabel
      Left = 302
      Top = 38
      Width = 32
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
    object Desde: TDateTimePicker
      Left = 342
      Top = 5
      Width = 132
      Height = 25
      Date = 36411.512032060190000000
      Time = 36411.512032060190000000
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 343
      Top = 33
      Width = 131
      Height = 25
      Date = 36411.512065046300000000
      Time = 36411.512065046300000000
      TabOrder = 1
      OnExit = hastaExit
    end
    object chk_fecha: TCheckBox
      Left = 18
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
    end
  end
  object Panel1: TPanel
    Left = 79
    Top = 79
    Width = 489
    Height = 65
    BevelInner = bvLowered
    TabOrder = 7
    object chk_caja: TCheckBox
      Left = 18
      Top = 8
      Width = 97
      Height = 17
      Caption = 'Por Caja'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_cajaClick
    end
    object cbx_caja: TDBLookupComboBox
      Left = 208
      Top = 20
      Width = 266
      Height = 22
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Tahoma'
      Font.Style = []
      KeyField = 'id_tipodocto'
      ListField = 'documento'
      ListSource = ds_Caja
      ParentFont = False
      TabOrder = 1
    end
  end
  object Panel2: TPanel
    Left = 79
    Top = 150
    Width = 489
    Height = 65
    BevelInner = bvLowered
    TabOrder = 8
    object chk_folio: TCheckBox
      Left = 18
      Top = 8
      Width = 135
      Height = 17
      Caption = 'Por N'#250'mero Folio'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_folioClick
    end
    object Txt_NumFolio: TEdit
      Left = 328
      Top = 24
      Width = 146
      Height = 21
      Enabled = False
      TabOrder = 1
      OnKeyPress = Txt_NumFolioKeyPress
    end
  end
  object DataSource1: TDataSource
    DataSet = qSS_ReportesDispo
    Left = 488
    Top = 360
  end
  object qSS_ReportesDispo: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select * from'
      ' dbo.log_cierre'
      
        '  LEFT OUTER JOIN dbo.tipo_docto ON (dbo.log_cierre.CAJA = dbo.t' +
        'ipo_docto.DOCUMENTO)'
      '  where upper(dbo.tipo_docto.DOCUMENTO) LIKE '#39'BOLETA%'#39)
    Left = 488
    Top = 416
    object qSS_ReportesDispoID_CIERRE: TAutoIncField
      FieldName = 'ID_CIERRE'
      ReadOnly = True
    end
    object qSS_ReportesDispoID_OPERADOR: TIntegerField
      FieldName = 'ID_OPERADOR'
    end
    object qSS_ReportesDispoFECHA: TDateField
      FieldName = 'FECHA'
    end
    object qSS_ReportesDispoHORA_INICIO: TBytesField
      FieldName = 'HORA_INICIO'
    end
    object qSS_ReportesDispoHORA_FIN: TBytesField
      FieldName = 'HORA_FIN'
    end
    object qSS_ReportesDispoTIPO_CIERRE: TWideStringField
      FieldName = 'TIPO_CIERRE'
    end
    object qSS_ReportesDispoCAJA: TWideStringField
      FieldName = 'CAJA'
      Size = 200
    end
    object qSS_ReportesDispoSUBIDA_CLOUD: TIntegerField
      FieldName = 'SUBIDA_CLOUD'
    end
    object qSS_ReportesDispoID_TURNO: TIntegerField
      FieldName = 'ID_TURNO'
    end
    object qSS_ReportesDispoNUMERO_FOLIO: TIntegerField
      FieldName = 'NUMERO_FOLIO'
    end
  end
  object qCaja: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select id_tipodocto,documento from tipo_docto where UPPER(docume' +
        'nto) like '#39'BOLETA%'#39)
    Left = 664
    Top = 120
  end
  object ds_Caja: TDataSource
    DataSet = qCaja
    Left = 697
    Top = 117
  end
  object Q1: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 592
    Top = 32
  end
  object Q2: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 592
    Top = 88
  end
end
