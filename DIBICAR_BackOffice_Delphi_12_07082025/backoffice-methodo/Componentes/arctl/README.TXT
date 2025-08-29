Edison Mera Controls
Version 2.0
Edition 15-03-1999
e-mail: edmera@yahoo.com
web page: 
http://www.geocities.com/SiliconValley/Grid/3690/

Observations are welcome.
This software is "FREEWARE", that is, you don't must to pay for it.

Edison Mera Menéndez.
Isla Santa Fe 378 y T. de Berlanga
Quito - Ecuador
SudAmérica.


1. Overview and comments

Native Delphi 3 components.
For view this file better, open it with the WordPad.
If you modify the source or use this component set in a commercial product, please let me know.

2. Installation

- Decompress the file arcXXXX.zip in any Folder.
  
- Double click in the file INSTALD3.BAT (Delphi 3.0) or INSTALD4.BAT (Delphi 4.0).

3. Licence

Disclaimer of warranty:
This software is provided on an "as is" basis without warranty of any kind, expressed or implied, including but not limited to the implied warranties of merchantability and fitness for a particular purpose. The person using the software bears all risk as to the quality and performance of the software.  The author will not be liable for any special, incidental, consequential, indirect or similar damages due to loss of data or any other reason, even if the author or an agent of the author has been advised of the possibility of such damages. In no event shall the author's liability for any damages ever exceed the price paid for the license to use the software, regardless of the form of the claim.

4. History

28-06-1998 Version 1.0.00
First Release.

18-07-1998 Version 1.0.01
Fixed tiny problems with documentation.
Performance increased in DBPacker, procedure GetTableNamesByRefIntOrder.
Fixed bug in DBPacker in the procedure GetTableNamesByRefIntOrder that saved the information in a incorrect form.
Fixed pause when constructing TDigitClock.
Demo of DBPacker added.

14-08-1998 Version 1.02
Property FirstInstallDateTime of TPCInfo now is type TDateTime.
Added Property Use24Hours in the TDigitClock component.
Fixed minor problem with the ActiveChange procedure of the TCustomDBDateTimeEdit component (Thanks to Ebo Dieben).
TDBDateTimeEdit Changed to TDBDateTimePicker.  Now is a TDateTimePicker descendant.  Note: if you has used TDBDateTimeEdit or TDateTimeEdit, then inherit TDBDateTimeEdit from TDBDateTimeEdit and TDateTimeEdit from TDateTimePicker, to avoid error messages in your proyects.

14-10-1998 Version 1.03
Fixed problem with the DBPacker when try to pack tables with empty Fields, or without index.
New component: TDescHint, that show any hint with the hide text of any control.

15-03-1999 Version 2.0
Delphi 4 compatible.
DBPacker file format changed.  Note: if you has used it, unpack the file with the old version and pack the database with this version.
Source code available only on request.

25-04-1999 Version 2.01
Source code now is Free.

5. Detected problems:
DBPacker can't be used with autoinc fields when Options = [OpData].
