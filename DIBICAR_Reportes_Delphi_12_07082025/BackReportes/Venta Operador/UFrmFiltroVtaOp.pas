unit UFrmFiltroVtaOp;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, shared,
  StdCtrls, Grids, DBGrids, Db, ExtCtrls, DBCtrls, Calendar,
  Mask, ComCtrls, decgral, Vcl.OleServer, ExcelXP, System.Variants,
  Data.Win.ADODB, QuickRpt;

type
  TFrmFiltroVtaOp = class(TForm)
    Button1: TButton;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Button2: TButton;
    DataSource1: TDataSource;
    DataSource2: TDataSource;
    perfil: TDBLookupComboBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Panel4: TPanel;
    Label6: TLabel;
    Desde: TDateTimePicker;
    hasta: TDateTimePicker;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    CheckBox3: TCheckBox;
    CheckBox4: TCheckBox;
    GroupBox1: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    operador: TDBLookupComboBox;
    GroupBox2: TGroupBox;
    Rb_listado: TRadioButton;
    rb_grafico: TRadioButton;
    Hola: TButton;
    RadioButton3: TRadioButton;
    Panel5: TPanel;
    chk_turno: TCheckBox;
    cbx_Turno: TComboBox;
    Panel6: TPanel;
    chk_caja: TCheckBox;
    DataSource3: TDataSource;
    cbx_nombre_caja: TDBLookupComboBox;
    Panel9: TPanel;
    chk_excel: TCheckBox;
    SaveDialog1: TSaveDialog;
    perfiles: TADOTable;
    perfilesID_PERFIL: TIntegerField;
    perfilesNOMBRE: TWideStringField;
    perfilesDESCRIPCION: TWideStringField;
    operadores: TADOQuery;
    ADOQuery2: TADOQuery;
    operadoresid_operador: TAutoIncField;
    operadoresnombre: TWideStringField;
    Excel: TExcelApplication;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure checkbox1Click(Sender: TObject);
    procedure checkbox2Click(Sender: TObject);
    procedure checkbox3Click(Sender: TObject);
    procedure checkbox4Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure CheckBox4MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox2MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox3MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure HolaClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure chk_cajaClick(Sender: TObject);
    procedure hastaExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroVtaOp: TFrmFiltroVtaOp;
  d:integer;
implementation

uses DmBD, UFrmAyuda, UFrmFirma, FuncionesGenericasMethodo, UFrmGraficosVtaOp, UfrmRptVtaOp;

{$R *.DFM}

procedure TFrmFiltroVtaOp.Button1Click(Sender: TObject);
var

   orden,check1,check2,check3,check3aux, sTurno, label1, label2, label3, s, FiltroNombreCaja, NomCaja,
   AgrupaCaja, TxtNombreCaja, s1, s2, s3, NombreLocal, DireccionLocal, TelefonoLocal, DestinoFile,
   NombreFamilia, Fechas : string;

   comision, IngresoVentas, VtaXPersona, VtaXCuenta, ToTalVtas, TotalInvitados, TotalCuentas, PorcentVtas,
   Porcentaje : real;

   Hoja:_WorkSheet;

   color:OleVariant;

   Fila:integer;

   GeneroArchivo:Boolean;

begin

   FormatSettings.ShortDateFormat := 'MM/DD/YYYY';

   check1    := '';
   check2    := '';
   check3    := '';
   check3aux := '';
   orden     := '';
   label1    := '';
   label2    := '';
   label3    := '';

   FiltroNombreCaja := '';
   AgrupaCaja       := '';

   FrmRptVtaOperador.fecha.caption := '';

   if   radiobutton1.Checked=true
   then orden := ' order by nombre_caja,id_turno,o.id_operador';

   if   radiobutton2.Checked=true
   then orden := ' order by nombre_caja,id_turno,o.nombre';

   if   radiobutton3.Checked=true
   then orden := ' order by nombre_caja,id_turno,venta desc';

   sTurno := '';

   If chk_Turno.Checked then begin

      sTurno := ' AND mh.id_turno='+cbx_turno.text+' ';
      Label1 := 'TURNO: '+cbx_turno.text+'  ';

   end;

   if (checkbox1.checked=true) then begin

      check1 := 'id_perfil='+inttostr(perfilesid_perfil.value);
      Label1 := Label1 + 'PERFIL: '+perfil.Text+'  ';

   end;

   if (checkbox2.checked=true) then begin

      check2 := ' o.id_operador='+inttostr(operadoresid_operador.value);
      Label2 := 'OPERADOR: '+ operador.text+'  ';

   end;

   if (checkbox3.checked=true) then begin

      check3 := 'mh.fecha>='''+fechaBD(desde.date)+''' and mh.fecha<='''+fechaBD(hasta.date)+''' ';

      check3aux := check3;

      FormatSettings.ShortDateFormat := 'DD/MM/YYYY';

      FrmRptVtaOperador.fecha.caption := 'Desde:'+FechaCh(desde.date)+' - Hasta:'+FechaCh(hasta.date);

      FormatSettings.ShortDateFormat := 'MM/DD/YYYY';

      FrmRptVtaOperador.Query2.SQL.Clear;

      Label3 := 'Desde:'+FechaCh(desde.date)+' - Hasta:'+FechaCh(hasta.date);

   end;

   if (checkbox4.checked=false) then  begin

       if   (not(check1='') and not(check2=''))
       then check2 := ' and '+check2;

       if   (not(check2='') and not(check3=''))
       then check2 := check2+' and ';

       if   (not(check1='') and (check2='') and not(check3=''))
       then check1 := check1+' and ';

       if   (not(check1='') or not(check2='') or not(check3=''))
       then check1 := ' and '+check1;

   end;

   if chk_caja.Checked then begin

      NomCaja := copy(cbx_nombre_caja.Text,8,Length(cbx_nombre_caja.Text)-7);
      FiltroNombreCaja := ' and mh.nombre_caja='''+NomCaja+'''';
      AgrupaCaja := ', nombre_caja ';

   end
   else begin

      AgrupaCaja := '';
      FrmRptVtaOperador.QTxt_NombreCaja.Font.Color := clWhite;
      FrmRptVtaOperador.QLbl_NombreCaja.Caption := 'NOMBRE CAJA: TODAS';
      TxtNombreCaja := 'TODAS';

   end;

   //REPORTE DE VENTA CON PROPINAS
   with ModuloBD.qSS do begin

      //COMISION
      sql.clear;
      sql.add('select comision from conf_sistema');
      open;
      comision := fieldbyname('comision').asFloat;
      close;

      //VENTAS POR GARZON
      sql.clear;
      sql.add('delete from RptPropOperador');
      execsql;
      sql.clear;

      sql.add('Select creador,sum(consumo) as Venta,sum(descuento) as Descuento,sum(invitados) as invitados, count(id_mesa) as cuentas, id_turno, nombre_caja '
             +'from MesaHist mh, operador o  '
             +'where  mh.creador=o.id_operador '
             + check1+check2+check3+sTurno+FiltroNombreCaja
             +'group  by creador, id_turno, nombre_caja '
             +' having sum(consumo)>0 order by id_turno,nombre_caja,creador ');
      s := sql.Text;
      open;

      while (not eof) and (FieldByName('creador').AsString<>'') do begin

         if   AgrupaCaja <> ''
         then TxtNombreCaja := fieldbyname('nombre_caja').asString;

         ModuloBD.qSS_Propinas1.sql.clear;

         ModuloBD.qSS_Propinas1.sql.add('Insert into RptPropOperador (id_operador,venta,descuento,invitados,cuentas,id_turno,nombre_caja)'
                                       +' values ('+fieldbyname('creador').asString+','
                                       +fieldbyname('venta').asString+','
                                       +fieldbyname('descuento').asString+','
                                       +fieldbyname('invitados').asString+','
                                       +fieldbyname('cuentas').asString+','
                                       +fieldbyname('id_turno').asString+','
                                       +''''+TxtNombreCaja+''''
                                       +')');

         ModuloBD.qSS_Propinas1.execsql;

         next;

      end;

      close;

      sql.clear;
      sql.add('Select Creador, sum(propina*valor/100) as Propina, fp.id_turno, mh.nombre_caja from Fpago_mesaHist fp, '
              +' Tipo_pago tp, MesaHist mh,operador o where '
              +' o.id_operador=mh.creador and tp.factor=6 and mh.id_mesa=fp.id_mesa '
              +' and fp.id_tipoPago=tp.id_tipoPago and mh.fecha=fp.fecha'+check1+check2+check3+sTurno+FiltroNombreCaja
              +' group by mh.creador, fp.id_turno, mh.nombre_caja');

      s := sql.Text;

      open;

      while ((fieldbyname('Creador').asString<>'')  and (not eof)) do begin

         if   AgrupaCaja <> ''
         then TxtNombreCaja := fieldbyname('nombre_caja').asString;

         if FieldByName('propina').AsString<>'' then begin

            ModuloBD.qSS_Propinas1.sql.clear;

            ModuloBD.qSS_Propinas1.sql.add('update RptPropOperador set propina='
                                          +fieldbyname('propina').asString+' where id_operador='
                                          +fieldbyname('Creador').asString
                                          +' and id_turno = '+fieldbyname('id_turno').asString
                                          +' and nombre_caja='''+TxtNombreCaja+'''');

            ModuloBD.qSS_Propinas1.execsql;

         end;

         ModuloBD.qSS.next;

      end;

      close;

      //relleno los null con 0
      ModuloBD.qSS_Propinas1.sql.clear;
      ModuloBD.qSS_Propinas1.sql.add('update RptPropOperador set propina=0 where propina is null');
      ModuloBD.qSS_Propinas1.execsql;

   end;

   FrmRptVtaOperador.Query1.SQL.clear;
   FrmRptVtaOperador.Query1.SQL.Add('select o.id_operador,o.nombre, '
                                   +'Venta, p.propina,p.descuento,p.invitados,p.cuentas,o.comision, (Venta+descuento)*Comision/100 tComision,id_turno,nombre_caja '
                                   +'from Operador o,rptPropOperador p where p.id_operador=o.id_operador '
                                   + orden );

   s1 := FrmRptVtaOperador.Query1.SQL.Text;

   FrmRptVtaOperador.Query1.open;

   FrmRptVtaOperador.Query2.sql.clear;
   FrmRptVtaOperador.Query2.SQL.Add('select sum(consumo) as Total , sum(Invitados) as Inv, '
                                   +'count(id_mesa) as Nctas '
                                   +'from MesaHist mh,operador o '
                                   +'where o.id_operador=creador '
                                   +check1+check2+check3+sTurno);

   s2 := FrmRptVtaOperador.Query2.SQL.Text;

   FrmRptVtaOperador.Query2.open;

   FrmRptVtaOperador.Query3.sql.clear;
   FrmRptVtaOperador.Query3.SQL.Add('select sum(consumo+descuento) as Total , sum(Invitados) as Inv, '
                                   +'count(id_mesa) as Nctas '
                                   +'from MesaHist mh,operador o '
                                   +'where o.id_operador=creador '
                                   +check1+check2+check3+sTurno);

   s3 := FrmRptVtaOperador.Query3.SQL.Text;

   FrmRptVtaOperador.Query3.open;

   //ELECCION TIPO REPORTE: TORTA O TEXTO
   if Rb_listado.Checked then begin

      frmrptvtaoperador.ADOTable1.open;

      frmrptvtaoperador.query1.open;

      frmrptvtaoperador.query2.open;

      if   frmrptvtaoperador.query1.EOF
      then showmessage('No hay Datos Disponibles.')
      else begin

         if chk_excel.Checked then begin

            s := 'select nombre, direccion,telefono from conf_sistema';
            PQueryADO(ModuloBD.Q1,s,'o','seleccionando datos del local');

            NombreLocal    := ModuloBD.Q1.fieldbyname('nombre').asstring;
            DireccionLocal := ModuloBD.Q1.fieldbyname('direccion').asstring;
            TelefonoLocal  := ModuloBD.Q1.fieldbyname('telefono').asstring;

            s := s1;
            PQueryADO(ModuloBD.Q1,s,'o','');

            PQueryADO(ModuloBD.Q2,s3,'o','');

            ToTalVtas      := ModuloBD.Q2.FieldByName('total').AsFloat;
            TotalInvitados := ModuloBD.Q2.FieldByName('inv').AsFloat;
            TotalCuentas   := ModuloBD.Q2.FieldByName('nctas').AsFloat;

            //Lo primero que hacemos antes de salir es guardarlo
            FormatSettings.ShortDateFormat := 'yyyymmdd';
            Fechas := DatetoStr(Desde.DateTime)+'_'+DateToStr(Hasta.DateTime);
            SaveDialog1.FileName := 'VentaOperador_'+Fechas+'.xls';

            if SaveDialog1.Execute then begin

               DestinoFile := SaveDialog1.FileName;
               GeneroArchivo := True;

            end
            else GeneroArchivo := False;

            if GeneroArchivo then begin

              FormatSettings.ShortDateFormat:='dd-mm-yyyy';
              Fechas:=DatetoStr(Desde.DateTime)+' al '+DatetoStr(Hasta.DateTime);

               Excel.Connect;

               Excel.Workbooks.Add( NULL, 0 );

               Excel.Visible[0]:=False;

               Hoja := Excel.Worksheets.Item[1] as _WorkSheet;
               Hoja.Name := 'Ventas por Operador';

               Hoja.Cells.Item[1, 1] := NombreLocal;
               Hoja.Range['A1','B1'].MergeCells := True;
               Hoja.Range['A1','B1'].Font.Bold := True;
               Hoja.Range['A1','B1'].Font.Color := clBlack;
               Hoja.Range['A1','B1'].Borders.Color := clBlack;
               Hoja.Range['A1','B1'].Interior.Color := clMoneyGreen;//clLime;

               Hoja.Cells.Item[2, 1] := 'Dirección: '+DireccionLocal;
               Hoja.Range['A2','B2'].MergeCells := True;
               Hoja.Range['A2','B2'].Font.Bold := True;
               Hoja.Range['A2','B2'].Font.Color := clBlack;
               Hoja.Range['A2','B2'].Borders.Color := clBlack;
               Hoja.Range['A2','B2'].Interior.Color := clMoneyGreen;

               Hoja.Cells.Item[3, 1] := 'Telefono: '+TelefonoLocal;
               Hoja.Range['A3','B3'].MergeCells := True;
               Hoja.Range['A3','B3'].Font.Bold := True;
               Hoja.Range['A3','B3'].Font.Color := clBlack;
               Hoja.Range['A3','B3'].Borders.Color := clBlack;
               Hoja.Range['A3','B3'].Interior.Color := clMoneyGreen;

               Hoja.Cells.Item[4, 1] := 'Fecha: '+Fechas;
               Hoja.Range['A4','B4'].MergeCells := True;
               Hoja.Range['A4','B4'].Font.Bold := True;
               Hoja.Range['A4','B4'].Font.Color := clBlack;
               Hoja.Range['A4','B4'].Borders.Color := clBlack;
               Hoja.Range['A4','B4'].Interior.Color := clMoneyGreen;

               //TITULO DEL REPORTE
               Hoja.Cells.Item[6, 1] := 'VENTAS POR OPERADOR';
               Hoja.Range['A6','O6'].Font.Bold := True;
               Hoja.Range['A6','O6'].Font.Color := clBlack;
               Hoja.Range['A6','O6'].MergeCells := True;
               Hoja.Range['A6','O6'].Borders.Color := clBlack;
               Hoja.Range['A6','O6'].Interior.Color := clMoneyGreen;
               Hoja.Range['A6','O6'].HorizontalAlignment := xlCenter;

               //ENCABEZADOS DE LOS DATOS
               Hoja.Cells.Item[7, 1] := 'CODIGO OPERADOR';
               Hoja.Range['A7','A7'].Font.Bold := True;
               Hoja.Range['A7','A7'].Font.Color := clBlack;
               Hoja.Range['A7','A7'].Borders.Color := clBlack;
               Hoja.Range['A7','A7'].Interior.Color := clMoneyGreen;
               Hoja.Range['A7','A7'].HorizontalAlignment := xlCenter;
               Hoja.Range['A7','A7'].WrapText := True;

               Hoja.Cells.Item[7, 2] := 'NOMBRE OPERADOR';
               Hoja.Range['B7','B7'].Font.Bold := True;
               Hoja.Range['B7','B7'].Font.Color := clBlack;
               Hoja.Range['B7','B7'].Borders.Color := clBlack;
               Hoja.Range['B7','B7'].Interior.Color := clMoneyGreen;
               Hoja.Range['B7','B7'].HorizontalAlignment := xlCenter;
               Hoja.Range['B7','B7'].WrapText := True;

               Hoja.Cells.Item[7, 3] := 'TURNO';
               Hoja.Range['C7','C7'].Font.Bold := True;
               Hoja.Range['C7','C7'].Font.Color := clBlack;
               Hoja.Range['C7','C7'].Borders.Color := clBlack;
               Hoja.Range['C7','C7'].Interior.Color := clMoneyGreen;
               Hoja.Range['C7','C7'].HorizontalAlignment := xlCenter;

               Hoja.Cells.Item[7, 4] := 'FECHA';
               Hoja.Range['D7','D7'].Font.Bold := True;
               Hoja.Range['D7','D7'].Font.Color := clBlack;
               Hoja.Range['D7','D7'].Borders.Color := clBlack;
               Hoja.Range['D7','D7'].Interior.Color := clMoneyGreen;
               Hoja.Range['D7','D7'].HorizontalAlignment := xlCenter;
               Hoja.Range['D7','D7'].WrapText := True;

               Hoja.Cells.Item[7, 5] := 'TOTAL VENTAS';
               Hoja.Range['E7','E7'].Font.Bold := True;
               Hoja.Range['E7','E7'].Font.Color := clBlack;
               Hoja.Range['E7','E7'].Borders.Color := clBlack;
               Hoja.Range['E7','E7'].Interior.Color := clMoneyGreen;
               Hoja.Range['E7','E7'].HorizontalAlignment := xlCenter;
               Hoja.Range['E7','E7'].WrapText := True;

               Hoja.Cells.Item[7, 6] := 'DESCUENTOS';
               Hoja.Range['F7','F7'].Font.Bold := True;
               Hoja.Range['F7','F7'].Font.Color := clBlack;
               Hoja.Range['F7','F7'].Borders.Color := clBlack;
               Hoja.Range['F7','F7'].Interior.Color := clMoneyGreen;
               Hoja.Range['F7','F7'].HorizontalAlignment := xlCenter;
               Hoja.Range['F7','F7'].WrapText := True;

               Hoja.Cells.Item[7, 7] := 'INGRESO POR VENTA';
               Hoja.Range['G7','G7'].Font.Bold := True;
               Hoja.Range['G7','G7'].Font.Color := clBlack;
               Hoja.Range['G7','G7'].Borders.Color := clBlack;
               Hoja.Range['G7','G7'].Interior.Color := clMoneyGreen;
               Hoja.Range['G7','G7'].HorizontalAlignment := xlCenter;
               Hoja.Range['G7','G7'].WrapText := True;

               Hoja.Cells.Item[7, 8] := '% VENTAS';
               Hoja.Range['H7','H7'].Font.Bold := True;
               Hoja.Range['H7','H7'].Font.Color := clBlack;
               Hoja.Range['H7','H7'].Borders.Color := clBlack;
               Hoja.Range['H7','H7'].Interior.Color := clMoneyGreen;
               Hoja.Range['H7','H7'].HorizontalAlignment := xlCenter;
               Hoja.Range['H7','H7'].WrapText := True;

               Hoja.Cells.Item[7, 9] := '#P';
               Hoja.Range['I7','I7'].Font.Bold := True;
               Hoja.Range['I7','I7'].Font.Color := clBlack;
               Hoja.Range['I7','I7'].Borders.Color := clBlack;
               Hoja.Range['I7','I7'].Interior.Color := clMoneyGreen;
               Hoja.Range['I7','I7'].HorizontalAlignment := xlCenter;
               Hoja.Range['I7','I7'].WrapText := True;

               Hoja.Cells.Item[7, 10] := '#M';
               Hoja.Range['J7','J7'].Font.Bold := True;
               Hoja.Range['J7','J7'].Font.Color := clBlack;
               Hoja.Range['J7','J7'].Borders.Color := clBlack;
               Hoja.Range['J7','J7'].Interior.Color := clMoneyGreen;
               Hoja.Range['J7','J7'].HorizontalAlignment := xlCenter;
               Hoja.Range['J7','J7'].WrapText := True;

               Hoja.Cells.Item[7, 11] := 'VTA/PERS';
               Hoja.Range['K7','K7'].Font.Bold := True;
               Hoja.Range['K7','K7'].Font.Color := clBlack;
               Hoja.Range['K7','K7'].Borders.Color := clBlack;
               Hoja.Range['K7','K7'].Interior.Color := clMoneyGreen;
               Hoja.Range['K7','K7'].HorizontalAlignment := xlCenter;
               Hoja.Range['K7','K7'].WrapText := True;

               Hoja.Cells.Item[7, 12] := 'VTA/MESA';
               Hoja.Range['L7','L7'].Font.Bold := True;
               Hoja.Range['L7','L7'].Font.Color := clBlack;
               Hoja.Range['L7','L7'].Borders.Color := clBlack;
               Hoja.Range['L7','L7'].Interior.Color := clMoneyGreen;
               Hoja.Range['L7','L7'].HorizontalAlignment := xlCenter;
               Hoja.Range['L7','L7'].WrapText := True;

               Hoja.Cells.Item[7, 13] := 'PROPINA';
               Hoja.Range['M7','M7'].Font.Bold := True;
               Hoja.Range['M7','M7'].Font.Color := clBlack;
               Hoja.Range['M7','M7'].Borders.Color := clBlack;
               Hoja.Range['M7','M7'].Interior.Color := clMoneyGreen;
               Hoja.Range['M7','M7'].HorizontalAlignment := xlCenter;
               Hoja.Range['M7','M7'].WrapText := True;

               Hoja.Cells.Item[7, 14] := '% COMISION';
               Hoja.Range['N7','N7'].Font.Bold := True;
               Hoja.Range['N7','N7'].Font.Color := clBlack;
               Hoja.Range['N7','N7'].Borders.Color := clBlack;
               Hoja.Range['N7','N7'].Interior.Color := clMoneyGreen;
               Hoja.Range['N7','N7'].HorizontalAlignment := xlCenter;
               Hoja.Range['N7','N7'].WrapText := True;

               Hoja.Cells.Item[7, 15] := 'TOTAL COMISION';
               Hoja.Range['O7','O7'].Font.Bold := True;
               Hoja.Range['O7','O7'].Font.Color := clBlack;
               Hoja.Range['O7','O7'].Borders.Color := clBlack;
               Hoja.Range['O7','O7'].Interior.Color := clMoneyGreen;
               Hoja.Range['O7','O7'].HorizontalAlignment := xlCenter;
               Hoja.Range['O7','O7'].WrapText := True;


               //Determinamos los anchos de columnas
               Hoja.Range['A1','A1'].ColumnWidth:= 11;   {1}
               Hoja.Range['B1','B1'].ColumnWidth:= 42;   {2}
               Hoja.Range['C1','C1'].ColumnWidth:= 7;    {3}
               Hoja.Range['D1','D1'].ColumnWidth:= 12;   {4}
               Hoja.Range['E1','E1'].ColumnWidth:= 13;   {5}
               Hoja.Range['F1','F1'].ColumnWidth:= 13;   {6}
               Hoja.Range['G1','G1'].ColumnWidth:= 13;   {7}
               Hoja.Range['H1','H1'].ColumnWidth:= 9.57; {8}
               Hoja.Range['I1','I1'].ColumnWidth:= 7;    {9}
               Hoja.Range['J1','J1'].ColumnWidth:= 7;    {10}
               Hoja.Range['K1','K1'].ColumnWidth:= 12;   {11}
               Hoja.Range['L1','L1'].ColumnWidth:= 12;   {12}
               Hoja.Range['M1','M1'].ColumnWidth:= 12;    {13}
               Hoja.Range['N1','N1'].ColumnWidth:= 9.57; {14}
               Hoja.Range['O1','O1'].ColumnWidth:= 12;   {15}

               Fila:=8;

               while Not(ModuloBD.Q1.Eof) do begin

                  if   (fila mod 2)=0
                  then color:=clWhite
                  else color:=clSilver;

                  IngresoVentas := ModuloBD.Q1.FieldByName('venta').AsFloat+ModuloBD.Q1.FieldByName('descuento').AsFloat;
                  VtaXPersona   := IngresoVentas/ModuloBD.Q1.FieldByName('invitados').AsFloat;
                  VtaXCuenta    := IngresoVentas/ModuloBD.Q1.FieldByName('cuentas').AsFloat;
                  PorcentVtas   := (IngresoVentas/ToTalVtas)*100;
                  Porcentaje    := ModuloBD.Q1.FieldByName('comision').AsFloat;

                  Hoja.Cells.Item[fila, 1] := ModuloBD.Q1.FieldByName('id_operador').AsString;
                  Hoja.Range['A'+inttostr(fila),'A'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 2] := ModuloBD.Q1.FieldByName('nombre').AsString;
                  Hoja.Range['B'+inttostr(fila),'B'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 3] := ModuloBD.Q1.FieldByName('id_turno').AsString;
                  Hoja.Range['C'+inttostr(fila),'C'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 4] := '';
                  Hoja.Range['D'+inttostr(fila),'D'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 5] := ModuloBD.Q1.FieldByName('venta').AsString;
                  Hoja.Range['E'+inttostr(fila),'E'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 6] := ModuloBD.Q1.FieldByName('descuento').AsString;
                  Hoja.Range['F'+inttostr(fila),'F'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 7] := Format('%12.0f', [IngresoVentas]);
                  Hoja.Range['G'+inttostr(fila),'G'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 8] := Format('%12.2f', [PorcentVtas]);
                  Hoja.Range['H'+inttostr(fila),'H'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 9] := ModuloBD.Q1.FieldByName('invitados').AsString;
                  Hoja.Range['I'+inttostr(fila),'I'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 10] := ModuloBD.Q1.FieldByName('cuentas').AsString;
                  Hoja.Range['J'+inttostr(fila),'J'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 11] := Format('%12.0f', [VtaXPersona]);
                  Hoja.Range['K'+inttostr(fila),'K'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 12] := Format('%12.0f', [VtaXCuenta]);
                  Hoja.Range['L'+inttostr(fila),'L'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 13] := ModuloBD.Q1.FieldByName('propina').AsString;
                  Hoja.Range['M'+inttostr(fila),'M'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 14] := Format('%12.2f', [Porcentaje]);
                  Hoja.Range['N'+inttostr(fila),'N'+inttostr(fila)].Interior.Color := color;

                  Hoja.Cells.Item[fila, 15] := ModuloBD.Q1.FieldByName('tcomision').AsString;
                  Hoja.Range['O'+inttostr(fila),'O'+inttostr(fila)].Interior.Color := color;

                  ModuloBD.Q1.Next;

                  Fila:=Fila+1;

               end;

               Excel.ActiveWorkbook.SaveAs(DestinoFile,
                                           EmptyParam,
                                           EmptyParam,
                                           EmptyParam,
                                           EmptyParam,
                                           EmptyParam,
                                           xlNoChange,
                                           EmptyParam,
                                           EmptyParam,
                                           EmptyParam,
                                           EmptyParam,
                                           EmptyParam,
                                           0);

               Excel.Quit;

               Excel.Disconnect;

            end;

         end;

         frmrptvtaoperador.QuickRep1.Preview;

      end;

   end
   else
   if rb_grafico.checked then begin

      Application.CreateForm(TFrmGraficoVtaOp, FrmGraficoVtaOp);

      FrmGraficoVtaOp.Q1.Close;

      if   radiobutton3.Checked
      then orden:=' order by totalmas desc';

      if   checkBox2.Checked
      then FrmGraficoVtaOp.Q1.sql.Text := 'select rpt.id_operador,o.nombre,rpt.venta as totalmas '
                                        + 'from rptpropoperador rpt,operador o '
                                        + 'where rpt.id_operador=o.id_operador '
                                        + 'and rpt.id_operador='+IntToStr(operador.keyvalue)
                                        + ' order by rpt.id_turno'
      else FrmGraficoVtaOp.Q1.sql.Text := 'select rpt.id_operador,o.nombre,sum(rpt.venta) as totalmas '
                                        + 'from rptpropoperador rpt,operador o '
                                        + 'where rpt.id_operador=o.id_operador '
                                        + 'group by rpt.id_operador, o.nombre, rpt.NOMBRE_CAJA, rpt.ID_TURNO, o.ID_OPERADOR '
                                        + orden;

      FrmGraficoVtaOp.Q1.Open;

      if FrmGraficoVtaOp.Q1.Eof then begin

         Showmessage('No hay Datos Disponibles!!!');

         Exit;

      end;

      FormatSettings.ShortDateFormat:='dd-mm-yyyy';

      FrmGraficoVtaOp.ChartView.Title.Text := 'Desde: ' + DateToStr(Desde.DateTime) + ' - Hasta: ' + DateToStr(Hasta.DateTime) + #10#13
                                            + 'Fecha impresión: '+DateToStr(Date);

      FrmGraficoVtaOp.ShowModal;

      FrmGraficoVtaOp.Q1.close;

      FrmGraficoVtaOp.Release;

   end;

end;

procedure TFrmFiltroVtaOp.Button2Click(Sender: TObject);
begin
close;
end;

procedure TFrmFiltroVtaOp.checkbox1Click(Sender: TObject);
begin
if d=0 then begin
if checkbox1.checked=true then
   perfil.Enabled:=true else perfil.Enabled:=false;
checkbox4.checked:=false;
end;
end;

procedure TFrmFiltroVtaOp.checkbox2Click(Sender: TObject);
begin
if d=0 then begin
if checkbox2.checked=true then
   operador.Enabled:=true else operador.Enabled:=false;
checkbox4.checked:=false;
end;
end;

procedure TFrmFiltroVtaOp.checkbox3Click(Sender: TObject);
begin
if d=0 then begin
if checkbox3.checked=true then
   begin
     desde.enabled:=true;
      hasta.enabled:=true;
   end else
   begin
     desde.enabled:=false;
     hasta.enabled:=false;
   end;
   checkbox4.checked:=false;
end;
end;

procedure TFrmFiltroVtaOp.checkbox4Click(Sender: TObject);
begin
if d=4 then begin
perfil.Enabled:=false;
operador.Enabled:=false;
desde.enabled:=false;
hasta.enabled:=false;
checkbox1.checked:=false;
checkbox2.checked:=false;
checkbox3.checked:=false;
end;
end;

procedure TFrmFiltroVtaOp.FormActivate(Sender: TObject);
begin

  d:=4;
  FrmRptVtaOperador.ADOTable1.open;
  FormatSettings.ShortDateFormat:='DD/MM/YYYY';
  desde.date:=FrmRptVtaOperador.ADOTable1DiaFiscal.Value;
  hasta.date:=FrmRptVtaOperador.ADOTable1DiaFiscal.Value;
  perfiles.open;
  operadores.open;
end;

procedure TFrmFiltroVtaOp.CheckBox4MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=4;
end;

procedure TFrmFiltroVtaOp.CheckBox1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroVtaOp.CheckBox2MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroVtaOp.CheckBox3MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;



procedure TFrmFiltroVtaOp.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
perfiles.close;
operadores.close;
end;


procedure TFrmFiltroVtaOp.HolaClick(Sender: TObject);
begin

   try

      if not IsForm('TFrmAyuda')
      then Application.CreateForm(TFrmAyuda, FrmAyuda);

      FrmAyuda.ShowModal;

   finally

      FrmAyuda.Free;

   end;

end;


procedure TFrmFiltroVtaOp.FormCreate(Sender: TObject);
begin
  cbx_Turno.ItemIndex:=0;
end;

procedure TFrmFiltroVtaOp.hastaExit(Sender: TObject);
var
   fecha1,fecha2:string;
   dia1,dia2:TDateTime;
begin
   FormatSettings.DateSeparator := '-';
   FormatSettings.ShortDateFormat:='yyyy-mm-dd';

   Fecha1:=DateToStr(desde.DateTime);
   Fecha2:=DateToStr(hasta.DateTime);
   dia1:=EncodeDate(strtoint(copy(Fecha1,1,4)),
                                    strtoint(copy(Fecha1,6,2)),
                                    strtoint(copy(Fecha1,9,2)));
   dia2:=EncodeDate(strtoint(copy(Fecha2,1,4)),
                                    strtoint(copy(Fecha2,6,2)),
                                    strtoint(copy(Fecha2,9,2)));

   if dia2<dia1 then begin
       Showmessage('La fecha "hasta" no puede ser menor que la fecha "desde"');
       hasta.SetFocus;
   end;

end;

procedure TFrmFiltroVtaOp.chk_cajaClick(Sender: TObject);
begin
  if chk_caja.Checked then
      cbx_nombre_caja.Enabled:=True
  else
      cbx_nombre_caja.Enabled:=False;
end;

end.
