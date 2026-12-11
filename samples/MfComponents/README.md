# MfComponents
  
Version: 4.1.0  
  
  
NOTES:  
  
* This release is updated for compiler version 3.2.2.
* SDK version: 10.0.28000.2705 (Win 11)
* Requires Windows 10 22H2 or later.
* Minimum supported MfPack version: 4.1.0
  
```
  
# MfPack Visual Components and classes
  
This package contains the following -installable- components:  
  
* TQTimer - Queue Timer component. For precise timing.
* MfPeakMeter - Simple PeakMeter control.
* MfPeakMeterEx - Enhanged PeakMeter control.
* MfPeakMeterMmcs - Derived from MfPeakMeterEx with MMCS support and direct feed from external source.
* MfAudioEndPoint - Audio EndPoint component that responds to volume changes.
  Uses: IAudioEndpointVolumeEx, IAudioEndpointVolumeCallback and IMMDeviceEnumerator.
* TThreadedQTimer - A threaded queue timer (experimental)
* MfAudioVisualizer - A visual component that uses WASAPI loopback, Peak/RMS, optional spectrum bars or VU.
* MfAudioVisualizerEx - Extended MfAudioVisualizer.
  
# WASAPI player / dsp / mft components:
  
* MfWasApiPlayerEngineComponent - WasApi renderer component supporting the MfWasApiEffectsRack and effects.
* MfParametricEqComponent - Parametric equalizer component.
* MfFlangerEchoComponent - Flanger / Echo component.
* MfCompressorLimiterComponent - Compressor / Limiter component.
* MfPitchTempoComponent - Pitching / tempo component.
* MfChorusComponent - Chorus component.
* MfWasApiEffectsRack - Effects rack component that controls FX DSP's and MFT's.
  
Note: On how to use these components, please read the WasApiPlayer sample 5 documentation.
  
# Other files/ helpers for the components.
* PcmLib.pas - A very convenient unit that is capable of recoding diverse WAV formats.
* WASAPIEngine.pas - Universal WASAPIEngine    
  
* Lightweight file browser (RDJPro implementation)  
  
TMfLWFileBrowser in MfLWFileBrowser.pas is the reusable LCL version of RDJPro's file browser.  
The shared dialog preserves local/UNC browsing, audio/image filters, image preview and audio duration.  
Go, OK and Cancel use standard TButton controls.  
The component has no RDJPro or HEOS source dependency.
   
Build MfComponentsRuntime.lpk, then install/rebuild MfComponentsDesign.lpk in Lazarus to add TMfLWFileBrowser to the MfPack Dialog Samples palette.  
The internal filter-combo adapter is registered without a palette icon; no custom button class is required.  
  
Set FileFilter (fbxAudio, fbxVideo, fbxPlayList, fbxMedia or fbxGraphics), InitialDirectory, optional Title and AutoDiscoverNetwork (default True), then call Execute.  
On success, FileName is the basename, FileURI is the full Unicode local/UNC path and AudioDuration is the formatted duration.  
OnSelection fires after acceptance.  
Cancel clears previous results.  
COM and Media Foundation lifetime are handled by the component.

Project: Media Foundation - MFPack - Samples  
Project location: https://github.com/FactoryXCode/MfPack-FPC  
  
```
  
First release date: 05-02-2016  
Final release date: 11-12-2026  
  
Copyright © FactoryX. All rights reserved.

