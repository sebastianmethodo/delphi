object FrmCambiaXFacturar: TFrmCambiaXFacturar
  Left = 0
  Top = 0
  Caption = 'Cambiar estado consumos de Por Facturar'
  ClientHeight = 632
  ClientWidth = 1015
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnCreate = FormCreate
  TextHeight = 13
  object GrillaPorFact: TAdvStringGrid
    Left = 0
    Top = 185
    Width = 1015
    Height = 447
    Align = alClient
    ColCount = 12
    DrawingStyle = gdsClassic
    FixedCols = 0
    RowCount = 2
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goRowSelect]
    TabOrder = 2
    OnDblClick = GrillaPorFactDblClick
    ActiveCellFont.Charset = DEFAULT_CHARSET
    ActiveCellFont.Color = clWindowText
    ActiveCellFont.Height = -11
    ActiveCellFont.Name = 'Tahoma'
    ActiveCellFont.Style = [fsBold]
    ControlLook.FixedGradientHoverFrom = clGray
    ControlLook.FixedGradientHoverTo = clWhite
    ControlLook.FixedGradientDownFrom = clGray
    ControlLook.FixedGradientDownTo = clSilver
    ControlLook.DropDownHeader.Font.Charset = DEFAULT_CHARSET
    ControlLook.DropDownHeader.Font.Color = clWindowText
    ControlLook.DropDownHeader.Font.Height = -11
    ControlLook.DropDownHeader.Font.Name = 'Tahoma'
    ControlLook.DropDownHeader.Font.Style = []
    ControlLook.DropDownHeader.Visible = True
    ControlLook.DropDownHeader.Buttons = <>
    ControlLook.DropDownFooter.Font.Charset = DEFAULT_CHARSET
    ControlLook.DropDownFooter.Font.Color = clWindowText
    ControlLook.DropDownFooter.Font.Height = -11
    ControlLook.DropDownFooter.Font.Name = 'Tahoma'
    ControlLook.DropDownFooter.Font.Style = []
    ControlLook.DropDownFooter.Visible = True
    ControlLook.DropDownFooter.Buttons = <>
    ControlLook.ToggleSwitch.BackgroundBorderWidth = 1.000000000000000000
    ControlLook.ToggleSwitch.ButtonBorderWidth = 1.000000000000000000
    ControlLook.ToggleSwitch.CaptionFont.Charset = DEFAULT_CHARSET
    ControlLook.ToggleSwitch.CaptionFont.Color = clWindowText
    ControlLook.ToggleSwitch.CaptionFont.Height = -12
    ControlLook.ToggleSwitch.CaptionFont.Name = 'Segoe UI'
    ControlLook.ToggleSwitch.CaptionFont.Style = []
    ControlLook.ToggleSwitch.Shadow = False
    Filter = <>
    FilterDropDown.Font.Charset = DEFAULT_CHARSET
    FilterDropDown.Font.Color = clWindowText
    FilterDropDown.Font.Height = -11
    FilterDropDown.Font.Name = 'Tahoma'
    FilterDropDown.Font.Style = []
    FilterDropDown.TextChecked = 'Checked'
    FilterDropDown.TextUnChecked = 'Unchecked'
    FilterDropDownClear = '(All)'
    FilterEdit.TypeNames.Strings = (
      'Starts with'
      'Ends with'
      'Contains'
      'Not contains'
      'Equal'
      'Not equal'
      'Larger than'
      'Smaller than'
      'Clear')
    FixedColWidth = 75
    FixedRowHeight = 22
    FixedFont.Charset = DEFAULT_CHARSET
    FixedFont.Color = clWindowText
    FixedFont.Height = -11
    FixedFont.Name = 'Tahoma'
    FixedFont.Style = [fsBold]
    FloatFormat = '%.2f'
    HoverButtons.Buttons = <>
    HTMLSettings.ImageFolder = 'images'
    HTMLSettings.ImageBaseName = 'img'
    PrintSettings.DateFormat = 'dd/mm/yyyy'
    PrintSettings.Font.Charset = DEFAULT_CHARSET
    PrintSettings.Font.Color = clWindowText
    PrintSettings.Font.Height = -11
    PrintSettings.Font.Name = 'Tahoma'
    PrintSettings.Font.Style = []
    PrintSettings.FixedFont.Charset = DEFAULT_CHARSET
    PrintSettings.FixedFont.Color = clWindowText
    PrintSettings.FixedFont.Height = -11
    PrintSettings.FixedFont.Name = 'Tahoma'
    PrintSettings.FixedFont.Style = []
    PrintSettings.HeaderFont.Charset = DEFAULT_CHARSET
    PrintSettings.HeaderFont.Color = clWindowText
    PrintSettings.HeaderFont.Height = -11
    PrintSettings.HeaderFont.Name = 'Tahoma'
    PrintSettings.HeaderFont.Style = []
    PrintSettings.FooterFont.Charset = DEFAULT_CHARSET
    PrintSettings.FooterFont.Color = clWindowText
    PrintSettings.FooterFont.Height = -11
    PrintSettings.FooterFont.Name = 'Tahoma'
    PrintSettings.FooterFont.Style = []
    PrintSettings.PageNumSep = '/'
    SearchFooter.FindNextCaption = 'Find &next'
    SearchFooter.FindPrevCaption = 'Find &previous'
    SearchFooter.Font.Charset = DEFAULT_CHARSET
    SearchFooter.Font.Color = clWindowText
    SearchFooter.Font.Height = -11
    SearchFooter.Font.Name = 'Tahoma'
    SearchFooter.Font.Style = []
    SearchFooter.HighLightCaption = 'Highlight'
    SearchFooter.HintClose = 'Close'
    SearchFooter.HintFindNext = 'Find next occurrence'
    SearchFooter.HintFindPrev = 'Find previous occurrence'
    SearchFooter.HintHighlight = 'Highlight occurrences'
    SearchFooter.MatchCaseCaption = 'Match case'
    SearchFooter.ResultFormat = '(%d of %d)'
    Version = '9.1.2.0'
    ColWidths = (
      75
      64
      64
      64
      64
      64
      64
      64
      64
      64
      64
      64)
    RowHeights = (
      22
      22)
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1015
    Height = 185
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object GroupBox1: TGroupBox
      Left = 17
      Top = 2
      Width = 200
      Height = 167
      Caption = 'Consulta'
      TabOrder = 0
      object Label3: TLabel
        Left = 16
        Top = 54
        Width = 32
        Height = 13
        Caption = 'Hasta:'
      end
      object Label1: TLabel
        Left = 16
        Top = 23
        Width = 34
        Height = 13
        Caption = 'Desde:'
      end
      object fdesde: TDateTimePicker
        Left = 72
        Top = 17
        Width = 116
        Height = 25
        Date = 36411.000000000000000000
        Time = 0.462368981498002500
        TabOrder = 0
      end
      object fhasta: TDateTimePicker
        Left = 72
        Top = 49
        Width = 116
        Height = 25
        Date = 36411.000000000000000000
        Time = 0.463322569397860200
        TabOrder = 1
      end
      object btnconsulta: TcxButton
        Left = 93
        Top = 82
        Width = 95
        Height = 39
        Caption = 'CONSULTA'
        TabOrder = 2
        OnClick = btnconsultaClick
      end
    end
    object GroupBox3: TGroupBox
      Left = 222
      Top = 5
      Width = 475
      Height = 164
      Caption = 'Busqueda '
      TabOrder = 1
      object chk_externo: TCheckBox
        Left = 14
        Top = 22
        Width = 147
        Height = 17
        Caption = 'Personal externo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = chk_externoClick
      end
      object cbx_cliexterno: TDBLookupComboBox
        Left = 14
        Top = 45
        Width = 443
        Height = 21
        Enabled = False
        KeyField = 'id_cliente'
        ListField = 'NOMBRE'
        ListSource = DataSource2
        TabOrder = 1
      end
      object Button1: TcxButton
        Left = 365
        Top = 103
        Width = 95
        Height = 39
        Caption = 'BUSCAR'
        Enabled = False
        TabOrder = 2
        OnClick = Button1Click
      end
      object rdb_pagado: TRadioButton
        Left = 14
        Top = 79
        Width = 113
        Height = 17
        Caption = 'Pagado'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 3
      end
      object rdb_nopagado: TRadioButton
        Left = 14
        Top = 102
        Width = 113
        Height = 17
        Caption = 'No Pagado'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 4
      end
      object rdb_todo: TRadioButton
        Left = 14
        Top = 125
        Width = 113
        Height = 17
        Caption = 'Todos'
        Checked = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 5
        TabStop = True
      end
    end
    object Btnimprime: TcxButton
      Left = 848
      Top = 56
      Width = 148
      Height = 39
      Caption = 'IMPRIMIR'
      TabOrder = 2
      OnClick = BtnimprimeClick
    end
    object btnpagar: TcxButton
      Left = 848
      Top = 11
      Width = 148
      Height = 39
      Caption = 'ASOCIAR FACTURA'
      TabOrder = 3
      OnClick = btnpagarClick
    end
    object Button2: TcxButton
      Left = 848
      Top = 101
      Width = 148
      Height = 39
      Caption = 'SALIR'
      TabOrder = 4
      OnClick = Button2Click
    end
  end
  object Panelasociar: TPanel
    Left = 268
    Top = 235
    Width = 346
    Height = 206
    TabOrder = 1
    Visible = False
    object btnaceptar: TcxButton
      Left = 84
      Top = 159
      Width = 76
      Height = 30
      Caption = 'ACEPTAR'
      TabOrder = 0
      OnClick = btnaceptarClick
    end
    object btncancelar: TcxButton
      Left = 183
      Top = 159
      Width = 78
      Height = 29
      Caption = 'CANCELAR'
      TabOrder = 1
      OnClick = btncancelarClick
    end
    object GroupBox2: TGroupBox
      Left = 10
      Top = 9
      Width = 327
      Height = 136
      Caption = 'Asociar Pagos '
      TabOrder = 2
      object Label4: TLabel
        Left = 26
        Top = 32
        Width = 61
        Height = 13
        Caption = 'Nro. Factura'
      end
      object Label5: TLabel
        Left = 26
        Top = 85
        Width = 29
        Height = 13
        Caption = 'Fecha'
      end
      object Txt_NumFactura: TEdit
        Left = 26
        Top = 51
        Width = 265
        Height = 21
        NumbersOnly = True
        TabOrder = 0
      end
      object fechafactu: TDateTimePicker
        Left = 26
        Top = 104
        Width = 116
        Height = 25
        Date = 36411.000000000000000000
        Time = 0.463322569397860200
        TabOrder = 1
      end
      object Txt_NumOriginal: TEdit
        Left = 192
        Top = 88
        Width = 97
        Height = 21
        TabOrder = 2
        Visible = False
      end
    end
  end
  object QryClientes: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_cliente, nombre from clientes where tipo <> '#39'Empleado'#39)
    Left = 672
    Top = 24
    object QryClientesnombre: TWideStringField
      FieldName = 'nombre'
      Size = 250
    end
    object QryClientesid_cliente: TAutoIncField
      FieldName = 'id_cliente'
      ReadOnly = True
    end
  end
  object DataSource2: TDataSource
    DataSet = QryClientes
    Left = 624
    Top = 24
  end
  object qGrillaXFact: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select cc.id_credito, cc.id_cliente, cc.FECHA, cc.id_mesa, cc.mo' +
        'nto, c.NOMBRE, m.NUMERO_FOLIO,'
      
        'IIF(cc.FACTURADO=1, '#39'SI'#39','#39'NO'#39') AS facturado, m.RUT_PATROCINADO, ' +
        'fu.NOMBRE as [NombrePatrocinado], cc.fecha_facturacion, cc.numer' +
        'o'
      
        'from credito_cliente cc inner join clientes c on cc.ID_CLIENTE=c' +
        '.id_cliente'
      'inner join fpago_mesa f on cc.ID_MESA=f.ID_MESA'
      'inner join mesa m on cc.ID_MESA=m.ID_MESA'
      'left join funcionario fu on m.RUT_PATROCINADO=fu.RUT'
      'where f.ID_TIPOPAGO=5008 and (cc.FACTURADO=0 or cc.FACTURADO=1)'
      'and cc.fecha>='#39'2022-06-27'#39' and cc.FECHA<='#39'2022-07-01'#39
      'UNION'
      
        'select cc.id_credito, cc.id_cliente, cc.FECHA, cc.id_mesa, cc.mo' +
        'nto, c.NOMBRE, m.NUMERO_FOLIO, IIF(cc.FACTURADO=1, '#39'SI'#39','#39'NO'#39') AS' +
        ' facturado,'
      
        'm.RUT_PATROCINADO, fu.NOMBRE as [NombrePatrocinado], cc.fecha_fa' +
        'cturacion, cc.numero'
      
        'from credito_cliente cc inner join clientes c on cc.ID_CLIENTE=c' +
        '.id_cliente'
      'inner join fpago_mesahist f on cc.ID_MESA=f.ID_MESA'
      'inner join mesahist m on cc.ID_MESA=m.ID_MESA'
      'left join funcionario fu on m.RUT_PATROCINADO=fu.RUT'
      'where f.ID_TIPOPAGO=5008 and (cc.FACTURADO=0 or cc.FACTURADO=1)'
      'and cc.fecha>='#39'2022-06-27'#39' and cc.FECHA<='#39'2022-07-01'#39
      'ORDER by cc.fecha;'
      '')
    Left = 688
    Top = 152
  end
  object DataSource1: TDataSource
    DataSet = qGrillaXFact
    Left = 648
    Top = 152
  end
end
