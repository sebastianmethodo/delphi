unit UFrmEPerfil;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, Db, DBTables, checklst, Grids, DBGrids,
  ComCtrls, Tabnotbk, ExtCtrls, Menus, Spin;

type
  TFrmEPerfil = class(TForm)
    priv: TTable;
    Query2: TQuery;
    Panel1: TPanel;
    Label1: TLabel;
    Label3: TLabel;
    DBEdit1: TDBEdit;
    DBEdit5: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label5: TLabel;
    Grabar: TButton;
    Salir: TButton;
    Label4: TLabel;
    Priv1: TQuery;
    PopupMenu1: TPopupMenu;
    Modulos1: TMenuItem;
    PDV1: TMenuItem;
    Administradores1: TMenuItem;
    PuntodeVenta1: TMenuItem;
    Datod1: TMenuItem;
    Reportes1: TMenuItem;
    N1: TMenuItem;
    Grabar1: TMenuItem;
    Salir1: TMenuItem;
    Hola: TButton;
    Label6: TLabel;
    DBLookupComboBox1: TDBLookupComboBox;
    pantalla: TTable;
    DataSource1: TDataSource;
    Modulo: TStringGrid;
    CH: TCheckListBox;
    BSel: TButton;
    DBImage1: TDBImage;
    Label7: TLabel;
    Nivel: TDBEdit;
    SpinButton1: TSpinButton;
    privID_PRIVILEGIO: TIntegerField;
    privDESCRIPCION: TStringField;
    privMENU: TIntegerField;
    privCAPTION: TStringField;
    Priv1ID_PRIVILEGIO: TIntegerField;
    Priv1DESCRIPCION: TStringField;
    Priv1CAPTION: TStringField;
    Priv1MENU: TIntegerField;
    pantallaID_PANTALLA: TIntegerField;
    pantallaNOMBRE: TStringField;
    pantallaDESCRIPCION: TStringField;
    procedure SalirClick(Sender: TObject);
    procedure GrabarClick(Sender: TObject);
    procedure DataSource3DataChange(Sender: TObject; Field: TField);
    procedure FormActivate(Sender: TObject);
    procedure HolaClick(Sender: TObject);
    procedure ModuloKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ModuloClick(Sender: TObject);
    procedure MostrarDatos;
    procedure BuscayPega(Nombre:String;Menus:Integer;Sw:Boolean);
    function Cuenta(Dato:Integer):Integer;
    function CuentaCuantos(Dato:Integer):Integer;
    procedure ActualizaDatos(Sw:Boolean);
    procedure CHDblClick(Sender: TObject);
    procedure CHClickCheck(Sender: TObject);
    procedure SpinButton1UpClick(Sender: TObject);
    procedure SpinButton1DownClick(Sender: TObject);
  private
    { Private declarations }
  public
    Con,Con1:Integer;
    { Public declarations }
  end;

type
   Privilegios=record
      Cod:Integer;
      Nombre:string;
      Menu:Integer;
      Click:Boolean;
   end;
   Arreglo=Array[1..150] of Privilegios; //90 por la cantidad de registros de la tabla privilegios

var
  FrmEPerfil: TFrmEPerfil;
  Mpdv,Madministradores,MDatos,Mreportes,MPuntosdeVenta,MBackOffice:integer;
  PDeV:Integer;
  BackOffic:Array[1..3] of Integer;
  BackClientes:Array[1..3] of Integer;
  BackReporte:Array[1..5] of Integer;
  P:Arreglo;
  Indice:Integer;

implementation

uses UFrmMperfil, Main, UFrmSelecPrivilegio, UFrmEspera;

{$R *.DFM}

procedure TFrmEPerfil.ActualizaDatos(Sw:Boolean);
var
 Menus,i:Integer;
begin
    if Modulo.Rows[Modulo.Row].Strings[0]='PDV' then
      Menus:=0;
    if Modulo.Rows[Modulo.Row].Strings[0]='BackOffice' then
      begin
        if CH.Items.Strings[CH.ItemIndex]='Administradores' then
          Menus:=1;
        if CH.Items.Strings[CH.ItemIndex]='Punto de Venta' then
          Menus:=2;
        if CH.Items.Strings[CH.ItemIndex]='Datos' then
          Menus:=3;
      end;
    if Modulo.Rows[Modulo.Row].Strings[0]='BackClientes' then
      begin
        if CH.Items.Strings[CH.ItemIndex]='Administradores' then
          Menus:=5;
        if CH.Items.Strings[CH.ItemIndex]='Facturación' then
          Menus:=6;
        if CH.Items.Strings[CH.ItemIndex]='Reportes' then
          Menus:=7;
      end;
    if Modulo.Rows[Modulo.Row].Strings[0]='BackReportes' then
      begin
        if CH.Items.Strings[CH.ItemIndex]='Cierres' then
          Menus:=8;
        if CH.Items.Strings[CH.ItemIndex]='Estadísticos' then
          Menus:=9;
        if CH.Items.Strings[CH.ItemIndex]='Administrativos' then
          Menus:=10;
        if CH.Items.Strings[CH.ItemIndex]='Base de Datos' then
          Menus:=11;
      end;
     for i:=1 to Indice-1 do
       if P[i].Menu=Menus then
         begin
           P[i].Click:=Sw;
         end;
end;

function TFrmEPerfil.CuentaCuantos(Dato:Integer):Integer;
var
  Con,i:Integer;
begin
    Con:=0;
    for i:=1 to Indice-1 do
      if (Dato=P[i].Menu) then
         Con:=Con+1;
    CuentaCuantos:=Con;
end;

function TFrmEPerfil.Cuenta(Dato:Integer):Integer;
var
  Con,i:Integer;
begin
    Con:=0;
    for i:=1 to Indice-1 do
      if (Dato=P[i].Menu) and (P[i].Click) then
         Con:=Con+1;
    Cuenta:=Con;
end;

procedure TFrmEPerfil.BuscayPega(Nombre:String;Menus:Integer;Sw:Boolean);
var
  i:Integer;
begin
   i:=1;
   while (i<=Indice-1) do
     if (P[i].Nombre=Nombre) and (P[i].Menu=Menus) then
      begin
        P[i].Click:=Sw;
        i:=Indice+100;
      end
     else
      Inc(i);
end;

procedure TFrmEPerfil.MostrarDatos;
var
 i:Integer;
begin
    Con:=0;
    i:=1;
    if Modulo.Rows[Modulo.Row].Strings[0]='BackOffice' then
     begin
       CH.Clear;
       CH.Items.Add('Administradores');
       CH.Items.Add('Punto de Venta');
       CH.Items.Add('Datos');
       CH.Checked[0]:=False;
       CH.Checked[1]:=False;
       CH.Checked[2]:=False;
       query2.Close;
       query2.sql.Clear;
       query2.sql.add('Select * From privilegio Where privilegio.Menu="1"');
       query2.Open;
       Con:=query2.RecordCount;
       Con1:=Cuenta(1);
       if (Con1=Con) then
        begin
           BackOffic[1]:=1;
           CH.State[0]:=cbChecked
        end
       else
         if (Con1<Con) and (Con1>0) then
           begin
            BackOffic[1]:=1;
            CH.State[0]:=cbGrayed;
           end;
       query2.Close;
       query2.sql.Clear;
       query2.sql.add('Select * From privilegio p Where p.Menu="2"');
       query2.Open;
       Con:=query2.RecordCount;
       Con1:=Cuenta(2);
       if (Con1=Con) then
        begin
           BackOffic[2]:=1;
           CH.State[1]:=cbChecked
        end
       else
         if (Con1<Con) and (Con1>0) then
           begin
            BackOffic[2]:=1;
            CH.State[1]:=cbGrayed;
           end;
       query2.Close;
       query2.sql.Clear;
       query2.sql.add('Select * From privilegio p Where p.Menu="3"');
       query2.Open;
       Con:=query2.RecordCount;
       Con1:=Cuenta(3);
       if (Con1=Con) then
        begin
           BackOffic[3]:=1;
           CH.State[2]:=cbChecked
        end
       else
         if (Con1<Con) and (Con1>0) then
           begin
            BackOffic[3]:=1;
            CH.State[2]:=cbGrayed;
           end;
     end
    else
      if Modulo.Rows[Modulo.Row].Strings[0]='BackClientes' then
        begin
           CH.Clear;
           CH.Items.Add('Administradores');
           CH.Items.Add('Facturación');
           CH.Items.Add('Reportes');
           CH.Checked[0]:=False;
           CH.Checked[1]:=False;
           CH.Checked[2]:=False;
           query2.Close;
           query2.sql.Clear;
           query2.sql.add('Select * From privilegio p Where p.Menu="5"');
           query2.Open;
           Con:=query2.RecordCount;
           Con1:=Cuenta(5);
           if (Con1=Con) then
            begin
               BackClientes[1]:=1;
               CH.State[0]:=cbChecked
            end
           else
             if (Con1<Con) and (Con1>0) then
               begin
                BackClientes[1]:=1;
                CH.State[0]:=cbGrayed;
               end;
           query2.Close;
           query2.sql.Clear;
           query2.sql.add('Select * From privilegio p Where p.Menu="6"');
           query2.Open;
           Con:=query2.RecordCount;
           Con1:=Cuenta(6);
           if (Con1=Con) then
            begin
               BackClientes[2]:=1;
               CH.State[1]:=cbChecked
            end
           else
             if (Con1<Con) and (Con1>0) then
               begin
                BackClientes[2]:=1;
                CH.State[1]:=cbGrayed;
               end;
           query2.Close;
           query2.sql.Clear;
           query2.sql.add('Select * From privilegio p Where p.Menu="7"');
           query2.Open;
           Con:=query2.RecordCount;
           Con1:=Cuenta(7);
           if (Con1=Con) then
            begin
               BackClientes[3]:=1;
               CH.State[2]:=cbChecked
            end
           else
             if (Con1<Con) and (Con1>0) then
               begin
                BackClientes[3]:=1;
                CH.State[2]:=cbGrayed;
               end;
        end
      else
        if Modulo.Rows[Modulo.Row].Strings[0]='BackReportes' then
          begin
             CH.Clear;
             CH.Items.Add('Cierres');
             CH.Items.Add('Estadísticos');
             CH.Items.Add('Administrativos');
             CH.Items.Add('Base de Datos');
             CH.Checked[0]:=False;
             CH.Checked[1]:=False;
             CH.Checked[2]:=False;
             query2.Close;
             query2.sql.Clear;
             query2.sql.add('Select * From privilegio p Where p.Menu="8"');
             query2.Open;
             Con:=query2.RecordCount;
             Con1:=Cuenta(8);
             if (Con1=Con) then
              begin
                 BackReporte[1]:=1;
                 CH.State[0]:=cbChecked
              end
             else
               if (Con1<Con) and (Con1>0) then
                 begin
                  BackReporte[1]:=1;
                  CH.State[0]:=cbGrayed;
                 end;
             query2.Close;
             query2.sql.Clear;
             query2.sql.add('Select * From privilegio p Where p.Menu="9"');
             query2.Open;
             Con:=query2.RecordCount;
             Con1:=Cuenta(9);
             if (Con1=Con) then
              begin
                 BackReporte[2]:=1;
                 CH.State[1]:=cbChecked
              end
             else
               if (Con1<Con) and (Con1>0) then
                 begin
                  BackReporte[2]:=1;
                  CH.State[1]:=cbGrayed;
                 end;
             query2.Close;
             query2.sql.Clear;
             query2.sql.add('Select * From privilegio p Where p.Menu="10"');
             query2.Open;
             Con:=query2.RecordCount;
             Con1:=Cuenta(10);
             if (Con1=Con) then
              begin
                 BackReporte[3]:=1;
                 CH.State[2]:=cbChecked
              end
             else
               if (Con1<Con) and (Con1>0) then
                 begin
                  BackReporte[3]:=1;
                  CH.State[2]:=cbGrayed;
                 end;
             query2.Close;
             query2.sql.Clear;
             query2.sql.add('Select * From privilegio p Where p.Menu="11"');
             query2.Open;
             Con:=query2.RecordCount;
             Con1:=Cuenta(11);
             if (Con1=Con) then
              begin
                 BackReporte[4]:=1;
                 CH.State[3]:=cbChecked
              end
             else
               if (Con1<Con) and (Con1>0) then
                 begin
                  BackReporte[4]:=1;
                  CH.State[3]:=cbGrayed;
                 end;
          end
        else
         if Modulo.Rows[Modulo.Row].Strings[0]='PDV' then
          begin
               CH.Clear;
               CH.Items.Add('PDV');
               CH.Checked[0]:=False;
               query2.Close;
               query2.sql.Clear;
               query2.sql.add('Select * From privilegio p Where p.Menu="0"');
               query2.Open;
               Con:=query2.RecordCount;
               Con1:=Cuenta(0);
               if (Con1=Con) then
                begin
                   PDeV:=1;
                   CH.State[0]:=cbChecked
                end
               else
                 if (Con1<Con) and (Con1>0) then
                   begin
                    PDeV:=1;
                    CH.State[0]:=cbGrayed;
                   end;
          end;
end;

procedure TFrmEPerfil.SalirClick(Sender: TObject);
begin
FrmMperfil.perfil.Cancel;
close;
end;

procedure TFrmEPerfil.GrabarClick(Sender: TObject);
var
i:integer;
id_priv:integer;
begin

    If trim(DBEdit5.Text) = '' then
    begin
      showmessage('Debe Ingresar el Nombre del Perfil.');
      DBEdit5.SetFocus;
      exit;
    end;

    If trim(DBLookupComboBox1.Text) = '' then
    begin
      showmessage('Debe Seleccionar un tipo de Pantalla.');
      DBLookupComboBox1.SetFocus;
      exit;
    end;


    UFrmMperfil.FrmMperfil.perfil.edit;
    UFrmMperfil.FrmMperfil.perfil.Post;
    query2.SQL.Clear;
    query2.SQL.add('Delete from perfil_privilegio where id_perfil='+FrmMPerfil.perfilID_Perfil.AsString);
    query2.ExecSQL;
    for i:=1 to Indice-1 do
     if P[i].Click then
       begin
          query2.Close;
          query2.SQL.Clear;
          query2.sql.add('insert into perfil_privilegio (id_privilegio,id_perfil)'+
            'values ('+inttostr(P[i].Cod)+','+FrmMPerfil.perfilID_Perfil.AsString+')');
          query2.ExecSQL;
       end;
    query2.Close;
    Close;
end;

procedure TFrmEPerfil.DataSource3DataChange(Sender: TObject;
  Field: TField);
begin
UFrmMperfil.FrmMperfil.DBGrid1.Refresh;
end;

procedure TFrmEPerfil.FormActivate(Sender: TObject);
var i:integer;
begin
 FrmEspera.Show;
 FrmEspera.Update;
 FrmEspera.Barra.StepIt;
 with Modulo do
  begin
    Rows[0].Strings[0]:='PDV';
    Rows[1].Strings[0]:='BackOffice';
    Rows[2].Strings[0]:='BackClientes';
    Rows[3].Strings[0]:='BackReportes';
  end;
 FrmEspera.Barra.StepIt;
 PDeV:=0;
 for i:=1 to 3 do
  begin
    BackOffic[i]:=0;
    BackClientes[i]:=0;
    BackReporte[i]:=0;
    FrmEspera.Barra.StepIt;
  end;
 BackReporte[4]:=0;
 FrmEspera.Barra.StepIt;
 priv.open;
 priv.First;
 i:=0;
 Indice:=1;
 with CH do
  Items.Add('PDV');
 while not priv.EOF do
 begin
     with P[Indice] do
       if privMenu.AsInteger <> 4 then
          begin
           Cod:=PrivID_privilegio.AsInteger;
           Nombre:=PrivDescripcion.AsString;
           Menu:=PrivMenu.AsInteger;
           Click:=False;
           Inc(Indice);
          end;
     FrmEspera.Barra.StepIt;
     if privMenu.Value = 0 then
      begin
           query2.sql.Clear;
           query2.sql.add('Select * From perfil_privilegio F, Privilegio P '+
           'where F.id_privilegio='+inttostr(privID_privilegio.value) + ' and F.id_perfil ='
           + inttostr(FrmMPerfil.perfilid_perfil.Value)+' and F.Id_privilegio=P.Id_privilegio');
           query2.Open;
           if not query2.EOF then
             BuscayPega(query2.FieldByName('Descripcion').AsString,0,True);
      end;

     if privMenu.Value = 1 then
      begin
          query2.close;
          query2.sql.Clear;
          query2.sql.add('Select * From perfil_privilegio F, Privilegio P '+
           'where F.id_privilegio='+inttostr(privID_privilegio.value) + ' and F.id_perfil ='
           + inttostr(FrmMPerfil.perfilid_perfil.Value)+' and F.Id_privilegio=P.Id_privilegio');
          query2.Open;
          if not query2.EOF then
              BuscayPega(query2.FieldByName('Descripcion').AsString,1,True);
      end;

     if privMenu.Value = 2 then
      begin
          query2.Close;
          query2.sql.Clear;
          query2.sql.add('Select * From perfil_privilegio F, Privilegio P '+
           'where F.id_privilegio='+inttostr(privID_privilegio.value) + ' and F.id_perfil ='
           + inttostr(FrmMPerfil.perfilid_perfil.Value)+' and F.Id_privilegio=P.Id_privilegio');
          query2.Open;
          if not query2.EOF then
            BuscayPega(query2.FieldByName('Descripcion').AsString,2,True);
      end;

     if privMenu.Value = 3 then
      begin
          query2.Close;
          query2.sql.Clear;
          query2.sql.add('Select * From perfil_privilegio F, Privilegio P '+
           'where F.id_privilegio='+inttostr(privID_privilegio.value) + ' and F.id_perfil ='
           + inttostr(FrmMPerfil.perfilid_perfil.Value)+' and F.Id_privilegio=P.Id_privilegio');
          query2.Open;
          if not query2.EOF then
            BuscayPega(query2.FieldByName('Descripcion').AsString,3,True);
      end;

      //AGREGADO
      if privMenu.Value = 4 then
      begin
          query2.Close;
          query2.sql.Clear;
          query2.sql.add('Select * From perfil_privilegio F, Privilegio P '+
           'where F.id_privilegio='+inttostr(privID_privilegio.value) + ' and F.id_perfil ='
           + inttostr(FrmMPerfil.perfilid_perfil.Value)+' and F.Id_privilegio=P.Id_privilegio');
          query2.Open;

          if not query2.EOF then
            BuscayPega(query2.FieldByName('Descripcion').AsString,4,True);
      end;
      //FIN AGREGADO


     if privMenu.Value = 5 then
      begin
          query2.Close;
          query2.sql.Clear;
          query2.sql.add('Select * From perfil_privilegio F, Privilegio P '+
           'where F.id_privilegio='+inttostr(privID_privilegio.value) + ' and F.id_perfil ='
           + inttostr(FrmMPerfil.perfilid_perfil.Value)+' and F.Id_privilegio=P.Id_privilegio');
          query2.Open;
          if not query2.EOF then
             BuscayPega(query2.FieldByName('Descripcion').AsString,5,True);
      end;
     if privMenu.Value = 6 then
      begin
          query2.Close;
          query2.sql.Clear;
          query2.sql.add('Select * From perfil_privilegio F, Privilegio P '+
           'where F.id_privilegio='+inttostr(privID_privilegio.value) + ' and F.id_perfil ='
           + inttostr(FrmMPerfil.perfilid_perfil.Value)+' and F.Id_privilegio=P.Id_privilegio');
          query2.Open;
          if not query2.EOF then
            BuscayPega(query2.FieldByName('Descripcion').AsString,6,True);
      end;
     if privMenu.Value = 7 then
      begin
          query2.Close;
          query2.sql.Clear;
          query2.sql.add('Select * From perfil_privilegio F, Privilegio P '+
           'where F.id_privilegio='+inttostr(privID_privilegio.value) + ' and F.id_perfil ='
           + inttostr(FrmMPerfil.perfilid_perfil.Value)+' and F.Id_privilegio=P.Id_privilegio');
          query2.Open;
          if not query2.EOF then
            BuscayPega(query2.FieldByName('Descripcion').AsString,7,True);
      end;
     if privMenu.Value = 8 then
      begin
          query2.Close;
          query2.sql.Clear;
          query2.sql.add('Select * From perfil_privilegio F, Privilegio P '+
           'where F.id_privilegio='+inttostr(privID_privilegio.value) + ' and F.id_perfil ='
           + inttostr(FrmMPerfil.perfilid_perfil.Value)+' and F.Id_privilegio=P.Id_privilegio');
          query2.Open;
          if not query2.EOF then
            BuscayPega(query2.FieldByName('Descripcion').AsString,8,True);
      end;
     if privMenu.Value = 9 then
      begin
          query2.Close;
          query2.sql.Clear;
          query2.sql.add('Select * From perfil_privilegio F, Privilegio P '+
           'where F.id_privilegio='+inttostr(privID_privilegio.value) + ' and F.id_perfil ='
           + inttostr(FrmMPerfil.perfilid_perfil.Value)+' and F.Id_privilegio=P.Id_privilegio');
          query2.Open;
          if not query2.EOF then
            BuscayPega(query2.FieldByName('Descripcion').AsString,9,True);
      end;
     if privMenu.Value = 10 then
      begin
          query2.Close;
          query2.sql.Clear;
          query2.sql.add('Select * From perfil_privilegio F, Privilegio P '+
           'where F.id_privilegio='+inttostr(privID_privilegio.value) + ' and F.id_perfil ='
           + inttostr(FrmMPerfil.perfilid_perfil.Value)+' and F.Id_privilegio=P.Id_privilegio');
          query2.Open;
          if not query2.EOF then
            BuscayPega(query2.FieldByName('Descripcion').AsString,10,True);
      end;
     if privMenu.Value = 11 then
      begin
          query2.Close;
          query2.sql.Clear;
          query2.sql.add('Select * From perfil_privilegio F, Privilegio P '+
           'where F.id_privilegio='+inttostr(privID_privilegio.value) + ' and F.id_perfil ='
           + inttostr(FrmMPerfil.perfilid_perfil.Value)+' and F.Id_privilegio=P.Id_privilegio');
          query2.Open;
          if not query2.EOF then
            BuscayPega(query2.FieldByName('Descripcion').AsString,11,True);
      end;
    priv.Next;
 end;//while
 Modulo.Rows[0];
 MostrarDatos;
 FrmEspera.close;
 FrmEspera.Free;
end;

procedure TFrmEPerfil.HolaClick(Sender: TObject);
begin
Application.HelpJump('perfiles_de_operadores');
end;

procedure TFrmEPerfil.ModuloKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key in [VK_UP]) or (Key in [VK_DOWN]) then
     MostrarDatos;
end;

procedure TFrmEPerfil.ModuloClick(Sender: TObject);
begin
    MostrarDatos;
end;

procedure TFrmEPerfil.CHDblClick(Sender: TObject);
var
 i,j,Menus:Integer;
 muestra:boolean;
begin
   Application.CreateForm(TFrmSelecPrivilegio, FrmSelecPrivilegio);
   Con1:=0;
   j:=0;
   muestra:=true;
   if Modulo.Rows[Modulo.Row].Strings[0]='PDV' then
    begin
      with FrmSelecPrivilegio do
          for I:=1 to Indice-1 do
            if P[i].Menu=0 then
              begin
                Lista.Items.Add(P[i].Nombre);
                Lista.Checked[j]:=P[i].Click;
                Inc(j);
              end;
      Con:=CuentaCuantos(0);
      Con1:=Cuenta(0);
    end;
   if Modulo.Rows[Modulo.Row].Strings[0]='BackOffice' then
    begin
      if CH.ItemIndex = -1 then begin
          showmessage('Favor seleccione un Item valido, en el recuadro derecho');
          muestra:=false;
      end
      else begin
          if CH.Items.Strings[CH.ItemIndex]='Administradores' then
             Menus:=1;
          if CH.Items.Strings[CH.ItemIndex]='Punto de Venta' then
             Menus:=2;
          if CH.Items.Strings[CH.ItemIndex]='Datos' then
             Menus:=3;
          j:=0;
          with FrmSelecPrivilegio do
            for i:=1 to Indice-1 do
              if P[i].Menu=Menus then
                 begin
                   Lista.Items.Add(P[i].Nombre);
                   Lista.Checked[j]:=P[i].Click;
                   Inc(j);
                 end;
          Con:=CuentaCuantos(Menus);
          Con1:=Cuenta(Menus);
      end;
    end;
   if Modulo.Rows[Modulo.Row].Strings[0]='BackClientes' then
    begin
      if CH.ItemIndex = -1 then begin
          showmessage('Favor seleccione un Item valido, en el recuadro derecho');
          muestra:=false;
      end
      else begin
          if CH.Items.Strings[CH.ItemIndex]='Administradores' then
             Menus:=5;
          if CH.Items.Strings[CH.ItemIndex]='Facturación' then
             Menus:=6;
          if CH.Items.Strings[CH.ItemIndex]='Reportes' then
             Menus:=7;
          j:=0;
          with FrmSelecPrivilegio do
            for i:=1 to Indice-1 do
               if P[i].Menu=Menus then
                 begin
                   Lista.Items.Add(P[i].Nombre);
                   Lista.Checked[j]:=P[i].Click;
                   Inc(j);
                 end;
          Con:=CuentaCuantos(Menus);
          Con1:=Cuenta(Menus);
      end;
    end;
   if Modulo.Rows[Modulo.Row].Strings[0]='BackReportes' then
    begin
      if CH.ItemIndex = -1 then begin
          showmessage('Favor seleccione un Item valido, en el recuadro derecho');
          muestra:=false;
      end
      else begin
          if CH.Items.Strings[CH.ItemIndex]='Cierres' then
              Menus:=8;
          if CH.Items.Strings[CH.ItemIndex]='Estadísticos' then
              Menus:=9;
          if CH.Items.Strings[CH.ItemIndex]='Administrativos' then
              Menus:=10;
          if CH.Items.Strings[CH.ItemIndex]='Base de Datos' then
              Menus:=11;
          j:=0;
          with FrmSelecPrivilegio do
             for i:=1 to Indice-1 do
                if P[i].Menu=Menus then
                  begin
                    Lista.Items.Add(P[i].Nombre);
                    Lista.Checked[j]:=P[i].Click;
                    Inc(j);
                  end;
          Con:=CuentaCuantos(Menus);
          Con1:=Cuenta(Menus);
      end;
    end;
   if muestra then begin
      FrmSelecPrivilegio.Dato.Caption:=IntToStr(Con1)+' de '+ IntToStr(Con);
      FrmSelecPrivilegio.ShowModal;
      for i:=0 to FrmSelecPrivilegio.Lista.Items.Count-1 do
         BuscayPega(FrmSelecPrivilegio.Lista.Items.Strings[i],Menus,FrmSelecPrivilegio.Lista.Checked[i]);
      FrmSelecPrivilegio.Destroy;
   end;
   //Application.CreateForm(TFrmSelecPrivilegio, FrmSelecPrivilegio);
end;

procedure TFrmEPerfil.CHClickCheck(Sender: TObject);
var
  Menus:Integer;
begin
  if (CH.State[CH.ItemIndex]=cbUnChecked) or (CH.State[CH.ItemIndex]=cbGrayed) then
     ActualizaDatos(False)
  else
    if (CH.State[CH.ItemIndex]=cbChecked)then
      ActualizaDatos(True);
end;

procedure TFrmEPerfil.SpinButton1UpClick(Sender: TObject);
begin
  UFrmMperfil.FrmMperfil.perfil.edit;
  Nivel.Text := IntToStr(StrToInt(Nivel.text) + 1);
end;

procedure TFrmEPerfil.SpinButton1DownClick(Sender: TObject);
begin
  If Nivel.text <> '0' then
  Begin
    UFrmMperfil.FrmMperfil.perfil.edit;
    Nivel.Text := IntToStr(StrToInt(Nivel.text) - 1);
  end;

end;

end.
