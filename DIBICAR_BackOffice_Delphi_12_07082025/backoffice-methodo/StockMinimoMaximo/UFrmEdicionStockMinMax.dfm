object FrmEdicionStockMinMax: TFrmEdicionStockMinMax
  Left = 0
  Top = 0
  AutoSize = True
  Caption = 'Edici'#243'n Stock Bodega'
  ClientHeight = 641
  ClientWidth = 522
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnActivate = FormActivate
  TextHeight = 13
  object Detalle_Bodega: TGroupBox
    Left = 0
    Top = 0
    Width = 522
    Height = 641
    Caption = 'Detalle Bodega'
    TabOrder = 0
    object Label1: TLabel
      Left = 10
      Top = 18
      Width = 43
      Height = 13
      Caption = 'Bodega :'
    end
    object Txt_bodega: TLabel
      Left = 59
      Top = 18
      Width = 39
      Height = 13
      Caption = 'Bodega '
    end
    object Label2: TLabel
      Left = 10
      Top = 35
      Width = 40
      Height = 13
      Caption = 'C'#243'digo :'
    end
    object Txt_Codigo: TLabel
      Left = 59
      Top = 35
      Width = 39
      Height = 13
      Caption = 'Bodega '
    end
    object GridBodega: TStringGrid
      Left = 3
      Top = 54
      Width = 515
      Height = 514
      ColCount = 6
      FixedCols = 0
      RowCount = 2
      Options = [goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect]
      TabOrder = 0
      OnDrawCell = GridBodegaDrawCell
      OnKeyPress = GridBodegaKeyPress
      OnSelectCell = GridBodegaSelectCell
      OnSetEditText = GridBodegaSetEditText
    end
    object Button2: TButton
      Left = 120
      Top = 589
      Width = 75
      Height = 25
      Caption = 'Grabar'
      TabOrder = 1
      OnClick = Button2Click
    end
    object Button1: TButton
      Left = 264
      Top = 589
      Width = 75
      Height = 25
      Caption = 'Cerrar'
      TabOrder = 2
      OnClick = Button1Click
    end
  end
  object DataStockBodega: TDataSource
    DataSet = qSS_QFiltro
    Left = 328
    Top = 224
  end
  object qSS_QFiltro: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'Select ar.id_articulo,ar.nombre,u.ABREV,sb.Smin,sb.smax,sb.Squie' +
        'bre'
      'from articulo ar,stock_bodega sb,conversion_unid cu,unidad u'
      'where sb.ID_ARTICULO=ar.ID_ARTICULO'
      'and cu.ID_ARTICULO=ar.ID_ARTICULO'
      ' and u.ID_UNIDAD=cu.ID_UNID_INVENTARIO')
    Left = 408
    Top = 224
  end
end
