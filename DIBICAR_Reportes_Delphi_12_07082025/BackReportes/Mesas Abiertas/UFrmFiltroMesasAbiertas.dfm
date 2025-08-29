object FrmFiltroMesasAbiertas: TFrmFiltroMesasAbiertas
  Left = 287
  Top = 165
  Width = 379
  Height = 260
  Caption = 'Filtro Reporte Mesas por Pagar'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Panel4: TPanel
    Left = 10
    Top = 8
    Width = 343
    Height = 145
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 8
      Width = 153
      Height = 13
      Caption = 'Seleccione opci'#243'n de b'#250'squeda'
    end
    object chk_cuenta: TCheckBox
      Left = 16
      Top = 43
      Width = 97
      Height = 17
      Caption = 'N'#186' Cuenta'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_cuentaClick
    end
    object Txt_NCuenta: TEdit
      Left = 114
      Top = 39
      Width = 121
      Height = 21
      TabOrder = 1
    end
    object chk_todas: TCheckBox
      Left = 16
      Top = 88
      Width = 161
      Height = 17
      Caption = 'Todas las pendientes'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = chk_todasClick
    end
  end
  object Button1: TButton
    Left = 72
    Top = 176
    Width = 81
    Height = 33
    Caption = 'Procesar'
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 208
    Top = 176
    Width = 81
    Height = 33
    Caption = 'Salir'
    TabOrder = 2
    OnClick = Button2Click
  end
  object qMesas1: TQuery
    DatabaseName = 'bdpos'
    Left = 234
    Top = 80
  end
  object qMesas2: TQuery
    DatabaseName = 'bdpos'
    Left = 266
    Top = 80
  end
end
