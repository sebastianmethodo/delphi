unit UFrmIngresarConvenio;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Db, DBTables, Mask, ComCtrls, Grids,shared;

type
  TFrmIngresarConvenio = class(TForm)
    Convenio: TTable;
    Graba: TButton;
    Cancela: TButton;
    GroupBox2: TGroupBox;
    Label8: TLabel;
    Label2: TLabel;
    CodTip: TEdit;
    NomTip: TEdit;
    GroupBox3: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    Fecha1: TDateTimePicker;
    Fecha2: TDateTimePicker;
    Label5: TLabel;
    NomC: TEdit;
    Label6: TLabel;
    DesC: TEdit;
    TClientes: TTable;
    TTipo: TTable;
    GroupBox4: TGroupBox;
    SgProd: TStringGrid;
    Label11: TLabel;
    FPago: TEdit;
    GroupBox5: TGroupBox;
    Label9: TLabel;
    Label10: TLabel;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    InicBloqueo: TDateTimePicker;
    TermBloqueo: TDateTimePicker;
    Razon: TEdit;
    Label12: TLabel;
    BContinua: TButton;
    CodConvenio: TEdit;
    NoBloqueo: TCheckBox;
    Label1: TLabel;
    CodClie: TEdit;
    Label7: TLabel;
    NomClie: TEdit;
    Label13: TLabel;
    Total: TEdit;
    LTotal: TLabel;
    QTipo: TQuery;
    Libre: TCheckBox;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    QProd: TQuery;
    TTipoID_TIPO_CONVENIO: TIntegerField;
    TTipoNOMBRE: TStringField;
    TTipoDESCRIPCION: TStringField;
    TClientesid_cliente: TIntegerField;
    TClientesRUT: TStringField;
    TClientesNOMBRE: TStringField;
    TClientesAPELLIDOS: TStringField;
    TClientesACTIVIDAD: TStringField;
    TClientesDIRECCION: TStringField;
    TClientesCOMUNA: TStringField;
    TClientesCIUDAD: TStringField;
    TClientesTELEFONO_CASA: TStringField;
    TClientesTELEFONO_OF: TStringField;
    TClientesOBSERVACIONES: TStringField;
    TClientesFECHA_INGRESO: TDateField;
    TClientesFECHA_MODIFICACION: TDateField;
    TClientesTOPE_CREDITO: TFloatField;
    TClientesID_CONVENIO: TIntegerField;
    TClientesID_PADRE: TIntegerField;
    TClientesTIPO: TStringField;
    TClientesID_CENTROCOSTO: TIntegerField;
    TClientesNROTARJETA: TStringField;
    TClientesINIBLOQ: TDateField;
    TClientesFINBLOQ: TDateField;
    TClientesBLOQUEADO: TFloatField;
    TClientesCDIARIO: TIntegerField;
    TClientesRAZONBLOQ: TStringField;
    TClientesDV: TStringField;
    TClientesTOPE_CONSUMO: TFloatField;
    TClientesACTIVO: TIntegerField;
    TClientesUSA_DELIVERY: TIntegerField;
    TClientessobregiro: TIntegerField;
    TClientesCUMPLE: TDateField;
    TClientesTIPO_PUNTAJE: TIntegerField;
    TClientesPUNTAJE: TIntegerField;
    TClientesEMAIL: TStringField;
    TClientesCREDITO_RESTRINGIDO: TIntegerField;
    TClientesCREDITO_LIBRE: TIntegerField;
    TClientessocio: TIntegerField;
    TClientesid_operador: TIntegerField;
    TClientesH_INI_BLOQUEO: TTimeField;
    TClientesH_FIN_BLOQUEO: TTimeField;
    GroupBox1: TGroupBox;
    procedure CancelaClick(Sender: TObject);
    procedure CodClieExit(Sender: TObject);
    procedure NomCExit(Sender: TObject);
    procedure DesCExit(Sender: TObject);
    procedure GrabaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    function Text2BD(S,Dato:String):String;
    function Existen(Cod1,Cod2:String):Boolean;
    procedure NomClieExit(Sender: TObject);
    procedure NomTipExit(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure CheckBox2Click(Sender: TObject);
    procedure FPagoExit(Sender: TObject);
    procedure RazonExit(Sender: TObject);
    procedure BContinuaClick(Sender: TObject);
    procedure NoBloqueoClick(Sender: TObject);
    procedure CheckBox1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox2MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure NoBloqueoMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure PrecioProductos;
    procedure Limpiar(sender: tobject);
    procedure CodTipExit(Sender: TObject);
    procedure Fecha2Exit(Sender: TObject);
    procedure Fecha1Exit(Sender: TObject);
    procedure TermBloqueoExit(Sender: TObject);
    procedure InicBloqueoExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Sw1,Sw2,Sw3,Sw4,Sw5:Boolean;
    ResCli,ResTip:String; //Almacena Información original de Código de Cliente y Código de Tipo Convenio
    Fila:TStringList;
    D,TotalP:Integer;
  end;

Const
  EditaPersonas='Edición de Convenios de Personas';
  EditaEmpresas='Edición de Convenios de Empresas';
  IngresaPersonas='Ingreso de Convenios de Personas';
  IngresaEmpresas='Ingreso de Convenios de Empresas';

var
  FrmIngresarConvenio: TFrmIngresarConvenio;
  SwG:Boolean;

implementation

uses UFrmMConvenio, UFrmAdmin, UFrmIngConvenioEmpresa, DmBD;

//procedure Limpiar(Sender: TObject);

{$R *.DFM}

procedure TFrmIngresarConvenio.Limpiar(sender: tobject);
begin
  NomC.text:='';
  DesC.text:='';
  CodClie.text:='';
  NomClie.text:='';
  FPago.text:='';
  CodConvenio.text:='';

  D:=0;
  NoBloqueoClick(sender);
  //FrmIngresarConvenio.NoBloqueo.state:=cbChecked;
  //FrmIngresarConvenio.CheckBox1.state:=cbUnChecked;
  //FrmIngresarConvenio.CheckBox2.state:=cbUnChecked;

  Razon.text:='';

  CodTip.Text:='';
  NomTip.text:='';

  Libre.checked:=false;

  Total.text:='';

end;

procedure TFrmIngresarConvenio.PrecioProductos;
var
  I:Integer;
  M:Integer;
  N:Real;
begin
    for i:=1 to SgProd.RowCount-1 do
      SgProd.Rows[i]:=SgProd.Rows[SgProd.RowCount];
    SgProd.RowCount :=2;
    SgProd.Rows[1].Strings[0]:='';
    SgProd.Rows[1].Strings[1]:='';
    QTipo.Close;
    QTipo.Params[0].Text:=CodTip.Text;
    QTipo.Open;
    QTipo.First;
    if QTipo.RecordCount > 0 then
      begin
        i:=1;
        Libre.Checked:=False;
        Libre.State:=cbUnChecked;
        while Not QTipo.Eof do
         begin
           Fila := TStringList.Create;
           with Fila do
            begin
             Add(QTipo.Fieldbyname('Id_Producto').AsString);
             Add(QTipo.Fieldbyname('Descripcion').AsString);
             QProd.Close;
             QProd.Sql.Clear;
             QProd.Sql.Add('Select * From Producto Where Id_Producto='+QTipo.Fieldbyname('Id_Producto').AsString);
             QProd.Open;
             if QTipo.Fieldbyname('PrecioUnit').AsFloat < 0 then
              begin
               N:=(QProd.fieldbyname('Precio1').AsFloat*(-1.0*QTipo.fieldbyname('PrecioUnit').AsFloat));
               M:=Trunc(QProd.fieldbyname('Precio1').AsFloat-N);
               Add(IntToStr(M));
               TotalP:=TotalP+M;
               Add('');
               Add(FloatToStr(QTipo.fieldbyname('PrecioUnit').AsFloat*100*-1));
              end;
             if (QTipo.fieldbyname('PrecioUnit').AsFloat >=0.00001) and (QTipo.fieldbyname('PrecioUnit').AsFloat <=1.0) then
              begin
               Add(IntToStr(Trunc(QProd.fieldbyname('Precio1').AsFloat*(QTipo.fieldbyname('PrecioUnit').AsFloat+1))));
               TotalP:=TotalP+Trunc(QProd.fieldbyname('Precio1').AsFloat*(QTipo.fieldbyname('PrecioUnit').AsFloat+1));
               Add(FloatToStr(QTipo.fieldbyname('PrecioUnit').AsFloat*100));
               Add('');
              end;
             if (QTipo.fieldbyname('PrecioUnit').AsFloat >=1.1) or (QTipo.fieldbyname('PrecioUnit').AsFloat=0)then
              begin
               Add(QTipo.Fieldbyname('PrecioUnit').AsString);
               TotalP:=TotalP+QTipo.fieldbyname('PrecioUnit').AsInteger;
               Add('');
               Add('');
              end;
            end;
           SgProd.Rows[i]:=Fila;
           Fila.Free;
           i:=i+1;
           SgProd.RowCount:=SgProd.RowCount+1;
           QTipo.Next;
         end; //While
      end
    else
      begin
         Libre.Checked:=True;
         Libre.State:=cbChecked;
      end;
    QTipo.Close;
    LTotal.Visible:=True;
    Total.Visible:=True;
    Total.Text:=IntToStr(TotalP);
end;

function TFrmIngresarConvenio.Text2BD(S,Dato:String):String;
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
      if ((((Ord(M)>=33) and (Ord(M)<=45)) or
        ((Ord(M)>=58) and (Ord(M)<=64))) or
        (((Ord(M)>=91) and (Ord(M)<=96)) or
        ((M='¿') or (M='¡'))) or
       (((Ord(M)>=123) and (Ord(M)<=163)) or
       ((Ord(M)>=166) and (Ord(M)<=208)))) or
       ((((Ord(M)>=210) and (Ord(M)<=240)) or
       ((Ord(M)>=242) and (Ord(M)<=254))) or
       (M='/')) then
        begin
           Palabra:=M+Palabra;
           Delete(S,I,1); //Borra del String S, la Posicion I un caracter
           Dec(Largo);  //Disminuye el Tamaño(Cifra) del String S
        end
       else
        Inc(I);
    end;
   if Palabra<>'' then
      ShowMessage('Los Caracteres '+Palabra+' serán borrados de '+Dato);
   Text2BD:=S;
end;

function TFrmIngresarConvenio.Existen(Cod1,Cod2:String):Boolean;
begin
  if ((FrmIngresarConvenio.Caption=EditaPersonas) or
     (FrmIngresarConvenio.Caption=EditaEmpresas))
   and ((ResCli=Cod1) and (ResTip=Cod2)) then
      Existen:=False
   else
    if (FrmIngresarConvenio.Caption=EditaPersonas)
     or (FrmIngresarConvenio.Caption=IngresaPersonas)then
     with FrmMConvenio do
      begin
         QWork.Close;
         QWork.Sql.Clear;
         QWork.Sql.Add('Select * From Convenio Where Id_Cliente ='+Cod1);
         QWork.Open;
         if (QWork.RecordCount <= 0) then
           Existen:=False
         else
           Existen:=True;
      end
    else
      if (FrmIngresarConvenio.Caption=EditaEmpresas)
       or (FrmIngresarConvenio.Caption=IngresaEmpresas) then
       with FrmMConvenio do
        begin
           QWork.Close;
           QWork.Sql.Clear;
           QWork.Sql.Add('Select * From Convenio Where Id_Cliente ='+Cod1
                          +' And Id_Tipo_Convenio='+Cod2);
           QWork.Open;
           if (QWork.RecordCount <= 0) then
             Existen:=False
           else
             Existen:=True;
        end;
end;

procedure TFrmIngresarConvenio.CancelaClick(Sender: TObject);
begin
   Close;
end;

procedure TFrmIngresarConvenio.CodClieExit(Sender: TObject);
var
  I,Code:Integer;
begin
   Sw1:=False;
   if CodClie.Text <>'' then
    begin
        Val(CodClie.Text,I,Code);
        if (Code=0) and (I>0) then
           With FrmMConvenio do
             begin
               QWork.Close;
               QWork.Sql.Clear;
               QWork.Sql.Add('Select * From Clientes Where Id_Cliente ='+ CodClie.Text);
               QWork.Open;
               if (QWork.RecordCount <=0) then
                 begin
                   with FrmAdmin do
                    begin
                      Sw1:=False;
                      if (FrmIngresarConvenio.Caption=IngresaEmpresas)
                        or (FrmIngresarConvenio.Caption=EditaEmpresas) then
                       begin
                        Sw:='Empresa';
                        Caption:='Clientes(Empresas) Existentes';
                        SConvenio.Enabled:=False;
                        SConvenio.Visible:=False;
                        Sgrid.Enabled:=True;
                        Sgrid.Visible:=True;
                        QCliente.Close;
                        DataSource.DataSet:=QCliente;
                        QCliente.Open;
                        Sgrid.Refresh;
                        ShowModal;
                        Destroy;
                       end
                      else
                        if (FrmIngresarConvenio.Caption=IngresaPersonas)
                         or (FrmIngresarConvenio.Caption=EditaPersonas) then
                         begin
                            Sw:='Persona';
                            Caption:='Clientes(Personas) Existentes';
                            SConvenio.Enabled:=False;
                            SConvenio.Visible:=False;
                            Query.Close;
                            Query.Open;
                            Sgrid.Refresh;
                            ShowModal;
                            Destroy;
                         end;
                    end;//with
                   Application.CreateForm(TFrmAdmin, FrmAdmin);
                   if (CodClie.Text='') or (Sw1=False) then
                      CodClie.SetFocus
                   else
                     //CodTip.SetFocus;
                     Fecha1.SetFocus;
                 end
               else
                 begin
                   Sw1:=True;
                   NomClie.Text:=QWork.FieldValues['Nombre'];
                   //CodTip.SetFocus;
                   Fecha1.SetFocus;
                   QWork.Close;
                 end;
             end //With
        else
           begin
             ShowMessage('Código de Cliente debe ser numérico, mayor que cero');
             CodClie.Clear;
             CodClie.SetFocus;
           end;
    end; //if Edit1.Text <> ''
end;

procedure TFrmIngresarConvenio.NomCExit(Sender: TObject);
begin
  Sw3:=False;
  if (Nomc.Text <> '') then
   begin
     NomC.Text:=Text2BD(NomC.Text,'Nombre');
     Sw3:=True;
   end;
end;

procedure TFrmIngresarConvenio.DesCExit(Sender: TObject);
begin
    DesC.Text:=Text2BD(DesC.Text,'Descripcion');
end;

procedure TFrmIngresarConvenio.GrabaClick(Sender: TObject);
var
 SwBus:Boolean;
 Codigo,s,vbloq,vibloq,vtbloq:String;
begin
  //Validacion para el nombre del convenio
  FormatSettings.DateSeparator := '-';
  FormatSettings.ShortDateFormat:='yyyy-mm-dd';

  if Trim(NomC.Text) = '' then begin
      ShowMessage('Debe Ingresar el nombre del Convenio');
      NomC.SetFocus;
      Exit;
  end;

  if ((CodClie.Text <> '') and (CodTip.Text <> '')) then begin
      if (((FrmIngresarConvenio.Caption=EditaEmpresas) or (FrmIngresarConvenio.Caption=EditaPersonas))
          and ((Sw1 and Sw2) and (Sw3 and Sw4))) and (Existen(CodClie.Text,CodTip.Text)=False) then
               With FrmMConvenio do begin
                   if CheckBox1.Checked then begin    //bloq indefinido
                       vbloq:='1';
                       vibloq:='"'+fechabd(InicBloqueo.DateTime)+'"';
                       vtbloq:='"'+fechabd(TermBloqueo.DateTime)+'"';
                   end
                   else
                        if CheckBox2.Checked then begin   //vbloq fecha
                            vbloq:='"0"';
                            vibloq:='"'+fechabd(InicBloqueo.DateTime)+'"';
                            vtbloq:='"'+fechabd(TermBloqueo.DateTime)+'"';
                        end
                        else
                             if nobloqueo.checked then begin  //no bloq
                                vbloq:='"0"';
                                vibloq:='Null';
                                vtbloq:='Null';
                             end;

                   s:='update convenio set'
                        + ' id_cliente='+CodClie.Text
                        +',Id_Tipo_Convenio='+CodTip.Text
                        +',inicio="'+fechabd(fecha1.date)+'"'
                        +',fin="'+fechabd(fecha2.date)+'"'
                        +',nombre="'+trim(nomc.text)+'"'
                        +',descripcion="'+trim(desc.text)+'"'
                        +',bloqueado='+vbloq
                        +',InicioBloqueo='+vibloq
                        +',TermBloqueo='+vtbloq
                        +',Dia_pago='+fpago.text
                        +',Observacion="'+trim(razon.text)+'"'
                        +' where id_convenio='+CodConvenio.Text;

                   PQuery(ModuloBD.Qvacia,s,'e','Ingresar Convenio');
                   s:='update clientes set id_convenio='+ CodConvenio.Text
                        +' where id_cliente='+CodClie.Text;
                   PQuery(ModuloBD.Qvacia,s,'e','Ingresar Convenio');
                   FrmIngresarConvenio.Close;



               end
      else
           if (((FrmIngresarConvenio.Caption<>EditaEmpresas) and (FrmIngresarConvenio.Caption<>EditaPersonas))
              and ((Sw1 and Sw2) and (Sw3 and Sw4))) and (Existen(CodClie.Text,CodTip.Text)=False) then begin
                     Convenio.Open;
                     Convenio.Append;

                     s:='select max(id_convenio) as maximo from convenio';
                     PQuery(ModuloBD.Qvacia,s,'o','maximo id Convenio');

                     If not ModuloBD.Qvacia.eof then
                         Convenio.FieldValues['Id_Convenio']:=IntToStr(ModuloBD.Qvacia.Fieldbyname('maximo').asinteger + 1)
                     else
                         Convenio.FieldValues['Id_Convenio']:='1';

                     Convenio.FieldValues['Id_Cliente']:=CodClie.Text;
                     Convenio.FieldValues['Id_Tipo_Convenio']:=CodTip.Text;
                     Convenio.FieldValues['Inicio']:=Fecha1.Date;
                     Convenio.FieldValues['Fin']:=Fecha2.Date;
                     Convenio.FieldValues['Nombre']:=Trim(NomC.Text);
                     Convenio.FieldValues['Descripcion']:=Trim(DesC.Text);
                     if CheckBox1.Checked then
                         Convenio.FieldValues['Bloqueado']:=True
                     else
                         if CheckBox2.Checked then begin
                             Convenio.FieldValues['InicioBloqueo']:=InicBloqueo.Date;
                             Convenio.FieldValues['TermBloqueo']:=TermBloqueo.Date;
                         end
                         else
                             if NoBloqueo.Checked then begin
                                  Convenio.FieldValues['Bloqueado']:=False;
                                  Convenio.fieldbyname('InicioBloqueo').AsString:='';
                                  Convenio.fieldbyname('TermBloqueo').AsString:='';
                             end;

                     Convenio.FieldValues['Dia_Pago']:=FPago.Text;
                     Convenio.FieldValues['Observacion']:=Razon.Text;
                     Convenio.Post;
                     SwG:=True;
                     Convenio.Close;

                     Convenio.Open;
                     Convenio.First;
                     SwBus:=True;
                     while (Not Convenio.Eof) and SwBus do begin
                          if trim(Convenio.fieldbyname('Nombre').AsString)=trim(NomC.Text) then begin
                               Codigo:=Convenio.fieldbyname('Id_Convenio').AsString;
                               SwBus:=False;
                          end
                          else
                               Convenio.Next;
                     end;//while
                     Convenio.Close;

                     TClientes.Open;
                     TClientes.First;
                     SwBus:=True;
                     while (Not TClientes.Eof) and SwBus do begin
                        if TClientesId_Cliente.AsString=CodClie.Text then begin
                             TClientes.Edit;
                             TClientes.FieldValues['Id_Convenio']:=Codigo;
                             TClientes.Post;
                             SwBus:=False;
                        end
                        else
                             TClientes.Next;
                     end;
                     TClientes.Close;
                     if (FrmIngresarConvenio.Caption=IngresaEmpresas) then begin
                         //FrmIngresarConvenio.Hide;
                         TClientes.Close;

                         FrmIngConvenioEmpresa.ShowModal;
                         FrmIngConvenioEmpresa.Destroy;
                         Application.CreateForm(TFrmIngConvenioEmpresa, FrmIngConvenioEmpresa);
                         FrmIngresarConvenio.Close;
                         FrmMConvenio.QConvenio.Close;
                         FrmMConvenio.QConvenio.Open;
                     end
                     else begin
                         FrmMConvenio.QConvenio.Close;
                         FrmMConvenio.QConvenio.Open;
                         FrmIngresarConvenio.Close;
                     end;
           end
           else
                 if (Existen(CodClie.Text,CodTip.Text)) and ((FrmIngresarConvenio.Caption=IngresaEmpresas) or
                    (FrmIngresarConvenio.Caption=EditaEmpresas)) then begin
                        ShowMessage('Código de Cliente y Código Composición de Servicios ya existen '
                                     +'Anteriormente en el Administrador');
                        CodClie.Clear;
                        CodTip.Clear;
                        NomClie.Clear;
                        NomTip.Clear;
                        CodClie.SetFocus;
                 end
                 else
                       if (Existen(CodClie.Text,CodTip.Text)) and ((FrmIngresarConvenio.Caption=IngresaPersonas) or
                          (FrmIngresarConvenio.Caption=EditaPersonas)) then begin



                       if FrmIngresarConvenio.Caption='Ingreso de Convenios de Personas' then
                       begin
                          ShowMessage('El Cliente ya posee un convenio');
                          Exit;
                       end;

                       if MessageDlg('Cliente ya posee un convenio asociado'+chr(13)
                           +'¿DESEA EDITAR EL CLIENTE?',mtCustom, [mbYes, mbNo], 0) = mrNo then
                               begin
                                  FrmIngresarConvenio.Close;
                                  exit;
                               end;


                      if CheckBox1.Checked then begin    //bloq indefinido
                               vbloq:='1';
                               vibloq:='""';
                               vtbloq:='""';
                           end
                   else
                        if CheckBox2.Checked then begin   //vbloq fecha
                            vbloq:='"0"';
                            vibloq:='"'+fechabd(InicBloqueo.DateTime)+'"';
                            vtbloq:='"'+fechabd(TermBloqueo.DateTime)+'"';
                        end
                        else
                             if nobloqueo.checked then begin  //no bloq
                                vbloq:='"0"';
                                vibloq:='Null';
                                vtbloq:='Null';
                             end;




              if  CheckBox1.Checked then
                 begin
                     s:='update convenio set'
                        + ' id_cliente='+CodClie.Text
                        +',Id_Tipo_Convenio='+CodTip.Text
                        +',inicio="'+fechabd(fecha1.date)+'"'
                        +',fin="'+fechabd(fecha2.date)+'"'
                        +',nombre="'+trim(nomc.text)+'"'
                        +',descripcion="'+trim(desc.text)+'"'
                        +',bloqueado='+vbloq
                        +',Dia_pago='+fpago.text
                        +',Observacion="'+trim(razon.text)+'"'
                        +' where id_convenio='+CodConvenio.Text;
                 end
                Else
                 begin
                     s:='update convenio set'
                        + ' id_cliente='+CodClie.Text
                        +',Id_Tipo_Convenio='+CodTip.Text
                        +',inicio="'+fechabd(fecha1.date)+'"'
                        +',fin="'+fechabd(fecha2.date)+'"'
                        +',nombre="'+trim(nomc.text)+'"'
                        +',descripcion="'+trim(desc.text)+'"'
                        +',bloqueado='+vbloq
                        +',InicioBloqueo='+vibloq
                        +',TermBloqueo='+vtbloq
                        +',Dia_pago='+fpago.text
                        +',Observacion="'+trim(razon.text)+'"'
                        +' where id_convenio='+CodConvenio.Text;
                   end;

                   PQuery(ModuloBD.Qvacia,s,'e','Ingresar Convenio');
                   s:='update clientes set id_convenio='+ CodConvenio.Text
                        +' where id_cliente='+CodClie.Text;
                   PQuery(ModuloBD.Qvacia,s,'e','Ingresar Convenio');
                   ShowMessage('Datos Actualizdos');
                   FrmIngresarConvenio.Close;
                           {     CodClie.Clear;
                                CodTip.Clear;
                                NomClie.Clear;
                                NomTip.Clear;
                                CodClie.SetFocus;}
                       end
                       else
                            if Sw1=False then begin
                                  ShowMessage('Ingrese Código de Persona(Cliente)');
                                  CodClie.Clear;
                                  CodClie.SetFocus;
                            end
                            else
                                 if Sw2=False then begin
                                       ShowMessage('Ingrese Código de Composición de Servicios');
                                       CodTip.Clear;
                                       CodTip.SetFocus;
                                 end
                                 else
                                      if Sw3=False then begin
                                          ShowMessage('Ingrese Nombre de Convenio');
                                          NomC.Clear;
                                          NomC.SetFocus;
                                      end
                                      else
                                           if Sw4=False then begin
                                                ShowMessage('Ingrese Fecha de Pago');
                                                FPago.Clear;
                                                FPago.SetFocus;
                                           end
  end
  else
       if (CodClie.Text='') then begin
             ShowMessage('Ingrese Código de Persona(Cliente)');
             CodClie.SetFocus;
       end
       else
             if (CodTip.Text='') then begin
                 ShowMessage('Ingrese Código de Composición de Servicios');
                 CodTip.SetFocus;
             end

end;

procedure TFrmIngresarConvenio.FormShow(Sender: TObject);
var
  SwBus:Boolean;
  CodigoConvenio:String;
  i,M:Integer;
  N:Real;
begin
   if (FrmIngresarConvenio.Caption=EditaEmpresas) or
      (FrmIngresarConvenio.Caption=IngresaEmpresas)then
    begin
      BContinua.Enabled:=True;
      BContinua.Visible:=True;
    end
    else begin
      BContinua.Enabled:=False;
      BContinua.Visible:=False;
    end;

  If (FrmIngresarConvenio.Caption=IngresaEmpresas) or
     (FrmIngresarConvenio.Caption=IngresaPersonas) then Limpiar(sender);

  SwG:=False;
  TotalP:=0;

  For i:=1 to SgProd.RowCount do begin
       SgProd.Rows[i].Clear;
  end;
  SgProd.RowCount:=2;

  Fila := TStringList.Create;
  with Fila do
   begin
        Add('Código     ');
        Add('Nombre     ');
        Add('Precio     ');
        Add('% +        ');
        Add('% -        ');
   end;
  SgProd.Rows[0]:=Fila;
  Fila.Free;
  ResCli:='';
  ResTip:='';
  Fecha1.Date:=Date;
  InicBloqueo.Date:=Date;
  TermBloqueo.Date:=Date;
  Fecha2.Date:=Date;
  Sw1:=False;
  Sw2:=False;
  Sw3:=False;
  Sw4:=False;
  Sw5:=False;
  if (FrmIngresarConvenio.Caption=EditaEmpresas)
   or (FrmIngresarConvenio.Caption=EditaPersonas) then
   with FrmMConvenio do
    begin
      Convenio.Close;
      Convenio.Open;
      Convenio.First;
      SwBus:=True;
      while (Not Convenio.Eof) and (SwBus) do
       begin
         if Convenio.fieldbyname('Nombre').AsString=frmMConvenio.Sgrid.Fields[0].AsString then
           begin
             CodigoConvenio:=Convenio.fieldbyname('Id_Convenio').AsString;
             SwBus:=False;
           end
          else
            Convenio.Next;
       end;
      QWork1.Close;
      QWork1.Sql.Clear;
      QWork1.Sql.Add('Select * From Convenio C,Clientes Where C.Id_Convenio='+CodigoConvenio);
      QWork1.Open;
      CodClie.Text:=QWork1.FieldValues['Id_Cliente'];
      ResCli:=CodClie.Text;
      CodTip.Text:=QWork1.FieldValues['Id_Tipo_Convenio'];
      ResTip:=CodTip.Text;
      TTipo.Open;
      TTipo.First;
      SwBus:=True;
      while (Not TTipo.Eof) and (SwBus) do
        begin
           if TTipoId_Tipo_Convenio.AsString=CodTip.Text then
             begin
               NomTip.Text:=TTipoNombre.AsString;
               SwBus:=False;
             end
           else
             TTipo.Next;
        end;
      TTipo.Close;
      QTipo.Close;
      QTipo.Params[0].Text:=CodTip.Text;
      QTipo.Open;
      QTipo.First;
      if QTipo.RecordCount>0 then
       begin
          i:=1;
          Libre.Checked:=False;
          Libre.State:=cbUnChecked;
          SwG:=True;
          while Not QTipo.Eof do
           begin
             Fila := TStringList.Create;
             with Fila do
              begin
               Add(QTipo.Fieldbyname('Id_Producto').AsString);
               Add(QTipo.Fieldbyname('Descripcion').AsString);
               QProd.Close;
               QProd.Sql.Clear;
               QProd.Sql.Add('Select * From Producto Where Id_Producto='+QTipo.Fieldbyname('Id_Producto').AsString);
               QProd.Open;
               if QTipo.fieldbyname('PrecioUnit').AsFloat < 0 then
                begin
                 N:=(QProd.fieldbyname('Precio1').AsFloat*(-1.0*QTipo.fieldbyname('PrecioUnit').AsFloat));
                 M:=Trunc(QProd.fieldbyname('Precio1').AsFloat-N);
                 Add(IntToStr(M));
                 TotalP:=TotalP+M;
                 Add('');
                 Add(FloatToStr(QTipo.fieldbyname('PrecioUnit').AsFloat*100*-1));
                end;
               if (QTipo.fieldbyname('PrecioUnit').AsFloat >=0.00001) and (QTipo.fieldbyname('PrecioUnit').AsFloat <=1.0) then
                begin
                 Add(IntToStr(Trunc(QProd.fieldbyname('Precio1').AsFloat*(QTipo.fieldbyname('PrecioUnit').AsFloat+1))));
                 TotalP:=TotalP+Trunc(QProd.fieldbyname('Precio1').AsFloat*(QTipo.fieldbyname('PrecioUnit').AsFloat+1));
                 Add(FloatToStr(QTipo.fieldbyname('PrecioUnit').AsFloat*100));
                 Add('');
                end;
               if (QTipo.fieldbyname('PrecioUnit').AsFloat >=1.1) or (QTipo.fieldbyname('PrecioUnit').AsFloat=0)then
                begin
                 Add(QTipo.Fieldbyname('PrecioUnit').AsString);
                 TotalP:=TotalP+QTipo.fieldbyname('PrecioUnit').AsInteger;
                 Add('');
                 Add('');
                end;
               //Add(QTipo.Fieldbyname('PrecioUnit').AsString);
               //TotalP:=TotalP+QTipoPrecioUnit.AsInteger;
              end;
             SgProd.Rows[i]:=Fila;
             Fila.Free;
             i:=i+1;
             SgProd.RowCount:=SgProd.RowCount+1;
             QTipo.Next;
           end; //While
       end
      else
        begin
           Libre.Checked:=True;
           Libre.State:=cbChecked;
        end;
      QTipo.Close;
      LTotal.Visible:=True;
      Total.Visible:=True;
      Total.Text:=IntToStr(TotalP);
      ResTip:=CodTip.Text;
      Fecha1.Date:=Sgrid.Fields[1].AsDateTime;
      Fecha2.Date:=Sgrid.Fields[2].AsDateTime;
      NomClie.Text:=Sgrid.Fields[3].AsString;
      NomC.Text:=Sgrid.Fields[0].AsString;
      DesC.Text:=QWork1.Fieldbyname('Descripcion').asString;
      if (QWork1.fieldbyname('InicioBloqueo').AsString<>'') and (QWork1.fieldbyname('TermBloqueo').AsString<>'') then
       begin
        InicBloqueo.Date:=StrToDate(QWork1.fieldbyname('InicioBloqueo').asString);
        TermBloqueo.Date:=StrToDate(QWork1.fieldbyname('TermBloqueo').asString);
        D:=2;
        CheckBox2.Checked:=True;
        CheckBox2.State:=cbChecked;
        NoBloqueo.Checked:=False;
        CheckBox1.Checked:=False;
        Razon.Enabled:=True;
       end
       else begin
       if (motorBD=BDPARADOX)  then begin
           if (QWork1.FieldValues['Bloqueado']=True) then  begin
            D:=1;
            CheckBox1.Checked:=True;
            CheckBox1.State:=cbChecked;
            NoBloqueo.Checked:=False;
            CheckBox2.Checked:=False;
            Razon.Enabled:=True;
          end else
          if (QWork1.FieldValues['Bloqueado']=False) and (QWork1.fieldbyname('InicioBloqueo').AsString='') then
            begin
              D:=0;
              NoBloqueo.State:=cbChecked;
              NoBloqueo.Checked:=True;
              CheckBox2.Checked:=False;
              CheckBox1.Checked:=False;
            end
            else
            begin
              D:=0;
              NoBloqueo.State:=cbChecked;
              NoBloqueo.Checked:=True;
              CheckBox2.Checked:=False;
              CheckBox1.Checked:=False;
            end;
          if (QWork1.FieldValues['Bloqueado']=True) then  begin
            D:=1;
            CheckBox1.Checked:=True;
            CheckBox1.State:=cbChecked;
            NoBloqueo.Checked:=False;
            CheckBox2.Checked:=False;
            Razon.Enabled:=True;
           end;

       end
       else begin
       if (QWork1.FieldValues['Bloqueado']=1) then begin
            D:=1;
            CheckBox1.Checked:=True;
            CheckBox1.State:=cbChecked;
            NoBloqueo.Checked:=False;
            CheckBox2.Checked:=False;
            Razon.Enabled:=True;
          end
       else
          if (QWork1.FieldValues['Bloqueado']<>1) and (QWork1.fieldbyname('InicioBloqueo').AsString='') then
            begin
              D:=0;
              NoBloqueo.State:=cbChecked;
              NoBloqueo.Checked:=True;
              CheckBox2.Checked:=False;
              CheckBox1.Checked:=False;
            end
            else
            begin
              D:=0;
              NoBloqueo.State:=cbChecked;
              NoBloqueo.Checked:=True;
              CheckBox2.Checked:=False;
              CheckBox1.Checked:=False;
            end;
        end;
        end;

//aqui
              if (QWork1.FieldValues['Bloqueado']=1) then begin
            D:=1;
            CheckBox1.Checked:=True;
            CheckBox1.State:=cbChecked;
            NoBloqueo.Checked:=False;
            CheckBox2.Checked:=False;
            Razon.Enabled:=True;
          end;
      FPago.Text:=qwork1.FieldByName('Dia_Pago').asstring;
      //FPago.Text:=QWork1.FieldValues['Dia_Pago'];

      if FPago.Text<>'' then
        Sw4:=True;
      if (D=1) or (D=2) then
         Razon.Text:=QWork1.fieldbyname('Observacion').AsString;
      Sw1:=True;
      Sw2:=True;
      Sw3:=True;
      Sw5:=True;
      QProd.Close;
    end;
  NomC.SetFocus;



end;

procedure TFrmIngresarConvenio.NomClieExit(Sender: TObject);
var
 SwB:Boolean;
begin
     Sw1:=False;
   SwB:=False;

   if (NomClie.Text<>'') and (CodClie.Text<>'') then
      exit;


   if NomClie.Text <>'' then
       with FrmMConvenio do
         begin
           TClientes.Open;
           TClientes.First;
           while (Not TClientes.Eof) and (SwB=False) do
            begin
               if UpperCase(TClientesNombre.AsString)=UpperCase(NomClie.Text) then
                 begin
                   SwB:=True;
                   NomClie.Text:=TClientesNombre.AsString;
                 end
               else
                 TClientes.Next;
            end;
           if SwB=False then
             begin
               with FrmAdmin do
                begin
                  if (FrmIngresarConvenio.Caption=IngresaEmpresas)
                  or (FrmIngresarConvenio.Caption=EditaEmpresas)  then
                       begin
                        Sw:='Empresa';
                        Caption:='Clientes(Empresas) Existentes';
                        SConvenio.Enabled:=False;
                        SConvenio.Visible:=False;
                        Sgrid.Enabled:=True;
                        Sgrid.Visible:=True;
                        QCliente.Close;
                        DataSource.DataSet:=QCliente;
                        QCliente.Open;
                        Sgrid.Refresh;
                        //Epatron.Text:=NomClie.Text;
                        ShowModal;
                        Destroy;
                       end
                      else
                        if (FrmIngresarConvenio.Caption=IngresaPersonas)
                         or (FrmIngresarConvenio.Caption=EditaPersonas) then
                         begin
                          Sw:='Persona';
                          Sw1:=False;
                          Caption:='Clientes(Personas) Existentes';
                          SConvenio.Enabled:=False;
                          SConvenio.Visible:=False;
                          Query.Close;
                          Query.Open;
                          Sgrid.Refresh;
                           Epatron.Text:=NomClie.Text;
                          ShowModal;
                          Destroy;
                         end;
                end;
                Application.CreateForm(TFrmAdmin, FrmAdmin);
                if (CodClie.Text='') or (Sw1=False)then
                  NomClie.SetFocus
                else
                  //CodTip.SetFocus;
                  Fecha1.SetFocus;
             end
           else
             begin
              Sw1:=True;
              CodClie.Text:=TClientesId_Cliente.AsString;
              FrmAdmin.Epatron.Text:=NomClie.Text;
              //NomTip.SetFocus;
              Fecha1.SetFocus;
             end;

         end; //With
    TClientes.Close;
end;

procedure TFrmIngresarConvenio.NomTipExit(Sender: TObject);
var
 SwB:Boolean;
begin
   LTotal.Visible:=False;
   Total.Visible:=False;
   SwG:=False;
   SwB:=False;
   if (NomTip.Text <>'') then
       with FrmMConvenio do
         begin
           SwG:=False;
           TotalP:=0;
           TTipo.Open;
           TTipo.First;
           while (Not TTipo.Eof) and (SwB=False) do
            begin
               if UpperCase(TTipoNombre.AsString)=UpperCase(NomTip.Text) then
                  begin
                    SwB:=True;
                    NomTip.Text:=TTipoNombre.AsString;
                  end
               else
                 TTipo.Next;
            end;
           if SwB=False then
             begin
               with FrmAdmin do
                begin
                  Sw:='Tipo';
                  Sw2:=False;
                  Caption:='Composición de Servicios Existentes';
                  RadioButton1.Caption:='Nombre';
                  QTipo.Close;
                  DataSource.DataSet:=QTipo;
                  QTipo.Open;
                  Sgrid.Enabled:=False;
                  Sgrid.Visible:=True;
                  SConvenio.Refresh;
                  //Epatron.Text:=NomTip.Text;
                  ShowModal;
                  Destroy;
                end;
                Application.CreateForm(TFrmAdmin, FrmAdmin);
                if (CodTip.Text='') or (Sw2=False) then
                 CodTip.SetFocus
                else
                 begin
                    SwG:=True;
                    PrecioProductos;
                 end;
             end
           else
             begin
              SwG:=True;
              Sw2:=True;
              CodTip.Text:=TTipoId_Tipo_Convenio.AsString;
              PrecioProductos;
             end;
            Graba.SetFocus;
         end; //With
      //Sw2:=False;
     TTipo.Close;
end;

procedure TFrmIngresarConvenio.CheckBox1Click(Sender: TObject);
begin
 if D=1 then
  begin
    Label9.Enabled:=False;
    Label10.Enabled:=False;
    Label12.Enabled:=True;
    Razon.Enabled:=True;
    InicBloqueo.Enabled:=False;
    TermBloqueo.Enabled:=False;
    CheckBox1.State:=cbChecked;
    if CheckBox2.State=cbChecked then
      CheckBox2.State:=cbUnChecked;
    if NoBloqueo.State=cbChecked then
      NoBloqueo.State:=cbUnChecked;
  end;
end;

procedure TFrmIngresarConvenio.CheckBox2Click(Sender: TObject);
begin
  if D=2 then
   begin
     Label9.Enabled:=True;
     Label10.Enabled:=True;
     Label12.Enabled:=True;
     Razon.Enabled:=True;
     InicBloqueo.Enabled:=True;
     TermBloqueo.Enabled:=True;
     CheckBox2.State:=cbChecked;
     if CheckBox1.State=cbChecked then
       CheckBox1.State:=cbUnChecked;
     if NoBloqueo.State=cbChecked then
       NoBloqueo.State:=cbUnChecked;
   end;
end;

procedure TFrmIngresarConvenio.FPagoExit(Sender: TObject);
var
 i,Code:Integer;
begin
  Sw4:=False;
  if FPago.Text<>'' then
   begin
      Val(FPago.Text,i,Code);
      if (Code=0) then
       begin
         if (i>0) and (i<=31) then
           Sw4:=True
         else
          begin
            ShowMessage('Fecha Invalida');
            FPago.Clear;
            FPago.SetFocus;
          end;
       end
      else
       begin
         ShowMessage('Ingrese sólo números');
         FPago.Clear;
         FPago.SetFocus;
       end;
   end;
end;

procedure TFrmIngresarConvenio.RazonExit(Sender: TObject);
begin
    if (Razon.Text <> '') then
      Razon.Text:=Text2BD(Razon.Text,'Observación');
end;

procedure TFrmIngresarConvenio.BContinuaClick(Sender: TObject);
begin
     GrabaClick(Sender);
     if ((Sw1) and (Sw2 and Sw3)) and Sw4 then
      begin
         FrmIngConvenioEmpresa.ShowModal;
         FrmIngresarConvenio.Close;
         FrmMConvenio.QConvenio.Close;
         FrmMConvenio.QConvenio.Open;
      end;
end;

procedure TFrmIngresarConvenio.NoBloqueoClick(Sender: TObject);
begin
  if D=0 then
   begin
      Label9.Enabled:=False;
      Label10.Enabled:=False;
      Label12.Enabled:=False;
      Razon.Enabled:=False;
      InicBloqueo.Enabled:=False;
      TermBloqueo.Enabled:=False;
      NoBloqueo.State:=cbChecked;
      if CheckBox2.State=cbChecked then
       CheckBox2.State:=cbUnChecked;
      if CheckBox1.State=cbChecked then
        CheckBox1.State:=cbUnChecked;
   end;
end;

procedure TFrmIngresarConvenio.CheckBox1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  D:=1;
end;

procedure TFrmIngresarConvenio.CheckBox2MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  D:=2;
end;

procedure TFrmIngresarConvenio.NoBloqueoMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  D:=0;
end;

procedure TFrmIngresarConvenio.CodTipExit(Sender: TObject);
var
  I,Code:Integer;
begin
   LTotal.Visible:=False;
   Total.Visible:=False;
   SwG:=False;
   if (CodTip.Text<>'') then
    begin
        Val(CodTip.Text,I,Code);
        SwG:=False;
        if (Code=0) and (I>0) then
           With FrmMConvenio do
             begin
               TotalP:=0;
               QWork.Close;
               QWork.Sql.Clear;
               QWork.Sql.Add('Select * From Tipo_Convenio Where Id_Tipo_Convenio ='+ CodTip.Text);
               QWork.Open;
               if (QWork.RecordCount <=0) then
                 begin
                    with FrmAdmin do
                      begin
                        Sw:='Tipo';
                        Sw2:=False;
                        Caption:='Composición de Servicios Existentes';
                        RadioButton1.Caption:='Nombre';
                        QTipo.Close;
                        DataSource.DataSet:=QTipo;
                        QTipo.Open;
                        Sgrid.Enabled:=False;
                        Sgrid.Visible:=False;
                        SConvenio.Refresh;
                        ShowModal;
                        Destroy;
                      end;
                      Application.CreateForm(TFrmAdmin, FrmAdmin);
                      if (CodTip.Text='') or (Sw2=False) then
                        NomTip.SetFocus
                      else
                        begin
                          SwG:=True;
                          PrecioProductos;
                        end;
                 end
               else
                 begin
                  SwG:=True;
                  Sw2:=True;
                  NomTip.Text:=QWork.FieldValues['Nombre'];
                  PrecioProductos;
                 end;
                Graba.SetFocus;
             end //With
        else
           begin
             ShowMessage('Código de Composición de Servicios debe ser numérico, mayor que cero');
             CodTip.Clear;
             CodTip.SetFocus;
           end;
    end; //if Edit2.Text <> ''

end;

procedure TFrmIngresarConvenio.Fecha2Exit(Sender: TObject);
Var
   fecha_1,fecha_2:string;
   dia1,dia2:TDateTime;
begin
   FormatSettings.DateSeparator := '-';
   FormatSettings.ShortDateFormat:='yyyy-mm-dd';

   Fecha_1:=DateToStr(Fecha1.DateTime);
   Fecha_2:=DateToStr(Fecha2.DateTime);
   dia1:=EncodeDate(strtoint(copy(Fecha_1,1,4)),
                                    strtoint(copy(Fecha_1,6,2)),
                                    strtoint(copy(Fecha_1,9,2)));
   dia2:=EncodeDate(strtoint(copy(Fecha_2,1,4)),
                                    strtoint(copy(Fecha_2,6,2)),
                                    strtoint(copy(Fecha_2,9,2)));

   if dia2<dia1 then begin
       ShowMessage('La segunda fecha debe ser mayor que la primera');
       Fecha2.SetFocus;
   end;
end;

procedure TFrmIngresarConvenio.Fecha1Exit(Sender: TObject);
begin
   Fecha2.SetFocus;
end;

procedure TFrmIngresarConvenio.TermBloqueoExit(Sender: TObject);
Var
   fecha_1,fecha_2:string;
   dia1,dia2:TDateTime;
begin
   FormatSettings.DateSeparator := '-';
   FormatSettings.ShortDateFormat:='yyyy-mm-dd';

   Fecha_1:=DateToStr(InicBloqueo.DateTime);
   Fecha_2:=DateToStr(TermBloqueo.DateTime);
   dia1:=EncodeDate(strtoint(copy(Fecha_1,1,4)),
                                    strtoint(copy(Fecha_1,6,2)),
                                    strtoint(copy(Fecha_1,9,2)));
   dia2:=EncodeDate(strtoint(copy(Fecha_2,1,4)),
                                    strtoint(copy(Fecha_2,6,2)),
                                    strtoint(copy(Fecha_2,9,2)));

   if dia2<dia1 then begin
       ShowMessage('La segunda fecha debe ser mayor que la primera');
       TermBloqueo.SetFocus;
   end;
end;

procedure TFrmIngresarConvenio.InicBloqueoExit(Sender: TObject);
begin
     TermBloqueo.SetFocus;
end;

end.
