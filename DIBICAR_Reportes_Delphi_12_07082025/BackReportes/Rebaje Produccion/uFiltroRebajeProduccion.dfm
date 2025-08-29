object frmFiltroRebajeProduccion: TfrmFiltroRebajeProduccion
  Left = 257
  Top = 161
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Reporte de rebaje de art'#237'culos por producci'#243'n'
  ClientHeight = 354
  ClientWidth = 463
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnShow = FormShow
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 8
    Top = 8
    Width = 449
    Height = 257
    TabOrder = 0
    object Label1: TLabel
      Left = 128
      Top = 24
      Width = 37
      Height = 13
      Caption = 'Desde'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 264
      Top = 24
      Width = 34
      Height = 13
      Caption = 'Hasta'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object desde: TDateTimePicker
      Left = 128
      Top = 40
      Width = 121
      Height = 25
      Date = 38916.000000000000000000
      Time = 0.643967916701512900
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 264
      Top = 40
      Width = 121
      Height = 25
      Date = 38916.000000000000000000
      Time = 0.643967916701512900
      TabOrder = 1
    end
    object cbx_bodega: TDBLookupComboBox
      Left = 128
      Top = 104
      Width = 257
      Height = 21
      KeyField = 'id_bodega'
      ListField = 'nombre'
      ListSource = D1
      TabOrder = 2
    end
    object chk_fecha: TCheckBox
      Left = 16
      Top = 48
      Width = 65
      Height = 17
      Caption = 'Fecha'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
    end
    object chk_bodega: TCheckBox
      Left = 16
      Top = 104
      Width = 89
      Height = 17
      Caption = 'Bodega'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
    end
    object chk_articulo: TCheckBox
      Left = 16
      Top = 160
      Width = 89
      Height = 17
      Caption = 'Art'#237'culo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
    end
    object cbx_articulo: TDBLookupComboBox
      Left = 128
      Top = 160
      Width = 257
      Height = 21
      KeyField = 'id_articulo'
      ListField = 'nombre'
      ListSource = D2
      TabOrder = 6
    end
    object chk_historico: TCheckBox
      Left = 16
      Top = 208
      Width = 137
      Height = 17
      Caption = 'Historico'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
    end
  end
  object Button1: TButton
    Left = 240
    Top = 312
    Width = 89
    Height = 33
    Caption = 'Salir'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 112
    Top = 312
    Width = 97
    Height = 33
    Caption = 'Procesar'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
    OnClick = Button2Click
  end
  object Panel9: TPanel
    Left = 8
    Top = 255
    Width = 449
    Height = 37
    BevelInner = bvLowered
    TabOrder = 3
    object chk_excel: TCheckBox
      Left = 16
      Top = 11
      Width = 121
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
  object D1: TDataSource
    DataSet = ADOQuery1
    Left = 384
    Top = 104
  end
  object D2: TDataSource
    DataSet = ADOQuery2
    Left = 384
    Top = 160
  end
  object Excel: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 332
    Top = 263
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 420
    Top = 263
  end
  object ADOQuery1: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select nombre, id_bodega from bodega  where merma<>1'
      'order by nombre')
    Left = 440
    Top = 104
  end
  object ADOQuery2: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select nombre, id_articulo from articulo where activo=1 and id_r' +
        'eceta is null order by nombre')
    Left = 440
    Top = 160
  end
end
