{
  Copyright (C) 1996-2005 by Berg Software (www.bergsoftware.net)
  All rights reserved.

  last update : 01/05/2005
}

unit DBPropertyItems;

interface

uses
  PropertyItems, PropertyItemClasses;

type
  TDBTextualItem = class(TTextualItem)
  published
    property FieldName;
  end;

  TDBTrackBarItem = class(TTrackBarItem)
  published
    property FieldName;
  end;

  TDBToolbarItem = class(TToolbarItem)
  published
    property FieldName;
  end;

  TDBSpinItem = class(TSpinItem)
  published
    property FieldName;
  end;

  TDBCheckBoxItem = class(TCheckBoxItem)
  published
    property FieldName;
  end;

  TDBFontStyleItem = class(TFontStyleItem)
  published
    property FieldName;
  end;

  TDBComboBoxItem = class(TComboBoxItem)
  published
    property FieldName;
  end;

  TDBDateItem = class(TDateItem)
  published
    property FieldName;
  end;

  TDBFontNameItem = class(TFontNameItem)
  published
    property FieldName;
  end;

  TDBAlignmentItem = class(TAlignmentItem)
  published
    property FieldName;
  end;

  TDBVertAlignmentItem = class(TVertAlignmentItem)
  published
    property FieldName;
  end;

  TDBExecuteItem = class(TExecuteItem)
  published
    property FieldName;
  end;

  TDBImageItem = class(TImageItem)
  published
    property FieldName;
  end;

  TDBColorItem = class(TColorItem)
  published
    property FieldName;
  end;

  TDBRadioItem = class(TRadioItem)
  published
    property FieldName;
  end;

implementation

end.
