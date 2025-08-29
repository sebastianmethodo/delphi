object frmReporteComprasVentas: TfrmReporteComprasVentas
  Left = 351
  Top = 218
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  BorderWidth = 1
  Caption = 'Libro de Compras'
  ClientHeight = 147
  ClientWidth = 270
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  Scaled = False
  OnCreate = FormCreate
  TextHeight = 13
  object grpPrincipal: TGroupBox
    Left = 16
    Top = 8
    Width = 233
    Height = 89
    Caption = 'Seleccione mes e ingrese a'#241'o'
    TabOrder = 0
    object lblMes: TLabel
      Left = 16
      Top = 32
      Width = 20
      Height = 13
      Caption = 'Mes'
    end
    object lblAno: TLabel
      Left = 16
      Top = 56
      Width = 19
      Height = 13
      Caption = 'A'#241'o'
    end
    object cboMes: TComboBox
      Left = 48
      Top = 32
      Width = 97
      Height = 21
      Style = csDropDownList
      TabOrder = 0
      Items.Strings = (
        'Enero'
        'Febrero'
        'Marzo'
        'Abril'
        'Mayo'
        'Junio'
        'Julio'
        'Agosto'
        'Septiembre'
        'Octubre'
        'Noviembre'
        'Diciembre')
    end
    object txtAno: TEdit
      Left = 48
      Top = 56
      Width = 57
      Height = 21
      MaxLength = 4
      TabOrder = 1
      OnKeyPress = txtAnoKeyPress
    end
  end
  object btnCompras: TBitBtn
    Left = 14
    Top = 114
    Width = 75
    Height = 25
    Caption = 'Compras'
    TabOrder = 1
    OnClick = btnComprasClick
  end
  object btnVentas: TBitBtn
    Left = 94
    Top = 114
    Width = 75
    Height = 25
    Caption = 'Ventas'
    TabOrder = 2
    Visible = False
    OnClick = btnVentasClick
  end
  object btnCancelar: TBitBtn
    Left = 174
    Top = 114
    Width = 75
    Height = 25
    Caption = 'Cancelar'
    Kind = bkCancel
    NumGlyphs = 2
    TabOrder = 3
    OnClick = btnCancelarClick
  end
end
