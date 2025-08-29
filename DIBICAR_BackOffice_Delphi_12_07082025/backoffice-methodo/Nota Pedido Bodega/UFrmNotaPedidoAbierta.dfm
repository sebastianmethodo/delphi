object FrmNotaPedidoAbierta: TFrmNotaPedidoAbierta
  Left = 0
  Top = 0
  Caption = 'Notas de Pedido Abiertas'
  ClientHeight = 515
  ClientWidth = 912
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnCreate = FormCreate
  TextHeight = 13
  object Se: TLabel
    Left = 16
    Top = 67
    Width = 725
    Height = 19
    Caption = 
      'Se ha detectado que las siguientes notas de pedido, se encuentra' +
      'n en estado "Abiartas desde otro PC".'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object Label1: TLabel
    Left = 16
    Top = 24
    Width = 91
    Height = 23
    Caption = 'Atenci'#243'n:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label2: TLabel
    Left = 16
    Top = 100
    Width = 804
    Height = 19
    Caption = 
      'Para cerrarlas o cambiar de estado, seleccione las que se deben ' +
      'cerrar, y haga click en el bot'#243'n "Cambiar Estado".'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object Button1: TcxButton
    Left = 256
    Top = 448
    Width = 105
    Height = 41
    Caption = 'Cambiar Estado'
    TabOrder = 0
    OnClick = Button1Click
  end
  object Button2: TcxButton
    Left = 496
    Top = 448
    Width = 105
    Height = 41
    Caption = 'Volver'
    TabOrder = 1
    OnClick = Button2Click
  end
  object grilla_notaabierta: TAdvStringGrid
    Left = 23
    Top = 143
    Width = 881
    Height = 282
    ColCount = 6
    DrawingStyle = gdsClassic
    FixedCols = 0
    RowCount = 2
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    OnCanEditCell = grilla_notaabiertaCanEditCell
    ActiveCellFont.Charset = DEFAULT_CHARSET
    ActiveCellFont.Color = clWindowText
    ActiveCellFont.Height = -11
    ActiveCellFont.Name = 'Tahoma'
    ActiveCellFont.Style = [fsBold]
    ColumnHeaders.Strings = (
      'Id Nota Pedido'
      'Descripci'#243'n Nota Pedido'
      'Nombre Operador'
      'Fecha'
      'Nombre Estaci'#243'n de Trabajo'
      'Selecci'#243'n')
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
    FixedColWidth = 102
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
    SelectionTextColor = clWindowText
    Version = '9.1.2.0'
    ColWidths = (
      102
      278
      133
      99
      130
      88)
    RowHeights = (
      22
      22)
  end
  object Q1: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select t.id_pedido as PEDIDO, b.nombre as ORIGEN,bb.nombre as DE' +
        'STINO,t.descripcion,t.observacion,t.fecha_ingreso as INGRESO,op.' +
        'login as INGRESA,'
      
        '(CASE WHEN t.op_autoriza=0 THEN '#39'PENDIENTE'#39' else '#39'Autorizada'#39'END' +
        ') as AUTORIZA,'
      
        '(CASE WHEN t.estado=0 THEN '#39'PENDIENTE'#39' ELSE '#39'PROCESADA'#39' END ) as' +
        ' ESTADO'
      'from nota_pedido t, bodega b,bodega bb,operador op'
      'where b.id_bodega=t.bodega_origen'
      'and bb.id_bodega=t.bodega_destino'
      'and op.ID_OPERADOR=t.op_ingresa')
    Left = 24
    Top = 448
    object Q1PEDIDO: TAutoIncField
      FieldName = 'PEDIDO'
      ReadOnly = True
    end
    object Q1ORIGEN: TWideStringField
      FieldName = 'ORIGEN'
      Size = 60
    end
    object Q1DESTINO: TWideStringField
      FieldName = 'DESTINO'
      Size = 60
    end
    object Q1descripcion: TWideStringField
      FieldName = 'descripcion'
      Size = 50
    end
    object Q1observacion: TWideStringField
      FieldName = 'observacion'
      Size = 100
    end
    object Q1INGRESO: TDateField
      FieldName = 'INGRESO'
    end
    object Q1INGRESA: TWideStringField
      FieldName = 'INGRESA'
      Size = 8
    end
    object Q1AUTORIZA: TStringField
      FieldName = 'AUTORIZA'
      ReadOnly = True
      Size = 10
    end
    object Q1ESTADO: TStringField
      FieldName = 'ESTADO'
      ReadOnly = True
      Size = 9
    end
  end
end
