unit UFrmConfigSalon;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, ExtDlgs, Mask, DBCtrls, DB, shared, cxGraphics,
  dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type

  TFrmConfigSalon = class(TForm)
    Panel1: TPanel;
    Image1: TImage;
    Panel2: TPanel;
    btnguardar: TcxButton;
    btnsalir: TcxButton;
    lbnmesa: TEdit;
    cmbtipomesa: TComboBox;
    Button3: TcxButton;
    btnEliminaMesa: TcxButton;
    idsalon: TDBEdit;
    GroupBox1: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    imgtipomesa: TImage;
    PArrmesa: TEdit;
    modo: TEdit;
    btncambianum: TcxButton;
    Salon: TGroupBox;
    Label2: TLabel;
    Label1: TLabel;
    Mesatipo: TImage;
    nombresalon: TDBEdit;
    Button1: TcxButton;
    OPBMP: TOpenPictureDialog;
    tmp_num: TEdit;
    procedure FormActivate(Sender: TObject);
    procedure btnsalirClick(Sender: TObject);
    procedure cmbtipomesaChange(Sender: TObject);
    procedure cmbtipomesaSelect(Sender: TObject);
    procedure CreaMesabmp(i,nmesa,tmesa,vtop,vleft:integer);
    procedure MueveLabel(parr:integer);
    procedure lbnmesaClick(Sender: TObject);
    procedure lbnmesaChange(Sender: TObject);
    procedure btncambianumClick(Sender: TObject);
    procedure Image1Click(Sender: TObject);
    procedure MesatipoMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure Button3Click(Sender: TObject);
    procedure btnEliminaMesaClick(Sender: TObject);
    function Text2BD(S:String):String;
    procedure nombresalonExit(Sender: TObject);
    procedure btnguardarClick(Sender: TObject);
    procedure MesatipoMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure MesatipoMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure Button1Click(Sender: TObject);
    procedure lbnmesaKeyPress(Sender: TObject; var Key: Char);
    procedure lbnmesaExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    accion : string;

    graba : boolean;

  end;

  TMesabmp = class(TImage)
    private
      procedure Click;override;
    public
      NMesa,PArr,NTMesa:integer;
      TMesa,NombMesa:string;
    end;


var
  FrmConfigSalon: TFrmConfigSalon;
  seleccion:TObject;
  mesa: array [0..250] of TMesabmp;
  numerom: array [0..250] of TLabel;
  countmesa,count_mesaeliminada,xori,yori:integer;
  Capturing:Boolean;
  MouseDownSpot:TPoint;
  mesaeliminada: array [0..250] of TMesabmp;
  Move:Boolean;


implementation

uses DmBD, UFormMConfigSalon;

{$R *.dfm}

function Tfrmconfigsalon.Text2BD(S:String):String;
var
  I,Largo:Integer;
  M:Char;
  Palabra:String;
begin
   Palabra:='';
   I:=1;
   Largo:=Length(S);
   while (I <= Largo) do
    begin
      M:=S[I];
      if ((((Ord(M)>=33) and (Ord(M)<=41) and (Ord(M)<>37)) or ((Ord(M)>=58) and (Ord(M)<=64))) or (((Ord(M)>=91) and (Ord(M)<=96)) or ((M='¿') or (M='¡'))) or
         (((Ord(M)>=123) and (Ord(M)<=163)) or ((Ord(M)>=166) and (Ord(M)<=208)))) or ((((Ord(M)>=210) and (Ord(M)<=240)) or ((Ord(M)>=242) and (Ord(M)<=254)))) then
        begin
           Palabra:=M+Palabra;
           Delete(S,I,1); //Borra del String S, la Posicion I un caracter
           Dec(Largo);  //Disminuye el Tamaño(Cifra) del String S
        end
       else
        Inc(I);
    end;

   Text2BD:=S;
end;

procedure TFrmConfigSalon.CreaMesabmp(i,nmesa,tmesa,vtop,vleft:integer);
var
TipoMesa:integer;
begin
    mesa[i]:= TMesabmp.Create(Application);
    mesa[i].Parent:= Panel1;
    mesa[i].Name:='Mesa'+inttostr(nmesa);
    mesa[i].NombMesa:='Mesa'+inttostr(nmesa);
    mesa[i].NMesa:=nmesa;
    mesa[i].PArr:=i;
    mesa[i].NTMesa:=tmesa;
    TipoMesa:=tmesa;

         Case TipoMesa of
         1: mesa[i].TMesa:='m1verde.bmp';
         2: mesa[i].TMesa:='m2verde.bmp';
         3: mesa[i].TMesa:='m3verde.bmp';
         4: mesa[i].TMesa:='m4verde.bmp';
         5: mesa[i].TMesa:='m5verde.bmp';
         6: mesa[i].TMesa:='m6verde.bmp';
         7: mesa[i].TMesa:='m7verde.bmp';
         8: mesa[i].TMesa:='m8verde.bmp';
         9: mesa[i].TMesa:='m9verde.bmp';
         10: mesa[i].TMesa:='m10verde.bmp';
         11: mesa[i].TMesa:='m11verde.bmp';
         12: mesa[i].TMesa:='m12verde.bmp';
         13: mesa[i].TMesa:='m13verde.bmp';
         14: mesa[i].TMesa:='m14verde.bmp';
         15: mesa[i].TMesa:='m15verde.bmp';
         16: mesa[i].TMesa:='m16verde.bmp';
         17: mesa[i].TMesa:='m17verde.bmp';
         18: mesa[i].TMesa:='m18verde.bmp';
         19: mesa[i].TMesa:='m19verde.bmp';
         20: mesa[i].TMesa:='m20verde.bmp';
         end;

         Case TipoMesa of
         1: mesa[i].Picture.LoadFromFile('PDV\m1verde.bmp');
         2: mesa[i].Picture.LoadFromFile('PDV\m2verde.bmp');
         3: mesa[i].Picture.LoadFromFile('PDV\m3verde.bmp');
         4: mesa[i].Picture.LoadFromFile('PDV\m4verde.bmp');
         5: mesa[i].Picture.LoadFromFile('PDV\m5verde.bmp');
         6: mesa[i].Picture.LoadFromFile('PDV\m6verde.bmp');
         7: mesa[i].Picture.LoadFromFile('PDV\m7verde.bmp');
         8: mesa[i].Picture.LoadFromFile('PDV\m8verde.bmp');
         9: mesa[i].Picture.LoadFromFile('PDV\m9verde.bmp');
         10: mesa[i].Picture.LoadFromFile('PDV\m10verde.bmp');
         11: mesa[i].Picture.LoadFromFile('PDV\m11verde.bmp');
         12: mesa[i].Picture.LoadFromFile('PDV\m12verde.bmp');
         13: mesa[i].Picture.LoadFromFile('PDV\m13verde.bmp');
         14: mesa[i].Picture.LoadFromFile('PDV\m14verde.bmp');
         15: mesa[i].Picture.LoadFromFile('PDV\m15verde.bmp');
         16: mesa[i].Picture.LoadFromFile('PDV\m16verde.bmp');
         17: mesa[i].Picture.LoadFromFile('PDV\m17verde.bmp');
         18: mesa[i].Picture.LoadFromFile('PDV\m18verde.bmp');
         19: mesa[i].Picture.LoadFromFile('PDV\m19verde.bmp');
         20: mesa[i].Picture.LoadFromFile('PDV\m20verde.bmp');
         end;
         mesa[i].Stretch:=True;
         mesa[i].AutoSize:=True;
         mesa[i].Left:=vleft;
         mesa[i].Top:=vtop;
         mesa[i].Transparent:=True;
         mesa[i].Visible:=True;
         mesa[i].BringToFront;
         mesa[i].DragMode:=dmManual;
         mesa[i].OnMouseMove:=mesatipo.OnMouseMove;
         mesa[i].OnMouseDown:=mesatipo.OnMouseDown;
         mesa[i].OnMouseUp:=mesatipo.OnMouseUp;
         countmesa:=countmesa+1;
         numerom[i]:= TLabel.Create(Application);
         numerom[i].Parent:= Panel1;
         numerom[i].Name:='lbl'+mesa[i].Name;
         numerom[i].Caption:=inttostr(mesa[i].NMesa);
         numerom[i].Font.Size:=12;
         numerom[i].Font.Color:=clRed;
         numerom[i].Font.Style:=[fsBold];
         numerom[i].Transparent:=True;
         numerom[i].Left:=mesa[i].Left;
         numerom[i].Top:=mesa[i].Top;
         numerom[i].BringToFront;
end;

procedure TFrmConfigSalon.MueveLabel(parr:integer);
begin
    numerom[parr].Left:=mesa[parr].Left;
    numerom[parr].Top:=mesa[parr].Top;
    numerom[parr].Refresh;
end;

procedure TFrmConfigSalon.FormActivate(Sender: TObject);
var
s:string;
nmesa,tmesa,vtop,vleft,i:integer;

begin


   countmesa              := 0;
   count_mesaeliminada    := 0;
   lbnmesa.Enabled        := False;
   cmbtipomesa.Enabled    := False;
   btnEliminaMEsa.Enabled := False;

   if accion='cargar' then begin

      image1.Width  := 900;
      image1.Height := 700;

      try

         image1.Picture.LoadFromFile('PDV\'+nombresalon.Text+'.bmp');

      except

         ShowMessage('La imagen '+nombresalon.Text+', No Existe');

      end;

      image1.AutoSize := True;
      image1.Visible  := True;

      image1.BringToFront;

      s := 'select * from detalle_salon where id_salon = ' + idsalon.Text;

      ModuloBD.qSS_Q1.SQL.Clear;
      ModuloBD.qSS_Q1.SQL.Add(s);
      ModuloBD.qSS_Q1.Open;

      i := 0;

      while not ModuloBD.qSS_Q1.Eof do begin

         nmesa := ModuloBD.qSS_Q1.fieldbyname('nmesa').AsInteger;
         tmesa := ModuloBD.qSS_Q1.fieldbyname('tipomesa').AsInteger;
         vtop  := ModuloBD.qSS_Q1.fieldbyname('vtop').AsInteger;
         vleft := ModuloBD.qSS_Q1.fieldbyname('vleft').AsInteger;

         CreaMesabmp(i,nmesa,tmesa,vtop,vleft);

         i := i+1;

         ModuloBD.qSS_Q1.Next;

      end;

   end;

   if accion='nuevo' then begin

      image1.Width    := 680;
      image1.Height   := 600;
      image1.Picture  := nil;
      image1.AutoSize := True;
      image1.Visible  := True;

      image1.BringToFront;

   end;

   //LLeno el Combobox de imagenes
   cmbtipomesa.Items.Add('m1verde.bmp');
   cmbtipomesa.Items.Add('m2verde.bmp');
   cmbtipomesa.Items.Add('m3verde.bmp');
   cmbtipomesa.Items.Add('m4verde.bmp');
   cmbtipomesa.Items.Add('m5verde.bmp');
   cmbtipomesa.Items.Add('m6verde.bmp');
   cmbtipomesa.Items.Add('m7verde.bmp');
   cmbtipomesa.Items.Add('m8verde.bmp');
   cmbtipomesa.Items.Add('m9verde.bmp');
   cmbtipomesa.Items.Add('m10verde.bmp');
   cmbtipomesa.Items.Add('m11verde.bmp');
   cmbtipomesa.Items.Add('m12verde.bmp');
   cmbtipomesa.Items.Add('m13verde.bmp');
   cmbtipomesa.Items.Add('m14verde.bmp');
   cmbtipomesa.Items.Add('m15verde.bmp');
   cmbtipomesa.Items.Add('m16verde.bmp');
   cmbtipomesa.Items.Add('m17verde.bmp');
   cmbtipomesa.Items.Add('m18verde.bmp');
   cmbtipomesa.Items.Add('m19verde.bmp');
   cmbtipomesa.Items.Add('m20verde.bmp');

   modo.Text:='0';

end;

procedure TFrmConfigSalon.btnsalirClick(Sender: TObject);
var

   i,j:integer;
   nmesa:string;
   eliminada:Boolean;

begin

   i := 0;

   if countmesa>0 then begin

      if count_mesaeliminada>0 then begin

         while i<countmesa do begin

            j := 0;

            while j<count_mesaeliminada do begin

               if mesaeliminada[j].PArr=i then begin

                  eliminada := True;
                  j := count_mesaeliminada;

               end
               else begin

                  eliminada := False;
                  j := j+1;

               end;

            end;

            if eliminada then begin

               i := i+1;

            end
            else begin

               mesa[i].Destroy;
               numerom[i].Destroy;

               i := i+1;

            end;

         end;

      end
      else begin

         while i<countmesa do begin

            mesa[i].Destroy;
            numerom[i].Destroy;

            i := i+1;

         end;

      end;

   end;

   if count_mesaeliminada>0 then begin

      i := 0;

      while i<count_mesaeliminada do begin

         mesaeliminada[i].Destroy;

         i := i+1;

      end;

   end;

   image1.OnClick(seleccion);

   close;

end;

procedure TMesabmp.Click;
begin

   inherited Click;

   FrmConfigsalon.modo.Text:='1';
   FrmConfigsalon.PArrmesa.Text:=inttostr(parr);
   FrmConfigsalon.lbnmesa.Text:=inttostr(nmesa);
   FrmConfigsalon.tmp_num.Text:=inttostr(nmesa);
   FrmConfigsalon.cmbtipomesa.Text:=tmesa;
   FrmConfigsalon.cmbtipomesa.OnChange(seleccion);
   FrmConfigsalon.btncambianum.Enabled:=False;
   FrmConfigsalon.lbnmesa.Enabled:=True;
   FrmConfigsalon.cmbtipomesa.Enabled:=True;
   FrmConfigsalon.btnEliminaMesa.Enabled:=True;

end;


procedure TFrmConfigSalon.cmbtipomesaChange(Sender: TObject);
begin

   if cmbtipomesa.Text='' then begin

      imgtipomesa.Picture:= nil;

   end;

   if cmbtipomesa.Text<>'' then begin

      if FileExists('PDV\'+cmbtipomesa.Text) then begin

         imgtipomesa.Picture.LoadFromFile('PDV\'+cmbtipomesa.Text);

      end
      else begin

         showmessage('No Existe Imagen Seleccionada en carpeta PDV');

      end;

   end;

end;


procedure TFrmConfigSalon.cmbtipomesaSelect(Sender: TObject);
begin

   if lbnmesa.Text<>'' then begin

      if FileExists('PDV\'+cmbtipomesa.Text) then begin

         mesa[strtoint(PArrmesa.Text)].Picture.LoadFromFile('PDV\'+cmbtipomesa.Text);
         mesa[strtoint(PArrmesa.Text)].TMesa:=cmbtipomesa.Text;

         if (mesa[strtoint(PArrmesa.Text)].TMesa='m1verde.bmp') then mesa[strtoint(PArrmesa.Text)].NTMesa:=1;
         if (mesa[strtoint(PArrmesa.Text)].TMesa='m2verde.bmp') then mesa[strtoint(PArrmesa.Text)].NTMesa:=2;
         if (mesa[strtoint(PArrmesa.Text)].TMesa='m3verde.bmp') then mesa[strtoint(PArrmesa.Text)].NTMesa:=3;
         if (mesa[strtoint(PArrmesa.Text)].TMesa='m4verde.bmp') then mesa[strtoint(PArrmesa.Text)].NTMesa:=4;
         if (mesa[strtoint(PArrmesa.Text)].TMesa='m5verde.bmp') then mesa[strtoint(PArrmesa.Text)].NTMesa:=5;
         if (mesa[strtoint(PArrmesa.Text)].TMesa='m6verde.bmp') then mesa[strtoint(PArrmesa.Text)].NTMesa:=6;
         if (mesa[strtoint(PArrmesa.Text)].TMesa='m7verde.bmp') then mesa[strtoint(PArrmesa.Text)].NTMesa:=7;
         if (mesa[strtoint(PArrmesa.Text)].TMesa='m8verde.bmp') then mesa[strtoint(PArrmesa.Text)].NTMesa:=8;
         if (mesa[strtoint(PArrmesa.Text)].TMesa='m9verde.bmp') then mesa[strtoint(PArrmesa.Text)].NTMesa:=9;
         if (mesa[strtoint(PArrmesa.Text)].TMesa='m10verde.bmp') then mesa[strtoint(PArrmesa.Text)].NTMesa:=10;
         if (mesa[strtoint(PArrmesa.Text)].TMesa='m11verde.bmp') then mesa[strtoint(PArrmesa.Text)].NTMesa:=11;
         if (mesa[strtoint(PArrmesa.Text)].TMesa='m12verde.bmp') then mesa[strtoint(PArrmesa.Text)].NTMesa:=12;
         if (mesa[strtoint(PArrmesa.Text)].TMesa='m13verde.bmp') then mesa[strtoint(PArrmesa.Text)].NTMesa:=13;
         if (mesa[strtoint(PArrmesa.Text)].TMesa='m14verde.bmp') then mesa[strtoint(PArrmesa.Text)].NTMesa:=14;
         if (mesa[strtoint(PArrmesa.Text)].TMesa='m15verde.bmp') then mesa[strtoint(PArrmesa.Text)].NTMesa:=15;
         if (mesa[strtoint(PArrmesa.Text)].TMesa='m16verde.bmp') then mesa[strtoint(PArrmesa.Text)].NTMesa:=16;
         if (mesa[strtoint(PArrmesa.Text)].TMesa='m17verde.bmp') then mesa[strtoint(PArrmesa.Text)].NTMesa:=17;
         if (mesa[strtoint(PArrmesa.Text)].TMesa='m18verde.bmp') then mesa[strtoint(PArrmesa.Text)].NTMesa:=18;
         if (mesa[strtoint(PArrmesa.Text)].TMesa='m19verde.bmp') then mesa[strtoint(PArrmesa.Text)].NTMesa:=19;
         if (mesa[strtoint(PArrmesa.Text)].TMesa='m20verde.bmp') then mesa[strtoint(PArrmesa.Text)].NTMesa:=20;

         mesa[strtoint(PArrmesa.Text)].Refresh;
         cmbtipomesa.OnChange(Sender);

      end
      else begin

         showmessage('No Existe Imagen Seleccionada en carpeta PDV');

      end;

   end
   else begin

       cmbtipomesa.OnChange(Sender);

   end;

end;

procedure TFrmConfigSalon.lbnmesaClick(Sender: TObject);
begin
modo.Text:='0';
end;

procedure TFrmConfigSalon.lbnmesaExit(Sender: TObject);
begin

    if (Trim(lbnmesa.text) = '999')
    or (Trim(lbnmesa.text) = '9999')
    or (Trim(lbnmesa.text) = '99999') then begin

       ShowMessage('ADVERTENCIA: No se pueden seleccionar estos número de mesas: 999, 9999 y 99999.');

       lbnmesa.text := '';

       Exit;

    end;


end;

procedure TFrmConfigSalon.lbnmesaKeyPress(Sender: TObject; var Key: Char);
begin

   if   not (key in ['0'..'9',chr(8)])
   then key:=chr(0);

end;

procedure TFrmConfigSalon.lbnmesaChange(Sender: TObject);
begin

   modo.Text:='0';
   btncambianum.Enabled:=True;

end;


procedure TFrmConfigSalon.btncambianumClick(Sender: TObject);
var

   i, j, count : integer;

   id_salon, nombre, numeromesa, id_sector, tipo_mesa, left, top, s : string;

   eliminada:boolean;

begin

   count:=0;

   while i<countmesa do begin

      if   mesa[i].NMesa=strtoint(lbnmesa.Text)
      then Count := count+1;

      i := i+1;

   end;

   if count>0 then begin

      showmessage ('N° Mesa ya existe en el salón');

      lbnmesa.text:=tmp_num.text;

      Exit;

   end;

   if (tmp_num.text<>'') and (count=0) then begin

      while i<countmesa do begin

         if   mesa[i].NMesa=strtoint(tmp_num.Text)
         then mesa[i].Nmesa:=strtoint(lbnmesa.Text);

         mesa[i].Refresh;

         i := i+1;

      end;

   end;

   if lbnmesa.Text='0' then begin

      showmessage ('Numero mesa no es valido');
      Exit;

   end;

   s := 'select nmesa from detalle_salon where id_salon<>'+idsalon.Text+' and nmesa='+lbnmesa.text;

   ModuloBD.qSS_Q4.SQL.Clear;
   ModuloBD.qSS_Q4.SQL.Add(s);
   ModuloBD.qSS_Q4.open;

   if not ModuloBD.qSS_Q4.Eof then begin

      s := 'select s.nombre from salon s, detalle_salon ds where s.ID_SALON=ds.ID_SALON and ds.NMESA='+lbnmesa.Text;

      ModuloBD.qSS_Q4.SQL.Clear;
      ModuloBD.qSS_Q4.SQL.Add(s);
      ModuloBD.qSS_Q4.Open;

      if ModuloBD.qSS_Q4.FieldByName('nombre').AsString='' then begin

          ShowMessage('Mesa asociada a un salón inexistente'+chr(13)+'Comuniquese con soporte');
          Exit;

      end
      else begin

         ShowMessage('La N° ' + lbnmesa.Text + ' mesa existe' + chr(13) +
                     'en el salón '+ModuloBD.qSS_Q4.FieldByName('nombre').AsString+chr(13)+
                     'Se asiganara un numero provisorio');

         lbnmesa.text:=tmp_num.text;

         Exit;

      end;

   end;

   mesa[strtoint(PArrmesa.Text)].Name  := 'Mesa'+lbnmesa.Text;
   mesa[strtoint(PArrmesa.Text)].NMesa := strtoint(lbnmesa.Text);
   mesa[strtoint(PArrmesa.Text)].Refresh;

   numerom[strtoint(PArrmesa.Text)].Name    := 'lblMesa'+lbnmesa.Text;
   numerom[strtoint(PArrmesa.Text)].Caption := lbnmesa.Text;
   numerom[strtoint(PArrmesa.Text)].Refresh;

   tmp_num.Text:='';

end;

procedure TFrmConfigSalon.Image1Click(Sender: TObject);
begin

   lbnmesa.Text:='';
   lbnmesa.Enabled:=False;
   btncambianum.Enabled:=False;
   cmbtipomesa.Text:='';
   cmbtipomesa.OnChange(seleccion);
   cmbtipomesa.Enabled:=False;
   btnEliminaMesa.Enabled:=False;

end;

procedure TFrmConfigSalon.MesatipoMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin

   if ( Move=true ) then  begin

      if   ( X > MouseDownSpot.X )
      then TMesabmp(sender).Left:=TMesabmp(sender).Left +(X - MouseDownSpot.X);

      if   ( X < MouseDownSpot.X )
      then TMesabmp(sender).Left:=TMesabmp(sender).Left -(MouseDownSpot.X - X);

      if   ( Y > MouseDownSpot.Y )
      then TMesabmp(sender).Top:=TMesabmp(sender).Top +(Y - MouseDownSpot.Y);

      if   ( Y < MouseDownSpot.Y )
      then TMesabmp(sender).Top:=TMesabmp(sender).Top -(MouseDownSpot.Y - Y);

      MueveLabel(TMesabmp(Sender).PArr);

   end;

end;

procedure TFrmConfigSalon.Button1Click(Sender: TObject);
var

   ru_imagen,exten:string;
   ruta_archivo:TOpenDialog;

begin

   OPBMP.Execute;

   ru_imagen := extractfilename(OPBMP.FileName);

   exten := ExtractFileExt(ru_imagen);

   if exten = '.bmp' then begin


      if not FileExists('C:\Program Files (x86)\METHODO S.A\EasyPOS\PDV\'+ ru_imagen) then begin

         CopyFile(Pchar(OPBMP.FileName),Pchar('C:\Program Files (x86)\METHODO S.A\EasyPOS\PDV\'+ru_imagen), false);

      end;

      if not FileExists('C:\Program Files\METHODO S.A\EasyPOS\PDV\'+ ru_imagen) then begin

         CopyFile(Pchar(OPBMP.FileName),Pchar('C:\Program Files\METHODO S.A\EasyPOS\PDV\'+ru_imagen), false);

      end;

      if not FileExists('C:\Archivos de programa\METHODO S.A\EasyPOS\PDV\'+ ru_imagen) then begin

         CopyFile(Pchar(OPBMP.FileName),Pchar('C:\Archivos de programa\METHODO S.A\EasyPOS\PDV\'+ru_imagen), false);

      end;

      ru_imagen := ChangeFileExt(ExtractFileName(ru_imagen), '');

      if OPBMP.FileName <> '' then begin

         Image1.picture.loadfromfile(OPBMP.FileName);

      end;

      nombresalon.Text := ru_imagen;

   end
   else begin

      ShowMessage('Formato imagen no es valido');
      exit;

   end;

end;

procedure TFrmConfigSalon.Button3Click(Sender: TObject);
var
   nmesa,tmesa,vtop,vleft,i,j:integer;
begin

   tmp_num.text:='';
   j:=0;

   if countmesa>0 then begin

      while j<=countmesa-1 do begin

         if mesa[j].Name='Mesa0' then begin

            showmessage('¡Ya Existe una Mesa0! Modifique la existente para crear una nueva');
            j:=countmesa+1;

         end
         else begin

            if j=countmesa-1 then begin

               nmesa:=0;
               tmesa:=1;
               vtop:=200;
               vleft:=10;
               i:=countmesa;
               CreaMesabmp(i,nmesa,tmesa,vtop,vleft);
               j:=countmesa+1;

            end
            else begin

                j:=j+1;

            end;

         end;

      end;

   end
   else begin

      nmesa:=0;
      tmesa:=1;
      vtop:=200;
      vleft:=10;

      i:=countmesa;

      CreaMesabmp(i,nmesa,tmesa,vtop,vleft);

   end;

end;

procedure TFrmConfigSalon.btnEliminaMesaClick(Sender: TObject);
begin

   count_mesaeliminada:=count_mesaeliminada+1;
   mesaeliminada[count_mesaeliminada-1]:= TMesabmp.Create(Application);
   mesaeliminada[count_mesaeliminada-1].Parent:= Panel1;
   mesaeliminada[count_mesaeliminada-1].Name:='MEliminada'+inttostr(mesa[strtoint(PArrmesa.Text)].PArr);
   mesaeliminada[count_mesaeliminada-1].PArr:=mesa[strtoint(PArrmesa.Text)].PArr;
   mesaeliminada[count_mesaeliminada-1].Visible:=False;

   mesa[strtoint(PArrmesa.Text)].Destroy;
   numerom[strtoint(PArrmesa.Text)].Destroy;

   lbnmesa.Text:='';
   lbnmesa.Enabled:=False;
   btncambianum.Enabled:=False;
   cmbtipomesa.Text:='';
   cmbtipomesa.OnChange(seleccion);
   cmbtipomesa.Enabled:=False;
   btnEliminaMesa.Enabled:=False;

end;

procedure TFrmConfigSalon.nombresalonExit(Sender: TObject);
var
   j : integer;

   s : string;

begin

   nombresalon.Text := trim(text2bd(nombresalon.Text));

   if FrmConfigSalon.accion = 'nuevo' then begin

      s := 'select id_salon from salon where upper(nombre) = ''' + nombresalon.Text + '''';

      PQueryADO(ModuloBD.qSS, s, 'o', '');

      if ModuloBD.qSS.RecordCount > 0 then begin

         ShowMessage('ERROR: ya existe un salon con este nombre.');

         graba := False;

         Exit;

      end;

   end;

   if FileExists('PDV\'+nombresalon.Text+'.bmp') then begin

      image1.Picture.LoadFromFile('PDV\'+nombresalon.Text+'.bmp');

      image1.Width    := 680;
      image1.Height   := 600;
      image1.AutoSize := True;
      image1.Visible  := True;

      image1.BringToFront;
      image1.Refresh;

      if countmesa > 0 then begin

         j := 0;

         while j<countmesa do begin

            mesa[j].BringToFront;

            numerom[j].BringToFront;

            j := j+1;

         end;

      end;

      graba := True;

   end
   else begin

      image1.Picture := nil;

      image1.Refresh;

      graba := False;

   end;

end;

procedure TFrmConfigSalon.btnguardarClick(Sender: TObject);
var

   j,k,i,validar:integer;
   id_salon,nombre,numeromesa,id_sector,tipo_mesa,left,top,s:string;
   eliminada:boolean;

begin

   nombresalon.OnExit(Sender);

   if nombresalon.Text = '' then begin

      ShowMessage('Debe agregar imagen al salon');

      exit;

   end;


   if not(graba) then begin

      ShowMessage('Existe un error, por favor verifique el nombre del salon, que este correcto.');

      Exit;

   end;

   j := 0;

   while j <= countmesa-1 do begin

      if mesa[j].Name = 'Mesa0' then begin

         j := countmesa+1;

         validar := 1;

      end
      else j := j+1;

   end;

   if   validar = 1
   then showmessage('¡Existe una Mesa0! No puede crear una mesa "Mesa0"!')
   else begin

      PQueryADO(ModuloBD.qSS,'DELETE FROM salon WHERE id_salon = ' + idsalon.text, 'e', 'salon');

      PQueryADO(ModuloBD.qSS,'DELETE FROM detalle_salon WHERE id_salon = ' + idsalon.Text, 'e', 'detalle salon');

      id_salon := idsalon.text;
      nombre   := nombresalon.text;

      s := 'insert into salon (id_salon,nombre) values (''' +id_salon+''','''+nombre+''')';

      ModuloBD.qSS_Q4.SQL.Clear;
      ModuloBD.qSS_Q4.SQL.Add(s);
      ModuloBD.qSS_Q4.ExecSQL;

      if count_mesaeliminada>0 then begin

         j := 0;

         while j<countmesa do begin

            k := 0;

            while k<count_mesaeliminada do begin

               if j<>mesaeliminada[k].PArr then begin

                  eliminada := False;

                  k := k+1;

               end
               else begin

                  eliminada := True;

                  k := count_mesaeliminada;

               end;

            end;

            if   eliminada
            then j := j+1
            else begin

               numeromesa := inttostr(mesa[j].NMesa);
               id_sector  := '1';
               tipo_mesa  := inttostr(mesa[j].NTMesa);
               left       := inttostr(mesa[j].left);
               top        := inttostr(mesa[j].top);

               s := 'insert into detalle_salon (id_salon, nmesa, id_Sector, tipomesa, vleft, vtop) values ('
                  + id_salon + ','
                  + numeromesa + ','
                  + id_sector + ','
                  + tipo_mesa + ','
                  + left + ','
                  + top + ')';

               ModuloBD.qSS_Q4.SQL.Clear;
               ModuloBD.qSS_Q4.SQL.Add(s);
               ModuloBD.qSS_Q4.ExecSQL;

               j := j+1;

            end;

         end;

      end
      else begin

         j := 0;

         while j<countmesa do begin

            numeromesa := inttostr(mesa[j].NMesa);
            id_sector  := '1';
            tipo_mesa  := inttostr(mesa[j].NTMesa);
            left       := inttostr(mesa[j].left);
            top        := inttostr(mesa[j].top);

            s := 'insert into detalle_salon (id_salon, nmesa, id_Sector, tipomesa, vleft, vtop) values ('
               + id_salon + ','
               + numeromesa + ','
               + id_sector + ','
               + tipo_mesa + ','
               + left + ','
               + top + ')';

            ModuloBD.qSS_Q4.SQL.Clear;
            ModuloBD.qSS_Q4.SQL.Add(s);
            ModuloBD.qSS_Q4.ExecSQL;

            j := j+1;

         end;

      end;

      image1.OnClick(seleccion);

      FrmMConfigSalon.qSS_salon.Active := false;
      FrmMConfigSalon.qSS_Salon.Active := true;

      btnsalir.Click;

   end;

end;



procedure TFrmConfigSalon.MesatipoMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
    //Sergio Vicencio 14-12-12: Nuevo metodo movimiento de mesas
    Move:= True;
    MouseDownSpot.X:= X;
    MouseDownSpot.Y:= Y;
end;

procedure TFrmConfigSalon.MesatipoMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
    //Sergio Vicencio 14-12-12: Nuevo metodo movimiento de mesas
    Move:=False;
end;

end.
