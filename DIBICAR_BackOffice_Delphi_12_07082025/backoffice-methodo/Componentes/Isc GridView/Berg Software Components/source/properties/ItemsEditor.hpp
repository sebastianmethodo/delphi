// Borland C++ Builder
// Copyright (c) 1995, 2002 by Borland Software Corporation
// All rights reserved

// (DO NOT EDIT: machine generated header) 'ItemsEditor.pas' rev: 6.00

#ifndef ItemsEditorHPP
#define ItemsEditorHPP

#pragma delphiheader begin
#pragma option push -w-
#pragma option push -Vx
#include <ImgList.hpp>	// Pascal unit
#include <PropertyItemClasses.hpp>	// Pascal unit
#include <PropertyItems.hpp>	// Pascal unit
#include <PropertiesView.hpp>	// Pascal unit
#include <ToolWin.hpp>	// Pascal unit
#include <ComCtrls.hpp>	// Pascal unit
#include <DesignIntf.hpp>	// Pascal unit
#include <DesignWindows.hpp>	// Pascal unit
#include <Dialogs.hpp>	// Pascal unit
#include <Forms.hpp>	// Pascal unit
#include <Controls.hpp>	// Pascal unit
#include <Graphics.hpp>	// Pascal unit
#include <Classes.hpp>	// Pascal unit
#include <Variants.hpp>	// Pascal unit
#include <SysUtils.hpp>	// Pascal unit
#include <Messages.hpp>	// Pascal unit
#include <Windows.hpp>	// Pascal unit
#include <SysInit.hpp>	// Pascal unit
#include <System.hpp>	// Pascal unit

//-- user supplied -----------------------------------------------------------

namespace Itemseditor
{
//-- type declarations -------------------------------------------------------
class DELPHICLASS TItemForm;
class PASCALIMPLEMENTATION TItemForm : public Designwindows::TDesignWindow 
{
	typedef Designwindows::TDesignWindow inherited;
	
__published:
	Comctrls::TTreeView* ItemsTree;
	Controls::TImageList* ToolbarImages;
	Controls::TImageList* ToolsImages;
	Comctrls::TCoolBar* CoolBar1;
	Comctrls::TToolBar* Tools;
	Comctrls::TToolButton* btnDelete;
	Comctrls::TToolButton* btnClear;
	Comctrls::TToolButton* ToolButton14;
	Comctrls::TToolButton* btnUp;
	Comctrls::TToolButton* btnDown;
	Comctrls::TToolBar* Toolbar;
	void __fastcall ItemsTreeChange(System::TObject* Sender, Comctrls::TTreeNode* Node);
	void __fastcall FormShow(System::TObject* Sender);
	void __fastcall FormDestroy(System::TObject* Sender);
	void __fastcall btnDeleteClick(System::TObject* Sender);
	void __fastcall btnClearClick(System::TObject* Sender);
	void __fastcall FormCreate(System::TObject* Sender);
	void __fastcall btnUpClick(System::TObject* Sender);
	void __fastcall btnDownClick(System::TObject* Sender);
	void __fastcall ItemsTreeDragDrop(System::TObject* Sender, System::TObject* Source, int X, int Y);
	void __fastcall ItemsTreeDragOver(System::TObject* Sender, System::TObject* Source, int X, int Y, Controls::TDragState State, bool &Accept);
	
private:
	Designintf::_di_IDesigner FDesigner;
	Classes::TPersistent* FOwnerControl;
	Propertyitems::TCustomPropertyItem* FEditingItem;
	void __fastcall RefreshItems(void);
	
protected:
	virtual int __fastcall GetItemImageIndex(TMetaClass* ItemClass);
	void __fastcall AddButton(AnsiString ItemCaption, AnsiString ResString);
	void __fastcall AddItem(TMetaClass* ItemClass);
	virtual void __fastcall ButtonClick(AnsiString ItemCaption);
	virtual void __fastcall CreateButtons(void);
	DYNAMIC void __fastcall DoButtonClick(System::TObject* Sender);
	virtual void __fastcall Notification(Classes::TComponent* AComponent, Classes::TOperation Operation);
	
public:
	void __fastcall UpdateItem(Propertyitems::TCustomPropertyItem* Item);
	__property Designintf::_di_IDesigner Designer = {read=FDesigner, write=FDesigner};
	__property Classes::TPersistent* OwnerControl = {read=FOwnerControl, write=FOwnerControl};
	__property Propertyitems::TCustomPropertyItem* EditingItem = {read=FEditingItem, write=FEditingItem};
public:
	#pragma option push -w-inl
	/* TDesignWindow.Create */ inline __fastcall virtual TItemForm(Classes::TComponent* AOwner) : Designwindows::TDesignWindow(AOwner) { }
	#pragma option pop
	#pragma option push -w-inl
	/* TDesignWindow.Destroy */ inline __fastcall virtual ~TItemForm(void) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TCustomForm.CreateNew */ inline __fastcall virtual TItemForm(Classes::TComponent* AOwner, int Dummy) : Designwindows::TDesignWindow(AOwner, Dummy) { }
	#pragma option pop
	
public:
	#pragma option push -w-inl
	/* TWinControl.CreateParented */ inline __fastcall TItemForm(HWND ParentWindow) : Designwindows::TDesignWindow(ParentWindow) { }
	#pragma option pop
	
};


//-- var, const, procedure ---------------------------------------------------

}	/* namespace Itemseditor */
using namespace Itemseditor;
#pragma option pop	// -w-
#pragma option pop	// -Vx

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// ItemsEditor
