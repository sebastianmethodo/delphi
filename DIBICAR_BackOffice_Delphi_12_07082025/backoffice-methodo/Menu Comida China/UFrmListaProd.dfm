object FrmListaProd: TFrmListaProd
  Left = 265
  Top = 166
  Caption = 'Lista de productos'
  ClientHeight = 354
  ClientWidth = 563
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 563
    Height = 281
    Align = alTop
    Caption = ' Lista de Productos Disponibles en la Base de Datos '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    object DBGrid1: TDBGrid
      Left = 2
      Top = 15
      Width = 559
      Height = 264
      Align = alClient
      DataSource = DS_ListaProd
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      ParentFont = False
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      OnDblClick = bt_seleccionaClick
      Columns = <
        item
          Expanded = False
          FieldName = 'id_producto'
          Title.Caption = 'C'#243'digo'
          Width = 42
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'descripcion'
          Title.Caption = 'Nombre'
          Width = 240
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'precio1'
          Title.Caption = 'Precio Referencia'
          Width = 93
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'id_familia'
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'nombre_familia'
          Title.Caption = 'Familia'
          Width = 242
          Visible = True
        end>
    end
    object panel_cant: TPanel
      Left = 80
      Top = 72
      Width = 401
      Height = 169
      TabOrder = 1
      Visible = False
      object Label2: TLabel
        Left = 24
        Top = 16
        Width = 52
        Height = 13
        Caption = 'Producto'
      end
      object Label3: TLabel
        Left = 24
        Top = 72
        Width = 51
        Height = 13
        Caption = 'Cantidad'
      end
      object Txt_Nombre: TEdit
        Left = 24
        Top = 32
        Width = 353
        Height = 21
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
      end
      object Txt_Cantidad: TEdit
        Left = 24
        Top = 88
        Width = 65
        Height = 21
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        Text = '1'
        OnExit = Txt_CantidadExit
        OnKeyPress = Txt_CantidadKeyPress
      end
      object bt_acepta: TButton
        Left = 160
        Top = 120
        Width = 89
        Height = 33
        Caption = 'Aceptar'
        Default = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        OnClick = bt_aceptaClick
      end
      object Txt_IdProducto: TEdit
        Left = 256
        Top = 64
        Width = 121
        Height = 21
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 3
        Text = 'Txt_IdProducto'
        Visible = False
      end
      object Txt_Precio: TEdit
        Left = 256
        Top = 88
        Width = 121
        Height = 21
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 4
        Text = 'Txt_Precio'
        Visible = False
      end
    end
  end
  object GroupBox2: TGroupBox
    Left = 0
    Top = 287
    Width = 563
    Height = 67
    Align = alBottom
    TabOrder = 1
    object Label1: TLabel
      Left = 16
      Top = 16
      Width = 33
      Height = 13
      Caption = 'Buscar'
    end
    object Txt_Busca: TEdit
      Left = 16
      Top = 32
      Width = 161
      Height = 21
      TabOrder = 0
      OnChange = Txt_BuscaChange
    end
    object bt_selecciona: TBitBtn
      Left = 352
      Top = 24
      Width = 97
      Height = 33
      Caption = 'Seleccionar'
      Kind = bkOK
      NumGlyphs = 2
      TabOrder = 1
      OnClick = bt_seleccionaClick
    end
    object bt_cancelar: TBitBtn
      Left = 456
      Top = 24
      Width = 97
      Height = 33
      Caption = 'Cancelar'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 2
      OnClick = bt_cancelarClick
    end
  end
  object DS_ListaProd: TDataSource
    DataSet = qSS_Q_ListaProd
    Left = 104
    Top = 32
  end
  object qSS_Q_ListaProd: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select p.id_producto, p.descripcion, p.precio1, p.id_familia, f.' +
        'descripcion as "nombre_familia"'
      'from producto p, familia f'
      'where p.id_familia=f.id_familia'
      'and p.activo=1')
    Left = 296
    Top = 56
    object qSS_Q_ListaProdid_producto: TIntegerField
      FieldName = 'id_producto'
    end
    object qSS_Q_ListaProddescripcion: TWideStringField
      FieldName = 'descripcion'
      Size = 200
    end
    object qSS_Q_ListaProdprecio1: TBCDField
      FieldName = 'precio1'
      Precision = 12
      Size = 2
    end
    object qSS_Q_ListaProdid_familia: TIntegerField
      FieldName = 'id_familia'
    end
    object qSS_Q_ListaProdnombre_familia: TWideStringField
      FieldName = 'nombre_familia'
      Size = 50
    end
  end
end
