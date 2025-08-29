unit Main;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, ExtCtrls, Buttons, IcXMLParser, ToolWin, ValidInfo, ParseInfo;

type
  TParseThread = class(TThread)
    procedure Execute; override;
    procedure ShowTree;
    procedure CloseDlg;
  end;

  TReadThread = class(TThread)
    procedure Execute; override;
  end;

  TValidateThread = class(TThread)
    procedure Execute; override;
    procedure CloseDlg;
    procedure Write;
  end;

  TMainForm = class(TForm)
    OpenDialog: TOpenDialog;
    StatusBar: TStatusBar;
    Timer: TTimer;
    SaveDialog: TSaveDialog;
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
    mOut: TRichEdit;
    mIn: TRichEdit;
    mErrors: TListBox;
    cbFormat: TCheckBox;
    IcXMLParser: TIcXMLParser;
    cbInternet: TCheckBox;
    Panel2: TPanel;
    btnOpen: TButton;
    btnSave: TButton;
    btnParse: TButton;
    btnValidate: TButton;
    btnSample: TButton;
    btnExit: TButton;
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
    procedure XMLParser2FileNotFound(Sender: TObject; FileName: String);
    procedure Button2Click(Sender: TObject);
    procedure vTimerTimer(Sender: TObject);
    procedure mErrorsDblClick(Sender: TObject);
    procedure cbFormatClick(Sender: TObject);
    procedure cbInternetClick(Sender: TObject);
    procedure IcXMLParserFileNotFound(Sender: TObject; FileName: String);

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
    procedure ClearErrors;
    procedure ClearInput;
    procedure ClearTree;
    procedure ClearOutput;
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
  mErrors.Items.Clear;  
  PageControl.ActivePage := tsTree;
  StatusBar.Panels[0].text := 'Parsing...';
  screen.Cursor := crHourGlass;
  btnParse.Enabled := false;
  ParseDlg.Show;
  pthread := TParseThread.Create(false);
  pThread.FreeOnTerminate := true;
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
    ClearErrors;
    ClearInput;
    ClearTree;
    ClearOutput;
    mIn.Lines.BeginUpdate;
    mIn.Lines.LoadFromFile(FName);
    mIn.Lines.EndUpdate;
    strings := mIn.Lines;
  except on e : Exception do
    Application.MessageBox(PChar('Application error'+e.message),'Error',MB_OK+MB_ICONINFORMATION);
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
        IcXMLParser.Parse(stream,doc);
      end
    else begin
      IcXMLParser.parse(FName,doc);
   end;
  except on e : EIcXMLParserError do
   begin
    Synchronize(CloseDlg);
    StatusBar.Panels[0].Text := 'Error';
    Application.MessageBox(PChar(Format('File : ''%s'' Line : %d - %s',[e.FileName,e.LineNumber,e.message])),'Error',MB_OK+MB_ICONINFORMATION);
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
    Application.MessageBox(PChar(e.message),'Error',MB_OK+MB_ICONINFORMATION);
    screen.Cursor := crDefault;
    Timer.Enabled := false;
    TimerTimer(Application);
    parseDlg.pb.Position := 0;
    Exit;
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

procedure TParseThread.ShowTree;
begin
  MainForm.tree.Items.BeginUpdate;
  XMLToTree(MainForm.doc,MainForm.tree);
  MainForm.tree.Items.EndUpdate;
end;

procedure TParseThread.CloseDlg;
begin
  ParseDlg.Close;
  MainForm.btnParse.Enabled := true;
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
        doc.Write(stream);
      except on Exception do
        begin
          screen.Cursor := crDefault;
          clearOutput;
        end;
      end;
      stream.Seek(0,0);
      try
        mOut.Lines.BeginUpdate;
        mOut.Lines.LoadFromStream(stream);
        mOut.Lines.EndUpdate;
      except on e : Exception do
        MessageDlg('Application error: '+e.Message,mtError,[mbOk],0);
      end;
    end
  else if SaveDialog.Execute
    then doc.Write(SaveDialog.FileName);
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
  doc := TIcXMLDocument.Create;

  doc.AssignParser(IcXMLParser);
  // assigns XMLParser component to document created manually
  // you don't need to call this procedure with documents
  // created by parser  doc.AssignParser(XMLParser);

  doc.setEncoding('UTF-8');
  el := TIcXMLElement.Create('order',doc);
  doc.setDocumentElement(el);
  el.setAttribute('order_number',IntToStr(Random(1000)));
  el.setAttribute('customer_id',IntToStr(Random(10)));
  el.setAttribute('date',DateToStr(Now));
  prod := TIcXMLElement.Create('supplier',doc);
  el.appendChild(prod);
  prod.setAttribute('name','Shadow GmbH');
  prod.setAttribute('city','Szczecin');
  prod.setAttribute('country','Poland');
  prod := TIcXMLElement.Create('products',doc);
  prod.setCharData(TIcXMLText.Create('List of positions',doc));
  el.appendChild(prod);
  cost := 0;
  for i := 1 to Random(10)+1 do
    begin
      el := TIcXMLElement.Create('pos'+IntToStr(i),doc);
      prod.appendChild(el);
      el.setAttribute('quantity',IntToStr(Random(20)));
      el.setAttribute('price',FloatToStr(Random(1000)/10));
      cost := cost+StrToFloat(el.getAttribute('quantity'))*StrToFloat(el.getAttribute('price'));
    end;
  prod.setCharData(TIcXMLText.Create('Total cost = '+FloatToStr(cost),doc));

  if doc <> nil
    then begin
      ClearTree;
      XMLToTree(doc,tree);
      stream.Clear;
      doc.WriteMode := wmStandalone;
      doc.Write(stream);
      stream.Seek(0,0);
      mOut.Lines.BeginUpdate;
      mOut.Lines.LoadFromStream(stream);
      mOut.Lines.EndUpdate;
    end;
  screen.Cursor := crDefault;
  btnSave.Enabled := true;
end;

procedure TMainForm.FormCreate(Sender: TObject);
begin
  fName := '';
  doc := nil;
  cbStd.Checked := IcXMLParser.StandardXML;
  cbValidate.Checked := IcXMLParser.ValidateDocument;
  cbInternet.Checked := IcXMLParser.RetrieveInternetURI; 
  stream := TMemoryStream.Create;
  PageControl.ActivePage := tsInput;
  strings := TStringList.Create;
  cbWrite.ItemIndex := 0;
  Caption := 'XMLParser v. '+IcXMLParser.Version;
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
  vThread := TValidateThread.Create(false);
  vThread.FreeOnTerminate := true;
end;

procedure TValidateThread.Execute;
var isValid : boolean;
begin
 with MainForm do begin
  mErrors.Items.Clear;
  vTimer.Enabled := true;
  isValid := IcXMLParser.Validate(doc);
  vTimer.Enabled := false;
  Synchronize(CloseDlg);
  screen.Cursor := crDefault;
  if not isValid
    then begin
      Application.MessageBox(PChar('Document is not valid. ['+IntToStr(IcxmlParser.ValidationErrors.Count)+
      ' errors.]'),'Validation',MB_OK+MB_ICONINFORMATION);
      PageControl.ActivePage := tsOutput;
      IcxmlParser.ValidationErrors.CreateMessagesList(mErrors.Items);
      synchronize(Write);
    end
  else Application.MessageBox('Document is valid.','Validation',MB_OK+MB_ICONINFORMATION);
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


procedure TMainForm.XMLParser2FileNotFound(Sender: TObject;
  FileName: String);
begin
  if not cbIgnore.Checked
    then MessageDlg(Format('Can''t retrieve value of external node: "%s". File not found "%s".',
             [TIcExternalNode(sender).GetName,FileName]),
             mtWarning,[mbOk],0);
end;

procedure TMainForm.Button2Click(Sender: TObject);
begin
  doc.Clear;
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
end;

procedure TMainForm.cbFormatClick(Sender: TObject);
begin
  IcXMLParser.FormatedOutput := cbFormat.Checked;
end;

procedure TMainForm.cbInternetClick(Sender: TObject);
begin
  IcXMLParser.RetrieveInternetURI := cbInternet.Checked;
end;

procedure TMainForm.IcXMLParserFileNotFound(Sender: TObject;
  FileName: String);
begin
  Application.MessageBox(PChar('Can''t retrieve data from URI: '+FileName),'Error',
  MB_OK+MB_ICONINFORMATION);
end;

procedure TMainForm.ClearErrors;
begin
  mErrors.Items.BeginUpdate;
  mErrors.Items.Clear;
  mErrors.Items.EndUpdate;
end;

procedure TMainForm.ClearInput;
begin
  mIn.Lines.BeginUpdate;
  mIn.Lines.Clear;
  mIn.Lines.EndUpdate;
end;

procedure TMainForm.ClearTree;
begin
  tree.Items.BeginUpdate;
  tree.Items.Clear;
  tree.Items.EndUpdate;
end;

procedure TMainForm.ClearOutput;
begin
  mOut.Lines.BeginUpdate;
  mOut.Lines.Clear;
  mOut.Lines.EndUpdate;
end;


end.
