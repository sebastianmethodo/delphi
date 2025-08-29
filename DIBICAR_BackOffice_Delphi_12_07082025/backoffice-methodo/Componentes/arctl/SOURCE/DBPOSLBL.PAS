unit DBPosLbl;
{
  Control that show the current cursor position in a DataSet.
  Is Recomended that you use this component in ReadOnly DataSets.
  Don't work well with Paradox tables.
  
  Control que muestra la posición actual del cursor en un DataSet.  De
  preferencia, debe usarse con DataSets de sólo lectura.
  No funciona bien con tablas Paradox.
}
interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  CDBPsLbl;

type
  TDBPositionLabel = class(TCustomDBPositionLabel)
  private
    { Private declarations }
  protected
    { Protected declarations }
  public
    { Public declarations }
  published
    { Published declarations }
    property Align;
    property Alignment;
    property AutoSize;
    property Color;
    property DragCursor;
    property DragMode;
    property Enabled;
    property Font;
    property Layout;
    property ParentColor;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ShowHint;
    property Transparent;
    property Visible;
    property OnClick;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnEndDrag;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnStartDrag;
    property DataSource;
  end;

implementation

end.
