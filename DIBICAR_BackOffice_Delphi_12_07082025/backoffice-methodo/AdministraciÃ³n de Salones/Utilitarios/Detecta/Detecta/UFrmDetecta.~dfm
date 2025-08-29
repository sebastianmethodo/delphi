object FrmDetecta: TFrmDetecta
  Left = 407
  Top = 245
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Detecta Art. Faltantes'
  ClientHeight = 159
  ClientWidth = 207
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object BProcesa: TButton
    Left = 48
    Top = 40
    Width = 113
    Height = 41
    Caption = 'Procesar'
    TabOrder = 0
    OnClick = BProcesaClick
  end
  object BSale: TButton
    Left = 48
    Top = 120
    Width = 121
    Height = 33
    Cancel = True
    Caption = 'Cerrar'
    Default = True
    TabOrder = 1
    OnClick = BSaleClick
  end
  object QBusca: TQuery
    DatabaseName = 'BDPos'
    SQL.Strings = (
      'Select *'
      'From Articulo A'
      
        'Where  A.Id_Articulo Not In (Select Id_Articulo From Conversion_' +
        'Unid)')
    Left = 40
    Top = 8
    object QBuscaId_articulo: TIntegerField
      FieldName = 'Id_articulo'
    end
    object QBuscaNombre: TStringField
      FieldName = 'Nombre'
      Size = 40
    end
    object QBuscaPrecio: TCurrencyField
      FieldName = 'Precio'
    end
    object QBuscaSinicial: TFloatField
      FieldName = 'Sinicial'
    end
    object QBuscaSmin: TFloatField
      FieldName = 'Smin'
    end
    object QBuscaSmax: TFloatField
      FieldName = 'Smax'
    end
    object QBuscaId_bodega: TIntegerField
      FieldName = 'Id_bodega'
    end
    object QBuscaId_grupo: TIntegerField
      FieldName = 'Id_grupo'
    end
    object QBuscaDescripcion: TStringField
      FieldName = 'Descripcion'
      Size = 50
    end
    object QBuscaSfinal: TFloatField
      FieldName = 'Sfinal'
    end
    object QBuscaPeriodo: TIntegerField
      FieldName = 'Periodo'
    end
    object QBuscaMarca: TIntegerField
      FieldName = 'Marca'
    end
    object QBuscaImpuesto1: TFloatField
      FieldName = 'Impuesto1'
    end
    object QBuscaImpuesto2: TFloatField
      FieldName = 'Impuesto2'
    end
  end
  object Query1: TQuery
    DatabaseName = 'BDPos'
    SQL.Strings = (
      'Select MAX(Secuencia)'
      'From Stock_Bodega')
    Left = 8
    Top = 8
  end
  object Query2: TQuery
    DatabaseName = 'BDPos'
    Left = 104
    Top = 8
  end
  object Query3: TQuery
    DatabaseName = 'BDPos'
    SQL.Strings = (
      'SELECT MAX(Secuencia)'
      'FROM Stock_Bodega')
    Left = 72
    Top = 8
    object Query3MAXOFSecuencia: TIntegerField
      FieldName = 'MAX OF Secuencia'
      Origin = 'BDPOS."Stock_Bodega.DB".Secuencia'
    end
  end
  object QBusca2: TQuery
    DatabaseName = 'BDPos'
    SQL.Strings = (
      'Select *'
      'From Articulo A'
      
        'Where  A.Id_Articulo Not In(Select Id_Articulo From Stock_Bodega' +
        ')')
    Left = 8
    Top = 64
    object QBusca2Id_articulo: TIntegerField
      FieldName = 'Id_articulo'
    end
    object QBusca2Nombre: TStringField
      FieldName = 'Nombre'
      Size = 40
    end
    object QBusca2Precio: TCurrencyField
      FieldName = 'Precio'
    end
    object QBusca2Sinicial: TFloatField
      FieldName = 'Sinicial'
    end
    object QBusca2Smin: TFloatField
      FieldName = 'Smin'
    end
    object QBusca2Smax: TFloatField
      FieldName = 'Smax'
    end
    object QBusca2Id_bodega: TIntegerField
      FieldName = 'Id_bodega'
    end
    object QBusca2Id_grupo: TIntegerField
      FieldName = 'Id_grupo'
    end
    object QBusca2Descripcion: TStringField
      FieldName = 'Descripcion'
      Size = 50
    end
    object QBusca2Sfinal: TFloatField
      FieldName = 'Sfinal'
    end
    object QBusca2Periodo: TIntegerField
      FieldName = 'Periodo'
    end
    object QBusca2Marca: TIntegerField
      FieldName = 'Marca'
    end
    object QBusca2Impuesto1: TFloatField
      FieldName = 'Impuesto1'
    end
    object QBusca2Impuesto2: TFloatField
      FieldName = 'Impuesto2'
    end
  end
  object Query4: TQuery
    DatabaseName = 'BDPos'
    Left = 144
    Top = 8
  end
end
