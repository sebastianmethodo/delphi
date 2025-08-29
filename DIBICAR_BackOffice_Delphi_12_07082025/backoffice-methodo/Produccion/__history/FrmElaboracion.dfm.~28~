object FrmElaboracionprod: TFrmElaboracionprod
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsNone
  Caption = 'FrmElaboracionprod'
  ClientHeight = 235
  ClientWidth = 330
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  Visible = True
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object produccion: TGroupBox
    Left = 8
    Top = 8
    Width = 313
    Height = 219
    Caption = 'ELABORACION DE ARTICULOS'
    Color = clBtnFace
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentColor = False
    ParentFont = False
    TabOrder = 0
    object Label3: TLabel
      Left = 14
      Top = 70
      Width = 89
      Height = 13
      Caption = 'Fecha Elaboracion'
    end
    object Label4: TLabel
      Left = 14
      Top = 116
      Width = 116
      Height = 13
      Caption = 'Tipo de almacenamiento'
    end
    object Label5: TLabel
      Left = 180
      Top = 73
      Width = 101
      Height = 13
      Caption = 'Dias almacenamiento'
    end
    object Label6: TLabel
      Left = 176
      Top = 138
      Width = 42
      Height = 13
      Caption = 'Cantidad'
    end
    object Label7: TLabel
      Left = 61
      Top = 29
      Width = 22
      Height = 13
      Caption = 'Folio'
    end
    object Label8: TLabel
      Left = 16
      Top = 48
      Width = 35
      Height = 13
      Caption = 'Articulo'
    end
    object Label1: TLabel
      Left = 18
      Top = 29
      Width = 37
      Height = 13
      Caption = 'N'#176' Folio'
    end
    object fecha_elab: TDateTimePicker
      Left = 16
      Top = 89
      Width = 97
      Height = 21
      Date = 42492.733992222220000000
      Time = 42492.733992222220000000
      TabOrder = 0
    end
    object cantidad: TEdit
      Left = 224
      Top = 135
      Width = 57
      Height = 21
      TabOrder = 1
    end
    object dias_elab: TEdit
      Left = 224
      Top = 92
      Width = 57
      Height = 21
      TabOrder = 2
    end
    object procesar: TButton
      Left = 126
      Top = 171
      Width = 75
      Height = 25
      Caption = 'Procesar'
      TabOrder = 3
    end
    object cancelar: TButton
      Left = 224
      Top = 171
      Width = 75
      Height = 25
      Caption = 'Cancelar'
      TabOrder = 4
      OnClick = cancelarClick
    end
    object DBLookupComboBox1: TDBLookupComboBox
      Left = 14
      Top = 135
      Width = 145
      Height = 21
      KeyField = 'id_elaboracion'
      ListField = 'descripcion_elab'
      ListSource = datosalmace
      TabOrder = 5
    end
  end
  object datosalmace: TDataSource
    DataSet = almacenamiento
    Left = 162
    Top = 32
  end
  object almacenamiento: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SessionName = 'Default'
    SQL.Strings = (
      'SELECT id_elaboracion,descripcion_elab FROM estado_elaboracion'
      'ORDER BY descripcion_elab asc')
    Left = 170
    Top = 24
  end
  object Q: TQuery
    DatabaseName = 'bdpos'
    Left = 218
    Top = 24
  end
end
