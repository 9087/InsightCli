// Copyright Epic Games, Inc. All Rights Reserved.

using UnrealBuildTool;

/**
 * The console program: argument parsing, help/schema output and the entry point.
 * All analysis lives in InsightCore.
 */
public class InsightCli : ModuleRules
{
	public InsightCli(ReadOnlyTargetRules Target) : base(Target)
	{
		// The program entry-point macros live in the Launch module's headers.
		PublicIncludePathModuleNames.Add("Launch");

		PrivateDependencyModuleNames.AddRange(
			new string[]
			{
				"Core",
				"Projects",
				"Json",
				"InsightCore",
			}
		);
	}
}
