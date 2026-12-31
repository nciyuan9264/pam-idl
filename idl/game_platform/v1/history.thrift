namespace go pam.game.platform.v1
namespace js pam.game.platform.v1

include "sevenwonders.thrift"
include "types.thrift"
include "cascadia.thrift"
include "yahtzee.thrift"
include "goldminer.thrift"
include "hunao.thrift"
include "acquire.thrift"
include "splendor.thrift"
include "yinsh.thrift"
include "othello.thrift"
include "warchest.thrift"
include "quoridor.thrift"
include "loveletter.thrift"
include "sixnimmt.thrift"
include "hex.thrift"
include "forsale.thrift"
include "hive.thrift"
include "onitama.thrift"
include "cantstop.thrift"
include "azul.thrift"
include "catan.thrift"
include "carcassonne.thrift"
include "tickettoride.thrift"

struct HistoryGamePlayer {
  1: required i64 id (api.js_conv = "true"),
  2: required i64 gameID (api.js_conv = "true"),
  3: optional i64 userID (api.js_conv = "true"),
  4: required string playerID,
  5: required i32 seatIndex,
  6: required bool isAI,
  7: optional i32 finalScore,
  8: optional i32 finalMoney,
  9: required i32 finalStocks,
  10: optional i32 finalRank,
  11: required bool isWinner,
  12: required types.ISODateTime createdAt,
  13: optional string displayName,
  14: optional string gameRole,
}

struct HistoryGame {
  1: required i64 id (api.js_conv = "true"),
  2: required string roomID,
  3: required types.GameType gameType,
  4: required types.ISODateTime startedAt,
  5: optional types.ISODateTime endedAt,
  6: required i32 durationSeconds,
  7: optional i64 winnerUserID (api.js_conv = "true"),
  8: optional string winnerPlayerID,
  9: optional string endReason,
  10: required i32 maxPlayers,
  11: required types.ISODateTime createdAt,
  12: required types.ISODateTime updatedAt,
  13: optional list<HistoryGamePlayer> players,
  // Field 14 was roomDisplayName. Keep this field ID unused.
}

struct HistoryEventMeta {
  1: required i32 seq,
  2: required string playerID,
  3: required string cmdType,
  4: optional string displayName,
}

struct HistoryStats {
  1: required i32 totalGames,
  2: required i32 wins,
  3: required double winRate,
  4: required double avgScore,
  5: optional map<string, i32> gamesByRole,
  6: optional map<string, i32> winsByRole,
}

struct DavinciLeaderboardMetric {
  1: required i32 wins,
  2: required double winRate,
}

struct RankLeaderboardMetric {
  1: required double avgRank,
}

struct YinshLeaderboardMetric {
  1: required i32 wins,
  2: required double winRate,
}

struct OthelloLeaderboardMetric {
  1: required i32 wins,
  2: required double winRate,
}

struct FugitiveLeaderboardMetric {
  1: required i32 wins,
  2: required double winRate,
}

struct WarChestLeaderboardMetric {
  1: required i32 wins,
  2: required double winRate,
}

struct QuoridorLeaderboardMetric {
  1: required i32 wins,
  2: required double winRate,
}

struct HexLeaderboardMetric {
  1: required i32 wins,
  2: required double winRate,
}

struct HiveLeaderboardMetric {
  1: required i32 wins,
  2: required double winRate,
}

struct OnitamaLeaderboardMetric {
  1: required i32 wins,
  2: required double winRate,
}

struct CantStopLeaderboardMetric {
  1: required i32 wins,
  2: required double winRate,
}

union LeaderboardMetric {
  1: DavinciLeaderboardMetric davinci,
  2: RankLeaderboardMetric rank,
  3: YinshLeaderboardMetric yinsh,
  4: OthelloLeaderboardMetric othello,
  5: FugitiveLeaderboardMetric fugitive,
  6: WarChestLeaderboardMetric warchest,
  7: QuoridorLeaderboardMetric quoridor,
  8: HexLeaderboardMetric hex,
  9: HiveLeaderboardMetric hive,
  10: OnitamaLeaderboardMetric onitama,
  11: CantStopLeaderboardMetric cantstop,
}

struct LeaderboardEntry {
  1: required i64 userID (api.js_conv = "true"),
  2: required string playerID,
  3: required i32 totalGames,
  4: required LeaderboardMetric metric,
  5: optional string displayName,
  6: optional string avatar,
}

union ReplaySnapshot {
  34: cascadia.CascadiaReplaySnapshot cascadia,
  1: acquire.AcquireReplaySnapshot acquire,
  2: splendor.SplendorReplaySnapshot splendor,
  3: yinsh.YinshReplaySnapshot yinsh,
  4: othello.OthelloReplaySnapshot othello,
  5: warchest.WarChestReplaySnapshot warchest,
  6: quoridor.QuoridorReplaySnapshot quoridor,
  7: loveletter.LoveLetterReplaySnapshot loveletter,
  8: sixnimmt.SixNimmtReplaySnapshot sixnimmt,
  9: hex.HexReplaySnapshot hex,
  10: forsale.ForSaleReplaySnapshot forSale,
  11: hive.HiveReplaySnapshot hive,
  12: onitama.OnitamaReplaySnapshot onitama,
  13: cantstop.CantStopReplaySnapshot cantstop,
  14: azul.AzulReplaySnapshot azul,
  15: catan.CatanReplaySnapshot catan,
  17: tickettoride.TicketToRideReplaySnapshot tickettoride,
  18: sevenwonders.SevenWondersReplaySnapshot sevenwonders,
  30: yahtzee.YahtzeeReplaySnapshot yahtzee,
  32: goldminer.GoldMinerReplaySnapshot goldminer,
  33: hunao.HunaoReplaySnapshot hunao,
  31: carcassonne.CarcassonneReplaySnapshot carcassonne,
}

struct ListHistoryGamesReq {
  1: required types.GameType game_type (api.query = "gameType"),
  2: optional i32 limit (api.query = "limit"),
  3: optional i32 offset (api.query = "offset"),
}

struct GetHistoryDetailReq {
  1: required i64 id (api.path = "id", api.js_conv = "true"),
  2: required types.GameType game_type (api.query = "gameType"),
}

struct GetResultCardReq {
  1: required string match_id (api.path = "match_id"),
  2: required types.GameType game_type (api.query = "gameType"),
}

struct GetSnapshotReq {
  1: required i64 id (api.path = "id", api.js_conv = "true"),
  2: required types.GameType game_type (api.query = "gameType"),
  3: required i32 seq (api.query = "seq"),
}

struct ListSnapshotsReq {
  1: required i64 id (api.path = "id", api.js_conv = "true"),
  2: required types.GameType game_type (api.query = "gameType"),
  3: optional i32 limit (api.query = "limit"),
  4: optional i32 offset (api.query = "offset"),
}

struct GetStatsReq {
  1: required types.GameType game_type (api.query = "gameType"),
}

struct GetLeaderboardReq {
  1: required types.GameType game_type (api.query = "gameType"),
  2: optional string sort (api.query = "sort"),
  3: optional i32 limit (api.query = "limit"),
  4: optional i32 offset (api.query = "offset"),
  5: optional string game_role (api.query = "gameRole"),
}

struct HistoryListData {
  1: required list<HistoryGame> games,
  2: required types.PageInfo page,
}

struct HistoryListResp {
  1: required i32 status_code,
  2: required string message,
  3: required HistoryListData data,
}

struct HistoryDetailData {
  1: required HistoryGame game,
  2: required list<HistoryGamePlayer> players,
  3: required list<HistoryEventMeta> events,
}

struct HistoryDetailResp {
  1: required i32 status_code,
  2: required string message,
  3: required HistoryDetailData data,
}

struct ResultCardPlayer {
  1: required string display_name,
  2: required i32 seat_index,
  3: required bool is_ai,
  4: optional i32 final_score,
  5: optional i32 final_money,
  6: required i32 final_stocks,
  7: optional i32 final_rank,
  8: required bool is_winner,
  9: optional string game_role,
  10: required bool is_self,
}

struct ResultCardData {
  1: required types.GameType game_type,
  2: required types.ISODateTime started_at,
  3: required types.ISODateTime ended_at,
  4: required i32 duration_seconds,
  5: required list<ResultCardPlayer> players,
}

struct ResultCardResp {
  1: required i32 status_code,
  2: required string message,
  3: required ResultCardData data,
}

struct SnapshotResp {
  1: required i32 status_code,
  2: required string message,
  3: required ReplaySnapshot data,
}

struct SnapshotListData {
  1: required list<ReplaySnapshot> snapshots,
  2: required i32 totalEvents,
  3: required i32 totalSnapshots,
  4: required types.PageInfo page,
}

struct SnapshotListResp {
  1: required i32 status_code,
  2: required string message,
  3: required SnapshotListData data,
}

struct StatsResp {
  1: required i32 status_code,
  2: required string message,
  3: required HistoryStats data,
}

struct LeaderboardData {
  1: required types.GameType gameType,
  2: required list<LeaderboardEntry> entries,
  3: required types.PageInfo page,
}

struct LeaderboardResp {
  1: required i32 status_code,
  2: required string message,
  3: required LeaderboardData data,
}
