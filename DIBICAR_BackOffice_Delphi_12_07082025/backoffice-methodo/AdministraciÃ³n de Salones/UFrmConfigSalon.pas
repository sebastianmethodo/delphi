unit UFrmConfigSalon;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, ExtDlgs, Mask, DBCtrls, DB, DBTables,shared;

type

  TFrmConfigSalon = class(TForm)
    Panel1: TPanel;
    Image1: TImage;
    Panel2: TPanel;
    btnguardar: TButton;
    btnsalir: TButton;
    lbnmesa: TEdit;
    cmbtipomesa: TComboBox;
    Button3: TButton;
    btnEliminaMesa: TButton;
    idsalon: TDBEdit;
    Q1: TQuery;
    GroupBox1: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    imgtipomesa: TImage;
    PArrmesa: TEdit;
    modo: TEdit;
    Q2: TQuery;
    btncambianum: TButton;
    Salon: TGroupBox;
    Label2: TLabel;
    Label1: TLabel;
    Mesatipo: TImage;
    nombresalon: TDBEdit;
    Q4: TQuery;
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
    procedure MesatipoDragDrop(Sender, Source: TObject; X, Y: Integer);
    procedure MesatipoDragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);
    procedure MesatipoMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure Button3Click(Sender: TObject);
    procedure btnEliminaMesaClick(Sender: TObject);
    function Text2BD(S:String):String;
    procedure nombresalonExit(Sender: TObject);
    procedure btnguardarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  accion:string;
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
         mesa[i].OnDragDrop:=mesatipo.OnDragDrop;
         mesa[i].OnDragOver:=mesatipo.OnDragOver;
         mesa[i].DragMode:=dmAutomatic;
         mesa[i].OnMouseMove:=mesatipo.OnMouseMove;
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
  countmesa:=0;
  count_mesaeliminada:=0;
  lbnmesa.Enabled:=False;
  cmbtipomesa.Enabled:=False;
  btnEliminaMEsa.Enabled:=False;
  
  if accion='cargar' then begin
      image1.Width:=680;
      image1.Height:=600;
      image1.Picture.LoadFromFile('PDV\'+nombresalon.Text+'.bmp');
      image1.AutoSize:=True;
      image1.Visible:=True;
      image1.BringToFront;

      s:='select * from detalle_salon where id_salon="'+idsalon.Text+'"';
      Q1.SQL.Clear;
      Q1.SQL.Add(s);
      Q1.Open;
      i:=0;
      while not Q1.Eof do begin
          nmesa:=Q1.fieldbyname('nmesa').AsInteger;
          tmesa:=Q1.fieldbyname('tipomesa').AsInteger;
          vtop:=Q1.fieldbyname('vtop').AsInteger;
          vleft:=Q1.fieldbyname('vleft').AsInteger;
          CreaMesabmp(i,nmesa,tmesa,vtop,vleft);
          i:=i+1;
          Q1.Next;
      end;
  end; //end if carga

  if accion='nuevo' then begin
      image1.Width:=680;
      image1.Height:=600;
      image1.Picture:=nil;
      image1.AutoSize:=True;
      image1.Visible:=True;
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
    i:=0;

    if countmesa>0 then begin
        if count_mesaeliminada>0 then begin
            while i<countmesa do begin
                j:=0;
                while j<count_mesaeliminada do begin
                    if mesaeliminada[j].PArr=i then begin
                        eliminada:=True;
                        j:=count_mesaeliminada;
                    end
                    else begin
                        eliminada:=False;
                        j:=j+1;
                    end;
                end;

                if eliminada then begin
                    i:=i+1;
                end
                else begin
                    mesa[i].Destroy;
                    numerom[i].Destroy;
                    i:=i+1;
                end;
            end;
        end
        else begin
            while i<countmesa do begin
                mesa[i].Destroy;
                numerom[i].Destroy;
                i:=i+1;
            end;
        end;
    end;

    if count_mesaeliminada>0 then begin
        i:=0;
        while i<count_mesaeliminada do begin
            mesaeliminada[i].Destroy;
            i:=i+1;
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

procedure TFrmConfigSalon.lbnmesaChange(Sender: TObject);
begin
modo.Text:='0';
btncambianum.Enabled:=True;
end;

procedure TFrmConfigSalon.btncambianumClick(Sender: TObject);
var
i,si:integer;
s:string;
begin
    if (lbnmesa.Text<>'') and (cmbtipomesa.Text<>'') and (modo.Text='0') then begin
        s:='select id_salon,nmesa from detalle_salon where nmesa='+lbnmesa.Text;
        Q2.SQL.Clear;
        Q2.SQL.Add(s);
        Q2.Open;

        if (Q2.FieldByName('nmesa').AsString<>'') and (modo.Text='0') then begin
            showmessage('Número de Mesa ingresado ya existe en otro salón');
            modo.Text:='1';
            lbnmesa.Text:=inttostr(mesa[strtoint(PArrmesa.Text)].NMesa);
        end
        else begin
            i:=0;
            while i<countmesa do begin
                if strtoint(PArrmesa.Text)=mesa[i].PArr then begin
                    i:=i+1;
                    si:=0;
                end
                else begin
                    if mesa[i].NMesa=strtoint(lbnmesa.Text) then begin
                        si:=1;
                        i:=countmesa;
                    end
                    else begin
                        i:=i+1;
                        si:=0;
                    end;
                end;
            end;

            if si=1 then begin
                showmessage('Número de Mesa ingresado ya existe en este salón');
            end
            else begin
                mesa[strtoint(PArrmesa.Text)].Name:='Mesa'+lbnmesa.Text;
                mesa[strtoint(PArrmesa.Text)].NMesa:=strtoint(lbnmesa.Text);
                mesa[strtoint(PArrmesa.Text)].Refresh;
                numerom[strtoint(PArrmesa.Text)].Name:='lblMesa'+lbnmesa.Text;
                numerom[strtoint(PArrmesa.Text)].Caption:=lbnmesa.Text;
                numerom[strtoint(PArrmesa.Text)].Refresh;
            end;
        end;
    end;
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

procedure TFrmConfigSalon.MesatipoDragDrop(Sender, Source: TObject; X,
  Y: Integer);
begin

    if Source is TMesabmp then begin
        TMesabmp(Source).Left:=TMesabmp(Source).Left -(MouseDownSpot.X - X);
        TMesabmp(Source).Top:=TMesabmp(Source).Top - (MouseDownSpot.Y - Y);
        MueveLabel(TMesabmp(Source).PArr);
    end;
end;

procedure TFrmConfigSalon.MesatipoDragOver(Sender, Source: TObject; X,
  Y: Integer; State: TDragState; var Accept: Boolean);
begin

    TMesabmp(sender).Click;
    if Parrmesa.Text<>'' then begin
        Accept:= (Source is TMesabmp);
    end;
end;

procedure TFrmConfigSalon.MesatipoMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
MouseDownSpot.X := x;
MouseDownSpot.Y := Y;
end;

procedure TFrmConfigSalon.Button3Click(Sender: TObject);
var
nmesa,tmesa,vtop,vleft,i,j:integer;
begin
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
j:integer;
begin

  nombresalon.Text:=trim(text2bd(nombresalon.Text));

  if FileExists('PDV\'+nombresalon.Text+'.bmp') then begin
        image1.Picture.LoadFromFile('PDV\'+nombresalon.Text+'.bmp');
        image1.Width:=680;
        image1.Height:=600;
        image1.AutoSize:=True;
        image1.Visible:=True;
        image1.BringToFront;
        image1.Refresh;
        if countmesa>0 then begin
            j:=0;
            while j<countmesa do begin
                mesa[j].BringToFront;
                numerom[j].BringToFront;
                j:=j+1;
            end;
        end;
    end
    else begin
        image1.Picture:=nil;
        image1.Refresh;
    end;
    
end;

procedure TFrmConfigSalon.btnguardarClick(Sender: TObject);
var
j,k:integer;
id_salon,nombre,numeromesa,id_sector,tipo_mesa,left,top,s:string;
eliminada:boolean;
begin
    PQuery(ModuloBD.qvacia,'DELETE FROM salon WHERE id_salon="'+idsalon.text+'"','e','salon');
    PQuery(ModuloBD.qvacia,'DELETE FROM detalle_salon WHERE id_salon="'+idsalon.Text+'"','e','detalle salon');

    id_salon:=idsalon.text;
    nombre:=nombresalon.text;

    s:='insert into salon (id_salon,nombre) values ("'
       +id_salon+'","'+nombre+'")';
    Q4.SQL.Clear;
    Q4.SQL.Add(s);
    Q4.ExecSQL;


    if count_mesaeliminada>0 then begin
        j:=0;
        while j<countmesa do begin
            k:=0;
            while k<count_mesaeliminada do begin
                if j<>mesaeliminada[k].PArr then begin
                    eliminada:=False;
                    k:=k+1;
                end
                else begin
                  eliminada:=True;
                  k:=count_mesaeliminada;
                end;
            end;

            if eliminada then begin
                j:=j+1;
            end
            else begin
                numeromesa:=inttostr(mesa[j].NMesa);
                id_sector:='1';
                tipo_mesa:=inttostr(mesa[j].NTMesa);
                left:=inttostr(mesa[j].left);
                top:=inttostr(mesa[j].top);
                s:='insert into detalle_salon (id_salon,nmesa,id_Sector,tipomesa,'
                  +'vleft,vtop) values ("'
                  +id_salon+'","'
                  +numeromesa+'","'
                  +id_sector+'","'
                  +tipo_mesa+'","'
                  +left+'","'
                  +top+'"'
                  +')';
                Q4.SQL.Clear;
                Q4.SQL.Add(s);
                Q4.ExecSQL;
                j:=j+1;
            end;
        end;
    end
    else begin
        j:=0;
        while j<countmesa do begin
            numeromesa:=inttostr(mesa[j].NMesa);
            id_sector:='1';
            tipo_mesa:=inttostr(mesa[j].NTMesa);
            left:=inttostr(mesa[j].left);
            top:=inttostr(mesa[j].top);
            s:='insert into detalle_salon (id_salon,nmesa,id_Sector,tipomesa,'
              +'vleft,vtop) values ("'
              +id_salon+'","'
              +numeromesa+'","'
              +id_sector+'","'
              +tipo_mesa+'","'
              +left+'","'
              +top+'"'
              +')';
            Q4.SQL.Clear;
            Q4.SQL.Add(s);
            Q4.ExecSQL;
            j:=j+1;
        end;
    end;

    image1.OnClick(seleccion);
    FrmMConfigSalon.salon.Active:=false;
    FrmMConfigSalon.Salon.Active:=true;
    btnsalir.Click
end;

end.
