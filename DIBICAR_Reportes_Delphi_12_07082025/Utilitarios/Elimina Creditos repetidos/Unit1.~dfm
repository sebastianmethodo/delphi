object Form1: TForm1
  Left = 287
  Top = 126
  Width = 585
  Height = 375
  Caption = 'Form1'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 64
    Top = 16
    Width = 447
    Height = 29
    Caption = 'Eliminación de Venta Historica Repetidas'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -24
    Font.Name = 'Book Antiqua'
    Font.Style = [fsBold, fsItalic]
    ParentFont = False
  end
  object barra: TGauge
    Left = 8
    Top = 328
    Width = 561
    Height = 17
    ForeColor = clBlue
    Progress = 0
  end
  object Label2: TLabel
    Left = 8
    Top = 48
    Width = 44
    Height = 13
    Caption = 'id_mesas'
  end
  object Label3: TLabel
    Left = 296
    Top = 48
    Width = 69
    Height = 13
    Caption = 'VentaHistorica'
  end
  object DBGrid2: TDBGrid
    Left = 292
    Top = 70
    Width = 281
    Height = 219
    DataSource = DataSource1
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
  end
  object Button1: TButton
    Left = 96
    Top = 296
    Width = 89
    Height = 25
    Caption = '1. Correr Query'
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button3: TButton
    Left = 208
    Top = 296
    Width = 105
    Height = 25
    Caption = '2. Corregir VentaHist'
    Enabled = False
    TabOrder = 2
    OnClick = Button3Click
  end
  object Button4: TButton
    Left = 498
    Top = 296
    Width = 75
    Height = 25
    Caption = 'Salir'
    TabOrder = 3
    OnClick = Button4Click
  end
  object StringGrid1: TStringGrid
    Left = 8
    Top = 72
    Width = 273
    Height = 217
    ColCount = 1
    FixedCols = 0
    RowCount = 2
    TabOrder = 4
    ColWidths = (
      112)
  end
  object ventahist: TTable
    Active = True
    DatabaseName = 'bdpos'
    TableName = 'VentaHist.DB'
    Left = 514
    Top = 296
    object ventahistId_mesa: TIntegerField
      DisplayLabel = 'mesa'
      DisplayWidth = 6
      FieldName = 'Id_mesa'
    end
    object ventahistId_operador: TIntegerField
      DisplayLabel = 'oper'
      DisplayWidth = 5
      FieldName = 'Id_operador'
    end
    object ventahistId_producto: TIntegerField
      DisplayLabel = 'prod'
      DisplayWidth = 5
      FieldName = 'Id_producto'
    end
    object ventahistHora: TTimeField
      DisplayWidth = 9
      FieldName = 'Hora'
    end
    object ventahistFecha: TDateField
      DisplayWidth = 12
      FieldName = 'Fecha'
    end
    object ventahistDesc_prod: TStringField
      FieldName = 'Desc_prod'
      Size = 50
    end
    object ventahistPrecioUnit: TCurrencyField
      FieldName = 'PrecioUnit'
    end
    object ventahistCantidad: TIntegerField
      FieldName = 'Cantidad'
    end
    object ventahistId_Periodo: TIntegerField
      FieldName = 'Id_Periodo'
    end
    object ventahistId_familia: TIntegerField
      FieldName = 'Id_familia'
    end
  end
  object DataSource1: TDataSource
    DataSet = ventahist
    Left = 546
    Top = 296
  end
  object Query1: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'select distinct id_mesa '
      'from ventahist')
    Left = 8
    Top = 296
  end
  object DataSource2: TDataSource
    DataSet = Query1
    Left = 40
    Top = 296
  end
  object mesa: TTable
    Active = True
    DatabaseName = 'bdpos'
    IndexFieldNames = 'Id_Mesa'
    TableName = 'MesaHist.DB'
    Left = 400
    Top = 296
    object mesaId_Mesa: TIntegerField
      FieldName = 'Id_Mesa'
    end
    object mesaCreador: TIntegerField
      FieldName = 'Creador'
    end
    object mesaAbierta: TTimeField
      FieldName = 'Abierta'
    end
    object mesaCerrada: TTimeField
      FieldName = 'Cerrada'
    end
    object mesaNumero: TIntegerField
      FieldName = 'Numero'
    end
    object mesaInvitados: TIntegerField
      FieldName = 'Invitados'
    end
    object mesaConsumo: TIntegerField
      FieldName = 'Consumo'
    end
    object mesaPropina: TIntegerField
      FieldName = 'Propina'
    end
    object mesaFecha: TDateField
      FieldName = 'Fecha'
    end
    object mesaDescuento: TFloatField
      FieldName = 'Descuento'
    end
    object mesaTipo_Docto: TStringField
      FieldName = 'Tipo_Docto'
    end
    object mesaNdoc: TStringField
      FieldName = 'Ndoc'
      Size = 30
    end
  end
  object Query2: TQuery
    DatabaseName = 'bdpos'
    Left = 448
    Top = 296
  end
end
