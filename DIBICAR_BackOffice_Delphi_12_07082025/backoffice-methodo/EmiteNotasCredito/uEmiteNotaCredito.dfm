object frmEmiteNotaCredito: TfrmEmiteNotaCredito
  Left = 239
  Top = 165
  BorderIcons = []
  Caption = 'Emisi'#243'n de Notas de Cr'#233'dito'
  ClientHeight = 476
  ClientWidth = 692
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnShow = FormShow
  TextHeight = 13
  object pnl_clientes: TPanel
    Left = 17
    Top = 36
    Width = 649
    Height = 409
    TabOrder = 2
    object Label9: TLabel
      Left = 16
      Top = 16
      Width = 57
      Height = 16
      Caption = 'Clientes'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label17: TLabel
      Left = 184
      Top = 323
      Width = 31
      Height = 13
      Caption = 'Desde'
    end
    object Label19: TLabel
      Left = 320
      Top = 323
      Width = 28
      Height = 13
      Caption = 'Hasta'
    end
    object Label20: TLabel
      Left = 16
      Top = 360
      Width = 126
      Height = 13
      Caption = 'Buscar por Nombre Cliente'
    end
    object btn_muestra_guias: TcxButton
      Left = 344
      Top = 368
      Width = 153
      Height = 33
      Caption = 'Documentos Anulados'
      TabOrder = 0
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btn_muestra_guiasClick
    end
    object btn_muestra_facturas: TcxButton
      Left = 184
      Top = 368
      Width = 153
      Height = 33
      Caption = 'Documentos Ticket'
      TabOrder = 1
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btn_muestra_facturasClick
    end
    object Button4: TcxButton
      Left = 528
      Top = 368
      Width = 97
      Height = 33
      Caption = 'Cancelar'
      TabOrder = 2
      OnClick = Button4Click
    end
    object txt_busca: TEdit
      Left = 16
      Top = 376
      Width = 153
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      Text = 'txt_busca'
      OnChange = txt_buscaChange
    end
    object desde: TDateTimePicker
      Left = 184
      Top = 336
      Width = 113
      Height = 25
      Date = 37462.000000000000000000
      Time = 0.678917824101517900
      TabOrder = 5
    end
    object hasta: TDateTimePicker
      Left = 320
      Top = 336
      Width = 105
      Height = 25
      Date = 37462.000000000000000000
      Time = 0.679020358802517900
      TabOrder = 4
    end
    object sg_clientes: TAdvStringGrid
      Left = 17
      Top = 51
      Width = 624
      Height = 266
      DrawingStyle = gdsClassic
      RowCount = 5
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 6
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
        64
        64
        64
        64
        64)
      RowHeights = (
        22
        22
        22
        22
        22)
    end
  end
  object pnl_sombra: TPanel
    Left = 24
    Top = 360
    Width = 57
    Height = 33
    BevelOuter = bvNone
    Color = clInactiveCaption
    TabOrder = 1
  end
  object pnl_factura: TPanel
    Left = 17
    Top = 91
    Width = 649
    Height = 321
    TabOrder = 4
    object Label10: TLabel
      Left = 16
      Top = 8
      Width = 135
      Height = 16
      Caption = 'N '#186' Nota de Cr'#233'dito'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label11: TLabel
      Left = 448
      Top = 264
      Width = 38
      Height = 16
      Caption = 'Neto:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lbl_neto: TLabel
      Left = 544
      Top = 264
      Width = 41
      Height = 16
      Alignment = taRightJustify
      Caption = 'Total:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label12: TLabel
      Left = 457
      Top = 280
      Width = 29
      Height = 16
      Caption = 'IVA:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lbl_iva: TLabel
      Left = 544
      Top = 280
      Width = 41
      Height = 16
      Alignment = taRightJustify
      Caption = 'Total:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label16: TLabel
      Left = 445
      Top = 296
      Width = 41
      Height = 16
      Caption = 'Total:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lbl_total: TLabel
      Left = 544
      Top = 296
      Width = 41
      Height = 16
      Alignment = taRightJustify
      Caption = 'Total:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label13: TLabel
      Left = 208
      Top = 8
      Width = 44
      Height = 16
      Caption = 'Fecha'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label18: TLabel
      Left = 392
      Top = 9
      Width = 146
      Height = 16
      Caption = 'Tipo de Nota Cr'#233'dito'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object txt_nfactura: TEdit
      Left = 13
      Top = 27
      Width = 113
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      Text = 'txt_nfactura'
      OnKeyPress = txt_nfacturaKeyPress
    end
    object Button2: TcxButton
      Left = 320
      Top = 288
      Width = 97
      Height = 25
      Caption = 'Salir'
      TabOrder = 1
      OnClick = Button2Click
    end
    object btn_facturar: TcxButton
      Left = 216
      Top = 288
      Width = 97
      Height = 25
      Caption = 'Generar Nota'
      TabOrder = 2
      OnClick = btn_facturarClick
    end
    object cbx_fecha: TDateTimePicker
      Left = 206
      Top = 27
      Width = 145
      Height = 24
      Date = 38877.000000000000000000
      Time = 0.727729664402431800
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
    end
    object cbx_tipo_docto: TDBLookupComboBox
      Left = 392
      Top = 28
      Width = 201
      Height = 21
      KeyField = 'id_tipodocto'
      ListField = 'documento'
      ListSource = D1
      TabOrder = 3
      OnExit = cbx_tipo_doctoExit
      OnKeyPress = cbx_tipo_doctoKeyPress
    end
    object sg_facturar: TAdvStringGrid
      Left = 16
      Top = 62
      Width = 625
      Height = 195
      ColCount = 8
      DrawingStyle = gdsClassic
      FixedCols = 0
      RowCount = 7
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      GridLineColor = 14474202
      GridFixedLineColor = 14474202
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ActiveCellColor = 10344697
      ActiveCellColorTo = 6210033
      ColumnHeaders.Strings = (
        'N'#176' Cuenta'
        'N'#176' Documento'
        'Descripci'#243'n'
        'Cantidad'
        'Neto'
        'IVA'
        'Sub Total'
        'id tipodocto')
      ControlLook.FixedGradientFrom = 16250613
      ControlLook.FixedGradientTo = 16250613
      ControlLook.FixedGradientMirrorFrom = 16250613
      ControlLook.FixedGradientMirrorTo = 16250613
      ControlLook.FixedGradientHoverFrom = 15000287
      ControlLook.FixedGradientHoverTo = 14406605
      ControlLook.FixedGradientHoverMirrorFrom = 14406605
      ControlLook.FixedGradientHoverMirrorTo = 13813180
      ControlLook.FixedGradientHoverBorder = 12033927
      ControlLook.FixedGradientDownFrom = 14991773
      ControlLook.FixedGradientDownTo = 14991773
      ControlLook.FixedGradientDownMirrorFrom = 14991773
      ControlLook.FixedGradientDownMirrorTo = 14991773
      ControlLook.FixedGradientDownBorder = 14991773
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
      FixedColWidth = 92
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
      Look = glCustom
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
      SearchFooter.Color = 16250613
      SearchFooter.ColorTo = 16250613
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
      SelectionColor = 14327846
      SelectionTextColor = clWhite
      Version = '9.1.2.0'
      ColWidths = (
        92
        90
        182
        64
        66
        71
        81
        88)
      RowHeights = (
        22
        22
        22
        22
        22
        22
        22)
    end
  end
  object GB_guias: TGroupBox
    Left = 0
    Top = 116
    Width = 689
    Height = 329
    TabOrder = 3
    Visible = False
    object lbl_docs: TLabel
      Left = 16
      Top = 8
      Width = 67
      Height = 20
      Caption = 'lbl_docs'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object btn_accion: TcxButton
      Left = 312
      Top = 289
      Width = 201
      Height = 33
      Caption = 'Pagar Facturas'
      TabOrder = 0
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btn_accionClick
    end
    object chk_modo: TCheckBox
      Left = 272
      Top = 11
      Width = 161
      Height = 17
      Caption = 'Tambi'#233'n Mostrar Facturadas'
      TabOrder = 1
      Visible = False
      OnClick = chk_modoClick
    end
    object btn_salir: TcxButton
      Left = 560
      Top = 288
      Width = 121
      Height = 33
      Caption = 'Salir'
      TabOrder = 3
      OnClick = btn_salirClick
    end
    object btn_cambio: TcxButton
      Left = 8
      Top = 289
      Width = 225
      Height = 33
      Caption = 'Documentos Anulados'
      TabOrder = 2
      Visible = False
      OnClick = btn_cambioClick
    end
    object sg_docs: TAdvStringGrid
      Left = 16
      Top = 34
      Width = 665
      Height = 250
      ColCount = 6
      DrawingStyle = gdsClassic
      RowCount = 5
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      OnClick = sg_docsClick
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
        64
        64
        64
        64
        64
        64)
      RowHeights = (
        22
        22
        22
        22
        22)
    end
  end
  object GB_cliente: TGroupBox
    Left = 0
    Top = 0
    Width = 689
    Height = 121
    Caption = 'Datos Cliente'
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 25
      Width = 11
      Height = 13
      Caption = 'ID'
    end
    object Label2: TLabel
      Left = 112
      Top = 24
      Width = 111
      Height = 13
      Caption = 'Nombre / Raz'#243'n Social'
    end
    object Label3: TLabel
      Left = 464
      Top = 24
      Width = 32
      Height = 13
      Caption = 'R.U.T.'
    end
    object ID: TLabel
      Left = 16
      Top = 44
      Width = 11
      Height = 13
      Caption = 'ID'
    end
    object Label4: TLabel
      Left = 16
      Top = 72
      Width = 45
      Height = 13
      Caption = 'Direcci'#243'n'
    end
    object Label5: TLabel
      Left = 264
      Top = 72
      Width = 39
      Height = 13
      Caption = 'Comuna'
    end
    object Label6: TLabel
      Left = 400
      Top = 72
      Width = 19
      Height = 13
      Caption = 'Giro'
    end
    object Label7: TLabel
      Left = 584
      Top = 24
      Width = 42
      Height = 13
      Caption = 'Tel'#233'fono'
    end
    object Label8: TLabel
      Left = 584
      Top = 72
      Width = 33
      Height = 13
      Caption = 'Ciudad'
    end
    object txt_nombre: TEdit
      Left = 56
      Top = 40
      Width = 233
      Height = 21
      TabOrder = 0
      Text = 'txt_nombre'
    end
    object txt_apellidos: TEdit
      Left = 288
      Top = 40
      Width = 169
      Height = 21
      TabOrder = 1
      Text = 'txt_apellidos'
    end
    object txt_rut: TEdit
      Left = 464
      Top = 40
      Width = 113
      Height = 21
      TabOrder = 2
      Text = 'txt_rut'
    end
    object txt_direccion: TEdit
      Left = 16
      Top = 88
      Width = 241
      Height = 21
      TabOrder = 3
      Text = 'txt_direccion'
    end
    object txt_comuna: TEdit
      Left = 264
      Top = 88
      Width = 129
      Height = 21
      TabOrder = 4
      Text = 'txt_comuna'
    end
    object txt_giro: TEdit
      Left = 400
      Top = 88
      Width = 177
      Height = 21
      TabOrder = 5
      Text = 'txt_giro'
    end
    object txt_fono: TEdit
      Left = 584
      Top = 40
      Width = 97
      Height = 21
      TabOrder = 6
      Text = 'txt_fono'
    end
    object txt_ciudad: TEdit
      Left = 584
      Top = 88
      Width = 97
      Height = 21
      TabOrder = 7
      Text = 'txt_ciudad'
    end
    object btn_busca: TcxButton
      Left = 56
      Top = 12
      Width = 49
      Height = 25
      Caption = 'Buscar'
      TabOrder = 8
      OnClick = btn_buscaClick
    end
  end
  object D1: TDataSource
    DataSet = qSS_Qtipo_docto
    Left = 528
    Top = 200
  end
  object qSS_Qtipo_docto: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_tipodocto, documento from tipo_docto where factor=4')
    Left = 472
    Top = 198
  end
end
