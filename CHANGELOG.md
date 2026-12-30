# Changelog

## 1.3.0

- Add .NET 11 to all nine packages without removing .NET Standard 2.0/2.1 or
  .NET 8, 9, or 10. Assembly identity and wire formats are unchanged.
- Update RaftCs, DtlsSharp, NanoMsgSharp, and Mqtt.Client to 1.2.0 and Pgm to
  0.11.0. Update the .NET compatibility packages to 10.0.16, including the
  System.Text.Json security fix for GHSA-jhxf-6qff-p2jg.
- Build with SDK 11.0.101 and run tests on .NET 8 through 11, including NativeAOT
  on .NET 10 and 11. Update TUnit, Rocks, Roslynator, and the CI interop tooling.

## 1.2.2

Dependency servicing update; public APIs, all five target frameworks, wire formats,
strong-name identity (assembly version 1.1.0.0), and the stable channel are unchanged.

- Update the transport and consensus prerequisites to RaftCs 1.1.6, NanoMsgSharp
  1.1.5, DtlsSharp 1.1.3, Pgm 0.10.4, and Mqtt.Client 1.1.7. The CRDT Raft adapter
  consumes RaftCs directly, not RaftCs.Transport; its central version pin remains aligned.
- Update the .NET SDK to 10.0.404, the .NET 10 compatibility packages to 10.0.15,
  PolySharp to 1.17.1, and TUnit to 1.85.7. Update setup-dotnet to 6.1.0 and the
  interop runner to Node.js 24.22.3; already-current dependencies and tools are retained.
- MQTT qualification note: an earlier soak against Mqtt.Client 1.1.7 stopped receiving
  during a healthy window; a later independently scheduled one-hour soak against the same
  upstream commit passed. The cause remains unresolved; this update does not claim a fix.

## 1.2.1

Dependency servicing update; public APIs, all five target frameworks, wire formats,
strong-name identity (assembly version 1.1.0.0), and the stable channel are unchanged.

- Update the published transport and consensus prerequisites to RaftCs 1.1.5,
  NanoMsgSharp 1.1.4, DtlsSharp 1.1.2, Pgm 0.10.3, and Mqtt.Client 1.1.6.
  Update the unused central RaftCs.Transport declaration to 1.1.5 as well;
  the CRDT Raft adapter consumes RaftCs directly, not RaftCs.Transport.
- Update the .NET SDK to 10.0.403 and the .NET 10 compatibility packages
  Microsoft.Bcl.TimeProvider, System.Text.Json, System.Threading.Channels,
  and Microsoft.Bcl.AsyncInterfaces to 10.0.14.
- Update TUnit to 1.76.28. Already-current package versions are retained.

## 1.2.0

Dependency and tooling update with additive thread-safety guarantees for `GCounter`
and `PNCounter`. Public signatures, all five target frameworks, wire formats,
strong-name identity (assembly version 1.1.0.0), and the stable channel are unchanged.

- Update the published transport and consensus prerequisites: RaftCs 1.1.3,
  NanoMsgSharp 1.1.3, DtlsSharp 1.1.1, Pgm 0.10.2, and Mqtt.Client 1.1.5.
  Update the unused central RaftCs.Transport declaration to 1.1.3 as well;
  the CRDT Raft adapter consumes RaftCs directly, not RaftCs.Transport.
- Update the .NET 10 compatibility packages to 10.0.12, Nerdbank.GitVersioning
  to 3.10.94, Roslynator analyzers to 5.0.1, TUnit to 1.74.0, Rocks to 10.3.4,
  and the coverage extension to 18.12.0. Already-current packages are retained.
- Update the .NET SDK to 10.0.401 and GitHub Actions to their published stable
  releases without changing the .NET 8/9/10 test matrix or its gates.
- Select the coverage results directory explicitly for the upgraded testing
  platform, retaining the 85% floor and rejecting empty or nonfinite reports.
- Synchronize all counter reads, mutations, merges, delta extraction, comparison,
  cloning, and exports. PN operations observe a coherent positive/negative pair;
  opposing merges acquire instance gates in a stable order. Add focused counter
  concurrency regressions without changing existing assertions or timing.
- Read synchronized replica snapshots in the existing PGM OR-set convergence
  test under a user-authorized read-seam exception. Its assertions, expected
  elements, timing, fixtures, and skips remain unchanged; the other 100 original
  test files and the production OR-set concurrency contract are unchanged.
- Update Yjs to 13.6.33 and its lockfile, use reproducible `npm ci` in CI,
  replace end-of-life Node.js 20 with Node.js 24 LTS, and pin Mosquitto 2.1.2.
- Publish the existing nine CRDT packages to GitHub Packages first, then
  promote the same version to NuGet.org through the existing OIDC workflow.
