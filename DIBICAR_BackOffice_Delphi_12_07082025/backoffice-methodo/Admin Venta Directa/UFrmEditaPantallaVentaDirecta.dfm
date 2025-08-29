object FrmEditaPantallaVentaDirecta: TFrmEditaPantallaVentaDirecta
  Left = 0
  Top = 0
  BorderIcons = []
  Caption = 'Venta Directa'
  ClientHeight = 154
  ClientWidth = 250
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnCreate = FormCreate
  TextHeight = 13
  object Accion: TGroupBox
    Left = 0
    Top = 0
    Width = 241
    Height = 145
    TabOrder = 0
    object Label1: TLabel
      Left = 17
      Top = 17
      Width = 22
      Height = 13
      Caption = 'Caja'
    end
    object Label2: TLabel
      Left = 17
      Top = 46
      Width = 69
      Height = 13
      Caption = 'Pantalla Venta'
    end
    object EstadoProd: TEdit
      Left = 97
      Top = 77
      Width = 121
      Height = 21
      TabOrder = 0
      Text = 'EstadoProd'
      Visible = False
    end
    object Button1: TcxButton
      Left = 16
      Top = 104
      Width = 75
      Height = 25
      Caption = '&Guardar'
      TabOrder = 1
      OnClick = Button1Click
    end
    object Button2: TcxButton
      Left = 152
      Top = 104
      Width = 75
      Height = 25
      Caption = '&Cancelar'
      TabOrder = 2
      OnClick = Button2Click
    end
    object Combocaja: TComboBox
      Left = 89
      Top = 14
      Width = 145
      Height = 21
      TabOrder = 3
      Text = 'Combocaja'
    end
    object ComboPantalla: TComboBox
      Left = 89
      Top = 43
      Width = 145
      Height = 21
      TabOrder = 4
      Text = 'Combocaja'
    end
  end
  object DataCaja: TDataSource
    DataSet = qSS_QCaja
    Left = 200
    Top = 168
  end
  object DataPantalla: TDataSource
    DataSet = qSS_QPantalla
    Left = 264
    Top = 168
  end
  object qSS_QCaja: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select SUBSTRING(DOCUMENTO,8,50) as NOMBRE from tipo_docto where' +
        ' upper(documento) LIKE '#39'BOLETA%'#39' order by nombre')
    Left = 288
    Top = 16
    object qSS_QCajaNOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      ReadOnly = True
      Size = 50
    end
  end
  object qSS_QPantalla: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_pantalla,nombre from pantalla order by nombre ASC')
    Left = 360
    Top = 16
    object qSS_QPantallaid_pantalla: TIntegerField
      FieldName = 'id_pantalla'
    end
    object qSS_QPantallanombre: TWideStringField
      FieldName = 'nombre'
      Size = 200
    end
  end
end
