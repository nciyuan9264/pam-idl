namespace go pam.game.platform.v1
namespace js pam.game.platform.v1
include "room.thrift"
include "types.thrift"

struct HunaoSetup {
 1: required string mode,
 2: required string schedule,
 3: required i32 turnNumber,
 4: required i32 phaseVersion,
}

struct HunaoRacer {
 1: required i32 player,
 2: required string id,
 3: required i32 pos,
 4: required bool tripped,
 5: required i32 rank,
 6: required i32 points,
 7: required bool eliminated,
 8: required i32 eliminationOrder,
 9: required list<i32> awards,
 10: required i32 turnsTaken,
 11: optional string borrowed,
 12: optional i32 copyTarget,
 13: optional string copiedPower,
 14: optional i32 prediction,
}
struct HunaoDice { 1: required i32 player, 2: required i32 value }
struct HunaoEvent {
 1: required i32 serial,
 2: required string title,
 3: required string text,
 4: required string kind,
 5: optional string source,
 6: optional i32 actor,
 7: optional string ability,
 8: optional string motion,
 9: required list<HunaoDice> dice,
 10: required map<string, list<i32>> paths,
 11: required list<HunaoRacer> snapshot,
}
struct HunaoOption {
 1: required string value,
 2: required string label,
 3: optional string hint,
 4: optional string athleteId,
 5: optional i32 player,
}
struct HunaoDecision {
 1: required i32 key,
 2: required string kind,
 3: required i32 actor,
 4: required string title,
 5: required string text,
 6: required list<HunaoOption> options,
}
struct HunaoRace {
 1: required list<HunaoRacer> racers,
 2: required i32 turn,
 3: required i32 lap,
 4: required i32 turnCount,
 5: required list<i32> ranked,
 6: required bool done,
 7: required bool wild,
 8: required string phase,
 9: optional HunaoDecision pending,
 10: optional i32 die,
 11: optional string endReason,
}
struct HunaoPlayerState {
 1: required i32 score,
 2: required list<i32> roundScores,
 3: required list<string> used,
 4: required i32 teamCount,
 5: required bool locked,
 6: required bool nextReady,
}
struct HunaoRoomData {
 1: required string gameStatus,
 2: required string currentPlayer,
 3: required i32 turnNumber,
 4: required i32 phaseVersion,
 5: required map<string, room.RoomPlayer> players,
 6: required list<string> playerOrder,
 7: required i32 lap,
 8: required string mode,
 9: required string schedule,
 10: required list<string> pool,
 11: required list<string> draftOrder,
 12: required i32 draftIndex,
 13: required i32 draftRound,
 14: required list<HunaoEvent> activityLog,
 15: optional string turnDeadline,
 16: required i64 turnTimeoutMs,
 17: optional HunaoRace race,
 18: required i32 starter,
}
struct HunaoResult {
 1: required list<string> winnerIDs,
 2: required map<string, i32> ranks,
 3: required map<string, i32> scores,
 4: required string reason,
}
struct HunaoRoomView {
 1: required string playerId,
 2: required string ownerID,
 3: required string visibility,
 4: required map<string, HunaoPlayerState> playerData,
 5: required HunaoRoomData roomData,
 6: required list<string> ownTeam,
 7: optional string ownLineup,
 8: optional HunaoResult result,
}
struct HunaoReplaySnapshot {
 1: required i32 seq,
 2: required i32 totalEvents,
 3: optional types.ReplayEvent currentEvent,
 4: required HunaoRoomData roomData,
 5: required map<string, HunaoPlayerState> playersData,
 6: optional HunaoResult result,
}
struct HunaoActionPayload {
 1: required i32 turnNumber,
 2: required i32 phaseVersion,
 3: optional i32 decisionKey,
 4: optional string athleteID,
 5: optional string answer,
 6: optional string mode,
 7: optional string schedule,
}
union HunaoCommandPayload {
 1: HunaoActionPayload draftAthlete,
 2: HunaoActionPayload lockAthlete,
 3: HunaoActionPayload raceAction,
 4: HunaoActionPayload nextRace,
 5: HunaoActionPayload configure,
}
