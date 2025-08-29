object FrmMNotaAjuste: TFrmMNotaAjuste
  Left = 277
  Top = 192
  BorderIcons = []
  Caption = 'Notas de Ajuste'
  ClientHeight = 372
  ClientWidth = 569
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnActivate = FormActivate
  OnCloseQuery = FormCloseQuery
  PixelsPerInch = 96
  TextHeight = 13
  object g: TDBGrid
    Left = 7
    Top = 56
    Width = 562
    Height = 219
    DataSource = DataSource1
    Options = [dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = EditarClick
    Columns = <
      item
        Expanded = False
        FieldName = 'id_mov'
        Title.Caption = 'Id Mov'
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'nombre'
        Title.Caption = 'Nombre'
        Width = 267
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'borigen'
        Title.Caption = 'B. Origen'
        Width = 111
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'nc_fecha'
        Title.Caption = 'Fecha'
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 8
    Top = 0
    Width = 561
    Height = 49
    BevelOuter = bvLowered
    TabOrder = 1
    object Editar: TBitBtn
      Left = 56
      Top = 8
      Width = 33
      Height = 33
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333000000
        000033333377777777773333330FFFFFFFF03FF3FF7FF33F3FF700300000FF0F
        00F077F777773F737737E00BFBFB0FFFFFF07773333F7F3333F7E0BFBF000FFF
        F0F077F3337773F3F737E0FBFBFBF0F00FF077F3333FF7F77F37E0BFBF00000B
        0FF077F3337777737337E0FBFBFBFBF0FFF077F33FFFFFF73337E0BF0000000F
        FFF077FF777777733FF7000BFB00B0FF00F07773FF77373377373330000B0FFF
        FFF03337777373333FF7333330B0FFFF00003333373733FF777733330B0FF00F
        0FF03333737F37737F373330B00FFFFF0F033337F77F33337F733309030FFFFF
        00333377737FFFFF773333303300000003333337337777777333}
      NumGlyphs = 2
      TabOrder = 0
      OnClick = EditarClick
    end
    object Nuevo: TBitBtn
      Left = 16
      Top = 8
      Width = 33
      Height = 33
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
        5555555FFFFFFFFFF5555550000000000555557777777777F5555550FFFFFFFF
        0555557F5FFFF557F5555550F0000FFF0555557F77775557F5555550FFFFFFFF
        0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
        0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
        0555557F5FFF5557F5555550F000FFFF0555557F77755FF7F5555550FFFFF000
        0555557F5FF5777755555550F00FF0F05555557F77557F7555555550FFFFF005
        5555557FFFFF7755555555500000005555555577777775555555555555555555
        5555555555555555555555555555555555555555555555555555}
      NumGlyphs = 2
      TabOrder = 1
      OnClick = NuevoClick
    end
    object Borrar: TBitBtn
      Left = 96
      Top = 8
      Width = 33
      Height = 33
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333000000000
        3333333777777777F3333330F77777703333333733F3F3F73F33330FF0808077
        0333337F37F7F7F37F33330FF0807077033333733737F73F73F330FF77808707
        703337F37F37F37F37F330FF08807807703037F37F37F37F37F700FF08808707
        700377F37337F37F377330FF778078077033373F73F7F3733733330FF0808077
        0333337F37F7F7F37F33330FF08070770333337FF7F7F7FF7F33330000000000
        03333377777777777F33330F888777770333337FFFFFFFFF7F33330000000000
        033333777777777773333333307770333333333337FFF7F33333333330000033
        3333333337777733333333333333333333333333333333333333}
      NumGlyphs = 2
      TabOrder = 2
      OnClick = BorrarClick
    end
  end
  object BtnSalir: TBitBtn
    Left = 528
    Top = 8
    Width = 33
    Height = 33
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000120B0000120B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00330000000000
      03333377777777777F333301BBBBBBBB033333773F3333337F3333011BBBBBBB
      0333337F73F333337F33330111BBBBBB0333337F373F33337F333301110BBBBB
      0333337F337F33337F333301110BBBBB0333337F337F33337F333301110BBBBB
      0333337F337F33337F333301110BBBBB0333337F337F33337F333301110BBBBB
      0333337F337F33337F333301110BBBBB0333337F337FF3337F33330111B0BBBB
      0333337F337733337F333301110BBBBB0333337F337F33337F333301110BBBBB
      0333337F3F7F33337F333301E10BBBBB0333337F7F7F33337F333301EE0BBBBB
      0333337F777FFFFF7F3333000000000003333377777777777333}
    ModalResult = 2
    NumGlyphs = 2
    TabOrder = 2
    OnClick = BtnSalirClick
  end
  object EPatron: TEdit
    Left = 16
    Top = 304
    Width = 73
    Height = 21
    TabOrder = 3
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 287
    Width = 153
    Height = 55
    Caption = 'Buscar por Id Mov'
    TabOrder = 4
    object Edit1: TEdit
      Left = 8
      Top = 21
      Width = 113
      Height = 21
      TabOrder = 0
      OnChange = Edit1Change
    end
  end
  object Txt_EstadoNCCentralizador: TEdit
    Left = 304
    Top = 288
    Width = 121
    Height = 21
    TabOrder = 5
    Text = 'Txt_EstadoNCCentralizador'
    Visible = False
  end
  object Edit2: TEdit
    Left = 304
    Top = 320
    Width = 265
    Height = 21
    TabOrder = 6
    Text = 'Edit2'
    Visible = False
  end
  object DataSource1: TDataSource
    DataSet = qSS_Qm
    Left = 264
    Top = 24
  end
  object qSS_Qm: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Filtered = True
    Parameters = <>
    SQL.Strings = (
      
        'select cast(nc.id_mov as char) as id_mov, p.nombre, m.borigen, n' +
        'c.nc_fecha'
      'from nota_credito nc, proveedor p, movart m where '
      'nc.id_proveedor=p.id_proveedor and m.id_mov=nc.id_mov')
    Left = 336
    Top = 24
    object qSS_Qmid_mov: TStringField
      FieldName = 'id_mov'
      ReadOnly = True
      FixedChar = True
      Size = 30
    end
    object qSS_Qmnombre: TWideStringField
      FieldName = 'nombre'
      Size = 200
    end
    object qSS_Qmborigen: TWideStringField
      FieldName = 'borigen'
      Size = 200
    end
    object qSS_Qmnc_fecha: TDateField
      FieldName = 'nc_fecha'
      DisplayFormat = 'dd-mm-yyyy'
      EditMask = 'dd-mm-yyyy'
    end
  end
end
