// Copyright Epic Games, Inc. All Rights Reserved.

#pragma once

#include "Misc/EngineVersionComparison.h"
#include "TraceServices/Model/TimingProfiler.h"

/**
 * Compatibility shims for TraceServices API changes between engine versions.
 *
 * UE 5.6 renamed the aggregation parameter struct (the original spelling had a
 * typo) and replaced the per-timer GPU flag with a timer type enum. Both releases
 * are supported so the module builds as a UE 5.5 program and as a UE 5.8 editor
 * plugin.
 */
namespace UE::InsightCli::TraceCompat
{
#if UE_VERSION_OLDER_THAN(5, 6, 0)
using FAggregationParams = TraceServices::FCreateAggreationParams;

inline bool IsGpuTimer(const TraceServices::FTimingProfilerTimer& Timer)
{
	return Timer.IsGpuTimer != 0;
}
#else
using FAggregationParams = TraceServices::FCreateAggregationParams;

inline bool IsGpuTimer(const TraceServices::FTimingProfilerTimer& Timer)
{
	return Timer.Type == TraceServices::ETimingProfilerTimerType::GpuScope;
}
#endif

/** UE 5.6 split the single GPU timeline into an old GPU1/GPU2 pair. */
inline void SetIncludeGpu(FAggregationParams& Params, bool bInclude)
{
#if UE_VERSION_OLDER_THAN(5, 6, 0)
	Params.IncludeGpu = bInclude;
#else
	Params.bIncludeOldGpu1 = bInclude;
	Params.bIncludeOldGpu2 = bInclude;
#endif
}
} // namespace UE::InsightCli::TraceCompat
