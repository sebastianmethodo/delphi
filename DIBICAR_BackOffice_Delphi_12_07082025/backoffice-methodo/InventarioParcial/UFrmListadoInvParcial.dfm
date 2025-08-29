object FrmListadoInvParcial: TFrmListadoInvParcial
  Left = 633
  Top = 190
  BorderIcons = [biSystemMenu]
  Caption = 'Listado Inventario Parcial'
  ClientHeight = 402
  ClientWidth = 341
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  PopupMode = pmAuto
  Position = poDesigned
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 0
    Top = 170
    Width = 337
    Height = 174
    Caption = 'Criterios de Impresi'#243'n'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object rdb_diario: TRadioButton
      Left = 24
      Top = 32
      Width = 113
      Height = 17
      Caption = 'DIARIO'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = rdb_diarioClick
    end
    object rdb_semanal: TRadioButton
      Left = 24
      Top = 64
      Width = 113
      Height = 17
      Caption = 'SEMANAL'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = rdb_semanalClick
    end
    object rdb_mensual: TRadioButton
      Left = 24
      Top = 96
      Width = 113
      Height = 17
      Caption = 'MENSUAL'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnClick = rdb_mensualClick
    end
    object rdb_todos: TRadioButton
      Left = 24
      Top = 128
      Width = 113
      Height = 17
      Caption = 'TODOS'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      TabStop = True
      OnClick = rdb_todosClick
    end
    object dias: TGroupBox
      Left = 143
      Top = 12
      Width = 154
      Height = 152
      TabOrder = 4
      Visible = False
      object chk_domingo: TCheckBox
        Left = 23
        Top = 130
        Width = 97
        Height = 17
        Caption = 'Domingo'
        TabOrder = 0
      end
      object chk_lunes: TCheckBox
        Left = 23
        Top = 10
        Width = 97
        Height = 17
        Caption = 'Lunes'
        TabOrder = 1
      end
      object chk_martes: TCheckBox
        Left = 23
        Top = 30
        Width = 97
        Height = 17
        Caption = 'Martes'
        TabOrder = 2
      end
      object chk_miercoles: TCheckBox
        Left = 23
        Top = 50
        Width = 97
        Height = 17
        Caption = 'Miercoles'
        TabOrder = 3
      end
      object chk_jueves: TCheckBox
        Left = 23
        Top = 70
        Width = 97
        Height = 17
        Caption = 'Jueves'
        TabOrder = 4
      end
      object chk_viernes: TCheckBox
        Left = 23
        Top = 90
        Width = 97
        Height = 17
        Caption = 'Viernes'
        TabOrder = 5
      end
      object chk_sabado: TCheckBox
        Left = 23
        Top = 110
        Width = 97
        Height = 17
        Caption = 'Sabado'
        TabOrder = 6
      end
    end
  end
  object Button1: TButton
    Left = 8
    Top = 351
    Width = 90
    Height = 31
    Caption = 'Generar Listado'
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 235
    Top = 351
    Width = 90
    Height = 31
    Caption = 'Cancelar'
    TabOrder = 2
    OnClick = Button2Click
  end
  object GroupBox2: TGroupBox
    Left = 0
    Top = 16
    Width = 337
    Height = 152
    Caption = 'Seleccione Bodega'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    object Label1: TLabel
      Left = 16
      Top = 20
      Width = 49
      Height = 16
      Caption = 'Bodega'
    end
    object Label2: TLabel
      Left = 16
      Top = 70
      Width = 37
      Height = 16
      Caption = 'Grupo'
    end
    object cbx_bodega: TDBLookupComboBox
      Left = 42
      Top = 40
      Width = 255
      Height = 24
      KeyField = 'id_bodega'
      ListField = 'nombre'
      ListSource = DataSource1
      TabOrder = 0
    end
    object cbx_grupo: TDBLookupComboBox
      Left = 45
      Top = 93
      Width = 255
      Height = 24
      KeyField = 'id_grupo'
      ListField = 'nombre'
      ListSource = DataSource2
      TabOrder = 1
    end
  end
  object GroupBox3: TGroupBox
    Left = 8
    Top = 388
    Width = 321
    Height = 14
    TabOrder = 4
  end
  object GroupBox4: TGroupBox
    Left = 8
    Top = 0
    Width = 321
    Height = 9
    TabOrder = 5
  end
  object Button3: TButton
    Left = 123
    Top = 350
    Width = 90
    Height = 32
    Caption = 'Limpiar FIltros'
    TabOrder = 6
    OnClick = Button3Click
  end
  object DataSource1: TDataSource
    Left = 184
    Top = 16
  end
  object DataSource2: TDataSource
    Left = 176
    Top = 88
  end
end
