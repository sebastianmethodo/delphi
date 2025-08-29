{Leonardo Méndez Conejeros
Programa para subir los archivos necesarios para
el sistema de facturacion electronica.
23-octubre-2014}

unit Frm_Principal;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, StdCtrls, Buttons, IdBaseComponent, IdComponent,
  IdTCPConnection, IdTCPClient, IdFTP, IdFTPCommon, ExtCtrls, DB, DBTables,
  AppEvnts, TaskIcon, jpeg;

type
  TFrmPrincipal = class(TForm)
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    barra: TProgressBar;
    IdFTP1: TIdFTP;
    ListBox1: TListBox;
    Timer1: TTimer;
    Timer2: TTimer;
    Database1: TDatabase;
    Q: TQuery;
    Button1: TButton;
    Label1: TLabel;
    Query1: TQuery;
    ApplicationEvents1: TApplicationEvents;
    TaskIcon1: TTaskIcon;
    Q2: TQuery;
    ListBox2: TListBox;
    Label2: TLabel;
    Image1: TImage;
    BitBtn3: TBitBtn;
    SaveDialog1: TSaveDialog;
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure IdFTP1Work(Sender: TObject; AWorkMode: TWorkMode;
      const AWorkCount: Integer);
    procedure Timer1Timer(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ApplicationEvents1Minimize(Sender: TObject);
    procedure TaskIcon1DblClick(Sender: TObject);
    procedure Timer2Timer(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);

  private
    { Private declarations }
  public
  nom_pc:string;
  status:boolean;
    { Public declarations }
  end;

var
  FrmPrincipal: TFrmPrincipal;

implementation
uses Frm_Config;

{$R *.dfm}

function GetPCName: string;
var
  Buffer: array[0..MAX_COMPUTERNAME_LENGTH] of Char;
  Size: Cardinal;
begin
  FillChar(Buffer,Sizeof(Buffer),0);
  Size:= Sizeof(Buffer);
  if GetComputerName(Buffer,Size) then
    Result:= String(PChar(@Buffer))
  else
    Result:= '';
end;

procedure TFrmPrincipal.BitBtn1Click(Sender: TObject);
var
Tam,FHandle,BytesEnviados : integer;
sdirectorio:string;
nombre:string;
 Busqueda: TSearchRec;
  iResultado: Integer;
  F: File of byte;
  ubicacion,destino:pchar;
  s:string;
begin

nom_pc:=getpcname;

nom_pc:=getpcname;
  s:=UPPERCASE('SELECT id_facturacion from facturacion where nombre_caja  = '''+nom_pc+''';');
  Q.Close;
  Q.SQL.Clear;
  Q.SQL.Add(s);
  Q.Open;

  if q.Eof = true then
  begin
  showmessage('ERROR AL SUBIR LOS ARCHIVOS DE FACTURACION AL FTP!');
   exit;
   end;
   //******** Conecto con servidor Ftp
  s:=UPPERCASE('SELECT valor_str from parametro where codigo  = 125');
  Q.Close;
  Q.SQL.Clear;
  Q.SQL.Add(s);
  Q.Open;
      IdFTP1.Username := 'facturacion';
      IdFTP1.Password := 'Pass1010';
      IdFTP1.Host := q.FieldByName('valor_str').AsString;
    //  SE DEJAN COMENTADAS YA QUE SE ASIGNA POR EL COMPONENTE.}
   try
   idFTP1.Connect;
  except
    raise Exception.Create( 'No se ha podido conectar con el servidor ' + idFTP1.Host );
    EXIT;
  end;

nombre:='';
   s:='select CARPETA_DOCTO_ELECTRONICO from conf_sistema';
  Q.Close;
  Q.SQL.Clear;
  Q.SQL.Add(s);
  Q.Open;
  sdirectorio:=q.fieldbyname('CARPETA_DOCTO_ELECTRONICO').AsString;
  sdirectorio:=StringReplace(sdirectorio,'&','\',[rfReplaceAll]);
  // showmessage(''+s);
  //sdirectorio:=IncludeTrailingBackslash('C:\Program Files\METHODO S.A\EasyPOS\pdv\Facturacion');     se comenta POR QUE SE SACA DE LA DATA !
  iResultado :=  FindFirst( sDirectorio + '*.*', faAnyFile, Busqueda );
  while (iResultado = 0)  do
  begin
    // ¿Ha encontrado un archivo y no es un directorio?
    if ( Busqueda.Attr and faArchive = faArchive ) and
       ( Busqueda.Attr and faDirectory <> faDirectory ) then

     ListBox1.Items.Add(Busqueda.Name);
     nombre:=Busqueda.Name;
     //CAlculamos el tamaño del archivo a subir!
     FHandle := FileOpen(sDirectorio+Busqueda.Name, 0);
      Tam := Getfilesize(FHandle,nil);
      FileClose(FHandle);
      barra.Max:=tam div 1024;
     if not ((busqueda.name = '.') or (busqueda.Name = '..'))then
      begin
      //Aqui empieza a subir los diferentes archivos.
           s:='select valor_str from parametro where codigo = 126;';
        Q.Close;
        Q.SQL.Clear;
        Q.SQL.Add(s);
        Q.Open;
        idFTP1.ChangeDir('/'+q.fieldbyname('valor_str').AsString+'/');
        //idFTP1.ChangeDir('/'+nom_pc+'/'); se comenta ya que queda en ruta sacada por la data!
        idFTP1.Put( sDirectorio+Busqueda.Name, ExtractFileName( sDirectorio+Busqueda.Name ), true );
        {renombra archivos !}
        idFTP1.ChangeDir('/'+q.fieldbyname('valor_str').AsString+'/');
        idFTP1.Rename( ExtractFileName( sDirectorio+Busqueda.Name ), ExtractFileName( sDirectorio+Busqueda.Name+'_OK' ));
        //Aqui Muevo los archivos para ser respaldados y no se vuelvan a subir!
         MoveFile(PChar(sDirectorio+Busqueda.Name), PChar('C:\Respaldo\Facturacion\'+busqueda.Name));
        If BytesEnviados < Tam then
       // ShowMessage('El Archivo'+Busqueda.Name+' no pudo ser Enviado')
        Else

         end;
    iResultado := FindNext( Busqueda );
  end;
  FindClose( Busqueda );
   IdFTP1.Disconnect;
end;


procedure TFrmPrincipal.BitBtn2Click(Sender: TObject);
 var
 nombre:string;
 fecha:string;
 sdirectorio:string;
 lista : TStringlist;
 r:integer;
 s:string;
  begin
  fecha:=datetostr(now);
  nom_pc:=getpcname;

  s:=UPPERCASE('select nombre_caja, pide_asi from facturacion where nombre_caja = "'+nom_pc+'" and pide_asi > 0');
  Q.Close;
  Q.SQL.Clear;
  Q.SQL.Add(s);
  Q.Open;

  if q.Eof = true then
  begin
  showmessage('No se encuentrar archivos que descargar!');
  exit;
  end;
 s:=UPPERCASE('SELECT id_facturacion from facturacion where nombre_caja  = '''+nom_pc+''';');
  Q.Close;
  Q.SQL.Clear;
  Q.SQL.Add(s);
  Q.Open;

  if q.Eof = true then
  begin showmessage('ERROR AL BAJAR LOS ARCHIVOS DE FACTURACION DEL FTP!');
   exit;
   end;
    try
   s:=UPPERCASE('SELECT valor_str from parametro where codigo  = 125');
  Q.Close;
  Q.SQL.Clear;
  Q.SQL.Add(s);
  Q.Open;
      IdFTP1.Username := 'facturacion';
      IdFTP1.Password := 'Pass1010';
      IdFTP1.Host := q.FieldByName('valor_str').AsString;
    idFTP1.Connect;
  except
    raise Exception.Create( 'No se ha podido conectar con el servidor ' + idFTP1.Host );
  end;

  idFTP1.ChangeDir('/'+nom_pc+'/');
  Lista := TStringList.Create;
        IdFTP1.List(lista, '*.asi', false);
        //aqui descargo el .asi !!
      for r := 0 to lista.count-1 Do
         begin
          nombre:=lista[r];
          IdFTP1.Get(ExtractFileName( '/'+nom_pc+'/'+nombre ),'C:\suite\config\caf\'+nombre,false, false);
         end;
         //aqui descargo los xml que suban al ftp !! siempre debe haber uno !
      IdFTP1.List(lista, '*.xml', false);
      for r := 0 to lista.count-1 Do
         begin
          nombre:=lista[r];
          IdFTP1.Get(ExtractFileName( '/'+nom_pc+'/'+nombre ),'C:\suite\config\caf\'+nombre,false, false);
         end;

  idFTP1.Disconnect;
  Showmessage('EL archivo fue enviado correctamente !');

end;


procedure TFrmPrincipal.IdFTP1Work(Sender: TObject; AWorkMode: TWorkMode;
  const AWorkCount: Integer);
begin
Barra.Position := AWorkCount div 1024;
end;

procedure TFrmPrincipal.Timer1Timer(Sender: TObject);
var
Tam,FHandle,BytesEnviados : integer;
sdirectorio:string;
nombre:string;
 Busqueda: TSearchRec;
  iResultado: Integer;
  F: File of byte;
  ubicacion,destino:pchar;
  s:string;
begin
if(status = false)then
begin
status:=true;
nom_pc:=getpcname;
s:='select hora, carpeta from hora_envio where  carpeta = "'+nom_pc+'";';
  Q.Close;
  Q.SQL.Clear;
  Q.SQL.Add(s);
  Q.Open;
  while (q.Eof = false) do
  begin
  if(q.FieldByName('hora').AsString = timetostr(time)) then
  begin
 // Aquí va el codigo que Sube desde el ftp !!!!
 nom_pc:=getpcname;
  s:=UPPERCASE('SELECT id_facturacion from facturacion where nombre_caja  = '''+nom_pc+''';');
  Q.Close;
  Q.SQL.Clear;
  Q.SQL.Add(s);
  Q.Open;

  if q.Eof = true then
  begin
 // showmessage('ERROR AL SUBIR LOS ARCHIVOS DE FACTURACION AL FTP!');
   exit;
   end;
   //******** Conecto con servidor Ftp
  s:=UPPERCASE('SELECT valor_str from parametro where codigo  = 125');
  Q.Close;
  Q.SQL.Clear;
  Q.SQL.Add(s);
  Q.Open;
      IdFTP1.Username := 'facturacion';
      IdFTP1.Password := 'Pass1010';
      IdFTP1.Host := q.FieldByName('valor_str').AsString;
         try
   idFTP1.Connect;
  except
    raise Exception.Create( 'No se ha podido conectar con el servidor ' + idFTP1.Host );
    status:=false;
    EXIT;
  end;

nombre:='';
   s:='select CARPETA_DOCTO_ELECTRONICO from conf_sistema';
  Q.Close;
  Q.SQL.Clear;
  Q.SQL.Add(s);
  Q.Open;
  sdirectorio:=q.fieldbyname('CARPETA_DOCTO_ELECTRONICO').AsString;
  sdirectorio:=StringReplace(sdirectorio,'&','\',[rfReplaceAll]);
//sdirectorio:=IncludeTrailingBackslash( 'C:\Program Files\METHODO S.A\EasyPOS\pdv\Facturacion' );
iResultado :=  FindFirst( sDirectorio + '*.*', faAnyFile, Busqueda );
 while (iResultado = 0)  do
  begin
    // ¿Ha encontrado un archivo y no es un directorio?
    if ( Busqueda.Attr and faArchive = faArchive ) and
       ( Busqueda.Attr and faDirectory <> faDirectory ) then

     ListBox1.Items.Add(Busqueda.Name);
     nombre:=Busqueda.Name;
     //CAlculamos el tamaño del archivo a subir!
     FHandle := FileOpen(sDirectorio+Busqueda.Name, 0);
      Tam := Getfilesize(FHandle,nil);
      FileClose(FHandle);
      barra.Max:=tam div 1024;
     if not ((busqueda.name = '.') or (busqueda.Name = '..'))then
      begin
      //Aqui empieza a subir los diferentes archivos.
     s:='select valor_str from parametro where codigo = 126;';
        Q.Close;
        Q.SQL.Clear;
        Q.SQL.Add(s);
        Q.Open;
        idFTP1.ChangeDir('/'+q.fieldbyname('valor_str').AsString+'/');
        //idFTP1.ChangeDir('/'+nom_pc+'/'); se comenta ya que queda en ruta sacada por la data!
        idFTP1.Put( sDirectorio+Busqueda.Name, ExtractFileName( sDirectorio+Busqueda.Name ), true );
        {renombra archivos !}
        idFTP1.ChangeDir('/'+q.fieldbyname('valor_str').AsString+'/');
        idFTP1.Rename( ExtractFileName( sDirectorio+Busqueda.Name ), ExtractFileName( sDirectorio+Busqueda.Name+'_OK' ));
        MoveFile(PChar(sDirectorio+Busqueda.Name), PChar('C:\Respaldo\Facturacion\'+busqueda.Name));
        If BytesEnviados < Tam then
       // ShowMessage('El Archivo'+Busqueda.Name+' no pudo ser Enviado')
        Else
        //Aqui Muevo los archivos para ser respaldados y no se vuelvan a subir!
       //  MoveFile(PChar(sDirectorio+Busqueda.Name), PChar('C:\Respaldo\Facturacion\'+busqueda.Name));
         end;
    iResultado := FindNext( Busqueda );
  end;
  FindClose( Busqueda );
   IdFTP1.Disconnect;
   end;
   q.Next;
   end;
 status:=false;
 end;
  end;

procedure TFrmPrincipal.Button1Click(Sender: TObject);
begin
Frm_Config.FRMconfiguracion.Show;
end;

procedure TFrmPrincipal.FormActivate(Sender: TObject);
var s:string;
begin
taskicon1.Active:=true;
s:='select valor_str from parametro where codigo = 125';
q.Close;
q.SQL.Clear;
q.SQL.Add(s);
q.Open;

idftp1.Host:= q.FieldByName('valor_str').AsString;

end;

procedure TFrmPrincipal.FormCreate(Sender: TObject);
begin
status:=false;
end;

procedure TFrmPrincipal.ApplicationEvents1Minimize(Sender: TObject);
begin
FrmPrincipal.Hide;
end;

procedure TFrmPrincipal.TaskIcon1DblClick(Sender: TObject);
begin
  show;
  Application.Restore;
  Application.BringToFront;
end;

procedure TFrmPrincipal.Timer2Timer(Sender: TObject);

var
 nombre:string;
 fecha:string;
 sdirectorio:string;
 lista : TStringlist;
 r:integer;
 s:string;
  begin
  fecha:=datetostr(now);
  nom_pc:=getpcname;

  s:=UPPERCASE('select nombre_caja, pide_asi from facturacion where nombre_caja = "'+nom_pc+'" and pide_asi > 0');
  Q2.Close;
  Q2.SQL.Clear;
  Q2.SQL.Add(s);
  Q2.Open;

  if q2.Eof = true then
  begin
  //showmessage('No se encuentrar archivos que descargar!');
  exit;
  end;

 s:=UPPERCASE('SELECT id_facturacion from facturacion where nombre_caja  = '''+nom_pc+''';');
  Q.Close;
  Q.SQL.Clear;
  Q.SQL.Add(s);
  Q.Open;

  if q.Eof = true then
  begin showmessage('ERROR AL BAJAR LOS ARCHIVOS DE FACTURACION DEL FTP!');
   exit;
   end;
    try
    s:=UPPERCASE('SELECT valor_str from parametro where codigo  = 125');
  Q.Close;
  Q.SQL.Clear;
  Q.SQL.Add(s);
  Q.Open;
      IdFTP1.Username := 'facturacion';
      IdFTP1.Password := 'Pass1010';
      IdFTP1.Host := q.FieldByName('valor_str').AsString;
    idFTP1.Connect;
  except
    raise Exception.Create( 'No se ha podido conectar con el servidor ' + idFTP1.Host );
  end;

  idFTP1.ChangeDir('/'+nom_pc+'/');
 Lista := TStringList.Create;
        IdFTP1.List(lista, '*.asi', false);
        //aqui descargo el .asi !
      for r := 0 to lista.count-1 Do
         begin
         try
          nombre:=lista[r];
          IdFTP1.Get(ExtractFileName( '/'+nom_pc+'/'+nombre ),'C:\suite\config\caf\'+nombre,false, false);
          ListBox2.Items.Add(Lista[r]);
          except
          status:=true;
          raise Exception.Create ( 'Ocurrio un problema con la descarga del archivo ASI Comuniquese con Soporte!' );
          end;
         end;
         //aqui descargo los xml que suban al ftp !! siempre debe haber uno !
      IdFTP1.List(lista, '*.xml', false);
      for r := 0 to lista.count-1 Do
         begin
         try
          nombre:=lista[r];
          IdFTP1.Get(ExtractFileName( '/'+nom_pc+'/'+nombre ),'C:\suite\config\caf\'+nombre,false, false);
          ListBox2.Items.Add(Lista[r]);
          except
          raise Exception.Create ( 'Ocurrio un problema con la descarga del archivo ASI Comuniquese con Soporte!' );
         end;
         end;
  s:='update facturacion set pide_asi = 0 where nombre_caja = "'+nom_pc+'"';
  Q.Close;
  Q.SQL.Clear;
  Q.SQL.Add(s);
  Q.ExecSQL;
  idFTP1.Disconnect;
//  Showmessage('Los archivos se descargaron de forma satisfactoria! !');

end;

procedure TFrmPrincipal.BitBtn3Click(Sender: TObject);
var r,a,b:integer;

arch:textfile;
Linea,NombreExportacion:string;
begin

  SaveDialog1.Filter:='txt';
         SaveDialog1.FileName:='Archivo Log '+DateToStr(now)+'.txt';
         if SaveDialog1.Execute then
         NombreExportacion:=SaveDialog1.FileName;

         AssignFile(arch,NombreExportacion);
            {$i-}
        append(arch);
            {$i+}

        if IOResult<>0 then
             Rewrite(arch);

          linea:='ARCHIVOS SUBIDOS AL FTP';
          Writeln(arch,Linea);
          linea:='________________________';
          Writeln(arch,Linea);
          linea:='';
          Writeln(arch,Linea);
         for r:=0 to listbox1.Items.Count -1 do
         begin
         linea:=listbox1.Items[r];
         Writeln(arch,Linea);
         end;
         linea:='';
          Writeln(arch,Linea);
          linea:='';
          Writeln(arch,Linea);
         linea:='ARCHIVOS BAJADOS DESDE EL FTP';
          Writeln(arch,Linea);
         linea:='______________________________';
          Writeln(arch,Linea);
          linea:='';
          Writeln(arch,Linea);
         for r:=0 to listbox2.Items.Count -1 do
         begin
         linea:=listbox2.Items[r];
         Writeln(arch,Linea);
         end;
         linea:='';
          Writeln(arch,Linea);
          linea:='###################################################';
          Writeln(arch,Linea);
          linea:='##########           F   I   N           ##########';
          Writeln(arch,Linea);
          linea:='###################################################';
          Writeln(arch,Linea);
          CloseFile(arch);


end;

end.



