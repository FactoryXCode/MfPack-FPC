// FactoryX
//
// Copyright: © FactoryX. All rights reserved.
//
// Project: MfPack - FPC/Lazarus port
// Project location: https://sourceforge.net/projects/MfPack
//                   https://github.com/FactoryXCode/MfPack
// Module: WinApi.ComCat.pas
// Kind: Free Pascal unit (Lazarus compatible)
// Release date: 27-06-2012
// Language: ENU
//
// Upstream revision: 4.1.0
// Description: Requires Windows Vista or later.
//
// Organisation: FactoryX
// Initiator(s): Tony (maXcomX), Peter (OzShips)
// Contributor(s): Tony Kalf (maXcomX), Carmen (carmenh)
//
//------------------------------------------------------------------------------
// CHANGE LOG
// Date       Person              Reason
// ---------- ------------------- ----------------------------------------------
// 15/11/2026 All                 Eels release  SDK 10.0.28000.2705 (Windows 11)
//------------------------------------------------------------------------------
//
// Remarks: Requires Windows Vista or later.
//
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
// Source: comcat.h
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
unit WinApi.ComCat;

{$I MfPack.Fpc.inc}

interface

uses

  {WinApi}
  Windows,
  WinApi.WinApiTypes,
  WinApi.ComBaseApi,
  {System}
  SysUtils;

const
  CATDESC_MAX = 128;

type
  CATID = TGUID;
  PCATID = ^CATID;

  REFCATID = PGUID;

const
  CATID_NULL: TGUID = '{00000000-0000-0000-0000-000000000000}';

type
  IEnumGUID = interface;
  IEnumCATEGORYINFO = interface;
  ICatRegister = interface;
  ICatInformation = interface;

  LPENUMGUID = IEnumGUID;
  IEnumCLSID = IEnumGUID;
  LPENUMCLSID = IEnumGUID;
  IEnumCATID = IEnumGUID;

  LPENUMCATEGORYINFO = IEnumCATEGORYINFO;
  LPCATREGISTER = ICatRegister;
  LPCATINFORMATION = ICatInformation;

  PCATEGORYINFO = ^CATEGORYINFO;
  LPCATEGORYINFO = PCATEGORYINFO;
  tagCATEGORYINFO = record
    catid: CATID;
    lcid: LCID;
    szDescription: array[0..CATDESC_MAX - 1] of OLECHAR;
  end;
  CATEGORYINFO = tagCATEGORYINFO;



  // Interface IEnumGUID
  // ===================
  //
  IEnumGUID = interface(IUnknown)
    ['{0002E000-0000-0000-C000-000000000046}']

    function Next(celt: ULONG;
                  rgelt: PGUID;
                  pceltFetched: PULONG): HRESULT; stdcall;

    function Skip(celt: ULONG): HRESULT; stdcall;

    function Reset(): HRESULT; stdcall;

    function Clone(out ppenum: IEnumGUID): HRESULT; stdcall;
  end;

  IID_IEnumGUID = IEnumGUID;



  // Interface IEnumCATEGORYINFO
  // ===========================
  //
  IEnumCATEGORYINFO = interface(IUnknown)
    ['{0002E011-0000-0000-C000-000000000046}']

    function Next(celt: ULONG;
                  rgelt: PCATEGORYINFO;
                  pceltFetched: PULONG): HRESULT; stdcall;

    function Skip(celt: ULONG): HRESULT; stdcall;

    function Reset(): HRESULT; stdcall;

    function Clone(out ppenum: IEnumCATEGORYINFO): HRESULT; stdcall;
  end;

  IID_IEnumCATEGORYINFO = IEnumCATEGORYINFO;



  // Interface ICatRegister
  // ======================
  //
  ICatRegister = interface(IUnknown)
    ['{0002E012-0000-0000-C000-000000000046}']

    function RegisterCategories(cCategories: ULONG;
                                rgCategoryInfo: PCATEGORYINFO): HRESULT; stdcall;

    function UnRegisterCategories(cCategories: ULONG;
                                  rgcatid: PCATID): HRESULT; stdcall;

    function RegisterClassImplCategories(const rclsid: TGUID;
                                         cCategories: ULONG;
                                         rgcatid: PCATID): HRESULT; stdcall;

    function UnRegisterClassImplCategories(const rclsid: TGUID;
                                           cCategories: ULONG;
                                           rgcatid: PCATID): HRESULT; stdcall;

    function RegisterClassReqCategories(const rclsid: TGUID;
                                        cCategories: ULONG;
                                        rgcatid: PCATID): HRESULT; stdcall;

    function UnRegisterClassReqCategories(const rclsid: TGUID;
                                          cCategories: ULONG;
                                          rgcatid: PCATID): HRESULT; stdcall;
  end;

  IID_ICatRegister = ICatRegister;



  // Interface ICatInformation
  // =========================
  //
  ICatInformation = interface(IUnknown)
    ['{0002E013-0000-0000-C000-000000000046}']

    function EnumCategories(lcid: LCID;
                            out ppenumCategoryInfo: IEnumCATEGORYINFO): HRESULT; stdcall;

    function GetCategoryDesc(const rcatid: TGUID;
                             lcid: LCID;
                             out pszDesc: LPWSTR): HRESULT; stdcall;

    function EnumClassesOfCategories(cImplemented: ULONG;
                                     rgcatidImpl: PCATID;
                                     cRequired: ULONG;
                                     rgcatidReq: PCATID;
                                     out ppenumClsid: IEnumGUID): HRESULT; stdcall;

    function IsClassOfCategories(const rclsid: TGUID;
                                 cImplemented: ULONG;
                                 rgcatidImpl: PCATID;
                                 cRequired: ULONG;
                                 rgcatidReq: PCATID): HRESULT; stdcall;

    function EnumImplCategoriesOfClass(const rclsid: TGUID;
                                       out ppenumCatid: IEnumGUID): HRESULT; stdcall;

    function EnumReqCategoriesOfClass(const rclsid: TGUID;
                                      out ppenumCatid: IEnumGUID): HRESULT; stdcall;
  end;

  IID_ICatInformation = ICatInformation;

function IsEqualCATID(const rcatid1: CATID;
                      const rcatid2: CATID): BOOL; inline;

const
  CLSID_StdComponentCategoriesMgr: TGUID = '{0002E005-0000-0000-C000-000000000046}';

  CATID_Insertable: TGUID = '{40FC6ED3-2438-11CF-A3DB-080036F12502}';
  CATID_Control: TGUID = '{40FC6ED4-2438-11CF-A3DB-080036F12502}';
  CATID_Programmable: TGUID = '{40FC6ED5-2438-11CF-A3DB-080036F12502}';
  CATID_IsShortcut: TGUID = '{40FC6ED6-2438-11CF-A3DB-080036F12502}';
  CATID_NeverShowExt: TGUID = '{40FC6ED7-2438-11CF-A3DB-080036F12502}';
  CATID_DocObject: TGUID = '{40FC6ED8-2438-11CF-A3DB-080036F12502}';
  CATID_Printable: TGUID = '{40FC6ED9-2438-11CF-A3DB-080036F12502}';
  CATID_RequiresDataPathHost: TGUID = '{0DE86A50-2BAA-11CF-A229-00AA003D7352}';
  CATID_PersistsToMoniker: TGUID = '{0DE86A51-2BAA-11CF-A229-00AA003D7352}';
  CATID_PersistsToStorage: TGUID = '{0DE86A52-2BAA-11CF-A229-00AA003D7352}';
  CATID_PersistsToStreamInit: TGUID = '{0DE86A53-2BAA-11CF-A229-00AA003D7352}';
  CATID_PersistsToStream: TGUID = '{0DE86A54-2BAA-11CF-A229-00AA003D7352}';
  CATID_PersistsToMemory: TGUID = '{0DE86A55-2BAA-11CF-A229-00AA003D7352}';
  CATID_PersistsToFile: TGUID = '{0DE86A56-2BAA-11CF-A229-00AA003D7352}';
  CATID_PersistsToPropertyBag: TGUID = '{0DE86A57-2BAA-11CF-A229-00AA003D7352}';
  CATID_InternetAware: TGUID = '{0DE86A58-2BAA-11CF-A229-00AA003D7352}';
  CATID_DesignTimeUIActivatableControl: TGUID = '{F2BB56D1-DB07-11D1-AA6B-006097DB9539}';

implementation


function IsEqualCATID(const rcatid1: CATID;
                      const rcatid2: CATID): BOOL;

begin

  Result := IsEqualGUID(rcatid1,
                        rcatid2);
end;

end.
