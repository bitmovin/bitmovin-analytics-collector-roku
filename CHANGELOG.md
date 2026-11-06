# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](http://keepachangelog.com/)
and this project adheres to [Semantic Versioning](http://semver.org/).

## [unreleased]

### Added
- Ad state tracking for client-side ad breaks on the Bitmovin player collector. A post-roll's ad state ends with the `finished` that Bitmovin Player Roku SDK 1.92.0 or later sends after the break
- Client-side ad tracking (CSAI, Roku Advertising Framework) for the Bitmovin player collector: one ad sample per ad, with position, pod position, quartiles, completion, skip, close (Back, or an unload, error or destroy during the ad) and ad errors. `adTagUrl` is the ad tag configured for the break and needs Bitmovin Player Roku SDK 1.92.0 or later; it is empty with earlier SDKs. A VAST post-roll is reported with `adPosition` `post` from SDK 1.92.0, earlier SDKs report it as `pre`. IMA DAI ad breaks are not tracked automatically; use the existing SSAI API for them

### Fixed
- Bitmovin player collector counting client-side ad playback as content `played` time and ad buffering as content rebuffering
- `videoStartupTime` on the Bitmovin player collector measured up to the start of a client-side pre-roll instead of the content, and a second `startup` sample sent at a post-roll

## v2.31.0

### Added
- `errorData` on error samples of the Bitmovin Player collector. It holds the original `player.error` as JSON, same as the THEOplayer collector already does

## v2.30.0

### Changed
- attaching `errorObject.message` instead of `errorObject.cause` when sending error samples if the latter is empty in Theo

## v2.29.0

### Added
- `videoBitrate` and `qualityChange` samples for the native Roku player collector, based on the Video node's `streamingSegment` field

## v2.28.0

### Added
- `droppedFrames` reporting for all collectors, on Roku OS 11.0 and later. The collectors set the Video node's [`enableDecoderStats`](https://developer.roku.com/docs/references/scenegraph/media-playback-nodes/video.md) to `true` in `initializePlayer`, and restore its previous value on `destroy`

## v2.27.0

### Added
- `adTitle`, `creativeAdId`, `advertiserName`, `adClickthroughUrl`, `isLinear` and `isSlate` on THEOplayer client-side ad samples

### Fixed
- THEOplayer client-side ad samples reporting the VAST tag URL as `mediaUrl` instead of `adTagUrl`
- THEOplayer client-side ad samples reporting the content's `streamFormat` instead of the ad's

## v2.26.0

### Fixed
- `videoStartupTime` on THEOplayer including the playback time of a client-side pre-roll
- `videoStartFailed` with reason `TIMEOUT` on THEOplayer reported for client-side pre-rolls of 60 seconds or longer
- spurious `seeking` sample after every CSAI ad break on THEOplayer
- `videoTimeEnd` of the closing `ad` sample pointing at the resumed content position instead of the ad break position

## v2.25.0

### Added
- `programChange` support for the native player collector

## v2.24.0

### Added
- `programChange` support for the Bitmovin Player collector

### Changed
- `programChange` now reports the state name `programchange` instead of `programChange`, matching the other platforms
- the first sample after a `programchange` now reports `duration` 1 instead of 0, matching the other platforms

## v2.23.0

### Fixed
- ad abandonment tracking issues on unforeseen playback interruptions
- `error` samples sometimes not appearing in the dashboard on failover source loading

## v2.22.0

### Added
- support for automated SSAI reporting on THEOplayer
- extended SSAI ad metadata for THEOplayer (creativeId, creativeAdId, advertiserName, title, universalAdIdValue, universalAdIdRegistry, isSlate), extracted from `ad.customData` where not exposed as a top-level field

### Changed
- deprecated `ssaiEngagementTrackingEnabled` — SSAI ad engagement tracking (started, quartiles) is now always enabled for all collectors and the flag is ignored

### Fixed
- missing `adPodPosition` for SSAI

## v2.21.0

### Added
- support for new startup event order in THEOplayer `11.4.0`

## v2.20.0

### Added
- sending of a final sample when player or collector are `destroy`ed

### Fixed
- missing `qualityChange` events and video bitrates for the Bitmovin Player collector

### Internal
- removed `testing-legacy`

## v2.19.0

### Added
- ad abandonment tracking metrics for SSAI

## v2.18.0

### Added
- tracking for `autoplay` config on THEO and Bitmovin collectors

### Fixed
- missing `customdatachange`-event when calling `setCustomDataOnce`
- reported startup time in THEO collector being too low

## v2.17.0

### Fixed
- `setCustomData` missing state-specific attributes

### Changed
- `setCustomDataOnce`/`setCustomData` to be safeguarded and only respect valid `customData<n>` keys in the parameter object

## v2.16.0

### Changed
- Tracking playback quality by observing `activequalitychanged` for THEOplayer versions >= `10.11.0`

### Fixed
- Buffering samples now always report as "buffering"

## v2.15.2

### Fixed
- `setCustomData` sending unnecessary samples when called with values that match the current custom data values

## v2.15.1

### Fixed
- Potential runtime error after player destruction with THEO player collector

## v2.15.0

### Added
- official support for CSAI-tracking on THEOplayer/Dolby OptiView

### Internal
- adjusted reported `adPosition` strings to comply with other Bitmovin collectors
- prevent reported `videoBitrate` of main content from getting carried over into ads

## v2.15.0-beta.0

### Added
- automated CSAI tracking for THEOplayer/Dolby OptiView
- error tracking for CSAI on THEOplayer/Dolby OptiView
- proper ad-state tracking in the dashboard _Session log_ for THEOplayer/Dolby OptiView

### Fixed
- Prevent duplicate SETUP sample with THEO player when calling `setCustomData` or `setCustomDataOnce` before playback starts
- THEO player collector stops on player error

## v2.14.0

### Added
- general support for the THEOplayer Roku SDK by Dolby OptiView

### Internal
- implemented THEO player collector seek tracking for API-initiated seeks
- implemented THEO player collector source change handling (closing sample + state reset)
- implemented `programChange` API for THEO player collector
- implemented `setNewMetadata` API for THEO player collector
- fixed value of `playerTech` to `Roku:THEOplayer` and `player` to `theoplayer` in samples for consistency with other collectors
- implemented support for `customData` fields in THEO player collector

## v2.14.0-beta.0

### Added
- experimental support for the THEOplayer Roku SDK by Dolby OptiView

### Internal
- added demo channel and testing setup for THEO player
- added THEO player collector skeleton that adheres to the `baseCollector` structure
- implemented THEO player collector `setup` event
- implemented THEO player collector `playing` event
- implemented THEO player collector `pausing` event
- made sure THEO player collector is cleaned up on `destroy` event
- implemented THEO player collector `startup` event
- implemented THEO player collector source format detection
- implemented THEO player collector `seeking` event
- implemented THEO player collector video quality change tracking
- implemented THEO player collector error handling with application-level severity override
- improved THEO player collector seek detection
- implemented THEO player collector buffering tracking

## v2.13.0

### Fixed
- collector crashing when the player license request gets rejected

## v2.12.0

### Added
- `error` field on collectors for dynamic error mapping

### Fixed
- potential crashes if metadata is not set during SSAI ad breaks

## v2.11.1

### Fixed
- crashes when calling `adQuartileFinished` when there is no `adQuartileMetadata`

## v2.11.0

### Added
- Add 20 additional `CustomData` fields

### Changed
- When calling `adBreakStart` the `AdPosition` property of the `adBreakMetadata` parameter now has to be one of the following values: "preroll", "midroll", "postroll". Otherwise API call is ignored and warning is issued
  https://bitmovin.atlassian.net/browse/PR-869

## v2.10.0

### Added
- Add `ssaiEngagementTrackingEnabled` flag to bitmovin analytics config to enable ad engagement tracking

### Changed
- Ad engagement is no longer tracked by default

## v2.9.1

### Fixed
- incorrect version being reported (untracked)

### Internal
- updated Rooibos & added unit-tests for `adQuartileFinished`
  https://bitmovin.atlassian.net/browse/PR-851

## v2.9.0

### Fixed
- collector crashes for certain SSAI workflows
  https://bitmovin.atlassian.net/browse/PW-20529

## v2.8.0

### Added

- `adQuartileFinished` API call to enable tracking of SSAI ad quartiles
  https://bitmovin.atlassian.net/browse/PR-830

## v2.7.0

### Added

- `adBreakStart`, `adStart`, `adBreakEnd` API calls to enable the tracking of SSAI ads.
  https://bitmovin.atlassian.net/browse/PR-754

### Fixed

- Bitmovin `player` name was uppercased which is inconsistent with other Bitmovin Player collectors (AN-4067)

## v2.6.3

### Fixed

- Collector permanently stops collecting data after an error event
  https://bitmovin.atlassian.net/browse/PR-754

## v2.6.2

### Fixed

- Video start up time being 0 when autoplay is disabled
  https://bitmovin.atlassian.net/browse/PR-721
- Player not correctly being recognized as Bitmovin player

## v2.6.1

### Fixed

- Runtime error when seeking on a live stream with Bitmovin Collector

## v2.6.0

### Added

- tracking of video duration for Bitmovin and Native player (PR-660)

## v2.5.2

### Internal

- fixed warnings and added comments

## v2.5.1

### Removed

- deinitialization call for the analytics collector as it gets automatically destroyed alongside the Bitmovin player.

## v2.5.0

### Internal

- Added `runTask`, `stopTask` and `isTaskRunning` to `AnalyticsDataTask` to prevent orphaned tasks running in the background.

## v2.4.0

### Added

- tracking of audio- and subtitle language for Bitmovin and Native player (AN-2829)

## v2.3.0

### Added

- additional `customData` fields 26 to 30 (AN-2640)

## v2.2.0

### Added

- additional `customData` fields 8 to 25 (AN-2640)

## v2.1.0

### Fixed

- native collector reporting `seekTime` in seconds (AN-2200)

### Changed

- collector behaviour to stop collecting data after an error (AN-2237)

### Removed

- collection of error segments (AN-2237)

## v2.0.0

### Changed

- setup of Bitmovin Analytics: use `callFunc("initializeAnalytics", config)` before the `initializePlayer` call to set the licenseKey during runtime (AN-1959)

### Fixed

- detection of operating system and device type

## v1.1.1

### Fixed

- `videoTitle` in sample always `null` which can be configured with the `analyticsConfig.title` attribute (AN-1616)

## v1.1.0

### Added

- support for `wist` linter (PR-185)
- playAttempt tracking for PlayerError and Timeout (AN-1290)
- logging for failed licensing requests (AN-1504)

## v1.0.0

### Added

- `streamFormat` and corresponding `url` to samples (AN-1135)
- `videoWindowHeight` and `videoWindowWidth` to samples (AN-1139)
- `size` (fullscreen or window) to samples (AN-1136)
- `videoTimeStart` and `videoTimeEnd` to samples (AN-1144)
- `sequenceNumber` to samples (AN-1138)

### Fixed

- `pageLoadType` was not set to `FOREGROUND` (AN-1145)
- `platform` field not set to `roku` (AN-1134)
- missing player `version` in samples for native/bitmovin player (AN-1137)
- missing `state` for setup and startup samples (AN-1140, AN-1141)
- missing `startuptime` in the sample and reset startup/setup measurements (AN-1145)
- heartbeat timer not resetting after a sample was sent out
- `played` not set in heartbeat samples
- sample data from previous session being sent out with `impressionId` from new session when a sourceChange happened (AN-1162)
- buffering samples not having same videoTimeStart/End and bitmovin adapter not listening to correct stalling events (AN-1149)
- sourceChange event not handled correctly for native player (AN-1169)
- heartbeatTimer not correctly reset which led to heartbeatSamples added to queue after pauseEvent > 1min
- analytics configuration fields (videoId, title, ...) missing in sample (AN-1163)
- default values of `errorCode`, `errorMessage` and `errorSegments` by setting them to `invalid` (AN-1147)

### Changed

- native collector to be up-to-date with bitmovin collector (AN-1164)
