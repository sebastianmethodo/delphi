// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'ColumnEditor.pas' rev: 6.00

#ifndef ColumnEditorHPP
#define ColumnEditorHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <Menus.hpp>	// Pascal unit
#include <GridView.hpp>	// Pascal unit
#include <ThemesSupport.hpp>	// Pascal unit
#include <Dialogs.hpp>	// Pascal unit
#include <CommCtrl.hpp>	// Pascal unit
#include <ScrollView.hpp>	// Pascal unit
#include <ToolWin.hpp>	// Pascal unit
#include <CustomGridViewControl.hpp>	// Pascal unit
#include <Columns.hpp>	// Pascal unit
#include <Forms.hpp>	// Pascal unit
#include <CustomGridView.hpp>	// Pascal unit
#include <Graphics.hpp>	// Pascal unit
#include <SysUtils.hpp>	// Pascal unit
#include <ImgList.hpp>	// Pascal unit
#include <ComCtrls.hpp>	// Pascal unit
#include <Controls.hpp>	// Pascal unit
#include <Classes.hpp>	// Pascal unit
#include <Windows.hpp>	// Pascal unit
#include <DesignIntf.hpp>	// Pascal unit
#include <DesignWindows.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Columneditor
{
//-- type declarations -------------------------------------------------------
class DELPHICLASS TColumnForm;
class PASCALIMPLEMENTATION TColumnForm : public Designwindows::TDesignWindow 
{
	typedef Designwindows::TDesignWindow inherited;
	
__published:
	Controls::TImageList* ToolsImages;
	Controls::TImageList* MarksImages;
	Gridview::TGridView* DesignerGrid;
	Controls::TImageList* TipImages;
	Menus::TPopupMenu* PopupMenu1;
	Menus::TMenuItem* ShowGrid1;
	Comctrls::TCoolBar* CoolBar1;
	Comctrls::TToolBar* Tools;
	Comctrls::TToolButton* btnDelete;
	Comctrls::TToolButton* btnClear;
	Comctrls::TToolButton* ToolButton8;
	Comctrls::TToolButton* btnUp;
	Comctrls::TToolButton* btnDown;
	Comctrls::TToolBar* Toolbar;
	Controls::TImageList* ToolbarImages;
	void __fastcall FormShow(System::TObject* Sender);
	void __fastcall btnDeleteClick(System::TObject* Sender);
	void __fastcall btnClearClick(System::TObject* Sender);
	void __fastcall btnUpClick(System::TObject* Sender);
	void __fastcall btnDownClick(System::TObject* Sender);
	void __fastcall DesignerGridCustomDrawCell(System::TObject* Sender, int ACol, int ARow, const Types::TRect &CellRect, Customgridviewcontrol::TCellState CellState);
	void __fastcall FormDestroy(System::TObject* Sender);
	void __fastcall DesignerGridSelectCell(System::TObject* Sender, int ACol, int ARow);
	void __fastcall FormActivate(System::TObject* Sender);
	void __fastcall DesignerGridKeyUp(System::TObject* Sender, Word &Key, Classes::TShiftState Shift);
	void __fastcall DesignerGridDblClick(System::TObject* Sender);
	void __fastcall ShowGrid1Click(System::TObject* Sender);
	void __fastcall FormCreate(System::TObject* Sender);
	
private:
	Classes::TPersistent* FOwner;
	Designintf::_di_IDesigner FDesigner;
	Columns::TCustomColumn* FEditingColumn;
	void __fastcall SelectColumns(void);
	void __fastcall SetOwner(const Classes::TPersistent* Value);
	void __fastcall SetEditingColumn(const Columns::TCustomColumn* Value);
	
protected:
	virtual int __fastcall GetColumnImageIndex(TMetaClass* ColumnClass);
	void __fastcall AddButton(AnsiString ColumnCaption, AnsiString ResString);
	virtual void __fastcall AddColumn(TMetaClass* ColumnClass);
	virtual void __fastcall ButtonClick(AnsiString ColumnCaption);
	virtual void __fastcall CreateButtons(void);
	void __fastcall DoButtonClick(System::TObject* Sender);
	virtual void __fastcall Notification(Classes::TComponent* AComponent, Classes::TOperation Operation);
	void __fastcall RefreshList(void);
	
public:
	void __fastcall UpdateColumnInEditor(Columns::TCustomColumn* Column);
	__property Designintf::_di_IDesigner Designer = {read=FDesigner, write=FDesigner};
	__property Classes::TPersistent* Owner = {read=FOwner, write=SetOwner};
	__property Columns::TCustomColumn* EditingColumn = {read=FEditingColumn, write=SetEditingColumn};
public:
	#pragma option push -w-inl
	/* TDesignWindow.Create */ inline __fastcall virtual TColumnForm(Classes::TComponent* AOwner) : Designwindows::TDesignWindow(AOwner) { }
	#pragma option pop
	#pragma option push -w-inl
	/* TDesignWindow.Destroy */ inline __fastcall virtual ~TColumnForm(void) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TCustomForm.CreateNew */ inline __fastcall virtual TColumnForm(Classes::TComponent* AOwner, int Dummy) : Designwindows::TDesignWindow(AOwner, Dummy) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TColumnForm(HWND ParentWindow) : Designwindows::TDesignWindow(ParentWindow) { }
	#pragma option pop
	
};


//-- var, const, procedure ---------------------------------------------------

}	/* namespace Columneditor */
using namespace Columneditor;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// ColumnEditor
