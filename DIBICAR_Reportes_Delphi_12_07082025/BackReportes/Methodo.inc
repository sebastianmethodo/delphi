{*****************************************************************}
{                                                                 }
{             Copyright (C) 2022	                          }
{         dante saldana (thomaslobomeltzer@gmail.com)             }
{                                                                 }
{*****************************************************************}

const
  APP_NAME       = 'Methodo v1.0.0';
  INI_FILE_NAME  = 'Methodo.ini'; // Variables generales

  SEARCH_DELAY     = 1500; //
  INTERNAL_MESSAGE = $0400 {WM_USER} + 100; //


  CR                 = #13#10; // Retorno de línea
  DLL_NAME                = 'LIBMYSQL.DLL';
  DLL_PATH                = 'DLL\';
  DLL_EXT                 = '.DLL';
  DLL_ERROR_LOAD          = 'Error en carga ';
  GET_PROC_ADDRESS_FAILED = 'Direccion en memoria de DLL ' + CR +
                            'revise versión de DLL.';

  UNDER_CONSTRUCTION = 'Lo siento,... en desarrollo.' + CR + 'En construcción.';

  INSERT_RECORD = 'Insertar nuevo registro';
  EDIT_RECORD   = 'Modificar registro actual';
