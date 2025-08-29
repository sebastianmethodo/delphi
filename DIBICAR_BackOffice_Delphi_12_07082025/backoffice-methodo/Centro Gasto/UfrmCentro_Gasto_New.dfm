object FrmCentro_Gasto_New: TFrmCentro_Gasto_New
  Left = 0
  Top = 0
  BorderIcons = []
  Caption = 'Centro Gasto'
  ClientHeight = 173
  ClientWidth = 331
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnShow = FormShow
  TextHeight = 13
  object Label2: TLabel
    Left = 24
    Top = 39
    Width = 54
    Height = 13
    Caption = 'Descripcion'
  end
  object Label1: TLabel
    Left = 24
    Top = 13
    Width = 11
    Height = 13
    Caption = 'ID'
  end
  object Label3: TLabel
    Left = 22
    Top = 71
    Width = 73
    Height = 13
    Caption = 'Centro Ingreso'
  end
  object Edit1: TEdit
    Left = 99
    Top = 36
    Width = 199
    Height = 21
    TabOrder = 0
  end
  object Button1: TcxButton
    Left = 24
    Top = 115
    Width = 75
    Height = 25
    Caption = '&Guardar'
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TcxButton
    Left = 152
    Top = 115
    Width = 75
    Height = 25
    Caption = '&Cancelar'
    TabOrder = 2
    OnClick = Button2Click
  end
  object txt_estado: TEdit
    Left = 166
    Top = 9
    Width = 121
    Height = 21
    TabOrder = 3
    Text = 'txt_estado'
    Visible = False
  end
  object Edit2: TEdit
    Left = 99
    Top = 8
    Width = 72
    Height = 21
    TabOrder = 4
  end
  object dbcbcingreso: TDBLookupComboBox
    Left = 99
    Top = 68
    Width = 199
    Height = 21
    KeyField = 'ID_CENTROINGRESO'
    ListField = 'NOMBRE'
    ListSource = DataSource1
    TabOrder = 5
  end
  object qSS_QCingreso: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'Select * from centro_ingreso where id_centroingreso<>0 order by ' +
        'nombre asc;')
    Left = 248
    Top = 72
    object qSS_QCingresoID_CENTROINGRESO: TIntegerField
      FieldName = 'ID_CENTROINGRESO'
    end
    object qSS_QCingresoNOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Size = 30
    end
    object qSS_QCingresoCAJA_ASOCIADA: TWideStringField
      FieldName = 'CAJA_ASOCIADA'
      Size = 200
    end
    object qSS_QCingresosubida_cloud: TIntegerField
      FieldName = 'subida_cloud'
    end
    object qSS_QCingresoELIMINADO: TIntegerField
      FieldName = 'ELIMINADO'
    end
  end
  object DataSource1: TDataSource
    DataSet = qSS_QCingreso
    Left = 176
    Top = 72
  end
end
