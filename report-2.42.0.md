# Graph-then-EXO load-order diagnostic

Generated 2026-12-28 20:07. Host: PowerShell 7.7.0 (Core), .NET 11.0.0, Microsoft Windows NT 10.0.26300.0, process X64.
Requested modules: Microsoft.Graph.Authentication 2.42.0, ExchangeOnlineManagement 3.11.1. Every scenario ran in its own fresh pwsh -NoProfile process.
The scenarios did not all run on the same host version: PowerShell 7.7.0 on .NET 11.0.0 (probe-only, imports-only, graph-connect-then-exo, exo-then-graph); PowerShell 7.7.1 on .NET 11.0.1 (exo-only, graph-import-then-exo, graph-cancel-then-exo, graph-connect-then-exo-disablewam, graph-accesstoken-then-exo, spo-only, spo-then-exo, exo-then-spo, graph-then-spo, spo-then-graph).

Snapshots were taken after every step: tracked managed assemblies with their load context, all load contexts, native msalruntime modules with the in-process bare-name resolution (Win32 GetModuleHandleW/LoadLibraryW and NativeLibrary.TryLoad), DllImport targets and DllImportResolver registrations of every loaded NativeInterop, the AppDomain.AssemblyResolve invocation list, RuntimeBroker statics, and module versions. Full detail is in results\<scenario>.json; host output is in results\<scenario>.transcript.txt. The tenant ID and account hint were scrubbed from both at write time. Status vocabulary: Observed, Inferred, Prediction, Not run.

## Summary

| Scenario | Child | Completed | Step outcomes | Last connect step class | msalruntime copies |
|---|---|---|---|---|---|
| probe-only | 2.3 | True | baseline=ok, import-probe-module=ok |  | 0 |
| imports-only | 2.3 | True | baseline=ok, import-graph=ok, import-exo=ok |  | 0 |
| exo-only | 2.3 | True | baseline=ok, import-exo=ok, connect-exo=ok | signed-in | 1 |
| graph-import-then-exo | 2.3 | True | baseline=ok, import-graph=ok, import-exo=ok, connect-exo=ok | signed-in | 1 |
| graph-connect-then-exo | 2.3 | True | baseline=ok, import-graph=ok, connect-graph=ok, import-exo=ok, connect-exo=ok | signed-in | 2 |
| graph-cancel-then-exo | 2.3 | True | baseline=ok, import-graph=ok, connect-graph-cancel=ok, import-exo=ok, connect-exo=ok | signed-in | 2 |
| graph-connect-then-exo-disablewam | 2.3 | True | baseline=ok, import-graph=ok, connect-graph=ok, import-exo=ok, connect-exo-disablewam=ok | signed-in | 1 |
| graph-accesstoken-then-exo | 2.3 | True | baseline=ok, import-graph=ok, connect-graph-accesstoken=ok, import-exo=ok, connect-exo=ok | signed-in | 1 |
| exo-then-graph | 2.3 | True | baseline=ok, import-exo=ok, connect-exo=ok, import-graph=ok, connect-graph=ok | signed-in | 2 |
| spo-only | 2.3 | True | baseline=ok, import-spo=ok, connect-spo=exception | other-exception | 0 |
| spo-then-exo | 2.3 | True | baseline=ok, import-spo=ok, connect-spo=exception, import-exo=ok, connect-exo=exception | other-exception | 0 |
| exo-then-spo | 2.3 | True | baseline=ok, import-exo=ok, connect-exo=ok, import-spo=ok, connect-spo=ok | signed-in | 1 |
| graph-then-spo | 2.3 | True | baseline=ok, import-graph=ok, connect-graph=ok, import-spo=ok, connect-spo=exception | other-exception | 1 |
| spo-then-graph | 2.3 | True | baseline=ok, import-spo=ok, connect-spo=exception, import-graph=ok, connect-graph=ok | signed-in | 1 |

Defined but not run: az-connect-then-exo, pr-graph-import-then-exo, pr-graph-connect-then-exo, pr-exo-then-graph.

## probe-only

Steps: baseline -> import-probe-module. Instruction given: Nothing to do: no modules, no prompts. Validates the snapshot code.

Child script version 2.3.

### Steps

| Step | Outcome | Exception type | Message (first line) |
|---|---|---|---|
| baseline | ok |  |  |
| import-probe-module | ok |  |  |

### Final snapshot (after import-probe-module)

| Assembly | Version | Context | Owner | Location |
|---|---|---|---|---|
| Microsoft.Identity.Client |  | (not loaded) |  | (none) |
| Microsoft.Identity.Client.Broker |  | (not loaded) |  | (none) |
| Microsoft.Identity.Client.NativeInterop |  | (not loaded) |  | (none) |
| Microsoft.IdentityModel.Abstractions |  | (not loaded) |  | (none) |
| Azure.Identity |  | (not loaded) |  | (none) |

<details><summary>All tracked assemblies in the final snapshot</summary>

| Assembly | Version | Context | Owner | First seen | Location |
|---|---|---|---|---|---|
| Microsoft.PowerShell.ThreadJob | 2.2.0.0 | Default | other | import-probe-module | Microsoft.PowerShell.ThreadJob\Microsoft.PowerShell.ThreadJob.dll |

</details>

### Native msalruntime

Count in final snapshot: 0

Per step (count, then the bare-name resolution result):

- after baseline: 0; nothing mapped under that name
- after import-probe-module: 0; nothing mapped under that name

### DllImportResolver registrations (final snapshot)

NativeLibrary field: s_nativeDllResolveMap; table exists: False; entries: none

### AppDomain.AssemblyResolve handlers (invocation order)

Source: System.Runtime.Loader.AssemblyLoadContext.AssemblyResolve (static field)

- after baseline: System.Reflection.Assembly.LoadFromResolveHandler
- after import-probe-module: System.Reflection.Assembly.LoadFromResolveHandler

### Load contexts (final snapshot)

| Name | Type | Assemblies | Resolving handlers |
|---|---|---|---|
| Default | System.Runtime.Loader.DefaultAssemblyLoadContext | 109 |  |

## imports-only

Steps: baseline -> import-graph -> import-exo. Instruction given: Nothing to do: no prompts. Captures where each module's identity stack lands before any sign-in.

Child script version 2.3.

### Steps

| Step | Outcome | Exception type | Message (first line) |
|---|---|---|---|
| baseline | ok |  |  |
| import-graph | ok |  |  |
| import-exo | ok |  |  |

### Final snapshot (after import-exo)

| Assembly | Version | Context | Owner | Location |
|---|---|---|---|---|
| Microsoft.Identity.Client |  | (not loaded) |  | (none) |
| Microsoft.Identity.Client.Broker |  | (not loaded) |  | (none) |
| Microsoft.Identity.Client.NativeInterop |  | (not loaded) |  | (none) |
| Microsoft.IdentityModel.Abstractions |  | (not loaded) |  | (none) |
| Azure.Identity |  | (not loaded) |  | (none) |

<details><summary>All tracked assemblies in the final snapshot</summary>

| Assembly | Version | Context | Owner | First seen | Location |
|---|---|---|---|---|---|
| Microsoft.Exchange.Management.AdminApiProvider | 15.0.0.0 | Default | EXO | import-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Exchange.Management.AdminApiProvider.dll |
| Microsoft.Exchange.Management.ExoPowershellGalleryModule | 15.0.0.0 | Default | EXO | import-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Exchange.Management.ExoPowershellGalleryModule.dll |
| Microsoft.Exchange.Management.RestApiClient | 15.0.0.0 | Default | EXO | import-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Exchange.Management.RestApiClient.dll |
| Microsoft.Graph.Authentication | 2.42.0.0 | Default | Graph | import-graph | Microsoft.Graph.Authentication\2.42.0\Microsoft.Graph.Authentication.dll |
| Microsoft.Graph.Authentication.Core | 2.42.0.0 | Microsoft.Graph.Authentication | Graph | import-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Graph.Authentication.Core.dll |
| Microsoft.Graph.Authentication.Loader | 2.42.0.0 | Default | Graph | import-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Graph.Authentication.Loader.dll |

</details>

### Native msalruntime

Count in final snapshot: 0

Per step (count, then the bare-name resolution result):

- after baseline: 0; nothing mapped under that name
- after import-graph: 0; nothing mapped under that name
- after import-exo: 0; nothing mapped under that name

### DllImportResolver registrations (final snapshot)

NativeLibrary field: s_nativeDllResolveMap; table exists: False; entries: none

### AppDomain.AssemblyResolve handlers (invocation order)

Source: System.Runtime.Loader.AssemblyLoadContext.AssemblyResolve (static field)

- after baseline: System.Reflection.Assembly.LoadFromResolveHandler
- after import-graph: System.Reflection.Assembly.LoadFromResolveHandler
- after import-exo: System.Reflection.Assembly.LoadFromResolveHandler

### Load contexts (final snapshot)

| Name | Type | Assemblies | Resolving handlers |
|---|---|---|---|
| Default | System.Runtime.Loader.DefaultAssemblyLoadContext | 123 |  |
| Microsoft.Graph.Authentication | Microsoft.Graph.PowerShell.Authentication.Loader.GraphAssemblyLoadContext | 1 |  |

## exo-only

Steps: baseline -> import-exo -> connect-exo. Instruction given: One EXO prompt (WAM account picker). Sign in, or cancel; the stack is loaded before the prompt either way.

Child script version 2.3.

### Steps

| Step | Outcome | Exception type | Message (first line) |
|---|---|---|---|
| baseline | ok |  |  |
| import-exo | ok |  |  |
| connect-exo | ok |  |  |

### Final snapshot (after connect-exo)

| Assembly | Version | Context | Owner | Location |
|---|---|---|---|---|
| Microsoft.Identity.Client | 4.90.0.0 | Default | EXO | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client.Broker | 4.85.2.0 | Default | EXO | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.NativeInterop | 0.20.6.0 | Default | EXO | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.IdentityModel.Abstractions | 8.22.0.0 | Default | EXO | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.IdentityModel.Abstractions.dll |
| Azure.Identity |  | (not loaded) |  | (none) |

<details><summary>All tracked assemblies in the final snapshot</summary>

| Assembly | Version | Context | Owner | First seen | Location |
|---|---|---|---|---|---|
| Microsoft.Exchange.Management.AdminApiProvider | 15.0.0.0 | Default | EXO | import-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Exchange.Management.AdminApiProvider.dll |
| Microsoft.Exchange.Management.ExoPowershellGalleryModule | 15.0.0.0 | Default | EXO | import-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Exchange.Management.ExoPowershellGalleryModule.dll |
| Microsoft.Exchange.Management.RestApiClient | 15.0.0.0 | Default | EXO | import-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Exchange.Management.RestApiClient.dll |
| Microsoft.Identity.Client | 4.90.0.0 | Default | EXO | connect-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client.Broker | 4.85.2.0 | Default | EXO | connect-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.NativeInterop | 0.20.6.0 | Default | EXO | connect-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.IdentityModel.Abstractions | 8.22.0.0 | Default | EXO | connect-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.IdentityModel.Abstractions.dll |

</details>

### Native msalruntime

Count in final snapshot: 1
- EXO: ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll (first mapped after connect-exo; file version not set; base 0x7FFE05360000)

Per step (count, then the bare-name resolution result):

- after baseline: 0; nothing mapped under that name
- after import-exo: 0; nothing mapped under that name
- after connect-exo: 1 (EXO: ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll); GetModuleHandleW -> EXO (ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll); LoadLibraryW -> EXO (ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll), same handle: True, freed: True

### DllImport targets in each loaded Microsoft.Identity.Client.NativeInterop (final snapshot)

| NativeInterop copy | Context | P/Invokes | Library names (count) |
|---|---|---|---|
| EXO: ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.NativeInterop.dll | Default | 269 | kernel32 (1), libc (4), msalruntime (67), msalruntime_arm (65), msalruntime_arm64 (67), msalruntime_x86 (65) |

### DllImportResolver registrations (final snapshot)

NativeLibrary field: s_nativeDllResolveMap; table exists: False; entries: none
- NativeInterop EXO (Default): resolver registered = False

### RuntimeBroker statics (final snapshot)

| Broker copy | Context | Lazy Core created | Core is null | s_initException |
|---|---|---|---|---|
| EXO | Default | True | False | (null) |

Per step (Lazy Core created / Core is null, per Broker copy):

- after baseline: no Broker assembly loaded
- after import-exo: no Broker assembly loaded
- after connect-exo: EXO: created=True, null=False

### AppDomain.AssemblyResolve handlers (invocation order)

Source: System.Runtime.Loader.AssemblyLoadContext.AssemblyResolve (static field)

- after baseline: System.Reflection.Assembly.LoadFromResolveHandler
- after import-exo: System.Reflection.Assembly.LoadFromResolveHandler
- after connect-exo: System.Reflection.Assembly.LoadFromResolveHandler

### Load contexts (final snapshot)

| Name | Type | Assemblies | Resolving handlers |
|---|---|---|---|
| Default | System.Runtime.Loader.DefaultAssemblyLoadContext | 125 |  |

## graph-import-then-exo

Steps: baseline -> import-graph -> import-exo -> connect-exo. Instruction given: No Graph prompt. If an EXO prompt appears, sign in or cancel. If EXO throws before any prompt, that is the mechanism-A signal.

Child script version 2.3.

### Steps

| Step | Outcome | Exception type | Message (first line) |
|---|---|---|---|
| baseline | ok |  |  |
| import-graph | ok |  |  |
| import-exo | ok |  |  |
| connect-exo | ok |  |  |

### Final snapshot (after connect-exo)

| Assembly | Version | Context | Owner | Location |
|---|---|---|---|---|
| Microsoft.Identity.Client | 4.90.0.0 | Default | EXO | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client.Broker | 4.85.2.0 | Default | EXO | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.NativeInterop | 0.20.6.0 | Default | EXO | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.IdentityModel.Abstractions | 8.22.0.0 | Default | EXO | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.IdentityModel.Abstractions.dll |
| Azure.Identity |  | (not loaded) |  | (none) |

<details><summary>All tracked assemblies in the final snapshot</summary>

| Assembly | Version | Context | Owner | First seen | Location |
|---|---|---|---|---|---|
| Microsoft.Exchange.Management.AdminApiProvider | 15.0.0.0 | Default | EXO | import-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Exchange.Management.AdminApiProvider.dll |
| Microsoft.Exchange.Management.ExoPowershellGalleryModule | 15.0.0.0 | Default | EXO | import-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Exchange.Management.ExoPowershellGalleryModule.dll |
| Microsoft.Exchange.Management.RestApiClient | 15.0.0.0 | Default | EXO | import-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Exchange.Management.RestApiClient.dll |
| Microsoft.Graph.Authentication | 2.42.0.0 | Default | Graph | import-graph | Microsoft.Graph.Authentication\2.42.0\Microsoft.Graph.Authentication.dll |
| Microsoft.Graph.Authentication.Core | 2.42.0.0 | Microsoft.Graph.Authentication | Graph | import-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Graph.Authentication.Core.dll |
| Microsoft.Graph.Authentication.Loader | 2.42.0.0 | Default | Graph | import-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Graph.Authentication.Loader.dll |
| Microsoft.Identity.Client | 4.90.0.0 | Default | EXO | connect-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client.Broker | 4.85.2.0 | Default | EXO | connect-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.NativeInterop | 0.20.6.0 | Default | EXO | connect-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.IdentityModel.Abstractions | 8.22.0.0 | Default | EXO | connect-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.IdentityModel.Abstractions.dll |

</details>

### Native msalruntime

Count in final snapshot: 1
- EXO: ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll (first mapped after connect-exo; file version not set; base 0x7FFE05360000)

Per step (count, then the bare-name resolution result):

- after baseline: 0; nothing mapped under that name
- after import-graph: 0; nothing mapped under that name
- after import-exo: 0; nothing mapped under that name
- after connect-exo: 1 (EXO: ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll); GetModuleHandleW -> EXO (ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll); LoadLibraryW -> EXO (ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll), same handle: True, freed: True

### DllImport targets in each loaded Microsoft.Identity.Client.NativeInterop (final snapshot)

| NativeInterop copy | Context | P/Invokes | Library names (count) |
|---|---|---|---|
| EXO: ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.NativeInterop.dll | Default | 269 | kernel32 (1), libc (4), msalruntime (67), msalruntime_arm (65), msalruntime_arm64 (67), msalruntime_x86 (65) |

### DllImportResolver registrations (final snapshot)

NativeLibrary field: s_nativeDllResolveMap; table exists: False; entries: none
- NativeInterop EXO (Default): resolver registered = False

### RuntimeBroker statics (final snapshot)

| Broker copy | Context | Lazy Core created | Core is null | s_initException |
|---|---|---|---|---|
| EXO | Default | True | False | (null) |

Per step (Lazy Core created / Core is null, per Broker copy):

- after baseline: no Broker assembly loaded
- after import-graph: no Broker assembly loaded
- after import-exo: no Broker assembly loaded
- after connect-exo: EXO: created=True, null=False

### AppDomain.AssemblyResolve handlers (invocation order)

Source: System.Runtime.Loader.AssemblyLoadContext.AssemblyResolve (static field)

- after baseline: System.Reflection.Assembly.LoadFromResolveHandler
- after import-graph: System.Reflection.Assembly.LoadFromResolveHandler
- after import-exo: System.Reflection.Assembly.LoadFromResolveHandler
- after connect-exo: System.Reflection.Assembly.LoadFromResolveHandler

### Load contexts (final snapshot)

| Name | Type | Assemblies | Resolving handlers |
|---|---|---|---|
| Default | System.Runtime.Loader.DefaultAssemblyLoadContext | 129 |  |
| Microsoft.Graph.Authentication | Microsoft.Graph.PowerShell.Authentication.Loader.GraphAssemblyLoadContext | 1 |  |

## graph-connect-then-exo

Steps: baseline -> import-graph -> connect-graph -> import-exo -> connect-exo. Instruction given: Sign in at the Graph WAM prompt. EXO is then expected to throw the RuntimeBroker NullReferenceException before any prompt.

Child script version 2.3.

### Steps

| Step | Outcome | Exception type | Message (first line) |
|---|---|---|---|
| baseline | ok |  |  |
| import-graph | ok |  |  |
| connect-graph | ok |  |  |
| import-exo | ok |  |  |
| connect-exo | ok |  |  |

### Final snapshot (after connect-exo)

| Assembly | Version | Context | Owner | Location |
|---|---|---|---|---|
| Microsoft.Identity.Client (duplicate) | 4.90.0.0 | Default | EXO | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client (duplicate) | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client.Broker (duplicate) | 4.85.2.0 | Default | EXO | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.Broker (duplicate) | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.NativeInterop (duplicate) | 0.20.6.0 | Default | EXO | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.Identity.Client.NativeInterop (duplicate) | 0.20.7.0 | Microsoft.Graph.Authentication | Graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.IdentityModel.Abstractions (duplicate) | 8.22.0.0 | Default | EXO | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.IdentityModel.Abstractions.dll |
| Microsoft.IdentityModel.Abstractions (duplicate) | 8.18.0.0 | Microsoft.Graph.Authentication | Graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.IdentityModel.Abstractions.dll |
| Azure.Identity | 1.18.0.0 | Microsoft.Graph.Authentication | Graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Azure.Identity.dll |

<details><summary>All tracked assemblies in the final snapshot</summary>

| Assembly | Version | Context | Owner | First seen | Location |
|---|---|---|---|---|---|
| Azure.Core | 1.51.1.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Azure.Core.dll |
| Azure.Identity | 1.18.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Azure.Identity.dll |
| Azure.Identity.Broker | 1.4.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Azure.Identity.Broker.dll |
| Microsoft.Exchange.Management.AdminApiProvider | 15.0.0.0 | Default | EXO | import-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Exchange.Management.AdminApiProvider.dll |
| Microsoft.Exchange.Management.ExoPowershellGalleryModule | 15.0.0.0 | Default | EXO | import-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Exchange.Management.ExoPowershellGalleryModule.dll |
| Microsoft.Exchange.Management.RestApiClient | 15.0.0.0 | Default | EXO | import-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Exchange.Management.RestApiClient.dll |
| Microsoft.Graph.Authentication | 2.42.0.0 | Default | Graph | import-graph | Microsoft.Graph.Authentication\2.42.0\Microsoft.Graph.Authentication.dll |
| Microsoft.Graph.Authentication.Core | 2.42.0.0 | Microsoft.Graph.Authentication | Graph | import-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Graph.Authentication.Core.dll |
| Microsoft.Graph.Authentication.Loader | 2.42.0.0 | Default | Graph | import-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Graph.Authentication.Loader.dll |
| Microsoft.Identity.Client (duplicate) | 4.90.0.0 | Default | EXO | connect-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client (duplicate) | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client.Broker (duplicate) | 4.85.2.0 | Default | EXO | connect-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.Broker (duplicate) | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.Extensions.Msal | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Identity.Client.Extensions.Msal.dll |
| Microsoft.Identity.Client.NativeInterop (duplicate) | 0.20.6.0 | Default | EXO | connect-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.Identity.Client.NativeInterop (duplicate) | 0.20.7.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.IdentityModel.Abstractions (duplicate) | 8.22.0.0 | Default | EXO | connect-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.IdentityModel.Abstractions.dll |
| Microsoft.IdentityModel.Abstractions (duplicate) | 8.18.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.IdentityModel.Abstractions.dll |

</details>

### Native msalruntime

Count in final snapshot: 2
- Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll (first mapped after connect-graph; file version not set; base 0x7FF984E60000)
- EXO: ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll (first mapped after connect-exo; file version not set; base 0x7FF983A00000)

Per step (count, then the bare-name resolution result):

- after baseline: 0; nothing mapped under that name
- after import-graph: 0; nothing mapped under that name
- after connect-graph: 1 (Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); GetModuleHandleW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); LoadLibraryW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll), same handle: True, freed: True
- after import-exo: 1 (Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); GetModuleHandleW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); LoadLibraryW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll), same handle: True, freed: True
- after connect-exo: 2 (Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll; EXO: ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll); GetModuleHandleW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); LoadLibraryW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll), same handle: True, freed: True

### DllImport targets in each loaded Microsoft.Identity.Client.NativeInterop (final snapshot)

| NativeInterop copy | Context | P/Invokes | Library names (count) |
|---|---|---|---|
| Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.Identity.Client.NativeInterop.dll | Microsoft.Graph.Authentication | 269 | kernel32 (1), libc (4), msalruntime (67), msalruntime_arm (65), msalruntime_arm64 (67), msalruntime_x86 (65) |
| EXO: ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.NativeInterop.dll | Default | 269 | kernel32 (1), libc (4), msalruntime (67), msalruntime_arm (65), msalruntime_arm64 (67), msalruntime_x86 (65) |

### DllImportResolver registrations (final snapshot)

NativeLibrary field: s_nativeDllResolveMap; table exists: False; entries: none
- NativeInterop Graph (Microsoft.Graph.Authentication): resolver registered = False
- NativeInterop EXO (Default): resolver registered = False

### RuntimeBroker statics (final snapshot)

| Broker copy | Context | Lazy Core created | Core is null | s_initException |
|---|---|---|---|---|
| Graph | Microsoft.Graph.Authentication | True | False | (null) |
| EXO | Default | True | False | (null) |

Per step (Lazy Core created / Core is null, per Broker copy):

- after baseline: no Broker assembly loaded
- after import-graph: no Broker assembly loaded
- after connect-graph: Graph: created=True, null=False
- after import-exo: Graph: created=True, null=False
- after connect-exo: Graph: created=True, null=False; EXO: created=True, null=False

### AppDomain.AssemblyResolve handlers (invocation order)

Source: System.Runtime.Loader.AssemblyLoadContext.AssemblyResolve (static field)

- after baseline: System.Reflection.Assembly.LoadFromResolveHandler
- after import-graph: System.Reflection.Assembly.LoadFromResolveHandler
- after connect-graph: System.Reflection.Assembly.LoadFromResolveHandler
- after import-exo: System.Reflection.Assembly.LoadFromResolveHandler
- after connect-exo: System.Reflection.Assembly.LoadFromResolveHandler

### Load contexts (final snapshot)

| Name | Type | Assemblies | Resolving handlers |
|---|---|---|---|
| Default | System.Runtime.Loader.DefaultAssemblyLoadContext | 137 |  |
| Microsoft.Graph.Authentication | Microsoft.Graph.PowerShell.Authentication.Loader.GraphAssemblyLoadContext | 10 |  |

## graph-cancel-then-exo

Steps: baseline -> import-graph -> connect-graph-cancel -> import-exo -> connect-exo. Instruction given: CANCEL the Graph WAM picker (close it without choosing an account). If an EXO prompt follows, sign in or cancel.

Child script version 2.3.

### Steps

| Step | Outcome | Exception type | Message (first line) |
|---|---|---|---|
| baseline | ok |  |  |
| import-graph | ok |  |  |
| connect-graph-cancel | ok |  |  |
| import-exo | ok |  |  |
| connect-exo | ok |  |  |

### Final snapshot (after connect-exo)

| Assembly | Version | Context | Owner | Location |
|---|---|---|---|---|
| Microsoft.Identity.Client (duplicate) | 4.90.0.0 | Default | EXO | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client (duplicate) | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client.Broker (duplicate) | 4.85.2.0 | Default | EXO | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.Broker (duplicate) | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.NativeInterop (duplicate) | 0.20.6.0 | Default | EXO | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.Identity.Client.NativeInterop (duplicate) | 0.20.7.0 | Microsoft.Graph.Authentication | Graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.IdentityModel.Abstractions (duplicate) | 8.22.0.0 | Default | EXO | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.IdentityModel.Abstractions.dll |
| Microsoft.IdentityModel.Abstractions (duplicate) | 8.18.0.0 | Microsoft.Graph.Authentication | Graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.IdentityModel.Abstractions.dll |
| Azure.Identity | 1.18.0.0 | Microsoft.Graph.Authentication | Graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Azure.Identity.dll |

<details><summary>All tracked assemblies in the final snapshot</summary>

| Assembly | Version | Context | Owner | First seen | Location |
|---|---|---|---|---|---|
| Azure.Core | 1.51.1.0 | Microsoft.Graph.Authentication | Graph | connect-graph-cancel | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Azure.Core.dll |
| Azure.Identity | 1.18.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph-cancel | Microsoft.Graph.Authentication\2.42.0\Dependencies\Azure.Identity.dll |
| Azure.Identity.Broker | 1.4.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph-cancel | Microsoft.Graph.Authentication\2.42.0\Dependencies\Azure.Identity.Broker.dll |
| Microsoft.Exchange.Management.AdminApiProvider | 15.0.0.0 | Default | EXO | import-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Exchange.Management.AdminApiProvider.dll |
| Microsoft.Exchange.Management.ExoPowershellGalleryModule | 15.0.0.0 | Default | EXO | import-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Exchange.Management.ExoPowershellGalleryModule.dll |
| Microsoft.Exchange.Management.RestApiClient | 15.0.0.0 | Default | EXO | import-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Exchange.Management.RestApiClient.dll |
| Microsoft.Graph.Authentication | 2.42.0.0 | Default | Graph | import-graph | Microsoft.Graph.Authentication\2.42.0\Microsoft.Graph.Authentication.dll |
| Microsoft.Graph.Authentication.Core | 2.42.0.0 | Microsoft.Graph.Authentication | Graph | import-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Graph.Authentication.Core.dll |
| Microsoft.Graph.Authentication.Loader | 2.42.0.0 | Default | Graph | import-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Graph.Authentication.Loader.dll |
| Microsoft.Identity.Client (duplicate) | 4.90.0.0 | Default | EXO | connect-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client (duplicate) | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph-cancel | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client.Broker (duplicate) | 4.85.2.0 | Default | EXO | connect-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.Broker (duplicate) | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph-cancel | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.Extensions.Msal | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph-cancel | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Identity.Client.Extensions.Msal.dll |
| Microsoft.Identity.Client.NativeInterop (duplicate) | 0.20.6.0 | Default | EXO | connect-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.Identity.Client.NativeInterop (duplicate) | 0.20.7.0 | Microsoft.Graph.Authentication | Graph | connect-graph-cancel | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.IdentityModel.Abstractions (duplicate) | 8.22.0.0 | Default | EXO | connect-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.IdentityModel.Abstractions.dll |
| Microsoft.IdentityModel.Abstractions (duplicate) | 8.18.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph-cancel | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.IdentityModel.Abstractions.dll |

</details>

### Native msalruntime

Count in final snapshot: 2
- Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll (first mapped after connect-graph-cancel; file version not set; base 0x7FFD21520000)
- EXO: ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll (first mapped after connect-exo; file version not set; base 0x7FFD1FDD0000)

Per step (count, then the bare-name resolution result):

- after baseline: 0; nothing mapped under that name
- after import-graph: 0; nothing mapped under that name
- after connect-graph-cancel: 1 (Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); GetModuleHandleW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); LoadLibraryW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll), same handle: True, freed: True
- after import-exo: 1 (Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); GetModuleHandleW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); LoadLibraryW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll), same handle: True, freed: True
- after connect-exo: 2 (Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll; EXO: ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll); GetModuleHandleW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); LoadLibraryW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll), same handle: True, freed: True

### DllImport targets in each loaded Microsoft.Identity.Client.NativeInterop (final snapshot)

| NativeInterop copy | Context | P/Invokes | Library names (count) |
|---|---|---|---|
| Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.Identity.Client.NativeInterop.dll | Microsoft.Graph.Authentication | 269 | kernel32 (1), libc (4), msalruntime (67), msalruntime_arm (65), msalruntime_arm64 (67), msalruntime_x86 (65) |
| EXO: ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.NativeInterop.dll | Default | 269 | kernel32 (1), libc (4), msalruntime (67), msalruntime_arm (65), msalruntime_arm64 (67), msalruntime_x86 (65) |

### DllImportResolver registrations (final snapshot)

NativeLibrary field: s_nativeDllResolveMap; table exists: False; entries: none
- NativeInterop Graph (Microsoft.Graph.Authentication): resolver registered = False
- NativeInterop EXO (Default): resolver registered = False

### RuntimeBroker statics (final snapshot)

| Broker copy | Context | Lazy Core created | Core is null | s_initException |
|---|---|---|---|---|
| Graph | Microsoft.Graph.Authentication | True | False | (null) |
| EXO | Default | True | False | (null) |

Per step (Lazy Core created / Core is null, per Broker copy):

- after baseline: no Broker assembly loaded
- after import-graph: no Broker assembly loaded
- after connect-graph-cancel: Graph: created=True, null=False
- after import-exo: Graph: created=True, null=False
- after connect-exo: Graph: created=True, null=False; EXO: created=True, null=False

### AppDomain.AssemblyResolve handlers (invocation order)

Source: System.Runtime.Loader.AssemblyLoadContext.AssemblyResolve (static field)

- after baseline: System.Reflection.Assembly.LoadFromResolveHandler
- after import-graph: System.Reflection.Assembly.LoadFromResolveHandler
- after connect-graph-cancel: System.Reflection.Assembly.LoadFromResolveHandler
- after import-exo: System.Reflection.Assembly.LoadFromResolveHandler
- after connect-exo: System.Reflection.Assembly.LoadFromResolveHandler

### Load contexts (final snapshot)

| Name | Type | Assemblies | Resolving handlers |
|---|---|---|---|
| Default | System.Runtime.Loader.DefaultAssemblyLoadContext | 136 |  |
| Microsoft.Graph.Authentication | Microsoft.Graph.PowerShell.Authentication.Loader.GraphAssemblyLoadContext | 10 |  |

## graph-connect-then-exo-disablewam

Steps: baseline -> import-graph -> connect-graph -> import-exo -> connect-exo-disablewam. Instruction given: Sign in at the Graph WAM prompt. EXO then opens a browser sign-in (no WAM); sign in or cancel.

Child script version 2.3.

### Steps

| Step | Outcome | Exception type | Message (first line) |
|---|---|---|---|
| baseline | ok |  |  |
| import-graph | ok |  |  |
| connect-graph | ok |  |  |
| import-exo | ok |  |  |
| connect-exo-disablewam | ok |  |  |

### Final snapshot (after connect-exo-disablewam)

| Assembly | Version | Context | Owner | Location |
|---|---|---|---|---|
| Microsoft.Identity.Client (duplicate) | 4.90.0.0 | Default | EXO | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client (duplicate) | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client.Broker (duplicate) | 4.85.2.0 | Default | EXO | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.Broker (duplicate) | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.NativeInterop | 0.20.7.0 | Microsoft.Graph.Authentication | Graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.IdentityModel.Abstractions (duplicate) | 8.22.0.0 | Default | EXO | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.IdentityModel.Abstractions.dll |
| Microsoft.IdentityModel.Abstractions (duplicate) | 8.18.0.0 | Microsoft.Graph.Authentication | Graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.IdentityModel.Abstractions.dll |
| Azure.Identity | 1.18.0.0 | Microsoft.Graph.Authentication | Graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Azure.Identity.dll |

<details><summary>All tracked assemblies in the final snapshot</summary>

| Assembly | Version | Context | Owner | First seen | Location |
|---|---|---|---|---|---|
| Azure.Core | 1.51.1.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Azure.Core.dll |
| Azure.Identity | 1.18.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Azure.Identity.dll |
| Azure.Identity.Broker | 1.4.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Azure.Identity.Broker.dll |
| Microsoft.Exchange.Management.AdminApiProvider | 15.0.0.0 | Default | EXO | import-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Exchange.Management.AdminApiProvider.dll |
| Microsoft.Exchange.Management.ExoPowershellGalleryModule | 15.0.0.0 | Default | EXO | import-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Exchange.Management.ExoPowershellGalleryModule.dll |
| Microsoft.Exchange.Management.RestApiClient | 15.0.0.0 | Default | EXO | import-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Exchange.Management.RestApiClient.dll |
| Microsoft.Graph.Authentication | 2.42.0.0 | Default | Graph | import-graph | Microsoft.Graph.Authentication\2.42.0\Microsoft.Graph.Authentication.dll |
| Microsoft.Graph.Authentication.Core | 2.42.0.0 | Microsoft.Graph.Authentication | Graph | import-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Graph.Authentication.Core.dll |
| Microsoft.Graph.Authentication.Loader | 2.42.0.0 | Default | Graph | import-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Graph.Authentication.Loader.dll |
| Microsoft.Identity.Client (duplicate) | 4.90.0.0 | Default | EXO | connect-exo-disablewam | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client (duplicate) | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client.Broker (duplicate) | 4.85.2.0 | Default | EXO | connect-exo-disablewam | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.Broker (duplicate) | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.Extensions.Msal | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Identity.Client.Extensions.Msal.dll |
| Microsoft.Identity.Client.NativeInterop | 0.20.7.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.IdentityModel.Abstractions (duplicate) | 8.22.0.0 | Default | EXO | connect-exo-disablewam | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.IdentityModel.Abstractions.dll |
| Microsoft.IdentityModel.Abstractions (duplicate) | 8.18.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.IdentityModel.Abstractions.dll |

</details>

### Native msalruntime

Count in final snapshot: 1
- Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll (first mapped after connect-graph; file version not set; base 0x7FFE05330000)

Per step (count, then the bare-name resolution result):

- after baseline: 0; nothing mapped under that name
- after import-graph: 0; nothing mapped under that name
- after connect-graph: 1 (Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); GetModuleHandleW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); LoadLibraryW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll), same handle: True, freed: True
- after import-exo: 1 (Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); GetModuleHandleW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); LoadLibraryW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll), same handle: True, freed: True
- after connect-exo-disablewam: 1 (Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); GetModuleHandleW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); LoadLibraryW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll), same handle: True, freed: True

### DllImport targets in each loaded Microsoft.Identity.Client.NativeInterop (final snapshot)

| NativeInterop copy | Context | P/Invokes | Library names (count) |
|---|---|---|---|
| Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.Identity.Client.NativeInterop.dll | Microsoft.Graph.Authentication | 269 | kernel32 (1), libc (4), msalruntime (67), msalruntime_arm (65), msalruntime_arm64 (67), msalruntime_x86 (65) |

### DllImportResolver registrations (final snapshot)

NativeLibrary field: s_nativeDllResolveMap; table exists: False; entries: none
- NativeInterop Graph (Microsoft.Graph.Authentication): resolver registered = False

### RuntimeBroker statics (final snapshot)

| Broker copy | Context | Lazy Core created | Core is null | s_initException |
|---|---|---|---|---|
| Graph | Microsoft.Graph.Authentication | True | False | (null) |
| EXO | Default | False |  | (null) |

Per step (Lazy Core created / Core is null, per Broker copy):

- after baseline: no Broker assembly loaded
- after import-graph: no Broker assembly loaded
- after connect-graph: Graph: created=True, null=False
- after import-exo: Graph: created=True, null=False
- after connect-exo-disablewam: Graph: created=True, null=False; EXO: created=False, null=

### AppDomain.AssemblyResolve handlers (invocation order)

Source: System.Runtime.Loader.AssemblyLoadContext.AssemblyResolve (static field)

- after baseline: System.Reflection.Assembly.LoadFromResolveHandler
- after import-graph: System.Reflection.Assembly.LoadFromResolveHandler
- after connect-graph: System.Reflection.Assembly.LoadFromResolveHandler
- after import-exo: System.Reflection.Assembly.LoadFromResolveHandler
- after connect-exo-disablewam: System.Reflection.Assembly.LoadFromResolveHandler

### Load contexts (final snapshot)

| Name | Type | Assemblies | Resolving handlers |
|---|---|---|---|
| Default | System.Runtime.Loader.DefaultAssemblyLoadContext | 133 |  |
| Microsoft.Graph.Authentication | Microsoft.Graph.PowerShell.Authentication.Loader.GraphAssemblyLoadContext | 10 |  |

## graph-accesstoken-then-exo

Steps: baseline -> import-graph -> connect-graph-accesstoken -> import-exo -> connect-exo. Instruction given: First an Az browser sign-in in the harness (it fetches a Graph token without WAM), then an EXO WAM prompt in the window: sign in or cancel.

Child script version 2.3.

### Steps

| Step | Outcome | Exception type | Message (first line) |
|---|---|---|---|
| baseline | ok |  |  |
| import-graph | ok |  |  |
| connect-graph-accesstoken | ok |  |  |
| import-exo | ok |  |  |
| connect-exo | ok |  |  |

### Final snapshot (after connect-exo)

| Assembly | Version | Context | Owner | Location |
|---|---|---|---|---|
| Microsoft.Identity.Client (duplicate) | 4.90.0.0 | Default | EXO | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client (duplicate) | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client.Broker | 4.85.2.0 | Default | EXO | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.NativeInterop | 0.20.6.0 | Default | EXO | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.IdentityModel.Abstractions | 8.22.0.0 | Default | EXO | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.IdentityModel.Abstractions.dll |
| Azure.Identity | 1.18.0.0 | Microsoft.Graph.Authentication | Graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Azure.Identity.dll |

<details><summary>All tracked assemblies in the final snapshot</summary>

| Assembly | Version | Context | Owner | First seen | Location |
|---|---|---|---|---|---|
| Azure.Core | 1.51.1.0 | Microsoft.Graph.Authentication | Graph | connect-graph-accesstoken | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Azure.Core.dll |
| Azure.Identity | 1.18.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph-accesstoken | Microsoft.Graph.Authentication\2.42.0\Dependencies\Azure.Identity.dll |
| Microsoft.Exchange.Management.AdminApiProvider | 15.0.0.0 | Default | EXO | import-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Exchange.Management.AdminApiProvider.dll |
| Microsoft.Exchange.Management.ExoPowershellGalleryModule | 15.0.0.0 | Default | EXO | import-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Exchange.Management.ExoPowershellGalleryModule.dll |
| Microsoft.Exchange.Management.RestApiClient | 15.0.0.0 | Default | EXO | import-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Exchange.Management.RestApiClient.dll |
| Microsoft.Graph.Authentication | 2.42.0.0 | Default | Graph | import-graph | Microsoft.Graph.Authentication\2.42.0\Microsoft.Graph.Authentication.dll |
| Microsoft.Graph.Authentication.Core | 2.42.0.0 | Microsoft.Graph.Authentication | Graph | import-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Graph.Authentication.Core.dll |
| Microsoft.Graph.Authentication.Loader | 2.42.0.0 | Default | Graph | import-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Graph.Authentication.Loader.dll |
| Microsoft.Identity.Client (duplicate) | 4.90.0.0 | Default | EXO | connect-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client (duplicate) | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph-accesstoken | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client.Broker | 4.85.2.0 | Default | EXO | connect-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.Extensions.Msal | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph-accesstoken | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Identity.Client.Extensions.Msal.dll |
| Microsoft.Identity.Client.NativeInterop | 0.20.6.0 | Default | EXO | connect-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.IdentityModel.Abstractions | 8.22.0.0 | Default | EXO | connect-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.IdentityModel.Abstractions.dll |

</details>

### Native msalruntime

Count in final snapshot: 1
- EXO: ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll (first mapped after connect-exo; file version not set; base 0x7FFDFEDB0000)

Per step (count, then the bare-name resolution result):

- after baseline: 0; nothing mapped under that name
- after import-graph: 0; nothing mapped under that name
- after connect-graph-accesstoken: 0; nothing mapped under that name
- after import-exo: 0; nothing mapped under that name
- after connect-exo: 1 (EXO: ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll); GetModuleHandleW -> EXO (ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll); LoadLibraryW -> EXO (ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll), same handle: True, freed: True

### DllImport targets in each loaded Microsoft.Identity.Client.NativeInterop (final snapshot)

| NativeInterop copy | Context | P/Invokes | Library names (count) |
|---|---|---|---|
| EXO: ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.NativeInterop.dll | Default | 269 | kernel32 (1), libc (4), msalruntime (67), msalruntime_arm (65), msalruntime_arm64 (67), msalruntime_x86 (65) |

### DllImportResolver registrations (final snapshot)

NativeLibrary field: s_nativeDllResolveMap; table exists: False; entries: none
- NativeInterop EXO (Default): resolver registered = False

### RuntimeBroker statics (final snapshot)

| Broker copy | Context | Lazy Core created | Core is null | s_initException |
|---|---|---|---|---|
| EXO | Default | True | False | (null) |

Per step (Lazy Core created / Core is null, per Broker copy):

- after baseline: no Broker assembly loaded
- after import-graph: no Broker assembly loaded
- after connect-graph-accesstoken: no Broker assembly loaded
- after import-exo: no Broker assembly loaded
- after connect-exo: EXO: created=True, null=False

### AppDomain.AssemblyResolve handlers (invocation order)

Source: System.Runtime.Loader.AssemblyLoadContext.AssemblyResolve (static field)

- after baseline: System.Reflection.Assembly.LoadFromResolveHandler
- after import-graph: System.Reflection.Assembly.LoadFromResolveHandler
- after connect-graph-accesstoken: System.Reflection.Assembly.LoadFromResolveHandler
- after import-exo: System.Reflection.Assembly.LoadFromResolveHandler
- after connect-exo: System.Reflection.Assembly.LoadFromResolveHandler

### Load contexts (final snapshot)

| Name | Type | Assemblies | Resolving handlers |
|---|---|---|---|
| Default | System.Runtime.Loader.DefaultAssemblyLoadContext | 130 |  |
| Microsoft.Graph.Authentication | Microsoft.Graph.PowerShell.Authentication.Loader.GraphAssemblyLoadContext | 6 |  |

## exo-then-graph

Steps: baseline -> import-exo -> connect-exo -> import-graph -> connect-graph. Instruction given: Sign in at the EXO WAM prompt. On Graph 2.40.0 Connect-MgGraph then fails before any prompt (WithLogging MissingMethodException); on 2.41.0 or later a Graph prompt is expected: sign in, or cancel.

Child script version 2.3.

### Steps

| Step | Outcome | Exception type | Message (first line) |
|---|---|---|---|
| baseline | ok |  |  |
| import-exo | ok |  |  |
| connect-exo | ok |  |  |
| import-graph | ok |  |  |
| connect-graph | ok |  |  |

### Final snapshot (after connect-graph)

| Assembly | Version | Context | Owner | Location |
|---|---|---|---|---|
| Microsoft.Identity.Client (duplicate) | 4.90.0.0 | Default | EXO | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client (duplicate) | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client.Broker (duplicate) | 4.85.2.0 | Default | EXO | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.Broker (duplicate) | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.NativeInterop (duplicate) | 0.20.6.0 | Default | EXO | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.Identity.Client.NativeInterop (duplicate) | 0.20.7.0 | Microsoft.Graph.Authentication | Graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.IdentityModel.Abstractions (duplicate) | 8.22.0.0 | Default | EXO | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.IdentityModel.Abstractions.dll |
| Microsoft.IdentityModel.Abstractions (duplicate) | 8.18.0.0 | Microsoft.Graph.Authentication | Graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.IdentityModel.Abstractions.dll |
| Azure.Identity | 1.18.0.0 | Microsoft.Graph.Authentication | Graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Azure.Identity.dll |

<details><summary>All tracked assemblies in the final snapshot</summary>

| Assembly | Version | Context | Owner | First seen | Location |
|---|---|---|---|---|---|
| Azure.Core | 1.51.1.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Azure.Core.dll |
| Azure.Identity | 1.18.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Azure.Identity.dll |
| Azure.Identity.Broker | 1.4.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Azure.Identity.Broker.dll |
| Microsoft.Exchange.Management.AdminApiProvider | 15.0.0.0 | Default | EXO | import-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Exchange.Management.AdminApiProvider.dll |
| Microsoft.Exchange.Management.ExoPowershellGalleryModule | 15.0.0.0 | Default | EXO | import-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Exchange.Management.ExoPowershellGalleryModule.dll |
| Microsoft.Exchange.Management.RestApiClient | 15.0.0.0 | Default | EXO | import-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Exchange.Management.RestApiClient.dll |
| Microsoft.Graph.Authentication | 2.42.0.0 | Default | Graph | import-graph | Microsoft.Graph.Authentication\2.42.0\Microsoft.Graph.Authentication.dll |
| Microsoft.Graph.Authentication.Core | 2.42.0.0 | Microsoft.Graph.Authentication | Graph | import-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Graph.Authentication.Core.dll |
| Microsoft.Graph.Authentication.Loader | 2.42.0.0 | Default | Graph | import-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Graph.Authentication.Loader.dll |
| Microsoft.Identity.Client (duplicate) | 4.90.0.0 | Default | EXO | connect-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client (duplicate) | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client.Broker (duplicate) | 4.85.2.0 | Default | EXO | connect-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.Broker (duplicate) | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.Extensions.Msal | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Identity.Client.Extensions.Msal.dll |
| Microsoft.Identity.Client.NativeInterop (duplicate) | 0.20.6.0 | Default | EXO | connect-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.Identity.Client.NativeInterop (duplicate) | 0.20.7.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.IdentityModel.Abstractions (duplicate) | 8.22.0.0 | Default | EXO | connect-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.IdentityModel.Abstractions.dll |
| Microsoft.IdentityModel.Abstractions (duplicate) | 8.18.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.IdentityModel.Abstractions.dll |

</details>

### Native msalruntime

Count in final snapshot: 2
- EXO: ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll (first mapped after connect-exo; file version not set; base 0x7FF984E90000)
- Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll (first mapped after connect-graph; file version not set; base 0x7FF9839D0000)

Per step (count, then the bare-name resolution result):

- after baseline: 0; nothing mapped under that name
- after import-exo: 0; nothing mapped under that name
- after connect-exo: 1 (EXO: ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll); GetModuleHandleW -> EXO (ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll); LoadLibraryW -> EXO (ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll), same handle: True, freed: True
- after import-graph: 1 (EXO: ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll); GetModuleHandleW -> EXO (ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll); LoadLibraryW -> EXO (ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll), same handle: True, freed: True
- after connect-graph: 2 (EXO: ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll; Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); GetModuleHandleW -> EXO (ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll); LoadLibraryW -> EXO (ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll), same handle: True, freed: True

### DllImport targets in each loaded Microsoft.Identity.Client.NativeInterop (final snapshot)

| NativeInterop copy | Context | P/Invokes | Library names (count) |
|---|---|---|---|
| EXO: ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.NativeInterop.dll | Default | 269 | kernel32 (1), libc (4), msalruntime (67), msalruntime_arm (65), msalruntime_arm64 (67), msalruntime_x86 (65) |
| Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.Identity.Client.NativeInterop.dll | Microsoft.Graph.Authentication | 269 | kernel32 (1), libc (4), msalruntime (67), msalruntime_arm (65), msalruntime_arm64 (67), msalruntime_x86 (65) |

### DllImportResolver registrations (final snapshot)

NativeLibrary field: s_nativeDllResolveMap; table exists: False; entries: none
- NativeInterop EXO (Default): resolver registered = False
- NativeInterop Graph (Microsoft.Graph.Authentication): resolver registered = False

### RuntimeBroker statics (final snapshot)

| Broker copy | Context | Lazy Core created | Core is null | s_initException |
|---|---|---|---|---|
| EXO | Default | True | False | (null) |
| Graph | Microsoft.Graph.Authentication | True | False | (null) |

Per step (Lazy Core created / Core is null, per Broker copy):

- after baseline: no Broker assembly loaded
- after import-exo: no Broker assembly loaded
- after connect-exo: EXO: created=True, null=False
- after import-graph: EXO: created=True, null=False
- after connect-graph: EXO: created=True, null=False; Graph: created=True, null=False

### AppDomain.AssemblyResolve handlers (invocation order)

Source: System.Runtime.Loader.AssemblyLoadContext.AssemblyResolve (static field)

- after baseline: System.Reflection.Assembly.LoadFromResolveHandler
- after import-exo: System.Reflection.Assembly.LoadFromResolveHandler
- after connect-exo: System.Reflection.Assembly.LoadFromResolveHandler
- after import-graph: System.Reflection.Assembly.LoadFromResolveHandler
- after connect-graph: System.Reflection.Assembly.LoadFromResolveHandler

### Load contexts (final snapshot)

| Name | Type | Assemblies | Resolving handlers |
|---|---|---|---|
| Default | System.Runtime.Loader.DefaultAssemblyLoadContext | 137 |  |
| Microsoft.Graph.Authentication | Microsoft.Graph.PowerShell.Authentication.Loader.GraphAssemblyLoadContext | 10 |  |

## spo-only

Steps: baseline -> import-spo -> connect-spo. Instruction given: One SharePoint Online prompt (WAM through the patched interop). Sign in.

Child script version 2.3.

### Steps

| Step | Outcome | Exception type | Message (first line) |
|---|---|---|---|
| baseline | ok |  |  |
| import-spo | ok |  |  |
| connect-spo | exception | Microsoft.Online.SharePoint.PowerShell.AuthenticationException | No valid OAuth 2.0 authentication session exists |

Exception detail for connect-spo:

- FullyQualifiedErrorId: Microsoft.Online.SharePoint.PowerShell.AuthenticationException,Microsoft.Online.SharePoint.PowerShell.ConnectSPOService
- top of stack:

```text
at Microsoft.Online.SharePoint.PowerShell.OAuthSession.EnsureValidAuthToken()
at Microsoft.Online.SharePoint.PowerShell.OAuthSession.GetAuthorizationHeaderValue()
at Microsoft.Online.SharePoint.PowerShell.CmdLetContext.CmdLetContext_ExecutingWebRequest(Object sender, WebRequestEventArgs e)
at Microsoft.SharePoint.Client.ClientRuntimeContext.OnExecutingWebRequest(WebRequestEventArgs args)
at Microsoft.SharePoint.Client.ClientContext.FireExecutingWebRequestEventInternal(WebRequestEventArgs args)
at Microsoft.SharePoint.Client.ClientContext.GetWebRequestExecutor()
```

Host stream (transcript excerpt):

```text
WARNING: The type initializer for 'Microsoft.Identity.Client.NativeInterop.API' threw an exception. See https://aka.ms/msal-net-wam#troubleshooting
>> TerminatingError(Connect-SPOService): "No valid OAuth 2.0 authentication session exists"
```

### Final snapshot (after connect-spo)

| Assembly | Version | Context | Owner | Location |
|---|---|---|---|---|
| Microsoft.Identity.Client | 4.82.0.0 | Default | SPO | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client.Broker | 4.82.0.0 | Default | SPO | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.NativeInterop | 0.19.4.0 | Default | SPO | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.IdentityModel.Abstractions | 8.14.0.0 | Default | SPO | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.IdentityModel.Abstractions.dll |
| Azure.Identity |  | (not loaded) |  | (none) |

<details><summary>All tracked assemblies in the final snapshot</summary>

| Assembly | Version | Context | Owner | First seen | Location |
|---|---|---|---|---|---|
| Microsoft.Identity.Client | 4.82.0.0 | Default | SPO | connect-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client.Broker | 4.82.0.0 | Default | SPO | connect-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.NativeInterop | 0.19.4.0 | Default | SPO | connect-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.IdentityModel.Abstractions | 8.14.0.0 | Default | SPO | connect-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.IdentityModel.Abstractions.dll |
| Microsoft.Online.SharePoint.Client.Tenant | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Online.SharePoint.Client.Tenant.dll |
| Microsoft.Online.SharePoint.Migration | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Online.SharePoint.Migration.dll |
| Microsoft.Online.SharePoint.PowerShell | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Online.SharePoint.PowerShell.dll |
| Microsoft.Online.SharePoint.PowerShell.ResourceManager | 16.0.0.0 | Default | SPO | connect-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Online.SharePoint.PowerShell.ResourceManager.dll |
| Microsoft.Online.SharePoint.PowerShell.ResourceManager.Intl | 16.0.0.0 | Default | SPO | connect-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Online.SharePoint.PowerShell.ResourceManager.Intl.dll |
| Microsoft.SharePoint.Client | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.SharePoint.Client.dll |
| Microsoft.SharePoint.Client.Publishing | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.SharePoint.Client.Publishing.dll |
| Microsoft.SharePoint.Client.Runtime | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.SharePoint.Client.Runtime.dll |

</details>

### Native msalruntime

Count in final snapshot: 0

Per step (count, then the bare-name resolution result):

- after baseline: 0; nothing mapped under that name
- after import-spo: 0; nothing mapped under that name
- after connect-spo: 0; nothing mapped under that name

### DllImport targets in each loaded Microsoft.Identity.Client.NativeInterop (final snapshot)

| NativeInterop copy | Context | P/Invokes | Library names (count) |
|---|---|---|---|
| SPO: Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Identity.Client.NativeInterop.dll | Default | 269 | kernel32 (1), libc (4), msalruntime (67), msalruntime_arm (65), msalruntime_arm64 (67), msalruntime_x86 (65) |

### DllImportResolver registrations (final snapshot)

NativeLibrary field: s_nativeDllResolveMap; table exists: False; entries: none
- NativeInterop SPO (Default): resolver registered = False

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
| Default | System.Runtime.Loader.DefaultAssemblyLoadContext | 127 |  |

## spo-then-exo

Steps: baseline -> import-spo -> connect-spo -> import-exo -> connect-exo. Instruction given: SharePoint first: sign in if it prompts (it can fail before any prompt). Then EXO: a failure before any prompt is the point; if a prompt appears, sign in.

Child script version 2.3.

### Steps

| Step | Outcome | Exception type | Message (first line) |
|---|---|---|---|
| baseline | ok |  |  |
| import-spo | ok |  |  |
| connect-spo | exception | Microsoft.Online.SharePoint.PowerShell.AuthenticationException | No valid OAuth 2.0 authentication session exists |
| import-exo | ok |  |  |
| connect-exo | exception | System.IO.FileLoadException | Could not load file or assembly '~\OneDrive\Documents\PowerShell\Modules\ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.dll'. The requested assembly version conflicts with what is already bound in the app domain or specified in the manifest. (0x80131053) |

Exception detail for connect-spo:

- FullyQualifiedErrorId: Microsoft.Online.SharePoint.PowerShell.AuthenticationException,Microsoft.Online.SharePoint.PowerShell.ConnectSPOService
- top of stack:

```text
at Microsoft.Online.SharePoint.PowerShell.OAuthSession.EnsureValidAuthToken()
at Microsoft.Online.SharePoint.PowerShell.OAuthSession.GetAuthorizationHeaderValue()
at Microsoft.Online.SharePoint.PowerShell.CmdLetContext.CmdLetContext_ExecutingWebRequest(Object sender, WebRequestEventArgs e)
at Microsoft.SharePoint.Client.ClientRuntimeContext.OnExecutingWebRequest(WebRequestEventArgs args)
at Microsoft.SharePoint.Client.ClientContext.FireExecutingWebRequestEventInternal(WebRequestEventArgs args)
at Microsoft.SharePoint.Client.ClientContext.GetWebRequestExecutor()
```

Exception detail for connect-exo:

- FullyQualifiedErrorId: Could not load file or assembly '~\OneDrive\Documents\PowerShell\Modules\ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.dll'. The requested assembly version conflicts with what is already bound in the app domain or specified in the manifest. (0x80131053)
- top of stack:

```text
at System.Runtime.Loader.AssemblyLoadContext.LoadFromAssemblyPath(String assemblyPath)
at System.Reflection.Assembly.LoadFromResolveHandler(Object sender, ResolveEventArgs args)
at System.Runtime.Loader.AssemblyLoadContext.InvokeResolveEvent(ResolveEventHandler eventHandler, RuntimeAssembly assembly, String name)
at System.Runtime.Loader.AssemblyLoadContext.OnAssemblyResolve(RuntimeAssembly* pAssembly, Char* assemblyFullName, RuntimeAssembly* ppResult, Exception* pException)
```

Host stream (transcript excerpt):

```text
WARNING: The type initializer for 'Microsoft.Identity.Client.NativeInterop.API' threw an exception. See https://aka.ms/msal-net-wam#troubleshooting
>> TerminatingError(Connect-SPOService): "No valid OAuth 2.0 authentication session exists"
PS>TerminatingError(Get-ConnectionContext): "Could not load file or assembly 'Microsoft.Identity.Client, Version=4.90.0.0, Culture=neutral, PublicKeyToken=0a613f4dd989e8ae'. The requested assembly version conflicts with what is already bound in the app domain or specified in the manifest. (0x80131053)"
PS>TerminatingError(): "Could not load file or assembly '~\OneDrive\Documents\PowerShell\Modules\ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.dll'. The requested assembly version conflicts with what is already bound in the app domain or specified in the manifest. (0x80131053)"
>> TerminatingError(): "Could not load file or assembly '~\OneDrive\Documents\PowerShell\Modules\ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.dll'. The requested assembly version conflicts with what is already bound in the app domain or specified in the manifest. (0x80131053)"
```

### Final snapshot (after connect-exo)

| Assembly | Version | Context | Owner | Location |
|---|---|---|---|---|
| Microsoft.Identity.Client | 4.82.0.0 | Default | SPO | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client.Broker | 4.82.0.0 | Default | SPO | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.NativeInterop | 0.19.4.0 | Default | SPO | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.IdentityModel.Abstractions | 8.14.0.0 | Default | SPO | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.IdentityModel.Abstractions.dll |
| Azure.Identity |  | (not loaded) |  | (none) |

<details><summary>All tracked assemblies in the final snapshot</summary>

| Assembly | Version | Context | Owner | First seen | Location |
|---|---|---|---|---|---|
| Microsoft.Exchange.Management.AdminApiProvider | 15.0.0.0 | Default | EXO | import-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Exchange.Management.AdminApiProvider.dll |
| Microsoft.Exchange.Management.ExoPowershellGalleryModule | 15.0.0.0 | Default | EXO | import-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Exchange.Management.ExoPowershellGalleryModule.dll |
| Microsoft.Exchange.Management.RestApiClient | 15.0.0.0 | Default | EXO | import-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Exchange.Management.RestApiClient.dll |
| Microsoft.Identity.Client | 4.82.0.0 | Default | SPO | connect-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client.Broker | 4.82.0.0 | Default | SPO | connect-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.NativeInterop | 0.19.4.0 | Default | SPO | connect-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.IdentityModel.Abstractions | 8.14.0.0 | Default | SPO | connect-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.IdentityModel.Abstractions.dll |
| Microsoft.Online.SharePoint.Client.Tenant | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Online.SharePoint.Client.Tenant.dll |
| Microsoft.Online.SharePoint.Migration | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Online.SharePoint.Migration.dll |
| Microsoft.Online.SharePoint.PowerShell | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Online.SharePoint.PowerShell.dll |
| Microsoft.Online.SharePoint.PowerShell.ResourceManager | 16.0.0.0 | Default | SPO | connect-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Online.SharePoint.PowerShell.ResourceManager.dll |
| Microsoft.Online.SharePoint.PowerShell.ResourceManager.Intl | 16.0.0.0 | Default | SPO | connect-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Online.SharePoint.PowerShell.ResourceManager.Intl.dll |
| Microsoft.SharePoint.Client | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.SharePoint.Client.dll |
| Microsoft.SharePoint.Client.Publishing | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.SharePoint.Client.Publishing.dll |
| Microsoft.SharePoint.Client.Runtime | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.SharePoint.Client.Runtime.dll |

</details>

### Native msalruntime

Count in final snapshot: 0

Per step (count, then the bare-name resolution result):

- after baseline: 0; nothing mapped under that name
- after import-spo: 0; nothing mapped under that name
- after connect-spo: 0; nothing mapped under that name
- after import-exo: 0; nothing mapped under that name
- after connect-exo: 0; nothing mapped under that name

### DllImport targets in each loaded Microsoft.Identity.Client.NativeInterop (final snapshot)

| NativeInterop copy | Context | P/Invokes | Library names (count) |
|---|---|---|---|
| SPO: Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Identity.Client.NativeInterop.dll | Default | 269 | kernel32 (1), libc (4), msalruntime (67), msalruntime_arm (65), msalruntime_arm64 (67), msalruntime_x86 (65) |

### DllImportResolver registrations (final snapshot)

NativeLibrary field: s_nativeDllResolveMap; table exists: False; entries: none
- NativeInterop SPO (Default): resolver registered = False

### RuntimeBroker statics (final snapshot)

| Broker copy | Context | Lazy Core created | Core is null | s_initException |
|---|---|---|---|---|
| SPO | Default | False |  | (null) |

Per step (Lazy Core created / Core is null, per Broker copy):

- after baseline: no Broker assembly loaded
- after import-spo: no Broker assembly loaded
- after connect-spo: SPO: created=False, null=
- after import-exo: SPO: created=False, null=
- after connect-exo: SPO: created=False, null=

### AppDomain.AssemblyResolve handlers (invocation order)

Source: System.Runtime.Loader.AssemblyLoadContext.AssemblyResolve (static field)

- after baseline: System.Reflection.Assembly.LoadFromResolveHandler
- after import-spo: System.Reflection.Assembly.LoadFromResolveHandler
- after connect-spo: System.Reflection.Assembly.LoadFromResolveHandler
- after import-exo: System.Reflection.Assembly.LoadFromResolveHandler
- after connect-exo: System.Reflection.Assembly.LoadFromResolveHandler

### Load contexts (final snapshot)

| Name | Type | Assemblies | Resolving handlers |
|---|---|---|---|
| Default | System.Runtime.Loader.DefaultAssemblyLoadContext | 144 |  |

## exo-then-spo

Steps: baseline -> import-exo -> connect-exo -> import-spo -> connect-spo. Instruction given: EXO prompt first: sign in. Then SharePoint: sign in if it prompts.

Child script version 2.3.

### Steps

| Step | Outcome | Exception type | Message (first line) |
|---|---|---|---|
| baseline | ok |  |  |
| import-exo | ok |  |  |
| connect-exo | ok |  |  |
| import-spo | ok |  |  |
| connect-spo | ok |  |  |

### Final snapshot (after connect-spo)

| Assembly | Version | Context | Owner | Location |
|---|---|---|---|---|
| Microsoft.Identity.Client | 4.90.0.0 | Default | EXO | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client.Broker | 4.85.2.0 | Default | EXO | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.NativeInterop | 0.20.6.0 | Default | EXO | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.IdentityModel.Abstractions | 8.22.0.0 | Default | EXO | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.IdentityModel.Abstractions.dll |
| Azure.Identity |  | (not loaded) |  | (none) |

<details><summary>All tracked assemblies in the final snapshot</summary>

| Assembly | Version | Context | Owner | First seen | Location |
|---|---|---|---|---|---|
| Microsoft.Exchange.Management.AdminApiProvider | 15.0.0.0 | Default | EXO | import-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Exchange.Management.AdminApiProvider.dll |
| Microsoft.Exchange.Management.ExoPowershellGalleryModule | 15.0.0.0 | Default | EXO | import-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Exchange.Management.ExoPowershellGalleryModule.dll |
| Microsoft.Exchange.Management.RestApiClient | 15.0.0.0 | Default | EXO | import-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Exchange.Management.RestApiClient.dll |
| Microsoft.Identity.Client | 4.90.0.0 | Default | EXO | connect-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client.Broker | 4.85.2.0 | Default | EXO | connect-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.NativeInterop | 0.20.6.0 | Default | EXO | connect-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.IdentityModel.Abstractions | 8.22.0.0 | Default | EXO | connect-exo | ExchangeOnlineManagement\3.11.1\netCore\Microsoft.IdentityModel.Abstractions.dll |
| Microsoft.Online.SharePoint.Client.Tenant | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Online.SharePoint.Client.Tenant.dll |
| Microsoft.Online.SharePoint.Migration | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Online.SharePoint.Migration.dll |
| Microsoft.Online.SharePoint.PowerShell | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Online.SharePoint.PowerShell.dll |
| Microsoft.Online.SharePoint.PowerShell.ResourceManager | 16.0.0.0 | Default | SPO | connect-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Online.SharePoint.PowerShell.ResourceManager.dll |
| Microsoft.SharePoint.Client | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.SharePoint.Client.dll |
| Microsoft.SharePoint.Client.Publishing | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.SharePoint.Client.Publishing.dll |
| Microsoft.SharePoint.Client.Runtime | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.SharePoint.Client.Runtime.dll |

</details>

### Native msalruntime

Count in final snapshot: 1
- EXO: ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll (first mapped after connect-exo; file version not set; base 0x7FFD21830000)

Per step (count, then the bare-name resolution result):

- after baseline: 0; nothing mapped under that name
- after import-exo: 0; nothing mapped under that name
- after connect-exo: 1 (EXO: ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll); GetModuleHandleW -> EXO (ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll); LoadLibraryW -> EXO (ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll), same handle: True, freed: True
- after import-spo: 1 (EXO: ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll); GetModuleHandleW -> EXO (ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll); LoadLibraryW -> EXO (ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll), same handle: True, freed: True
- after connect-spo: 1 (EXO: ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll); GetModuleHandleW -> EXO (ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll); LoadLibraryW -> EXO (ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll), same handle: True, freed: True

### DllImport targets in each loaded Microsoft.Identity.Client.NativeInterop (final snapshot)

| NativeInterop copy | Context | P/Invokes | Library names (count) |
|---|---|---|---|
| EXO: ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.NativeInterop.dll | Default | 269 | kernel32 (1), libc (4), msalruntime (67), msalruntime_arm (65), msalruntime_arm64 (67), msalruntime_x86 (65) |

### DllImportResolver registrations (final snapshot)

NativeLibrary field: s_nativeDllResolveMap; table exists: False; entries: none
- NativeInterop EXO (Default): resolver registered = False

### RuntimeBroker statics (final snapshot)

| Broker copy | Context | Lazy Core created | Core is null | s_initException |
|---|---|---|---|---|
| EXO | Default | True | False | (null) |

Per step (Lazy Core created / Core is null, per Broker copy):

- after baseline: no Broker assembly loaded
- after import-exo: no Broker assembly loaded
- after connect-exo: EXO: created=True, null=False
- after import-spo: EXO: created=True, null=False
- after connect-spo: EXO: created=True, null=False

### AppDomain.AssemblyResolve handlers (invocation order)

Source: System.Runtime.Loader.AssemblyLoadContext.AssemblyResolve (static field)

- after baseline: System.Reflection.Assembly.LoadFromResolveHandler
- after import-exo: System.Reflection.Assembly.LoadFromResolveHandler
- after connect-exo: System.Reflection.Assembly.LoadFromResolveHandler
- after import-spo: System.Reflection.Assembly.LoadFromResolveHandler
- after connect-spo: System.Reflection.Assembly.LoadFromResolveHandler

### Load contexts (final snapshot)

| Name | Type | Assemblies | Resolving handlers |
|---|---|---|---|
| Default | System.Runtime.Loader.DefaultAssemblyLoadContext | 145 |  |

## graph-then-spo

Steps: baseline -> import-graph -> connect-graph -> import-spo -> connect-spo. Instruction given: Graph signs in (silently if WAM holds the account). Then SharePoint: sign in if it prompts.

Child script version 2.3.

### Steps

| Step | Outcome | Exception type | Message (first line) |
|---|---|---|---|
| baseline | ok |  |  |
| import-graph | ok |  |  |
| connect-graph | ok |  |  |
| import-spo | ok |  |  |
| connect-spo | exception | Microsoft.Online.SharePoint.PowerShell.AuthenticationException | No valid OAuth 2.0 authentication session exists |

Exception detail for connect-spo:

- FullyQualifiedErrorId: Microsoft.Online.SharePoint.PowerShell.AuthenticationException,Microsoft.Online.SharePoint.PowerShell.ConnectSPOService
- top of stack:

```text
at Microsoft.Online.SharePoint.PowerShell.OAuthSession.EnsureValidAuthToken()
at Microsoft.Online.SharePoint.PowerShell.OAuthSession.GetAuthorizationHeaderValue()
at Microsoft.Online.SharePoint.PowerShell.CmdLetContext.CmdLetContext_ExecutingWebRequest(Object sender, WebRequestEventArgs e)
at Microsoft.SharePoint.Client.ClientRuntimeContext.OnExecutingWebRequest(WebRequestEventArgs args)
at Microsoft.SharePoint.Client.ClientContext.FireExecutingWebRequestEventInternal(WebRequestEventArgs args)
at Microsoft.SharePoint.Client.ClientContext.GetWebRequestExecutor()
```

Host stream (transcript excerpt):

```text
WARNING: The type initializer for 'Microsoft.Identity.Client.NativeInterop.API' threw an exception. See https://aka.ms/msal-net-wam#troubleshooting
>> TerminatingError(Connect-SPOService): "No valid OAuth 2.0 authentication session exists"
```

### Final snapshot (after connect-spo)

| Assembly | Version | Context | Owner | Location |
|---|---|---|---|---|
| Microsoft.Identity.Client (duplicate) | 4.82.0.0 | Default | SPO | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client (duplicate) | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client.Broker (duplicate) | 4.82.0.0 | Default | SPO | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.Broker (duplicate) | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.NativeInterop (duplicate) | 0.19.4.0 | Default | SPO | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.Identity.Client.NativeInterop (duplicate) | 0.20.7.0 | Microsoft.Graph.Authentication | Graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.IdentityModel.Abstractions (duplicate) | 8.14.0.0 | Default | SPO | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.IdentityModel.Abstractions.dll |
| Microsoft.IdentityModel.Abstractions (duplicate) | 8.18.0.0 | Microsoft.Graph.Authentication | Graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.IdentityModel.Abstractions.dll |
| Azure.Identity | 1.18.0.0 | Microsoft.Graph.Authentication | Graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Azure.Identity.dll |

<details><summary>All tracked assemblies in the final snapshot</summary>

| Assembly | Version | Context | Owner | First seen | Location |
|---|---|---|---|---|---|
| Azure.Core | 1.51.1.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Azure.Core.dll |
| Azure.Identity | 1.18.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Azure.Identity.dll |
| Azure.Identity.Broker | 1.4.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Azure.Identity.Broker.dll |
| Microsoft.Graph.Authentication | 2.42.0.0 | Default | Graph | import-graph | Microsoft.Graph.Authentication\2.42.0\Microsoft.Graph.Authentication.dll |
| Microsoft.Graph.Authentication.Core | 2.42.0.0 | Microsoft.Graph.Authentication | Graph | import-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Graph.Authentication.Core.dll |
| Microsoft.Graph.Authentication.Loader | 2.42.0.0 | Default | Graph | import-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Graph.Authentication.Loader.dll |
| Microsoft.Identity.Client (duplicate) | 4.82.0.0 | Default | SPO | connect-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client (duplicate) | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client.Broker (duplicate) | 4.82.0.0 | Default | SPO | connect-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.Broker (duplicate) | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.Extensions.Msal | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Identity.Client.Extensions.Msal.dll |
| Microsoft.Identity.Client.NativeInterop (duplicate) | 0.19.4.0 | Default | SPO | connect-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.Identity.Client.NativeInterop (duplicate) | 0.20.7.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.IdentityModel.Abstractions (duplicate) | 8.14.0.0 | Default | SPO | connect-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.IdentityModel.Abstractions.dll |
| Microsoft.IdentityModel.Abstractions (duplicate) | 8.18.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.IdentityModel.Abstractions.dll |
| Microsoft.Online.SharePoint.Client.Tenant | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Online.SharePoint.Client.Tenant.dll |
| Microsoft.Online.SharePoint.Migration | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Online.SharePoint.Migration.dll |
| Microsoft.Online.SharePoint.PowerShell | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Online.SharePoint.PowerShell.dll |
| Microsoft.Online.SharePoint.PowerShell.ResourceManager | 16.0.0.0 | Default | SPO | connect-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Online.SharePoint.PowerShell.ResourceManager.dll |
| Microsoft.Online.SharePoint.PowerShell.ResourceManager.Intl | 16.0.0.0 | Default | SPO | connect-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Online.SharePoint.PowerShell.ResourceManager.Intl.dll |
| Microsoft.SharePoint.Client | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.SharePoint.Client.dll |
| Microsoft.SharePoint.Client.Publishing | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.SharePoint.Client.Publishing.dll |
| Microsoft.SharePoint.Client.Runtime | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.SharePoint.Client.Runtime.dll |

</details>

### Native msalruntime

Count in final snapshot: 1
- Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll (first mapped after connect-graph; file version not set; base 0x7FFDF1A60000)

Per step (count, then the bare-name resolution result):

- after baseline: 0; nothing mapped under that name
- after import-graph: 0; nothing mapped under that name
- after connect-graph: 1 (Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); GetModuleHandleW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); LoadLibraryW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll), same handle: True, freed: True
- after import-spo: 1 (Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); GetModuleHandleW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); LoadLibraryW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll), same handle: True, freed: True
- after connect-spo: 1 (Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); GetModuleHandleW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); LoadLibraryW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll), same handle: True, freed: True

### DllImport targets in each loaded Microsoft.Identity.Client.NativeInterop (final snapshot)

| NativeInterop copy | Context | P/Invokes | Library names (count) |
|---|---|---|---|
| Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.Identity.Client.NativeInterop.dll | Microsoft.Graph.Authentication | 269 | kernel32 (1), libc (4), msalruntime (67), msalruntime_arm (65), msalruntime_arm64 (67), msalruntime_x86 (65) |
| SPO: Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Identity.Client.NativeInterop.dll | Default | 269 | kernel32 (1), libc (4), msalruntime (67), msalruntime_arm (65), msalruntime_arm64 (67), msalruntime_x86 (65) |

### DllImportResolver registrations (final snapshot)

NativeLibrary field: s_nativeDllResolveMap; table exists: False; entries: none
- NativeInterop Graph (Microsoft.Graph.Authentication): resolver registered = False
- NativeInterop SPO (Default): resolver registered = False

### RuntimeBroker statics (final snapshot)

| Broker copy | Context | Lazy Core created | Core is null | s_initException |
|---|---|---|---|---|
| Graph | Microsoft.Graph.Authentication | True | False | (null) |
| SPO | Default | False |  | (null) |

Per step (Lazy Core created / Core is null, per Broker copy):

- after baseline: no Broker assembly loaded
- after import-graph: no Broker assembly loaded
- after connect-graph: Graph: created=True, null=False
- after import-spo: Graph: created=True, null=False
- after connect-spo: Graph: created=True, null=False; SPO: created=False, null=

### AppDomain.AssemblyResolve handlers (invocation order)

Source: System.Runtime.Loader.AssemblyLoadContext.AssemblyResolve (static field)

- after baseline: System.Reflection.Assembly.LoadFromResolveHandler
- after import-graph: System.Reflection.Assembly.LoadFromResolveHandler
- after connect-graph: System.Reflection.Assembly.LoadFromResolveHandler
- after import-spo: System.Reflection.Assembly.LoadFromResolveHandler
- after connect-spo: System.Reflection.Assembly.LoadFromResolveHandler

### Load contexts (final snapshot)

| Name | Type | Assemblies | Resolving handlers |
|---|---|---|---|
| Default | System.Runtime.Loader.DefaultAssemblyLoadContext | 140 |  |
| Microsoft.Graph.Authentication | Microsoft.Graph.PowerShell.Authentication.Loader.GraphAssemblyLoadContext | 10 |  |

## spo-then-graph

Steps: baseline -> import-spo -> connect-spo -> import-graph -> connect-graph. Instruction given: SharePoint first: sign in if it prompts (it can fail before any prompt). Then Graph signs in (silently if WAM holds the account).

Child script version 2.3.

### Steps

| Step | Outcome | Exception type | Message (first line) |
|---|---|---|---|
| baseline | ok |  |  |
| import-spo | ok |  |  |
| connect-spo | exception | Microsoft.Online.SharePoint.PowerShell.AuthenticationException | No valid OAuth 2.0 authentication session exists |
| import-graph | ok |  |  |
| connect-graph | ok |  |  |

Exception detail for connect-spo:

- FullyQualifiedErrorId: Microsoft.Online.SharePoint.PowerShell.AuthenticationException,Microsoft.Online.SharePoint.PowerShell.ConnectSPOService
- top of stack:

```text
at Microsoft.Online.SharePoint.PowerShell.OAuthSession.EnsureValidAuthToken()
at Microsoft.Online.SharePoint.PowerShell.OAuthSession.GetAuthorizationHeaderValue()
at Microsoft.Online.SharePoint.PowerShell.CmdLetContext.CmdLetContext_ExecutingWebRequest(Object sender, WebRequestEventArgs e)
at Microsoft.SharePoint.Client.ClientRuntimeContext.OnExecutingWebRequest(WebRequestEventArgs args)
at Microsoft.SharePoint.Client.ClientContext.FireExecutingWebRequestEventInternal(WebRequestEventArgs args)
at Microsoft.SharePoint.Client.ClientContext.GetWebRequestExecutor()
```

Host stream (transcript excerpt):

```text
WARNING: The type initializer for 'Microsoft.Identity.Client.NativeInterop.API' threw an exception. See https://aka.ms/msal-net-wam#troubleshooting
>> TerminatingError(Connect-SPOService): "No valid OAuth 2.0 authentication session exists"
```

### Final snapshot (after connect-graph)

| Assembly | Version | Context | Owner | Location |
|---|---|---|---|---|
| Microsoft.Identity.Client (duplicate) | 4.82.0.0 | Default | SPO | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client (duplicate) | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client.Broker (duplicate) | 4.82.0.0 | Default | SPO | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.Broker (duplicate) | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.NativeInterop (duplicate) | 0.19.4.0 | Default | SPO | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.Identity.Client.NativeInterop (duplicate) | 0.20.7.0 | Microsoft.Graph.Authentication | Graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.IdentityModel.Abstractions (duplicate) | 8.14.0.0 | Default | SPO | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.IdentityModel.Abstractions.dll |
| Microsoft.IdentityModel.Abstractions (duplicate) | 8.18.0.0 | Microsoft.Graph.Authentication | Graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.IdentityModel.Abstractions.dll |
| Azure.Identity | 1.18.0.0 | Microsoft.Graph.Authentication | Graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Azure.Identity.dll |

<details><summary>All tracked assemblies in the final snapshot</summary>

| Assembly | Version | Context | Owner | First seen | Location |
|---|---|---|---|---|---|
| Azure.Core | 1.51.1.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Azure.Core.dll |
| Azure.Identity | 1.18.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Azure.Identity.dll |
| Azure.Identity.Broker | 1.4.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Azure.Identity.Broker.dll |
| Microsoft.Graph.Authentication | 2.42.0.0 | Default | Graph | import-graph | Microsoft.Graph.Authentication\2.42.0\Microsoft.Graph.Authentication.dll |
| Microsoft.Graph.Authentication.Core | 2.42.0.0 | Microsoft.Graph.Authentication | Graph | import-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Graph.Authentication.Core.dll |
| Microsoft.Graph.Authentication.Loader | 2.42.0.0 | Default | Graph | import-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Graph.Authentication.Loader.dll |
| Microsoft.Identity.Client (duplicate) | 4.82.0.0 | Default | SPO | connect-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client (duplicate) | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Identity.Client.dll |
| Microsoft.Identity.Client.Broker (duplicate) | 4.82.0.0 | Default | SPO | connect-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.Broker (duplicate) | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.Identity.Client.Broker.dll |
| Microsoft.Identity.Client.Extensions.Msal | 4.92.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Core\Microsoft.Identity.Client.Extensions.Msal.dll |
| Microsoft.Identity.Client.NativeInterop (duplicate) | 0.19.4.0 | Default | SPO | connect-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.Identity.Client.NativeInterop (duplicate) | 0.20.7.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.Identity.Client.NativeInterop.dll |
| Microsoft.IdentityModel.Abstractions (duplicate) | 8.14.0.0 | Default | SPO | connect-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.IdentityModel.Abstractions.dll |
| Microsoft.IdentityModel.Abstractions (duplicate) | 8.18.0.0 | Microsoft.Graph.Authentication | Graph | connect-graph | Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.IdentityModel.Abstractions.dll |
| Microsoft.Online.SharePoint.Client.Tenant | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Online.SharePoint.Client.Tenant.dll |
| Microsoft.Online.SharePoint.Migration | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Online.SharePoint.Migration.dll |
| Microsoft.Online.SharePoint.PowerShell | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Online.SharePoint.PowerShell.dll |
| Microsoft.Online.SharePoint.PowerShell.ResourceManager | 16.0.0.0 | Default | SPO | connect-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Online.SharePoint.PowerShell.ResourceManager.dll |
| Microsoft.Online.SharePoint.PowerShell.ResourceManager.Intl | 16.0.0.0 | Default | SPO | connect-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Online.SharePoint.PowerShell.ResourceManager.Intl.dll |
| Microsoft.SharePoint.Client | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.SharePoint.Client.dll |
| Microsoft.SharePoint.Client.Publishing | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.SharePoint.Client.Publishing.dll |
| Microsoft.SharePoint.Client.Runtime | 16.0.0.0 | Default | SPO | import-spo | Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.SharePoint.Client.Runtime.dll |

</details>

### Native msalruntime

Count in final snapshot: 1
- Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll (first mapped after connect-graph; file version not set; base 0x7FFD21520000)

Per step (count, then the bare-name resolution result):

- after baseline: 0; nothing mapped under that name
- after import-spo: 0; nothing mapped under that name
- after connect-spo: 0; nothing mapped under that name
- after import-graph: 0; nothing mapped under that name
- after connect-graph: 1 (Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); GetModuleHandleW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); LoadLibraryW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll), same handle: True, freed: True

### DllImport targets in each loaded Microsoft.Identity.Client.NativeInterop (final snapshot)

| NativeInterop copy | Context | P/Invokes | Library names (count) |
|---|---|---|---|
| SPO: Microsoft.Online.SharePoint.PowerShell\16.0.27911.12001\Microsoft.Identity.Client.NativeInterop.dll | Default | 269 | kernel32 (1), libc (4), msalruntime (67), msalruntime_arm (65), msalruntime_arm64 (67), msalruntime_x86 (65) |
| Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.Identity.Client.NativeInterop.dll | Microsoft.Graph.Authentication | 269 | kernel32 (1), libc (4), msalruntime (67), msalruntime_arm (65), msalruntime_arm64 (67), msalruntime_x86 (65) |

### DllImportResolver registrations (final snapshot)

NativeLibrary field: s_nativeDllResolveMap; table exists: False; entries: none
- NativeInterop SPO (Default): resolver registered = False
- NativeInterop Graph (Microsoft.Graph.Authentication): resolver registered = False

### RuntimeBroker statics (final snapshot)

| Broker copy | Context | Lazy Core created | Core is null | s_initException |
|---|---|---|---|---|
| SPO | Default | False |  | (null) |
| Graph | Microsoft.Graph.Authentication | True | False | (null) |

Per step (Lazy Core created / Core is null, per Broker copy):

- after baseline: no Broker assembly loaded
- after import-spo: no Broker assembly loaded
- after connect-spo: SPO: created=False, null=
- after import-graph: SPO: created=False, null=
- after connect-graph: SPO: created=False, null=; Graph: created=True, null=False

### AppDomain.AssemblyResolve handlers (invocation order)

Source: System.Runtime.Loader.AssemblyLoadContext.AssemblyResolve (static field)

- after baseline: System.Reflection.Assembly.LoadFromResolveHandler
- after import-spo: System.Reflection.Assembly.LoadFromResolveHandler
- after connect-spo: System.Reflection.Assembly.LoadFromResolveHandler
- after import-graph: System.Reflection.Assembly.LoadFromResolveHandler
- after connect-graph: System.Reflection.Assembly.LoadFromResolveHandler

### Load contexts (final snapshot)

| Name | Type | Assemblies | Resolving handlers |
|---|---|---|---|
| Default | System.Runtime.Loader.DefaultAssemblyLoadContext | 140 |  |
| Microsoft.Graph.Authentication | Microsoft.Graph.PowerShell.Authentication.Loader.GraphAssemblyLoadContext | 10 |  |

## Interpretation

Findings follow the decision rules fixed before the run. Every claim carries a status: Observed (a value in results\*.json or a transcript line, cited), Inferred (derived from observed values plus source or metadata that was read offline, with the basis named), Prediction (not yet tested), or Not run. Anything that fits neither mechanism is reported as unexplained.

### Finding 1: which mechanism

| Claim | Status | Evidence |
|---|---|---|
| exo-only: EXO alone signs in; its identity stack lands in Default from netCore with one msalruntime (EXO's) | Observed | exo-only.json Steps[connect-exo]: Outcome=ok; Notes.Connected=True; final NativeModules: 1 (EXO: ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll) |
| Importing Graph without connecting leaves EXO working (graph-import-then-exo reaches a sign-in) | Observed | graph-import-then-exo.json Steps[connect-exo]: Outcome=ok; Notes.Connected=True |
| A Graph WAM sign-in first makes Connect-ExchangeOnline throw the RuntimeBroker NullReferenceException | Observed: contradicted | graph-connect-then-exo.json Steps[connect-exo]: Outcome=ok; Notes.Connected=True; stack frame RuntimeBroker..ctor present: False |
| Graph's msalruntime is mapped during Connect-MgGraph, not at import | Observed | graph-connect-then-exo.json Steps[import-graph].Snapshot.NativeModules: 0; Steps[connect-graph]: 1 (Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll) |
| EXO's msalruntime is mapped during Connect-ExchangeOnline, not at import | Observed | graph-connect-then-exo.json Steps[import-exo].Snapshot.NativeModules: 1 (Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); Steps[connect-exo]: 2 (Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll; EXO: ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll); exo-only.json Steps[import-exo]: 0; Steps[connect-exo]: 1 (EXO: ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll) |
| After Connect-ExchangeOnline two msalruntime.dll files are mapped, one from each module | Observed | graph-connect-then-exo.json Steps[connect-exo].Snapshot.NativeModules: 2 (Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll; EXO: ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll) |
| A bare-name request for msalruntime.dll in that process resolves to Graph's copy | Observed | graph-connect-then-exo.json Steps[connect-exo].Snapshot: Win32 GetModuleHandleW/LoadLibraryW: GetModuleHandleW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); LoadLibraryW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll), same handle: True, freed: True |
| EXO's NativeInterop declares its runtime P/Invokes against the bare name "msalruntime" (no path) | Observed | graph-connect-then-exo.json Steps[connect-exo].Snapshot.DllImportTargets[EXO]: 269 P/Invokes; library names: kernel32 (1), libc (4), msalruntime (67), msalruntime_arm (65), msalruntime_arm64 (67), msalruntime_x86 (65) |
| No DllImportResolver is registered for either NativeInterop copy, so nothing pins its P/Invokes to the handle it preloaded | Observed | graph-connect-then-exo.json Steps[connect-exo].Snapshot.DllImportResolvers: field s_nativeDllResolveMap; table exists False; entries: none; NativeInterop HasResolver: Graph=False, EXO=False |
| EXO's NativeInterop mapped its own msalruntime by full path (a kernel32 LoadLibrary preload from runtimes\win-x64\native) | Inferred | Basis: metadata of the NativeInterop 0.20.6.0 this run loaded, read when this report was built (ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.NativeInterop.dll; P/Invoke kernel32!LoadLibrary; string literals "runtimes", "win-x64\native\msalruntime.dll", "PATH"), plus the observation that the second mapping appears exactly at connect-exo. The preload call itself was not traced. |
| EXO's P/Invokes therefore executed against Graph's already-started runtime rather than its own mapped copy | Inferred | Basis: the observed bare-name resolution, the observed bare-name DllImport targets, and the observed absence of a resolver. Binding was not traced with a debugger. |
| EXO's RuntimeBroker copy started: lazy Core created and live, no s_initException, so the runtime its P/Invokes reached accepted a second startup | Observed | graph-connect-then-exo.json Steps[connect-exo].Snapshot.BrokerRuntimeState[EXO]: LazyCoreValueCreated=True; CoreIsNull=False; InitException.Type=null; Status=(none); Context="(none)" |
| Graph's RuntimeBroker copy in the same process has a live Core and no init exception | Observed | graph-connect-then-exo.json Steps[connect-exo].Snapshot.BrokerRuntimeState[Graph]: LazyCoreValueCreated=True; CoreIsNull=False; InitException=null |
| Why the second startup is accepted on this build: the runtime Graph maps comes from a newer NativeInterop package than the one EXO carries (and than the 0.19.4 both shipped when the failure was recorded); whether the change is in msalruntime itself or in how MSAL starts it was not traced | Inferred | graph-connect-then-exo.json Steps[connect-exo].Snapshot.Assemblies[Microsoft.Identity.Client.NativeInterop]: EXO=0.20.6.0 (Default), Graph=0.20.7.0 (Microsoft.Graph.Authentication); NativeModules FileVersion: none (msalruntime.dll carries no version resource) |

No failure to explain on this build: Connect-ExchangeOnline signed in after a Graph WAM sign-in. The native picture is the one that failed on 2.40.0 (2 msalruntime copies; bare name -> Graph; EXO's P/Invokes bare-name; no resolver), so EXO's second startup went against Graph's mapped copy and was accepted. The difference is on the native side, in the runtime each module ships (NativeInterop EXO 0.20.6.0 vs Graph 0.20.7.0), not in managed resolution.

### Finding 2: can Graph's AssemblyResolve handler run before LoadFromResolveHandler?

| Claim | Status | Evidence |
|---|---|---|
| LoadFromResolveHandler is registered at baseline, before any module import | Observed | graph-connect-then-exo.json Steps[baseline].Snapshot.AssemblyResolveHandlers.Handlers: System.Reflection.Assembly.LoadFromResolveHandler |
| No Graph AssemblyResolve handler is registered: from 2.41.0 Graph resolves its dependencies inside GraphAssemblyLoadContext instead of hooking AppDomain.AssemblyResolve | Observed | graph-connect-then-exo.json Steps[import-graph].Snapshot.AssemblyResolveHandlers.Handlers: System.Reflection.Assembly.LoadFromResolveHandler |
| The runtime invokes AssemblyResolve handlers in registration order and stops at the first non-null result | Inferred | Basis: .NET runtime source, System.Runtime.Loader.AssemblyLoadContext.InvokeResolveEvent (foreach over Delegate.EnumerateInvocationList, return first non-null). Documented behavior, not observed in this process. |
| EXO's identity assemblies resolved from netCore into Default in every scenario; none came from Graph's folder | Observed | final snapshots: exo-only: 4 EXO identity assemblies in Default; graph-import-then-exo: 4 EXO identity assemblies in Default; graph-connect-then-exo: 4 EXO identity assemblies in Default; graph-connect-then-exo-disablewam: 3 EXO identity assemblies in Default; exo-then-graph: 4 EXO identity assemblies in Default |
| Mechanism A cannot occur for EXO's own dependencies: LoadFromResolveHandler answers first for any file beside a LoadFrom-loaded requester in Default, and all of EXO's live in netCore beside the requesters | Inferred | Basis: the four rows above (by construction). |

### Finding 3: the other two directions on the released modules

| Claim | Status | Evidence |
|---|---|---|
| With -DisableWAM after a Graph sign-in, EXO signs in; its Broker assembly loads but its NativeInterop never does, and only Graph's msalruntime is mapped | Observed | graph-connect-then-exo-disablewam.json Steps[connect-exo-disablewam]: Outcome=ok; Notes.Connected=True; EXO Broker loaded: yes (Default); EXO NativeInterop loaded: no; NativeModules: 1 (Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll) |
| With the broker bypassed the RuntimeBroker constructor never runs, so nothing touches the native runtime a second time | Inferred | Basis: the row above (no NativeInterop, no second mapping) and MSAL's broker path being the only consumer of NativeInterop. |
| Prediction made before any isolated build ran: EXO first, then Connect-MgGraph no longer fails on WithLogging and reaches a Graph prompt, because Graph's Azure.Identity can no longer bind to EXO's MSAL in Default | Prediction: confirmed | exo-then-graph.json Steps[connect-graph]: Outcome=ok; Notes.SignedIn=True |
| Microsoft.Identity.Client is loaded twice in that process: EXO's in Default and Graph's in Microsoft.Graph.Authentication | Observed | exo-then-graph.json Steps[connect-graph].Snapshot.Assemblies: Microsoft.IdentityModel.Abstractions 8.22.0.0 in Default (EXO); Microsoft.IdentityModel.Abstractions 8.18.0.0 in Microsoft.Graph.Authentication (Graph); Microsoft.Identity.Client 4.90.0.0 in Default (EXO); Microsoft.Identity.Client 4.92.0.0 in Microsoft.Graph.Authentication (Graph) |
| EXO then Graph on the native side: msalruntime copies mapped, bare-name resolution, and each RuntimeBroker's startup state (a live Graph Core beside a live EXO Core means the already-started state is per mapped module; a Graph init exception means it is process-global) | Observed | exo-then-graph.json final snapshot: NativeModules 2 (EXO: ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll; Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); GetModuleHandleW -> EXO (ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll); LoadLibraryW -> EXO (ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll), same handle: True, freed: True; Graph broker: created=True, null=False, init=none; EXO broker: created=True, null=False, init=none |

### Finding 4: is a completed Graph sign-in required, or just the picker?

| Claim | Status | Evidence |
|---|---|---|
| WAM completed the Graph sign-in silently, without showing a picker, so there was nothing to cancel | Inferred | graph-cancel-then-exo.json Steps[connect-graph-cancel]: Outcome=ok; Notes.SignedIn=True; DurationMs=310. Basis: the step finished faster than a person can use a picker; the harness does not record whether one appeared. |
| That Graph sign-in, silent by the inference above, is enough to map Graph's msalruntime and create its RuntimeBroker Core | Observed | graph-cancel-then-exo.json Steps[connect-graph-cancel].Snapshot.NativeModules: 1 (Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); BrokerRuntimeState[Graph]: created=True, null=False |
| Whether a cancelled picker alone (no token issued) also breaks EXO | Not run | Not exercisable while WAM holds a cached account for the Graph PowerShell app; removing it is a Windows account setting the harness never changes. |
| Connect-ExchangeOnline after that Graph step: signed-in | Observed | graph-cancel-then-exo.json Steps[connect-exo]: Outcome=ok; Notes.Connected=True; NativeModules: 2 (Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll; EXO: ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll); bare-name: GetModuleHandleW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); LoadLibraryW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll), same handle: True, freed: True; EXO RuntimeBroker: no init exception |

### Finding 5: is it about Graph, or about any WAM user (Az.Accounts)?

| Claim | Status | Evidence |
|---|---|---|
| Az.Accounts WAM sign-in followed by EXO | Not run | Precondition not met on this machine: az-connect-then-exo requires Az.Accounts with EnableLoginByWam = true (Get-AzConfig reported false; Az config was not changed). |

### Finding 5b: a Graph token from a non-WAM source (graph-accesstoken-then-exo)

| Claim | Status | Evidence |
|---|---|---|
| Prediction made before the run: handed a token, Graph never starts msalruntime, so EXO works afterwards | Prediction: confirmed | graph-accesstoken-then-exo.json Steps[connect-exo]: Outcome=ok; Notes.Connected=True |
| Connect-MgGraph -AccessToken connected without touching WAM: no msalruntime mapped, no Graph NativeInterop or RuntimeBroker loaded | Observed | graph-accesstoken-then-exo.json Steps[connect-graph-accesstoken]: Outcome=ok; Notes.SignedIn=True; Snapshot.NativeModules: 0; Graph NativeInterop loaded: no; Graph Broker copies: 0 |
| Connect-ExchangeOnline afterwards: signed-in | Observed | graph-accesstoken-then-exo.json Steps[connect-exo]: Outcome=ok; Notes.Connected=True; NativeModules: 1 (EXO: ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll); bare-name: GetModuleHandleW -> EXO (ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll); LoadLibraryW -> EXO (ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll), same handle: True, freed: True; EXO RuntimeBroker: created=True, null=False, init=none |

### Finding 6: Microsoft.Graph.Authentication 2.42.0 (released build containing PR #3789)

| Claim | Status | Evidence |
|---|---|---|
| Prediction made before the PR build ran: Graph-then-EXO still fails after the PR, because the PR pins Graph's P/Invokes to Graph's copy (LoadUnmanagedDll override) while EXO's stay bare-name in Default | Prediction: refuted | graph-connect-then-exo.json Steps[connect-exo]: Outcome=ok; Notes.Connected=True |
| Prediction made before the PR build ran: EXO-then-Graph is fixed by construction, because Graph's Azure.Identity can no longer bind to EXO's MSAL in Default | Prediction: confirmed | exo-then-graph.json Steps[connect-graph]: Outcome=ok; Notes.SignedIn=True |
| graph-import-then-exo: last connect step class = signed-in | Observed | graph-import-then-exo.json Steps[connect-exo]: Outcome=ok; Notes.Connected=True |
| graph-import-then-exo: Graph's NativeInterop load context | Observed | graph-import-then-exo.json final snapshot: not loaded |
| graph-import-then-exo: native mappings and bare-name resolution | Observed | graph-import-then-exo.json final snapshot: NativeModules 1 (EXO: ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll); GetModuleHandleW -> EXO (ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll); LoadLibraryW -> EXO (ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll), same handle: True, freed: True |
| graph-import-then-exo: RuntimeBroker statics | Observed | graph-import-then-exo.json final snapshot: Graph no Broker copy; EXO created=True, null=False, init=none |
| graph-connect-then-exo: last connect step class = signed-in | Observed | graph-connect-then-exo.json Steps[connect-exo]: Outcome=ok; Notes.Connected=True |
| graph-connect-then-exo: Graph's NativeInterop load context | Observed | graph-connect-then-exo.json final snapshot: Microsoft.Graph.Authentication (Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.Identity.Client.NativeInterop.dll) |
| graph-connect-then-exo: native mappings and bare-name resolution | Observed | graph-connect-then-exo.json final snapshot: NativeModules 2 (Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll; EXO: ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll); GetModuleHandleW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); LoadLibraryW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll), same handle: True, freed: True |
| graph-connect-then-exo: RuntimeBroker statics | Observed | graph-connect-then-exo.json final snapshot: Graph created=True, null=False, init=none; EXO created=True, null=False, init=none |
| exo-then-graph: last connect step class = signed-in | Observed | exo-then-graph.json Steps[connect-graph]: Outcome=ok; Notes.SignedIn=True |
| exo-then-graph: Graph's NativeInterop load context | Observed | exo-then-graph.json final snapshot: Microsoft.Graph.Authentication (Microsoft.Graph.Authentication\2.42.0\Dependencies\Microsoft.Identity.Client.NativeInterop.dll) |
| exo-then-graph: native mappings and bare-name resolution | Observed | exo-then-graph.json final snapshot: NativeModules 2 (EXO: ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll; Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); GetModuleHandleW -> EXO (ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll); LoadLibraryW -> EXO (ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll), same handle: True, freed: True |
| exo-then-graph: RuntimeBroker statics | Observed | exo-then-graph.json final snapshot: Graph created=True, null=False, init=none; EXO created=True, null=False, init=none |

### Finding 7: a third module (SharePoint Online)

| Claim | Status | Evidence |
|---|---|---|
| spo-only: Baseline: where SPO's MSAL 4.82.0, Broker, NativeInterop 0.19.4 and msalruntime land, and whether the connect works on PowerShell 7 at all. | Prediction | Recorded before the run in scenarios.psd1. Outcome: connect-spo=other-exception |
| spo-only: connect-spo | Observed | spo-only.json Steps[connect-spo]: Outcome=exception; Exception.TypeFullName=Microsoft.Online.SharePoint.PowerShell.AuthenticationException; Exception.Message="No valid OAuth 2.0 authentication session exists" |
| spo-only: MSAL, Broker and NativeInterop copies in the final snapshot | Observed | spo-only.json final Snapshot.Assemblies: Microsoft.Identity.Client 4.82.0.0 [SPO/Default]; Microsoft.Identity.Client.Broker 4.82.0.0 [SPO/Default]; Microsoft.Identity.Client.NativeInterop 0.19.4.0 [SPO/Default] |
| spo-only: native mappings, bare-name resolution, RuntimeBroker statics | Observed | spo-only.json final snapshot: NativeModules 0; nothing mapped under that name; Broker copies: SPO [Default]: created=False, null=, init=none |
| spo-then-exo: Prediction: SPO fails as it does alone, but leaves MSAL 4.82.0 in Default, so EXO's request for 4.90.0 fails with a FileLoadException before the broker. | Prediction | Recorded before the run in scenarios.psd1. Outcome: connect-spo=other-exception; connect-exo=other-exception |
| spo-then-exo: connect-spo | Observed | spo-then-exo.json Steps[connect-spo]: Outcome=exception; Exception.TypeFullName=Microsoft.Online.SharePoint.PowerShell.AuthenticationException; Exception.Message="No valid OAuth 2.0 authentication session exists" |
| spo-then-exo: connect-exo | Observed | spo-then-exo.json Steps[connect-exo]: Outcome=exception; Exception.TypeFullName=System.IO.FileLoadException; Exception.Message="Could not load file or assembly '~\OneDrive\Documents\PowerShell\Modules\ExchangeOnlineManagement\3.11.1\netCore\Microsoft.Identity.Client.dll'. The requested assembly version conflicts with what is already bound in the app domain or specified in the manifest. (0x80131053)" |
| spo-then-exo: MSAL, Broker and NativeInterop copies in the final snapshot | Observed | spo-then-exo.json final Snapshot.Assemblies: Microsoft.Identity.Client 4.82.0.0 [SPO/Default]; Microsoft.Identity.Client.Broker 4.82.0.0 [SPO/Default]; Microsoft.Identity.Client.NativeInterop 0.19.4.0 [SPO/Default] |
| spo-then-exo: native mappings, bare-name resolution, RuntimeBroker statics | Observed | spo-then-exo.json final snapshot: NativeModules 0; nothing mapped under that name; Broker copies: SPO [Default]: created=False, null=, init=none |
| exo-then-spo: Prediction: SPO's references bind upward to EXO's MSAL 4.90.0 and NativeInterop 0.20.6 already in Default, so SPO signs in although it fails alone, on one shared msalruntime. | Prediction | Recorded before the run in scenarios.psd1. Outcome: connect-exo=signed-in; connect-spo=signed-in |
| exo-then-spo: connect-exo | Observed | exo-then-spo.json Steps[connect-exo]: Outcome=ok; Notes.Connected=True |
| exo-then-spo: connect-spo | Observed | exo-then-spo.json Steps[connect-spo]: Outcome=ok; Notes.Connected=True |
| exo-then-spo: MSAL, Broker and NativeInterop copies in the final snapshot | Observed | exo-then-spo.json final Snapshot.Assemblies: Microsoft.Identity.Client 4.90.0.0 [EXO/Default]; Microsoft.Identity.Client.Broker 4.85.2.0 [EXO/Default]; Microsoft.Identity.Client.NativeInterop 0.20.6.0 [EXO/Default] |
| exo-then-spo: native mappings, bare-name resolution, RuntimeBroker statics | Observed | exo-then-spo.json final snapshot: NativeModules 1 (EXO: ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll); GetModuleHandleW -> EXO (ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll); LoadLibraryW -> EXO (ExchangeOnlineManagement\3.11.1\netCore\runtimes\win-x64\native\msalruntime.dll), same handle: True, freed: True; Broker copies: EXO [Default]: created=True, null=False, init=none |
| graph-then-spo: Prediction: SPO fails as it does alone, because Graph's NativeInterop is isolated in its own load context and cannot stand in for SPO's. | Prediction | Recorded before the run in scenarios.psd1. Outcome: connect-graph=signed-in; connect-spo=other-exception |
| graph-then-spo: connect-graph | Observed | graph-then-spo.json Steps[connect-graph]: Outcome=ok; Notes.SignedIn=True |
| graph-then-spo: connect-spo | Observed | graph-then-spo.json Steps[connect-spo]: Outcome=exception; Exception.TypeFullName=Microsoft.Online.SharePoint.PowerShell.AuthenticationException; Exception.Message="No valid OAuth 2.0 authentication session exists" |
| graph-then-spo: MSAL, Broker and NativeInterop copies in the final snapshot | Observed | graph-then-spo.json final Snapshot.Assemblies: Microsoft.Identity.Client 4.82.0.0 [SPO/Default]; Microsoft.Identity.Client 4.92.0.0 [Graph/Microsoft.Graph.Authentication]; Microsoft.Identity.Client.Broker 4.82.0.0 [SPO/Default]; Microsoft.Identity.Client.Broker 4.92.0.0 [Graph/Microsoft.Graph.Authentication]; Microsoft.Identity.Client.NativeInterop 0.19.4.0 [SPO/Default]; Microsoft.Identity.Client.NativeInterop 0.20.7.0 [Graph/Microsoft.Graph.Authentication] |
| graph-then-spo: native mappings, bare-name resolution, RuntimeBroker statics | Observed | graph-then-spo.json final snapshot: NativeModules 1 (Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); GetModuleHandleW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); LoadLibraryW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll), same handle: True, freed: True; Broker copies: Graph [Microsoft.Graph.Authentication]: created=True, null=False, init=none; SPO [Default]: created=False, null=, init=none |
| spo-then-graph: Prediction: SPO fails as it does alone; Graph loads its own identity stack in its own context and connects, with one msalruntime mapped (Graph's). | Prediction | Recorded before the run in scenarios.psd1. Outcome: connect-spo=other-exception; connect-graph=signed-in |
| spo-then-graph: connect-spo | Observed | spo-then-graph.json Steps[connect-spo]: Outcome=exception; Exception.TypeFullName=Microsoft.Online.SharePoint.PowerShell.AuthenticationException; Exception.Message="No valid OAuth 2.0 authentication session exists" |
| spo-then-graph: connect-graph | Observed | spo-then-graph.json Steps[connect-graph]: Outcome=ok; Notes.SignedIn=True |
| spo-then-graph: MSAL, Broker and NativeInterop copies in the final snapshot | Observed | spo-then-graph.json final Snapshot.Assemblies: Microsoft.Identity.Client 4.82.0.0 [SPO/Default]; Microsoft.Identity.Client 4.92.0.0 [Graph/Microsoft.Graph.Authentication]; Microsoft.Identity.Client.Broker 4.82.0.0 [SPO/Default]; Microsoft.Identity.Client.Broker 4.92.0.0 [Graph/Microsoft.Graph.Authentication]; Microsoft.Identity.Client.NativeInterop 0.19.4.0 [SPO/Default]; Microsoft.Identity.Client.NativeInterop 0.20.7.0 [Graph/Microsoft.Graph.Authentication] |
| spo-then-graph: native mappings, bare-name resolution, RuntimeBroker statics | Observed | spo-then-graph.json final snapshot: NativeModules 1 (Graph: Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); GetModuleHandleW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll); LoadLibraryW -> Graph (Microsoft.Graph.Authentication\2.42.0\Dependencies\msalruntime.dll), same handle: True, freed: True; Broker copies: SPO [Default]: created=False, null=, init=none; Graph [Microsoft.Graph.Authentication]: created=True, null=False, init=none |

### Implication for PR #3789

Observed on Microsoft.Graph.Authentication 2.42.0 (released build containing PR #3789): Graph-then-EXO = signed-in; EXO-then-Graph = signed-in; Graph-import-then-EXO = signed-in.
Graph-then-EXO works on the isolated build, which refutes the prediction, though not because EXO reached a different copy: the bare name still resolves to Graph's mapped msalruntime and EXO's RuntimeBroker started cleanly against it, so the second startup was accepted rather than avoided. The isolation changed the managed side only; the native change is the runtime Graph ships (Finding 1, last row).
EXO-then-Graph reached a Graph sign-in: the WithLogging failure is gone, as predicted.

