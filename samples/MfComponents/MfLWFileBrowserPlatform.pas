// FactoryX. Windows/Unicode helpers for the reusable FPC file browser.
unit MfLWFileBrowserPlatform;

{$I MfPack.Fpc.inc}

interface

uses
  Windows;

function BrowserStartsWith(const Value: UnicodeString;
                             const Prefix: UnicodeString;
                             const IgnoreCase: Boolean): Boolean;
function BrowserEndsWith(const Value: UnicodeString;
                           const Suffix: UnicodeString): Boolean;
function SetThreadErrorMode(NewMode: DWORD;
                              out OldMode: DWORD): BOOL; stdcall; external 'kernel32.dll';

implementation

uses
  SysUtils;


function BrowserStartsWith(const Value: UnicodeString;
                             const Prefix: UnicodeString;
                             const IgnoreCase: Boolean): Boolean;
begin

  if IgnoreCase then
    Result := SameText(Copy(Value, 1, Length(Prefix)), Prefix)
  else
    Result := Copy(Value, 1, Length(Prefix)) = Prefix;
end;


function BrowserEndsWith(const Value: UnicodeString;
                           const Suffix: UnicodeString): Boolean;
begin

  Result := (Length(Value) >= Length(Suffix)) and
            (Copy(Value, Length(Value) - Length(Suffix) + 1, MaxInt) = Suffix);
end;


initialization
  SetMultiByteConversionCodePage(CP_UTF8);
  SetMultiByteRTLFileSystemCodePage(CP_UTF8);

end.
