# Copyright (c) marcschier. Licensed under the MIT License.
# Runs the BenchmarkDotNet suite with pass-through arguments.
dotnet run -c Release -f net10.0 --project tests\Crdt.Benchmarks\Crdt.Benchmarks.csproj -- @args
