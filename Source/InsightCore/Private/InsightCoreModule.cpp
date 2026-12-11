// Copyright Epic Games, Inc. All Rights Reserved.

#include "Modules/ModuleInterface.h"
#include "Modules/ModuleManager.h"

// The editor plugin loads this module like any other runtime module; the
// console program links it statically and never loads it dynamically.
IMPLEMENT_MODULE(FDefaultModuleImpl, InsightCore);
