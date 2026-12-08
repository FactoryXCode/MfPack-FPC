// FactoryX
//
// Copyright: © FactoryX. All rights reserved.
//
// Project: MfPack - FPC/Lazarus port
// Project location: https://sourceforge.net/projects/MFPack
//                   https://github.com/FactoryXCode/MfPack
// Module: WinApi.MediaFoundationApi.OpmApi.pas
// Kind: Free Pascal unit (Lazarus compatible)
// Release date: 23-07-2012
// Language: ENU
//
// Upstream revision: 4.1.0
// Description: -
//
// Organisation: FactoryX
// Initiator(s): Tony (maXcomX), Peter (OzShips)
// Contributor(s): Tony Kalf (maXcomX), Peter Larson (ozships)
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
// Source: opmapi.h
//
// Copyright (c) Microsoft Corporation. All rights reserved.
//==============================================================================
//
// FPC port updated: 2026-11-16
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
unit WinApi.MediaFoundationApi.OpmApi;

{$I MfPack.Fpc.inc}


interface

uses
  {WinApi}
  Windows,
  WinApi.WinApiTypes,
  {DirectX (Clootie)}
  WinApi.DirectX.D3D9, {Use WinApi, MfPack or Clootie Dx}
  WinApi.DirectX.DxVa2Api;

  {$PACKENUM 4}

  {$IFDEF WIN32}
    {$ALIGN 1}
  {$ELSE}
  {$ALIGN 8}
  // Win64
  {$ENDIF}

  {$I 'WinApiTypes.inc'}

  //==============================================================================
  // Description:
  //
  //  OPM Information GUIDs. These GUIDs are used by IOPMVideoOutput.GetInformation()
  //==============================================================================

const

  OPM_GET_CURRENT_HDCP_SRM_VERSION: TGUID = '{99c5ceff-5f1d-4879-81c1-c52443c9482b}';
  // Description:
  //
  //  OPM Information GUIDs.  These GUIDs are used by
  //  IOPMVideoOutput.COPPCompatibleGetInformation().
  //
  OPM_GET_CONNECTED_HDCP_DEVICE_INFORMATION: TGUID = '{0db59d74-a992-492e-a0bd-c23fda564e00}';
  OPM_GET_ACP_AND_CGMSA_SIGNALING: TGUID = '{6629a591-3b79-4cf3-924a-11e8e7811671}';
  // Description:
  //
  //  OPM Information GUIDs.  These GUIDs are used by IOPMVideoOutput.GetInformation()
  //  and IOPMVideoOutput.COPPCompatibleGetInformation().
  //
  OPM_GET_CONNECTOR_TYPE: TGUID = '{81d0bfd5-6afe-48c2-99c0-95a08f97c5da}';
  OPM_GET_SUPPORTED_PROTECTION_TYPES: TGUID = '{38f2a801-9a6c-48bb-9107-b6696e6f1797}';
  OPM_GET_VIRTUAL_PROTECTION_LEVEL: TGUID = '{b2075857-3eda-4d5d-88db-748f8c1a0549}';
  OPM_GET_ACTUAL_PROTECTION_LEVEL: TGUID = '{1957210a-7766-452a-b99a-d27aed54f03a}';
  OPM_GET_ACTUAL_OUTPUT_FORMAT: TGUID = '{d7bf1ba3-ad13-4f8e-af98-0dcb3ca204cc}';
  OPM_GET_ADAPTER_BUS_TYPE: TGUID = '{c6f4d673-6174-4184-8e35-f6db5200bcba}';
  OPM_GET_OUTPUT_ID: TGUID = '{72cb6df3-244f-40ce-b09e-20506af6302f}';
  OPM_GET_DVI_CHARACTERISTICS: TGUID = '{a470b3bb-5dd7-4172-839c-3d3776e0ebf5}';
  OPM_GET_CODEC_INFO: TGUID = '{4f374491-8f5f-4445-9dba-95588f6b58b4}';
  OPM_GET_OUTPUT_HARDWARE_PROTECTION_SUPPORT: TGUID = '{3b129589-2af8-4ef0-96a2-704a845a218e}';
  // Description:
  //
  //  OPM Configuration GUIDs.  These GUIDs are used by IOPMVideoOutput.Configure().
  //
  OPM_SET_PROTECTION_LEVEL: TGUID = '{9bb9327c-4eb5-4727-9f00-b42b0919c0da}';
  OPM_SET_ACP_AND_CGMSA_SIGNALING: TGUID = '{09a631a5-d684-4c60-8e4d-d3bb0f0be3ee}';
  OPM_SET_HDCP_SRM: TGUID = '{8b5ef5d1-c30d-44ff-84a5-ea71dce78f13}';
  OPM_SET_PROTECTION_LEVEL_ACCORDING_TO_CSS_DVD: TGUID = '{39ce333e-4cc0-44ae-bfcc-da50b5f82e72}';

  // Description:
  //
  //  Constants used by the OPM API
  //

  OPM_OMAC_SIZE = 16;
  OPM_128_BIT_RANDOM_NUMBER_SIZE = 16;
  OPM_ENCRYPTED_INITIALIZATION_PARAMETERS_SIZE = 256;
  OPM_CONFIGURE_SETTING_DATA_SIZE = 4056;
  OPM_GET_INFORMATION_PARAMETERS_SIZE = 4056;
  OPM_REQUESTED_INFORMATION_SIZE = 4076;
  OPM_HDCP_KEY_SELECTION_VECTOR_SIZE = 5;
  OPM_PROTECTION_TYPE_SIZE = 4;
  OPM_BUS_TYPE_MASK = $FFFF;
  OPM_BUS_IMPLEMENTATION_MODIFIER_MASK = $7FFF;


type

  // Description:
  //
  //  Enumerations used by OPMGetVideoOutputFromHMONITOR() and
  //  OPMGetVideoOutputFromIDirect3DDevice9Object().
  //
  POPM_VIDEO_OUTPUT_SEMANTICS = ^OPM_VIDEO_OUTPUT_SEMANTICS;
  _OPM_VIDEO_OUTPUT_SEMANTICS = (OPM_VOS_COPP_SEMANTICS = 0,
                                 OPM_VOS_OPM_SEMANTICS = 1,
                                 OPM_VOS_OPM_INDIRECT_DISPLAY = 2
    );
  OPM_VIDEO_OUTPUT_SEMANTICS = _OPM_VIDEO_OUTPUT_SEMANTICS;


  // Description:
  //
  //  Enumerations used by IOPMVideoOutput.COPPCompatibleGetInformation()
  //

const

  OPM_HDCP_FLAG_NONE = 0;
  OPM_HDCP_FLAG_REPEATER = $1;

  // Description:
  //
  //  Enumerations used by IOPMVideoOutput.GetInformation() and
  //  IOPMVideoOutput.COPPCompatibleGetInformation()
  //
  OPM_STATUS_NORMAL = 0;
  OPM_STATUS_LINK_LOST = $01;
  OPM_STATUS_RENEGOTIATION_REQUIRED = $02;
  OPM_STATUS_TAMPERING_DETECTED = $04;
  OPM_STATUS_REVOKED_HDCP_DEVICE_ATTACHED = $08;


  OPM_CONNECTOR_TYPE_OTHER = Integer(-1);
  OPM_CONNECTOR_TYPE_VGA = Integer(0);
  OPM_CONNECTOR_TYPE_SVIDEO = Integer(1);
  OPM_CONNECTOR_TYPE_COMPOSITE_VIDEO = Integer(2);
  OPM_CONNECTOR_TYPE_COMPONENT_VIDEO = Integer(3);
  OPM_CONNECTOR_TYPE_DVI = Integer(4);
  OPM_CONNECTOR_TYPE_HDMI = Integer(5);
  OPM_CONNECTOR_TYPE_LVDS = Integer(6);
  OPM_CONNECTOR_TYPE_D_JPN = Integer(8);
  OPM_CONNECTOR_TYPE_SDI = Integer(9);
  OPM_CONNECTOR_TYPE_DISPLAYPORT_EXTERNAL = Integer(10);
  OPM_CONNECTOR_TYPE_DISPLAYPORT_EMBEDDED = Integer(11);
  OPM_CONNECTOR_TYPE_UDI_EXTERNAL = Integer(12);
  OPM_CONNECTOR_TYPE_UDI_EMBEDDED = Integer(13);
  OPM_CONNECTOR_TYPE_RESERVED = Integer(14);
  OPM_CONNECTOR_TYPE_MIRACAST = Integer(15);
  OPM_CONNECTOR_TYPE_TRANSPORT_AGNOSTIC_DIGITAL_MODE_A = Integer(16);
  OPM_CONNECTOR_TYPE_TRANSPORT_AGNOSTIC_DIGITAL_MODE_B = Integer(17);
  OPM_COPP_COMPATIBLE_CONNECTOR_TYPE_INTERNAL = Integer($80000000); // -1 to keep within delphi limits

  OPM_DVI_CHARACTERISTIC_1_0 = 1;
  OPM_DVI_CHARACTERISTIC_1_1_OR_ABOVE = 2;

  // NUAE stands for Non-User Accessible Enclosure

  OPM_BUS_TYPE_OTHER = Integer(0);
  OPM_BUS_TYPE_PCI = Integer($1);
  OPM_BUS_TYPE_PCIX = Integer($2);
  OPM_BUS_TYPE_PCIEXPRESS = Integer($3);
  OPM_BUS_TYPE_AGP = Integer($4);
  OPM_BUS_IMPLEMENTATION_MODIFIER_INSIDE_OF_CHIPSET = Integer($10000);
  OPM_BUS_IMPLEMENTATION_MODIFIER_TRACKS_ON_MOTHER_BOARD_TO_CHIP = Integer($20000);
  OPM_BUS_IMPLEMENTATION_MODIFIER_TRACKS_ON_MOTHER_BOARD_TO_SOCKET = Integer($30000);
  OPM_BUS_IMPLEMENTATION_MODIFIER_DAUGHTER_BOARD_CONNECTOR = Integer($40000);
  OPM_BUS_IMPLEMENTATION_MODIFIER_DAUGHTER_BOARD_CONNECTOR_INSIDE_OF_NUAE = Integer($50000);
  OPM_BUS_IMPLEMENTATION_MODIFIER_NON_STANDARD = Integer($80000000);
  OPM_COPP_COMPATIBLE_BUS_TYPE_INTEGRATED = Integer($80000000);

type
  // Description:
  //
  //  Enumerations used by IOPMVideoOutput.COPPCompatibleGetInformation(),
  //  IOPMVideoOutput.GetInformation() and IOPMVideoOutput.Configure().
  //
  POpmDpcpProtectionLevel = ^TOpmDpcpProtectionLevel;
  POPM_DPCP_PROTECTION_LEVEL = ^OPM_DPCP_PROTECTION_LEVEL;
  _OPM_DPCP_PROTECTION_LEVEL = ULONG;
  OPM_DPCP_PROTECTION_LEVEL = _OPM_DPCP_PROTECTION_LEVEL;
  TOpmDpcpProtectionLevel = _OPM_DPCP_PROTECTION_LEVEL;
const
  OPM_DPCP_OFF = ULONG(0);
  OPM_DPCP_ON = ULONG(1);
  //OPM_DPCP_FORCE_ULONG = $7FFFFFFF;

type
  POPM_HDCP_PROTECTION_LEVEL = ^OPM_HDCP_PROTECTION_LEVEL;
  _OPM_HDCP_PROTECTION_LEVEL = ULONG;
  OPM_HDCP_PROTECTION_LEVEL = _OPM_HDCP_PROTECTION_LEVEL;
const
  OPM_HDCP_OFF = ULONG(0);
  OPM_HDCP_ON = ULONG(1);
  //OPM_HDCP_FORCE_ULONG = $7FFFFFFF;


const

  OPM_CGMSA_OFF = 0;
  OPM_CGMSA_COPY_FREELY = $1;
  OPM_CGMSA_COPY_NO_MORE = $2;
  OPM_CGMSA_COPY_ONE_GENERATION = $3;
  OPM_CGMSA_COPY_NEVER = $4;
  OPM_CGMSA_REDISTRIBUTION_CONTROL_REQUIRED = $8;

type
  POPM_ACP_PROTECTION_LEVEL = ^OPM_ACP_PROTECTION_LEVEL;
  _OPM_ACP_PROTECTION_LEVEL = ULONG;
  OPM_ACP_PROTECTION_LEVEL = _OPM_ACP_PROTECTION_LEVEL;
const
  OPM_ACP_OFF = OPM_ACP_PROTECTION_LEVEL(0);
  OPM_ACP_LEVEL_ONE = OPM_ACP_PROTECTION_LEVEL(1);
  OPM_ACP_LEVEL_TWO = OPM_ACP_PROTECTION_LEVEL(2);
  OPM_ACP_LEVEL_THREE = OPM_ACP_PROTECTION_LEVEL(3);
  //OPM_ACP_FORCE_ULONG = $7FFFFFFF);


const

  OPM_PROTECTION_TYPE_OTHER = Integer($80000000);
  OPM_PROTECTION_TYPE_NONE = Integer(0);
  OPM_PROTECTION_TYPE_COPP_COMPATIBLE_HDCP = Integer($1);
  OPM_PROTECTION_TYPE_ACP = Integer($2);
  OPM_PROTECTION_TYPE_CGMSA = Integer($4);
  OPM_PROTECTION_TYPE_HDCP = Integer($8);
  OPM_PROTECTION_TYPE_DPCP = Integer($10);
  OPM_PROTECTION_TYPE_TYPE_ENFORCEMENT_HDCP = Integer($20);


  OPM_PROTECTION_STANDARD_OTHER = Integer($80000000);
  OPM_PROTECTION_STANDARD_NONE = Integer(0);
  OPM_PROTECTION_STANDARD_IEC61880_525I = Integer($1);
  OPM_PROTECTION_STANDARD_IEC61880_2_525I = Integer($2);
  OPM_PROTECTION_STANDARD_IEC62375_625P = Integer($4);
  OPM_PROTECTION_STANDARD_EIA608B_525 = Integer($8);
  OPM_PROTECTION_STANDARD_EN300294_625I = Integer($10);
  OPM_PROTECTION_STANDARD_CEA805A_TYPEA_525P = Integer($20);
  OPM_PROTECTION_STANDARD_CEA805A_TYPEA_750P = Integer($40);
  OPM_PROTECTION_STANDARD_CEA805A_TYPEA_1125I = Integer($80);
  OPM_PROTECTION_STANDARD_CEA805A_TYPEB_525P = Integer($100);
  OPM_PROTECTION_STANDARD_CEA805A_TYPEB_750P = Integer($200);
  OPM_PROTECTION_STANDARD_CEA805A_TYPEB_1125I = Integer($400);
  OPM_PROTECTION_STANDARD_ARIBTRB15_525I = Integer($800);
  OPM_PROTECTION_STANDARD_ARIBTRB15_525P = Integer($1000);
  OPM_PROTECTION_STANDARD_ARIBTRB15_750P = Integer($2000);
  OPM_PROTECTION_STANDARD_ARIBTRB15_1125I = Integer($4000);

type
  POPM_IMAGE_ASPECT_RATIO_EN300294 = ^OPM_IMAGE_ASPECT_RATIO_EN300294;
  _OPM_IMAGE_ASPECT_RATIO_EN300294 = ULONG;
  OPM_IMAGE_ASPECT_RATIO_EN300294 = _OPM_IMAGE_ASPECT_RATIO_EN300294;
const
  OPM_ASPECT_RATIO_EN300294_FULL_FORMAT_4_BY_3 = OPM_IMAGE_ASPECT_RATIO_EN300294(0);
  OPM_ASPECT_RATIO_EN300294_BOX_14_BY_9_CENTER = OPM_IMAGE_ASPECT_RATIO_EN300294(1);
  OPM_ASPECT_RATIO_EN300294_BOX_14_BY_9_TOP = OPM_IMAGE_ASPECT_RATIO_EN300294(2);
  OPM_ASPECT_RATIO_EN300294_BOX_16_BY_9_CENTER = OPM_IMAGE_ASPECT_RATIO_EN300294(3);
  OPM_ASPECT_RATIO_EN300294_BOX_16_BY_9_TOP = OPM_IMAGE_ASPECT_RATIO_EN300294(4);
  OPM_ASPECT_RATIO_EN300294_BOX_GT_16_BY_9_CENTER = OPM_IMAGE_ASPECT_RATIO_EN300294(5);
  OPM_ASPECT_RATIO_EN300294_FULL_FORMAT_4_BY_3_PROTECTED_CENTER = OPM_IMAGE_ASPECT_RATIO_EN300294(6);
  OPM_ASPECT_RATIO_EN300294_FULL_FORMAT_16_BY_9_ANAMORPHIC = OPM_IMAGE_ASPECT_RATIO_EN300294(7);
  //OPM_ASPECT_RATIO_FORCE_ULONG                                  = $7FFFFFFF);

type
  // Description:
  //
  //  Structures used by several functions
  //

  {$ALIGN 1}
  // SDK pack(push, 1) for OPM records.
  POPM_RANDOM_NUMBER = ^OPM_RANDOM_NUMBER;

  _OPM_RANDOM_NUMBER = record
    abRandomNumber: array[0..15] of Byte;
  end;
  OPM_RANDOM_NUMBER = _OPM_RANDOM_NUMBER;


  POPM_OMAC = ^OPM_OMAC;

  _OPM_OMAC = record
    abOMAC: array[0..15] of Byte;
  end;
  OPM_OMAC = _OPM_OMAC;


  // Description:
  //
  //  Structures used by IOPMVideoOutput.FinishInitialization()
  //

  POPM_ENCRYPTED_INITIALIZATION_PARAMETERS = ^_OPM_ENCRYPTED_INITIALIZATION_PARAMETERS;

  _OPM_ENCRYPTED_INITIALIZATION_PARAMETERS = record
    abEncryptedInitializationParameters: array[0..255] of Byte;
  end;
  OPM_ENCRYPTED_INITIALIZATION_PARAMETERS = _OPM_ENCRYPTED_INITIALIZATION_PARAMETERS;

  // Description:
  //
  //  Structures used by IOPMVideoOutput.GetInformation()
  //
  POPM_GET_INFO_PARAMETERS = ^OPM_GET_INFO_PARAMETERS;

  _OPM_GET_INFO_PARAMETERS = record
    omac: OPM_OMAC;
    rnRandomNumber: OPM_RANDOM_NUMBER;
    guidInformation: TGUID;
    ulSequenceNumber: ULONG;
    cbParametersSize: ULONG;
    abParameters: array[0..4055] of Byte;
  end;
  OPM_GET_INFO_PARAMETERS = _OPM_GET_INFO_PARAMETERS;


  // Description:
  //
  //  Structures used by IOPMVideoOutput.COPPCompatibleGetInformation()
  //
  POPM_COPP_COMPATIBLE_GET_INFO_PARAMETERS = ^OPM_COPP_COMPATIBLE_GET_INFO_PARAMETERS;

  _OPM_COPP_COMPATIBLE_GET_INFO_PARAMETERS = record
    rnRandomNumber: OPM_RANDOM_NUMBER;
    guidInformation: TGUID;
    ulSequenceNumber: ULONG;
    cbParametersSize: ULONG;
    abParameters: array[0..4055] of Byte;
  end;
  OPM_COPP_COMPATIBLE_GET_INFO_PARAMETERS = _OPM_COPP_COMPATIBLE_GET_INFO_PARAMETERS;


  POPM_HDCP_KEY_SELECTION_VECTOR = ^OPM_HDCP_KEY_SELECTION_VECTOR;

  _OPM_HDCP_KEY_SELECTION_VECTOR = record
    abKeySelectionVector: array[0..4] of Byte;
  end;
  OPM_HDCP_KEY_SELECTION_VECTOR = _OPM_HDCP_KEY_SELECTION_VECTOR;


  POPM_CONNECTED_HDCP_DEVICE_INFORMATION = ^OPM_CONNECTED_HDCP_DEVICE_INFORMATION;

  _OPM_CONNECTED_HDCP_DEVICE_INFORMATION = record
    rnRandomNumber: OPM_RANDOM_NUMBER;
    ulStatusFlags: ULONG;
    ulHDCPFlags: ULONG;
    ksvB: OPM_HDCP_KEY_SELECTION_VECTOR;
    Reserved: array[0..10] of Byte;
    Reserved2: array[0..15] of Byte;
    Reserved3: array[0..15] of Byte;
  end;
  OPM_CONNECTED_HDCP_DEVICE_INFORMATION = _OPM_CONNECTED_HDCP_DEVICE_INFORMATION;

  // Description:
  //
  //  Structures used by IOPMVideoOutput.GetInformation() and
  //  IOPMVideoOutput.COPPCompatibleGetInformation()
  //
  POPM_REQUESTED_INFORMATION = ^OPM_REQUESTED_INFORMATION;

  _OPM_REQUESTED_INFORMATION = record
    omac: OPM_OMAC;
    cbRequestedInformationSize: ULONG;
    abRequestedInformation: array[0..4075] of Byte;
  end;
  OPM_REQUESTED_INFORMATION = _OPM_REQUESTED_INFORMATION;


  POPM_STANDARD_INFORMATION = ^OPM_STANDARD_INFORMATION;

  _OPM_STANDARD_INFORMATION = record
    rnRandomNumber: OPM_RANDOM_NUMBER;
    ulStatusFlags: ULONG;
    ulInformation: ULONG;
    ulReserved: ULONG;
    ulReserved2: ULONG;
  end;
  OPM_STANDARD_INFORMATION = _OPM_STANDARD_INFORMATION;

  {$IFNDEF DO_NOT_USE_DIRECTX_OR_DXVA2}
  POPM_ACTUAL_OUTPUT_FORMAT = ^OPM_ACTUAL_OUTPUT_FORMAT;

  _OPM_ACTUAL_OUTPUT_FORMAT = record
    rnRandomNumber: OPM_RANDOM_NUMBER;
    ulStatusFlags: ULONG;
    ulDisplayWidth: ULONG;
    ulDisplayHeight: ULONG;
    dsfSampleInterleaveFormat: DXVA2_SampleFormat;
    d3dFormat: D3DFORMAT;
    ulFrequencyNumerator: ULONG;
    ulFrequencyDenominator: ULONG;
  end;
  OPM_ACTUAL_OUTPUT_FORMAT = _OPM_ACTUAL_OUTPUT_FORMAT;
  {$ENDIF}
  // DO_NOT_USE_DIRECTX_OR_DXVA2


  POPM_ACP_AND_CGMSA_SIGNALING = ^OPM_ACP_AND_CGMSA_SIGNALING;

  _OPM_ACP_AND_CGMSA_SIGNALING = record
    rnRandomNumber: OPM_RANDOM_NUMBER;
    ulStatusFlags: ULONG;
    ulAvailableTVProtectionStandards: ULONG;
    ulActiveTVProtectionStandard: ULONG;
    ulReserved: ULONG;
    ulAspectRatioValidMask1: ULONG;
    ulAspectRatioData1: ULONG;
    ulAspectRatioValidMask2: ULONG;
    ulAspectRatioData2: ULONG;
    ulAspectRatioValidMask3: ULONG;
    ulAspectRatioData3: ULONG;
    ulReserved2: array[0..3] of ULONG;
    ulReserved3: array[0..3] of ULONG;
  end;
  OPM_ACP_AND_CGMSA_SIGNALING = _OPM_ACP_AND_CGMSA_SIGNALING;


  POPM_OUTPUT_ID_DATA = ^OPM_OUTPUT_ID_DATA;

  _OPM_OUTPUT_ID_DATA = record
    rnRandomNumber: OPM_RANDOM_NUMBER;
    ulStatusFlags: ULONG;
    OutputId: UINT64;
  end;
  OPM_OUTPUT_ID_DATA = _OPM_OUTPUT_ID_DATA;


  // Description:
  //
  //  Structures used by IOPMVideoOutput.GetInformation() and
  //  IOPMVideoOutput.COPPCompatibleGetInformation()
  //
  POPM_CONFIGURE_PARAMETERS = ^OPM_CONFIGURE_PARAMETERS;

  _OPM_CONFIGURE_PARAMETERS = record
    omac: OPM_OMAC;
    guidSetting: TGUID;
    ulSequenceNumber: ULONG;
    cbParametersSize: ULONG;
    abParameters: array[0..4055] of Byte;
  end;
  OPM_CONFIGURE_PARAMETERS = _OPM_CONFIGURE_PARAMETERS;


  POPM_SET_PROTECTION_LEVEL_PARAMETERS = ^OPM_SET_PROTECTION_LEVEL_PARAMETERS;

  _OPM_SET_PROTECTION_LEVEL_PARAMETERS = record
    ulProtectionType: ULONG;
    ulProtectionLevel: ULONG;
    Reserved: ULONG;
    Reserved2: ULONG;
  end;
  OPM_SET_PROTECTION_LEVEL_PARAMETERS = _OPM_SET_PROTECTION_LEVEL_PARAMETERS;


  POPM_SET_ACP_AND_CGMSA_SIGNALING_PARAMETERS = ^OPM_SET_ACP_AND_CGMSA_SIGNALING_PARAMETERS;

  _OPM_SET_ACP_AND_CGMSA_SIGNALING_PARAMETERS = record
    ulNewTVProtectionStandard: ULONG;
    ulAspectRatioChangeMask1: ULONG;
    ulAspectRatioData1: ULONG;
    ulAspectRatioChangeMask2: ULONG;
    ulAspectRatioData2: ULONG;
    ulAspectRatioChangeMask3: ULONG;
    ulAspectRatioData3: ULONG;
    ulReserved: array[0..3] of ULONG;
    ulReserved2: array[0..3] of ULONG;
    ulReserved3: ULONG;
  end;
  OPM_SET_ACP_AND_CGMSA_SIGNALING_PARAMETERS = _OPM_SET_ACP_AND_CGMSA_SIGNALING_PARAMETERS;


  POPM_SET_HDCP_SRM_PARAMETERS = ^OPM_SET_HDCP_SRM_PARAMETERS;

  _OPM_SET_HDCP_SRM_PARAMETERS = record
    ulSRMVersion: ULONG;
  end;
  OPM_SET_HDCP_SRM_PARAMETERS = _OPM_SET_HDCP_SRM_PARAMETERS;

  //  Description:
  //
  //  Input parameter for OPM_GET_CODEC_INFO GetInformation request
  //  This data is stored in the abParameters array of OPM_GET_INFO_PARAMETERS
  //
  POPM_GET_CODEC_INFO_PARAMETERS = ^OPM_GET_CODEC_INFO_PARAMETERS;

  _OPM_GET_CODEC_INFO_PARAMETERS = record
    cbVerifier: DWORD;
    Verifier: array[0..4051] of Byte;
  end;
  OPM_GET_CODEC_INFO_PARAMETERS = _OPM_GET_CODEC_INFO_PARAMETERS;

  //  Description:
  //
  //  Output information for OPM_GET_CODEC_INFO GetInformation request
  //  This data is returned in the abRequestedInformation array of
  //  OPM_REQUESTED_INFORMATION structure
  //
  POPM_GET_CODEC_INFO_INFORMATION = ^OPM_GET_CODEC_INFO_INFORMATION;

  _OPM_GET_CODEC_INFO_INFORMATION = record
    rnRandomNumber: OPM_RANDOM_NUMBER;
    Merit: DWORD;
  end;
  OPM_GET_CODEC_INFO_INFORMATION = _OPM_GET_CODEC_INFO_INFORMATION;


type

  // Interface IOPMVideoOutput
  // =========================
  // Description:
  //
  //  IOPMVideoOutput represents a virtualized video output. It is used to
  //  establish a protected communications channel with an output, get
  //  information from an output and configure an output.
  //
  {$IFDEF WIN32}
{$ALIGN 1}
{$ELSE}
{$ALIGN 8}
{$ENDIF}
  PIOPMVideoOutput = ^IOPMVideoOutput;
  IOPMVideoOutput = interface(IUnknown)
    ['{0A15159D-41C7-4456-93E1-284CD61D4E8D}']

    function StartInitialization(out prnRandomNumber: OPM_RANDOM_NUMBER;
                                 out ppbCertificate: PByte;
                                 out pulCertificateLength: ULONG): HResult; stdcall;

    function FinishInitialization(const pParameters: OPM_ENCRYPTED_INITIALIZATION_PARAMETERS): HResult; stdcall;

    function GetInformation(const pParameters: OPM_GET_INFO_PARAMETERS;
                            out pRequestedInformation: OPM_REQUESTED_INFORMATION): HResult; stdcall;

    function COPPCompatibleGetInformation(const pParameters: OPM_COPP_COMPATIBLE_GET_INFO_PARAMETERS;
                                          out pRequestedInformation: OPM_REQUESTED_INFORMATION): HResult; stdcall;

    function Configure(const pParameters: OPM_CONFIGURE_PARAMETERS;
                       ulAdditionalParametersSize: ULONG;
                       pbAdditionalParameters: PByte): HResult; stdcall;

  end;
  // IOPMVideoOutput
  IID_IOPMVideoOutput = IOPMVideoOutput;


  // Description:
  //
  //  Ks Property set to use with AVStram drivers
  // KSPROPSETID_OPMVideoOutput {06F414BB-F43A-4fe2-A566-774B4C81F0DB}
const
  STATIC_KSPROPSETID_OPMVideoOutput: TGUID = '{06f414bb-f43a-4fe2-a566-774b4c81f0db}';
  KSPROPSETID_OPMVideoOutput: TGUID = '{06F414BB-F43A-4fe2-A566-774B4C81F0DB}';


type

  PKSMETHOD_OPMVIDEOOUTPUT = ^KSMETHOD_OPMVIDEOOUTPUT;
  // Output is OPM_RANDOM_NUMBER followed by certifiate
  // Input OPM_ENCRYPTED_INITIALIZATION_PARAMETERS
  // Output OPM_STANDARD_INFORMATION
  // Input is OPM_GET_INFO_PARAMETERS, output is OPM_REQUESTED_INFORMATION
  // Use KsMethod - both input and output in the buffer (not after the KSMETHOD structure)
  cwKSMETHOD_OPMVIDEOOUTPUT = (KSMETHOD_OPMVIDEOOUTPUT_STARTINITIALIZATION = 0,
                               KSMETHOD_OPMVIDEOOUTPUT_FINISHINITIALIZATION = 1,
                               KSMETHOD_OPMVIDEOOUTPUT_GETINFORMATION = 2
    );
  KSMETHOD_OPMVIDEOOUTPUT = cwKSMETHOD_OPMVIDEOOUTPUT;


  // Description:
  //
  //  These functions create IOPMVideoOutput objects.
  //

// public
function OPMGetVideoOutputsFromHMONITOR(hMonitor: HMONITOR;
                                        vos: OPM_VIDEO_OUTPUT_SEMANTICS;
                                        out pulNumVideoOutputs: ULONG;
                                        out pppOPMVideoOutputArray: PIOPMVideoOutput): HResult; stdcall;


function OPMGetVideoOutputForTarget(var pAdapterLuid: LUID;
                                    VidPnTarget: ULONG;
                                    vos: OPM_VIDEO_OUTPUT_SEMANTICS;
                                    out ppOPMVideoOutput: IOPMVideoOutput): HResult; stdcall;


{$IFNDEF DO_NOT_USE_DIRECTX_OR_DXVA2}
// public
function OPMGetVideoOutputsFromIDirect3DDevice9Object(pDirect3DDevice9: IDirect3DDevice9;
                                                      vos: OPM_VIDEO_OUTPUT_SEMANTICS;
                                                      out pulNumVideoOutputs: ULONG;
                                                      out pppOPMVideoOutputArray: PIOPMVideoOutput): HResult; stdcall;
{$ENDIF}
// DO_NOT_USE_DIRECTX_OR_DXVA2

// Description:
//
// These macros parse a ULONG which contains an OPM bus type constant and
// possibly an OPM implementation constant.
//

// private
function GetBusType(ulBusTypeAndImplementation: ULONG): ULONG;
function GetBusImplementation(ulBusTypeAndImplementation: ULONG): ULONG;
function IsNonStandardBusImplementation(ulBusTypeAndImplementation: ULONG): ULONG;


// Additional Prototypes for ALL interfaces

// End of Additional Prototypes

// Additional SDK declarations; legacy spellings remain available.
type
  POPM_OUTPUT_HARDWARE_PROTECTION = ^OPM_OUTPUT_HARDWARE_PROTECTION;
  OPM_OUTPUT_HARDWARE_PROTECTION = ULONG;

  POPM_TYPE_ENFORCEMENT_HDCP_PROTECTION_LEVEL = ^OPM_TYPE_ENFORCEMENT_HDCP_PROTECTION_LEVEL;
  OPM_TYPE_ENFORCEMENT_HDCP_PROTECTION_LEVEL = ULONG;
const
  OPM_OUTPUT_HARDWARE_PROTECTION_NOT_SUPPORTED = ULONG($0);

  OPM_OUTPUT_HARDWARE_PROTECTION_SUPPORTED = ULONG($1);

  OPM_DPCP_FORCE_ULONG = ULONG($7FFFFFFF);

  OPM_HDCP_FORCE_ULONG = ULONG($7FFFFFFF);

  OPM_TYPE_ENFORCEMENT_HDCP_OFF = ULONG($0);

  OPM_TYPE_ENFORCEMENT_HDCP_ON_WITH_NO_TYPE_RESTRICTION = ULONG($1);

  OPM_TYPE_ENFORCEMENT_HDCP_ON_WITH_TYPE1_RESTRICTION = ULONG($2);

  OPM_TYPE_ENFORCEMENT_HDCP_FORCE_ULONG = ULONG($7FFFFFFF);

  OPM_ACP_FORCE_ULONG = ULONG($7FFFFFFF);

  OPM_ASPECT_RATIO_FORCE_ULONG = ULONG($7FFFFFFF);

implementation

const
  OpmApiLib = 'Dxva2.dll';

function OPMGetVideoOutputsFromHMONITOR; external OpmApiLib name 'OPMGetVideoOutputsFromHMONITOR';
function OPMGetVideoOutputForTarget; external OpmApiLib name 'OPMGetVideoOutputForTarget';
function OPMGetVideoOutputsFromIDirect3DDevice9Object; external OpmApiLib name 'OPMGetVideoOutputsFromIDirect3DDevice9Object';


// private
function GetBusType(ulBusTypeAndImplementation: ULONG): ULONG;

begin

  Result := ulBusTypeAndImplementation and Ord(OPM_BUS_TYPE_MASK);
end;


function GetBusImplementation(ulBusTypeAndImplementation: ULONG): ULONG;

begin

  Result := (ulBusTypeAndImplementation and Ord(OPM_BUS_IMPLEMENTATION_MODIFIER_MASK)) shr 16;
end;


function IsNonStandardBusImplementation(ulBusTypeAndImplementation: ULONG): ULONG;

begin

  Result := ulBusTypeAndImplementation and Ord(OPM_BUS_IMPLEMENTATION_MODIFIER_NON_STANDARD);
end;

// Implement Additional Prototypes here.

end.
