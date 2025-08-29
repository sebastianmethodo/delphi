unit Main;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, ExtCtrls, Buttons, IcXMLParser, ToolWin, ValidInfo, ParseInfo;

type
  TParseThread = class(TThread)
    private
      msg : string;
    public
      procedure Execute; override;
      procedure ShowTree;
      procedure CloseDlg;
      procedure ShowMsg;
      procedure ShowInvChars(Sender : TObject);
  end;

  TReadThread = class(TThread)
      procedure Execute; override;
  end;

  TValidateThread = class(TThread)
    private
      isValid : boolean;
    public
      procedure Execute; override;
      procedure CloseDlg;
      procedure Write;
      procedure ShowResult(Sender : TObject);
  end;

  TMainForm = class(TForm)
    btnParse: TButton;
    btnOpen: TButton;
    OpenDialog: TOpenDialog;
    StatusBar: TStatusBar;
    Timer: TTimer;
    btnSave: TButton;
    btnSample: TButton;
    SaveDialog: TSaveDialog;
    btnExit: TButton;
    btnValidate: TButton;
    Panel1: TPanel;
    PageControl: TPageControl;
    tsInput: TTabSheet;
    tsTree: TTabSheet;
    tree: TTreeView;
    tsMove: TTabSheet;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    edName: TEdit;
    btPrev: TBitBtn;
    btNext: TBitBtn;
    btUp: TBitBtn;
    lbChild: TListBox;
    edPrev: TEdit;
    edNext: TEdit;
    lbAttrib: TListBox;
    lbComment: TListBox;
    btFree: TButton;
    edParent: TEdit;
    tsOutput: TTabSheet;
    tsOptions: TTabSheet;
    GroupBox2: TGroupBox;
    cbStd: TCheckBox;
    cbValidate: TCheckBox;
    GroupBox3: TGroupBox;
    rbFromFile: TRadioButton;
    rbFromStream: TRadioButton;
    GroupBox1: TGroupBox;
    Label7: TLabel;
    rbToStream: TRadioButton;
    rbToFile: TRadioButton;
    cbWrite: TComboBox;
    Splitter2: TSplitter;
    vTimer: TTimer;
    cbIgnore: TCheckBox;
    mErrors: TListBox;
    mIn: TRichEdit;
    mOut: TRichEdit;
    cbFormat: TCheckBox;
    cbUnicode: TCheckBox;
    IcXMLParser: TIcXMLParser;
    cbInternet: TCheckBox;
    procedure btnParseClick(Sender: TObject);
    procedure btnOpenClick(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
    procedure lbChildClick(Sender: TObject);
    procedure btUpClick(Sender: TObject);
    procedure btPrevClick(Sender: TObject);
    procedure btNextClick(Sender: TObject);
    procedure btFreeClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btRemoveClick(Sender: TObject);
    procedure btnSaveClick(Sender: TObject);
    procedure btnSampleClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cbStdClick(Sender: TObject);
    procedure btnExitClick(Sender: TObject);
    procedure tsMoveShow(Sender: TObject);
    procedure btnValidateClick(Sender: TObject);
    procedure cbValidateClickte(Sender: TObject);
    procedure rbFromFileClick(Sender: TObject);
    procedure rbFromStreamClick(Sender: TObject);
    procedure rbToFileClick(Sender: TObject);
    procedure rbToStreamClick(Sender: TObject);
    procedure XMLParserFileNotFound(Sender: TObject; FileName: String);
    procedure vTimerTimer(Sender: TObject);
    procedure mErrorsDblClick(Sender: TObject);
    procedure cbFormatClick(Sender: TObject);
    procedure IcXMLParserFileNotFound(Sender: TObject; FileName: String);
    procedure cbInternetClick(Sender: TObject);

  private
    pthread : TParseThread;
    rthread : TReadThread;
    vThread : TValidateThread;
    doc     : TIcXMLDocument;
    actual  : TIcXMLElement;
    { Private declarations }
    procedure moveRefresh;
    function writeED(elem : TIcXMLNode) : String;
    procedure GetRoot;
    procedure SelectInTree(node : TIcXMLNode);
    function FindInTree(node: TIcXMLNode) : TTreeNode;
    procedure SelectLine(memo : TCustomMemo; number : integer);
  public
    stream  : TMemoryStream;
    fName : string;
    strings : TStrings;
    { Public declarations }

  end;

var
  MainForm: TMainForm;


  procedure XMLToTree(doc : TIcXMLDocument; tree : TTreeView);
  procedure InsertNode(el : TIcXMLElement; tree : TTreeView; parent : TTreeNode);

implementation


{$R *.DFM}

procedure TMainForm.moveRefresh;
var
  tmpEle : TIcXMLNode;
Begin
  edName.Text := writeED(actual);
  if actual <> nil then
  Begin
       edPrev.Text :=   writeED(actual.previousSibling);
       edNext.Text :=   writeED(actual.nextSibling);
       edParent.Text := writeED(actual.GetParent);

       lbChild.Clear;
       lbComment.Clear;
       lbAttrib.Clear;

       if actual.hasChild then
       Begin
        tmpEle := actual.getFirstChild;
        while tmpEle <> nil do
         Begin
          lbChild.Items.Add(tmpEle.getName);
          tmpEle := tmpEle.nextSibling;
         End;
       End;

        tmpEle := actual.getFirstNode;
        while tmpEle <> nil do
         Begin
          if (tmpEle.getType <> ntElement) and (tmpEle.getType <> ntAttribute)
            then lbComment.Items.Add(tmpEle.getValue);
          tmpEle := tmpEle.next;
         End;

      if actual.hasAttribute then
       Begin
        tmpEle := actual.getFirstAttribute;
        while tmpEle <> nil do
         Begin
          lbAttrib.Items.Add(tmpEle.getName);
          tmpEle := tmpEle.nextSibling;
         End;
       End;
  End;
End;

function TMainForm.writeED(elem : TIcXMLNode) : String;
Begin
  if elem = nil then
   result := 'nil'
  else
   result := elem.getName;
End;

procedure TMainForm.btnParseClick(Sender: TObject);
begin
  if (FName = '') and (rbFromFile.Checked)
    then Exit;
  PageControl.ActivePage := tsTree;
  StatusBar.Panels[0].text := 'Parsing...';
  screen.Cursor := crHourGlass;
  btnParse.Enabled := false;
  ParseDlg.Show;
  pthread := TParseThread.Create(true);
  pThread.OnTerminate := pThread.ShowInvChars;
  pThread.FreeOnTerminate := true;
  mOut.Lines.Clear;
  pThread.Resume;
end;

procedure TMainForm.btnOpenClick(Sender: TObject);
begin
  OpenDialog.FileName := Fname;
  if OpenDialog.Execute
    then begin
      PageControl.ActivePage := tsInput;
      Fname := OpenDialog.FileName;
      StatusBar.Panels[0].text := 'Reading...';
      StatusBar.Panels[3].text := FName;
      screen.Cursor := crHourGlass;
      rthread := TReadThread.Create(false);
      rThread.FreeOnTerminate := true;
      btnParse.Enabled := true;
    end;
end;

procedure TReadThread.Execute;
begin
 with MainForm do begin
  try
    mIn.Lines.LoadFromFile(Fname);
    strings := mIn.Lines;
  except on e : Exception do
    MessageDlg('Application error: '+e.message,mtError,[mbOk],0);
  end;
  screen.Cursor := crDefault;
  StatusBar.Panels[0].Text := 'Finished';
 end;
end;

procedure TParseThread.Execute;
begin
 with MainForm do begin
  Timer.Enabled := true;
  tree.Items.Clear;
  try
    parseDlg.pb.Max := strings.Count;
    parseDlg.pb.Position := 0;
    if rbFromStream.Checked
      then begin
        stream.Clear;
        mIn.Lines.SaveToStream(stream);
        IcXMLParser.ParseFromStream(stream,doc);
      end
    else begin
      IcXMLParser.parse(FName,doc);
   end;
  except on e : EIcXMLParserError do
   begin
    Synchronize(CloseDlg);
    StatusBar.Panels[0].Text := 'Error';
    msg := Format('File : ''%s'' Line : %d (%d) - %s',[e.FileName,e.LineNumber,e.extLineNumber,e.message]);
    Synchronize(ShowMsg);
    PageControl.ActivePage := tsInput;
    SelectLine(mIn,e.LineNumber);
    screen.Cursor := crDefault;
    Timer.Enabled := false;
    TimerTimer(Application);
    parseDlg.pb.Position := 0;
    Exit;
   end;
  on e : EIcDOMException do
   begin
    Synchronize(CloseDlg);
    StatusBar.Panels[0].Text := 'Error';
    msg := e.message;
    Synchronize(ShowMsg);
    screen.Cursor := crDefault;
    Timer.Enabled := false;
    TimerTimer(Application);
    parseDlg.pb.Position := 0;
    Exit;
   end;
  on e : Exception do
   begin
    Synchronize(CloseDlg);
    StatusBar.Panels[0].Text := 'Error';
    msg := e.message;
    Synchronize(ShowMsg);
   end;
  end;
  Synchronize(CloseDlg);
  Timer.Enabled := false;
  TimerTimer(Application);

  StatusBar.Panels[0].Text := 'Building tree...';
  if doc <> nil
    then begin
      Synchronize(ShowTree);
    end;
  parseDlg.pb.Position := 0;

  if IcXMLParser.ValidateDocument
    then btnValidateClick(nil);

  screen.Cursor := crDefault;
  StatusBar.Panels[0].Text := 'Finished';
 end;
end;

procedure TParseThread.ShowMsg;
begin
  MessageDlg(msg,mtError,[mbOk],0);
end;

procedure TParseThread.ShowTree;
begin
  XMLToTree(MainForm.doc,MainForm.tree);
end;

procedure TParseThread.CloseDlg;
begin
  ParseDlg.Close;
  MainForm.btnParse.Enabled := true;
end;

procedure TParseThread.ShowInvChars(Sender : TObject);
begin
end;

procedure TMainForm.TimerTimer(Sender: TObject);
begin
  ParseDlg.pb.Position := IcXMLParser.GetLineNumber;
  ParseDlg.Panel4.Caption := IntToStr(IcXMLParser.getLineNumber);
end;

procedure InsertNode(el : TIcXMLElement; tree : TTreeView; parent : TTreeNode);
var tmp : TIcXMLElement;
    newParent : TTreeNode;
begin
  newParent := tree.Items.AddChildObject(parent,el.getName,el);
  tmp := el.getFirstChild;
    while tmp <> nil do
      begin
        InsertNode(tmp,tree,newParent);
        tmp := tmp.nextSibling;
      end;
end;

procedure XMLToTree(doc : TIcXMLDocument; tree : TTreeView);
begin
  InsertNode(doc.getDocumentElement,tree,nil);
end;

procedure TMainForm.GetRoot;
begin
     actual := doc.getDocumentElement;
     moveRefresh;
end;

procedure TMainForm.lbChildClick(Sender: TObject);
begin
     actual := actual.getChild(lbChild.ItemIndex+1);
     moveRefresh;
end;

procedure TMainForm.btUpClick(Sender: TObject);
var
  tmp : TIcXMLElement;
begin
     tmp := TIcXMLElement(Actual.getParent);
     if tmp <> nil then
     Begin
          Actual := tmp;
          self.moveRefresh;
     End;
end;

procedure TMainForm.btPrevClick(Sender: TObject);
var
  tmp : TIcXMLElement;
begin
     tmp := Actual.previousSibling as TIcXMLElement;
     if tmp <> nil then
     Begin
          Actual := tmp;
          self.moveRefresh;
     End;
end;

procedure TMainForm.btNextClick(Sender: TObject);
var
  tmp : TIcXMLElement;
begin
     tmp := Actual.nextSibling;
     if tmp <> nil then
     Begin
          Actual := tmp;
          self.moveRefresh;
     End;
end;

procedure TMainForm.btFreeClick(Sender: TObject);
var
   tmp : TIcXMLElement;
begin
     tmp := TIcXMLElement(actual.getParent);
     if tmp <> nil then
     Begin
        actual.Free;
        actual := tmp;
        moveRefresh;
     End;
end;

procedure TMainForm.FormDestroy(Sender: TObject);
begin
  if doc <> nil
    then doc.Free;
  stream.Free;
end;

procedure TMainForm.btRemoveClick(Sender: TObject);
begin
  doc.removeAttribute('encoding');
end;

procedure TMainForm.btnSaveClick(Sender: TObject);
begin
  if doc = nil
    then Exit;

  doc.WriteMode := TWriteMode(cbWrite.ItemIndex);
  PageControl.ActivePage := tsOutput;
  StatusBar.Panels[0].text := 'Writing...';
  screen.Cursor := crHourGlass;
  if rbToStream.Checked
    then begin
      stream.Clear;
      try
        doc.WriteToStream(stream);
      except on e : Exception do
        begin
          screen.Cursor := crDefault;
          mOut.Lines.clear;
          MessageDlg('Write error: '+e.Message,mtError,[mbOk],0);
        end;
      end;
      stream.Seek(0,0);
      try
        mOut.Lines.LoadFromStream(stream);
      except on e : Exception do
        MessageDlg('Application error: '+e.Message,mtError,[mbOk],0);
      end;
    end
  else if SaveDialog.Execute
    then doc.WriteToFile(SaveDialog.FileName);
  screen.Cursor := crDefault;
  StatusBar.Panels[0].Text := 'Finished';

end;

procedure TMainForm.btnSampleClick(Sender: TObject);
var el,prod : TIcXMLElement;
    i : integer;
    cost : real;
begin
  PageControl.ActivePage := tsOutput;
  Randomize;
  doc := TIcXMLDocument.CreateDocument;

  doc.AssignParser(IcXMLParser);  // associate document with xmlParser

  doc.setEncoding('UTF-8');
  el := TIcXMLElement.CreateElement('order',doc);
  doc.setDocumentElement(el);
  el.setAttribute('order_number',IntToStr(Random(1000)));
  el.setAttribute('customer_id',IntToStr(Random(10)));
  el.setAttribute('date',DateToStr(Now));
  prod := TIcXMLElement.CreateElement('supplier',doc);
  el.appendChild(prod);
  prod.setAttribute('name','Shadow GmbH');
  prod.setAttribute('city','Szczecin');
  prod.setAttribute('country','Poland');
  prod := TIcXMLElement.CreateElement('products',doc);
  prod.setCharData(TIcXMLText.CreateText('List of positions',doc));
  el.appendChild(prod);
  cost := 0;
  for i := 1 to Random(10)+1 do
    begin
      el := TIcXMLElement.CreateElement('pos'+IntToStr(i),doc);
      prod.appendChild(el);
      el.setAttribute('quantity',IntToStr(Random(20)));
      el.setAttribute('price',FloatToStr(Random(1000)/10));
      cost := cost+StrToFloat(el.getAttribute('quantity'))*StrToFloat(el.getAttribute('price'));
    end;
  prod.setCharData(TIcXMLText.CreateText('Total cost = '+FloatToStr(cost),doc));

  if doc <> nil
    then begin
      tree.Items.Clear;
      XMLToTree(doc,tree);
      stream.Clear;
      doc.WriteMode := wmStandalone;
      doc.WriteToStream(stream);
      stream.Seek(0,0);
      mOut.Lines.LoadFromStream(stream);
    end;
  screen.Cursor := crDefault;
  btnSave.Enabled := true;
end;

procedure TMainForm.FormCreate(Sender: TObject);
begin
  Caption := 'XMLParser v. '+IcXMLParser.Version;
  fName := '';
  doc := nil;
  cbStd.Checked := IcXMLParser.StandardXML;
  cbValidate.Checked := IcXMLParser.ValidateDocument;
  cbInternet.Checked := IcXMLParser.RetrieveInternetURI; 
  stream := TMemoryStream.Create;
  PageControl.ActivePage := tsInput;
  strings := TStringList.Create;
  cbWrite.ItemIndex := 0;
  SendMessage(mErrors.Handle,           // This is the Handle of the ListBox to add the scroll bar to
  LB_SetHorizontalExtent,// The message to add the scroll bar
                                              5000,                             // The width in pixels that you wish to be scrollable
                                              longint(0));
end;

procedure TMainForm.cbStdClick(Sender: TObject);
begin
  IcXMLParser.StandardXML := cbStd.Checked;
end;

procedure TMainForm.btnExitClick(Sender: TObject);
begin
  Application.Terminate;
end;

procedure TMainForm.tsMoveShow(Sender: TObject);
begin
  if doc <> nil
    then begin
      GetRoot;
      btPrev.Enabled := true;
      btNext.Enabled := true;
      btUp.Enabled := true;
      btFree.Enabled := true;
    end
    else begin
      btPrev.Enabled := false;
      btNext.Enabled := false;
      btUp.Enabled := false;
      btFree.Enabled := false;
    end;
end;

procedure TMainForm.btnValidateClick(Sender: TObject);
begin
  screen.Cursor := crHourGlass;
  btnValidate.Enabled := false;
  ValidDlg.Show;
  vThread := TValidateThread.Create(true);
  vThread.OnTerminate := vThread.ShowResult;
  vThread.FreeOnTerminate := true;
  vThread.Resume;
end;

procedure TValidateThread.Execute;
begin
 with MainForm do begin
  mErrors.Items.Clear;
  vTimer.Enabled := true;
  isValid := IcXMLParser.Validate(doc);
  vTimer.Enabled := false;
  Synchronize(CloseDlg);
  screen.Cursor := crDefault;
 end;
end;

procedure TValidateThread.ShowResult(Sender : TObject);
begin
 with MainForm do begin
  if not isValid
    then begin
      MessageDlg(Format('Document is not valid. [%d errors.]',
         [IcXMLParser.ValidationErrors.Count]),mtInformation,[mbOk],0);
      PageControl.ActivePage := tsOutput;
      IcXMLParser.ValidationErrors.CreateMessagesList(mErrors.Items);
      synchronize(Write);
    end
  else MessageDlg('Document is valid.',mtInformation,[mbOk],0);
 end;
end;

procedure TValidateThread.CloseDlg;
begin
  ValidDlg.Close;
  MainForm.btnValidate.Enabled := true;
end;

procedure TValidateThread.Write;
var wm : byte;
begin
 with MainForm do begin
  wm := cbWrite.ItemIndex;
  cbWrite.ItemIndex := 1;
  btnSaveClick(nil);
  cbWrite.ItemIndex := wm;
 end;
end;

procedure TMainForm.cbValidateClickte(Sender: TObject);
begin
  IcXMLParser.ValidateDocument := cbValidate.Checked;
end;

procedure TMainForm.rbFromFileClick(Sender: TObject);
begin
  if rbFromFile.Checked
    then StatusBar.Panels[1].Text := 'FILE';
end;

procedure TMainForm.rbFromStreamClick(Sender: TObject);
begin
  if rbFromStream.Checked
    then StatusBar.Panels[1].Text := 'STREAM';
end;

procedure TMainForm.rbToFileClick(Sender: TObject);
begin
  if rbToFile.Checked
    then StatusBar.Panels[2].Text := 'FILE';
end;

procedure TMainForm.rbToStreamClick(Sender: TObject);
begin
  if rbToStream.Checked
    then StatusBar.Panels[2].Text := 'STREAM';
end;


procedure TMainForm.XMLParserFileNotFound(Sender: TObject;
  FileName: String);
begin
  if not cbIgnore.Checked
    then MessageDlg(Format('Can''t retrieve value of external node: "%s". File not found "%s".',
             [TIcExternalNode(sender).GetName,FileName]),
             mtWarning,[mbOk],0);
end;

procedure TMainForm.vTimerTimer(Sender: TObject);
begin
  ValidDlg.Panel4.Caption := IntToStr(IcXMLParser.ValidationErrors.Count);
end;

function TMainForm.FindInTree(node: TIcXMLNode) : TTreeNode;
var
 treeNode : TTreeNode;
Begin
 treeNode := Tree.Items.GetFirstNode;

 while (treeNode <> nil) and (treeNode.data <> node) do
 Begin
   treeNode := treeNode.GetNext;
 End;

 result := treeNode;
End;

procedure TMainForm.SelectInTree(node : TIcXMLNode);
var
 ttmp : TTreeNode;
begin
  if not (node is TIcXMLElement)
    then Exit;
  if node = nil then
   ttmp := Tree.Items.GetFirstNode
  else
   ttmp := FindInTree(node);
  ttmp.Selected := true;
  tree.SetFocus;
End;

procedure TMainForm.mErrorsDblClick(Sender: TObject);
begin
 PageControl.ActivePage := tsTree;

 if mErrors.ItemIndex > -1 then
   SelectInTree(TIcError(IcXMLParser.ValidationErrors[mErrors.ItemIndex]).node);
end;

procedure TMainForm.SelectLine(memo : TCustomMemo; number : integer);
var i : integer;
    pos : longint;
begin
  pos := 0;
  for i := 1 to number-1 do
    pos := pos+Length(memo.lines[i-1]);

  memo.setFocus;
  memo.SelStart := 0;
  memo.SelStart := pos;
  memo.SelLength := Length(memo.lines[number-1]);
  memo.ScrollBy(0,number);
  memo.Repaint;
end;

procedure TMainForm.cbFormatClick(Sender: TObject);
begin
  IcXMLParser.FormatedOutput := cbFormat.Checked;
end;

procedure TMainForm.IcXMLParserFileNotFound(Sender: TObject;
  FileName: String);
begin
  Application.MessageBox(PChar('Can''t retrieve data from URI: '+FileName),'Error',
  MB_OK+MB_ICONINFORMATION);
end;


procedure TMainForm.cbInternetClick(Sender: TObject);
begin
  IcXMLParser.RetrieveInternetURI := cbInternet.Checked;
end;

end.
