object FrmNuevasGuias: TFrmNuevasGuias
  Left = 0
  Top = 0
  Caption = 'FrmNuevasGuias'
  ClientHeight = 480
  ClientWidth = 765
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poMainFormCenter
  OnShow = FormShow
  TextHeight = 15
  object Proveedor: TLabel
    Left = 8
    Top = 64
    Width = 93
    Height = 16
    Alignment = taRightJustify
    Caption = 'Proveedor:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label1: TLabel
    Left = 8
    Top = 12
    Width = 93
    Height = 24
    Caption = 'N'#176' Factura:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object db_NuevasGuias: TDBGrid
    Left = 8
    Top = 105
    Width = 745
    Height = 296
    DataSource = ds_NuevasGuias
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    ParentShowHint = False
    ShowHint = True
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    OnCellClick = db_NuevasGuiasCellClick
    Columns = <
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'nguia'
        Title.Alignment = taCenter
        Title.Caption = 'N'#176' Guia'
        Width = 77
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'nombre'
        Title.Caption = 'Proveedor'
        Width = 297
        Visible = True
      end
      item
        Alignment = taLeftJustify
        Expanded = False
        FieldName = 'rut'
        Title.Caption = 'Rut'
        Width = 102
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'fecha'
        Title.Caption = 'F. Guia'
        Width = 67
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'suma'
        Title.Alignment = taCenter
        Title.Caption = 'Total Bruto'
        Width = 63
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'id_proveedor'
        Visible = False
      end>
  end
  object txt_NomProveedor: TEdit
    Left = 107
    Top = 60
    Width = 646
    Height = 23
    ReadOnly = True
    TabOrder = 1
  end
  object cxButton1: TcxButton
    Left = 176
    Top = 424
    Width = 153
    Height = 25
    Caption = 'Asociar Guias'
    TabOrder = 2
    OnClick = cxButton1Click
  end
  object cxButton2: TcxButton
    Left = 408
    Top = 424
    Width = 153
    Height = 25
    Caption = 'Cancelar'
    TabOrder = 3
    OnClick = cxButton2Click
  end
  object txt_NumFactura: TEdit
    Left = 107
    Top = 8
    Width = 206
    Height = 33
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    ReadOnly = True
    TabOrder = 4
  end
  object q_NuevasGruias: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select g.id_guia, g.nguia,p.nombre,p.rut,g.fecha, ROUND(sum(dg.p' +
        'recio2 * dg.cantidad2 - dg.desc_monto + dg.recargo_monto) '
      
        '+ sum((dg.precio2 * dg.cantidad2 - dg.desc_monto + dg.recargo_mo' +
        'nto)  * (a.impuesto1 / 100)) '
      
        '+ sum((dg.precio2 * dg.cantidad2 - dg.desc_monto) * (a.impuesto2' +
        ' / 100)),0) as suma, p.id_proveedor '
      'from detalle_guia dg, guia g, articulo a, proveedor p '
      
        'where (g.id_factura = -1 or  g.id_factura is null) and dg.id_art' +
        'iculo = a.id_articulo and g.estado <> '#39'R'#39' '
      
        'and g.id_proveedor = p.id_proveedor and g.id_guia = dg.id_guia a' +
        'nd g.id_proveedor=1116'
      
        'group by g.id_guia, g.nguia,p.nombre,p.rut,g.fecha, p.id_proveed' +
        'or '
      'order by p.nombre, g.fecha desc, g.nguia desc')
    Left = 633
    Top = 416
    object q_NuevasGruiasid_guia: TAutoIncField
      FieldName = 'id_guia'
      ReadOnly = True
    end
    object q_NuevasGruiasnguia: TWideStringField
      FieldName = 'nguia'
      Size = 30
    end
    object q_NuevasGruiasnombre: TWideStringField
      FieldName = 'nombre'
      Size = 200
    end
    object q_NuevasGruiasrut: TIntegerField
      FieldName = 'rut'
    end
    object q_NuevasGruiasfecha: TDateField
      FieldName = 'fecha'
    end
    object q_NuevasGruiassuma: TFloatField
      FieldName = 'suma'
      ReadOnly = True
    end
    object q_NuevasGruiasid_proveedor: TAutoIncField
      FieldName = 'id_proveedor'
      ReadOnly = True
    end
  end
  object ds_NuevasGuias: TDataSource
    DataSet = q_NuevasGruias
    Left = 673
    Top = 416
  end
end
