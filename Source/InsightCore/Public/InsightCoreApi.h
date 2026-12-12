// Copyright Epic Games, Inc. All Rights Reserved.

#pragma once

/**
 * Export macro for the few core entry points other modules call.
 *
 * InsightCore builds as a DLL in the editor and links statically into the CLI
 * program; the macro keeps the shared entry points visible across the DLL
 * boundary without exporting the whole implementation.
 */
#if defined(INSIGHTCORE_EXPORTS)
#define INSIGHTCORE_API DLLEXPORT
#else
#define INSIGHTCORE_API DLLIMPORT
#endif
