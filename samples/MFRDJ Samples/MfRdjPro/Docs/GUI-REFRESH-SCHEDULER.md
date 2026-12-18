> FPC/Lazarus edition for Windows x64. Read the [build, package and dependency guide](../../FPC-LAZARUS.md) before using these operational instructions. This copy uses SQLDB/SQLite, LCL controls and the FPC HEOS dependency. The Delphi original is maintained separately.

﻿# RDJ Pro shared GUI refresh scheduler

The next RDJ Pro version uses MfPack's `TMfGuiRefreshTimer` for the main clock,
audio graph recovery checks and listener-count refresh scheduling. The existing
handler and its 1000 ms interval are retained. Its event executes on the LCL
main thread, through a custom posted message.

The scheduler shares one worker across component instances and keeps at most
one GUI notification pending. Missed refreshes are collapsed rather than
replayed. This prevents the main clock from depending on low-priority
`WM_TIMER` delivery during a continuously busy GUI message queue.

The main form contains `tmrUiRefresh: TMfGuiRefreshTimer` as a normal Lazarus
designer component. Its LFM stores `Enabled = False`, `Interval = 1000` and
`OnTimer = RefreshUi`. The code enables it after UI initialization and disables
it when closing begins and before form services are destroyed. The form owns
the component; no manual creation or freeing is needed. The project requires
`MfComponentsRuntime`; install `MfComponentsDesign` for palette/designer support.

To use the new component directly in other forms, rebuild/install the updated
`samples/MfComponents/MfComponentsDesign.lpk`; it appears on **MfPack Timer Samples**.
See [component usage and lifetime rules](../../../MfComponents/MfGuiRefreshTimer.pas).

The component is not an audio timer. Audio rendering, capture and encoding keep
their existing worker threads. This change does not establish a higher safe
simultaneous deck capacity or address a long audio-processing callback stall.
Existing per-control peak-meter timers and other form timers are unchanged.


Copyright FactoryX. Original source and documentation license notices apply.
