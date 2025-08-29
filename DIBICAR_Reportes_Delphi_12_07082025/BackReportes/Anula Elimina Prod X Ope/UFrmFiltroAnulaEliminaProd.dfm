object FrmFiltroAnulaEliminaProd: TFrmFiltroAnulaEliminaProd
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Reporte Anulaci'#243'n y Eliminaci'#243'n de Productos'
  ClientHeight = 522
  ClientWidth = 404
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnCreate = FormCreate
  TextHeight = 13
  object Panel3: TPanel
    Left = 8
    Top = 2
    Width = 388
    Height = 75
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 218
      Top = 19
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label2: TLabel
      Left = 218
      Top = 45
      Width = 32
      Height = 13
      Caption = 'Hasta:'
    end
    object Label5: TLabel
      Left = 10
      Top = 43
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
      Left = 255
      Top = 10
      Width = 122
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.512032060199999300
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 256
      Top = 41
      Width = 122
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.512065046299540000
      TabOrder = 1
      OnExit = hastaExit
    end
    object chk_fecha: TCheckBox
      Left = 16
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
  object Panel5: TPanel
    Left = 8
    Top = 83
    Width = 388
    Height = 87
    BevelInner = bvLowered
    TabOrder = 1
    object Label7: TLabel
      Left = 203
      Top = 37
      Width = 170
      Height = 13
      Caption = 'Selecione el Operador de su inter'#233's'
    end
    object chk_operador: TCheckBox
      Left = 16
      Top = 8
      Width = 181
      Height = 17
      Caption = 'Por Operador (quien digita)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_operadorClick
    end
    object cbx_operador: TDBLookupComboBox
      Left = 176
      Top = 52
      Width = 201
      Height = 21
      Enabled = False
      KeyField = 'id_operador'
      ListField = 'nombre'
      ListSource = dsOp
      TabOrder = 1
    end
  end
  object Panel1: TPanel
    Left = 8
    Top = 271
    Width = 388
    Height = 65
    BevelInner = bvLowered
    TabOrder = 2
    object Label3: TLabel
      Left = 185
      Top = 16
      Width = 190
      Height = 13
      Caption = 'Selecione el tipo de acci'#243'n de su inter'#233's'
    end
    object chk_accion: TCheckBox
      Left = 16
      Top = 8
      Width = 137
      Height = 17
      Caption = 'Por Acci'#243'n'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_accionClick
    end
    object cbx_accion: TComboBox
      Left = 228
      Top = 35
      Width = 145
      Height = 21
      Style = csDropDownList
      Enabled = False
      TabOrder = 1
      Items.Strings = (
        'ANULA'
        'ELIMINA')
    end
  end
  object Button2: TButton
    Left = 236
    Top = 478
    Width = 75
    Height = 30
    Cancel = True
    Caption = '&Salir'
    TabOrder = 3
    OnClick = Button2Click
  end
  object Button1: TButton
    Left = 75
    Top = 478
    Width = 75
    Height = 30
    Caption = '&Procesar'
    Default = True
    TabOrder = 4
    OnClick = Button1Click
  end
  object Panel2: TPanel
    Left = 8
    Top = 342
    Width = 388
    Height = 65
    BevelInner = bvLowered
    TabOrder = 5
    object Label4: TLabel
      Left = 213
      Top = 16
      Width = 160
      Height = 13
      Caption = 'Selecciones el turno de su inter'#233's'
    end
    object chk_turno: TCheckBox
      Left = 16
      Top = 8
      Width = 137
      Height = 17
      Caption = 'Por Turno'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_turnoClick
    end
    object cb_turno: TComboBox
      Left = 304
      Top = 35
      Width = 69
      Height = 21
      Style = csDropDownList
      Enabled = False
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
        '10'
        '')
    end
  end
  object Panel9: TPanel
    Left = 8
    Top = 423
    Width = 388
    Height = 37
    BevelInner = bvLowered
    TabOrder = 6
    object chk_excel: TCheckBox
      Left = 12
      Top = 11
      Width = 118
      Height = 17
      Caption = 'Exportar a Excel'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
  end
  object Panel4: TPanel
    Left = 8
    Top = 177
    Width = 388
    Height = 87
    BevelInner = bvLowered
    TabOrder = 7
    object Label6: TLabel
      Left = 203
      Top = 37
      Width = 170
      Height = 13
      Caption = 'Selecione el Operador de su inter'#233's'
    end
    object chk_ope_ejecuta: TCheckBox
      Left = 16
      Top = 8
      Width = 257
      Height = 17
      Caption = 'Por Operador (quien realiza la acci'#243'n)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_ope_ejecutaClick
    end
    object cbx_op_ejecuta: TDBLookupComboBox
      Left = 176
      Top = 52
      Width = 201
      Height = 21
      Enabled = False
      KeyField = 'id_operador'
      ListField = 'nombre'
      ListSource = dsOpAcciona
      TabOrder = 1
    end
  end
  object dsOp: TDataSource
    DataSet = qOp
    Left = 400
    Top = 99
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 342
    Top = 440
  end
  object Excel: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 301
    Top = 440
  end
  object dsOpAcciona: TDataSource
    DataSet = qOpAcciona
    Left = 400
    Top = 198
  end
  object qOp: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_operador, nombre from operador order by nombre')
    Left = 439
    Top = 104
  end
  object qOpAcciona: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_operador, nombre from operador order by nombre')
    Left = 447
    Top = 192
  end
end
