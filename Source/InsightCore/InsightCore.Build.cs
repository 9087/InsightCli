// Copyright Epic Games, Inc. All Rights Reserved.

using UnrealBuildTool;

/**
 * Trace analysis core shared by the InsightCli program and editor tooling.
 *
 * The module deliberately depends only on runtime modules so the same code can
 * be linked into the standalone console program (bCompileAgainstEngine = false)
 * and loaded into the editor as a plugin module.
 */
public class InsightCore : ModuleRules
{
	public InsightCore(ReadOnlyTargetRules Target) : base(Target)
	{
		PCHUsage = PCHUsageMode.UseExplicitOrSharedPCHs;
		// Mark the module itself, so InsightCoreApi.h exports the shared entry points.
		PrivateDefinitions.Add("INSIGHTCORE_EXPORTS");

		// Public headers expose JSON types, so Json must be public too.
		PublicDependencyModuleNames.AddRange(
			new string[]
			{
				"Core",
				"Json",
			}
		);

		PrivateDependencyModuleNames.AddRange(
			new string[]
			{
				// File/path helpers used by the command context.
				"Projects",
				// Trace analysis providers for raw frame extraction.
				"TraceServices",
			}
		);
	}
}
