unit MfLWFileBrowserFileControls;
{$I MfPack.Fpc.inc}
interface

uses
  Classes,
  FileCtrl;

type
  TMfLWFileBrowserFilterComboBox = class(TFilterComboBox)

  private
    FFileList: TFileListBox;
    function GetFilterText(): string;
    procedure SetFilterText(const Value: string);
    procedure SetFileList(const Value: TFileListBox);
    procedure UpdateFileMask();

  protected
    procedure Select(); override;
    procedure Loaded(); override;
    procedure Notification(AComponent: TComponent;
                           Operation: TOperation); override;

  published
    property FileList: TFileListBox read FFileList write SetFileList;
    property Filter: string read GetFilterText write SetFilterText;
  end;

implementation


function TMfLWFileBrowserFilterComboBox.GetFilterText(): string;

begin

  Result := inherited Filter;
end;


procedure TMfLWFileBrowserFilterComboBox.SetFilterText(const Value: string);

begin

  inherited Filter := Value;
  UpdateFileMask();
end;


procedure TMfLWFileBrowserFilterComboBox.UpdateFileMask();

begin

  if (FFileList <> nil) and not (csLoading in ComponentState) then
    FFileList.Mask := Mask;
end;


procedure TMfLWFileBrowserFilterComboBox.SetFileList(const Value: TFileListBox);

begin

  if (FFileList <> nil) then
    FFileList.RemoveFreeNotification(Self);
  FFileList := Value;
  if (FFileList <> nil) then
    FFileList.FreeNotification(Self);
  UpdateFileMask();
end;


procedure TMfLWFileBrowserFilterComboBox.Select();

begin

  inherited Select();
  UpdateFileMask();
end;


procedure TMfLWFileBrowserFilterComboBox.Loaded();

begin

  inherited Loaded();
  UpdateFileMask();
end;


procedure TMfLWFileBrowserFilterComboBox.Notification(AComponent: TComponent;
                                             Operation: TOperation);

begin

  inherited Notification(AComponent,
                         Operation);
  if (Operation = opRemove) and (AComponent = FFileList) then
    FFileList := nil;
end;

initialization
  RegisterClass(TMfLWFileBrowserFilterComboBox);
end.
