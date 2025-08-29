object Form1: TForm1
  Left = 193
  Top = 64
  Width = 842
  Height = 565
  Caption = 'Form1'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object imp: TMemo
    Left = 16
    Top = 232
    Width = 625
    Height = 265
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Courier New'
    Font.Style = []
    Lines.Strings = (
      '')
    ParentFont = False
    TabOrder = 0
  end
  object Button1: TButton
    Left = 656
    Top = 40
    Width = 75
    Height = 25
    Caption = 'Preview'
    Default = True
    TabOrder = 1
    OnClick = Button1Click
  end
  object DBGrid1: TDBGrid
    Left = 16
    Top = 48
    Width = 625
    Height = 169
    DataSource = DataSource1
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'Id_documento'
        Width = 78
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Descripcion'
        Width = 276
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'X'
        Width = 48
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Y'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Tipo'
        Width = 61
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'w'
        Width = 56
        Visible = True
      end>
  end
  object cbdocto: TComboBox
    Left = 24
    Top = 16
    Width = 145
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 3
    OnChange = cbdoctoChange
  end
  object RichEdit1: TRichEdit
    Left = 648
    Top = 72
    Width = 177
    Height = 441
    BorderStyle = bsNone
    Color = clScrollBar
    Lines.Strings = (
      '0.- New line'
      '1.- Directo LPT1 '
      '3.- Hora'
      '4.- Nombre creador de la mesa'
      '5.- Nombre del local (Conf_sistema)'
      '6.- Formas de pago de la cuenta'
      'a.- Cantidad w: config mg izquierdo'
      'b.- Nombre'
      'c.- Comuna'
      'd.- Direccion'
      'e.- Telefono'
      'f.-  Fecha (Diafiscal)'
      'g.- Giro'
      'h.- Nº mesa'
      'i.-  Codigo'
      'j.-  Ciudad'
      'k.- Nº Docto'
      'l.-  Glosa'
      '     x=1 --> cant - desc - (punit - total)'
      '     x=2 --> desc - cant - (punit - total)'
      'm.- x: Nº Items '
      'n.- Total Neto Docto '
      'o.- Total C/IVA Docto'
      'p.- Precio Unit Detalle '
      '     x=0 --> con IVA'
      '     x=1 --> sin   IVA'
      'q.- Nº Cuenta'
      'r.- Rut'
      's.- Descripcion Detalle'
      't.- Total Linea Detalle'
      '     x=0 --> con IVA'
      '     x=1 --> sin   IVA'
      'v.- Espacio'
      'x.- Texto Libre'
      'z.- Total en Texto')
    TabOrder = 4
  end
  object q: TQuery
    DatabaseName = 'BDPOS'
    Left = 8
    Top = 336
  end
  object Cd: TTable
    DatabaseName = 'BDPOS'
    Filter = 'id_documento=1'
    Filtered = True
    TableName = 'CAMPO_documento'
    Left = 8
    Top = 64
  end
  object DataSource1: TDataSource
    DataSet = Cd
    Left = 16
    Top = 24
  end
end
