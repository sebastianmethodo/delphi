inherited FrmMConsumoD: TFrmMConsumoD
  Caption = 'Vales de Consumo'
  ClientHeight = 348
  ClientWidth = 456
  PixelsPerInch = 96
  TextHeight = 13
  inherited lblEnconta: TLabel
    Visible = False
  end
  object GroupBox1: TGroupBox [1]
    Left = 8
    Top = 287
    Width = 185
    Height = 55
    Caption = 'Encontrar'
    TabOrder = 4
  end
  inherited Panel1: TPanel
    Width = 353
  end
  inherited BtnSalir: TBitBtn
    Left = 312
  end
  inherited EPatron: TEdit
    Left = 16
    Top = 304
    Width = 169
  end
  object g: TDBGrid [5]
    Left = 5
    Top = 56
    Width = 355
    Height = 219
    DataSource = DataSource1
    TabOrder = 3
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = gDblClick
    Columns = <
      item
        Expanded = False
        FieldName = 'ID_mov'
        Width = 44
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Borigen'
        Title.Caption = 'Bodega Origen'
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'BDestino'
        Title.Caption = 'Centro Ingreso'
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'fecha'
        Visible = True
      end>
  end
  object GroupBox2: TGroupBox [6]
    Left = 193
    Top = 287
    Width = 168
    Height = 55
    Caption = 'Ordenar Por'
    TabOrder = 5
    object RadioButton2: TRadioButton
      Left = 32
      Top = 22
      Width = 65
      Height = 17
      Caption = 'Nombre'
      Checked = True
      TabOrder = 0
      TabStop = True
    end
  end
  inherited MainMenu1: TMainMenu
    Left = 256
    Top = 16
  end
  object Qm: TQuery
    Active = True
    DatabaseName = 'BDPOS'
    SQL.Strings = (
      'select * from movart where tipo=3')
    Left = 176
    Top = 16
  end
  object DataSource1: TDataSource
    DataSet = Qm
    Left = 224
    Top = 8
  end
end
