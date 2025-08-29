object FrmBuscaProductos: TFrmBuscaProductos
  Left = 0
  Top = 0
  AutoSize = True
  Caption = 'Edici'#243'n Productos'
  ClientHeight = 300
  ClientWidth = 777
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnActivate = FormActivate
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 415
    Height = 55
    TabOrder = 0
    object Label1: TLabel
      Left = 12
      Top = 22
      Width = 78
      Height = 13
      Caption = 'Buscar Producto'
    end
    object DBLookupComboBox1: TDBLookupComboBox
      Left = 265
      Top = 22
      Width = 145
      Height = 21
      KeyField = 'id_producto'
      ListField = 'descripcion'
      ListSource = DataBProducto
      TabOrder = 0
      Visible = False
    end
    object Txt_Nombre: TEdit
      Left = 96
      Top = 19
      Width = 209
      Height = 21
      Hint = 'Digite el nombre del producto'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnChange = Txt_NombreChange
    end
  end
  object GroupBox2: TGroupBox
    Left = 416
    Top = 0
    Width = 361
    Height = 300
    Caption = 'Detalle Producto'
    TabOrder = 1
    object Label2: TLabel
      Left = 7
      Top = 26
      Width = 32
      Height = 13
      Caption = 'Familia'
    end
    object Label3: TLabel
      Left = 7
      Top = 50
      Width = 33
      Height = 13
      Caption = 'C'#243'digo'
    end
    object Label4: TLabel
      Left = 110
      Top = 53
      Width = 28
      Height = 13
      Caption = 'Costo'
    end
    object Label5: TLabel
      Left = 7
      Top = 79
      Width = 43
      Height = 13
      Caption = 'Producto'
    end
    object Label6: TLabel
      Left = 70
      Top = 96
      Width = 38
      Height = 13
      Caption = 'Precio 1'
    end
    object Label9: TLabel
      Left = 152
      Top = 96
      Width = 38
      Height = 13
      Caption = 'Precio 2'
    end
    object Label10: TLabel
      Left = 228
      Top = 96
      Width = 38
      Height = 13
      Caption = 'Precio 3'
    end
    object Label11: TLabel
      Left = 7
      Top = 143
      Width = 26
      Height = 13
      Caption = 'Clase'
    end
    object Label12: TLabel
      Left = 198
      Top = 50
      Width = 30
      Height = 13
      Caption = 'Activo'
    end
    object Label13: TLabel
      Left = 5
      Top = 222
      Width = 30
      Height = 13
      Caption = 'Tablet'
    end
    object Label14: TLabel
      Left = 127
      Top = 219
      Width = 42
      Height = 13
      Caption = 'Prioridad'
    end
    object Label15: TLabel
      Left = 7
      Top = 199
      Width = 34
      Height = 13
      Caption = 'Receta'
    end
    object Label16: TLabel
      Left = 7
      Top = 168
      Width = 54
      Height = 13
      Caption = 'Familia Req'
    end
    object Label17: TLabel
      Left = 245
      Top = 168
      Width = 54
      Height = 13
      Caption = 'Requeridos'
    end
    object Txt_NombreP: TEdit
      Left = 70
      Top = 72
      Width = 215
      Height = 21
      TabOrder = 0
      OnExit = Txt_NombrePExit
    end
    object Txt_Precio1: TEdit
      Left = 70
      Top = 111
      Width = 57
      Height = 21
      TabOrder = 1
      OnExit = Txt_Precio1Exit
      OnKeyPress = Txt_Precio1KeyPress
    end
    object Txt_Precio2: TEdit
      Left = 152
      Top = 111
      Width = 57
      Height = 21
      TabOrder = 2
      OnExit = Txt_Precio2Exit
      OnKeyPress = Txt_Precio2KeyPress
    end
    object Txt_Precio3: TEdit
      Left = 228
      Top = 111
      Width = 57
      Height = 21
      TabOrder = 3
      OnExit = Txt_Precio3Exit
      OnKeyPress = Txt_Precio3KeyPress
    end
    object CBXActivo: TComboBox
      Left = 244
      Top = 45
      Width = 41
      Height = 21
      TabOrder = 4
    end
    object ComboClase: TDBLookupComboBox
      Left = 70
      Top = 136
      Width = 215
      Height = 21
      KeyField = 'id_claseproducto'
      ListField = 'nombre'
      ListSource = DataClase
      TabOrder = 5
    end
    object Txt_NombreF: TEdit
      Left = 70
      Top = 18
      Width = 215
      Height = 21
      Enabled = False
      TabOrder = 6
    end
    object Txt_Codigo: TEdit
      Left = 70
      Top = 45
      Width = 36
      Height = 21
      Enabled = False
      TabOrder = 7
    end
    object BtnActualiza: TButton
      Left = 71
      Top = 259
      Width = 81
      Height = 26
      Caption = '&Actualizar'
      TabOrder = 8
      OnClick = BtnActualizaClick
    end
    object ComboTablet: TComboBox
      Left = 70
      Top = 215
      Width = 40
      Height = 21
      TabOrder = 9
    end
    object Txt_Costo: TEdit
      Left = 144
      Top = 45
      Width = 48
      Height = 21
      TabOrder = 10
      OnExit = Txt_CostoExit
      OnKeyPress = Txt_CostoKeyPress
    end
    object CboxPrioridad: TComboBox
      Left = 189
      Top = 217
      Width = 40
      Height = 21
      TabOrder = 11
    end
    object Button1: TButton
      Left = 228
      Top = 259
      Width = 82
      Height = 26
      Caption = '&Cerrar'
      TabOrder = 12
      OnClick = Button1Click
    end
    object CBX_Receta: TComboBox
      Left = 70
      Top = 190
      Width = 160
      Height = 21
      TabOrder = 13
      OnClick = CBX_RecetaClick
    end
    object ComboFamReq: TComboBox
      Left = 70
      Top = 163
      Width = 171
      Height = 21
      TabOrder = 14
      OnClick = ComboFamReqClick
      OnExit = ComboFamReqExit
    end
    object Max_req: TComboBox
      Left = 303
      Top = 163
      Width = 38
      Height = 21
      TabOrder = 15
      Text = '0'
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 57
    Width = 416
    Height = 243
    Caption = 'Panel1'
    TabOrder = 2
    Visible = False
    object Label7: TLabel
      Left = 4
      Top = 202
      Width = 108
      Height = 13
      Caption = 'Prod. Encontrados :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label8: TLabel
      Left = 117
      Top = 202
      Width = 7
      Height = 13
      Caption = '0'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBProducto: TDBGrid
      Left = 5
      Top = 5
      Width = 405
      Height = 188
      DataSource = DataLista
      Options = [dgTitles, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
      StyleElements = []
      OnCellClick = DBProductoCellClick
      Columns = <
        item
          Expanded = False
          FieldName = 'codigo'
          Title.Caption = 'C'#211'DIGO'
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -11
          Title.Font.Name = 'Tahoma'
          Title.Font.Style = [fsBold]
          Width = 47
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'producto'
          ReadOnly = True
          Title.Caption = 'NOMBRE'
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -11
          Title.Font.Name = 'Tahoma'
          Title.Font.Style = [fsBold]
          Width = 160
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'familia'
          Title.Caption = 'FAMILIA'
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -11
          Title.Font.Name = 'Tahoma'
          Title.Font.Style = [fsBold]
          Width = 169
          Visible = True
        end>
    end
    object Button2: TButton
      Left = 310
      Top = 202
      Width = 81
      Height = 26
      Caption = 'Cerrar'
      TabOrder = 1
    end
  end
  object DataBProducto: TDataSource
    DataSet = qSS_QBproducto
    Left = 176
    Top = 216
  end
  object DataLista: TDataSource
    DataSet = qSS_QLista
    Left = 24
    Top = 104
  end
  object DataClase: TDataSource
    DataSet = qSS_QClase
    Left = 24
    Top = 208
  end
  object qSS_QLista: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 72
    Top = 112
  end
  object qSS_QClase: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_claseproducto,nombre from clase_producto')
    Left = 16
    Top = 168
  end
  object qSS_QBproducto: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_producto,descripcion from producto')
    Left = 104
    Top = 217
  end
end
