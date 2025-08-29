object Form1: TForm1
  Left = 192
  Top = 107
  Width = 696
  Height = 480
  Caption = 'Form1'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Button1: TButton
    Left = 184
    Top = 168
    Width = 75
    Height = 25
    Caption = 'Button1'
    TabOrder = 0
    OnClick = Button1Click
  end
  object Table1: TTable
    DatabaseName = 'BDPOS'
    TableName = 'Mesa'
    Left = 144
    Top = 88
    object Table1Id_Mesa: TIntegerField
      FieldName = 'Id_Mesa'
    end
    object Table1Creador: TIntegerField
      FieldName = 'Creador'
    end
    object Table1Abierta: TTimeField
      FieldName = 'Abierta'
    end
    object Table1Cerrada: TTimeField
      FieldName = 'Cerrada'
    end
    object Table1Numero: TIntegerField
      FieldName = 'Numero'
    end
    object Table1Invitados: TIntegerField
      FieldName = 'Invitados'
    end
    object Table1Consumo: TIntegerField
      FieldName = 'Consumo'
    end
    object Table1Descuento: TFloatField
      FieldName = 'Descuento'
    end
    object Table1Propina: TIntegerField
      FieldName = 'Propina'
    end
    object Table1Tipo_Docto: TStringField
      FieldName = 'Tipo_Docto'
      Size = 30
    end
    object Table1NDoc: TStringField
      FieldName = 'NDoc'
    end
    object Table1estado: TStringField
      FieldName = 'estado'
      Size = 1
    end
    object Table1id_cliente: TIntegerField
      FieldName = 'id_cliente'
    end
    object Table1id_Tipoventa: TIntegerField
      FieldName = 'id_Tipoventa'
    end
  end
end
