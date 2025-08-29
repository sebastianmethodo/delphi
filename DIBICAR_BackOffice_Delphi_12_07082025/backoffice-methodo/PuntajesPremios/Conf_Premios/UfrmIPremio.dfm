object frmSPremios: TfrmSPremios
  Left = 260
  Top = 114
  Width = 614
  Height = 477
  Caption = 'Ingreso y Edicion de Premios'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 585
    Height = 97
    TabOrder = 0
    object btnNuevo: TBitBtn
      Left = 28
      Top = 26
      Width = 65
      Height = 57
      Caption = 'Nuevo'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = btnNuevoClick
    end
    object brn_editar: TBitBtn
      Left = 120
      Top = 26
      Width = 65
      Height = 57
      Caption = 'Editar'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = brn_editarClick
    end
    object btn_borrar: TBitBtn
      Left = 209
      Top = 26
      Width = 65
      Height = 57
      Caption = 'Borrar'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = btn_borrarClick
    end
    object btn_salir: TBitBtn
      Left = 488
      Top = 26
      Width = 65
      Height = 57
      Caption = 'Salir'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      OnClick = btn_salirClick
    end
  end
  object DBPremio: TDBGrid
    Left = 0
    Top = 104
    Width = 585
    Height = 297
    DataSource = DPremio
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'id_premio'
        Title.Caption = 'Codigo'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'puntaje_premio'
        Title.Caption = 'Puntaje'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'valor'
        Title.Caption = 'Premio Descuento'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'nombre'
        Title.Caption = 'Nombre'
        Visible = True
      end>
  end
  object GroupBox2: TGroupBox
    Left = 0
    Top = 408
    Width = 585
    Height = 41
    TabOrder = 2
  end
  object DPremio: TDataSource
    DataSet = QPremio
    Left = 96
    Top = 232
  end
  object QPremio: TQuery
    DatabaseName = 'bdpos'
    SQL.Strings = (
      
        'SELECT id_premio,nombre,puntaje_premio,valor FROM `premio` order' +
        ' by nombre')
    Left = 64
    Top = 232
    object QPremioid_premio: TIntegerField
      FieldName = 'id_premio'
    end
    object QPremiopuntaje_premio: TIntegerField
      FieldName = 'puntaje_premio'
    end
    object QPremiovalor: TFloatField
      FieldName = 'valor'
    end
    object QPremionombre: TStringField
      FieldName = 'nombre'
      Size = 100
    end
  end
end
