program HEOSRemoteEx;
{$I Heos.Fpc.inc}
{$POINTERMATH ON}
{$APPTYPE GUI}

uses Interfaces,Windows,SysUtils,Math,ComObj,ActiveX,ExtCtrls,
Heos.Fpc.ControlsRuntime,Heos.Sample.Controls,
Forms,
  Heos.RadioArtwork,
  Heos.RadioStreamProbe,
  HEOSRadioForm,
  AVR.Transport,
  Heos.AudioServer,
  Heos.Playback,
  Heos.Loopback,
  Heos.Sockets,
  AVR.Discovery,
  HEOSPlaylist,
  HEOSPlaylistForm {HEOSPlaylistEditor},
  HEOSRdjBridge,
  LWFileBrowserExDlg {DlgLWFileBrowserEx},
  frmTagEditor {frmTagEditor},
  Heos.AacEncoder,
  RDJ.FilenameParser,
  RDJ.LibraryScanner,
  RDJ.LibraryScanThread,
  RDJ.PlaylistDb,
  RDJ.PlaylistManager,
  RDJ.PlaylistTypes,
  RDJ.TagReader,
  RDJ.TagWriter,
  RDJ.TrackLibrary,
  RDJ.TrackQuality,
  RDJ_Common,
  RDJ_NetWorkStationsScanner,
  MainForm {HEOSForm};

procedure SmokeLog(const Text:UnicodeString);
var Bytes:UTF8String;Written:DWORD;OutputHandle:THandle;
begin
 Bytes:=UTF8Encode(Text+LineEnding);OutputHandle:=GetStdHandle(STD_OUTPUT_HANDLE);
 if (OutputHandle<>0) and (OutputHandle<>INVALID_HANDLE_VALUE) then
  WriteFile(OutputHandle,Bytes[1],Length(Bytes),Written,nil);
end;

var SavedMask:TFPUExceptionMask;
begin
 try
 SavedMask:=GetExceptionMask;
 SetExceptionMask([exInvalidOp,exDenormalized,exZeroDivide,exOverflow,exUnderflow,exPrecision]);
 OleCheck(CoInitializeEx(nil,COINIT_APARTMENTTHREADED));
 try
  Application.Initialize;
  if ParamStr(1)='--smoke' then Application.CaptureExceptions:=False;
  Application.Title:='HEOS Remote Ex';
  Application.CreateForm(THEOSForm,HEOSForm);
  try
   if ParamStr(1)='--smoke' then Application.ProcessMessages else Application.Run;
  finally
   FreeAndNil(HEOSForm);
  end;
 finally
  CoUninitialize;
  ClearExceptions(False);SetExceptionMask(SavedMask);
 end;
 if ParamStr(1)='--smoke' then SmokeLog('PASS: forms loaded and cleanup completed');
 except on E:Exception do
  begin
   if ParamStr(1)='--smoke' then begin SmokeLog('FAIL: '+E.ClassName+': '+E.Message);Halt(1);end;
   raise;
  end;
 end;
end.
