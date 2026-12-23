@{
    # Execution order. probe-only runs first because it validates the capture code
    # (the harness refuses to continue if the probe does not see LoadFromResolveHandler).
    # pr-* scenarios only run when -GraphModulePath points at a build of PR #3789; since the PR shipped in
    # Microsoft.Graph.Authentication 2.41.0 they are redundant with the standard scenarios run under
    # -GraphVersion 2.41.x, and the report treats any 2.41+ run as the isolated build.
    # az-connect-then-exo only runs when Az.Accounts is installed with EnableLoginByWam = true.
    Order     = @(
        'probe-only'
        'imports-only'
        'exo-only'
        'graph-import-then-exo'
        'graph-connect-then-exo'
        'graph-cancel-then-exo'
        'graph-connect-then-exo-disablewam'
        'graph-accesstoken-then-exo'
        'exo-then-graph'
        'spo-only'
        'spo-then-exo'
        'exo-then-spo'
        'graph-then-spo'
        'spo-then-graph'
        'az-connect-then-exo'
        'pr-graph-import-then-exo'
        'pr-graph-connect-then-exo'
        'pr-exo-then-graph'
    )

    # Steps are executed in order by Invoke-LoadOrderScenario.ps1; a snapshot follows every step.
    # 'baseline' is a no-op step so the process state before any import is captured too.
    Scenarios = @{
        'probe-only'                        = @{
            Steps       = @('baseline', 'import-probe-module')
            Instruction = 'Nothing to do: no modules, no prompts. Validates the snapshot code.'
            Expectation = 'After the probe module import, the AssemblyResolve list contains System.Reflection.Assembly.LoadFromResolveHandler.'
        }
        'imports-only'                      = @{
            Steps       = @('baseline', 'import-graph', 'import-exo')
            Instruction = 'Nothing to do: no prompts. Captures where each module''s identity stack lands before any sign-in.'
            Expectation = 'Graph''s own assemblies in Graph''s context (msgraph-load-context on 2.40, Microsoft.Graph.Authentication from 2.41.0); EXO''s in Default from netCore; no msalruntime mapped.'
        }
        'exo-only'                          = @{
            Steps       = @('baseline', 'import-exo', 'connect-exo')
            Instruction = 'One EXO prompt (WAM account picker). Sign in, or cancel; the stack is loaded before the prompt either way.'
            Expectation = 'EXO identity assemblies land in Default from the netCore folder; one msalruntime, from EXO.'
        }
        'graph-import-then-exo'             = @{
            Steps       = @('baseline', 'import-graph', 'import-exo', 'connect-exo')
            Instruction = 'No Graph prompt. If an EXO prompt appears, sign in or cancel. If EXO throws before any prompt, that is the mechanism-A signal.'
            Expectation = 'A/B discriminator: an NRE here means a Graph connection is not required (A); a prompt here means it is (B).'
        }
        'graph-connect-then-exo'            = @{
            Steps       = @('baseline', 'import-graph', 'connect-graph', 'import-exo', 'connect-exo')
            Instruction = 'Sign in at the Graph WAM prompt. EXO is then expected to throw the RuntimeBroker NullReferenceException before any prompt.'
            Expectation = 'The reported failure. Predicted to persist on 2.41+: EXO''s bare-name P/Invokes still reach Graph''s already-started msalruntime.'
        }
        'graph-cancel-then-exo'             = @{
            Steps       = @('baseline', 'import-graph', 'connect-graph-cancel', 'import-exo', 'connect-exo')
            Instruction = 'CANCEL the Graph WAM picker (close it without choosing an account). If an EXO prompt follows, sign in or cancel.'
            Expectation = 'Shows whether Graph''s native runtime is started before the picker appears, and whether a cancelled Graph prompt is enough to break EXO.'
        }
        'graph-connect-then-exo-disablewam' = @{
            Steps       = @('baseline', 'import-graph', 'connect-graph', 'import-exo', 'connect-exo-disablewam')
            Instruction = 'Sign in at the Graph WAM prompt. EXO then opens a browser sign-in (no WAM); sign in or cancel.'
            Expectation = 'Reaches a sign-in: only the broker path is broken.'
        }
        'graph-accesstoken-then-exo'        = @{
            Steps        = @('baseline', 'import-graph', 'connect-graph-accesstoken', 'import-exo', 'connect-exo')
            Instruction  = 'First an Az browser sign-in in the harness (it fetches a Graph token without WAM), then an EXO WAM prompt in the window: sign in or cancel.'
            Expectation  = 'Prediction: EXO works, because Graph handed a token never starts msalruntime.'
            Precondition = 'AzToken'
        }
        'exo-then-graph'                    = @{
            Steps       = @('baseline', 'import-exo', 'connect-exo', 'import-graph', 'connect-graph')
            Instruction = 'Sign in at the EXO WAM prompt. On Graph 2.40.0 Connect-MgGraph then fails before any prompt (WithLogging MissingMethodException); on 2.41.0 or later a Graph prompt is expected: sign in, or cancel.'
            Expectation = '2.40.0: known WithLogging failure. 2.41+: predicted to reach a sign-in (Graph no longer binds to EXO''s MSAL); also shows whether the native already-started state is per mapped msalruntime or process-global.'
        }
        'az-connect-then-exo'               = @{
            Steps        = @('baseline', 'connect-az', 'import-exo', 'connect-exo')
            Instruction  = 'Sign in at the Az WAM prompt. EXO follows; if it throws the same NullReferenceException the finding is about MSAL, not Graph.'
            Expectation  = 'A second, unrelated module reproducing the s_initException makes the finding about MSAL.'
            Precondition = 'AzWam'
        }
        'pr-graph-import-then-exo'          = @{
            Steps       = @('baseline', 'import-graph', 'import-exo', 'connect-exo')
            Instruction = 'PR build. No Graph prompt. Sign in or cancel at the EXO prompt.'
            Expectation = 'Control: should still reach a sign-in.'
            UsesPrBuild = $true
        }
        'pr-graph-connect-then-exo'         = @{
            Steps       = @('baseline', 'import-graph', 'connect-graph', 'import-exo', 'connect-exo')
            Instruction = 'PR build. Sign in at the Graph WAM prompt. Then EXO: the prediction is that it still throws the NullReferenceException.'
            Expectation = 'Tests the prediction that Graph-then-EXO survives the PR because EXO''s P/Invokes still bind by bare name.'
            UsesPrBuild = $true
        }
        'pr-exo-then-graph'                 = @{
            Steps       = @('baseline', 'import-exo', 'connect-exo', 'import-graph', 'connect-graph')
            Instruction = 'PR build. Sign in at the EXO WAM prompt. Then Graph: a prompt means WithLogging is fixed and the started-state is per mapped module.'
            Expectation = 'WithLogging failure should be gone; shows whether the already-started state is per mapped module or process-global.'
            UsesPrBuild = $true
        }
        # Third module: Microsoft.Online.SharePoint.PowerShell, all in Default. The October 21, 2026 runs (report-spo.md) used
        # 16.0.27709.12000 with its interop patched for PowerShell 7. The predictions below were rewritten on December 23, 2026
        # for the unpatched 16.0.27911.12001 (MSAL 4.82.0, NativeInterop 0.19.4 as a .NET Framework 4.6.1 build) with EXO 3.11.1
        # and Graph 2.42.0, after spo-only had failed and before the four combinations ran. Each JSON keeps the text it ran with.
        'spo-only'                          = @{
            Steps       = @('baseline', 'import-spo', 'connect-spo')
            Instruction = 'One SharePoint Online prompt. Sign in if it appears; on an unpatched module the connect can fail before any prompt.'
            Expectation = 'Baseline: where SPO''s MSAL 4.82.0, Broker, NativeInterop 0.19.4 and msalruntime land, and whether the connect works on PowerShell 7 at all.'
            UsesSpo     = $true
        }
        'spo-then-exo'                      = @{
            Steps       = @('baseline', 'import-spo', 'connect-spo', 'import-exo', 'connect-exo')
            Instruction = 'SharePoint first: sign in if it prompts (it can fail before any prompt). Then EXO: a failure before any prompt is the point; if a prompt appears, sign in.'
            Expectation = 'Prediction: SPO fails as it does alone, but leaves MSAL 4.82.0 in Default, so EXO''s request for 4.90.0 fails with a FileLoadException before the broker.'
            UsesSpo     = $true
        }
        'exo-then-spo'                      = @{
            Steps       = @('baseline', 'import-exo', 'connect-exo', 'import-spo', 'connect-spo')
            Instruction = 'EXO prompt first: sign in. Then SharePoint: sign in if it prompts.'
            Expectation = 'Prediction: SPO''s references bind upward to EXO''s MSAL 4.90.0 and NativeInterop 0.20.6 already in Default, so SPO signs in although it fails alone, on one shared msalruntime.'
            UsesSpo     = $true
        }
        'graph-then-spo'                    = @{
            Steps       = @('baseline', 'import-graph', 'connect-graph', 'import-spo', 'connect-spo')
            Instruction = 'Graph signs in (silently if WAM holds the account). Then SharePoint: sign in if it prompts.'
            Expectation = 'Prediction: SPO fails as it does alone, because Graph''s NativeInterop is isolated in its own load context and cannot stand in for SPO''s.'
            UsesSpo     = $true
        }
        'spo-then-graph'                    = @{
            Steps       = @('baseline', 'import-spo', 'connect-spo', 'import-graph', 'connect-graph')
            Instruction = 'SharePoint first: sign in if it prompts (it can fail before any prompt). Then Graph signs in (silently if WAM holds the account).'
            Expectation = 'Prediction: SPO fails as it does alone; Graph loads its own identity stack in its own context and connects, with one msalruntime mapped (Graph''s).'
            UsesSpo     = $true
        }
    }
}
