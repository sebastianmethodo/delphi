object FrmReferenciaSii: TFrmReferenciaSii
  Left = 0
  Top = 0
  AutoSize = True
  Caption = 'FrmReferenciaSii'
  ClientHeight = 233
  ClientWidth = 401
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 401
    Height = 233
    TabOrder = 0
    object DBGrid1: TDBGrid
      Left = 16
      Top = 16
      Width = 370
      Height = 206
      DataSource = DataSource1
      Options = [dgEditing, dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'id_referencia'
          Title.Caption = 'Codigo'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'descripcion'
          Title.Caption = 'Descripcion'
          Width = 210
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Estado'
          Visible = True
        end>
    end
  end
  object Query1: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'select id_referencia'
      
        ',descripcion, (CASE WHEN activo='#39'0'#39' THEN '#39'Inactivo'#39' ELSE '#39'Activo' +
        #39' END) as Estado from referencia_sii')
    Left = 416
    Top = 72
  end
  object DataSource1: TDataSource
    DataSet = Query1
    Left = 416
    Top = 160
  end
  object Database1: TDatabase
    AliasName = 'bdpos'
    Connected = True
    DatabaseName = 'bdpos'
    LoginPrompt = False
    Params.Strings = (
      'user=root'
      'password=apolo532meth')
    SessionName = 'Default'
    Left = 232
    Top = 176
  end
end
