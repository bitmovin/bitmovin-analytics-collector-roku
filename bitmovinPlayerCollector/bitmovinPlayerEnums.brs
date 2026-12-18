function getMainVideoNodeId()
  return "MainVideo"
end function

' Player controls
function getPlayerControls()
  controlStates = {
    PLAY: "play",
    INSTANT_REPLAY: "replay",
    RESUME: "resume",
    PAUSE: "pause",
    PREBUFFER: "prebuffer",
    run: "run",
    stop: "stop"
  }
  return controlStates
end function

' The collector's own state for the time a CSAI ad break holds the screen. The SDK has no such
' state: it reports the ad's own playback as playing/stalling/paused.
function getAdStateName()
  return "ad"
end function

' `adBreak.type` values of the SDK's adBreakStarted/adBreakFinished events
function getBitmovinAdBreakTypes()
  return {
    RAF: "rafAdBreak",
    IMA_DAI: "imaDaiAdBreak"
  }
end function

' Where the collector is in a CSAI break. AWAITING_CONTENT is the time between adBreakFinished and
' the next player state (content playing, or finished after a post-roll), which still counts as ad state.
function getCsaiAdPhases()
  return {
    NONE: "none",
    IN_BREAK: "inBreak",
    AWAITING_CONTENT: "awaitingContent"
  }
end function

' `quartile` values of the SDK's adQuartile event
function getBitmovinAdQuartiles()
  return {
    FIRST: "firstQuartile",
    MIDPOINT: "midpoint",
    THIRD: "thirdQuartile"
  }
end function
