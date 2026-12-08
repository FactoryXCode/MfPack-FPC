// Copyright: © FactoryX. All rights reserved.
//
// Project: MfPack - FPC/Lazarus port
// Project location: https://sourceforge.net/projects/MfPack
//                   https://github.com/FactoryXCode/MfPack
// Module: WinApi.NetManApi.LMShare.pas
// Kind: Free Pascal unit (Lazarus compatible)
// Release date: 05-05-2026
// Language: ENU
//
// Upstream revision: 4.1.0
// Description: This module defines the API function prototypes and data structures
//              for the following groups of NT API functions:
//                NetShare
//                NetSession
//                NetFile
//                NetConnection
//
// Organisation: FactoryX
// Initiator(s): Tony (maXcomX), Peter (OzShips)
// Contributor(s): Tony Kalf (maXcomX)
//
//------------------------------------------------------------------------------
// CHANGE LOG
// Date       Person              Reason
// ---------- ------------------- ----------------------------------------------
// 15/11/2026 All                 Eels release  SDK 10.0.28000.2705 (Windows 11)
//------------------------------------------------------------------------------
//
// Remarks: -
//
// Related objects: -
// Related projects: MfPack FPC/Lazarus port
// Known Issues: -
//
// Compiler version: FPC 3.2.2 (Windows x64 port baseline)
// SDK version: 10.0.28000.2705
//
// Todo: -
//
//==============================================================================
// Source: LMShare.h
//
// Copyright (c) Microsoft Corporation. All rights reserved.
//==============================================================================
//
// FPC port updated: 2026-11-17
// Lazarus version: 4.8
// FPC mode: DelphiUnicode; COM interfaces; UTF-8 source.
// COM headers: MfPack WinApi.ActiveX.* and WinApi.ComBaseApi.
//
//==============================================================================
// LICENSE
//
// The contents of this file are subject to the Mozilla Public License
// Version 2.0 (the "License"); you may not use this file except in
// compliance with the License. You may obtain a copy of the License at
// https://www.mozilla.org/en-US/MPL/2.0/
//
// Software distributed under the License is distributed on an "AS IS"
// basis, WITHOUT WARRANTY OF ANY KIND, either express or implied. See the
// License for the specific language governing rights and limitations
// under the License.
//
// Non commercial users may distribute this sourcecode provided that this
// header is included in full at the top of the file.
// Commercial users are not allowed to distribute this sourcecode as part of
// their product.
//
//==============================================================================
unit WinApi.NetManApi.LMShare;

{$I MfPack.Fpc.inc}


interface

uses

  {WinApi}
  Windows;

  {$PACKENUM 4}

  {$IFDEF WIN32}
    {$ALIGN 1}
  {$ELSE}
  {$ALIGN 8}
  // Win64
  {$ENDIF}

type

  NET_API_STATUS = DWORD;
  LMSTR = PWideChar;
  PLMSTR = ^LMSTR;
  LPDWORD = PDWORD;
  PDWORD_PTR = ^DWORD_PTR;

  //
  // SHARE API
  //

  //
  // Function Prototypes - Share
  //

function NetShareAdd(servername: LMSTR;
                     level: DWORD;
                     buf: LPBYTE;
                     parm_err: LPDWORD): NET_API_STATUS; stdcall;

function NetShareEnum(servername: LMSTR;
                      level: DWORD;
                      var bufptr: LPBYTE;
                      prefmaxlen: DWORD;
                      entriesread: LPDWORD;
                      totalentries: LPDWORD;
                      resume_handle: LPDWORD): NET_API_STATUS; stdcall;

function NetShareEnumSticky(servername: LMSTR;
                            level: DWORD;
                            var bufptr: LPBYTE;
                            prefmaxlen: DWORD;
                            entriesread: LPDWORD;
                            totalentries: LPDWORD;
                            resume_handle: LPDWORD): NET_API_STATUS; stdcall;

function NetShareGetInfo(servername: LMSTR;
                         netname: LMSTR;
                         level: DWORD;
                         var bufptr: LPBYTE): NET_API_STATUS; stdcall;

function NetShareSetInfo(servername: LMSTR;
                         netname: LMSTR;
                         level: DWORD;
                         buf: LPBYTE;
                         parm_err: LPDWORD): NET_API_STATUS; stdcall;

function NetShareDel(servername: LMSTR;
                     netname: LMSTR;
                     reserved: DWORD): NET_API_STATUS; stdcall;

function NetShareDelSticky(servername: LMSTR;
                           netname: LMSTR;
                           reserved: DWORD): NET_API_STATUS; stdcall;

function NetShareCheck(servername: LMSTR;
                       device: LMSTR;
                       type_: LPDWORD): NET_API_STATUS; stdcall;

function NetShareDelEx(servername: LMSTR;
                       level: DWORD;
                       buf: LPBYTE): NET_API_STATUS; stdcall;

//
// Data Structures - Share
//

type

  _SHARE_INFO_0 = record
    shi0_netname: LMSTR;
  end;
  SHARE_INFO_0 = _SHARE_INFO_0;
  PSHARE_INFO_0 = ^SHARE_INFO_0;
  LPSHARE_INFO_0 = ^SHARE_INFO_0;

  _SHARE_INFO_1 = record
    shi1_netname: LMSTR;
    shi1_type: DWORD;
    shi1_remark: LMSTR;
  end;
  SHARE_INFO_1 = _SHARE_INFO_1;
  PSHARE_INFO_1 = ^SHARE_INFO_1;
  LPSHARE_INFO_1 = ^SHARE_INFO_1;

  _SHARE_INFO_2 = record
    shi2_netname: LMSTR;
    shi2_type: DWORD;
    shi2_remark: LMSTR;
    shi2_permissions: DWORD;
    shi2_max_uses: DWORD;
    shi2_current_uses: DWORD;
    shi2_path: LMSTR;
    shi2_passwd: LMSTR;
  end;
  SHARE_INFO_2 = _SHARE_INFO_2;
  PSHARE_INFO_2 = ^SHARE_INFO_2;
  LPSHARE_INFO_2 = ^SHARE_INFO_2;

  _SHARE_INFO_501 = record
    shi501_netname: LMSTR;
    shi501_type: DWORD;
    shi501_remark: LMSTR;
    shi501_flags: DWORD;
  end;
  SHARE_INFO_501 = _SHARE_INFO_501;
  PSHARE_INFO_501 = ^SHARE_INFO_501;
  LPSHARE_INFO_501 = ^SHARE_INFO_501;

  _SHARE_INFO_502 = record
    shi502_netname: LMSTR;
    shi502_type: DWORD;
    shi502_remark: LMSTR;
    shi502_permissions: DWORD;
    shi502_max_uses: DWORD;
    shi502_current_uses: DWORD;
    shi502_path: LMSTR;
    shi502_passwd: LMSTR;
    shi502_reserved: DWORD;
    shi502_security_descriptor: PSECURITY_DESCRIPTOR;
  end;
  SHARE_INFO_502 = _SHARE_INFO_502;
  PSHARE_INFO_502 = ^SHARE_INFO_502;
  LPSHARE_INFO_502 = ^SHARE_INFO_502;

  _SHARE_INFO_503 = record
    shi503_netname: LMSTR;
    shi503_type: DWORD;
    shi503_remark: LMSTR;
    shi503_permissions: DWORD;
    shi503_max_uses: DWORD;
    shi503_current_uses: DWORD;
    shi503_path: LMSTR;
    shi503_passwd: LMSTR;
    shi503_servername: LMSTR;
    shi503_reserved: DWORD;
    shi503_security_descriptor: PSECURITY_DESCRIPTOR;
  end;
  SHARE_INFO_503 = _SHARE_INFO_503;
  PSHARE_INFO_503 = ^SHARE_INFO_503;
  LPSHARE_INFO_503 = ^SHARE_INFO_503;

  _SHARE_INFO_1004 = record
    shi1004_remark: LMSTR;
  end;
  SHARE_INFO_1004 = _SHARE_INFO_1004;
  PSHARE_INFO_1004 = ^SHARE_INFO_1004;
  LPSHARE_INFO_1004 = ^SHARE_INFO_1004;

  _SHARE_INFO_1005 = record
    shi1005_flags: DWORD;
  end;
  SHARE_INFO_1005 = _SHARE_INFO_1005;
  PSHARE_INFO_1005 = ^SHARE_INFO_1005;
  LPSHARE_INFO_1005 = ^SHARE_INFO_1005;

  _SHARE_INFO_1006 = record
    shi1006_max_uses: DWORD;
  end;
  SHARE_INFO_1006 = _SHARE_INFO_1006;
  PSHARE_INFO_1006 = ^SHARE_INFO_1006;
  LPSHARE_INFO_1006 = ^SHARE_INFO_1006;

  _SHARE_INFO_1501 = record
    shi1501_reserved: DWORD;
    shi1501_security_descriptor: PSECURITY_DESCRIPTOR;
  end;
  SHARE_INFO_1501 = _SHARE_INFO_1501;
  PSHARE_INFO_1501 = ^SHARE_INFO_1501;
  LPSHARE_INFO_1501 = ^SHARE_INFO_1501;

  _SHARE_INFO_1503 = record
    case Integer of
      0: (shi1503_sharefilter: TGUID);
      1: (_Alignment: DWORD); // Preserve SDK GUID alignment with Delphi packed TGUID.
  end;
  SHARE_INFO_1503 = _SHARE_INFO_1503;
  PSHARE_INFO_1503 = ^SHARE_INFO_1503;
  LPSHARE_INFO_1503 = ^SHARE_INFO_1503;

//
// NetShareAlias functions
//
function NetServerAliasAdd(servername: LMSTR;
                           level: DWORD;
                           buf: LPBYTE): NET_API_STATUS; stdcall;

function NetServerAliasDel(servername: LMSTR;
                           level: DWORD;
                           buf: LPBYTE): NET_API_STATUS; stdcall;

function NetServerAliasEnum(servername: LMSTR;
                            level: DWORD;
                            var bufptr: LPBYTE;
                            prefmaxlen: DWORD;
                            entriesread: LPDWORD;
                            totalentries: LPDWORD;
                            resumehandle: LPDWORD): NET_API_STATUS; stdcall;

type

  _SERVER_ALIAS_INFO_0 = record
    srvai0_alias: LMSTR;
    srvai0_target: LMSTR;
    srvai0_default: BOOLEAN;
    srvai0_reserved: ULONG;
  end;
  SERVER_ALIAS_INFO_0 = _SERVER_ALIAS_INFO_0;
  PSERVER_ALIAS_INFO_0 = ^SERVER_ALIAS_INFO_0;
  LPSERVER_ALIAS_INFO_0 = ^SERVER_ALIAS_INFO_0;

  //
  // Special Values and Constants - Share
  //

const
  PARMNUM_BASE_INFOLEVEL = 1000;

  SHARE_NETNAME_PARMNUM = 1;
  SHARE_TYPE_PARMNUM = 3;
  SHARE_REMARK_PARMNUM = 4;
  SHARE_PERMISSIONS_PARMNUM = 5;
  SHARE_MAX_USES_PARMNUM = 6;
  SHARE_CURRENT_USES_PARMNUM = 7;
  SHARE_PATH_PARMNUM = 8;
  SHARE_PASSWD_PARMNUM = 9;
  SHARE_FILE_SD_PARMNUM = 501;
  SHARE_SERVER_PARMNUM = 503;
  SHARE_QOS_POLICY_PARMNUM = 504;

  SHARE_REMARK_INFOLEVEL = PARMNUM_BASE_INFOLEVEL + SHARE_REMARK_PARMNUM;
  SHARE_MAX_USES_INFOLEVEL = PARMNUM_BASE_INFOLEVEL + SHARE_MAX_USES_PARMNUM;
  SHARE_FILE_SD_INFOLEVEL = PARMNUM_BASE_INFOLEVEL + SHARE_FILE_SD_PARMNUM;

  SHI1_NUM_ELEMENTS = 4;
  SHI2_NUM_ELEMENTS = 10;

  STYPE_DISKTREE = 0;
  STYPE_PRINTQ = 1;
  STYPE_DEVICE = 2;
  STYPE_IPC = 3;

  STYPE_MASK = $000000FF;

  STYPE_RESERVED1 = $01000000;
  STYPE_RESERVED2 = $02000000;
  STYPE_RESERVED3 = $04000000;
  STYPE_RESERVED4 = $08000000;
  STYPE_RESERVED5 = $00100000;
  STYPE_RESERVED_ALL = $3FFFFF00;

  STYPE_TEMPORARY = $40000000;
  STYPE_SPECIAL = DWORD($80000000);

  SHI_USES_UNLIMITED = DWORD($FFFFFFFF);

  SHI1005_FLAGS_DFS = $0001;
  SHI1005_FLAGS_DFS_ROOT = $0002;

  CSC_MASK_EXT = $2030;
  CSC_MASK = $0030;

  CSC_CACHE_MANUAL_REINT = $0000;
  CSC_CACHE_AUTO_REINT = $0010;
  CSC_CACHE_VDO = $0020;
  CSC_CACHE_NONE = $0030;

  SHI1005_FLAGS_RESTRICT_EXCLUSIVE_OPENS = $000100;
  SHI1005_FLAGS_FORCE_SHARED_DELETE = $000200;
  SHI1005_FLAGS_ALLOW_NAMESPACE_CACHING = $000400;
  SHI1005_FLAGS_ACCESS_BASED_DIRECTORY_ENUM = $000800;
  SHI1005_FLAGS_FORCE_LEVELII_OPLOCK = $001000;
  SHI1005_FLAGS_ENABLE_HASH = $002000;
  SHI1005_FLAGS_ENABLE_CA = $004000;
  SHI1005_FLAGS_ENCRYPT_DATA = $008000;
  SHI1005_FLAGS_RESERVED = $010000;
  SHI1005_FLAGS_DISABLE_CLIENT_BUFFERING = $020000;
  SHI1005_FLAGS_IDENTITY_REMOTING = $040000;
  SHI1005_FLAGS_CLUSTER_MANAGED = $080000;
  SHI1005_FLAGS_COMPRESS_DATA = $100000;
  SHI1005_FLAGS_ISOLATED_TRANSPORT = $200000;
  SHI1005_FLAGS_DISABLE_DIRECTORY_HANDLE_LEASING = $400000;

  SHI1005_FLAGS_DISABLE_CLIENT_METADATA_CACHING = $800000;

  SHI1005_VALID_FLAGS_SET = CSC_MASK or
    SHI1005_FLAGS_RESTRICT_EXCLUSIVE_OPENS or
    SHI1005_FLAGS_FORCE_SHARED_DELETE or
    SHI1005_FLAGS_ALLOW_NAMESPACE_CACHING or
    SHI1005_FLAGS_ACCESS_BASED_DIRECTORY_ENUM or
    SHI1005_FLAGS_FORCE_LEVELII_OPLOCK or
    SHI1005_FLAGS_ENABLE_HASH or
    SHI1005_FLAGS_ENABLE_CA or
    SHI1005_FLAGS_ENCRYPT_DATA or
    SHI1005_FLAGS_DISABLE_CLIENT_BUFFERING or
    SHI1005_FLAGS_IDENTITY_REMOTING or
    SHI1005_FLAGS_CLUSTER_MANAGED or
    SHI1005_FLAGS_RESERVED or
    SHI1005_FLAGS_COMPRESS_DATA or
    SHI1005_FLAGS_ISOLATED_TRANSPORT or
    SHI1005_FLAGS_DISABLE_DIRECTORY_HANDLE_LEASING or
    SHI1005_FLAGS_DISABLE_CLIENT_METADATA_CACHING;

  //
  // SESSION API
  //

  //
  // Function Prototypes Session
  //

function NetSessionEnum(servername: LMSTR;
                        UncClientName: LMSTR;
                        username: LMSTR;
                        level: DWORD;
                        var bufptr: LPBYTE;
                        prefmaxlen: DWORD;
                        entriesread: LPDWORD;
                        totalentries: LPDWORD;
                        resume_handle: LPDWORD): NET_API_STATUS; stdcall;

function NetSessionDel(servername: LMSTR;
                       UncClientName: LMSTR;
                       username: LMSTR): NET_API_STATUS; stdcall;

function NetSessionGetInfo(servername: LMSTR;
                           UncClientName: LMSTR;
                           username: LMSTR;
                           level: DWORD;
                           var bufptr: LPBYTE): NET_API_STATUS; stdcall;

//
// Data Structures - Session
//

type

  _SESSION_INFO_0 = record
    sesi0_cname: LMSTR;              // client name (no backslashes)
  end;
  SESSION_INFO_0 = _SESSION_INFO_0;
  PSESSION_INFO_0 = ^SESSION_INFO_0;
  LPSESSION_INFO_0 = ^SESSION_INFO_0;

  _SESSION_INFO_1 = record
    sesi1_cname: LMSTR;              // client name (no backslashes)
    sesi1_username: LMSTR;
    sesi1_num_opens: DWORD;
    sesi1_time: DWORD;
    sesi1_idle_time: DWORD;
    sesi1_user_flags: DWORD;
  end;
  SESSION_INFO_1 = _SESSION_INFO_1;
  PSESSION_INFO_1 = ^SESSION_INFO_1;
  LPSESSION_INFO_1 = ^SESSION_INFO_1;

  _SESSION_INFO_2 = record
    sesi2_cname: LMSTR;              // client name (no backslashes)
    sesi2_username: LMSTR;
    sesi2_num_opens: DWORD;
    sesi2_time: DWORD;
    sesi2_idle_time: DWORD;
    sesi2_user_flags: DWORD;
    sesi2_cltype_name: LMSTR;
  end;
  SESSION_INFO_2 = _SESSION_INFO_2;
  PSESSION_INFO_2 = ^SESSION_INFO_2;
  LPSESSION_INFO_2 = ^SESSION_INFO_2;

  _SESSION_INFO_10 = record
    sesi10_cname: LMSTR;             // client name (no backslashes)
    sesi10_username: LMSTR;
    sesi10_time: DWORD;
    sesi10_idle_time: DWORD;
  end;
  SESSION_INFO_10 = _SESSION_INFO_10;
  PSESSION_INFO_10 = ^SESSION_INFO_10;
  LPSESSION_INFO_10 = ^SESSION_INFO_10;

  _SESSION_INFO_502 = record
    sesi502_cname: LMSTR;             // client name (no backslashes)
    sesi502_username: LMSTR;
    sesi502_num_opens: DWORD;
    sesi502_time: DWORD;
    sesi502_idle_time: DWORD;
    sesi502_user_flags: DWORD;
    sesi502_cltype_name: LMSTR;
    sesi502_transport: LMSTR;
  end;
  SESSION_INFO_502 = _SESSION_INFO_502;
  PSESSION_INFO_502 = ^SESSION_INFO_502;
  LPSESSION_INFO_502 = ^SESSION_INFO_502;

  //
  // Special Values and Constants - Session
  //

const

  SESS_GUEST = $00000001;
  SESS_NOENCRYPTION = $00000002;

  SESI1_NUM_ELEMENTS = 8;
  SESI2_NUM_ELEMENTS = 9;

  //
  // CONNECTION API
  //

  //
  // Function Prototypes - CONNECTION
  //

function NetConnectionEnum(
  servername: LMSTR;
                           qualifier: LMSTR;
                           level: DWORD;
                           var bufptr: LPBYTE;
                           prefmaxlen: DWORD;
                           entriesread: LPDWORD;
                           totalentries: LPDWORD;
                           resume_handle: LPDWORD
  ): NET_API_STATUS; stdcall;

//
// Data Structures - CONNECTION
//

type

  _CONNECTION_INFO_0 = record
    coni0_id: DWORD;
  end;
  CONNECTION_INFO_0 = _CONNECTION_INFO_0;
  PCONNECTION_INFO_0 = ^CONNECTION_INFO_0;
  LPCONNECTION_INFO_0 = ^CONNECTION_INFO_0;

  _CONNECTION_INFO_1 = record
    coni1_id: DWORD;
    coni1_type: DWORD;
    coni1_num_opens: DWORD;
    coni1_num_users: DWORD;
    coni1_time: DWORD;
    coni1_username: LMSTR;
    coni1_netname: LMSTR;
  end;
  CONNECTION_INFO_1 = _CONNECTION_INFO_1;
  PCONNECTION_INFO_1 = ^CONNECTION_INFO_1;
  LPCONNECTION_INFO_1 = ^CONNECTION_INFO_1;

  //
  // FILE API
  //

  //
  // Function Prototypes - FILE
  //

function NetFileClose(
  servername: LMSTR;
                      fileid: DWORD
  ): NET_API_STATUS; stdcall;

function NetFileEnum(
  servername: LMSTR;
                     basepath: LMSTR;
                     username: LMSTR;
                     level: DWORD;
                     var bufptr: LPBYTE;
                     prefmaxlen: DWORD;
                     entriesread: LPDWORD;
                     totalentries: LPDWORD;
                     resume_handle: PDWORD_PTR
  ): NET_API_STATUS; stdcall;

function NetFileGetInfo(
  servername: LMSTR;
                        fileid: DWORD;
                        level: DWORD;
                        var bufptr: LPBYTE
  ): NET_API_STATUS; stdcall;

//
// Data Structures - File
//

//  File APIs are available at information levels 2 & 3 only. Levels 0 &
//  1 are not supported.
//

type
  _FILE_INFO_2 = record
    fi2_id: DWORD;
  end;
  FILE_INFO_2 = _FILE_INFO_2;
  PFILE_INFO_2 = ^FILE_INFO_2;
  LPFILE_INFO_2 = ^FILE_INFO_2;

  _FILE_INFO_3 = record
    fi3_id: DWORD;
    fi3_permissions: DWORD;
    fi3_num_locks: DWORD;
    fi3_pathname: LMSTR;
    fi3_username: LMSTR;
  end;
  FILE_INFO_3 = _FILE_INFO_3;
  PFILE_INFO_3 = ^FILE_INFO_3;
  LPFILE_INFO_3 = ^FILE_INFO_3;

  //
  // Special Values and Constants - File
  //

const
  PERM_FILE_READ = $1;
  PERM_FILE_WRITE = $2;
  PERM_FILE_CREATE = $4;


  // Additional prototypes for ALL interfaces

  // End of additional prototypes

implementation

// Implement additional prototypes here.

const
  netapi32 = 'netapi32.dll';


function NetShareAdd; external netapi32 name 'NetShareAdd';
function NetShareEnum; external netapi32 name 'NetShareEnum';
function NetShareEnumSticky; external netapi32 name 'NetShareEnumSticky';
function NetShareGetInfo; external netapi32 name 'NetShareGetInfo';
function NetShareSetInfo; external netapi32 name 'NetShareSetInfo';
function NetShareDel; external netapi32 name 'NetShareDel';
function NetShareDelSticky; external netapi32 name 'NetShareDelSticky';
function NetShareCheck; external netapi32 name 'NetShareCheck';
function NetShareDelEx; external netapi32 name 'NetShareDelEx';
function NetServerAliasAdd; external netapi32 name 'NetServerAliasAdd';
function NetServerAliasDel; external netapi32 name 'NetServerAliasDel';
function NetServerAliasEnum; external netapi32 name 'NetServerAliasEnum';
function NetSessionEnum; external netapi32 name 'NetSessionEnum';
function NetSessionDel; external netapi32 name 'NetSessionDel';
function NetSessionGetInfo; external netapi32 name 'NetSessionGetInfo';
function NetConnectionEnum; external netapi32 name 'NetConnectionEnum';
function NetFileClose; external netapi32 name 'NetFileClose';
function NetFileEnum; external netapi32 name 'NetFileEnum';
function NetFileGetInfo; external netapi32 name 'NetFileGetInfo';

end.
