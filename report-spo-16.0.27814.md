# Graph-then-EXO load-order diagnostic

Generated 2026-11-17 17:55. Host: PowerShell 7.7.0 (Core), .NET 11.0.0, Microsoft Windows NT 10.0.26300.0, process X64.
Requested modules: Microsoft.Graph.Authentication 2.41.2, ExchangeOnlineManagement 3.11.1. Every scenario ran in its own fresh pwsh -NoProfile process.

Snapshots were taken after every step: tracked managed assemblies with their load context, all load contexts, native msalruntime modules with the in-process bare-name resolution (Win32 GetModuleHandleW/LoadLibraryW and NativeLibrary.TryLoad), DllImport targets and DllImportResolver registrations of every loaded NativeInterop, the AppDomain.AssemblyResolve invocation list, RuntimeBroker statics, and module versions. Full detail is in results\<scenario>.json; host output is in results\<scenario>.transcript.txt. The tenant ID and account hint were scrubbed from both at write time. Status vocabulary: Observed, Inferred, Prediction, Not run.

## Summary

| Scenario | Child | Completed | Step outcomes | Last connect step class | msalruntime copies |
|---|---|---|---|---|---|
| spo-only | 2.3 | True | baseline=ok, import-spo=ok, connect-spo=ok | signed-in | 0 |

Defined but not run: probe-only, imports-only, exo-only, graph-import-then-exo, graph-connect-then-exo, graph-cancel-then-exo, graph-connect-then-exo-disablewam, graph-accesstoken-then-exo, exo-then-graph, spo-then-exo, exo-then-spo, graph-then-spo, spo-then-graph, az-connect-then-exo, pr-graph-import-then-exo, pr-graph-connect-then-exo, pr-exo-then-graph.

## spo-only

Steps: baseline -> import-spo -> connect-spo. Instruction given: One SharePoint Online prompt (WAM through the patched interop). Sign in.

Child script version 2.3.

### Steps

| Step | Outcome | Exception type | Message (first line) |
|---|---|---|---|
| baseline | ok |  |  |
| import-spo | ok |  |  |
| connect-spo | ok |  |  |

### Final snapshot (after connect-spo)

| Assembly | Version | Context | Owner | Location |
|---|---|---|---|---|
| Microsoft.Identity.Client | 4.82.0.0 | Default | SPO | Microsoft.Online.SharePoint.PowerShell\16.0.27814.12015\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client.Broker | 4.82.0.0 | Default | SPO | Microsoft.Online.SharePoint.PowerShell\16.0.27814.12015\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.NativeInterop |  | (not loaded) |  | (none) |
| Microsoft.IdentityModel.Abstractions | 8.14.0.0 | Default | SPO | Microsoft.Online.SharePoint.PowerShell\16.0.27814.12015\Microsoft.IdentityModel.Abstractions.dll |
| Azure.Identity |  | (not loaded) |  | (none) |

<details><summary>All tracked assemblies in the final snapshot</summary>

| Assembly | Version | Context | Owner | First seen | Location |
|---|---|---|---|---|---|
| Microsoft.Identity.Client | 4.82.0.0 | Default | SPO | connect-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27814.12015\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client.Broker | 4.82.0.0 | Default | SPO | connect-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27814.12015\Microsoft.Identity.Client.Broker.dll |
| Microsoft.IdentityModel.Abstractions | 8.14.0.0 | Default | SPO | connect-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27814.12015\Microsoft.IdentityModel.Abstractions.dll |
| Microsoft.Online.SharePoint.Client.Tenant | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27814.12015\Microsoft.Online.SharePoint.Client.Tenant.dll |
| Microsoft.Online.SharePoint.Migration | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27814.12015\Microsoft.Online.SharePoint.Migration.dll |
| Microsoft.Online.SharePoint.PowerShell | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27814.12015\Microsoft.Online.SharePoint.PowerShell.dll |
| Microsoft.Online.SharePoint.PowerShell.ResourceManager | 16.0.0.0 | Default | SPO | connect-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27814.12015\Microsoft.Online.SharePoint.PowerShell.ResourceManager.dll |
| Microsoft.SharePoint.Client | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27814.12015\Microsoft.SharePoint.Client.dll |
| Microsoft.SharePoint.Client.Publishing | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27814.12015\Microsoft.SharePoint.Client.Publishing.dll |
| Microsoft.SharePoint.Client.Runtime | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27814.12015\Microsoft.SharePoint.Client.Runtime.dll |

</details>

### Native msalruntime

Count in final snapshot: 0

Per step (count, then the bare-name resolution result):

- after baseline: 0; nothing mapped under that name
- after import-spo: 0; nothing mapped under that name
- after connect-spo: 0; nothing mapped under that name

### DllImportResolver registrations (final snapshot)

NativeLibrary field: s_nativeDllResolveMap; table exists: False; entries: none

### RuntimeBroker statics (final snapshot)

| Broker copy | Context | Lazy Core created | Core is null | s_initException |
|---|---|---|---|---|
| SPO | Default | False |  | (null) |

Per step (Lazy Core created / Core is null, per Broker copy):

- after baseline: no Broker assembly loaded
- after import-spo: no Broker assembly loaded
- after connect-spo: SPO: created=False, null=

### AppDomain.AssemblyResolve handlers (invocation order)

Source: System.Runtime.Loader.AssemblyLoadContext.AssemblyResolve (static field)

- after baseline: System.Reflection.Assembly.LoadFromResolveHandler
- after import-spo: System.Reflection.Assembly.LoadFromResolveHandler
- after connect-spo: System.Reflection.Assembly.LoadFromResolveHandler

### Load contexts (final snapshot)

| Name | Type | Assemblies | Resolving handlers |
|---|---|---|---|
| Default | System.Runtime.Loader.DefaultAssemblyLoadContext | 131 |  |

## Interpretation

Findings follow the decision rules fixed before the run. Every claim carries a status: Observed (a value in results\*.json or a transcript line, cited), Inferred (derived from observed values plus source or metadata that was read offline, with the basis named), Prediction (not yet tested), or Not run. Anything that fits neither mechanism is reported as unexplained.

### Finding 1: which mechanism

| Claim | Status | Evidence |
|---|---|---|
| exo-only: EXO alone signs in; its identity stack lands in Default from netCore with one msalruntime (EXO's) | Not run |  |
| Importing Graph without connecting leaves EXO working (graph-import-then-exo reaches a sign-in) | Not run | graph-import-then-exo.json: step not recorded |
| A Graph WAM sign-in first makes Connect-ExchangeOnline throw the RuntimeBroker NullReferenceException | Not run |  |

Unexplained. connect-exo classes were not-run (import) and not-run (connect); this does not match either predicted pattern. See the raw step tables and exception details above.

### Finding 2: can Graph's AssemblyResolve handler run before LoadFromResolveHandler?

| Claim | Status | Evidence |
|---|---|---|
| Handler order | Not run | No import-graph step was recorded. |

### Finding 3: the other two directions on the released modules

| Claim | Status | Evidence |
|---|---|---|
| -DisableWAM behaviour | Not run |  |
| EXO-then-Graph behaviour | Not run |  |

### Finding 4: is a completed Graph sign-in required, or just the picker?

| Claim | Status | Evidence |
|---|---|---|
| Cancelled Graph prompt | Not run |  |

### Finding 5: is it about Graph, or about any WAM user (Az.Accounts)?

| Claim | Status | Evidence |
|---|---|---|
| Az.Accounts WAM sign-in followed by EXO | Not run | Precondition not met on this machine: az-connect-then-exo requires Az.Accounts with EnableLoginByWam = true (Get-AzConfig reported false; Az config was not changed). |

### Finding 5b: a Graph token from a non-WAM source (graph-accesstoken-then-exo)

| Claim | Status | Evidence |
|---|---|---|
| Graph via -AccessToken from a non-WAM source, then EXO | Not run |  |

### Finding 6: Microsoft.Graph.Authentication 2.41.2 (released build containing PR #3789)

| Claim | Status | Evidence |
|---|---|---|
| Prediction made before the PR build ran: Graph-then-EXO still fails after the PR, because the PR pins Graph's P/Invokes to Graph's copy (LoadUnmanagedDll override) while EXO's stay bare-name in Default | Prediction | Not run on this Graph version yet. |
| graph-import-then-exo, graph-connect-then-exo, exo-then-graph | Not run | Not run on this Graph version yet. |

### Finding 7: a third module (SharePoint Online, patched for PowerShell 7)

| Claim | Status | Evidence |
|---|---|---|
| spo-only: Baseline: where SPO's MSAL 4.82.0, Broker, NativeInterop 0.19.4 and msalruntime land, and whether the connect works on PowerShell 7 at all. | Prediction | Recorded before the run in scenarios.psd1. Outcome: connect-spo=signed-in |
| spo-only: connect-spo | Observed | spo-only.json Steps[connect-spo]: Outcome=ok; Notes.Connected=True |
| spo-only: MSAL, Broker and NativeInterop copies in the final snapshot | Observed | spo-only.json final Snapshot.Assemblies: Microsoft.Identity.Client 4.82.0.0 [SPO/Default]; Microsoft.Identity.Client.Broker 4.82.0.0 [SPO/Default] |
| spo-only: native mappings, bare-name resolution, RuntimeBroker statics | Observed | spo-only.json final snapshot: NativeModules 0; nothing mapped under that name; Broker copies: SPO [Default]: created=False, null=, init=none |

### Implication for PR #3789

No implication can be stated because Finding 1 is unexplained.

