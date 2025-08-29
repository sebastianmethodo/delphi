unit DBRcNLbl;

interface
{

  Control that show the current cursor position in a DataSet.
  Work well with Paradox tables, or in tables with RecNo <> -1.

  Control que muestra la posición actual del cursor en un DataSet.
  Funciona bien con tablas de tipo Paradox, o en general, que tienen definido
  el RecNo <> -1.
}
uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  CDBRNLbl;

type
  TDBRecNoLabel = class(TCustomDBRecNoLabel)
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
    property Position;
  end;

implementation

end.
