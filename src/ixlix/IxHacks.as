package ixlix
{
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.KeyboardEvent;
   import flash.events.SampleDataEvent;
   import flash.events.TimerEvent;
   import flash.geom.Rectangle;
   import flash.media.Sound;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLRequestMethod;
   import flash.utils.ByteArray;
   import flash.utils.Endian;
   import flash.utils.Timer;
   import flash.utils.describeType;
   import flash.utils.getQualifiedClassName;
   import flash.utils.getTimer;
   import flash.utils.setTimeout;
   
   public class IxHacks
   {
      
      private static var _multiSlot:int;
      
      private static var _multiCi:int;
      
      public static var roundCode:int = 0;
      
      public static var mapCode:int = 0;
      
      public static var miceCount:int = 0;
      
      public static var immortal:Boolean = false;
      
      public static var farmStarted:Boolean = false;
      
      public static var autoWin:Boolean = false;
      
      public static var autoDie:Boolean = false;
      
      public static var autoMove:Boolean = false;
      
      public static var winCount:int = 0;
      
      public static var antiMod:Boolean = false;
      
      public static var antiModWatch:String = "";
      
      public static var shRocketMouse:Boolean = false;
      
      public static var shSpeedyBalloon:Boolean = false;
      
      public static var shFastCreating:Boolean = false;
      
      public static var shDivineMode:Boolean = false;
      
      public static var shWings:Boolean = false;
      
      public static var shShameow:Boolean = false;
      
      public static var shConjuration:Boolean = false;
      
      public static var shPortal:Boolean = false;
      
      public static var gJump:Boolean = false;
      
      public static var gJumpVal:Number = 1;
      
      public static var gAgility:Boolean = false;
      
      public static var gAgilityVal:Number = 0;
      
      public static var gMouseSize:Boolean = false;
      
      public static var gMouseSizeVal:Number = 1;
      
      public static var gCheeseSize:Boolean = false;
      
      public static var gCheeseSizeVal:Number = 15;
      
      public static var gHidePlayers:Boolean = false;
      
      public static var gSpeed:Boolean = false;
      
      public static var gSpeedVal:Number = 0;
      
      public static var gInterfaceOpacity:Boolean = false;
      
      public static var gInterfaceOpacityVal:Number = 1;
      
      public static var gMacro:Boolean = false;
      
      public static var gMacroVal:Number = 0.05;
      
      public static var isRecording:Boolean = false;
      
      public static var isReplaying:Boolean = false;
      
      public static var recordTarget:String = "";
      
      public static var recordedPath:Array = [];
      
      public static var autoRecordAll:Boolean = false;
      
      private static var _multiRec:Object = null;
      
      private static var _multiRecStartMs:int = 0;
      
      private static var _winOrder:int = 0;
      
      private static var _multiMapCode:int = -1;
      
      private static var _multiMapKey:String = "";
      
      private static var _multiRoundKey:String = "";
      
      private static var _multiMapWins:Array = null;
      
      private static var _multiImmortalWarned:Boolean = false;
      
      private static var _multiHasData:Boolean = false;
      
      private static var _multiTick:int = 0;
      
      private static var _multiLastExportMs:int = 0;
      
      private static var _multiExportedCount:int = 0;
      
      private static var _expQueue:Array = [];
      
      private static var _expRec:Object = null;
      
      private static var _expFrames:Array = null;
      
      private static var _expIdx:int = 0;
      
      private static var _expChunks:Array = null;
      
      private static const EXP_FRAMES_PER_TICK:int = 60;
      
      private static const MULTI_MAX_FRAMES:int = 6000;
      
      private static const MULTI_EXPORT_DEBOUNCE_MS:int = 1500;
      
      private static const MULTI_CHEESE_R:int = 36;
      
      private static const MULTI_MIN_WIN_MS:int = 900;
      
      private static var _multiSpawnX:Number = NaN;
      
      private static var _multiSpawnY:Number = NaN;
      
      private static const MULTI_SPAWN_R:int = 55;
      
      private static const MULTI_CAP_STRIDE:int = 2;
      
      public static var replayedPath:Array = [];
      
      public static var playbackIndex:int = 0;
      
      private static var _prevRecX:Number = 0;
      
      private static var _prevRecY:Number = 0;
      
      private static var _prevRecT:int = 0;
      
      private static var _hasPrevRec:Boolean = false;
      
      private static var _smoothVx:Number = 0;
      
      private static var _smoothVy:Number = 0;
      
      private static var _prevBvx:Number = 0;
      
      private static var _prevBvy:Number = 0;
      
      private static var _prevSmoothX:Number = 0;
      
      private static var _prevSmoothY:Number = 0;
      
      private static var _animCourseName:String = null;
      
      private static var _isJumpName:String = null;
      
      private static var _crouchName:String = null;
      
      private static var _crouch2Name:String = null;
      
      private static var _animMethodsFound:Boolean = false;
      
      private static var _syncMethodName:String = null;
      
      private static var _syncMethodTried:Boolean = false;
      
      private static var _swLastSyncMs:int = 0;
      
      private static var _holeWinFired:Boolean = false;
      
      private static var _replayHoleReached:Boolean = false;
      
      private static var _lockValid:Boolean = false;
      
      private static var _lockBpx:Number = 0;
      
      private static var _lockBpy:Number = 0;
      
      private static var _lockSa:Number = 0;
      
      private static var _holeFreezeBpx:Number = 0;
      
      private static var _holeFreezeBpy:Number = 0;
      
      private static var _holeFreezeSa:Number = 0;
      
      private static var _holeFreezeSet:Boolean = false;
      
      private static var _replayWinPlacing:Boolean = false;
      
      private static var _replayCheeseSent:Boolean = false;
      
      private static const REPLAY_CHEESE_R:Number = 40;
      
      private static var _replayEnterHole:Boolean = false;
      
      private static var _walkActive:Boolean = false;
      
      private static const WALK_HANDOFF_R:Number = 80;
      
      private static var _replayDebugExported:Boolean = false;
      
      private static var _lastCheeseSeen:int = -2;
      
      private static const REPLAY_START_MAX_DIST:int = 220;
      
      private static var _lockBvx:Number = 0;
      
      private static var _lockBvy:Number = 0;
      
      private static var _lockX:Number = 0;
      
      private static var _lockY:Number = 0;
      
      private static var _replayG:Number = NaN;
      
      private static const HOLE_HIT_R:int = 28;
      
      private static var _syncIntervalMs:int = 150;
      
      private static const SYNC_MIN_GAP_MS:int = 250;
      
      private static const SYNC_GAP_MS:int = 140;
      
      private static const SYNC_GAP_AIR_MS:int = 80;
      
      private static const SYNC_ABS_MIN_MS:int = 70;
      
      private static const SYNC_QUIET_MS:int = 2000;
      
      private static const SYNC_HB_AIR_MS:int = 80;
      
      private static const SYNC_HB_GND_MS:int = 130;
      
      private static const SYNC_FLOOR_MS:int = 33;
      
      private static const SYNC_VEL_EPS:Number = 3.5;
      
      private static var _syncNextMs:int = 0;
      
      private static var _syncPrevVx:Number = 0;
      
      private static var _syncPrevVy:Number = 0;
      
      private static var _syncRoundStamp:Number = -1;
      
      private static var _lastPlayerRef:Object = null;
      
      private static const REPLAY_DRIFT_R:Number = 0.5;
      
      private static var _syncPrevMov:int = -999;
      
      private static var _syncPrevJump:Boolean = false;
      
      private static var _syncPrevDown:Boolean = false;
      
      private static var _animMovieClip:* = null;
      
      private static var _animMovieClipName:String = null;
      
      private static var _targetAnimClip:* = null;
      
      private static var _rpAnimDir:int = 0;
      
      private static var _rpAnimJump:Boolean = false;
      
      private static var _rpAnimDown:Boolean = false;
      
      private static var _rpHeldR:Boolean = false;
      
      private static var _rpHeldL:Boolean = false;
      
      private static var _rpHeldU:Boolean = false;
      
      private static var _rpHeldD:Boolean = false;
      
      private static var _rpDownRepeatCtr:int = 0;
      
      private static var _rpLastPktX:int = int.MIN_VALUE;
      
      private static var _rpLastPktY:int = int.MIN_VALUE;
      
      private static var _rpLastPktVy:int = int.MIN_VALUE;
      
      private static var _rpLastScaleX:Number = 1000000000000;
      
      private static var _rpPktSyncCtr:int = 0;
      
      private static var _rpLastPktSentMs:int = 0;
      
      private static var _rpPrevAirFrames:int = 0;
      
      private static var _rpPrevIsJump:Boolean = false;
      
      private static var _rpJumpTapStartMs:int = -1;
      
      private static var _rpLastDriftLogMs:int = 0;
      
      private static var _rpLastImpulseFrame:int = -100;
      
      private static var _rpPostImpulseFrames:int = 0;
      
      private static var _rpPostLandingFrames:int = 0;
      
      private static var _rpLastKeyedFrame:int = -1;
      
      private static var _isClimbingMode:Boolean = false;
      
      public static var recordedKeyEvents:Array = [];
      
      private static var _kevPointer:int = 0;
      
      private static var _rpLastKeyDispatchFrame:int = -100;
      
      private static var _rpFramesSinceLastAnchor:int = 0;
      
      private static var _rpEmaBpx:Number = 0;
      
      private static var _rpEmaBpy:Number = 0;
      
      private static var _rpEmaBvx:Number = 0;
      
      private static var _rpEmaBvy:Number = 0;
      
      private static var _rpEmaSa:Number = 0;
      
      private static var _rpEmaInit:Boolean = false;
      
      private static var _swPrevIsJump:Boolean = false;
      
      private static var _swPrevIsDown:Boolean = false;
      
      private static var _swPrevMoving:int = 0;
      
      private static var _kevTimer:Timer = null;
      
      private static var _recBadFrameCount:int = 0;
      
      private static var _recMaxDt:int = 0;
      
      private static var _rpPrevMR:Boolean = false;
      
      private static var _rpPrevML:Boolean = false;
      
      private static var _recKeyR:Boolean = false;
      
      private static var _recKeyL:Boolean = false;
      
      private static var _recKeyU:Boolean = false;
      
      private static var _recKeyD:Boolean = false;
      
      private static var _recKeysBound:Boolean = false;
      
      private static var _recKeyStage:* = null;
      
      private static var _animFrameRegistered:Boolean = false;
      
      private static var _movingRightName:String = null;
      
      private static var _movingLeftName:String = null;
      
      private static var _isDownName:String = null;
      
      private static var _staticSideName:String = null;
      
      private static var _isJumpFieldName:String = null;
      
      public static var isRecordingLocal:Boolean = false;
      
      public static var isReplayingLocal:Boolean = false;
      
      public static var recordedLocalPath:Array = [];
      
      private static var _localRecordStartMs:int = 0;
      
      private static var _localReplayStartMs:int = 0;
      
      private static var _localPlaybackIndex:int = 0;
      
      private static var _localHeldR:Boolean = false;
      
      private static var _localHeldL:Boolean = false;
      
      private static var _localHeldU:Boolean = false;
      
      private static var _localHeldD:Boolean = false;
      
      private static var _localOutboundPackets:Array = [];
      
      private static var _localPrevX:Number = 0;
      
      private static var _localPrevY:Number = 0;
      
      private static var _localPrevT:int = 0;
      
      private static var _recordStartMs:int = 0;
      
      private static var _recStartTimerElapsed:Array = [];
      
      private static var _recAccumPhase:Number = Number.NaN;
      
      private static var _replayStartMs:int = 0;
      
      public static var ruleMinMice:Boolean = false;
      
      public static var ruleMaxMice:Boolean = false;
      
      public static var ruleMaxWin:Boolean = false;
      
      public static var minMiceThreshold:int = 0;
      
      public static var maxMiceThreshold:int = 0;
      
      public static var maxWinThreshold:int = 260;
      
      public static var killMapEnabled:Boolean = false;
      
      public static var killMapList:String = "";
      
      public static var collectBox:Boolean = false;
      
      public static var alarmEnabled:Boolean = false;
      
      public static var alarmMapList:String = "";
      
      private static var _lastAlarmMap:int = -1;
      
      public static const RULE_STOP:int = 0;
      
      public static const RULE_CHANGEROOM:int = 1;
      
      public static const RULE_EXIT:int = 2;
      
      public static var ruleAction:int = 0;
      
      private static var _frames:int = 0;
      
      private static var _started:Boolean = false;
      
      private static var _moveKeysWarned:Boolean = false;
      
      private static var _keyLogCount:int = 0;
      
      public static var farmTimeMs:int = 5400;
      
      private static var _roundStart:int = -1;
      
      private static var _roundFromPacket:Boolean = false;
      
      private static var _movedThisRound:Boolean = false;
      
      private static var _jumpedThisRound:Boolean = false;
      
      private static var _wonThisRound:Boolean = false;
      
      private static var _lastTpz:Number = NaN;
      
      private static const SET_MOVE_TIME:int = 1400;
      
      private static var _wonMap:int = -1;
      
      private static const BOOTCAMP_REFIRE_MS:int = 900;
      
      private static var _stealthUntil:int = 0;
      
      private static var _stealthKeys:Array = [];
      
      private static var _dieDelay:int = 900;
      
      private static var _antiModFrames:int = 0;
      
      private static var _antiModTripped:Boolean = false;
      
      private static var _lastModQuery:int = -100000;
      
      private static var _modScanDue:int = 0;
      
      private static var _farmWasStarted:Boolean = false;
      
      public static const MOD_TAG:String = "#0010";
      
      private static var _pcDiag:Boolean = false;
      
      private static var _playerCode:int = 0;
      
      private static var _killAllActive:Boolean = false;
      
      public static var portalBlueKey:int = 84;
      
      public static var portalOrangeKey:int = 82;
      
      private static var _gJumpPrev:Boolean = false;
      
      private static var _gJumpOrig:Number = NaN;
      
      private static var _gAgilityPrev:Boolean = false;
      
      private static var _gMouseSizePrev:Boolean = false;
      
      private static var _gOpacityPrev:Boolean = false;
      
      private static var _lastJumpBoost:int = -100000;
      
      private static var _lastBoxCollectMs:int = 0;
      
      private static var _boxCollectedThisRound:Boolean = false;
      
      private static var _boxWinAtMs:int = 0;
      
      private static var _alarmBuffers:int = 0;
      
      private static var _alarmPhase:Number = 0;
      
      public static var fakeTpPinned:Boolean = false;
      
      public static var fakeTpX:Number = 0;
      
      public static var fakeTpY:Number = 0;
      
      private static const INBOUND_SNOOP_FALLBACK:Boolean = false;
      
      public static var replayWinMode:String = "none";
      
      private static var _stgHeld_37:Boolean = false;
      
      private static var _stgHeld_38:Boolean = false;
      
      private static var _stgHeld_39:Boolean = false;
      
      private static var _stgHeld_40:Boolean = false;
      
      public static var stgHeldSuppressCount:int = 0;
      
      public static const ADMIN_PURPLE:String = "#C061FF";
      
      private static var _welcomed:Boolean = false;
      
      private static var _annImmortal:Boolean = false;
      
      private static var _annFarm:Boolean = false;
      
      private static var _killed:Boolean = false;
      
      private static var _recHeldR:Boolean = false;
      
      private static var _recHeldL:Boolean = false;
      
      private static var _recHeldU:Boolean = false;
      
      private static var _recHeldD:Boolean = false;
      
      private static var _mapCodeField:String = null;
      
      private static var _mapCodeSearchTick:int = 0;
      
      public static var climbAssist:Boolean = false;
      
      private static var _climbLastMs:int = 0;
      
      private static var _climbWasAir:Boolean = false;
      
      private static const CLIMB_MIN_GAP_MS:int = 40;
      
      private static const CLIMB_FALLBACK_MS:int = 120;
      
      private static var _jp:String = "";
      
      private static var _ji:int = 0;
      
      private static var _discIsJumpField:String = null;
      
      private static var _discMovingRight:String = null;
      
      private static var _discMovingLeft:String = null;
      
      private static var _discIsDown:String = null;
      
      private static var _discStaticSide:String = null;
      
      private static var _discBoolFields:Array = null;
      
      private static var _discInitDone:Boolean = false;
      
      private static var _discCorrDone:Boolean = false;
      
      private static var _discCorrFrames:int = 0;
      
      private static var _corrTrueRight:Object = {};
      
      private static var _corrTrueLeft:Object = {};
      
      public function IxHacks()
      {
         super();
      }
      
      public static function init() : void
      {
         if(_started)
         {
            return;
         }
         _started = true;
         IxParser.subscribe(onPacket);
      }
      
      private static function onPacket(param1:int, param2:int, param3:ByteArray) : void
      {
         if(param1 == 5 && param2 == 2)
         {
            try
            {
               param3.position = 0;
               mapCode = param3.readInt();
               miceCount = param3.readShort();
               roundCode = param3.readUnsignedByte();
               _roundStart = getTimer();
               _roundFromPacket = true;
               _movedThisRound = false;
               _jumpedThisRound = false;
               IxLog.push("[net] round-init (5,2): map=" + mapCode + " mice=" + miceCount + " round=" + roundCode);
            }
            catch(e:Error)
            {
            }
         }
      }
      
      public static function update() : void
      {
         var _loc1_:* = undefined;
         var _loc3_:int = int(_frames + 1);
         _frames = _loc3_;
         if(_killed)
         {
            immortal = false;
            farmStarted = false;
            autoWin = false;
            autoDie = false;
            autoMove = false;
            return;
         }
         if(!_animFrameRegistered)
         {
            _loc1_ = stageOf();
            if(_loc1_ != null)
            {
               _loc1_.addEventListener(Event.EXIT_FRAME,runReplayAnimation,false,-1,true);
               _animFrameRegistered = true;
               IxLog.push("[replay] EXIT_FRAME animation handler registered (R96: post-step re-lock removed)");
            }
         }
         if(immortal)
         {
            IxKeys.setImmortal(int.MAX_VALUE);
         }
         if(fakeTpPinned)
         {
            if(IxKeys.isDead() || IxKeys.player() == null)
            {
               fakeTpPinned = false;
            }
            else
            {
               pinPlayerAt(fakeTpX,fakeTpY);
            }
         }
         antiModTick();
         shamanLoop();
         geneticLoop();
         runRulesCheck();
         runFarmLoop();
         runRecorderUpdate();
         runMultiRecUpdate();
         climbTick();
         announceState();
         if(_frames % 300 == 60)
         {
            IxLog.push("[status] keysLoaded=" + IxKeys.keysLoaded() + " player=" + (IxKeys.player() != null ? "OK" : "NULL") + " cheese=" + (IxKeys.cheese() != null ? "OK" : "NULL") + " hole=" + (IxKeys.hole() != null ? "OK" : "NULL") + " map=" + liveMapCode() + " mice=" + liveMiceCount() + " round=" + liveRoundCode() + " net{" + IxNet.status() + "}" + " in=" + IxEngine.inboundArmed() + " keysIn=" + IxEngine.keysInboundArmed());
         }
      }
      
      private static function runRulesCheck() : void
      {
         if(!farmStarted)
         {
            return;
         }
         if(isReplaying || isReplayingLocal)
         {
            return;
         }
         var _loc1_:int = liveMiceCount();
         var _loc2_:int = liveMapCode();
         if(alarmEnabled && _loc2_ > 0)
         {
            if(_loc2_ != _lastAlarmMap && killMapListMatches(alarmMapList,_loc2_))
            {
               _lastAlarmMap = _loc2_;
               playAlarmBeep();
               adminMessage("<b>ALARM</b> — entered map @" + _loc2_);
               IxLog.push("[hack] rule: Alarm -> map @" + _loc2_);
            }
            else if(_loc2_ != _lastAlarmMap && !killMapListMatches(alarmMapList,_loc2_))
            {
               _lastAlarmMap = -1;
            }
         }
         if(ruleMinMice && _loc1_ >= 0 && _loc1_ < minMiceThreshold)
         {
            doRuleAction("[MinMice]\n\nUsers:" + _loc1_);
            return;
         }
         if(ruleMaxMice && _loc1_ >= 0 && _loc1_ > maxMiceThreshold)
         {
            doRuleAction("[MaxMice]\n\nUsers:" + _loc1_);
            return;
         }
         if(ruleMaxWin && winCount > maxWinThreshold)
         {
            doRuleAction("[MaxWin]\n\nwin:" + winCount);
            return;
         }
         if(killMapEnabled && _loc2_ > 0 && killMapListMatches(killMapList,_loc2_) && !IxKeys.isDead())
         {
            IxLog.push("[hack] rule: KillMap -> kill (map=" + _loc2_ + ")");
            kill();
         }
      }
      
      public static function clockNow() : String
      {
         var _loc1_:Date = null;
         try
         {
            _loc1_ = new Date();
            return pad2(_loc1_.hours) + ":" + pad2(_loc1_.minutes) + ":" + pad2(_loc1_.seconds);
         }
         catch(e:Error)
         {
         }
         return "";
      }
      
      private static function doRuleAction(param1:String) : void
      {
         var _loc2_:String = param1.split("\n")[0];
         var _loc3_:String = clockNow();
         if(ruleAction == RULE_CHANGEROOM)
         {
            IxLog.push("[hack] rule: " + _loc2_ + " -> changeRoom @" + _loc3_);
            adminMessage(_loc2_ + " — changing room (" + _loc3_ + ")");
            IxKeys.chatCommand("room @" + IxRandom.GetRandomRoomName() + " " + IxRandom.GetRandomCha2(IxRandom.randomNumberGenerator(4,15)));
         }
         else if(ruleAction == RULE_EXIT)
         {
            IxLog.push("[hack] rule: " + _loc2_ + " -> exit @" + _loc3_);
            IxKeys.getDisconnect(param1 + "\nStopped at " + _loc3_);
         }
         else
         {
            IxLog.push("[hack] rule: " + _loc2_ + " -> stopFarm @" + _loc3_);
            adminMessage(_loc2_ + " — farm stopped (" + _loc3_ + ")");
         }
         farmStarted = false;
      }
      
      private static function antiModTick() : void
      {
         var _loc3_:Array = null;
         var _loc4_:String = null;
         var _loc1_:Boolean = antiMod && farmStarted;
         if(!_loc1_)
         {
            _antiModTripped = false;
            _modScanDue = 0;
            _farmWasStarted = false;
            return;
         }
         if(IxKeys.player() == null)
         {
            return;
         }
         var _loc2_:int = getTimer();
         if(!_farmWasStarted)
         {
            _lastModQuery = _loc2_ - 10000;
         }
         _farmWasStarted = true;
         if(_loc2_ - _lastModQuery >= 10000)
         {
            _lastModQuery = _loc2_;
            IxKeys.chatCommand("mod");
            _modScanDue = _loc2_ + 1200;
            IxLog.push("[hack] anti-mod: /mod");
         }
         if(_modScanDue != 0 && _loc2_ >= _modScanDue)
         {
            _modScanDue = 0;
            _loc3_ = detectModList();
            if(_loc3_.length > 0)
            {
               _loc4_ = clockNow();
               adminMessage("mods online: " + _loc3_.join(", ") + " — farm stopped (" + _loc4_ + ")");
               _antiModTripped = true;
               farmStarted = false;
               releaseStealthKeys();
               IxLog.push("[hack] ANTI-MOD: mod online (" + _loc3_.join(", ") + ") — farm stopped @" + _loc4_);
            }
            else
            {
               adminMessage("no mod online");
               _antiModTripped = false;
            }
         }
      }
      
      private static function detectModList() : Array
      {
         var t:String = null;
         var i:int = 0;
         var start:int = 0;
         var nm:String = null;
         var low:String = null;
         var list:* = undefined;
         var k:String = null;
         var pl:* = undefined;
         var g:String = null;
         var out:Array = [];
         var seen:Object = {};
         try
         {
            t = IxKeys.screenText();
            if(t != null)
            {
               i = t.indexOf(MOD_TAG);
               while(i != -1)
               {
                  start = i;
                  while(start > 0 && t.charCodeAt(start - 1) > 32 && t.charAt(start - 1) != ">" && t.charAt(start - 1) != "," && t.charAt(start - 1) != ":")
                  {
                     start--;
                  }
                  nm = t.substring(start,i + MOD_TAG.length);
                  low = nm.toLowerCase();
                  if(nm.length > MOD_TAG.length && seen[low] == null)
                  {
                     seen[low] = true;
                     out.push(nm);
                  }
                  i = t.indexOf(MOD_TAG,i + MOD_TAG.length);
               }
            }
         }
         catch(ec:Error)
         {
         }
         try
         {
            list = IxKeys.root()[IxKeys.name("ListeJoueur")];
            if(list != null)
            {
               for(k in list)
               {
                  pl = list[k];
                  if(pl != null)
                  {
                     g = "";
                     try
                     {
                        g = String(pl[IxKeys.name("GameName")]);
                     }
                     catch(eg:Error)
                     {
                        continue;
                     }
                     if(g != null && g.indexOf(MOD_TAG) != -1 && seen[g.toLowerCase()] == null)
                     {
                        seen[g.toLowerCase()] = true;
                        out.push(g);
                     }
                  }
               }
            }
         }
         catch(el:Error)
         {
         }
         return out;
      }
      
      private static function detectMod() : String
      {
         var m:String = null;
         var list:* = undefined;
         var me:String = null;
         var key:String = null;
         var pl:* = undefined;
         var nm:String = null;
         var watch:Array = parseWatchList(antiModWatch);
         try
         {
            m = scanTextForMod(IxKeys.screenText(),watch);
            if(m != null)
            {
               return m;
            }
         }
         catch(ec:Error)
         {
         }
         try
         {
            list = IxKeys.root()[IxKeys.name("ListeJoueur")];
            if(list != null)
            {
               me = IxKeys.playerName();
               for(key in list)
               {
                  pl = list[key];
                  if(pl != null)
                  {
                     nm = "";
                     try
                     {
                        nm = String(pl[IxKeys.name("GameName")]);
                     }
                     catch(eg:Error)
                     {
                        continue;
                     }
                     if(!(nm == null || nm.length == 0 || nm == me))
                     {
                        if(nameIsMod(nm,watch))
                        {
                           return nm;
                        }
                     }
                  }
               }
            }
         }
         catch(el:Error)
         {
         }
         return null;
      }
      
      private static function nameIsMod(param1:String, param2:Array) : Boolean
      {
         if(param1.indexOf(MOD_TAG) != -1)
         {
            return true;
         }
         var _loc3_:String = param1.toLowerCase();
         var _loc4_:int = 0;
         while(_loc4_ < param2.length)
         {
            if(_loc3_ == String(param2[_loc4_]))
            {
               return true;
            }
            _loc4_++;
         }
         return false;
      }
      
      private static function scanTextForMod(param1:String, param2:Array) : String
      {
         var _loc6_:* = 0;
         if(param1 == null)
         {
            return null;
         }
         var _loc3_:int = param1.indexOf(MOD_TAG);
         if(_loc3_ != -1)
         {
            _loc6_ = _loc3_;
            while(_loc6_ > 0 && param1.charCodeAt(_loc6_ - 1) > 32)
            {
               _loc6_--;
            }
            return param1.substring(_loc6_,_loc3_ + MOD_TAG.length);
         }
         var _loc4_:String = param1.toLowerCase();
         var _loc5_:int = 0;
         while(_loc5_ < param2.length)
         {
            if(String(param2[_loc5_]).length > 0 && _loc4_.indexOf(String(param2[_loc5_])) != -1)
            {
               return String(param2[_loc5_]);
            }
            _loc5_++;
         }
         return null;
      }
      
      private static function parseWatchList(param1:String) : Array
      {
         var _loc5_:String = null;
         var _loc2_:Array = [];
         if(param1 == null)
         {
            return _loc2_;
         }
         var _loc3_:Array = param1.split(/[\s,]+/);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc5_ = String(_loc3_[_loc4_]).toLowerCase();
            if(_loc5_.length > 0)
            {
               _loc2_.push(_loc5_);
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public static function sendChat(param1:String) : void
      {
         if(param1 == null || param1.length == 0)
         {
            return;
         }
         if(IxKeys.player() == null)
         {
            IxLog.push("[chat] sendChat skipped — not in a room yet");
            return;
         }
         var _loc2_:String = param1.charAt(0) == "/" ? param1.substr(1) : param1;
         IxKeys.chatCommand(_loc2_);
         IxLog.push("[chat] sendChat: " + param1);
      }
      
      public static function shamanSkillPacket(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = new ByteArray();
         _loc3_.writeByte(param1);
         _loc3_.writeByte(param2);
         IxNet.parsePacket(8,10,_loc3_);
      }
      
      public static function shamanSpawn(param1:int, param2:Boolean = false) : void
      {
         IxKeys.createObject(param1,int(IxKeys.mouseGX()),int(IxKeys.mouseGY()),0,0,0,param2);
         IxLog.push("[shaman] spawn type=" + param1 + (param2 ? " (ghost)" : ""));
      }
      
      public static function conjuration() : void
      {
         var _loc1_:Number = IxKeys.mouseGX() / 10;
         var _loc2_:Number = IxKeys.mouseGY() / 10;
         IxNet.parseOldPacket(4,14,_loc1_,_loc2_);
         setTimeout(destroyConjuration,5000,_loc1_,_loc2_);
      }
      
      private static function destroyConjuration(param1:Number, param2:Number) : void
      {
         IxNet.parseOldPacket(4,15,param1,param2);
      }
      
      public static function transformationCat() : void
      {
         var _loc1_:int = livePlayerCode();
         if(_loc1_ == 0)
         {
            IxLog.push("[shaman] cat: playerCode unresolved (need (26,2) capture)");
            return;
         }
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.writeInt(_loc1_);
         _loc2_.writeByte(1);
         IxNet.parsePacket(5,43,_loc2_);
         IxLog.push("[shaman] cat (pc=" + _loc1_ + ")");
      }
      
      public static function transformationBat() : void
      {
         var _loc1_:int = livePlayerCode();
         if(_loc1_ == 0)
         {
            IxLog.push("[shaman] bat: playerCode unresolved (need (26,2) capture)");
            return;
         }
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.writeInt(_loc1_);
         _loc2_.writeByte(1);
         IxNet.parsePacket(8,66,_loc2_);
         IxLog.push("[shaman] bat (pc=" + _loc1_ + ")");
      }
      
      public static function setPlayerCode(param1:int) : void
      {
         _playerCode = param1;
      }
      
      private static function livePlayerCode() : int
      {
         var _loc3_:String = null;
         var _loc4_:int = 0;
         var _loc5_:Object = null;
         var _loc6_:int = 0;
         if(_playerCode != 0)
         {
            return _playerCode;
         }
         var _loc1_:Array = ["playerCode","player_id2","player_id"];
         var _loc2_:int = 0;
         for(; _loc2_ < _loc1_.length; _loc2_++)
         {
            _loc3_ = IxKeys.name(_loc1_[_loc2_]);
            if(_loc3_ != null)
            {
               try
               {
                  _loc4_ = int(IxKeys.root()[_loc3_]);
                  if(_loc4_ != 0)
                  {
                     return logPc(_loc1_[_loc2_],"root",_loc4_);
                  }
               }
               catch(e:Error)
               {
               }
               try
               {
                  _loc5_ = IxKeys.player();
                  if(_loc5_ != null)
                  {
                     _loc6_ = int(_loc5_[_loc3_]);
                     if(_loc6_ != 0)
                     {
                        return logPc(_loc1_[_loc2_],"player",_loc6_);
                     }
                  }
               }
               catch(e2:Error)
               {
                  continue;
               }
            }
         }
         if(!_pcDiag)
         {
            _pcDiag = true;
            IxLog.push("[shaman] playerCode: NONE of playerCode/player_id2/player_id resolved (cat/bat need inbound (26,2))");
         }
         return 0;
      }
      
      private static function logPc(param1:String, param2:String, param3:int) : int
      {
         if(!_pcDiag)
         {
            _pcDiag = true;
            IxLog.push("[shaman] playerCode=" + param3 + " via " + param1 + " on " + param2);
         }
         return param3;
      }
      
      public static function killAllToggle() : void
      {
         _killAllActive = !_killAllActive;
         if(_killAllActive)
         {
            IxLog.push("[shaman] KillAll ON");
            killAllTick();
         }
         else
         {
            IxLog.push("[shaman] KillAll OFF");
         }
      }
      
      private static function killAllTick() : void
      {
         var _loc1_:Object = null;
         if(!_killAllActive)
         {
            return;
         }
         if(IxKeys.isGuide())
         {
            _loc1_ = firstAliveOther();
            if(_loc1_ != null)
            {
               try
               {
                  IxKeys.createObject(26,int(_loc1_.x),int(_loc1_.y),0,0,0,false);
                  IxKeys.createObject(27,-99999,-99999,0,0,0,false);
               }
               catch(e:Error)
               {
               }
            }
         }
         setTimeout(killAllTick,1500);
      }
      
      private static function firstAliveOther() : Object
      {
         var _loc1_:* = undefined;
         var _loc2_:Object = null;
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc5_:* = undefined;
         var _loc6_:Boolean = false;
         try
         {
            _loc1_ = IxKeys.root()[IxKeys.name("ListeJoueur")];
            _loc2_ = IxKeys.player();
            _loc3_ = IxKeys.name("Mort");
            for(_loc4_ in _loc1_)
            {
               _loc5_ = _loc1_[_loc4_];
               if(!(_loc5_ == null || _loc5_ == _loc2_))
               {
                  _loc6_ = false;
                  try
                  {
                     _loc6_ = Boolean(_loc5_[_loc3_]);
                  }
                  catch(e:Error)
                  {
                  }
                  if(!_loc6_)
                  {
                     return _loc5_;
                  }
               }
            }
         }
         catch(e2:Error)
         {
         }
         return null;
      }
      
      public static function shamanLoop() : void
      {
         if(_killed)
         {
            return;
         }
         if(!(shRocketMouse || shSpeedyBalloon || shFastCreating || shDivineMode))
         {
            return;
         }
         IxKeys.setDistanceInvoc(shDivineMode ? 9999 : 120);
         if(shRocketMouse)
         {
            IxKeys.setGuide(true);
            shamanSkillPacket(90138,10);
         }
         if(IxKeys.isGuide())
         {
            if(shSpeedyBalloon)
            {
               shamanSkillPacket(45,5000);
            }
            if(shFastCreating)
            {
               shamanSkillPacket(49,0);
            }
         }
      }
      
      public static function shamanKey(param1:int) : void
      {
         if(param1 == portalBlueKey && shPortal)
         {
            shamanSpawn(26);
         }
         if(param1 == portalOrangeKey && shPortal)
         {
            shamanSpawn(27);
         }
      }
      
      public static function geneticLoop() : void
      {
         var _loc1_:Number = NaN;
         if(_killed)
         {
            return;
         }
         if(gJump)
         {
            if(!_gJumpPrev)
            {
               _loc1_ = IxKeys.getJump();
               if(!isNaN(_loc1_))
               {
                  _gJumpOrig = _loc1_;
               }
            }
            IxKeys.setJump(gJumpVal);
         }
         else if(_gJumpPrev && !isNaN(_gJumpOrig))
         {
            IxKeys.setJump(_gJumpOrig);
         }
         _gJumpPrev = gJump;
         if(gAgility)
         {
            IxKeys.setLeve(gAgilityVal);
         }
         else if(_gAgilityPrev)
         {
            IxKeys.setLeve(1);
         }
         _gAgilityPrev = gAgility;
         if(gMouseSize)
         {
            IxKeys.setMouseSize(gMouseSizeVal);
         }
         else if(_gMouseSizePrev)
         {
            IxKeys.setMouseSize(1);
         }
         _gMouseSizePrev = gMouseSize;
         if(gCheeseSize)
         {
            cheeseSizeSkill(gCheeseSizeVal);
         }
         if(gHidePlayers)
         {
            hidePlayers();
         }
         if(gInterfaceOpacity)
         {
            setInterfaceAlpha(gInterfaceOpacityVal);
         }
         else if(_gOpacityPrev)
         {
            setInterfaceAlpha(1);
         }
         _gOpacityPrev = gInterfaceOpacity;
      }
      
      public static function geneticSpeedKey(param1:int) : void
      {
         if(!gSpeed || gSpeedVal == 0)
         {
            return;
         }
         var _loc2_:int = int(gSpeedVal) + 30;
         if(param1 == 37 || param1 == 65)
         {
            IxNet.applyMovePlayer(0,0,false,-_loc2_,0,false);
         }
         else if(param1 == 39 || param1 == 68)
         {
            IxNet.applyMovePlayer(0,0,false,_loc2_,0,false);
         }
      }
      
      public static function geneticJumpKey(param1:int) : void
      {
         if(!gJump)
         {
            return;
         }
         if(param1 != 38 && param1 != 32)
         {
            return;
         }
         var _loc2_:int = getTimer();
         if(_loc2_ - _lastJumpBoost < 350)
         {
            return;
         }
         _lastJumpBoost = _loc2_;
         IxNet.applyMovePlayer(0,0,false,0,-int(gJumpVal * 60),false);
      }
      
      public static function cheeseSizeSkill(param1:Number) : void
      {
         var w:Number = NaN;
         var v:Number = param1;
         var c:Object = IxKeys.cheese();
         if(c == null)
         {
            return;
         }
         try
         {
            w = Number(c.width);
         }
         catch(e:Error)
         {
            return;
         }
         if(v < 10)
         {
            if(w >= 30)
            {
               shamanSkillPacket(257,50);
            }
         }
         else if(v < 20)
         {
            if(w <= 30)
            {
               shamanSkillPacket(257,200);
            }
            if(w >= 90)
            {
               shamanSkillPacket(257,50);
            }
         }
         else if(w <= 90)
         {
            shamanSkillPacket(257,200);
         }
      }
      
      public static function hidePlayers() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:Object = null;
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc5_:* = undefined;
         try
         {
            _loc1_ = IxKeys.root()[IxKeys.name("ListeJoueur")];
            _loc2_ = IxKeys.player();
            _loc3_ = IxKeys.name("Mort");
            for(_loc4_ in _loc1_)
            {
               _loc5_ = _loc1_[_loc4_];
               if(!(_loc5_ == null || _loc5_ == _loc2_))
               {
                  try
                  {
                     _loc5_[_loc3_] = true;
                  }
                  catch(e1:Error)
                  {
                  }
                  try
                  {
                     if(_loc5_.parent != null && Boolean(_loc5_.parent.contains(_loc5_)))
                     {
                        _loc5_.parent.removeChild(_loc5_);
                     }
                  }
                  catch(e2:Error)
                  {
                     continue;
                  }
               }
            }
         }
         catch(e:Error)
         {
         }
      }
      
      public static function setInterfaceAlpha(param1:Number) : void
      {
         var _loc2_:* = undefined;
         try
         {
            _loc2_ = IxKeys.root()["_I"];
            if(_loc2_ != null)
            {
               _loc2_.alpha = param1;
            }
         }
         catch(e:Error)
         {
         }
      }
      
      private static function collectGiftBox() : Boolean
      {
         var _loc1_:int = getTimer();
         if(_loc1_ - _lastBoxCollectMs < 350)
         {
            return false;
         }
         var _loc2_:Object = IxKeys.player();
         if(_loc2_ == null)
         {
            return false;
         }
         var _loc3_:* = IxKeys.root();
         if(_loc3_ == null)
         {
            try
            {
               _loc3_ = _loc2_.parent;
            }
            catch(e:Error)
            {
            }
         }
         return scanForBox(_loc3_,0);
      }
      
      private static function scanForBox(param1:*, param2:int) : Boolean
      {
         var i:int;
         var n:int = 0;
         var ch:* = undefined;
         var pl:Object = null;
         var tx:Number = NaN;
         var ty:Number = NaN;
         var b:Rectangle = null;
         var container:* = param1;
         var depth:int = param2;
         if(container == null || depth > 20)
         {
            return false;
         }
         try
         {
            n = int(container.numChildren);
         }
         catch(e:Error)
         {
            return false;
         }
         i = 0;
         while(i < n)
         {
            try
            {
               ch = container.getChildAt(i);
            }
            catch(ec:Error)
            {
               i++;
               continue;
            }
            try
            {
               if(Boolean(ch != null && ch.visible) && Boolean(Math.round(ch.width) == 37) && Math.round(ch.height) == 39)
               {
                  pl = IxKeys.player();
                  if(pl != null)
                  {
                     tx = Number(ch.x);
                     ty = Number(ch.y);
                     try
                     {
                        if(pl.parent != null)
                        {
                           b = ch.getBounds(pl.parent);
                           tx = b.x + b.width * 0.5;
                           ty = b.y + b.height * 0.5;
                        }
                     }
                     catch(eb:Error)
                     {
                     }
                     if(tx >= 10 && ty >= 10)
                     {
                        pinPlayerAt(tx,ty);
                        IxNet.applyMovePlayer(int(Math.round(tx)),int(Math.round(ty)),false,0,0,false);
                        _lastBoxCollectMs = getTimer();
                        IxLog.push("[hack] collectBox -> " + int(Math.round(tx)) + "," + int(Math.round(ty)));
                        return true;
                     }
                  }
               }
            }
            catch(ew:Error)
            {
            }
            try
            {
               if(int(ch.numChildren) > 0 && scanForBox(ch,depth + 1))
               {
                  return true;
               }
            }
            catch(er:Error)
            {
            }
            i++;
         }
         return false;
      }
      
      public static function playAlarmBeep() : void
      {
         var snd:Sound = null;
         try
         {
            snd = new Sound();
            snd.addEventListener(SampleDataEvent.SAMPLE_DATA,fillAlarm);
            _alarmBuffers = 7;
            _alarmPhase = 0;
            snd.play();
         }
         catch(e:Error)
         {
            IxLog.push("[hack] alarm beep err: " + e.message);
         }
      }
      
      private static function fillAlarm(param1:SampleDataEvent) : void
      {
         var _loc3_:Number = NaN;
         if(_alarmBuffers <= 0)
         {
            return;
         }
         var _loc5_:int = int(_alarmBuffers - 1);
         _alarmBuffers = _loc5_;
         var _loc2_:int = 0;
         while(_loc2_ < 2048)
         {
            _loc3_ = Math.sin(_alarmPhase) >= 0 ? 0.35 : -0.35;
            _alarmPhase += 0.13;
            param1.data.writeFloat(_loc3_);
            param1.data.writeFloat(_loc3_);
            _loc2_++;
         }
      }
      
      private static function runFarmLoop() : void
      {
         var _loc4_:Boolean = false;
         if(!farmStarted)
         {
            releaseStealthKeys();
            return;
         }
         if(isReplaying || isReplayingLocal)
         {
            releaseStealthKeys();
            return;
         }
         if(!(autoWin || autoDie || autoMove))
         {
            releaseStealthKeys();
            return;
         }
         var _loc1_:Number = IxKeys.roundStamp();
         if(!isNaN(_loc1_) && _loc1_ != int.MAX_VALUE)
         {
            if(_loc1_ != _lastTpz)
            {
               _lastTpz = _loc1_;
               _roundStart = getTimer();
               _movedThisRound = false;
               _jumpedThisRound = false;
               _wonThisRound = false;
               beginRound();
            }
         }
         else if(_loc1_ == int.MAX_VALUE)
         {
            _lastTpz = _loc1_;
         }
         else
         {
            _loc4_ = IxKeys.ready() && IxKeys.cheese() != null && IxKeys.hole() != null;
            if(_loc4_)
            {
               if(_roundStart < 0)
               {
                  _roundStart = getTimer();
                  _movedThisRound = false;
                  _jumpedThisRound = false;
                  _wonThisRound = false;
                  beginRound();
               }
            }
            else
            {
               _roundStart = -1;
            }
         }
         if(_roundStart < 0)
         {
            return;
         }
         var _loc2_:int = getTimer() - _roundStart;
         IxKeys.setImmortal(int.MAX_VALUE);
         var _loc3_:int = farmTimeMs >= 5000 ? farmTimeMs : 5000;
         if(!_wonThisRound && _loc2_ < _loc3_)
         {
            stealthMoveTick();
            if(!_movedThisRound)
            {
               _movedThisRound = true;
               IxLog.push("[hack] farm: wander until " + (autoWin ? "win" : "die") + " (FarmTime=" + _loc3_ + ")");
            }
         }
         if(_loc2_ >= _loc3_ && !_wonThisRound)
         {
            if(collectBox && !_boxCollectedThisRound && _boxWinAtMs == 0 && !IxKeys.isDead() && IxKeys.player() != null)
            {
               releaseStealthKeys();
               if(collectGiftBox())
               {
                  _boxCollectedThisRound = true;
                  _boxWinAtMs = getTimer() + 400;
                  return;
               }
            }
            if(_boxWinAtMs > 0 && getTimer() < _boxWinAtMs)
            {
               return;
            }
         }
         if(_loc2_ >= _loc3_ && !_wonThisRound)
         {
            _wonThisRound = true;
            releaseStealthKeys();
            if(autoWin)
            {
               teleWin();
               var _loc6_:int = int(winCount + 1);
               winCount = _loc6_;
               _wonMap = mapCode;
               IxLog.push("[hack] farm: stealth teleWin (win #" + winCount + ")");
            }
            else
            {
               kill();
               IxLog.push("[hack] farm: wander then /mort (t=" + _loc2_ + ")");
            }
         }
         if(autoWin && _wonThisRound && mapCode == _wonMap && getTimer() - _roundStart >= farmTimeMs + BOOTCAMP_REFIRE_MS && IxKeys.cheese() != null && IxKeys.hole() != null)
         {
            _roundStart = getTimer();
            _movedThisRound = false;
            _jumpedThisRound = false;
            _wonThisRound = false;
            beginRound();
            IxLog.push("[hack] farm: bootcamp re-arm (map " + mapCode + " unchanged — retry win)");
         }
      }
      
      private static function beginRound() : void
      {
         _boxCollectedThisRound = false;
         _boxWinAtMs = 0;
         releaseStealthKeys();
         unpinFakeTeleport();
         _stealthUntil = 0;
         _dieDelay = IxRandom.randomNumberGenerator(700,1900);
      }
      
      private static function releaseStealthKeys() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < _stealthKeys.length)
         {
            holdKeyUp(int(_stealthKeys[_loc1_]));
            _loc1_++;
         }
         _stealthKeys = [];
      }
      
      private static function stealthMoveTick() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = getTimer();
         if(_loc1_ < _stealthUntil)
         {
            return;
         }
         releaseStealthKeys();
         var _loc2_:int = IxRandom.randomNumberGenerator(0,99);
         if(_loc2_ < 28)
         {
            _stealthKeys = [39];
            _loc3_ = IxRandom.randomNumberGenerator(350,900);
         }
         else if(_loc2_ < 54)
         {
            _stealthKeys = [37];
            _loc3_ = IxRandom.randomNumberGenerator(350,900);
         }
         else if(_loc2_ < 71)
         {
            _stealthKeys = [39,38];
            _loc3_ = IxRandom.randomNumberGenerator(250,550);
         }
         else if(_loc2_ < 85)
         {
            _stealthKeys = [37,38];
            _loc3_ = IxRandom.randomNumberGenerator(250,550);
         }
         else if(_loc2_ < 93)
         {
            _stealthKeys = [38];
            _loc3_ = IxRandom.randomNumberGenerator(150,350);
         }
         else
         {
            _stealthKeys = [];
            _loc3_ = IxRandom.randomNumberGenerator(150,500);
         }
         var _loc4_:int = 0;
         while(_loc4_ < _stealthKeys.length)
         {
            holdKeyDown(int(_stealthKeys[_loc4_]));
            _loc4_++;
         }
         _stealthUntil = _loc1_ + _loc3_;
      }
      
      private static function bw() : ByteArray
      {
         var _loc1_:ByteArray = new ByteArray();
         _loc1_.endian = Endian.BIG_ENDIAN;
         return _loc1_;
      }
      
      public static function teleport(param1:Number, param2:Number) : void
      {
         var _loc3_:Boolean = IxNet.applyMovePlayer(int(param1),int(param2),false,0,0,false);
         IxLog.push("[hack] teleport " + int(param1) + "," + int(param2) + (_loc3_ ? " sent" : " FAILED"));
      }
      
      public static function fakeTeleport(param1:Number, param2:Number) : void
      {
         var _loc3_:Object = IxKeys.player();
         if(_loc3_ == null)
         {
            return;
         }
         var _loc4_:Number = param1 - fakeTpX;
         var _loc5_:Number = param2 - fakeTpY;
         if(fakeTpPinned && Math.sqrt(_loc4_ * _loc4_ + _loc5_ * _loc5_) < 35)
         {
            unpinFakeTeleport();
            return;
         }
         fakeTpPinned = true;
         fakeTpX = param1;
         fakeTpY = param2;
         pinPlayerAt(param1,param2);
         adminMessage("Fake TP: pinned at " + int(param1) + "," + int(param2) + " (Shift+V, ESC, or click mouse to unpin)");
         IxLog.push("[hack] fakeTeleport pinned " + int(param1) + "," + int(param2));
      }
      
      public static function unpinFakeTeleport() : void
      {
         if(fakeTpPinned)
         {
            fakeTpPinned = false;
            adminMessage("Fake TP: unpinned");
            IxLog.push("[hack] fakeTeleport unpinned");
         }
      }
      
      public static function pinPlayerAt(param1:Number, param2:Number) : void
      {
         var _loc4_:String = null;
         var _loc5_:Object = null;
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc9_:String = null;
         var _loc10_:String = null;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:String = null;
         var _loc14_:String = null;
         var _loc15_:Object = null;
         var _loc16_:Boolean = false;
         var _loc17_:Object = null;
         var _loc18_:Object = null;
         var _loc19_:String = null;
         var _loc20_:Object = null;
         var _loc21_:Object = null;
         var _loc22_:Object = null;
         var _loc3_:Object = IxKeys.player();
         if(_loc3_ == null)
         {
            return;
         }
         try
         {
            _loc3_.x = param1;
            _loc3_.y = param2;
         }
         catch(_ep:Error)
         {
         }
         try
         {
            _loc4_ = IxKeys.name("body");
            _loc5_ = _loc4_ != null ? _loc3_[_loc4_] : null;
            if(_loc5_ != null)
            {
               _loc6_ = IxKeys.name("Vec2_x");
               _loc7_ = IxKeys.name("Vec2_y");
               _loc8_ = IxKeys.name("position");
               _loc9_ = IxKeys.name("velocity");
               _loc10_ = IxKeys.name("bodySweep");
               _loc11_ = param1 / 30;
               _loc12_ = param2 / 30;
               if(_loc8_ != null && _loc6_ != null && _loc7_ != null)
               {
                  _loc15_ = _loc5_[_loc8_];
                  if(_loc15_ != null)
                  {
                     _loc16_ = false;
                     try
                     {
                        _loc17_ = _loc15_["position"];
                        if(_loc17_ != null)
                        {
                           _loc17_[_loc6_] = _loc11_;
                           _loc17_[_loc7_] = _loc12_;
                           _loc16_ = true;
                        }
                     }
                     catch(_ei:Error)
                     {
                     }
                     if(!_loc16_)
                     {
                        try
                        {
                           _loc15_[_loc6_] = _loc11_;
                           _loc15_[_loc7_] = _loc12_;
                        }
                        catch(_epos:Error)
                        {
                        }
                     }
                  }
               }
               if(_loc10_ != null && _loc6_ != null && _loc7_ != null)
               {
                  _loc18_ = _loc5_[_loc10_];
                  if(_loc18_ != null)
                  {
                     _loc19_ = IxKeys.name("sweepC");
                     if(_loc19_ != null)
                     {
                        try
                        {
                           _loc20_ = _loc18_[_loc19_];
                           if(_loc20_ != null)
                           {
                              _loc20_[_loc6_] = _loc11_;
                              _loc20_[_loc7_] = _loc12_;
                           }
                        }
                        catch(_esc:Error)
                        {
                        }
                     }
                  }
               }
               if(_loc9_ != null && _loc6_ != null && _loc7_ != null)
               {
                  try
                  {
                     _loc21_ = _loc5_[_loc9_];
                     if(_loc21_ != null)
                     {
                        _loc21_[_loc6_] = 0;
                        _loc21_[_loc7_] = 0;
                     }
                  }
                  catch(_ev:Error)
                  {
                  }
               }
               _loc13_ = IxKeys.name("angularVel");
               if(_loc13_ != null)
               {
                  try
                  {
                     _loc5_[_loc13_] = 0;
                  }
                  catch(_eav:Error)
                  {
                  }
               }
               _loc14_ = IxKeys.name("bodyForceAccum");
               if(_loc14_ != null && _loc6_ != null && _loc7_ != null)
               {
                  try
                  {
                     _loc22_ = _loc5_[_loc14_];
                     if(_loc22_ != null)
                     {
                        _loc22_[_loc6_] = 0;
                        _loc22_[_loc7_] = 0;
                     }
                  }
                  catch(_efa:Error)
                  {
                  }
               }
            }
         }
         catch(_eb:Error)
         {
         }
      }
      
      public static function kill() : void
      {
         var _loc1_:int = liveRoundCode();
         var _loc2_:ByteArray = bw();
         _loc2_.writeInt(_loc1_);
         _loc2_.writeByte(0);
         IxNet.sendPacket(4,5,_loc2_);
         IxLog.push("[hack] kill (round=" + _loc1_ + ")");
      }
      
      public static function instantWin() : void
      {
         teleWin();
      }
      
      public static function teleWin() : void
      {
         var _loc1_:Object = IxKeys.cheese();
         var _loc2_:Object = IxKeys.hole();
         if(_loc1_ == null || _loc2_ == null)
         {
            IxLog.push("[hack] teleWin: cheese/hole not resolved (cheese=" + (_loc1_ != null ? "OK" : "NULL") + " hole=" + (_loc2_ != null ? "OK" : "NULL") + ")");
            return;
         }
         var _loc3_:int = int(_loc1_.x) + 1;
         var _loc4_:int = int(_loc1_.y) + 1;
         var _loc5_:int = int(_loc2_[1]);
         var _loc6_:int = int(_loc2_[2]);
         IxNet.applyMovePlayer(_loc3_,_loc4_,false,0,0,false);
         setTimeout(teleWinHole,150,_loc5_,_loc6_);
         IxLog.push("[hack] teleWin cheese " + _loc3_ + "," + _loc4_ + " -> hole " + _loc5_ + "," + _loc6_);
      }
      
      private static function teleWinHole(param1:int, param2:int) : void
      {
         IxNet.applyMovePlayer(param1,param2,false,0,0,false);
      }
      
      private static function liveRoundCode() : int
      {
         var _loc1_:int = IxKeys.roundCodeLive();
         return _loc1_ != 0 ? _loc1_ : roundCode;
      }
      
      public static function liveMapCode() : int
      {
         var _loc1_:int = IxKeys.mapCodeLive();
         if(_loc1_ > 0)
         {
            return _loc1_;
         }
         return INBOUND_SNOOP_FALLBACK && mapCode > 0 ? mapCode : -1;
      }
      
      public static function liveMiceCount() : int
      {
         var _loc1_:int = IxKeys.miceCountLive();
         if(_loc1_ >= 0)
         {
            return _loc1_;
         }
         return INBOUND_SNOOP_FALLBACK ? miceCount : -1;
      }
      
      private static function killMapListMatches(param1:String, param2:int) : Boolean
      {
         var _loc5_:String = null;
         if(param1 == null || param2 <= 0)
         {
            return false;
         }
         var _loc3_:Array = param1.split(/[\s,]+/);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc5_ = String(_loc3_[_loc4_]);
            if(_loc5_.length > 0)
            {
               if(_loc5_.charAt(0) == "@")
               {
                  _loc5_ = _loc5_.substr(1);
               }
               if(_loc5_.length > 0 && int(_loc5_) == param2)
               {
                  return true;
               }
            }
            _loc4_++;
         }
         return false;
      }
      
      public static function sendCheesePacket() : void
      {
         var b:ByteArray = null;
         var cheese:Object = IxKeys.cheese();
         if(cheese == null)
         {
            IxLog.push("[win] cheese null");
            return;
         }
         try
         {
            b = bw();
            b.writeInt(liveRoundCode());
            b.writeShort(int(cheese.x));
            b.writeShort(int(cheese.y));
            b.writeByte(0);
            b.writeShort(15);
            IxNet.sendPacket(5,19,b);
            IxLog.push("[win] send_cheese (5,19)");
         }
         catch(e:Error)
         {
            IxLog.push("[win] cheese err: " + e.message);
         }
      }
      
      public static function sendHolePacket() : void
      {
         var b:ByteArray = null;
         var hole:Object = IxKeys.hole();
         if(hole == null)
         {
            IxLog.push("[win] hole null");
            return;
         }
         try
         {
            b = bw();
            b.writeByte(int(hole[0]));
            b.writeInt(liveRoundCode());
            b.writeInt(readMapCode());
            b.writeShort(15);
            b.writeShort(int(hole[1]));
            b.writeShort(int(hole[2]));
            IxNet.sendPacket(5,18,b);
            IxLog.push("[win] send_hole (5,18)");
         }
         catch(e:Error)
         {
            IxLog.push("[win] hole err: " + e.message);
         }
      }
      
      public static function realWin() : void
      {
         if(liveRoundCode() <= 0)
         {
            IxLog.push("[win] SKIP realWin — round_code unresolved (<=0)");
            return;
         }
         sendCheesePacket();
         sendHolePacket();
      }
      
      private static function doReplayWin() : void
      {
         if(replayWinMode == "packet")
         {
            IxLog.push("[replay-win] mode=packet -> realWin (5,19/5,18) — WRONG protocol, reproduces the DC");
            realWin();
         }
         else if(replayWinMode == "natural")
         {
            IxLog.push("[replay-win] mode=natural -> letting the game fire the real cheese/hole packets");
         }
         else
         {
            IxLog.push("[replay-win] mode=none -> no win send (frozen at hole) = no DC");
         }
      }
      
      public static function cycleReplayWinMode() : void
      {
         replayWinMode = replayWinMode == "keydrive" ? "none" : (replayWinMode == "none" ? "keydrive" : (replayWinMode == "win" ? "natural" : (replayWinMode == "natural" ? "packet" : "keydrive")));
         adminMessage("Replay win mode: " + replayWinMode + (replayWinMode == "keydrive" ? "  (KEY-DRIVEN legit walk/jump — real physics, server-trusted; the WIN attempt)" : (replayWinMode == "none" ? "  (auto-stop near hole — smooth, stays online, no win)" : (replayWinMode == "win" ? "  (smooth replay -> teleWin at hole)" : (replayWinMode == "natural" ? "  (drive INTO hole — dies if cheese not credited)" : "  (legacy realWin — DC repro)")))));
         IxLog.push("[replay-win] mode -> " + replayWinMode);
      }
      
      public static function crouch() : void
      {
         var _loc1_:ByteArray = bw();
         _loc1_.writeByte(0);
         IxNet.sendPacket(4,9,_loc1_);
      }
      
      public static function moveRight() : void
      {
         var p:Object = null;
         var mrName:String = null;
         try
         {
            p = IxKeys.player();
            mrName = IxKeys.name("MovingRight");
            if(p != null && mrName != null)
            {
               try
               {
                  p[mrName] = true;
               }
               catch(em:Error)
               {
               }
            }
            if(!pressArrow(39))
            {
               warnMoveKeys();
            }
         }
         catch(e:Error)
         {
            IxLog.push("[hack] moveRight err: " + e.message);
         }
      }
      
      public static function jump() : void
      {
         try
         {
            if(!pressArrow(38))
            {
               warnMoveKeys();
            }
         }
         catch(e:Error)
         {
            IxLog.push("[hack] jump err: " + e.message);
         }
      }
      
      private static function stageOf() : *
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         try
         {
            _loc1_ = IxKeys.root();
            if(_loc1_ != null && _loc1_.stage != null)
            {
               return _loc1_.stage;
            }
         }
         catch(er:Error)
         {
         }
         try
         {
            _loc2_ = IxKeys.player();
            if(_loc2_ != null && _loc2_.stage != null)
            {
               return _loc2_.stage;
            }
         }
         catch(ep:Error)
         {
         }
         return null;
      }
      
      private static function dispatchKey(param1:String, param2:int) : Boolean
      {
         var _loc3_:* = stageOf();
         if(_loc3_ == null)
         {
            return false;
         }
         try
         {
            _loc3_.dispatchEvent(new KeyboardEvent(param1,true,false,0,param2));
            return true;
         }
         catch(e:Error)
         {
         }
         return false;
      }
      
      private static function pressArrow(param1:int) : Boolean
      {
         var code:int = param1;
         var okDispatch:Boolean = dispatchKey(KeyboardEvent.KEY_DOWN,code);
         var leve:Class = IxKeys.clazz("LeveC");
         var mf1:String = IxKeys.name("movingFunction1");
         var mf2:String = IxKeys.name("movingFunction2");
         if(leve != null && mf1 != null && mf2 != null)
         {
            try
            {
               leve[mf1](code);
               leve[mf2](code);
            }
            catch(e:Error)
            {
               if(_keyLogCount < 10)
               {
                  IxLog.push("[key] LeveC call FAILED: " + e.message);
               }
            }
         }
         dispatchKey(KeyboardEvent.KEY_UP,code);
         if(_keyLogCount < 10)
         {
            IxLog.push("[key] pressArrow(" + code + ") tap dispatch=" + okDispatch + " LeveC=" + (leve != null));
            var _loc4_:int = int(_keyLogCount + 1);
            _keyLogCount = _loc4_;
         }
         return okDispatch;
      }
      
      private static function holdKeyDown(param1:int) : Boolean
      {
         switch(param1)
         {
            case 37:
               if(_stgHeld_37)
               {
                  var _loc3_:int = int(stgHeldSuppressCount + 1);
                  stgHeldSuppressCount = _loc3_;
                  return true;
               }
               _stgHeld_37 = true;
               break;
            case 38:
               if(_stgHeld_38)
               {
                  _loc3_ = int(stgHeldSuppressCount + 1);
                  stgHeldSuppressCount = _loc3_;
                  return true;
               }
               _stgHeld_38 = true;
               break;
            case 39:
               if(_stgHeld_39)
               {
                  _loc3_ = int(stgHeldSuppressCount + 1);
                  stgHeldSuppressCount = _loc3_;
                  return true;
               }
               _stgHeld_39 = true;
               break;
            case 40:
               if(_stgHeld_40)
               {
                  _loc3_ = int(stgHeldSuppressCount + 1);
                  stgHeldSuppressCount = _loc3_;
                  return true;
               }
               _stgHeld_40 = true;
         }
         return dispatchKey(KeyboardEvent.KEY_DOWN,param1);
      }
      
      private static function holdKeyUp(param1:int) : Boolean
      {
         switch(param1)
         {
            case 37:
               if(!_stgHeld_37)
               {
                  var _loc3_:int = int(stgHeldSuppressCount + 1);
                  stgHeldSuppressCount = _loc3_;
                  return true;
               }
               _stgHeld_37 = false;
               break;
            case 38:
               if(!_stgHeld_38)
               {
                  _loc3_ = int(stgHeldSuppressCount + 1);
                  stgHeldSuppressCount = _loc3_;
                  return true;
               }
               _stgHeld_38 = false;
               break;
            case 39:
               if(!_stgHeld_39)
               {
                  _loc3_ = int(stgHeldSuppressCount + 1);
                  stgHeldSuppressCount = _loc3_;
                  return true;
               }
               _stgHeld_39 = false;
               break;
            case 40:
               if(!_stgHeld_40)
               {
                  _loc3_ = int(stgHeldSuppressCount + 1);
                  stgHeldSuppressCount = _loc3_;
                  return true;
               }
               _stgHeld_40 = false;
         }
         return dispatchKey(KeyboardEvent.KEY_UP,param1);
      }
      
      public static function resetStgHeld() : void
      {
         _stgHeld_37 = false;
         _stgHeld_38 = false;
         _stgHeld_39 = false;
         _stgHeld_40 = false;
      }
      
      private static function warnMoveKeys() : void
      {
         if(_moveKeysWarned)
         {
            return;
         }
         _moveKeysWarned = true;
         IxLog.push("[hack] movement keys UNRESOLVED (LeveC=" + (IxKeys.clazz("LeveC") != null ? "OK" : "NULL") + " movingFunction1=" + (IxKeys.name("movingFunction1") != null ? "OK" : "NULL") + " movingFunction2=" + (IxKeys.name("movingFunction2") != null ? "OK" : "NULL") + ") — auto-win will still TeleWin");
      }
      
      public static function adminMessage(param1:String) : void
      {
         var b:ByteArray = null;
         var msg:String = param1;
         if(IxKeys.player() == null)
         {
            return;
         }
         try
         {
            b = new ByteArray();
            b.writeUTF("<font color=\'" + ADMIN_PURPLE + "\'><b>[qimy TFM]</b> " + msg + "</font>");
            IxNet.parsePacket(6,9,b);
         }
         catch(e:Error)
         {
            IxLog.push("[chat] adminMessage err: " + e.message);
         }
      }
      
      private static function announceState() : void
      {
         if(IxKeys.player() == null)
         {
            return;
         }
         if(!_welcomed)
         {
            _welcomed = true;
            adminMessage("welcome to qimy TFM · Lushvae");
         }
         if(immortal && !_annImmortal)
         {
            _annImmortal = true;
            adminMessage("Immortal activated");
         }
         else if(!immortal)
         {
            _annImmortal = false;
         }
         if(farmStarted && !_annFarm)
         {
            _annFarm = true;
            adminMessage((autoWin ? "Auto-Win" : (autoDie ? "Auto-Die" : (autoMove ? "Auto-Move" : "Farm"))) + " activated");
         }
         else if(!farmStarted)
         {
            _annFarm = false;
         }
      }
      
      public static function disableAll() : void
      {
         _killed = true;
         immortal = false;
         farmStarted = false;
         autoWin = false;
         autoDie = false;
         autoMove = false;
         IxLog.push("[hack] all hacks disabled (session killed)");
      }
      
      public static function toggleImmortal() : void
      {
         immortal = !immortal;
         IxLog.push("[hack] immortal " + (immortal ? "ON" : "OFF"));
      }
      
      public static function toggleAutoWin() : void
      {
         autoWin = !autoWin;
         IxLog.push("[hack] auto-win " + (autoWin ? "ON" : "OFF"));
      }
      
      public static function fly() : void
      {
         var _loc1_:Boolean = IxNet.applyMovePlayer(0,0,false,0,-50,false);
         IxLog.push("[hack] fly (0,-50)" + (_loc1_ ? " sent" : " FAILED"));
      }
      
      public static function jumpPower(param1:Number) : void
      {
         IxKeys.setJump(param1);
      }
      
      public static function mouseSize(param1:Number) : void
      {
         IxKeys.setMouseSize(param1);
      }
      
      public static function cheeseText() : String
      {
         var _loc1_:Object = IxKeys.cheese();
         if(_loc1_ == null)
         {
            return "cheese: ?";
         }
         try
         {
            return "cheese: " + int(_loc1_.x) + "," + int(_loc1_.y);
         }
         catch(e:Error)
         {
         }
         return "cheese: ?";
      }
      
      public static function holeText() : String
      {
         var _loc1_:Object = IxKeys.hole();
         if(_loc1_ == null)
         {
            return "hole: ?";
         }
         return "hole: " + int(_loc1_[1]) + "," + int(_loc1_[2]);
      }
      
      public static function startRecording(param1:String) : void
      {
         var engineCls:Class = null;
         var recNow:int = 0;
         var ti:int = 0;
         var accN:String = null;
         var timerName:String = null;
         var timerVal:int = 0;
         var target:String = param1;
         if(isReplaying)
         {
            isReplaying = false;
            resetReplayHeldKeys();
         }
         playbackIndex = 0;
         _rpLastPktX = int.MIN_VALUE;
         _rpLastPktY = int.MIN_VALUE;
         _rpLastPktVy = int.MIN_VALUE;
         _rpLastPktSentMs = 0;
         _rpPostImpulseFrames = 0;
         _rpPostLandingFrames = 0;
         _rpLastImpulseFrame = -100;
         _rpLastDriftLogMs = 0;
         _rpPrevIsJump = false;
         _rpJumpTapStartMs = -1;
         _rpPrevMR = false;
         _rpPrevML = false;
         _rpHeldR = false;
         _rpHeldL = false;
         _rpHeldU = false;
         _rpHeldD = false;
         _rpLastKeyedFrame = -1;
         recordedKeyEvents = [];
         if(_kevTimer != null)
         {
            _kevTimer.stop();
            _kevTimer.removeEventListener(TimerEvent.TIMER,onKevTimer);
            _kevTimer = null;
         }
         _kevPointer = 0;
         _rpLastKeyDispatchFrame = -100;
         _rpFramesSinceLastAnchor = 0;
         _recBadFrameCount = 0;
         _recMaxDt = 0;
         recordTarget = target;
         recordedPath = [];
         _hasPrevRec = false;
         _prevRecT = 0;
         _recordStartMs = getTimer();
         _recHeldR = false;
         _recHeldL = false;
         _recHeldU = false;
         _recHeldD = false;
         resetStgHeld();
         _targetAnimClip = null;
         _smoothVx = 0;
         _smoothVy = 0;
         _prevSmoothX = 0;
         _prevSmoothY = 0;
         _recStartTimerElapsed = [];
         _recAccumPhase = Number.NaN;
         try
         {
            engineCls = IxKeys.clazz("physicsEngine");
            if(engineCls != null)
            {
               recNow = getTimer();
               ti = 0;
               while(ti < 8)
               {
                  timerName = IxKeys.name("physicsTimer_" + ti);
                  if(timerName == null)
                  {
                     break;
                  }
                  try
                  {
                     timerVal = int(engineCls[timerName]);
                     _recStartTimerElapsed.push(recNow - timerVal);
                  }
                  catch(errRT:Error)
                  {
                     _recStartTimerElapsed.push(0);
                  }
                  ti++;
               }
               IxLog.push("[rec] captured " + _recStartTimerElapsed.length + " physicsTimer elapsed offsets: " + _recStartTimerElapsed.join(","));
               accN = IxKeys.name("accumulator");
               if(accN != null)
               {
                  try
                  {
                     _recAccumPhase = Number(engineCls[accN]);
                     IxLog.push("[rec] captured accumulator phase = " + _recAccumPhase.toFixed(6));
                  }
                  catch(errAcc:Error)
                  {
                     IxLog.push("[rec] accumulator capture ERR: " + errAcc.message);
                  }
               }
            }
         }
         catch(errRT2:Error)
         {
            IxLog.push("[rec] physicsTimer capture ERR: " + errRT2.message);
         }
         isRecording = true;
         isReplaying = false;
         attachRecordKeyListener();
         adminMessage("Recording started for player: " + target);
      }
      
      public static function stopRecording() : void
      {
         isRecording = false;
         _hasPrevRec = false;
         _smoothVx = 0;
         _smoothVy = 0;
         detachRecordKeyListener();
         adminMessage("Recording stopped. Total frames: " + recordedPath.length);
      }
      
      private static function attachRecordKeyListener() : void
      {
         var stg:*;
         if(_recKeysBound)
         {
            return;
         }
         stg = stageOf();
         if(stg == null)
         {
            return;
         }
         try
         {
            stg.addEventListener(KeyboardEvent.KEY_DOWN,onRecordKeyDown,false,0,true);
            stg.addEventListener(KeyboardEvent.KEY_UP,onRecordKeyUp,false,0,true);
            _recKeyStage = stg;
            _recKeysBound = true;
         }
         catch(e:Error)
         {
            IxLog.push("[rec-key] attach err: " + e.message);
         }
      }
      
      private static function detachRecordKeyListener() : void
      {
         if(!_recKeysBound)
         {
            return;
         }
         try
         {
            if(_recKeyStage != null)
            {
               _recKeyStage.removeEventListener(KeyboardEvent.KEY_DOWN,onRecordKeyDown);
               _recKeyStage.removeEventListener(KeyboardEvent.KEY_UP,onRecordKeyUp);
            }
         }
         catch(e:Error)
         {
         }
         _recKeyStage = null;
         _recKeysBound = false;
         _recKeyR = false;
         _recKeyL = false;
         _recKeyU = false;
         _recKeyD = false;
      }
      
      private static function _isRecHeld(param1:int) : Boolean
      {
         switch(param1)
         {
            case 39:
               return _recHeldR;
            case 37:
               return _recHeldL;
            case 38:
               return _recHeldU;
            case 40:
               return _recHeldD;
            default:
               return false;
         }
      }
      
      private static function _setRecHeld(param1:int, param2:Boolean) : void
      {
         switch(param1)
         {
            case 39:
               _recHeldR = param2;
               break;
            case 37:
               _recHeldL = param2;
               break;
            case 38:
               _recHeldU = param2;
               break;
            case 40:
               _recHeldD = param2;
         }
      }
      
      private static function onRecordKeyDown(param1:KeyboardEvent) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = int(param1.keyCode);
         var _loc3_:Boolean = false;
         switch(_loc2_)
         {
            case 39:
               _recKeyR = true;
               _loc3_ = true;
               break;
            case 37:
               _recKeyL = true;
               _loc3_ = true;
               break;
            case 38:
               _recKeyU = true;
               _loc3_ = true;
               break;
            case 40:
               _recKeyD = true;
               _loc3_ = true;
         }
         if(_loc3_ && isRecording)
         {
            if(_isRecHeld(_loc2_))
            {
               return;
            }
            _setRecHeld(_loc2_,true);
            _loc4_ = getTimer() - _recordStartMs;
            recordedKeyEvents.push({
               "t":_loc4_,
               "code":_loc2_,
               "type":"down",
               "frame":recordedPath.length
            });
         }
      }
      
      private static function onRecordKeyUp(param1:KeyboardEvent) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = int(param1.keyCode);
         var _loc3_:Boolean = false;
         switch(_loc2_)
         {
            case 39:
               _recKeyR = false;
               _loc3_ = true;
               break;
            case 37:
               _recKeyL = false;
               _loc3_ = true;
               break;
            case 38:
               _recKeyU = false;
               _loc3_ = true;
               break;
            case 40:
               _recKeyD = false;
               _loc3_ = true;
         }
         if(_loc3_ && isRecording)
         {
            if(!_isRecHeld(_loc2_))
            {
               return;
            }
            _setRecHeld(_loc2_,false);
            _loc4_ = getTimer() - _recordStartMs;
            recordedKeyEvents.push({
               "t":_loc4_,
               "code":_loc2_,
               "type":"up",
               "frame":recordedPath.length
            });
         }
      }
      
      private static function cleanRecordingJumps() : void
      {
         var _loc7_:Object = null;
         var _loc8_:Object = null;
         var _loc9_:Object = null;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc16_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc18_:Number = NaN;
         var _loc19_:Object = null;
         var _loc20_:Object = null;
         var _loc21_:Boolean = false;
         var _loc22_:Boolean = false;
         var _loc23_:int = 0;
         var _loc24_:Number = NaN;
         var _loc1_:int = int(recordedPath.length);
         if(_loc1_ < 3)
         {
            return;
         }
         var _loc2_:Number = 55 * 55;
         var _loc3_:int = 0;
         var _loc4_:int = 1;
         while(_loc4_ < _loc1_ - 1)
         {
            _loc7_ = recordedPath[_loc4_ - 1];
            _loc8_ = recordedPath[_loc4_];
            _loc9_ = recordedPath[_loc4_ + 1];
            _loc10_ = Number(_loc7_.x);
            _loc11_ = Number(_loc7_.y);
            _loc12_ = Number(_loc8_.x);
            _loc13_ = Number(_loc8_.y);
            _loc14_ = Number(_loc9_.x);
            _loc15_ = Number(_loc9_.y);
            _loc16_ = (_loc12_ - _loc10_) * (_loc12_ - _loc10_) + (_loc13_ - _loc11_) * (_loc13_ - _loc11_);
            _loc17_ = (_loc12_ - _loc14_) * (_loc12_ - _loc14_) + (_loc13_ - _loc15_) * (_loc13_ - _loc15_);
            _loc18_ = (_loc14_ - _loc10_) * (_loc14_ - _loc10_) + (_loc15_ - _loc11_) * (_loc15_ - _loc11_);
            if(_loc16_ > _loc2_ && _loc17_ > _loc2_ && _loc18_ < _loc2_)
            {
               _loc8_.x = (_loc10_ + _loc14_) / 2;
               _loc8_.y = (_loc11_ + _loc15_) / 2;
               if(_loc7_.bpx !== undefined && _loc9_.bpx !== undefined)
               {
                  _loc8_.bpx = (Number(_loc7_.bpx) + Number(_loc9_.bpx)) / 2;
                  _loc8_.bpy = (Number(_loc7_.bpy) + Number(_loc9_.bpy)) / 2;
               }
               if(_loc7_.scx !== undefined && _loc9_.scx !== undefined)
               {
                  _loc8_.scx = (Number(_loc7_.scx) + Number(_loc9_.scx)) / 2;
                  _loc8_.scy = (Number(_loc7_.scy) + Number(_loc9_.scy)) / 2;
               }
               _loc3_++;
            }
            _loc4_++;
         }
         if(_loc3_ > 0)
         {
            IxLog.push("[replay] de-spiked " + _loc3_ + " lag-teleport frame(s) from the recording");
         }
         _replayG = NaN;
         var _loc5_:Array = [];
         var _loc6_:int = 1;
         while(_loc6_ < _loc1_)
         {
            _loc19_ = recordedPath[_loc6_ - 1];
            _loc20_ = recordedPath[_loc6_];
            _loc21_ = _loc19_.isJump === true || Math.abs(Number(_loc19_.bvy)) > 0.5;
            _loc22_ = _loc20_.isJump === true || Math.abs(Number(_loc20_.bvy)) > 0.5;
            if(_loc21_ && _loc22_)
            {
               _loc23_ = int(_loc20_.t) - int(_loc19_.t);
               if(!(_loc23_ <= 0 || _loc23_ > 60))
               {
                  _loc24_ = Number(_loc20_.bvy) - Number(_loc19_.bvy);
                  _loc5_.push(_loc24_ / (_loc23_ / 1000));
               }
            }
            _loc6_++;
         }
         if(_loc5_.length >= 5)
         {
            _loc5_.sort(Array.NUMERIC);
            _replayG = Number(_loc5_[int(_loc5_.length / 2)]);
            if(_replayG <= 0 || _replayG > 4000)
            {
               _replayG = NaN;
            }
            else
            {
               IxLog.push("[replay] measured gravity ~" + _replayG.toFixed(0) + " u/s^2 (n=" + _loc5_.length + ")");
            }
         }
      }
      
      public static function startReplay() : void
      {
         var _mfClimb:Boolean;
         var _sawImpulseField:Boolean;
         var iChk:int;
         var stgSw:*;
         var _srP:* = undefined;
         var _srDead:Boolean = false;
         var _srPlaced:Boolean = false;
         var _srS:Object = null;
         var _srdx:Number = NaN;
         var _srdy:Number = NaN;
         var _srDist:Number = NaN;
         var pChk:Object = null;
         var iChk2:int = 0;
         var pChk2:Object = null;
         var pPrev2:Object = null;
         var chkDy2:Number = NaN;
         var chkDx2:Number = NaN;
         var chkDt2:int = 0;
         var _wlp:* = undefined;
         var _svPl:* = undefined;
         var _svBodyN:String = null;
         var _svPosN:String = null;
         var _svSwN:String = null;
         var _svScN:String = null;
         var _svVxN:String = null;
         var _svVyN:String = null;
         var _svBody:Object = null;
         var _svBpx:Number = NaN;
         var _svBpy:Number = NaN;
         var _svPos:Object = null;
         var _svScx:Number = NaN;
         var _svScy:Number = NaN;
         var _svSw:Object = null;
         var _svInner:Object = null;
         var _svSc:Object = null;
         var _svDx:Number = NaN;
         var _svDy:Number = NaN;
         var _svGood:Boolean = false;
         var snapFrame:Object = null;
         var _ACCUM_RESTORE_ENABLED:Boolean = false;
         var initLp:* = undefined;
         var pt0HaveKeys:Boolean = false;
         var repEngineCls:Class = null;
         var repNow:int = 0;
         var restored:int = 0;
         var repTi:int = 0;
         var repTimerName:String = null;
         var repEngAcc:Class = null;
         var accRN:String = null;
         var live:Number = NaN;
         var initBodyN:String = null;
         var initBFN:String = null;
         var initJFCN:String = null;
         var initAvN:String = null;
         var initPosN:String = null;
         var initVxN:String = null;
         var initVyN:String = null;
         var initBody:Object = null;
         var initBodyA:Object = null;
         var initBodyP:Object = null;
         var initPos:Object = null;
         var pt0R:Boolean = false;
         var pt0L:Boolean = false;
         var pt0U:Boolean = false;
         var pt0D:Boolean = false;
         var stgKev:* = undefined;
         if(recordedPath.length == 0)
         {
            adminMessage("Error: No recorded movements to replay.");
            return;
         }
         try
         {
            _srP = IxKeys.player();
            _srDead = false;
            try
            {
               _srDead = IxKeys.isDead();
            }
            catch(_esd:Error)
            {
            }
            _srPlaced = false;
            try
            {
               _srPlaced = _srP != null && _srP.parent != null;
            }
            catch(_esp:Error)
            {
            }
            if(_srP == null || !_srPlaced || _srDead)
            {
               adminMessage("Can\'t replay now — you\'re dead or not spawned. Respawn, then replay.");
               IxLog.push("[replay] REFUSED arm: dead=" + _srDead + " placed=" + _srPlaced);
               return;
            }
            _srS = recordedPath[0];
            _srdx = Number(_srP.x) - Number(_srS.x);
            _srdy = Number(_srP.y) - Number(_srS.y);
            _srDist = Math.sqrt(_srdx * _srdx + _srdy * _srdy);
            if(_srDist > REPLAY_START_MAX_DIST)
            {
               adminMessage("Too far from the recording\'s start (" + int(_srDist) + "px). Move to the start point (usually spawn), then replay — this avoids a teleport-kick.");
               IxLog.push("[replay] REFUSED arm: " + int(_srDist) + "px from start (max " + REPLAY_START_MAX_DIST + ")");
               return;
            }
         }
         catch(_esr:Error)
         {
         }
         try
         {
            cleanRecordingJumps();
         }
         catch(_ecj:Error)
         {
         }
         _isClimbingMode = true;
         _mfClimb = true;
         _sawImpulseField = false;
         iChk = 0;
         while(iChk < recordedPath.length)
         {
            pChk = recordedPath[iChk];
            if(pChk.impulse !== undefined)
            {
               _sawImpulseField = true;
               if(Boolean(pChk.impulse))
               {
                  _mfClimb = false;
                  break;
               }
            }
            iChk++;
         }
         if(_sawImpulseField)
         {
            _isClimbingMode = _mfClimb;
         }
         else
         {
            iChk2 = 1;
            while(iChk2 < recordedPath.length)
            {
               pChk2 = recordedPath[iChk2];
               pPrev2 = recordedPath[iChk2 - 1];
               chkDy2 = Number(pChk2.y) - Number(pPrev2.y);
               chkDx2 = Number(pChk2.x) - Number(pPrev2.x);
               chkDt2 = int(pChk2.t) - int(pPrev2.t);
               if(chkDt2 < 100 && (chkDy2 < -30 || chkDy2 > 45 || Math.abs(chkDx2) > 40))
               {
                  _isClimbingMode = false;
                  break;
               }
               iChk2++;
            }
         }
         IxLog.push("[replay] mode = " + (_isClimbingMode ? "CLIMBING (minimal)" : "FULL (collision events detected)") + " (source=" + (_sawImpulseField ? "impulse-flag" : "dx/dy-heuristic") + ")");
         playbackIndex = 0;
         _replayStartMs = getTimer();
         replayedPath = [];
         stgHeldSuppressCount = 0;
         _holeWinFired = false;
         _replayHoleReached = false;
         _holeFreezeSet = false;
         _replayWinPlacing = false;
         _replayCheeseSent = false;
         _replayEnterHole = false;
         _walkActive = false;
         _replayDebugExported = false;
         _lastCheeseSeen = -2;
         _lockValid = false;
         _rpEmaInit = false;
         _swPrevIsJump = false;
         _swPrevIsDown = false;
         _swPrevMoving = 0;
         _syncMethodTried = false;
         _swLastSyncMs = 0;
         _syncNextMs = getTimer() + SYNC_QUIET_MS;
         _syncRoundStamp = IxKeys.roundStamp();
         _syncPrevMov = -999;
         _syncPrevJump = false;
         _syncPrevDown = false;
         _syncPrevVx = 0;
         _syncPrevVy = 0;
         resetAnimClip();
         try
         {
            if(!_syncMethodTried)
            {
               discoverSyncMethod();
            }
         }
         catch(_ew1:Error)
         {
         }
         try
         {
            _wlp = IxKeys.player();
            if(_wlp != null && !_animMethodsFound)
            {
               findAnimMethods(_wlp);
            }
         }
         catch(_ew2:Error)
         {
         }
         try
         {
            IxKeys.clazz("ClipJoueur");
         }
         catch(_ew3:Error)
         {
         }
         try
         {
            readMapCode();
         }
         catch(_ew4:Error)
         {
         }
         try
         {
            liveRoundCode();
         }
         catch(_ew5:Error)
         {
         }
         try
         {
            _svPl = IxKeys.player();
            _svBodyN = IxKeys.name("body");
            _svPosN = IxKeys.name("position");
            _svSwN = IxKeys.name("bodySweep");
            _svScN = IxKeys.name("sweepC");
            _svVxN = IxKeys.name("Vec2_x");
            _svVyN = IxKeys.name("Vec2_y");
            if(_svPl != null && _svBodyN != null && _svPosN != null && _svSwN != null && _svScN != null && _svVxN != null && _svVyN != null)
            {
               _svBody = _svPl[_svBodyN];
               if(_svBody != null)
               {
                  _svBpx = Number.NaN;
                  _svBpy = Number.NaN;
                  _svPos = _svBody[_svPosN];
                  if(_svPos != null)
                  {
                     try
                     {
                        _svInner = _svPos["position"];
                        if(_svInner != null)
                        {
                           _svBpx = Number(_svInner[_svVxN]);
                           _svBpy = Number(_svInner[_svVyN]);
                        }
                     }
                     catch(_e1:Error)
                     {
                     }
                     if(isNaN(_svBpx))
                     {
                        try
                        {
                           _svBpx = Number(_svPos[_svVxN]);
                           _svBpy = Number(_svPos[_svVyN]);
                        }
                        catch(_e2:Error)
                        {
                        }
                     }
                  }
                  _svScx = Number.NaN;
                  _svScy = Number.NaN;
                  _svSw = _svBody[_svSwN];
                  if(_svSw != null)
                  {
                     _svSc = _svSw[_svScN];
                     if(_svSc != null)
                     {
                        try
                        {
                           _svScx = Number(_svSc[_svVxN]);
                           _svScy = Number(_svSc[_svVyN]);
                        }
                        catch(_e3:Error)
                        {
                        }
                     }
                  }
                  if(!isNaN(_svBpx) && !isNaN(_svScx))
                  {
                     _svDx = Math.abs(_svBpx - _svScx);
                     _svDy = Math.abs(_svBpy - _svScy);
                     _svGood = _svDx < 0.5 && _svDy < 0.5;
                     IxLog.push("[sweep-verify] pos=(" + _svBpx.toFixed(2) + "," + _svBpy.toFixed(2) + ") sweepC=(" + _svScx.toFixed(2) + "," + _svScy.toFixed(2) + ") delta=(" + _svDx.toFixed(2) + "," + _svDy.toFixed(2) + ") verdict=" + (_svGood ? "GOOD (sweepC = worldCenter)" : "BAD (sweepC != worldCenter -- do NOT enable P1)"));
                  }
                  else
                  {
                     IxLog.push("[sweep-verify] read FAILED bpx=" + _svBpx + " scx=" + _svScx);
                  }
               }
            }
            else
            {
               IxLog.push("[sweep-verify] tokens missing (bodySweep/sweepC/etc.)");
            }
         }
         catch(_esv:Error)
         {
            IxLog.push("[sweep-verify] ERR: " + _esv.message);
         }
         resetReplayHeldKeys();
         _rpLastPktX = int.MIN_VALUE;
         _rpLastPktY = int.MIN_VALUE;
         _rpLastPktVy = int.MIN_VALUE;
         _rpLastPktSentMs = 0;
         _rpLastScaleX = 1000000000000;
         _rpPrevAirFrames = 0;
         _rpPrevIsJump = false;
         _rpJumpTapStartMs = -1;
         _rpLastDriftLogMs = 0;
         _rpLastImpulseFrame = -100;
         _rpPostImpulseFrames = 0;
         _rpPostLandingFrames = 0;
         _rpLastKeyedFrame = -1;
         _rpPrevMR = false;
         _rpPrevML = false;
         _prevBvx = 0;
         _prevBvy = 0;
         if(recordedPath.length > 0)
         {
            snapFrame = recordedPath[0];
            IxNet.applyMovePlayer(int(Math.round(Number(snapFrame.x))),int(Math.round(Number(snapFrame.y))),false,0,0,false);
            if(!_isClimbingMode)
            {
               try
               {
                  repEngineCls = IxKeys.clazz("physicsEngine");
                  if(repEngineCls != null && _recStartTimerElapsed.length > 0)
                  {
                     repNow = getTimer();
                     restored = 0;
                     repTi = 0;
                     while(repTi < _recStartTimerElapsed.length)
                     {
                        repTimerName = IxKeys.name("physicsTimer_" + repTi);
                        if(repTimerName != null)
                        {
                           try
                           {
                              repEngineCls[repTimerName] = repNow - int(_recStartTimerElapsed[repTi]);
                              restored++;
                           }
                           catch(errPT:Error)
                           {
                           }
                        }
                        repTi++;
                     }
                     IxLog.push("[replay] restored " + restored + " physicsTimer phase offsets");
                  }
               }
               catch(errPT2:Error)
               {
                  IxLog.push("[replay] physicsTimer restore ERR: " + errPT2.message);
               }
               _ACCUM_RESTORE_ENABLED = false;
               if(_ACCUM_RESTORE_ENABLED)
               {
                  try
                  {
                     if(!isNaN(_recAccumPhase) && _recAccumPhase >= 0 && _recAccumPhase <= 0.05)
                     {
                        repEngAcc = IxKeys.clazz("physicsEngine");
                        accRN = IxKeys.name("accumulator");
                        if(repEngAcc != null && accRN != null)
                        {
                           live = Number(repEngAcc[accRN]);
                           if(!isNaN(live) && live >= 0 && live <= 0.05)
                           {
                              repEngAcc[accRN] = _recAccumPhase;
                              IxLog.push("[replay] restored accumulator phase = " + _recAccumPhase.toFixed(6));
                           }
                           else
                           {
                              IxLog.push("[replay] accumulator restore SKIPPED (live=" + live + " out of sane band, wrong field?)");
                           }
                        }
                     }
                  }
                  catch(errAccR:Error)
                  {
                     IxLog.push("[replay] accumulator restore ERR: " + errAccR.message);
                  }
               }
               initLp = IxKeys.player();
               if(initLp != null)
               {
                  initBodyN = IxKeys.name("body");
                  initBFN = IxKeys.name("bodyFlags");
                  initJFCN = IxKeys.name("jumpFrameCount");
                  if(initBodyN != null && initBFN != null && snapFrame.bodyFlags !== undefined && snapFrame.bodyFlags != null)
                  {
                     try
                     {
                        initBody = initLp[initBodyN];
                        if(initBody != null)
                        {
                           initBody[initBFN] = uint(snapFrame.bodyFlags);
                           IxLog.push("[replay] init bodyFlags -> " + uint(snapFrame.bodyFlags));
                        }
                     }
                     catch(einit:Error)
                     {
                        IxLog.push("[replay] init bodyFlags ERR: " + einit.message);
                     }
                  }
                  if(initJFCN != null && snapFrame.airFrames !== undefined && snapFrame.airFrames != null)
                  {
                     try
                     {
                        initLp[initJFCN] = int(snapFrame.airFrames);
                        IxLog.push("[replay] init jumpFrameCount -> " + int(snapFrame.airFrames));
                     }
                     catch(ejfc2:Error)
                     {
                        IxLog.push("[replay] init jumpFrameCount ERR: " + ejfc2.message);
                     }
                  }
                  initAvN = IxKeys.name("angularVel");
                  if(initBodyN != null && initAvN != null && snapFrame.angVel !== undefined && snapFrame.angVel != null)
                  {
                     try
                     {
                        initBodyA = initLp[initBodyN];
                        if(initBodyA != null)
                        {
                           initBodyA[initAvN] = Number(snapFrame.angVel);
                           IxLog.push("[replay] init angularVel -> " + Number(snapFrame.angVel));
                        }
                     }
                     catch(eav2:Error)
                     {
                     }
                  }
                  initPosN = IxKeys.name("position");
                  initVxN = IxKeys.name("Vec2_x");
                  initVyN = IxKeys.name("Vec2_y");
                  if(initBodyN != null && initPosN != null && initVxN != null && initVyN != null && snapFrame.bpx !== undefined && snapFrame.bpy !== undefined)
                  {
                     try
                     {
                        initBodyP = initLp[initBodyN];
                        if(initBodyP != null)
                        {
                           initPos = initBodyP[initPosN];
                           if(initPos != null)
                           {
                              initPos[initVxN] = Number(snapFrame.bpx);
                              initPos[initVyN] = Number(snapFrame.bpy);
                              IxLog.push("[replay] init sub-pixel pos -> (" + Number(snapFrame.bpx).toFixed(2) + "," + Number(snapFrame.bpy).toFixed(2) + ")");
                           }
                        }
                     }
                     catch(ebp2:Error)
                     {
                     }
                  }
               }
               pt0HaveKeys = snapFrame.keyR !== undefined && snapFrame.keyR !== null;
               if(pt0HaveKeys)
               {
                  pt0R = Boolean(snapFrame.keyR);
                  pt0L = Boolean(snapFrame.keyL);
                  pt0U = Boolean(snapFrame.keyU);
                  pt0D = Boolean(snapFrame.keyD);
                  if(pt0R)
                  {
                     holdKeyDown(39);
                  }
                  if(pt0L)
                  {
                     holdKeyDown(37);
                  }
                  if(pt0U)
                  {
                     holdKeyDown(38);
                  }
                  if(pt0D)
                  {
                     holdKeyDown(40);
                  }
                  _rpHeldR = pt0R;
                  _rpHeldL = pt0L;
                  _rpHeldU = pt0U;
                  _rpHeldD = pt0D;
                  _rpLastKeyedFrame = 0;
                  if(pt0R || pt0L || pt0U || pt0D)
                  {
                     IxLog.push("[replay] init keys pt[0]: R=" + int(pt0R) + " L=" + int(pt0L) + " U=" + int(pt0U) + " D=" + int(pt0D));
                  }
               }
            }
         }
         _replayStartMs = getTimer();
         isReplaying = true;
         isRecording = false;
         _kevPointer = 0;
         _rpLastKeyDispatchFrame = -100;
         _rpFramesSinceLastAnchor = 0;
         if(_kevTimer != null)
         {
            _kevTimer.stop();
            _kevTimer.removeEventListener(TimerEvent.TIMER,onKevTimer);
            _kevTimer = null;
         }
         if(recordedKeyEvents != null && recordedKeyEvents.length > 0)
         {
            _kevTimer = new Timer(4);
            _kevTimer.addEventListener(TimerEvent.TIMER,onKevTimer);
            _kevTimer.start();
            stgKev = stageOf();
            if(stgKev != null)
            {
               stgKev.addEventListener(Event.ENTER_FRAME,runReplayPrePhysics,false,1000,true);
               IxLog.push("[replay] Pre-physics ENTER_FRAME dispatcher armed (priority 1000)");
            }
            IxLog.push("[replay] Timer-based key dispatch armed (" + recordedKeyEvents.length + " events, 4 ms interval)");
         }
         else
         {
            IxLog.push("[replay] no key events -- falling back to ENTER_FRAME iteration");
         }
         stgSw = stageOf();
         if(stgSw != null)
         {
            stgSw.addEventListener(Event.ENTER_FRAME,runReplayStateWrites,false,500,true);
            IxLog.push("[replay] State-writer armed at priority 500 (motion-playback mode)");
         }
         adminMessage("Replay started.");
      }
      
      private static function runReplayPrePhysics(param1:Event) : void
      {
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = false;
         var _loc8_:Object = null;
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = false;
         if(!isReplaying || recordedKeyEvents == null)
         {
            return;
         }
         var _loc2_:int = getTimer() - _replayStartMs;
         while(_kevPointer < recordedKeyEvents.length)
         {
            _loc3_ = recordedKeyEvents[_kevPointer];
            _loc4_ = _loc3_.frame !== undefined ? int(_loc3_.frame) : 0;
            if(int(_loc3_.t) > _loc2_)
            {
               break;
            }
            if(_loc4_ > playbackIndex)
            {
               break;
            }
            _loc5_ = int(_loc3_.code);
            _loc6_ = _loc3_.type == "down";
            if(_loc5_ == 40)
            {
               var _loc13_:int = int(_kevPointer + 1);
               _kevPointer = _loc13_;
            }
            else
            {
               _loc7_ = false;
               switch(_loc5_)
               {
                  case 39:
                     _loc7_ = _rpHeldR;
                     break;
                  case 37:
                     _loc7_ = _rpHeldL;
                     break;
                  case 38:
                     _loc7_ = _rpHeldU;
                     break;
                  case 40:
                     _loc7_ = _rpHeldD;
               }
               if(_loc6_ == _loc7_)
               {
                  _loc13_ = int(_kevPointer + 1);
                  _kevPointer = _loc13_;
               }
               else
               {
                  if(_loc6_)
                  {
                     holdKeyDown(_loc5_);
                  }
                  else
                  {
                     holdKeyUp(_loc5_);
                  }
                  switch(_loc5_)
                  {
                     case 39:
                        _rpHeldR = _loc6_;
                        break;
                     case 37:
                        _rpHeldL = _loc6_;
                        break;
                     case 38:
                        _rpHeldU = _loc6_;
                        break;
                     case 40:
                        _rpHeldD = _loc6_;
                  }
                  _rpLastKeyDispatchFrame = playbackIndex;
                  _loc13_ = int(_kevPointer + 1);
                  _kevPointer = _loc13_;
               }
            }
         }
         if(recordedPath != null && playbackIndex >= 0 && playbackIndex < recordedPath.length)
         {
            _loc8_ = recordedPath[playbackIndex];
            if(_loc8_ != null)
            {
               _loc9_ = _loc8_.isJump === true || Math.abs(Number(_loc8_.bvy)) > 0.5;
               _loc10_ = _rpHeldR && !_loc9_;
               _loc11_ = _rpHeldL && !_loc9_;
               if(_loc10_ && !_stgHeld_39)
               {
                  holdKeyDown(39);
               }
               else if(!_loc10_ && _stgHeld_39)
               {
                  holdKeyUp(39);
               }
               if(_loc11_ && !_stgHeld_37)
               {
                  holdKeyDown(37);
               }
               else if(!_loc11_ && _stgHeld_37)
               {
                  holdKeyUp(37);
               }
            }
         }
      }
      
      private static function discoverSyncMethod() : void
      {
         var g:Object;
         var n:int = 0;
         var deltas:Array = null;
         var start:int = 0;
         var stop:int = 0;
         var i:int = 0;
         var dt:int = 0;
         var med:int = 0;
         var desc:XML = null;
         var cands:Array = null;
         var m:XML = null;
         var ps:XMLList = null;
         var t0:String = null;
         var t1:String = null;
         var t2:String = null;
         _syncMethodTried = true;
         _syncMethodName = null;
         try
         {
            n = int(recordedPath.length);
            if(n >= 6)
            {
               deltas = [];
               start = n > 20 ? 5 : 1;
               stop = n > 70 ? int(start + 60) : int(n - 1);
               i = start;
               while(i < stop && i < n)
               {
                  dt = int(recordedPath[i].t) - int(recordedPath[i - 1].t);
                  if(dt > 0 && dt < 200)
                  {
                     deltas.push(dt);
                  }
                  i++;
               }
               if(deltas.length > 0)
               {
                  deltas.sort(Array.NUMERIC);
                  med = int(deltas[int(deltas.length / 2)]);
                  if(med < 150)
                  {
                     med = 150;
                  }
                  if(med > 250)
                  {
                     med = 250;
                  }
                  _syncIntervalMs = med;
                  IxLog.push("[sync] adaptive interval = " + _syncIntervalMs + "ms (" + int(1000 / _syncIntervalMs) + "Hz), median recorded dt=" + deltas[int(deltas.length / 2)] + "ms");
               }
            }
         }
         catch(_ei:Error)
         {
            IxLog.push("[sync] interval measure ERR: " + _ei.message);
         }
         g = IxKeys.root();
         if(g == null)
         {
            IxLog.push("[sync] discover FAIL: root null");
            return;
         }
         try
         {
            desc = describeType(g);
            cands = [];
            for each(m in desc..method)
            {
               ps = m.parameter;
               if(ps.length() == 3)
               {
                  t0 = ps[0].@type;
                  t1 = ps[1].@type;
                  t2 = ps[2].@type;
                  if((t0 == "flash.events::Event" || t0.indexOf("Event") != -1) && t1 == "Boolean" && t2 == "int")
                  {
                     cands.push(String(m.@name));
                  }
               }
            }
            IxLog.push("[sync] (Event,Boolean,int) candidates: " + cands.length + (cands.length > 0 ? " -> " + cands.join(",") : ""));
            if(cands.length == 1)
            {
               _syncMethodName = cands[0];
               IxLog.push("[sync] RESOLVED sync method (unique match)");
            }
            else if(cands.length > 1)
            {
               _syncMethodName = cands[0];
               IxLog.push("[sync] AMBIGUOUS (" + cands.length + ") -- using first; verify via F11");
            }
            else
            {
               IxLog.push("[sync] no (Event,Boolean,int) method on root -- friend-sync unavailable");
            }
         }
         catch(e:Error)
         {
            IxLog.push("[sync] discover ERR: " + e.message);
         }
      }
      
      private static function runReplayStateWrites(param1:Event) : void
      {
         var airborneNow:Boolean;
         var writePhysics:Boolean;
         var elapsed:int = 0;
         var pt:Object = null;
         var np:Object = null;
         var t0:Number = NaN;
         var t1:Number = NaN;
         var alpha:Number = NaN;
         var bpx:Number = NaN;
         var bpy:Number = NaN;
         var bvx:Number = NaN;
         var bvy:Number = NaN;
         var sa:Number = NaN;
         var bodyN:String = null;
         var posN:String = null;
         var velN:String = null;
         var vxN:String = null;
         var vyN:String = null;
         var lp:* = undefined;
         var body:Object = null;
         var curIsJump:Boolean = false;
         var curIsDown:Boolean = false;
         var curDir:int = 0;
         var _hc:int = 0;
         var _wc:Object = null;
         var _wdx:Number = NaN;
         var _wdy:Number = NaN;
         var lpW:* = undefined;
         var wDir:int = 0;
         var wJump:Boolean = false;
         var wDown:Boolean = false;
         var _tc:Object = null;
         var _tcx:Number = NaN;
         var _tcy:Number = NaN;
         var _hw:Object = null;
         var _hwx:Number = NaN;
         var _hwy:Number = NaN;
         var _eh:Object = null;
         var _fswN:String = null;
         var _fscN:String = null;
         var _favN:String = null;
         var _fpos:Object = null;
         var _fInner:Object = null;
         var _fvel:Object = null;
         var _fsw:Object = null;
         var _fsc:Object = null;
         var swN:String = null;
         var scN:String = null;
         var saN:String = null;
         var avN:String = null;
         var jfcN:String = null;
         var bfN:String = null;
         var pos:Object = null;
         var wroteInner:Boolean = false;
         var inner:Object = null;
         var vel:Object = null;
         var sw:Object = null;
         var sc:Object = null;
         var suppressWalk:Boolean = false;
         var _poHolderN:String = null;
         var _poLayersN:String = null;
         var _poGotoN:String = null;
         var _poLays:Object = null;
         var _poClip:Object = null;
         var _poOk:Boolean = false;
         var _poFCN:String = null;
         var curP:Object = null;
         var placed:Boolean = false;
         var alive:Boolean = false;
         var sAir:Boolean = false;
         var nowS:int = 0;
         var gateRes:Boolean = false;
         var gateOn:Boolean = false;
         var deadline:int = 0;
         var interval:int = 0;
         var sendVy:Number = NaN;
         var svMR:* = undefined;
         var svML:* = undefined;
         var svIJ:* = undefined;
         var svVx:Number = NaN;
         var svVy:Number = NaN;
         var vO:Object = null;
         var nxt:Object = null;
         var dtc:Number = NaN;
         var gS:Object = null;
         var e:Event = param1;
         if(!isReplaying || recordedPath == null || recordedPath.length == 0)
         {
            return;
         }
         try
         {
            if(IxKeys.isDead())
            {
               return;
            }
         }
         catch(_edg:Error)
         {
         }
         try
         {
            _hc = IxKeys.hasCheese();
            if(_hc != _lastCheeseSeen)
            {
               _lastCheeseSeen = _hc;
               IxLog.push("[replay-win] hasCheese -> " + _hc + " (f=" + playbackIndex + ")");
            }
         }
         catch(_ehc:Error)
         {
         }
         if(!_syncMethodTried)
         {
            discoverSyncMethod();
         }
         elapsed = getTimer() - _replayStartMs;
         while(playbackIndex + 1 < recordedPath.length && int(recordedPath[playbackIndex + 1].t) <= elapsed)
         {
            var _loc4_:int = int(playbackIndex + 1);
            playbackIndex = _loc4_;
         }
         if(playbackIndex < 0 || playbackIndex >= recordedPath.length)
         {
            return;
         }
         pt = recordedPath[playbackIndex];
         np = playbackIndex + 1 < recordedPath.length ? recordedPath[playbackIndex + 1] : pt;
         if(replayWinMode == "walk")
         {
            if(!_walkActive)
            {
               try
               {
                  _wc = IxKeys.cheese();
                  if(_wc != null)
                  {
                     _wdx = Number(_wc.x) - Number(pt.x);
                     _wdy = Number(_wc.y) - Number(pt.y);
                     if(_wdx * _wdx + _wdy * _wdy < WALK_HANDOFF_R * WALK_HANDOFF_R)
                     {
                        _walkActive = true;
                        IxLog.push("[replay-win] walk: HANDOFF to real keys near cheese (f=" + playbackIndex + ") — game physics drives from here | hasCheese=" + IxKeys.hasCheese());
                     }
                  }
               }
               catch(_ewc:Error)
               {
               }
            }
            if(_walkActive)
            {
               lpW = IxKeys.player();
               if(lpW != null)
               {
                  wDir = pt.movingRight === true ? 1 : (pt.movingLeft === true ? -1 : 0);
                  if(wDir != _swPrevMoving)
                  {
                     if(wDir > 0)
                     {
                        holdKeyUp(37);
                        holdKeyDown(39);
                     }
                     else if(wDir < 0)
                     {
                        holdKeyUp(39);
                        holdKeyDown(37);
                     }
                     else
                     {
                        holdKeyUp(37);
                        holdKeyUp(39);
                     }
                     _swPrevMoving = wDir;
                  }
                  wJump = pt.isJump === true;
                  if(wJump && !_swPrevIsJump)
                  {
                     if(_isJumpName != null)
                     {
                        try
                        {
                           lpW[_isJumpName](true,0);
                        }
                        catch(_ejw:Error)
                        {
                        }
                     }
                     holdKeyDown(38);
                  }
                  else if(!wJump && _swPrevIsJump)
                  {
                     holdKeyUp(38);
                  }
                  _swPrevIsJump = wJump;
                  wDown = pt.isDown === true;
                  if(wDown && !_swPrevIsDown)
                  {
                     applyCrouch(lpW,true);
                  }
                  else if(!wDown && _swPrevIsDown)
                  {
                     applyCrouch(lpW,false);
                  }
                  _swPrevIsDown = wDown;
               }
               return;
            }
         }
         t0 = Number(pt.t);
         t1 = Number(np.t);
         alpha = 0;
         if(t1 > t0)
         {
            alpha = (elapsed - t0) / (t1 - t0);
            if(alpha < 0)
            {
               alpha = 0;
            }
            if(alpha > 1)
            {
               alpha = 1;
            }
         }
         if(pt.bpx === undefined || pt.bpy === undefined)
         {
            return;
         }
         bpx = Number(pt.bpx);
         bpy = Number(pt.bpy);
         bvx = pt.bvx !== undefined ? Number(pt.bvx) : 0;
         bvy = pt.bvy !== undefined ? Number(pt.bvy) : 0;
         sa = pt.sa !== undefined ? Number(pt.sa) : 0;
         if(np.bpx !== undefined)
         {
            bpx += (Number(np.bpx) - Number(pt.bpx)) * alpha;
            bpy += (Number(np.bpy) - Number(pt.bpy)) * alpha;
         }
         if(np.bvx !== undefined && pt.bvx !== undefined)
         {
            bvx += (Number(np.bvx) - Number(pt.bvx)) * alpha;
            bvy += (Number(np.bvy) - Number(pt.bvy)) * alpha;
         }
         if(np.sa !== undefined && pt.sa !== undefined)
         {
            sa += (Number(np.sa) - Number(pt.sa)) * alpha;
         }
         if(bpx == 0 && bpy == 0)
         {
            return;
         }
         if(Math.abs(bpx) > 60 || Math.abs(bpy) > 45)
         {
            return;
         }
         bodyN = IxKeys.name("body");
         posN = IxKeys.name("position");
         velN = IxKeys.name("velocity");
         vxN = IxKeys.name("Vec2_x");
         vyN = IxKeys.name("Vec2_y");
         if(bodyN == null || posN == null || velN == null || vxN == null || vyN == null)
         {
            return;
         }
         lp = IxKeys.player();
         if(lp == null)
         {
            return;
         }
         try
         {
            body = lp[bodyN];
         }
         catch(_eb:Error)
         {
            return;
         }
         if(body == null)
         {
            return;
         }
         curIsJump = pt.isJump === true;
         curIsDown = pt.isDown === true;
         curDir = pt.movingRight === true ? 1 : (pt.movingLeft === true ? -1 : 0);
         if(_isJumpName != null && replayWinMode != "keydrive")
         {
            if(curIsJump && !_swPrevIsJump)
            {
               try
               {
                  lp[_isJumpName](true,0);
                  IxLog.push("[anim-trigger] jump(true,0) f=" + playbackIndex);
               }
               catch(_ejm:Error)
               {
                  IxLog.push("[anim-trigger] jump(true) ERR: " + _ejm.message);
               }
            }
            else if(!curIsJump && _swPrevIsJump)
            {
               try
               {
                  lp[_isJumpName](false,0);
               }
               catch(_ejm2:Error)
               {
               }
            }
         }
         if(replayWinMode != "keydrive" && curIsDown && !_swPrevIsDown)
         {
            applyCrouch(lp,true);
         }
         else if(replayWinMode != "keydrive" && !curIsDown && _swPrevIsDown)
         {
            applyCrouch(lp,false);
         }
         airborneNow = curIsJump || Math.abs(bvy) > 0.5;
         if(replayWinMode != "keydrive" && curDir != 0 && curDir != _swPrevMoving && !airborneNow)
         {
            try
            {
               triggerWalk(curDir > 0);
            }
            catch(_ewk:Error)
            {
            }
         }
         if(replayWinMode == "natural" && !_replayCheeseSent)
         {
            try
            {
               _tc = IxKeys.cheese();
               if(_tc != null)
               {
                  _tcx = Number(_tc.x) - Number(pt.x);
                  _tcy = Number(_tc.y) - Number(pt.y);
                  if(_tcx * _tcx + _tcy * _tcy < REPLAY_CHEESE_R * REPLAY_CHEESE_R)
                  {
                     _replayCheeseSent = true;
                     IxLog.push("[replay-win] natural: body ON cheese (f=" + playbackIndex + ") — game should fire real cls00334 cheese now");
                  }
               }
            }
            catch(_etc:Error)
            {
            }
         }
         if(!_holeWinFired && recordedPath.length > 0 && recordedPath[recordedPath.length - 1].hitHole === true && playbackIndex >= recordedPath.length - 40)
         {
            try
            {
               _hw = IxKeys.hole();
               if(_hw != null)
               {
                  _hwx = Number(_hw[1]) - Number(pt.x);
                  _hwy = Number(_hw[2]) - Number(pt.y);
                  if(_hwx * _hwx + _hwy * _hwy < HOLE_HIT_R * HOLE_HIT_R)
                  {
                     _holeWinFired = true;
                     if(replayWinMode == "win")
                     {
                        IxLog.push("[replay-win] win: smooth replay done -> stopReplay + teleWin (proven auto-win)");
                        stopReplay();
                        try
                        {
                           teleWin();
                        }
                        catch(_etw:Error)
                        {
                        }
                        return;
                     }
                     if(replayWinMode == "keydrive")
                     {
                        IxLog.push("[replay-win] keydrive: at hole, letting key-driven body enter | hasCheese=" + IxKeys.hasCheese());
                     }
                     else if(replayWinMode == "natural")
                     {
                        _replayHoleReached = true;
                        _replayEnterHole = true;
                        IxLog.push("[replay-win] natural: driving body INTO hole (cheeseSeen=" + _replayCheeseSent + ")");
                     }
                     else
                     {
                        if(replayWinMode != "packet")
                        {
                           IxLog.push("[replay] near hole -> AUTO-STOP (halt near hole, rewind) | hasCheese=" + IxKeys.hasCheese());
                           stopReplay();
                           return;
                        }
                        _replayHoleReached = true;
                        _holeFreezeBpx = bpx;
                        _holeFreezeBpy = bpy;
                        _holeFreezeSa = sa;
                        _holeFreezeSet = true;
                        IxLog.push("[replay] near hole -> packet win (DC repro)");
                        doReplayWin();
                     }
                  }
               }
            }
            catch(_ehwc:Error)
            {
            }
         }
         if(_replayHoleReached)
         {
            if(_replayEnterHole)
            {
               try
               {
                  _eh = IxKeys.hole();
                  if(_eh != null)
                  {
                     IxNet.applyMovePlayer(int(Number(_eh[1])),int(Number(_eh[2])),false,0,0,false);
                  }
               }
               catch(_eeh:Error)
               {
               }
               return;
            }
            if(_replayWinPlacing)
            {
               return;
            }
            if(_holeFreezeSet)
            {
               try
               {
                  _fpos = body[posN];
                  if(_fpos != null)
                  {
                     _fInner = null;
                     try
                     {
                        _fInner = _fpos["position"];
                     }
                     catch(_efp:Error)
                     {
                     }
                     if(_fInner != null)
                     {
                        _fInner[vxN] = _holeFreezeBpx;
                        _fInner[vyN] = _holeFreezeBpy;
                     }
                     else
                     {
                        _fpos[vxN] = _holeFreezeBpx;
                        _fpos[vyN] = _holeFreezeBpy;
                     }
                  }
               }
               catch(_efpos:Error)
               {
               }
               try
               {
                  _fvel = body[velN];
                  if(_fvel != null)
                  {
                     _fvel[vxN] = 0;
                     _fvel[vyN] = 0;
                  }
               }
               catch(_efv:Error)
               {
               }
               _fswN = IxKeys.name("bodySweep");
               _fscN = IxKeys.name("sweepC");
               if(_fswN != null && _fscN != null)
               {
                  try
                  {
                     _fsw = body[_fswN];
                     if(_fsw != null)
                     {
                        _fsc = _fsw[_fscN];
                        if(_fsc != null)
                        {
                           _fsc[vxN] = _holeFreezeBpx;
                           _fsc[vyN] = _holeFreezeBpy;
                        }
                     }
                  }
                  catch(_efsw:Error)
                  {
                  }
               }
               _favN = IxKeys.name("angularVel");
               if(_favN != null)
               {
                  try
                  {
                     body[_favN] = 0;
                  }
                  catch(_efav:Error)
                  {
                  }
               }
            }
            return;
         }
         writePhysics = replayWinMode != "keydrive";
         if(writePhysics)
         {
            try
            {
               pos = body[posN];
               if(pos != null)
               {
                  wroteInner = false;
                  try
                  {
                     inner = pos["position"];
                     if(inner != null)
                     {
                        inner[vxN] = bpx;
                        inner[vyN] = bpy;
                        wroteInner = true;
                     }
                  }
                  catch(_ep:Error)
                  {
                  }
                  if(!wroteInner)
                  {
                     try
                     {
                        pos[vxN] = bpx;
                        pos[vyN] = bpy;
                     }
                     catch(_ep2:Error)
                     {
                     }
                  }
               }
            }
            catch(_eouter:Error)
            {
            }
            try
            {
               vel = body[velN];
               if(vel != null)
               {
                  vel[vxN] = bvx;
                  vel[vyN] = bvy;
               }
            }
            catch(_ev:Error)
            {
            }
            swN = IxKeys.name("bodySweep");
            scN = IxKeys.name("sweepC");
            saN = IxKeys.name("sweepA");
            if(swN != null)
            {
               try
               {
                  sw = body[swN];
                  if(sw != null)
                  {
                     if(scN != null)
                     {
                        try
                        {
                           sc = sw[scN];
                           if(sc != null)
                           {
                              sc[vxN] = bpx;
                              sc[vyN] = bpy;
                           }
                        }
                        catch(_esc:Error)
                        {
                        }
                     }
                     if(saN != null && !isNaN(sa) && Math.abs(sa) < 1000)
                     {
                        try
                        {
                           sw[saN] = sa;
                        }
                        catch(_esa:Error)
                        {
                        }
                     }
                  }
               }
               catch(_esw:Error)
               {
               }
            }
            avN = IxKeys.name("angularVel");
            if(avN != null && pt.angVel !== undefined)
            {
               try
               {
                  body[avN] = Number(pt.angVel);
               }
               catch(_eav:Error)
               {
               }
            }
            jfcN = IxKeys.name("jumpFrameCount");
            if(jfcN != null && pt.airFrames !== undefined && pt.airFrames != null)
            {
               try
               {
                  lp[jfcN] = int(pt.airFrames);
               }
               catch(_ej:Error)
               {
               }
            }
            bfN = IxKeys.name("bodyFlags");
            if(bfN != null && pt.bodyFlags !== undefined && pt.bodyFlags != null)
            {
               try
               {
                  body[bfN] = uint(pt.bodyFlags);
               }
               catch(_ebf:Error)
               {
               }
            }
         }
         if(replayWinMode != "keydrive")
         {
            if(_isJumpFieldName != null && pt.isJump !== undefined)
            {
               try
               {
                  lp[_isJumpFieldName] = Boolean(pt.isJump);
               }
               catch(_eij:Error)
               {
               }
            }
            suppressWalk = pt.isJump === true || Math.abs(bvy) > 0.5;
            if(_movingRightName != null && pt.movingRight !== undefined)
            {
               try
               {
                  lp[_movingRightName] = suppressWalk ? false : Boolean(pt.movingRight);
               }
               catch(_emr:Error)
               {
               }
            }
            if(_movingLeftName != null && pt.movingLeft !== undefined)
            {
               try
               {
                  lp[_movingLeftName] = suppressWalk ? false : Boolean(pt.movingLeft);
               }
               catch(_eml:Error)
               {
               }
            }
            if(_isDownName != null && pt.isDown !== undefined)
            {
               try
               {
                  lp[_isDownName] = Boolean(pt.isDown);
               }
               catch(_eid:Error)
               {
               }
            }
            if(_staticSideName != null && pt.staticSide !== undefined)
            {
               try
               {
                  lp[_staticSideName] = Boolean(pt.staticSide);
               }
               catch(_ess:Error)
               {
               }
            }
         }
         if(pt.poseFrame !== undefined && int(pt.poseFrame) >= 0)
         {
            try
            {
               _poHolderN = IxKeys.name("pose_holder");
               _poLayersN = IxKeys.name("pose_layers");
               _poGotoN = IxKeys.name("pose_goto");
               if(_poHolderN != null && _poLayersN != null && _poGotoN != null)
               {
                  _poLays = lp[_poHolderN][_poLayersN];
                  if(_poLays != null && _poLays.length > 0)
                  {
                     _poClip = _poLays[0];
                     if(_poClip != null)
                     {
                        _poOk = true;
                        _poFCN = IxKeys.name("pose_frameCount");
                        if(_poFCN != null && pt.poseFC !== undefined && int(pt.poseFC) > 0)
                        {
                           try
                           {
                              _poOk = int(_poClip[_poFCN]) == int(pt.poseFC);
                           }
                           catch(_epc:Error)
                           {
                           }
                        }
                        if(_poOk)
                        {
                           _poClip[_poGotoN](int(pt.poseFrame));
                        }
                     }
                  }
               }
            }
            catch(_epsnap:Error)
            {
            }
         }
         _lockBpx = bpx;
         _lockBpy = bpy;
         _lockSa = sa;
         _lockBvx = bvx;
         _lockBvy = bvy;
         try
         {
            _lockX = Number(pt.x);
            _lockY = Number(pt.y);
         }
         catch(_elk:Error)
         {
            _lockX = 0;
            _lockY = 0;
         }
         _lockValid = !_replayHoleReached;
         _swPrevIsJump = pt.isJump === true;
         _swPrevIsDown = pt.isDown === true;
         _swPrevMoving = pt.movingRight === true ? 1 : (pt.movingLeft === true ? -1 : 0);
         try
         {
            replayedPath.push({
               "playbackIndex":playbackIndex,
               "t":getTimer() - _replayStartMs,
               "actualX":(function():Number
               {
                  try
                  {
                     return Number(lp.x);
                  }
                  catch(_e:Error)
                  {
                  }
                  return 0;
               })(),
               "actualY":(function():Number
               {
                  try
                  {
                     return Number(lp.y);
                  }
                  catch(_e:Error)
                  {
                  }
                  return 0;
               })(),
               "rec_x":(pt.x !== undefined ? Number(pt.x) : 0),
               "rec_y":(pt.y !== undefined ? Number(pt.y) : 0),
               "rec_bpx":(pt.bpx !== undefined ? Number(pt.bpx) : 0),
               "rec_bpy":(pt.bpy !== undefined ? Number(pt.bpy) : 0),
               "rec_bvx":(pt.bvx !== undefined ? Number(pt.bvx) : 0),
               "rec_bvy":(pt.bvy !== undefined ? Number(pt.bvy) : 0),
               "isJump":pt.isJump === true,
               "mR":pt.movingRight === true,
               "mL":pt.movingLeft === true,
               "poseFrame":(pt.poseFrame !== undefined ? int(pt.poseFrame) : -1)
            });
         }
         catch(_ercap:Error)
         {
         }
         if(_syncMethodName != null)
         {
            IxEngine.resolveSyncGate(_frames);
            curP = null;
            try
            {
               curP = IxKeys.player();
            }
            catch(_ecp:Error)
            {
            }
            if(curP !== _lastPlayerRef)
            {
               _lastPlayerRef = curP;
               _syncNextMs = getTimer() + SYNC_QUIET_MS;
               try
               {
                  IxEngine.reResolveSyncGate();
               }
               catch(_erg:Error)
               {
               }
            }
            placed = false;
            try
            {
               placed = curP != null && curP.parent != null;
            }
            catch(_epl:Error)
            {
            }
            alive = true;
            try
            {
               alive = !IxKeys.isDead();
            }
            catch(_eal:Error)
            {
            }
            sAir = pt.isJump === true || Math.abs(Number(bvy)) > 0.5;
            nowS = getTimer();
            gateRes = IxEngine.syncGateResolved();
            gateOn = gateRes && IxEngine.syncGateSaneNow();
            deadline = gateOn ? int(Math.max(IxEngine.nextSyncTime(),_syncNextMs)) : int(Math.max(_syncNextMs,_swLastSyncMs + SYNC_FLOOR_MS));
            if(replayWinMode != "keydrive" && placed && alive && nowS >= deadline)
            {
               _swLastSyncMs = nowS;
               interval = Math.max(gateRes ? IxEngine.syncDelayMs() : 0,SYNC_FLOOR_MS);
               _syncNextMs = nowS + interval;
               if(gateRes)
               {
                  IxEngine.armNextSyncTime(nowS + interval);
               }
               sendVy = bvy;
               if(sAir && Number(bvy) > 0.5 && !isNaN(_replayG) && playbackIndex + 1 < recordedPath.length && pt.bpy !== undefined)
               {
                  nxt = recordedPath[playbackIndex + 1];
                  if(nxt != null && nxt.bpy !== undefined)
                  {
                     dtc = (int(nxt.t) - int(pt.t)) / 1000;
                     if(dtc > 0.005 && dtc < 0.06)
                     {
                        sendVy = (Number(nxt.bpy) - Number(pt.bpy)) / dtc - 0.5 * _replayG * dtc;
                     }
                  }
               }
               svMR = undefined;
               svML = undefined;
               svIJ = undefined;
               svVx = NaN;
               svVy = NaN;
               vO = null;
               try
               {
                  if(_movingRightName != null)
                  {
                     svMR = lp[_movingRightName];
                     lp[_movingRightName] = pt.movingRight === true;
                  }
                  if(_movingLeftName != null)
                  {
                     svML = lp[_movingLeftName];
                     lp[_movingLeftName] = pt.movingLeft === true;
                  }
                  if(_isJumpFieldName != null)
                  {
                     svIJ = lp[_isJumpFieldName];
                     lp[_isJumpFieldName] = pt.isJump === true;
                  }
                  vO = body[velN];
                  if(vO != null)
                  {
                     svVx = Number(vO[vxN]);
                     svVy = Number(vO[vyN]);
                     vO[vxN] = bvx;
                     vO[vyN] = sendVy;
                  }
               }
               catch(_epre:Error)
               {
               }
               try
               {
                  gS = IxKeys.root();
                  if(gS != null)
                  {
                     gS[_syncMethodName](null,false,0);
                  }
               }
               catch(_es:Error)
               {
                  IxLog.push("[sync] err: " + _es.message);
                  _syncMethodName = null;
               }
               try
               {
                  if(_movingRightName != null && svMR !== undefined)
                  {
                     lp[_movingRightName] = svMR;
                  }
                  if(_movingLeftName != null && svML !== undefined)
                  {
                     lp[_movingLeftName] = svML;
                  }
                  if(_isJumpFieldName != null && svIJ !== undefined)
                  {
                     lp[_isJumpFieldName] = svIJ;
                  }
                  if(vO != null)
                  {
                     if(!isNaN(svVx))
                     {
                        vO[vxN] = svVx;
                     }
                     if(!isNaN(svVy))
                     {
                        vO[vyN] = svVy;
                     }
                  }
               }
               catch(_epost:Error)
               {
               }
            }
         }
      }
      
      private static function runReplayPostLock(param1:Event) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:String = null;
         var _loc4_:Object = null;
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc9_:String = null;
         var _loc10_:Object = null;
         var _loc11_:Boolean = false;
         var _loc12_:Object = null;
         var _loc13_:Object = null;
         var _loc14_:String = null;
         var _loc15_:String = null;
         var _loc16_:Object = null;
         var _loc17_:Object = null;
         if(!isReplaying || !_lockValid || _replayHoleReached)
         {
            return;
         }
         _loc2_ = IxKeys.player();
         if(_loc2_ == null)
         {
            return;
         }
         try
         {
            _loc3_ = IxKeys.name("body");
            _loc4_ = _loc3_ != null ? _loc2_[_loc3_] : null;
            if(_loc4_ == null)
            {
               return;
            }
            _loc5_ = IxKeys.name("Vec2_x");
            _loc6_ = IxKeys.name("Vec2_y");
            _loc7_ = IxKeys.name("position");
            _loc8_ = IxKeys.name("velocity");
            if(_loc5_ == null || _loc6_ == null)
            {
               return;
            }
            if(_loc7_ != null)
            {
               _loc10_ = _loc4_[_loc7_];
               if(_loc10_ != null)
               {
                  _loc11_ = false;
                  try
                  {
                     _loc12_ = _loc10_["position"];
                     if(_loc12_ != null)
                     {
                        _loc12_[_loc5_] = _lockBpx;
                        _loc12_[_loc6_] = _lockBpy;
                        _loc11_ = true;
                     }
                  }
                  catch(_ei:Error)
                  {
                  }
                  if(!_loc11_)
                  {
                     try
                     {
                        _loc10_[_loc5_] = _lockBpx;
                        _loc10_[_loc6_] = _lockBpy;
                     }
                     catch(_ip:Error)
                     {
                     }
                  }
               }
            }
            _loc9_ = IxKeys.name("bodySweep");
            if(_loc9_ != null)
            {
               _loc13_ = _loc4_[_loc9_];
               if(_loc13_ != null)
               {
                  _loc14_ = IxKeys.name("sweepC");
                  _loc15_ = IxKeys.name("sweepA");
                  if(_loc14_ != null)
                  {
                     try
                     {
                        _loc16_ = _loc13_[_loc14_];
                        if(_loc16_ != null)
                        {
                           _loc16_[_loc5_] = _lockBpx;
                           _loc16_[_loc6_] = _lockBpy;
                        }
                     }
                     catch(_esc:Error)
                     {
                     }
                  }
                  if(_loc15_ != null && !isNaN(_lockSa) && Math.abs(_lockSa) < 1000)
                  {
                     try
                     {
                        _loc13_[_loc15_] = _lockSa;
                     }
                     catch(_esa:Error)
                     {
                     }
                  }
               }
            }
            if(_loc8_ != null)
            {
               try
               {
                  _loc17_ = _loc4_[_loc8_];
                  if(_loc17_ != null)
                  {
                     _loc17_[_loc5_] = _lockBvx;
                     _loc17_[_loc6_] = _lockBvy;
                  }
               }
               catch(_ev:Error)
               {
               }
            }
            try
            {
               _loc2_.x = _lockX;
               _loc2_.y = _lockY;
            }
            catch(_ely:Error)
            {
            }
         }
         catch(_epl:Error)
         {
         }
      }
      
      private static function onKevTimer(param1:TimerEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = false;
         if(!isReplaying || recordedKeyEvents == null)
         {
            return;
         }
         _loc2_ = getTimer() - _replayStartMs;
         while(_kevPointer < recordedKeyEvents.length)
         {
            _loc3_ = recordedKeyEvents[_kevPointer];
            _loc4_ = _loc3_.frame !== undefined ? int(_loc3_.frame) : 0;
            if(int(_loc3_.t) > _loc2_)
            {
               break;
            }
            if(_loc4_ > playbackIndex)
            {
               break;
            }
            _loc5_ = int(_loc3_.code);
            _loc6_ = _loc3_.type == "down";
            if(_loc5_ == 40)
            {
               var _loc9_:int = int(_kevPointer + 1);
               _kevPointer = _loc9_;
            }
            else
            {
               _loc7_ = false;
               switch(_loc5_)
               {
                  case 39:
                     _loc7_ = _rpHeldR;
                     break;
                  case 37:
                     _loc7_ = _rpHeldL;
                     break;
                  case 38:
                     _loc7_ = _rpHeldU;
                     break;
                  case 40:
                     _loc7_ = _rpHeldD;
               }
               if(_loc6_ == _loc7_)
               {
                  _loc9_ = int(_kevPointer + 1);
                  _kevPointer = _loc9_;
               }
               else
               {
                  if(_loc6_)
                  {
                     holdKeyDown(_loc5_);
                  }
                  else
                  {
                     holdKeyUp(_loc5_);
                  }
                  switch(_loc5_)
                  {
                     case 39:
                        _rpHeldR = _loc6_;
                        break;
                     case 37:
                        _rpHeldL = _loc6_;
                        break;
                     case 38:
                        _rpHeldU = _loc6_;
                        break;
                     case 40:
                        _rpHeldD = _loc6_;
                  }
                  _rpLastKeyDispatchFrame = playbackIndex;
                  _loc9_ = int(_kevPointer + 1);
                  _kevPointer = _loc9_;
               }
            }
         }
         if(_kevPointer >= recordedKeyEvents.length && _kevTimer != null)
         {
            _kevTimer.stop();
            _kevTimer.removeEventListener(TimerEvent.TIMER,onKevTimer);
            _kevTimer = null;
            IxLog.push("[replay] Timer-based key dispatch: all events fired");
         }
      }
      
      private static function exportReplayDebugOnce() : void
      {
         if(_replayDebugExported)
         {
            return;
         }
         _replayDebugExported = true;
         try
         {
            exportDebug("replay");
         }
         catch(_erdo:Error)
         {
         }
      }
      
      public static function stopReplay() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         isReplaying = false;
         exportReplayDebugOnce();
         resetAnimClip();
         if(_kevTimer != null)
         {
            _kevTimer.stop();
            _kevTimer.removeEventListener(TimerEvent.TIMER,onKevTimer);
            _kevTimer = null;
         }
         _kevPointer = 0;
         _rpLastKeyDispatchFrame = -100;
         _rpFramesSinceLastAnchor = 0;
         _loc1_ = stageOf();
         if(_loc1_ != null)
         {
            try
            {
               _loc1_.removeEventListener(Event.ENTER_FRAME,runReplayPrePhysics);
            }
            catch(erp:Error)
            {
            }
            try
            {
               _loc1_.removeEventListener(Event.ENTER_FRAME,runReplayStateWrites);
            }
            catch(esw:Error)
            {
            }
         }
         resetReplayHeldKeys();
         _loc2_ = IxKeys.player();
         if(_loc2_ != null)
         {
            IxNet.applyMovePlayer(int(Math.round(_loc2_.x)),int(Math.round(_loc2_.y)),false,0,0,false);
         }
         adminMessage("Replay stopped.");
      }
      
      public static function clearRecord() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:* = undefined;
         _loc1_ = isReplaying;
         recordedPath = [];
         recordedKeyEvents = [];
         if(_kevTimer != null)
         {
            _kevTimer.stop();
            _kevTimer.removeEventListener(TimerEvent.TIMER,onKevTimer);
            _kevTimer = null;
         }
         _kevPointer = 0;
         _rpLastKeyDispatchFrame = -100;
         _rpFramesSinceLastAnchor = 0;
         isRecording = false;
         isReplaying = false;
         playbackIndex = 0;
         _targetAnimClip = null;
         _hasPrevRec = false;
         _discCorrDone = false;
         _discCorrFrames = 0;
         _corrTrueRight = {};
         _corrTrueLeft = {};
         _smoothVx = 0;
         _smoothVy = 0;
         forceAnimIdle();
         if(_loc1_)
         {
            _loc2_ = IxKeys.player();
            if(_loc2_ != null)
            {
               IxNet.applyMovePlayer(int(Math.round(_loc2_.x)),int(Math.round(_loc2_.y)),false,0,0,false);
            }
         }
      }
      
      public static function startLocalRecord() : void
      {
         recordedLocalPath = [];
         _localOutboundPackets = [];
         _localPrevX = 0;
         _localPrevY = 0;
         _localPrevT = 0;
         isRecordingLocal = true;
         _localRecordStartMs = getTimer();
         IxLog.push("[localrec] Started recording LOCAL player");
      }
      
      public static function stopLocalRecord() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Object = null;
         isRecordingLocal = false;
         IxLog.push("[localrec] Stopped. Frames: " + recordedLocalPath.length);
         _loc1_ = Math.min(5,recordedLocalPath.length);
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = recordedLocalPath[_loc2_];
            IxLog.push("[localrec] frame " + _loc2_ + ": t=" + _loc3_.t + " x=" + int(_loc3_.x) + " y=" + int(_loc3_.y) + " kR=" + (_loc3_.keyRight ? 1 : 0) + " kL=" + (_loc3_.keyLeft ? 1 : 0) + " kU=" + (_loc3_.keyUp ? 1 : 0) + " kD=" + (_loc3_.keyDown ? 1 : 0));
            _loc2_++;
         }
         if(recordedLocalPath.length > 5)
         {
            _loc4_ = recordedLocalPath.length - 3;
            _loc5_ = _loc4_;
            while(_loc5_ < recordedLocalPath.length)
            {
               _loc6_ = recordedLocalPath[_loc5_];
               IxLog.push("[localrec] frame " + _loc5_ + ": t=" + _loc6_.t + " x=" + int(_loc6_.x) + " y=" + int(_loc6_.y) + " kR=" + (_loc6_.keyRight ? 1 : 0) + " kL=" + (_loc6_.keyLeft ? 1 : 0) + " kU=" + (_loc6_.keyUp ? 1 : 0) + " kD=" + (_loc6_.keyDown ? 1 : 0));
               _loc5_++;
            }
         }
      }
      
      public static function startLocalReplay() : void
      {
         if(recordedLocalPath.length == 0)
         {
            IxLog.push("[localrp] No local recording to replay!");
            return;
         }
         releaseAllKeys();
         _localHeldR = false;
         _localHeldL = false;
         _localHeldU = false;
         _localHeldD = false;
         _localReplayStartMs = getTimer();
         _localPlaybackIndex = 0;
         isReplayingLocal = true;
         IxLog.push("[localrp] Starting local replay, " + recordedLocalPath.length + " frames");
      }
      
      public static function stopLocalReplay() : void
      {
         isReplayingLocal = false;
         if(_localHeldR)
         {
            releaseArrow(39);
            _localHeldR = false;
         }
         if(_localHeldL)
         {
            releaseArrow(37);
            _localHeldL = false;
         }
         if(_localHeldU)
         {
            releaseArrow(38);
            _localHeldU = false;
         }
         if(_localHeldD)
         {
            releaseArrow(40);
            _localHeldD = false;
         }
         IxLog.push("[localrp] Stopped local replay");
      }
      
      private static function resetReplayHeldKeys() : void
      {
         var _loc1_:ByteArray = null;
         resetStgHeld();
         if(_rpHeldR)
         {
            releaseArrow(39);
            _rpHeldR = false;
         }
         if(_rpHeldL)
         {
            releaseArrow(37);
            _rpHeldL = false;
         }
         if(_rpHeldU)
         {
            releaseArrow(38);
            _rpHeldU = false;
         }
         if(_rpHeldD)
         {
            releaseArrow(40);
            _rpHeldD = false;
            if(replayWinMode == "packet")
            {
               try
               {
                  _loc1_ = new ByteArray();
                  _loc1_.writeByte(0);
                  IxNet.sendPacket(4,9,_loc1_);
               }
               catch(erp:Error)
               {
               }
            }
         }
      }
      
      private static function haltAtCurrentPose() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Object = null;
         var _loc5_:Object = null;
         _loc1_ = 0;
         _loc2_ = 0;
         if(recordedPath.length > 0)
         {
            _loc3_ = playbackIndex - 1;
            if(_loc3_ < 0)
            {
               _loc3_ = 0;
            }
            if(_loc3_ >= recordedPath.length)
            {
               _loc3_ = recordedPath.length - 1;
            }
            _loc4_ = recordedPath[_loc3_];
            _loc1_ = int(_loc4_.x);
            _loc2_ = int(_loc4_.y);
         }
         else
         {
            _loc5_ = IxKeys.player();
            if(_loc5_ == null)
            {
               return;
            }
            _loc1_ = int(_loc5_.x);
            _loc2_ = int(_loc5_.y);
         }
         IxNet.applyMovePlayer(_loc1_,_loc2_,false,0,0,false);
      }
      
      public static function releaseArrow(param1:int) : Boolean
      {
         var _loc2_:Boolean = false;
         switch(param1)
         {
            case 37:
               _stgHeld_37 = false;
               break;
            case 38:
               _stgHeld_38 = false;
               break;
            case 39:
               _stgHeld_39 = false;
               break;
            case 40:
               _stgHeld_40 = false;
         }
         _loc2_ = dispatchKey(KeyboardEvent.KEY_UP,param1);
         if(_keyLogCount < 10)
         {
            IxLog.push("[key] releaseArrow(" + param1 + ") dispatch=" + _loc2_);
            var _loc4_:int = int(_keyLogCount + 1);
            _keyLogCount = _loc4_;
         }
         return _loc2_;
      }
      
      public static function exportDebug(param1:String = null) : void
      {
         var data:Object = null;
         var keys:Object = null;
         var keyNames:Array = null;
         var kn:String = null;
         var pl:Object = null;
         var lrObj:Object = null;
         var lrLen:int = 0;
         var brObj:Object = null;
         var brLen:int = 0;
         var rpObj:Object = null;
         var rpLen:int = 0;
         var recTotal:int = 0;
         var badPct:Number = NaN;
         var jsonStr:String = null;
         var _dbgUrl:String = null;
         var req:URLRequest = null;
         var loader:URLLoader = null;
         var pDesc:XML = null;
         var pMethods:Array = null;
         var pm:XML = null;
         var pVars:Array = null;
         var pv:XML = null;
         var pAccs:Array = null;
         var pa:XML = null;
         var pmName:String = null;
         var pmParams:Array = null;
         var pp:XML = null;
         var allLogs:Array = null;
         var kind:String = param1;
         try
         {
            data = {};
            data.timestamp = new Date().toString();
            data.exportKind = kind != null ? kind : "manual";
            IxLog.push("[export] Starting debug export" + (kind != null ? " (" + kind + ")" : "") + "...");
            data.state = {
               "isRecording":isRecording,
               "isReplaying":isReplaying,
               "isRecordingLocal":isRecordingLocal,
               "isReplayingLocal":isReplayingLocal,
               "playbackIndex":playbackIndex,
               "localPlaybackIndex":_localPlaybackIndex,
               "frameCount":_frames
            };
            keys = {};
            keyNames = ["animation_course","jump","is_jump","is_jump_field","crouch","crouch2","MovingRight","MovingLeft","is_down","static_side","LeveC","movingFunction1","movingFunction2","keyStates","ClipJoueur","GameName","Mort","ListeJoueur"];
            for each(kn in keyNames)
            {
               keys[kn] = IxKeys.name(kn);
            }
            keys["LeveC_class"] = IxKeys.clazz("LeveC") != null ? "OK" : "NULL";
            keys["player_object"] = IxKeys.player() != null ? "OK" : "NULL";
            pl = IxKeys.player();
            if(pl != null)
            {
               try
               {
                  keys["player_currentFrame"] = int(pl["currentFrame"]);
               }
               catch(ef:Error)
               {
               }
               try
               {
                  keys["player_totalFrames"] = int(pl["totalFrames"]);
               }
               catch(ef:Error)
               {
               }
               try
               {
                  keys["player_x"] = Number(pl.x);
               }
               catch(ef:Error)
               {
               }
               try
               {
                  keys["player_y"] = Number(pl.y);
               }
               catch(ef:Error)
               {
               }
            }
            data.ixkeys_resolution = keys;
            if(pl != null)
            {
               data.display_tree = dumpDisplayTree(pl,0,4);
            }
            data.anim_discovery = {
               "jump_method":_isJumpName != null,
               "is_jump_field":_isJumpFieldName != null,
               "crouch":_crouchName != null,
               "crouch2":_crouch2Name != null,
               "animation_course":_animCourseName != null,
               "bodyMC_totalFrames":(_animMovieClip != null ? _animMovieClip["totalFrames"] : -1),
               "MovingRight":_movingRightName != null,
               "MovingLeft":_movingLeftName != null,
               "is_down":_isDownName != null,
               "static_side":_staticSideName != null
            };
            if(pl != null)
            {
               try
               {
                  pDesc = describeType(pl);
                  pMethods = [];
                  for each(pm in pDesc..method)
                  {
                     pmName = pm.@name;
                     pmParams = [];
                     for each(pp in pm.parameter)
                     {
                        pmParams.push(String(pp.@type));
                     }
                     pMethods.push({
                        "name":pmName,
                        "params":pmParams.join(","),
                        "returnType":String(pm.@returnType)
                     });
                  }
                  data.player_methods = pMethods;
                  pVars = [];
                  for each(pv in pDesc..variable)
                  {
                     pVars.push({
                        "name":String(pv.@name),
                        "type":String(pv.@type)
                     });
                  }
                  data.player_variables = pVars;
                  pAccs = [];
                  for each(pa in pDesc..accessor)
                  {
                     pAccs.push({
                        "name":String(pa.@name),
                        "type":String(pa.@type),
                        "access":String(pa.@access)
                     });
                  }
                  data.player_accessors = pAccs;
               }
               catch(edesc:Error)
               {
                  data.player_methods_error = "describeType failed: " + edesc.message;
               }
            }
            lrObj = {
               "frameCount":recordedLocalPath.length,
               "frames":[]
            };
            lrLen = int(recordedLocalPath.length);
            if(lrLen > 0)
            {
               if(lrLen <= 3000)
               {
                  lrObj.frames = recordedLocalPath.slice(0);
               }
               else
               {
                  lrObj.frames = recordedLocalPath.slice(0,1500).concat(recordedLocalPath.slice(lrLen - 1500));
                  lrObj.truncated = true;
                  lrObj.totalActual = lrLen;
               }
            }
            data.local_recording = lrObj;
            brObj = {
               "frameCount":recordedPath.length,
               "frames":[]
            };
            brLen = int(recordedPath.length);
            if(brLen > 0)
            {
               if(brLen <= 3000)
               {
                  brObj.frames = recordedPath.slice(0);
               }
               else
               {
                  brObj.frames = recordedPath.slice(0,1500).concat(recordedPath.slice(brLen - 1500));
                  brObj.truncated = true;
                  brObj.totalActual = brLen;
               }
            }
            data.bot_recording = brObj;
            rpObj = {
               "frameCount":replayedPath.length,
               "frames":[]
            };
            rpLen = int(replayedPath.length);
            if(rpLen > 0)
            {
               if(rpLen <= 3000)
               {
                  rpObj.frames = replayedPath.slice(0);
               }
               else
               {
                  rpObj.frames = replayedPath.slice(0,1500).concat(replayedPath.slice(rpLen - 1500));
                  rpObj.truncated = true;
                  rpObj.totalActual = rpLen;
               }
            }
            data.replay_capture = rpObj;
            try
            {
               data.recordedKeyEvents = recordedKeyEvents.slice(0);
            }
            catch(erke:Error)
            {
               data.recordedKeyEvents = [];
            }
            try
            {
               data.recStartTimerElapsed = _recStartTimerElapsed.slice(0);
            }
            catch(erte:Error)
            {
               data.recStartTimerElapsed = [];
            }
            recTotal = int(recordedPath.length);
            badPct = recTotal > 0 ? 100 * _recBadFrameCount / recTotal : 0;
            data.recordingQuality = {
               "totalFrames":recTotal,
               "badFrameCount":_recBadFrameCount,
               "badFramePercent":badPct,
               "maxDt":_recMaxDt,
               "variance_bad":badPct > 5 || _recMaxDt > 50
            };
            data.replayState = {
               "kevPointer":_kevPointer,
               "kevTotal":(recordedKeyEvents != null ? recordedKeyEvents.length : 0),
               "kevTimerActive":_kevTimer != null && _kevTimer.running,
               "postImpulseFrames":_rpPostImpulseFrames,
               "postLandingFrames":_rpPostLandingFrames,
               "lastImpulseFrame":_rpLastImpulseFrame,
               "lastKeyedFrame":_rpLastKeyedFrame,
               "isClimbingMode":_isClimbingMode,
               "heldR":_rpHeldR,
               "heldL":_rpHeldL,
               "heldU":_rpHeldU,
               "heldD":_rpHeldD,
               "stgHeldSuppressCount":stgHeldSuppressCount
            };
            try
            {
               allLogs = IxLog.all();
               if(allLogs.length > 500)
               {
                  data.logs = allLogs.slice(allLogs.length - 500);
                  data.logsTruncated = true;
               }
               else
               {
                  data.logs = allLogs.slice(0);
               }
            }
            catch(el:Error)
            {
               data.logs = [];
            }
            jsonStr = toJson(data);
            IxLog.push("[export] JSON built (" + jsonStr.length + " chars), sending to server...");
            _dbgUrl = "http://127.0.0.1:8801/debug_export" + (kind != null ? "?kind=" + kind : "");
            req = new URLRequest(_dbgUrl);
            req.method = URLRequestMethod.POST;
            req.data = jsonStr;
            req.contentType = "application/json";
            loader = new URLLoader();
            loader.addEventListener(Event.COMPLETE,function(param1:Event):void
            {
               IxLog.push("[export] Debug data sent to server OK");
            });
            loader.addEventListener(IOErrorEvent.IO_ERROR,function(param1:IOErrorEvent):void
            {
               IxLog.push("[export] FAILED: " + param1.text);
            });
            loader.load(req);
         }
         catch(e:Error)
         {
            IxLog.push("[export] ERROR: " + e.message + " (" + e.getStackTrace() + ")");
         }
      }
      
      public static function exportLocalRecording() : void
      {
         var data:Object = null;
         var jsonStr:String = null;
         var req:URLRequest = null;
         var loader:URLLoader = null;
         if(recordedLocalPath.length == 0)
         {
            IxLog.push("[export] No local recording! Press F9 to record first.");
            adminMessage("No local recording to export.");
            return;
         }
         data = {
            "type":"local_recording",
            "timestamp":new Date().toString(),
            "frameCount":recordedLocalPath.length,
            "frames":recordedLocalPath,
            "outboundPackets":_localOutboundPackets
         };
         jsonStr = toJson(data);
         req = new URLRequest("http://127.0.0.1:8801/debug_export?type=local");
         req.method = URLRequestMethod.POST;
         req.contentType = "application/json";
         req.data = jsonStr;
         loader = new URLLoader();
         loader.addEventListener(Event.COMPLETE,function(param1:Event):void
         {
            IxLog.push("[export] Local recording sent (" + recordedLocalPath.length + " frames, " + _localOutboundPackets.length + " outbound packets)");
            adminMessage("Local recording exported.");
         });
         loader.addEventListener(IOErrorEvent.IO_ERROR,function(param1:IOErrorEvent):void
         {
            IxLog.push("[export] FAILED to send local recording (server running?)");
            adminMessage("Export FAILED — server running?");
         });
         try
         {
            loader.load(req);
         }
         catch(e:Error)
         {
            IxLog.push("[export] local export error: " + e.message);
         }
      }
      
      private static function toJson(param1:*) : String
      {
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         var _loc6_:String = null;
         if(param1 == null)
         {
            return "null";
         }
         if(param1 is String)
         {
            return "\"" + escapeJson(String(param1)) + "\"";
         }
         if(param1 is Number || param1 is int || param1 is uint)
         {
            return String(param1);
         }
         if(param1 is Boolean)
         {
            return param1 ? "true" : "false";
         }
         if(param1 is Array)
         {
            _loc2_ = param1 as Array;
            _loc3_ = [];
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               _loc3_.push(toJson(_loc2_[_loc4_]));
               _loc4_++;
            }
            return "[" + _loc3_.join(",") + "]";
         }
         if(param1 is Object)
         {
            _loc5_ = [];
            for(_loc6_ in param1)
            {
               _loc5_.push("\"" + escapeJson(_loc6_) + "\":" + toJson(param1[_loc6_]));
            }
            return "{" + _loc5_.join(",") + "}";
         }
         return "\"" + escapeJson(String(param1)) + "\"";
      }
      
      private static function escapeJson(param1:String) : String
      {
         return param1.replace(new RegExp("\\\\","g"),"\\\\").replace(/"/g,"\\\"").replace(/\n/g,"\\n").replace(/\r/g,"\\r").replace(/\t/g,"\\t");
      }
      
      public static function releaseAllKeys() : void
      {
         var _loc1_:Object = null;
         var _loc2_:String = null;
         releaseArrow(37);
         releaseArrow(38);
         releaseArrow(39);
         releaseArrow(40);
         _loc1_ = IxKeys.player();
         _loc2_ = IxKeys.name("MovingRight");
         if(_loc1_ != null && _loc2_ != null)
         {
            try
            {
               _loc1_[_loc2_] = false;
            }
            catch(em:Error)
            {
            }
         }
      }
      
      private static function applyCrouch(param1:Object, param2:Boolean) : void
      {
         var idN:String = null;
         var ssN:String = null;
         var enterN:String = null;
         var standN:String = null;
         var side:Object = null;
         var cb:ByteArray = null;
         var p:Object = param1;
         var down:Boolean = param2;
         if(p == null)
         {
            return;
         }
         idN = IxKeys.name("is_down");
         ssN = IxKeys.name("static_side");
         enterN = IxKeys.name("crouch");
         standN = IxKeys.name("animation_course");
         side = false;
         if(ssN != null)
         {
            try
            {
               side = p[ssN];
            }
            catch(_es:Error)
            {
            }
         }
         if(idN != null)
         {
            try
            {
               p[idN] = down;
            }
            catch(_ei:Error)
            {
            }
         }
         if(down)
         {
            if(enterN != null)
            {
               try
               {
                  p[enterN](side);
               }
               catch(_ec:Error)
               {
                  IxLog.push("[anim] crouch enter err: " + _ec.message);
               }
            }
         }
         else if(standN != null)
         {
            try
            {
               p[standN](side);
            }
            catch(_ex:Error)
            {
               IxLog.push("[anim] crouch stand err: " + _ex.message);
            }
         }
         try
         {
            cb = new ByteArray();
            cb.writeByte(down ? 1 : 0);
            IxNet.sendPacket(4,9,cb);
         }
         catch(_ep:Error)
         {
         }
         IxLog.push("[anim] crouch " + (down ? "ENTER crouch(side)" : "STAND animation_course(side)") + " enterTok=" + (enterN != null ? "OK" : "null") + " standTok=" + (standN != null ? "OK" : "null"));
      }
      
      private static function triggerWalk(param1:Boolean) : void
      {
         var p:Object = null;
         var name:String = null;
         var direction:Boolean = param1;
         p = IxKeys.player();
         name = IxKeys.name("animation_course");
         if(p == null || name == null)
         {
            IxLog.push("[anim] triggerWalk FAIL: player=" + (p != null) + " key=" + name);
            return;
         }
         try
         {
            p[name](direction);
         }
         catch(e:Error)
         {
            IxLog.push("[anim] triggerWalk err: " + e.message);
         }
      }
      
      private static function triggerCrouch(param1:Boolean) : void
      {
         var p:Object = null;
         var methodName:String = null;
         var sideName:String = null;
         var cb:ByteArray = null;
         var exit:Boolean = param1;
         p = IxKeys.player();
         methodName = IxKeys.name(exit ? "crouch2" : "crouch");
         sideName = IxKeys.name("static_side");
         if(p == null || methodName == null)
         {
            IxLog.push("[anim] triggerCrouch FAIL: player=" + (p != null) + " method=" + methodName + " sideKey=" + sideName);
            return;
         }
         try
         {
            cb = new ByteArray();
            cb.writeByte(exit ? 0 : 1);
            IxNet.sendPacket(4,9,cb);
         }
         catch(e:Error)
         {
            IxLog.push("[anim] triggerCrouch(4,9) err(" + (exit ? "exit" : "enter") + "): " + e.message);
         }
      }
      
      private static function forceAnimIdle() : void
      {
         var _loc1_:Object = null;
         var _loc2_:String = null;
         var _loc3_:String = null;
         var _loc4_:String = null;
         releaseAllKeys();
         _loc1_ = IxKeys.player();
         if(_loc1_ == null)
         {
            return;
         }
         _loc2_ = IxKeys.name("MovingRight");
         _loc3_ = IxKeys.name("MovingLeft");
         _loc4_ = IxKeys.name("is_down");
         if(_loc2_ != null)
         {
            try
            {
               _loc1_[_loc2_] = false;
            }
            catch(e1:Error)
            {
            }
         }
         if(_loc3_ != null)
         {
            try
            {
               _loc1_[_loc3_] = false;
            }
            catch(e2:Error)
            {
            }
         }
         if(_loc4_ != null)
         {
            try
            {
               _loc1_[_loc4_] = false;
            }
            catch(e3:Error)
            {
            }
         }
      }
      
      private static function discoverFieldsInit(param1:*) : void
      {
         var desc:XML = null;
         var v:XML = null;
         var lp:* = param1;
         if(_discInitDone)
         {
            return;
         }
         _discInitDone = true;
         if(lp == null)
         {
            IxLog.push("[discover] init skipped: player is null");
            return;
         }
         findAnimMethods(lp);
         if(_isJumpFieldName != null)
         {
            _discIsJumpField = _isJumpFieldName;
         }
         if(_movingRightName != null)
         {
            _discMovingRight = _movingRightName;
         }
         if(_movingLeftName != null)
         {
            _discMovingLeft = _movingLeftName;
         }
         if(_isDownName != null)
         {
            _discIsDown = _isDownName;
         }
         if(_staticSideName != null)
         {
            _discStaticSide = _staticSideName;
         }
         _discBoolFields = [];
         try
         {
            desc = describeType(lp);
            for each(v in desc..variable)
            {
               if(String(v.@type) == "Boolean")
               {
                  _discBoolFields.push(String(v.@name));
               }
            }
         }
         catch(ed:Error)
         {
            IxLog.push("[discover] describeType error: " + ed.message);
         }
         IxLog.push("[discover] INIT via probes: IJF=" + (_discIsJumpField != null ? "OK" : "FAIL") + " MR=" + (_discMovingRight != null ? "OK" : "FAIL") + " ML=" + (_discMovingLeft != null ? "OK" : "FAIL") + " ID=" + (_discIsDown != null ? "OK" : "FAIL") + " SS=" + (_discStaticSide != null ? "OK" : "FAIL"));
      }
      
      private static function discoverFieldsCorrelate(param1:*, param2:Number, param3:Number) : void
      {
         var goingRight:Boolean = false;
         var f:String = null;
         var val:Boolean = false;
         var bestMR:String = null;
         var bestMRS:int = 0;
         var fr:String = null;
         var sR:int = 0;
         var bestML:String = null;
         var bestMLS:int = 0;
         var fl:String = null;
         var sL:int = 0;
         var targetObj:* = param1;
         var vx:Number = param2;
         var vy:Number = param3;
         if(_discCorrDone || _discBoolFields == null)
         {
            return;
         }
         if(Math.abs(vx) < 15)
         {
            return;
         }
         var _loc6_:int = int(_discCorrFrames + 1);
         _discCorrFrames = _loc6_;
         goingRight = vx > 15;
         for each(f in _discBoolFields)
         {
            if(f != _discIsJumpField)
            {
               val = false;
               try
               {
                  val = Boolean(targetObj[f]);
               }
               catch(e:Error)
               {
                  continue;
               }
               if(goingRight && val)
               {
                  _corrTrueRight[f] = int(_corrTrueRight[f] || 0) + 1;
               }
               else if(!goingRight && val)
               {
                  _corrTrueLeft[f] = int(_corrTrueLeft[f] || 0) + 1;
               }
            }
         }
         if(_discCorrFrames >= 10)
         {
            if(_discMovingRight == null)
            {
               bestMR = null;
               bestMRS = 0;
               for each(fr in _discBoolFields)
               {
                  if(!(fr == _discIsJumpField || fr == _discMovingLeft))
                  {
                     sR = int(_corrTrueRight[fr] || 0) - int(_corrTrueLeft[fr] || 0);
                     if(sR > bestMRS)
                     {
                        bestMRS = sR;
                        bestMR = fr;
                     }
                  }
               }
               if(bestMR != null && bestMRS >= 3)
               {
                  setDiscField("MovingRight",bestMR);
                  IxLog.push("[discover] MovingRight FOUND via correlation (score=" + bestMRS + ")");
               }
            }
            if(_discMovingLeft == null)
            {
               bestML = null;
               bestMLS = 0;
               for each(fl in _discBoolFields)
               {
                  if(!(fl == _discIsJumpField || fl == _discMovingRight))
                  {
                     sL = int(_corrTrueLeft[fl] || 0) - int(_corrTrueRight[fl] || 0);
                     if(sL > bestMLS)
                     {
                        bestMLS = sL;
                        bestML = fl;
                     }
                  }
               }
               if(bestML != null && bestMLS >= 3)
               {
                  setDiscField("MovingLeft",bestML);
                  IxLog.push("[discover] MovingLeft FOUND via correlation (score=" + bestMLS + ")");
               }
            }
            if(_discCorrFrames >= 30)
            {
               _discCorrDone = true;
               IxLog.push("[discover] CORR DONE: MR=" + (_discMovingRight != null ? "OK" : "FAIL") + " ML=" + (_discMovingLeft != null ? "OK" : "FAIL"));
            }
         }
      }
      
      private static function setDiscField(param1:String, param2:String) : void
      {
         if(param1 == "is_jump_field")
         {
            _discIsJumpField = param2;
         }
         else if(param1 == "MovingRight")
         {
            _discMovingRight = param2;
         }
         else if(param1 == "MovingLeft")
         {
            _discMovingLeft = param2;
         }
         else if(param1 == "is_down")
         {
            _discIsDown = param2;
         }
         else if(param1 == "static_side")
         {
            _discStaticSide = param2;
         }
      }
      
      private static function fieldName(param1:String) : String
      {
         var _loc2_:String = null;
         var _loc3_:String = null;
         _loc2_ = null;
         if(param1 == "is_jump_field")
         {
            if(_isJumpFieldName != null)
            {
               return _isJumpFieldName;
            }
            _loc2_ = _discIsJumpField;
         }
         else if(param1 == "MovingRight")
         {
            if(_movingRightName != null)
            {
               return _movingRightName;
            }
            _loc2_ = _discMovingRight;
         }
         else if(param1 == "MovingLeft")
         {
            if(_movingLeftName != null)
            {
               return _movingLeftName;
            }
            _loc2_ = _discMovingLeft;
         }
         else if(param1 == "is_down")
         {
            if(_isDownName != null)
            {
               return _isDownName;
            }
            _loc2_ = _discIsDown;
         }
         else if(param1 == "static_side")
         {
            if(_staticSideName != null)
            {
               return _staticSideName;
            }
            _loc2_ = _discStaticSide;
         }
         if(_loc2_ != null)
         {
            return _loc2_;
         }
         _loc3_ = IxKeys.name(param1);
         if(_loc3_ != null && _loc3_.length > 0)
         {
            return _loc3_;
         }
         return null;
      }
      
      private static function capturePlayerFrame(param1:Object, param2:Object) : Object
      {
         var _loc3_:int = 0;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = false;
         var _loc11_:String = null;
         var _loc12_:String = null;
         var _loc13_:String = null;
         var _loc14_:String = null;
         var _loc15_:String = null;
         var _loc16_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc18_:Number = NaN;
         var _loc19_:Number = NaN;
         var _loc20_:int = 0;
         var _loc21_:uint = 0;
         var _loc22_:Number = NaN;
         var _loc23_:Number = NaN;
         var _loc24_:Number = NaN;
         var _loc25_:Number = NaN;
         var _loc26_:Number = NaN;
         var _loc27_:Number = NaN;
         var _loc28_:Boolean = false;
         var _loc29_:String = null;
         var _loc30_:String = null;
         var _loc31_:String = null;
         var _loc32_:String = null;
         var _loc33_:String = null;
         var _loc34_:String = null;
         var _loc35_:String = null;
         var _loc36_:String = null;
         var _loc37_:String = null;
         var _loc38_:Boolean = false;
         var _loc39_:String = null;
         var _loc40_:int = 0;
         var _loc41_:int = 0;
         var _loc42_:String = null;
         var _loc43_:String = null;
         var _loc44_:String = null;
         var _loc45_:String = null;
         var _loc46_:Number = NaN;
         var _loc47_:Boolean = false;
         var _loc48_:int = 0;
         var _loc49_:Boolean = false;
         var _loc50_:Number = NaN;
         var _loc51_:Number = NaN;
         var _loc52_:Boolean = false;
         var _loc53_:Object = null;
         var _loc54_:Object = null;
         var _loc55_:String = null;
         var _loc56_:String = null;
         var _loc57_:String = null;
         var _loc58_:String = null;
         var _loc59_:Object = null;
         var _loc60_:Object = null;
         var _loc61_:Number = NaN;
         var _loc62_:Number = NaN;
         var _loc63_:Number = NaN;
         var _loc64_:Number = NaN;
         var _loc65_:Object = null;
         var _loc66_:Object = null;
         var _loc67_:Object = null;
         var _loc68_:Object = null;
         var _loc69_:Object = null;
         var _loc70_:int = 0;
         var _loc71_:Number = NaN;
         var _loc72_:Number = NaN;
         var _loc73_:Number = NaN;
         var _loc74_:Number = NaN;
         if(param1 == null)
         {
            return null;
         }
         try
         {
            if(Boolean(param1[IxKeys.name("Mort")]))
            {
               param2.hasPrev = false;
               return null;
            }
         }
         catch(_edm:Error)
         {
         }
         _loc3_ = getTimer() - int(param2.startMs);
         _loc4_ = 0;
         _loc5_ = 0;
         try
         {
            _loc4_ = Number(param1["x"]);
            _loc5_ = Number(param1["y"]);
         }
         catch(_exy:Error)
         {
         }
         _loc6_ = false;
         _loc7_ = false;
         _loc8_ = false;
         _loc9_ = false;
         _loc10_ = true;
         _loc11_ = fieldName("is_jump_field");
         _loc12_ = fieldName("MovingRight");
         _loc13_ = fieldName("MovingLeft");
         _loc14_ = fieldName("is_down");
         _loc15_ = fieldName("static_side");
         if(_loc11_ != null)
         {
            try
            {
               _loc6_ = Boolean(param1[_loc11_]);
            }
            catch(_e1:Error)
            {
            }
         }
         if(_loc12_ != null)
         {
            try
            {
               _loc8_ = Boolean(param1[_loc12_]);
            }
            catch(_e2:Error)
            {
            }
         }
         if(_loc13_ != null)
         {
            try
            {
               _loc9_ = Boolean(param1[_loc13_]);
            }
            catch(_e3:Error)
            {
            }
         }
         if(_loc14_ != null)
         {
            try
            {
               _loc7_ = Boolean(param1[_loc14_]);
            }
            catch(_e4:Error)
            {
            }
         }
         if(_loc15_ != null)
         {
            try
            {
               _loc10_ = Boolean(param1[_loc15_]);
            }
            catch(_e5:Error)
            {
            }
         }
         _loc16_ = 0;
         _loc17_ = 0;
         _loc18_ = 0;
         _loc19_ = 0;
         _loc20_ = 0;
         _loc21_ = 0;
         _loc22_ = 0;
         _loc23_ = 0;
         _loc24_ = 0;
         _loc25_ = 0;
         _loc26_ = 0;
         _loc27_ = 0;
         _loc28_ = false;
         _loc29_ = IxKeys.name("body");
         _loc30_ = IxKeys.name("velocity");
         _loc31_ = IxKeys.name("position");
         _loc32_ = IxKeys.name("Vec2_x");
         _loc33_ = IxKeys.name("Vec2_y");
         _loc34_ = IxKeys.name("jumpFrameCount");
         _loc35_ = IxKeys.name("bodyFlags");
         _loc36_ = IxKeys.name("angularVel");
         _loc37_ = IxKeys.name("arbiterList");
         if(_loc29_ != null && _loc30_ != null && _loc32_ != null && _loc33_ != null)
         {
            try
            {
               _loc53_ = param1[_loc29_];
               if(_loc53_ != null)
               {
                  _loc54_ = _loc53_[_loc30_];
                  if(_loc54_ != null)
                  {
                     _loc16_ = Number(_loc54_[_loc32_]);
                     _loc17_ = Number(_loc54_[_loc33_]);
                  }
                  if(_loc31_ != null)
                  {
                     try
                     {
                        _loc59_ = _loc53_[_loc31_];
                        if(_loc59_ != null)
                        {
                           try
                           {
                              _loc60_ = _loc59_["position"];
                              if(_loc60_ != null)
                              {
                                 _loc61_ = Number(_loc60_[_loc32_]);
                                 _loc62_ = Number(_loc60_[_loc33_]);
                                 if(_loc61_ != 0 || _loc62_ != 0)
                                 {
                                    _loc18_ = _loc61_;
                                    _loc19_ = _loc62_;
                                 }
                              }
                           }
                           catch(_ea:Error)
                           {
                           }
                           if(_loc18_ == 0 && _loc19_ == 0)
                           {
                              try
                              {
                                 _loc63_ = Number(_loc59_[_loc32_]);
                                 _loc64_ = Number(_loc59_[_loc33_]);
                                 if(_loc63_ != 0 || _loc64_ != 0)
                                 {
                                    _loc18_ = _loc63_;
                                    _loc19_ = _loc64_;
                                 }
                              }
                              catch(_eb:Error)
                              {
                              }
                           }
                        }
                     }
                     catch(_ep:Error)
                     {
                     }
                  }
                  if(_loc35_ != null)
                  {
                     try
                     {
                        _loc21_ = uint(_loc53_[_loc35_]);
                     }
                     catch(_ebf:Error)
                     {
                     }
                  }
                  if(_loc36_ != null)
                  {
                     try
                     {
                        _loc22_ = Number(_loc53_[_loc36_]);
                     }
                     catch(_eav:Error)
                     {
                     }
                  }
                  _loc55_ = IxKeys.name("bodyForceAccum");
                  if(_loc55_ != null)
                  {
                     try
                     {
                        _loc65_ = _loc53_[_loc55_];
                        if(_loc65_ != null)
                        {
                           _loc23_ = Number(_loc65_[_loc32_]);
                           _loc24_ = Number(_loc65_[_loc33_]);
                        }
                     }
                     catch(_efa:Error)
                     {
                     }
                  }
                  _loc56_ = IxKeys.name("bodySweep");
                  _loc57_ = IxKeys.name("sweepC");
                  _loc58_ = IxKeys.name("sweepA");
                  if(_loc56_ != null)
                  {
                     try
                     {
                        _loc66_ = _loc53_[_loc56_];
                        if(_loc66_ != null)
                        {
                           if(_loc57_ != null)
                           {
                              try
                              {
                                 _loc67_ = _loc66_[_loc57_];
                                 if(_loc67_ != null)
                                 {
                                    _loc25_ = Number(_loc67_[_loc32_]);
                                    _loc26_ = Number(_loc67_[_loc33_]);
                                 }
                              }
                              catch(_esc:Error)
                              {
                              }
                           }
                           if(_loc58_ != null)
                           {
                              try
                              {
                                 _loc27_ = Number(_loc66_[_loc58_]);
                              }
                              catch(_esa:Error)
                              {
                              }
                           }
                        }
                     }
                     catch(_esw:Error)
                     {
                     }
                  }
                  if(_loc37_ != null)
                  {
                     try
                     {
                        _loc28_ = _loc53_[_loc37_] != null;
                     }
                     catch(_eal:Error)
                     {
                     }
                  }
               }
            }
            catch(_ebv:Error)
            {
            }
         }
         if(_loc34_ != null)
         {
            try
            {
               _loc20_ = int(param1[_loc34_]);
            }
            catch(_ejf:Error)
            {
            }
         }
         _loc38_ = false;
         _loc39_ = IxKeys.name("climbMode");
         if(_loc39_ != null)
         {
            try
            {
               _loc38_ = Boolean(param1[_loc39_]);
            }
            catch(_ecm:Error)
            {
            }
         }
         _loc40_ = -1;
         _loc41_ = -1;
         _loc42_ = IxKeys.name("pose_holder");
         _loc43_ = IxKeys.name("pose_layers");
         _loc44_ = IxKeys.name("pose_frame");
         _loc45_ = IxKeys.name("pose_frameCount");
         if(_loc42_ != null && _loc43_ != null && _loc44_ != null)
         {
            try
            {
               _loc68_ = param1[_loc42_][_loc43_];
               if(_loc68_ != null && _loc68_.length > 0)
               {
                  _loc69_ = _loc68_[0];
                  if(_loc69_ != null)
                  {
                     _loc40_ = int(_loc69_[_loc44_]);
                     if(_loc45_ != null)
                     {
                        _loc41_ = int(_loc69_[_loc45_]);
                     }
                  }
               }
            }
            catch(_epf:Error)
            {
            }
         }
         _loc46_ = 1;
         try
         {
            _loc46_ = Number(param1["scaleX"]);
         }
         catch(_esx:Error)
         {
         }
         _loc47_ = false;
         _loc48_ = 0;
         _loc49_ = false;
         _loc50_ = 0;
         _loc51_ = 0;
         if(param2.hasPrev === true)
         {
            _loc70_ = _loc3_ - int(param2.prevT);
            if(_loc70_ <= 0)
            {
               _loc70_ = 16;
            }
            _loc48_ = _loc70_;
            if(_loc70_ > 500)
            {
               _loc47_ = true;
            }
            _loc71_ = _loc4_ - Number(param2.prevX);
            _loc72_ = _loc5_ - Number(param2.prevY);
            if(!_loc47_ && (_loc72_ < -50 || _loc72_ > 60 || Math.abs(_loc71_) > 60))
            {
               _loc49_ = true;
            }
            _loc73_ = _loc71_ * 1000 / _loc70_;
            _loc74_ = _loc72_ * 1000 / _loc70_;
            _loc50_ = Number(param2.smoothVx) * 0.5 + _loc73_ * 0.5;
            _loc51_ = Number(param2.smoothVy) * 0.5 + _loc74_ * 0.5;
         }
         param2.hasPrev = true;
         param2.prevT = _loc3_;
         param2.prevX = _loc4_;
         param2.prevY = _loc5_;
         param2.smoothVx = _loc50_;
         param2.smoothVy = _loc51_;
         _loc52_ = _loc20_ == 5 && _loc17_ > -0.1 && _loc17_ < 3.5 || _loc28_;
         return {
            "gap":_loc47_,
            "gapDt":_loc48_,
            "t":_loc3_,
            "x":_loc4_,
            "y":_loc5_,
            "vx":_loc50_,
            "vy":_loc51_,
            "isJump":_loc6_,
            "isDown":_loc7_,
            "movingRight":_loc8_,
            "movingLeft":_loc9_,
            "staticSide":_loc10_,
            "isOnGround":_loc52_,
            "animFrame":1,
            "scaleX":_loc46_,
            "poseFrame":_loc40_,
            "poseFC":_loc41_,
            "keyR":null,
            "keyL":null,
            "keyU":null,
            "keyD":null,
            "bvx":_loc16_,
            "bvy":_loc17_,
            "airFrames":_loc20_,
            "impulse":_loc49_,
            "bodyFlags":_loc21_,
            "bpx":_loc18_,
            "bpy":_loc19_,
            "angVel":_loc22_,
            "isInContact":_loc28_,
            "bfax":_loc23_,
            "bfay":_loc24_,
            "climbMode":_loc38_,
            "scx":_loc25_,
            "scy":_loc26_,
            "sa":_loc27_
         };
      }
      
      private static function mapCodeFromField(param1:String) : int
      {
         var _loc2_:* = undefined;
         var _loc3_:String = null;
         var _loc4_:int = 0;
         if(param1 == null)
         {
            return -1;
         }
         try
         {
            _loc2_ = IxKeys.root()[param1];
            if(_loc2_ == null)
            {
               return -1;
            }
            _loc3_ = String(_loc2_);
            if(_loc3_.length == 0)
            {
               return -1;
            }
            if(_loc3_.charAt(0) == "@")
            {
               _loc3_ = _loc3_.substr(1);
            }
            if(_loc3_.length == 0)
            {
               return -1;
            }
            _loc4_ = int(_loc3_);
            if(_loc4_ != 0 && String(_loc4_) == _loc3_)
            {
               return _loc4_;
            }
         }
         catch(e:Error)
         {
         }
         return -1;
      }
      
      private static function discoverMapCodeField() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:XML = null;
         var _loc3_:XML = null;
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc6_:String = null;
         _loc1_ = IxKeys.root();
         if(_loc1_ == null)
         {
            return;
         }
         try
         {
            _loc2_ = describeType(_loc1_);
            for each(_loc3_ in _loc2_..variable)
            {
               if(String(_loc3_.@type) == "String")
               {
                  _loc4_ = String(_loc3_.@name);
                  try
                  {
                     _loc5_ = String(_loc1_[_loc4_]);
                     if(_loc5_ != null && _loc5_.length >= 2 && _loc5_.charAt(0) == "@")
                     {
                        _loc6_ = _loc5_.substr(1);
                        if(int(_loc6_) != 0 && String(int(_loc6_)) == _loc6_)
                        {
                           _mapCodeField = _loc4_;
                           IxLog.push("[multirec] map_code field discovered (holds " + _loc5_ + ")");
                           return;
                        }
                     }
                  }
                  catch(_ef:Error)
                  {
                     continue;
                  }
               }
            }
         }
         catch(e:Error)
         {
         }
      }
      
      private static function readMapCode() : int
      {
         var _loc1_:int = 0;
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         _loc1_ = mapCodeFromField(IxKeys.name("map_code"));
         if(_loc1_ != -1)
         {
            return _loc1_;
         }
         if(_mapCodeField != null)
         {
            _loc1_ = mapCodeFromField(_mapCodeField);
            if(_loc1_ != -1)
            {
               return _loc1_;
            }
         }
         if(_mapCodeField == null && _mapCodeSearchTick++ % 30 == 0)
         {
            discoverMapCodeField();
            if(_mapCodeField != null)
            {
               _loc1_ = mapCodeFromField(_mapCodeField);
               if(_loc1_ != -1)
               {
                  return _loc1_;
               }
            }
         }
         if(mapCode != 0)
         {
            return mapCode;
         }
         try
         {
            _loc2_ = IxKeys.hole();
            if(_loc2_ != null)
            {
               _loc3_ = int(Number(_loc2_[1]));
               _loc4_ = int(Number(_loc2_[2]));
               if(_loc3_ != 0 || _loc4_ != 0)
               {
                  return _loc3_ * 10000 + _loc4_;
               }
            }
         }
         catch(eh:Error)
         {
         }
         return -1;
      }
      
      private static function readMapSpawn() : void
      {
         var c:Class = null;
         var desc:Object = null;
         var flagN:String = null;
         var spN:String = null;
         var hasSpawn:Boolean = false;
         var ptp:Object = null;
         var lp0:Object = null;
         _multiSpawnX = NaN;
         _multiSpawnY = NaN;
         try
         {
            c = IxKeys.clazz("CheeHoleC");
            if(c != null)
            {
               desc = c[IxKeys.name("CheeHole1")][IxKeys.name("Hole2")];
               if(desc != null)
               {
                  flagN = IxKeys.name("spawn_flag");
                  spN = IxKeys.name("spawn_point");
                  hasSpawn = true;
                  if(flagN != null)
                  {
                     try
                     {
                        hasSpawn = Boolean(desc[flagN]);
                     }
                     catch(_ef:Error)
                     {
                        hasSpawn = true;
                     }
                  }
                  if(hasSpawn && spN != null)
                  {
                     ptp = desc[spN];
                     if(ptp != null)
                     {
                        _multiSpawnX = Number(ptp.x);
                        _multiSpawnY = Number(ptp.y);
                     }
                  }
               }
            }
         }
         catch(e:Error)
         {
         }
         if(isNaN(_multiSpawnX) || _multiSpawnX == 0 && _multiSpawnY == 0)
         {
            try
            {
               lp0 = IxKeys.player();
               if(lp0 != null)
               {
                  _multiSpawnX = Number(lp0["x"]);
                  _multiSpawnY = Number(lp0["y"]);
               }
            }
            catch(e2:Error)
            {
            }
         }
         IxLog.push("[multirec] map spawn = (" + int(_multiSpawnX) + "," + int(_multiSpawnY) + ")");
      }
      
      private static function computeRoundKey() : String
      {
         var _loc1_:Number = NaN;
         var _loc2_:int = 0;
         _loc1_ = IxKeys.roundStamp();
         if(!isNaN(_loc1_) && _loc1_ > 0 && _loc1_ < 2000000000)
         {
            return "t" + int(_loc1_);
         }
         _loc2_ = readMapCode();
         if(_loc2_ != -1)
         {
            return "m" + _loc2_;
         }
         return "";
      }
      
      private static function pad2(param1:int) : String
      {
         return (param1 < 10 ? "0" : "") + param1;
      }
      
      private static function makeWinTs(param1:int) : String
      {
         var _loc2_:Date = null;
         _loc2_ = new Date();
         return pad2(_loc2_.month + 1) + pad2(_loc2_.date) + "-" + pad2(_loc2_.hours) + pad2(_loc2_.minutes) + pad2(_loc2_.seconds) + "-" + param1;
      }
      
      public static function toggleAutoRecordAll() : void
      {
         autoRecordAll = !autoRecordAll;
         if(autoRecordAll)
         {
            _multiHasData = false;
            _multiImmortalWarned = false;
            _multiMapWins = [];
            _multiExportedCount = 0;
            _expQueue = [];
            _expRec = null;
            _expFrames = null;
            _expChunks = null;
            _expIdx = 0;
            _multiMapCode = readMapCode();
            _multiMapKey = _multiMapCode != -1 ? "m" + _multiMapCode : "";
            _winOrder = 0;
            startRun();
            _multiRoundKey = computeRoundKey();
            adminMessage("Auto Record-All: ON — recording now; new rounds re-snapshot spawned players");
            IxLog.push("[multirec] armed + recording (map=" + _multiMapCode + " roundKey=" + _multiRoundKey + ")");
         }
         else
         {
            _expQueue = [];
            _expRec = null;
            _expFrames = null;
            _expChunks = null;
            _expIdx = 0;
            if(_multiMapWins != null && _multiMapWins.length > 0)
            {
               try
               {
                  exportMap(true);
               }
               catch(e:Error)
               {
               }
            }
            _multiRec = null;
            _multiHasData = false;
            _multiMapWins = null;
            _multiMapKey = "";
            _multiExportedCount = 0;
            adminMessage("Auto Record-All: OFF");
            IxLog.push("[multirec] disarmed");
         }
      }
      
      private static function startRun() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:int = 0;
         var _loc3_:String = null;
         var _loc4_:* = undefined;
         var _loc5_:String = null;
         var _loc6_:String = null;
         _multiRec = {};
         _multiRecStartMs = getTimer();
         readMapSpawn();
         _loc1_ = null;
         try
         {
            _loc1_ = IxKeys.root()[IxKeys.name("ListeJoueur")];
         }
         catch(e:Error)
         {
         }
         _loc2_ = 0;
         if(_loc1_ != null)
         {
            for(_loc3_ in _loc1_)
            {
               _loc4_ = _loc1_[_loc3_];
               if(_loc4_ != null)
               {
                  _loc5_ = _loc3_;
                  try
                  {
                     _loc6_ = String(_loc4_[IxKeys.name("GameName")]);
                     if(_loc6_ != null && _loc6_.length > 0)
                     {
                        _loc5_ = _loc6_;
                     }
                  }
                  catch(eg:Error)
                  {
                  }
                  _multiRec[_loc3_] = {
                     "frames":[],
                     "base":{
                        "startMs":_multiRecStartMs,
                        "hasPrev":false
                     },
                     "name":_loc5_,
                     "id":_loc3_,
                     "done":false,
                     "spawnMs":_multiRecStartMs,
                     "wasDead":false,
                     "gotCheese":false,
                     "minHoleD2":Number.MAX_VALUE,
                     "recording":false
                  };
                  _loc2_++;
               }
            }
         }
         IxLog.push("[multirec] run start: map=" + _multiMapCode + " players=" + _loc2_ + " (spawn-anchored)");
      }
      
      private static function runMultiRecUpdate() : void
      {
         var newWin:Boolean;
         var mc:int = 0;
         var rk:String = null;
         var hole:Object = null;
         var holeHx:Number = NaN;
         var holeHy:Number = NaN;
         var chx:Number = NaN;
         var chy:Number = NaN;
         var list:* = undefined;
         var mortN:String = null;
         var key:String = null;
         var tpzRaw:Number = NaN;
         var chObj:Object = null;
         var ent:Object = null;
         var pl:* = undefined;
         var dead:Boolean = false;
         var plx:Number = NaN;
         var ply:Number = NaN;
         var atSpawn:Boolean = false;
         var sdx:Number = NaN;
         var sdy:Number = NaN;
         var cdx:Number = NaN;
         var cdy:Number = NaN;
         var dx:Number = NaN;
         var dy:Number = NaN;
         var d2:Number = NaN;
         var fr:Object = null;
         var winMsCand:int = 0;
         var winMs:int = 0;
         var place:int = 0;
         var ts:String = null;
         var winRec:Object = null;
         if(!autoRecordAll)
         {
            return;
         }
         if(isReplaying)
         {
            return;
         }
         try
         {
            pumpExport();
         }
         catch(_epe:Error)
         {
         }
         if(!_multiImmortalWarned)
         {
            tpzRaw = IxKeys.roundStamp();
            if(!isNaN(tpzRaw) && tpzRaw >= 2000000000)
            {
               _multiImmortalWarned = true;
               adminMessage("Record-All: turn Immortal OFF for correct per-run timing (it overwrites the round timer).");
               IxLog.push("[multirec] WARN: roundStamp=MAX (Immortal) — per-run timing degraded");
            }
         }
         if(_multiMapWins == null)
         {
            return;
         }
         mc = readMapCode();
         if(mc != -1)
         {
            if(_multiMapCode == -1)
            {
               _multiMapCode = mc;
               _multiMapKey = "m" + mc;
               IxLog.push("[multirec] map code resolved: " + mc);
            }
            else if(mc != _multiMapCode)
            {
               _expQueue = [];
               _expRec = null;
               _expFrames = null;
               _expChunks = null;
               _expIdx = 0;
               if(_multiMapWins.length > 0)
               {
                  try
                  {
                     exportMap(true);
                  }
                  catch(ee:Error)
                  {
                  }
               }
               _multiMapCode = mc;
               _multiMapKey = "m" + mc;
               _multiMapWins = [];
               _winOrder = 0;
               _multiExportedCount = 0;
               startRun();
               _multiRoundKey = computeRoundKey();
               IxLog.push("[multirec] MAP change -> new session: " + mc);
            }
         }
         rk = computeRoundKey();
         if(rk != "" && rk != _multiRoundKey)
         {
            _multiRoundKey = rk;
            startRun();
         }
         if(_multiRec == null)
         {
            return;
         }
         var _loc3_:int = int(_multiTick + 1);
         _multiTick = _loc3_;
         hole = null;
         try
         {
            hole = IxKeys.hole();
         }
         catch(eh:Error)
         {
         }
         holeHx = NaN;
         holeHy = NaN;
         if(hole != null)
         {
            try
            {
               holeHx = Number(hole[1]);
               holeHy = Number(hole[2]);
            }
            catch(_eh2:Error)
            {
            }
         }
         chx = NaN;
         chy = NaN;
         try
         {
            chObj = IxKeys.cheese();
            if(chObj != null)
            {
               chx = Number(chObj.x);
               chy = Number(chObj.y);
            }
         }
         catch(_ech:Error)
         {
         }
         list = null;
         try
         {
            list = IxKeys.root()[IxKeys.name("ListeJoueur")];
         }
         catch(el:Error)
         {
         }
         if(list == null)
         {
            return;
         }
         mortN = IxKeys.name("Mort");
         newWin = false;
         for(key in _multiRec)
         {
            ent = _multiRec[key];
            if(ent.done !== true)
            {
               pl = list[key];
               if(pl != null)
               {
                  dead = false;
                  if(mortN != null)
                  {
                     try
                     {
                        dead = Boolean(pl[mortN]);
                     }
                     catch(_emo:Error)
                     {
                     }
                  }
                  if(dead)
                  {
                     ent.wasDead = true;
                  }
                  else
                  {
                     if(ent.wasDead === true)
                     {
                        ent.wasDead = false;
                        ent.recording = false;
                        ent.gotCheese = false;
                        ent.minHoleD2 = Number.MAX_VALUE;
                        IxLog.push("[multirec] " + ent.name + " respawned -> re-anchor at spawn");
                     }
                     if(ent.recording !== true)
                     {
                        atSpawn = true;
                        if(!isNaN(_multiSpawnX))
                        {
                           try
                           {
                              sdx = Number(pl["x"]) - _multiSpawnX;
                              sdy = Number(pl["y"]) - _multiSpawnY;
                              atSpawn = sdx * sdx + sdy * sdy < MULTI_SPAWN_R * MULTI_SPAWN_R;
                           }
                           catch(_esp:Error)
                           {
                              atSpawn = true;
                           }
                        }
                        if(!atSpawn)
                        {
                           continue;
                        }
                        ent.recording = true;
                        ent.frames = [];
                        ent.spawnMs = getTimer();
                        ent.base = {
                           "startMs":ent.spawnMs,
                           "hasPrev":false
                        };
                        ent.gotCheese = false;
                        ent.minHoleD2 = Number.MAX_VALUE;
                     }
                     plx = NaN;
                     ply = NaN;
                     try
                     {
                        plx = Number(pl["x"]);
                        ply = Number(pl["y"]);
                     }
                     catch(_epl:Error)
                     {
                     }
                     if(!isNaN(chx) && !isNaN(plx) && ent.gotCheese !== true)
                     {
                        cdx = plx - chx;
                        cdy = ply - chy;
                        if(cdx * cdx + cdy * cdy < MULTI_CHEESE_R * MULTI_CHEESE_R)
                        {
                           ent.gotCheese = true;
                           IxLog.push("[multirec] " + ent.name + " got the cheese");
                        }
                     }
                     if(ent.gotCheese === true && !isNaN(holeHx) && !isNaN(plx))
                     {
                        dx = plx - holeHx;
                        dy = ply - holeHy;
                        d2 = dx * dx + dy * dy;
                        if(d2 < ent.minHoleD2)
                        {
                           ent.minHoleD2 = d2;
                        }
                     }
                     _multiSlot = 0;
                     _multiCi = 0;
                     while(_multiCi < key.length)
                     {
                        _multiSlot += key.charCodeAt(_multiCi);
                        var _loc5_:int = int(_multiCi + 1);
                        _multiCi = _loc5_;
                     }
                     if((_multiSlot + _multiTick) % MULTI_CAP_STRIDE == 0)
                     {
                        fr = capturePlayerFrame(pl,ent.base);
                        if(fr != null)
                        {
                           ent.frames.push(fr);
                           _multiHasData = true;
                           if(ent.frames.length >= MULTI_MAX_FRAMES)
                           {
                              ent.done = true;
                              continue;
                           }
                        }
                     }
                     if(ent.gotCheese === true && ent.minHoleD2 < HOLE_HIT_R * HOLE_HIT_R && ent.frames.length > 6)
                     {
                        winMsCand = getTimer() - int(ent.spawnMs);
                        if(winMsCand >= MULTI_MIN_WIN_MS)
                        {
                           if(ent.frames.length > 0)
                           {
                              ent.frames[ent.frames.length - 1].hitHole = true;
                           }
                           winMs = winMsCand;
                           place = ++_winOrder;
                           ts = makeWinTs(place);
                           winRec = {
                              "id":ent.id,
                              "name":ent.name,
                              "winMs":winMs,
                              "place":place,
                              "ts":ts,
                              "frameCount":ent.frames.length,
                              "frames":ent.frames
                           };
                           _multiMapWins.push(winRec);
                           _expQueue.push(winRec);
                           _multiExportedCount = _multiMapWins.length;
                           ent.done = true;
                           newWin = true;
                           IxLog.push("[multirec] " + ent.name + " WON place=" + place + " t=" + (winMs / 1000).toFixed(1) + "s ts=" + ts);
                        }
                     }
                  }
               }
            }
         }
      }
      
      private static function pumpExport() : void
      {
         var end:int = 0;
         var mice:int = 0;
         var framesJson:String = null;
         var recJson:String = null;
         var payloadJson:String = null;
         var req:URLRequest = null;
         var loader:URLLoader = null;
         var nm:String = null;
         var nfr:int = 0;
         var l:* = undefined;
         var kk:String = null;
         if(_expRec == null)
         {
            if(_expQueue == null || _expQueue.length == 0)
            {
               return;
            }
            _expRec = _expQueue.shift();
            _expFrames = _expRec.frames as Array;
            if(_expFrames == null)
            {
               _expRec = null;
               return;
            }
            _expIdx = 0;
            _expChunks = [];
         }
         end = _expIdx + EXP_FRAMES_PER_TICK;
         if(end > _expFrames.length)
         {
            end = int(_expFrames.length);
         }
         while(_expIdx < end)
         {
            _expChunks.push(toJson(_expFrames[_expIdx]));
            var _loc3_:int = int(_expIdx + 1);
            _expIdx = _loc3_;
         }
         if(_expIdx < _expFrames.length)
         {
            return;
         }
         try
         {
            mice = 0;
            try
            {
               l = IxKeys.root()[IxKeys.name("ListeJoueur")];
               if(l != null)
               {
                  for(kk in l)
                  {
                     mice++;
                  }
               }
            }
            catch(_em:Error)
            {
            }
            framesJson = "[" + _expChunks.join(",") + "]";
            recJson = "{\"id\":" + toJson(_expRec.id) + ",\"name\":" + toJson(_expRec.name) + ",\"winMs\":" + int(_expRec.winMs) + ",\"place\":" + int(_expRec.place) + ",\"ts\":" + toJson(_expRec.ts) + ",\"frameCount\":" + _expFrames.length + ",\"frames\":" + framesJson + "}";
            payloadJson = "{\"mapCode\":" + _multiMapCode + ",\"roundCode\":" + roundCode + ",\"miceCount\":" + mice + ",\"mapXml\":\"\",\"winnersOnly\":true,\"players\":[" + recJson + "]}";
            req = new URLRequest("http://127.0.0.1:8801/map_export");
            req.method = URLRequestMethod.POST;
            req.data = payloadJson;
            req.contentType = "application/json";
            loader = new URLLoader();
            nm = String(_expRec.name);
            nfr = int(_expFrames.length);
            loader.addEventListener(Event.COMPLETE,function(param1:Event):void
            {
               IxLog.push("[multirec] sent " + nm + " (" + nfr + " frames)");
            });
            loader.addEventListener(IOErrorEvent.IO_ERROR,function(param1:IOErrorEvent):void
            {
               IxLog.push("[multirec] send IO err " + nm + ": " + param1.text);
            });
            loader.load(req);
         }
         catch(_ep:Error)
         {
            IxLog.push("[multirec] pump send err: " + _ep.message);
         }
         _expRec = null;
         _expFrames = null;
         _expChunks = null;
         _expIdx = 0;
      }
      
      private static function exportMap(param1:Boolean = false) : void
      {
         var startIdx:int = 0;
         var batch:Array = null;
         var mice:int = 0;
         var mc:int = 0;
         var nrec:int = 0;
         var payload:Object = null;
         var jsonStr:String = null;
         var l:* = undefined;
         var k2:String = null;
         var req:URLRequest = null;
         var loader:URLLoader = null;
         var fullResend:Boolean = param1;
         if(_multiMapWins == null || _multiMapWins.length == 0)
         {
            IxLog.push("[multirec] export skipped: no wins for this map");
            return;
         }
         startIdx = fullResend ? 0 : _multiExportedCount;
         if(startIdx < 0)
         {
            startIdx = 0;
         }
         if(startIdx >= _multiMapWins.length)
         {
            IxLog.push("[multirec] export: nothing new (" + _multiMapWins.length + " already sent)");
            return;
         }
         batch = _multiMapWins.slice(startIdx);
         _multiExportedCount = _multiMapWins.length;
         _multiLastExportMs = getTimer();
         mice = 0;
         try
         {
            l = IxKeys.root()[IxKeys.name("ListeJoueur")];
            if(l != null)
            {
               for(k2 in l)
               {
                  mice++;
               }
            }
         }
         catch(e:Error)
         {
         }
         mc = _multiMapCode;
         nrec = int(batch.length);
         payload = {
            "mapCode":mc,
            "roundCode":roundCode,
            "miceCount":mice,
            "mapXml":"",
            "winnersOnly":true,
            "players":batch
         };
         jsonStr = toJson(payload);
         try
         {
            req = new URLRequest("http://127.0.0.1:8801/map_export");
            req.method = URLRequestMethod.POST;
            req.data = jsonStr;
            req.contentType = "application/json";
            loader = new URLLoader();
            loader.addEventListener(Event.COMPLETE,function(param1:Event):void
            {
               IxLog.push("[multirec] export OK map=" + mc + " records=" + nrec);
            });
            loader.addEventListener(IOErrorEvent.IO_ERROR,function(param1:IOErrorEvent):void
            {
               IxLog.push("[multirec] export IO err map=" + mc + ": " + param1.text);
            });
            loader.load(req);
            IxLog.push("[multirec] exporting map=" + mc + " records=" + nrec + " bytes=" + jsonStr.length);
         }
         catch(e:Error)
         {
            IxLog.push("[multirec] export err: " + e.message);
         }
      }
      
      public static function exportMyWin() : void
      {
         var mc:int = 0;
         var nm:String = null;
         var winMs:int = 0;
         var ts:String = null;
         var mice:int = 0;
         var rec:Object = null;
         var payload:Object = null;
         var jsonStr:String = null;
         var l:* = undefined;
         var k:String = null;
         var req:URLRequest = null;
         var loader:URLLoader = null;
         if(recordedPath == null || recordedPath.length < 6)
         {
            adminMessage("Nothing to export — record yourself first (Recorder tab), then win, then Export My Win.");
            return;
         }
         mc = readMapCode();
         nm = null;
         try
         {
            nm = IxKeys.playerName();
         }
         catch(_en:Error)
         {
         }
         if(nm == null || nm == "")
         {
            nm = "me";
         }
         winMs = 0;
         try
         {
            winMs = int(recordedPath[recordedPath.length - 1].t);
         }
         catch(_ew:Error)
         {
         }
         ts = makeWinTs(1);
         mice = 0;
         try
         {
            l = IxKeys.root()[IxKeys.name("ListeJoueur")];
            if(l != null)
            {
               for(k in l)
               {
                  mice++;
               }
            }
         }
         catch(_em:Error)
         {
         }
         rec = {
            "id":nm,
            "name":nm,
            "winMs":winMs,
            "place":1,
            "ts":ts,
            "frameCount":recordedPath.length,
            "frames":recordedPath
         };
         payload = {
            "mapCode":mc,
            "roundCode":roundCode,
            "miceCount":mice,
            "mapXml":"",
            "winnersOnly":true,
            "players":[rec]
         };
         jsonStr = toJson(payload);
         try
         {
            req = new URLRequest("http://127.0.0.1:8801/map_export");
            req.method = URLRequestMethod.POST;
            req.data = jsonStr;
            req.contentType = "application/json";
            loader = new URLLoader();
            loader.addEventListener(Event.COMPLETE,function(param1:Event):void
            {
               IxLog.push("[myrec] exported my win map=" + mc + " name=" + nm + " t=" + (winMs / 1000).toFixed(1) + "s");
            });
            loader.addEventListener(IOErrorEvent.IO_ERROR,function(param1:IOErrorEvent):void
            {
               IxLog.push("[myrec] export IO err: " + param1.text);
            });
            loader.load(req);
            adminMessage("Exported your win to records/" + mc + " (" + nm + ", " + (winMs / 1000).toFixed(1) + "s). Record + win again to add more.");
         }
         catch(e:Error)
         {
            IxLog.push("[myrec] export err: " + e.message);
         }
      }
      
      public static function toggleClimbAssist() : Boolean
      {
         climbAssist = !climbAssist;
         _climbWasAir = false;
         IxLog.push("[climb] assist " + (climbAssist ? "ON (state-timed wall-jump)" : "OFF"));
         adminMessage("Climb assist " + (climbAssist ? "ON — hold a direction into the wall; it auto-jumps at perfect timing" : "OFF"));
         return climbAssist;
      }
      
      private static function climbTick() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = false;
         var _loc4_:Object = null;
         var _loc5_:String = null;
         if(!climbAssist || isReplaying)
         {
            return;
         }
         _loc1_ = getTimer();
         if(_loc1_ - _climbLastMs < CLIMB_MIN_GAP_MS)
         {
            return;
         }
         _loc2_ = false;
         _loc3_ = false;
         try
         {
            _loc4_ = IxKeys.player();
            _loc5_ = IxKeys.name("is_jump_field");
            if(_loc4_ != null && _loc5_ != null)
            {
               _loc2_ = Boolean(_loc4_[_loc5_]);
               _loc3_ = true;
            }
         }
         catch(_ef:Error)
         {
         }
         if(_loc3_)
         {
            if(!_loc2_)
            {
               _climbLastMs = _loc1_;
               try
               {
                  jump();
               }
               catch(_ec:Error)
               {
               }
            }
            _climbWasAir = _loc2_;
         }
         else if(_loc1_ - _climbLastMs >= CLIMB_FALLBACK_MS)
         {
            _climbLastMs = _loc1_;
            try
            {
               jump();
            }
            catch(_ec2:Error)
            {
            }
         }
      }
      
      public static function jsonParse(param1:String) : *
      {
         var s:String = param1;
         _jp = s == null ? "" : s;
         _ji = 0;
         try
         {
            jpWs();
            return jpValue();
         }
         catch(e:Error)
         {
            IxLog.push("[json] parse err @" + _ji + ": " + e.message);
            return null;
         }
      }
      
      private static function jpWs() : void
      {
         var _loc1_:String = null;
         while(_ji < _jp.length)
         {
            _loc1_ = _jp.charAt(_ji);
            if(!(_loc1_ == " " || _loc1_ == "\t" || _loc1_ == "\n" || _loc1_ == "\r"))
            {
               break;
            }
            var _loc3_:int = int(_ji + 1);
            _ji = _loc3_;
         }
      }
      
      private static function jpValue() : *
      {
         var _loc1_:String = null;
         jpWs();
         _loc1_ = _jp.charAt(_ji);
         if(_loc1_ == "{")
         {
            return jpObj();
         }
         if(_loc1_ == "[")
         {
            return jpArr();
         }
         if(_loc1_ == "\"")
         {
            return jpStr();
         }
         if(_loc1_ == "t" || _loc1_ == "f")
         {
            return jpBool();
         }
         if(_loc1_ == "n")
         {
            _ji += 4;
            return null;
         }
         return jpNum();
      }
      
      private static function jpObj() : Object
      {
         var _loc1_:Object = null;
         var _loc2_:String = null;
         var _loc3_:String = null;
         _loc1_ = {};
         var _loc5_:int = int(_ji + 1);
         _ji = _loc5_;
         jpWs();
         if(_jp.charAt(_ji) == "}")
         {
            _loc5_ = int(_ji + 1);
            _ji = _loc5_;
            return _loc1_;
         }
         do
         {
            jpWs();
            _loc2_ = jpStr();
            jpWs();
            _loc5_ = int(_ji + 1);
            _ji = _loc5_;
            _loc1_[_loc2_] = jpValue();
            jpWs();
            _loc3_ = _jp.charAt(_ji++);
         }
         while(_loc3_ != "}");
         return _loc1_;
      }
      
      private static function jpArr() : Array
      {
         var _loc1_:Array = null;
         var _loc2_:String = null;
         _loc1_ = [];
         var _loc4_:int = int(_ji + 1);
         _ji = _loc4_;
         jpWs();
         if(_jp.charAt(_ji) == "]")
         {
            _loc4_ = int(_ji + 1);
            _ji = _loc4_;
            return _loc1_;
         }
         do
         {
            _loc1_.push(jpValue());
            jpWs();
            _loc2_ = _jp.charAt(_ji++);
         }
         while(_loc2_ != "]");
         return _loc1_;
      }
      
      private static function jpStr() : String
      {
         var _loc1_:String = null;
         var _loc2_:String = null;
         var _loc3_:String = null;
         var _loc4_:String = null;
         _loc1_ = "";
         var _loc6_:int = int(_ji + 1);
         _ji = _loc6_;
         while(_ji < _jp.length)
         {
            _loc2_ = _jp.charAt(_ji++);
            if(_loc2_ == "\"")
            {
               break;
            }
            if(_loc2_ == "\\")
            {
               _loc3_ = _jp.charAt(_ji++);
               if(_loc3_ == "n")
               {
                  _loc1_ += "\n";
               }
               else if(_loc3_ == "t")
               {
                  _loc1_ += "\t";
               }
               else if(_loc3_ == "r")
               {
                  _loc1_ += "\r";
               }
               else if(_loc3_ == "b")
               {
                  _loc1_ += "\b";
               }
               else if(_loc3_ == "f")
               {
                  _loc1_ += "\f";
               }
               else if(_loc3_ == "u")
               {
                  _loc4_ = _jp.substr(_ji,4);
                  _ji += 4;
                  _loc1_ += String.fromCharCode(parseInt(_loc4_,16));
               }
               else
               {
                  _loc1_ += _loc3_;
               }
            }
            else
            {
               _loc1_ += _loc2_;
            }
         }
         return _loc1_;
      }
      
      private static function jpNum() : Number
      {
         var _loc1_:int = 0;
         var _loc2_:String = null;
         _loc1_ = _ji;
         while(_ji < _jp.length)
         {
            _loc2_ = _jp.charAt(_ji);
            if(!(_loc2_ >= "0" && _loc2_ <= "9" || _loc2_ == "-" || _loc2_ == "+" || _loc2_ == "." || _loc2_ == "e" || _loc2_ == "E"))
            {
               break;
            }
            var _loc4_:int = int(_ji + 1);
            _ji = _loc4_;
         }
         return Number(_jp.substring(_loc1_,_ji));
      }
      
      private static function jpBool() : Boolean
      {
         if(_jp.charAt(_ji) == "t")
         {
            _ji += 4;
            return true;
         }
         _ji += 5;
         return false;
      }
      
      public static function currentMapCodeStr() : String
      {
         var _loc1_:int = 0;
         _loc1_ = readMapCode();
         return _loc1_ == -1 ? "" : String(_loc1_);
      }
      
      public static function loadRecordingFromFolder(param1:String, param2:String) : void
      {
         var url:String = null;
         var req:URLRequest = null;
         var loader:URLLoader = null;
         var mapCode:String = param1;
         var player:String = param2;
         url = "http://127.0.0.1:8801/record?map=" + encodeURIComponent(mapCode) + "&player=" + encodeURIComponent(player);
         try
         {
            req = new URLRequest(url);
            req.method = URLRequestMethod.GET;
            loader = new URLLoader();
            loader.addEventListener(Event.COMPLETE,function(param1:Event):void
            {
               var obj:Object = null;
               var frames:Array = null;
               var e:Event = param1;
               try
               {
                  obj = jsonParse(String(loader.data));
                  frames = obj != null && obj.frames is Array ? obj.frames as Array : null;
                  if(frames == null || frames.length == 0)
                  {
                     adminMessage("Record: no frames for " + player + " @ " + mapCode);
                     return;
                  }
                  recordedPath = frames;
                  adminMessage("Loaded " + frames.length + " frames for " + player + " (map " + mapCode + ") — replaying");
                  IxLog.push("[multirec] folder-replay " + player + " @ " + mapCode + " frames=" + frames.length);
                  startReplay();
               }
               catch(ep:Error)
               {
                  adminMessage("Record parse err: " + ep.message);
               }
            });
            loader.addEventListener(IOErrorEvent.IO_ERROR,function(param1:IOErrorEvent):void
            {
               adminMessage("Record load IO err: " + param1.text);
            });
            loader.load(req);
         }
         catch(e:Error)
         {
            adminMessage("Record load err: " + e.message);
         }
      }
      
      public static function loadRecordingByFile(param1:String, param2:String) : void
      {
         var url:String = null;
         var req:URLRequest = null;
         var loader:URLLoader = null;
         var mapCode:String = param1;
         var file:String = param2;
         url = "http://127.0.0.1:8801/record?map=" + encodeURIComponent(mapCode) + "&file=" + encodeURIComponent(file);
         try
         {
            req = new URLRequest(url);
            req.method = URLRequestMethod.GET;
            loader = new URLLoader();
            loader.addEventListener(Event.COMPLETE,function(param1:Event):void
            {
               var obj:Object = null;
               var frames:Array = null;
               var e:Event = param1;
               try
               {
                  obj = jsonParse(String(loader.data));
                  frames = obj != null && obj.frames is Array ? obj.frames as Array : null;
                  if(frames == null || frames.length == 0)
                  {
                     adminMessage("Record: no frames in " + file);
                     return;
                  }
                  recordedPath = frames;
                  adminMessage("Loaded " + frames.length + " frames (" + file + ") — replaying");
                  IxLog.push("[multirec] folder-replay " + file + " @ " + mapCode + " frames=" + frames.length);
                  startReplay();
               }
               catch(ep:Error)
               {
                  adminMessage("Record parse err: " + ep.message);
               }
            });
            loader.addEventListener(IOErrorEvent.IO_ERROR,function(param1:IOErrorEvent):void
            {
               adminMessage("Record load IO err: " + param1.text);
            });
            loader.load(req);
         }
         catch(e:Error)
         {
            adminMessage("Record load err: " + e.message);
         }
      }
      
      public static function fetchWinners(param1:String, param2:Function) : void
      {
         var url:String = null;
         var req:URLRequest = null;
         var loader:URLLoader = null;
         var mapCode:String = param1;
         var cb:Function = param2;
         if(mapCode == null || mapCode == "")
         {
            mapCode = currentMapCodeStr();
         }
         if(mapCode == "")
         {
            if(cb != null)
            {
               cb(null);
            }
            return;
         }
         url = "http://127.0.0.1:8801/records?map=" + encodeURIComponent(mapCode);
         try
         {
            req = new URLRequest(url);
            req.method = URLRequestMethod.GET;
            loader = new URLLoader();
            loader.addEventListener(Event.COMPLETE,function(param1:Event):void
            {
               var players:Array = null;
               var obj:Object = null;
               var e:Event = param1;
               players = null;
               try
               {
                  obj = jsonParse(String(loader.data));
                  if(obj != null && obj.players is Array)
                  {
                     players = obj.players as Array;
                  }
               }
               catch(ep:Error)
               {
                  IxLog.push("[multirec] winners parse err: " + ep.message);
               }
               if(cb != null)
               {
                  cb(players);
               }
            });
            loader.addEventListener(IOErrorEvent.IO_ERROR,function(param1:IOErrorEvent):void
            {
               if(cb != null)
               {
                  cb(null);
               }
            });
            loader.load(req);
         }
         catch(e:Error)
         {
            if(cb != null)
            {
               cb(null);
            }
         }
      }
      
      public static function fetchRecordsList(param1:String) : void
      {
         var url:String = null;
         var req:URLRequest = null;
         var loader:URLLoader = null;
         var mapCode:String = param1;
         url = "http://127.0.0.1:8801/records" + (mapCode != null && mapCode.length > 0 ? "?map=" + encodeURIComponent(mapCode) : "");
         try
         {
            req = new URLRequest(url);
            req.method = URLRequestMethod.GET;
            loader = new URLLoader();
            loader.addEventListener(Event.COMPLETE,function(param1:Event):void
            {
               var obj:Object = null;
               var maps:Array = null;
               var out:Array = null;
               var pr:Object = null;
               var e:Event = param1;
               try
               {
                  obj = jsonParse(String(loader.data));
                  if(obj != null && obj.maps is Array)
                  {
                     maps = obj.maps as Array;
                     adminMessage(maps.length == 0 ? "No recorded maps yet." : "Maps: " + maps.join(", "));
                  }
                  else if(obj != null && obj.players is Array)
                  {
                     out = [];
                     for each(pr in obj.players)
                     {
                        out.push("#" + pr.place + " " + String(pr.name) + " (" + (Number(pr.winMs) / 1000).toFixed(1) + "s)");
                     }
                     adminMessage("Winners @ " + mapCode + ": " + (out.length ? out.join(", ") : "none"));
                  }
                  else
                  {
                     adminMessage("Records: " + String(loader.data).substr(0,200));
                  }
               }
               catch(ep:Error)
               {
                  adminMessage("Records parse err: " + ep.message);
               }
            });
            loader.addEventListener(IOErrorEvent.IO_ERROR,function(param1:IOErrorEvent):void
            {
               adminMessage("Records list IO err: " + param1.text);
            });
            loader.load(req);
         }
         catch(e:Error)
         {
            adminMessage("Records list err: " + e.message);
         }
      }
      
      private static function runRecorderUpdate() : void
      {
         var list:* = undefined;
         var targetObj:Object = null;
         var key:String = null;
         var listPlayer:* = undefined;
         var nameVal:String = null;
         var isTargetLocal:Boolean = false;
         var isTargetDead:Boolean = false;
         var isJump:Boolean = false;
         var isDown:Boolean = false;
         var movingRight:Boolean = false;
         var movingLeft:Boolean = false;
         var staticSide:Boolean = false;
         var ijfN:String = null;
         var mrN:String = null;
         var mlN:String = null;
         var idN:String = null;
         var ssN:String = null;
         var ijfOk:Boolean = false;
         var mrOk:Boolean = false;
         var mlOk:Boolean = false;
         var idOk:Boolean = false;
         var bvx:Number = NaN;
         var bvy:Number = NaN;
         var bpx:Number = NaN;
         var bpy:Number = NaN;
         var airFrames:int = 0;
         var bodyFlags:uint = 0;
         var angVel:Number = NaN;
         var isInContact:Boolean = false;
         var bfax:Number = NaN;
         var bfay:Number = NaN;
         var climbMode:Boolean = false;
         var scx:Number = NaN;
         var scy:Number = NaN;
         var sa:Number = NaN;
         var bodyN:String = null;
         var velN:String = null;
         var posN:String = null;
         var vxN:String = null;
         var vyN:String = null;
         var jfcN:String = null;
         var bfN:String = null;
         var avN:String = null;
         var alN:String = null;
         var cmN:String = null;
         var impulse:Boolean = false;
         var rawX:Number = NaN;
         var rawY:Number = NaN;
         var curX:Number = NaN;
         var curY:Number = NaN;
         var curT:int = 0;
         var _recFrameIdx:int = 0;
         var qDt:int = 0;
         var _recIsGap:Boolean = false;
         var vx:Number = NaN;
         var vy:Number = NaN;
         var isOnGround:Boolean = false;
         var clipScaleX:Number = NaN;
         var animFrame:int = 0;
         var animClipTotal:int = 0;
         var poseFrame:int = 0;
         var poseFC:int = 0;
         var lpDisc:* = undefined;
         var bodyObj:Object = null;
         var velVec:Object = null;
         var faN:String = null;
         var swN:String = null;
         var scN:String = null;
         var saN:String = null;
         var posVec:Object = null;
         var innerPos:Object = null;
         var pxa:Number = NaN;
         var pya:Number = NaN;
         var pxb:Number = NaN;
         var pyb:Number = NaN;
         var faVec:Object = null;
         var swObj:Object = null;
         var swCvec:Object = null;
         var dvy:Number = NaN;
         var dvx:Number = NaN;
         var dtMs:int = 0;
         var rawVx:Number = NaN;
         var rawVy:Number = NaN;
         var syCr:Number = NaN;
         var mfN:String = null;
         var maxF:int = 0;
         var leveCls:Class = null;
         var treeStr:String = null;
         var lpTree:* = undefined;
         var localTree:String = null;
         var tDesc:XML = null;
         var tv:XML = null;
         var tmc:* = undefined;
         var ttf:int = 0;
         var _recPhN:String = null;
         var _recPlN:String = null;
         var _recPfN:String = null;
         var _recPcN:String = null;
         var _recLays:Object = null;
         var _recClip:Object = null;
         var _hHit:Object = null;
         var _hhx:Number = NaN;
         var _hhy:Number = NaN;
         var _hdx:Number = NaN;
         var _hdy:Number = NaN;
         var elapsed:int = 0;
         var lastPt:Object = null;
         var totalDuration:int = 0;
         var pt:Object = null;
         var injX:Number = NaN;
         var injY:Number = NaN;
         var injVx:Number = NaN;
         var injVy:Number = NaN;
         var nowMs:int = 0;
         var pctHaveKeys:Boolean = false;
         var hardTeleport:Boolean = false;
         var recDy:Number = NaN;
         var recDx:Number = NaN;
         var driftLp:* = undefined;
         var wonAtHole:Boolean = false;
         var hole:Object = null;
         var lastPt2:Object = null;
         var ep:* = undefined;
         var np:Object = null;
         var t0:Number = NaN;
         var t1:Number = NaN;
         var alpha:Number = NaN;
         var prev:Object = null;
         var nn:Object = null;
         var p0x:Number = NaN;
         var p0y:Number = NaN;
         var p1x:Number = NaN;
         var p1y:Number = NaN;
         var p2x:Number = NaN;
         var p2y:Number = NaN;
         var p3x:Number = NaN;
         var p3y:Number = NaN;
         var a2:Number = NaN;
         var a3:Number = NaN;
         var prevPt:Object = null;
         var ptBvyDw:Number = NaN;
         var ptBvxDw:Number = NaN;
         var ptIsJumpDw:Boolean = false;
         var isPtAirborneDw:Boolean = false;
         var _ptOnGround:Boolean = false;
         var isSlidingDw:Boolean = false;
         var _recBpxOk:Boolean = false;
         var _bpxDisp:Number = NaN;
         var _bpyDisp:Number = NaN;
         var dwLp:* = undefined;
         var dwBodyN:String = null;
         var dwPosN:String = null;
         var dwVxN:String = null;
         var dwVyN:String = null;
         var dwBody:Object = null;
         var dwPos:Object = null;
         var curBpx:Number = NaN;
         var curBpy:Number = NaN;
         var driftMag:Number = NaN;
         var _rpBvx:Number = NaN;
         var _rpBvy:Number = NaN;
         var _rpVelN:String = null;
         var nearKey:Boolean = false;
         var landingSoon:Boolean = false;
         var _look:int = 0;
         var emergency:Boolean = false;
         var periodicAir:Boolean = false;
         var iceSlide:Boolean = false;
         var gapFrame:Boolean = false;
         var doAnchor:Boolean = false;
         var curInner:Object = null;
         var _dX:Number = NaN;
         var _dY:Number = NaN;
         var _rpVel:Object = null;
         var _peekIdx:int = 0;
         var _peek:Object = null;
         var _preBpx:Number = NaN;
         var _preBpy:Number = NaN;
         var _preBvx:Number = NaN;
         var _preBvy:Number = NaN;
         var _npPt:Object = null;
         var _t0:Number = NaN;
         var _t1:Number = NaN;
         var _alpha:Number = NaN;
         var _lerpBpx:Number = NaN;
         var _lerpBpy:Number = NaN;
         var _lerpBvx:Number = NaN;
         var _lerpBvy:Number = NaN;
         var _lerpSa:Number = NaN;
         var wroteTransform:Boolean = false;
         var dwVelN:String = null;
         var dwSwN:String = null;
         var dwScN:String = null;
         var dwSaN:String = null;
         var dwAvN:String = null;
         var dwJfcN:String = null;
         var dwBfN:String = null;
         var dwInner:Object = null;
         var dwVel:Object = null;
         var dwSw:Object = null;
         var dwSc:Object = null;
         var _postX:Number = NaN;
         var _postY:Number = NaN;
         var _rvInner:Object = null;
         var _rvVel:Object = null;
         var _reason:String = null;
         var curPX:Number = NaN;
         var curPY:Number = NaN;
         var recPX:Number = NaN;
         var recPY:Number = NaN;
         var driftX:Number = NaN;
         var driftY:Number = NaN;
         var isAirborne:Boolean = false;
         var driftThreshold:Number = NaN;
         var driftCooldown:int = 0;
         var driftBodyN:String = null;
         var driftPosN:String = null;
         var driftVxN:String = null;
         var driftVyN:String = null;
         var driftBody:Object = null;
         var driftPos:Object = null;
         var epktX:int = 0;
         var epktY:int = 0;
         var epktVx:int = 0;
         var epktVy:int = 0;
         var lp:Object = null;
         var lt:int = 0;
         var lr:Boolean = false;
         var ll:Boolean = false;
         var lu:Boolean = false;
         var ld:Boolean = false;
         var leveClass:* = undefined;
         var laf:int = 0;
         var lcVx:Number = NaN;
         var lcVy:Number = NaN;
         var ksName:String = null;
         var ks:* = undefined;
         var lmrN:String = null;
         var lmlN:String = null;
         var lidN:String = null;
         var lPrev:Object = null;
         var lDt:int = 0;
         var lCur2:Object = null;
         var lrElapsed:int = 0;
         var lrp:Object = null;
         var lWantR:Boolean = false;
         var lWantL:Boolean = false;
         var lWantU:Boolean = false;
         var lWantD:Boolean = false;
         if(isRecording)
         {
            list = IxKeys.root()[IxKeys.name("ListeJoueur")];
            targetObj = null;
            if(list != null)
            {
               targetObj = list[recordTarget];
               if(targetObj == null)
               {
                  for(key in list)
                  {
                     listPlayer = list[key];
                     if(listPlayer != null)
                     {
                        nameVal = "";
                        try
                        {
                           nameVal = String(listPlayer[IxKeys.name("GameName")]);
                        }
                        catch(e:Error)
                        {
                        }
                        if(nameVal == recordTarget || key == recordTarget)
                        {
                           targetObj = listPlayer;
                           break;
                        }
                     }
                  }
               }
            }
            if(targetObj != null)
            {
               isTargetLocal = targetObj === IxKeys.player();
               isTargetDead = false;
               try
               {
                  isTargetDead = Boolean(targetObj[IxKeys.name("Mort")]);
               }
               catch(e:Error)
               {
               }
               if(isTargetDead)
               {
                  _hasPrevRec = false;
                  return;
               }
               isJump = false;
               isDown = false;
               movingRight = false;
               movingLeft = false;
               staticSide = true;
               if(!_discInitDone)
               {
                  lpDisc = IxKeys.player();
                  if(lpDisc != null)
                  {
                     discoverFieldsInit(lpDisc);
                  }
               }
               ijfN = fieldName("is_jump_field");
               mrN = fieldName("MovingRight");
               mlN = fieldName("MovingLeft");
               idN = fieldName("is_down");
               ssN = fieldName("static_side");
               ijfOk = false;
               mrOk = false;
               mlOk = false;
               idOk = false;
               if(ijfN != null)
               {
                  try
                  {
                     isJump = Boolean(targetObj[ijfN]);
                     ijfOk = true;
                  }
                  catch(eIJ:Error)
                  {
                     if(recordedPath.length < 3)
                     {
                        IxLog.push("[rec] is_jump_field ERR: " + eIJ.message);
                     }
                  }
               }
               if(mrN != null)
               {
                  try
                  {
                     movingRight = Boolean(targetObj[mrN]);
                     mrOk = true;
                  }
                  catch(eMR:Error)
                  {
                     if(recordedPath.length < 3)
                     {
                        IxLog.push("[rec] MovingRight ERR: " + eMR.message);
                     }
                  }
               }
               if(mlN != null)
               {
                  try
                  {
                     movingLeft = Boolean(targetObj[mlN]);
                     mlOk = true;
                  }
                  catch(eML:Error)
                  {
                  }
               }
               if(idN != null)
               {
                  try
                  {
                     isDown = Boolean(targetObj[idN]);
                     idOk = true;
                  }
                  catch(eDN:Error)
                  {
                     if(recordedPath.length < 3)
                     {
                        IxLog.push("[rec] is_down ERR: " + eDN.message);
                     }
                  }
               }
               if(ssN != null)
               {
                  try
                  {
                     staticSide = Boolean(targetObj[ssN]);
                  }
                  catch(eSS:Error)
                  {
                  }
               }
               bvx = 0;
               bvy = 0;
               bpx = 0;
               bpy = 0;
               airFrames = 0;
               bodyFlags = 0;
               angVel = 0;
               isInContact = false;
               bfax = 0;
               bfay = 0;
               climbMode = false;
               scx = 0;
               scy = 0;
               sa = 0;
               bodyN = IxKeys.name("body");
               velN = IxKeys.name("velocity");
               posN = IxKeys.name("position");
               vxN = IxKeys.name("Vec2_x");
               vyN = IxKeys.name("Vec2_y");
               jfcN = IxKeys.name("jumpFrameCount");
               bfN = IxKeys.name("bodyFlags");
               avN = IxKeys.name("angularVel");
               alN = IxKeys.name("arbiterList");
               if(bodyN != null && velN != null && vxN != null && vyN != null)
               {
                  try
                  {
                     bodyObj = targetObj[bodyN];
                     if(bodyObj != null)
                     {
                        velVec = bodyObj[velN];
                        if(velVec != null)
                        {
                           bvx = Number(velVec[vxN]);
                           bvy = Number(velVec[vyN]);
                        }
                        if(posN != null)
                        {
                           try
                           {
                              posVec = bodyObj[posN];
                              if(posVec != null)
                              {
                                 try
                                 {
                                    innerPos = posVec["position"];
                                    if(innerPos != null)
                                    {
                                       pxa = Number(innerPos[vxN]);
                                       pya = Number(innerPos[vyN]);
                                       if(pxa != 0 || pya != 0)
                                       {
                                          bpx = pxa;
                                          bpy = pya;
                                       }
                                    }
                                 }
                                 catch(ebpA:Error)
                                 {
                                 }
                                 if(bpx == 0 && bpy == 0)
                                 {
                                    try
                                    {
                                       pxb = Number(posVec[vxN]);
                                       pyb = Number(posVec[vyN]);
                                       if(pxb != 0 || pyb != 0)
                                       {
                                          bpx = pxb;
                                          bpy = pyb;
                                       }
                                    }
                                    catch(ebpB:Error)
                                    {
                                    }
                                 }
                              }
                           }
                           catch(ebp:Error)
                           {
                              if(recordedPath.length < 3)
                              {
                                 IxLog.push("[rec] body.position ERR: " + ebp.message);
                              }
                           }
                        }
                        if(bfN != null)
                        {
                           try
                           {
                              bodyFlags = uint(bodyObj[bfN]);
                           }
                           catch(ebf:Error)
                           {
                              if(recordedPath.length < 3)
                              {
                                 IxLog.push("[rec] bodyFlags ERR: " + ebf.message);
                              }
                           }
                        }
                        if(avN != null)
                        {
                           try
                           {
                              angVel = Number(bodyObj[avN]);
                           }
                           catch(eav:Error)
                           {
                           }
                        }
                        faN = IxKeys.name("bodyForceAccum");
                        if(faN != null)
                        {
                           try
                           {
                              faVec = bodyObj[faN];
                              if(faVec != null)
                              {
                                 bfax = Number(faVec[vxN]);
                                 bfay = Number(faVec[vyN]);
                              }
                           }
                           catch(efa:Error)
                           {
                           }
                        }
                        swN = IxKeys.name("bodySweep");
                        scN = IxKeys.name("sweepC");
                        saN = IxKeys.name("sweepA");
                        if(swN != null)
                        {
                           try
                           {
                              swObj = bodyObj[swN];
                              if(swObj != null)
                              {
                                 if(scN != null)
                                 {
                                    try
                                    {
                                       swCvec = swObj[scN];
                                       if(swCvec != null)
                                       {
                                          scx = Number(swCvec[vxN]);
                                          scy = Number(swCvec[vyN]);
                                       }
                                    }
                                    catch(esc:Error)
                                    {
                                    }
                                 }
                                 if(saN != null)
                                 {
                                    try
                                    {
                                       sa = Number(swObj[saN]);
                                    }
                                    catch(esa:Error)
                                    {
                                    }
                                 }
                              }
                           }
                           catch(esw:Error)
                           {
                           }
                        }
                        if(alN != null)
                        {
                           try
                           {
                              isInContact = bodyObj[alN] != null;
                           }
                           catch(eal:Error)
                           {
                           }
                        }
                     }
                  }
                  catch(ebv:Error)
                  {
                     if(recordedPath.length < 3)
                     {
                        IxLog.push("[rec] body.velocity ERR: " + ebv.message);
                     }
                  }
               }
               if(jfcN != null)
               {
                  try
                  {
                     airFrames = int(targetObj[jfcN]);
                  }
                  catch(ejfc:Error)
                  {
                     if(recordedPath.length < 3)
                     {
                        IxLog.push("[rec] jumpFrameCount ERR: " + ejfc.message);
                     }
                  }
               }
               cmN = IxKeys.name("climbMode");
               if(cmN != null)
               {
                  try
                  {
                     climbMode = Boolean(targetObj[cmN]);
                  }
                  catch(ecm:Error)
                  {
                  }
               }
               impulse = false;
               if(_hasPrevRec)
               {
                  dvy = bvy - _prevBvy;
                  dvx = bvx - _prevBvx;
                  if(dvy < -2)
                  {
                     impulse = true;
                  }
                  if(dvx < -2.5 || dvx > 2.5)
                  {
                     impulse = true;
                  }
               }
               _prevBvx = bvx;
               _prevBvy = bvy;
               rawX = Number(targetObj.x);
               rawY = Number(targetObj.y);
               if(_hasPrevRec)
               {
                  curX = 0.7 * rawX + 0.3 * _prevSmoothX;
                  curY = 0.7 * rawY + 0.3 * _prevSmoothY;
               }
               else
               {
                  curX = rawX;
                  curY = rawY;
               }
               _prevSmoothX = curX;
               _prevSmoothY = curY;
               curT = getTimer() - _recordStartMs;
               _recFrameIdx = int(recordedPath.length);
               qDt = 0;
               _recIsGap = false;
               if(_hasPrevRec)
               {
                  qDt = curT - _prevRecT;
                  if(qDt > _recMaxDt && _recFrameIdx > 3)
                  {
                     _recMaxDt = qDt;
                  }
                  if(qDt > 30 && _recFrameIdx > 3)
                  {
                     var _loc3_:int = int(_recBadFrameCount + 1);
                     _recBadFrameCount = _loc3_;
                  }
                  if(qDt > 500)
                  {
                     _recIsGap = true;
                  }
               }
               vx = 0;
               vy = 0;
               if(_hasPrevRec)
               {
                  dtMs = curT - _prevRecT;
                  if(dtMs > 0)
                  {
                     rawVx = (curX - _prevRecX) * 1000 / dtMs;
                     rawVy = (curY - _prevRecY) * 1000 / dtMs;
                     if(recordedPath.length == 0)
                     {
                        vx = rawVx;
                        vy = rawVy;
                     }
                     else
                     {
                        vx = _smoothVx * 0.6 + rawVx * 0.4;
                        vy = _smoothVy * 0.6 + rawVy * 0.4;
                     }
                     _smoothVx = vx;
                     _smoothVy = vy;
                  }
               }
               _prevRecX = curX;
               _prevRecY = curY;
               _prevRecT = curT;
               _hasPrevRec = true;
               discoverFieldsCorrelate(targetObj,vx,vy);
               if(!mrOk && !mlOk)
               {
                  movingRight = vx > 15;
                  movingLeft = vx < -15;
               }
               else if(!mrOk)
               {
                  movingRight = vx > 15;
                  if(movingLeft && vx > 15)
                  {
                     movingLeft = false;
                  }
               }
               else if(!mlOk)
               {
                  movingLeft = vx < -15;
                  if(movingRight && vx < -15)
                  {
                     movingRight = false;
                  }
               }
               if(!ijfOk && vy < -30)
               {
                  isJump = true;
               }
               if(!idOk)
               {
                  try
                  {
                     syCr = Number(targetObj["scaleY"]);
                     if(syCr > 0.05 && syCr < 0.75)
                     {
                        isDown = true;
                     }
                  }
                  catch(esyCr:Error)
                  {
                  }
               }
               if(recordedPath.length == 1)
               {
                  recordedPath[0].vx = vx;
                  recordedPath[0].vy = vy;
               }
               isOnGround = isInContact;
               if(alN == null)
               {
                  try
                  {
                     isOnGround = Boolean(targetObj[IxKeys.name("estAuSol")]);
                  }
                  catch(egn1:Error)
                  {
                  }
                  if(!isOnGround)
                  {
                     try
                     {
                        isOnGround = Boolean(targetObj["isOnGround"]);
                     }
                     catch(egn2:Error)
                     {
                     }
                  }
                  if(!isOnGround)
                  {
                     mfN = IxKeys.name("maxFrames");
                     maxF = -1;
                     if(mfN != null)
                     {
                        try
                        {
                           leveCls = IxKeys.clazz("LeveC");
                           if(leveCls != null)
                           {
                              maxF = int(leveCls[mfN]);
                           }
                        }
                        catch(_emf:Error)
                        {
                        }
                     }
                     if(maxF > 0)
                     {
                        isOnGround = airFrames == maxF && bvy > -0.1 && bvy < 3.5;
                     }
                     else
                     {
                        isOnGround = airFrames == 5 && bvy > -0.1 && bvy < 3.5;
                     }
                  }
               }
               clipScaleX = 1;
               if(_targetAnimClip != null)
               {
                  try
                  {
                     clipScaleX = Number(_targetAnimClip["scaleX"]);
                  }
                  catch(ersx1:Error)
                  {
                  }
               }
               if(clipScaleX == 0 || clipScaleX > 0.99 && clipScaleX < 1.01)
               {
                  try
                  {
                     clipScaleX = Number(targetObj["scaleX"]);
                  }
                  catch(ersx2:Error)
                  {
                  }
               }
               animFrame = 1;
               animClipTotal = -1;
               if(_targetAnimClip != null)
               {
                  try
                  {
                     animFrame = int(_targetAnimClip["currentFrame"]);
                     animClipTotal = int(_targetAnimClip["totalFrames"]);
                  }
                  catch(ea:Error)
                  {
                  }
               }
               if(animClipTotal <= 1)
               {
                  try
                  {
                     animFrame = int(targetObj["currentFrame"]);
                  }
                  catch(ef:Error)
                  {
                  }
               }
               if(recordedPath.length == 0)
               {
                  treeStr = dumpDisplayTree(targetObj,0,4);
                  IxLog.push("[rec] TARGET display tree:\n" + treeStr);
                  lpTree = IxKeys.player();
                  if(lpTree != null)
                  {
                     localTree = dumpDisplayTree(lpTree,0,4);
                     IxLog.push("[rec] LOCAL display tree:\n" + localTree);
                  }
                  try
                  {
                     tDesc = describeType(targetObj);
                     for each(tv in tDesc..variable)
                     {
                        if(String(tv.@type) == "flash.display::MovieClip")
                        {
                           tmc = targetObj[String(tv.@name)];
                           if(tmc != null)
                           {
                              ttf = int(tmc["totalFrames"]);
                              IxLog.push("[rec] TARGET MovieClip variable: " + tv.@name + " totalFrames=" + ttf);
                              if(ttf > 1 && (_targetAnimClip == null || ttf > _targetAnimClip["totalFrames"]))
                              {
                                 _targetAnimClip = tmc;
                              }
                           }
                        }
                     }
                     if(_targetAnimClip != null)
                     {
                        IxLog.push("[rec] TARGET best anim clip: totalFrames=" + _targetAnimClip["totalFrames"]);
                     }
                  }
                  catch(et:Error)
                  {
                     IxLog.push("[rec] TARGET describeType error: " + et.message);
                  }
               }
               if(recordedPath.length == 0)
               {
                  IxLog.push("[rec] keys: is_jump_field=" + (ijfN != null ? "OK(" + ijfN.length + " chars)" : "NULL") + " MovingRight=" + (mrN != null ? "OK(" + mrN.length + " chars)" : "NULL") + " MovingLeft=" + (mlN != null ? "OK(" + mlN.length + " chars)" : "NULL") + " is_down=" + (idN != null ? "OK(" + idN.length + " chars)" : "NULL"));
               }
               if(recordedPath.length < 3)
               {
                  IxLog.push("[rec] x=" + int(curX) + " y=" + int(curY) + " vx=" + int(vx) + " vy=" + int(vy) + " anim=" + animFrame + "/" + animClipTotal + " scaleX=" + clipScaleX);
               }
               poseFrame = -1;
               poseFC = -1;
               try
               {
                  _recPhN = IxKeys.name("pose_holder");
                  _recPlN = IxKeys.name("pose_layers");
                  _recPfN = IxKeys.name("pose_frame");
                  _recPcN = IxKeys.name("pose_frameCount");
                  if(_recPhN != null && _recPlN != null && _recPfN != null)
                  {
                     _recLays = targetObj[_recPhN][_recPlN];
                     if(_recLays != null && _recLays.length > 0)
                     {
                        _recClip = _recLays[0];
                        if(_recClip != null)
                        {
                           poseFrame = int(_recClip[_recPfN]);
                           if(_recPcN != null)
                           {
                              poseFC = int(_recClip[_recPcN]);
                           }
                        }
                     }
                  }
               }
               catch(_erpf:Error)
               {
               }
               if(recordedPath.length < 3)
               {
                  IxLog.push("[rec] poseFrame=" + poseFrame + " poseFC=" + poseFC);
               }
               recordedPath.push({
                  "gap":_recIsGap,
                  "gapDt":qDt,
                  "t":curT,
                  "x":curX,
                  "y":curY,
                  "vx":vx,
                  "vy":vy,
                  "isJump":isJump,
                  "isDown":isDown,
                  "movingRight":movingRight,
                  "movingLeft":movingLeft,
                  "staticSide":staticSide,
                  "isOnGround":isOnGround,
                  "animFrame":animFrame,
                  "scaleX":clipScaleX,
                  "poseFrame":poseFrame,
                  "poseFC":poseFC,
                  "keyR":(isTargetLocal ? _recKeyR : null),
                  "keyL":(isTargetLocal ? _recKeyL : null),
                  "keyU":(isTargetLocal ? _recKeyU : null),
                  "keyD":(isTargetLocal ? _recKeyD : null),
                  "bvx":bvx,
                  "bvy":bvy,
                  "airFrames":airFrames,
                  "impulse":impulse,
                  "bodyFlags":bodyFlags,
                  "bpx":bpx,
                  "bpy":bpy,
                  "angVel":angVel,
                  "isInContact":isInContact,
                  "bfax":bfax,
                  "bfay":bfay,
                  "climbMode":climbMode,
                  "scx":scx,
                  "scy":scy,
                  "sa":sa
               });
               if(recordedPath.length > 10)
               {
                  _hHit = IxKeys.hole();
                  if(_hHit != null)
                  {
                     try
                     {
                        _hhx = Number(_hHit[1]);
                        _hhy = Number(_hHit[2]);
                        _hdx = Number(curX) - _hhx;
                        _hdy = Number(curY) - _hhy;
                        if(_hdx * _hdx + _hdy * _hdy < HOLE_HIT_R * HOLE_HIT_R)
                        {
                           recordedPath[recordedPath.length - 1].hitHole = true;
                           IxLog.push("[rec] player HIT HOLE (dist=" + int(Math.sqrt(_hdx * _hdx + _hdy * _hdy)) + "px) -> auto-stop recording (win)");
                           stopRecording();
                        }
                     }
                     catch(_ehh:Error)
                     {
                     }
                  }
               }
            }
         }
         else if(isReplaying)
         {
            elapsed = getTimer() - _replayStartMs;
            lastPt = recordedPath[recordedPath.length - 1];
            totalDuration = int(lastPt.t);
            if(elapsed >= 500 && IxKeys.isDead())
            {
               stopReplay();
               adminMessage("Replay stopped because you died.");
               return;
            }
            if(elapsed >= totalDuration)
            {
               isReplaying = false;
               wonAtHole = false;
               try
               {
                  hole = IxKeys.hole();
                  lastPt2 = recordedPath.length > 0 ? recordedPath[recordedPath.length - 1] : null;
                  if(!_holeWinFired && hole != null && lastPt2 != null && lastPt2.hitHole === true)
                  {
                     wonAtHole = true;
                     _holeWinFired = true;
                     if(replayWinMode == "natural")
                     {
                        try
                        {
                           IxNet.applyMovePlayer(int(Number(hole[1])),int(Number(hole[2])),false,0,0,false);
                        }
                        catch(_enh:Error)
                        {
                        }
                        IxLog.push("[replay] recording ended at hole -> natural: driving body INTO hole");
                     }
                     else
                     {
                        IxLog.push("[replay] recording ended at hole (hitHole) -> replay win (mode=" + replayWinMode + ")");
                        doReplayWin();
                     }
                  }
               }
               catch(ewh:Error)
               {
                  IxLog.push("[replay] hole-win check err: " + ewh.message);
               }
               if(!wonAtHole)
               {
                  ep = IxKeys.player();
                  if(ep != null)
                  {
                     IxNet.applyMovePlayer(int(Math.round(ep.x)),int(Math.round(ep.y)),false,0,0,false);
                  }
               }
               resetReplayHeldKeys();
               IxLog.push("[replay] Done. " + recordedPath.length + " frames.");
               exportReplayDebugOnce();
               return;
            }
            while(playbackIndex + 1 < recordedPath.length && int(recordedPath[playbackIndex + 1].t) <= elapsed)
            {
               _loc3_ = int(playbackIndex + 1);
               playbackIndex = _loc3_;
            }
            pt = recordedPath[playbackIndex];
            injX = Number(pt.x);
            injY = Number(pt.y);
            injVx = Number(pt.vx);
            injVy = Number(pt.vy);
            if(playbackIndex + 1 < recordedPath.length)
            {
               np = recordedPath[playbackIndex + 1];
               t0 = Number(pt.t);
               t1 = Number(np.t);
               if(t1 > t0)
               {
                  alpha = (elapsed - t0) / (t1 - t0);
                  if(alpha > 1)
                  {
                     alpha = 1;
                  }
                  else if(alpha < 0)
                  {
                     alpha = 0;
                  }
                  prev = playbackIndex > 0 ? recordedPath[playbackIndex - 1] : pt;
                  nn = playbackIndex + 2 < recordedPath.length ? recordedPath[playbackIndex + 2] : np;
                  if(pt.bpx !== undefined && np.bpx !== undefined && prev.bpx !== undefined && nn.bpx !== undefined)
                  {
                     p0x = Number(prev.bpx) * 30;
                     p0y = Number(prev.bpy) * 30;
                     p1x = Number(pt.bpx) * 30;
                     p1y = Number(pt.bpy) * 30;
                     p2x = Number(np.bpx) * 30;
                     p2y = Number(np.bpy) * 30;
                     p3x = Number(nn.bpx) * 30;
                     p3y = Number(nn.bpy) * 30;
                  }
                  else
                  {
                     p0x = Number(prev.x);
                     p0y = Number(prev.y);
                     p1x = Number(pt.x);
                     p1y = Number(pt.y);
                     p2x = Number(np.x);
                     p2y = Number(np.y);
                     p3x = Number(nn.x);
                     p3y = Number(nn.y);
                  }
                  a2 = alpha * alpha;
                  a3 = a2 * alpha;
                  injX = 0.5 * (2 * p1x + (-p0x + p2x) * alpha + (2 * p0x - 5 * p1x + 4 * p2x - p3x) * a2 + (-p0x + 3 * p1x - 3 * p2x + p3x) * a3);
                  injY = 0.5 * (2 * p1y + (-p0y + p2y) * alpha + (2 * p0y - 5 * p1y + 4 * p2y - p3y) * a2 + (-p0y + 3 * p1y - 3 * p2y + p3y) * a3);
               }
            }
            nowMs = getTimer();
            if(_rpLastPktX == int.MIN_VALUE)
            {
               _rpLastPktX = int(injX);
               _rpLastPktY = int(injY);
               _rpLastPktSentMs = nowMs;
            }
            pctHaveKeys = pt.keyR !== undefined && pt.keyR !== null;
            hardTeleport = false;
            recDy = 0;
            recDx = 0;
            if(playbackIndex > 0)
            {
               prevPt = recordedPath[playbackIndex - 1];
               recDy = Number(pt.y) - Number(prevPt.y);
               recDx = Number(pt.x) - Number(prevPt.x);
               if(recDy < -50 || recDy > 60 || Math.abs(recDx) > 60)
               {
                  hardTeleport = true;
               }
            }
            ptBvyDw = pt.bvy !== undefined ? Number(pt.bvy) : 0;
            ptBvxDw = pt.bvx !== undefined ? Number(pt.bvx) : 0;
            ptIsJumpDw = Boolean(pt.isJump);
            isPtAirborneDw = ptIsJumpDw || Math.abs(ptBvyDw) > 0.3;
            _ptOnGround = pt.isOnGround === true || pt.isOnGround === undefined && pt.airFrames !== undefined && int(pt.airFrames) == 5;
            isSlidingDw = _ptOnGround && Math.abs(ptBvxDw) > 3;
            _recBpxOk = pt.bpx !== undefined && pt.bpy !== undefined && (Number(pt.bpx) != 0 || Number(pt.bpy) != 0) && Math.abs(Number(pt.bpx)) < 50 && Math.abs(Number(pt.bpy)) < 40;
            if(_recBpxOk && pt.x !== undefined && pt.y !== undefined)
            {
               _bpxDisp = Number(pt.bpx) * 30;
               _bpyDisp = Number(pt.bpy) * 30;
               if(Math.abs(_bpxDisp - Number(pt.x)) > 200 || Math.abs(_bpyDisp - Number(pt.y)) > 200)
               {
                  _recBpxOk = false;
               }
            }
            if(false && (isPtAirborneDw || isSlidingDw) && _recBpxOk)
            {
               try
               {
                  dwLp = IxKeys.player();
                  if(dwLp != null)
                  {
                     dwBodyN = IxKeys.name("body");
                     dwPosN = IxKeys.name("position");
                     dwVxN = IxKeys.name("Vec2_x");
                     dwVyN = IxKeys.name("Vec2_y");
                     if(dwBodyN != null && dwPosN != null && dwVxN != null && dwVyN != null)
                     {
                        dwBody = dwLp[dwBodyN];
                        if(dwBody != null)
                        {
                           dwPos = dwBody[dwPosN];
                           if(dwPos != null)
                           {
                              curBpx = Number.NaN;
                              curBpy = Number.NaN;
                              try
                              {
                                 curInner = dwPos["position"];
                                 if(curInner != null)
                                 {
                                    curBpx = Number(curInner[dwVxN]);
                                    curBpy = Number(curInner[dwVyN]);
                                 }
                              }
                              catch(ecurT:Error)
                              {
                              }
                              if(isNaN(curBpx))
                              {
                                 try
                                 {
                                    curBpx = Number(dwPos[dwVxN]);
                                    curBpy = Number(dwPos[dwVyN]);
                                 }
                                 catch(ecurP:Error)
                                 {
                                 }
                              }
                              driftMag = 0;
                              if(!isNaN(curBpx) && pt.bpx !== undefined)
                              {
                                 _dX = curBpx - Number(pt.bpx);
                                 _dY = curBpy - Number(pt.bpy);
                                 driftMag = Math.sqrt(_dX * _dX + _dY * _dY);
                              }
                              _rpBvx = 0;
                              _rpBvy = 0;
                              _rpVelN = IxKeys.name("velocity");
                              if(_rpVelN != null)
                              {
                                 try
                                 {
                                    _rpVel = dwBody[_rpVelN];
                                    if(_rpVel != null)
                                    {
                                       _rpBvx = Number(_rpVel[dwVxN]);
                                       _rpBvy = Number(_rpVel[dwVyN]);
                                    }
                                 }
                                 catch(_erv:Error)
                                 {
                                 }
                              }
                              replayedPath.push({
                                 "playbackIndex":playbackIndex,
                                 "t":getTimer() - _replayStartMs,
                                 "x":(function():Number
                                 {
                                    try
                                    {
                                       return Number(dwLp.x);
                                    }
                                    catch(_ex:Error)
                                    {
                                    }
                                    return 0;
                                 })(),
                                 "y":(function():Number
                                 {
                                    try
                                    {
                                       return Number(dwLp.y);
                                    }
                                    catch(_ey:Error)
                                    {
                                    }
                                    return 0;
                                 })(),
                                 "bpx":curBpx,
                                 "bpy":curBpy,
                                 "bvx":_rpBvx,
                                 "bvy":_rpBvy,
                                 "drift":driftMag,
                                 "rec_bpx":(pt.bpx !== undefined ? Number(pt.bpx) : 0),
                                 "rec_bpy":(pt.bpy !== undefined ? Number(pt.bpy) : 0),
                                 "rec_bvx":(pt.bvx !== undefined ? Number(pt.bvx) : 0),
                                 "rec_bvy":(pt.bvy !== undefined ? Number(pt.bvy) : 0),
                                 "airborne":isPtAirborneDw,
                                 "sliding":isSlidingDw
                              });
                              _loc3_ = int(_rpFramesSinceLastAnchor + 1);
                              _rpFramesSinceLastAnchor = _loc3_;
                              nearKey = playbackIndex - _rpLastKeyDispatchFrame <= 2 && playbackIndex - _rpLastKeyDispatchFrame >= 0;
                              landingSoon = false;
                              _look = 1;
                              while(_look <= 2 && !landingSoon)
                              {
                                 _peekIdx = playbackIndex + _look;
                                 if(_peekIdx < recordedPath.length)
                                 {
                                    _peek = recordedPath[_peekIdx];
                                    if(_peek.isOnGround === true)
                                    {
                                       landingSoon = true;
                                    }
                                    else if(_peek.isOnGround === undefined && _peek.airFrames !== undefined && int(_peek.airFrames) == 5)
                                    {
                                       landingSoon = true;
                                    }
                                 }
                                 _look++;
                              }
                              emergency = driftMag >= 3;
                              periodicAir = isPtAirborneDw && _rpFramesSinceLastAnchor >= 8 && driftMag >= 0.8;
                              iceSlide = isSlidingDw && _rpFramesSinceLastAnchor >= 10 && driftMag >= 0.5;
                              gapFrame = pt.gap === true;
                              doAnchor = !isNaN(curBpx);
                              if(doAnchor)
                              {
                                 _rpFramesSinceLastAnchor = 0;
                                 _preBpx = curBpx;
                                 _preBpy = curBpy;
                                 _preBvx = _rpBvx;
                                 _preBvy = _rpBvy;
                                 _npPt = playbackIndex + 1 < recordedPath.length ? recordedPath[playbackIndex + 1] : pt;
                                 _t0 = Number(pt.t);
                                 _t1 = Number(_npPt.t);
                                 _alpha = 0;
                                 if(_t1 > _t0)
                                 {
                                    _alpha = (elapsed - _t0) / (_t1 - _t0);
                                    if(_alpha < 0)
                                    {
                                       _alpha = 0;
                                    }
                                    if(_alpha > 1)
                                    {
                                       _alpha = 1;
                                    }
                                 }
                                 _lerpBpx = Number(pt.bpx);
                                 _lerpBpy = Number(pt.bpy);
                                 _lerpBvx = pt.bvx !== undefined ? Number(pt.bvx) : 0;
                                 _lerpBvy = pt.bvy !== undefined ? Number(pt.bvy) : 0;
                                 _lerpSa = pt.sa !== undefined ? Number(pt.sa) : 0;
                                 if(_npPt.bpx !== undefined)
                                 {
                                    _lerpBpx += (Number(_npPt.bpx) - Number(pt.bpx)) * _alpha;
                                    _lerpBpy += (Number(_npPt.bpy) - Number(pt.bpy)) * _alpha;
                                 }
                                 if(_npPt.bvx !== undefined && pt.bvx !== undefined)
                                 {
                                    _lerpBvx += (Number(_npPt.bvx) - Number(pt.bvx)) * _alpha;
                                    _lerpBvy += (Number(_npPt.bvy) - Number(pt.bvy)) * _alpha;
                                 }
                                 if(_npPt.sa !== undefined && pt.sa !== undefined)
                                 {
                                    _lerpSa += (Number(_npPt.sa) - Number(pt.sa)) * _alpha;
                                 }
                                 wroteTransform = false;
                                 try
                                 {
                                    dwInner = dwPos["position"];
                                    if(dwInner != null)
                                    {
                                       dwInner[dwVxN] = _lerpBpx;
                                       dwInner[dwVyN] = _lerpBpy;
                                       wroteTransform = true;
                                    }
                                 }
                                 catch(edwT:Error)
                                 {
                                 }
                                 if(!wroteTransform)
                                 {
                                    dwPos[dwVxN] = _lerpBpx;
                                    dwPos[dwVyN] = _lerpBpy;
                                 }
                                 dwVelN = IxKeys.name("velocity");
                                 if(dwVelN != null && pt.bvx !== undefined && pt.bvy !== undefined)
                                 {
                                    try
                                    {
                                       dwVel = dwBody[dwVelN];
                                       if(dwVel != null)
                                       {
                                          dwVel[dwVxN] = _lerpBvx;
                                          dwVel[dwVyN] = _lerpBvy;
                                       }
                                    }
                                    catch(edwV:Error)
                                    {
                                    }
                                 }
                                 dwSwN = IxKeys.name("bodySweep");
                                 dwScN = IxKeys.name("sweepC");
                                 dwSaN = IxKeys.name("sweepA");
                                 if(dwSwN != null)
                                 {
                                    try
                                    {
                                       dwSw = dwBody[dwSwN];
                                       if(dwSw != null)
                                       {
                                          if(dwScN != null)
                                          {
                                             try
                                             {
                                                dwSc = dwSw[dwScN];
                                                if(dwSc != null)
                                                {
                                                   dwSc[dwVxN] = _lerpBpx;
                                                   dwSc[dwVyN] = _lerpBpy;
                                                }
                                             }
                                             catch(edwSc:Error)
                                             {
                                             }
                                          }
                                          if(dwSaN != null && pt.sa !== undefined)
                                          {
                                             if(!isNaN(_lerpSa) && Math.abs(_lerpSa) < 1000)
                                             {
                                                try
                                                {
                                                   dwSw[dwSaN] = _lerpSa;
                                                }
                                                catch(edwSa:Error)
                                                {
                                                }
                                             }
                                          }
                                       }
                                    }
                                    catch(edwSw:Error)
                                    {
                                    }
                                 }
                                 dwAvN = IxKeys.name("angularVel");
                                 if(dwAvN != null && pt.angVel !== undefined)
                                 {
                                    try
                                    {
                                       dwBody[dwAvN] = Number(pt.angVel);
                                    }
                                    catch(_eav:Error)
                                    {
                                    }
                                 }
                                 dwJfcN = IxKeys.name("jumpFrameCount");
                                 if(dwJfcN != null && pt.airFrames !== undefined && pt.airFrames != null)
                                 {
                                    try
                                    {
                                       dwLp[dwJfcN] = int(pt.airFrames);
                                    }
                                    catch(_ejfc:Error)
                                    {
                                    }
                                 }
                                 dwBfN = IxKeys.name("bodyFlags");
                                 if(dwBfN != null && pt.bodyFlags !== undefined && pt.bodyFlags != null)
                                 {
                                    try
                                    {
                                       dwBody[dwBfN] = uint(pt.bodyFlags);
                                    }
                                    catch(_ebf:Error)
                                    {
                                    }
                                 }
                                 if(_isJumpFieldName != null && pt.isJump !== undefined)
                                 {
                                    try
                                    {
                                       dwLp[_isJumpFieldName] = Boolean(pt.isJump);
                                    }
                                    catch(_eij:Error)
                                    {
                                    }
                                 }
                                 if(_movingRightName != null && pt.movingRight !== undefined)
                                 {
                                    try
                                    {
                                       dwLp[_movingRightName] = Boolean(pt.movingRight);
                                    }
                                    catch(_emr:Error)
                                    {
                                    }
                                 }
                                 if(_movingLeftName != null && pt.movingLeft !== undefined)
                                 {
                                    try
                                    {
                                       dwLp[_movingLeftName] = Boolean(pt.movingLeft);
                                    }
                                    catch(_eml:Error)
                                    {
                                    }
                                 }
                                 if(_isDownName != null && pt.isDown !== undefined)
                                 {
                                    try
                                    {
                                       dwLp[_isDownName] = Boolean(pt.isDown);
                                    }
                                    catch(_eid:Error)
                                    {
                                    }
                                 }
                                 if(_staticSideName != null && pt.staticSide !== undefined)
                                 {
                                    try
                                    {
                                       dwLp[_staticSideName] = Boolean(pt.staticSide);
                                    }
                                    catch(_ess:Error)
                                    {
                                    }
                                 }
                                 try
                                 {
                                    _postX = Number(dwLp.x);
                                    _postY = Number(dwLp.y);
                                    if(_postX < -50 || _postX > 3000 || _postY < -50 || _postY > 2000)
                                    {
                                       IxLog.push("[anchor] REVERT off-map write f=" + playbackIndex + " landed=(" + int(_postX) + "," + int(_postY) + ")" + " restoring to (" + _preBpx.toFixed(2) + "," + _preBpy.toFixed(2) + ")");
                                       try
                                       {
                                          _rvInner = dwPos["position"];
                                          if(_rvInner != null)
                                          {
                                             _rvInner[dwVxN] = _preBpx;
                                             _rvInner[dwVyN] = _preBpy;
                                          }
                                          else
                                          {
                                             dwPos[dwVxN] = _preBpx;
                                             dwPos[dwVyN] = _preBpy;
                                          }
                                       }
                                       catch(_erv:Error)
                                       {
                                       }
                                       if(dwVelN != null)
                                       {
                                          try
                                          {
                                             _rvVel = dwBody[dwVelN];
                                             if(_rvVel != null)
                                             {
                                                _rvVel[dwVxN] = _preBvx;
                                                _rvVel[dwVyN] = _preBvy;
                                             }
                                          }
                                          catch(_ervv:Error)
                                          {
                                          }
                                       }
                                    }
                                 }
                                 catch(_ers:Error)
                                 {
                                 }
                                 if(gapFrame || driftMag >= 1 || playbackIndex % 30 == 0)
                                 {
                                    _reason = gapFrame ? "gap" : (driftMag >= 3 ? "big-drift" : (driftMag >= 1 ? "med-drift" : "playback"));
                                    IxLog.push("[anchor] f=" + playbackIndex + " drift=" + driftMag.toFixed(2) + " reason=" + _reason + (gapFrame ? " (gap=" + int(pt.gapDt) + "ms)" : ""));
                                 }
                              }
                           }
                        }
                     }
                  }
               }
               catch(edw:Error)
               {
               }
            }
            driftLp = IxKeys.player();
            if(driftLp != null)
            {
               curPX = Number(driftLp.x);
               curPY = Number(driftLp.y);
               recPX = injX;
               recPY = injY;
               if(pt.bpx !== undefined && pt.bpy !== undefined)
               {
                  try
                  {
                     driftBodyN = IxKeys.name("body");
                     driftPosN = IxKeys.name("position");
                     driftVxN = IxKeys.name("Vec2_x");
                     driftVyN = IxKeys.name("Vec2_y");
                     if(driftBodyN != null && driftPosN != null && driftVxN != null && driftVyN != null)
                     {
                        driftBody = driftLp[driftBodyN];
                        if(driftBody != null)
                        {
                           driftPos = driftBody[driftPosN];
                           if(driftPos != null)
                           {
                              curPX = Number(driftPos[driftVxN]);
                              curPY = Number(driftPos[driftVyN]);
                              recPX = Number(pt.bpx);
                              recPY = Number(pt.bpy);
                           }
                        }
                     }
                  }
                  catch(edp:Error)
                  {
                  }
               }
               driftX = recPX - curPX;
               driftY = recPY - curPY;
               driftMag = Math.sqrt(driftX * driftX + driftY * driftY);
               if(nowMs - _rpLastDriftLogMs >= 250 || driftMag > 30)
               {
                  IxLog.push("[replay-drift] f=" + playbackIndex + " rec=(" + int(injX) + "," + int(injY) + ")" + " actual=(" + int(curPX) + "," + int(curPY) + ")" + " drift=" + int(driftMag) + "px" + " vy=" + int(injVy));
                  _rpLastDriftLogMs = nowMs;
               }
               isAirborne = pt.isJump === true || pt.airFrames !== undefined && int(pt.airFrames) < 5;
               driftThreshold = 150;
               driftCooldown = 2000;
               if(_rpPostImpulseFrames == 0 && driftMag > driftThreshold && nowMs - _rpLastPktSentMs >= driftCooldown)
               {
                  epktX = int(Math.round(injX));
                  epktY = int(Math.round(injY));
                  epktVx = int(Math.round(injVx / 3));
                  epktVy = int(Math.round(injVy / 3));
                  IxNet.applyMovePlayer(epktX,epktY,false,epktVx,epktVy,false);
                  _rpLastPktSentMs = nowMs;
                  IxLog.push("[replay-drift] EMERGENCY SNAP f=" + playbackIndex + " drift=" + int(driftMag) + "px" + " (" + (isAirborne ? "airborne" : "grounded") + ")");
               }
            }
            if(playbackIndex < 5)
            {
               IxLog.push("[replay] f=" + playbackIndex + " t=" + pt.t + " x=" + int(injX) + " y=" + int(injY) + " anim=" + (pt.animFrame !== undefined ? int(pt.animFrame) : "?") + " scaleX=" + (pt.scaleX !== undefined ? Number(pt.scaleX) : "?"));
            }
         }
         if(isRecordingLocal)
         {
            lp = IxKeys.player();
            if(lp != null)
            {
               lt = getTimer() - _localRecordStartMs;
               lr = false;
               ll = false;
               lu = false;
               ld = false;
               leveClass = IxKeys.clazz("LeveC");
               if(leveClass != null)
               {
                  try
                  {
                     ksName = IxKeys.name("keyStates");
                     if(ksName != null && leveClass[ksName] != null)
                     {
                        ks = leveClass[ksName];
                        lr = ks[39] == true;
                        ll = ks[37] == true;
                        lu = ks[38] == true;
                        ld = ks[40] == true;
                     }
                  }
                  catch(ek:Error)
                  {
                  }
               }
               if(!lr && !ll && !lu && !ld)
               {
                  lmrN = IxKeys.name("MovingRight");
                  lmlN = IxKeys.name("MovingLeft");
                  if(lmrN != null)
                  {
                     try
                     {
                        lr = Boolean(lp[lmrN]);
                     }
                     catch(em:Error)
                     {
                     }
                  }
                  if(lmlN != null)
                  {
                     try
                     {
                        ll = Boolean(lp[lmlN]);
                     }
                     catch(em:Error)
                     {
                     }
                  }
                  lidN = IxKeys.name("is_down");
                  if(lidN != null)
                  {
                     try
                     {
                        ld = Boolean(lp[lidN]);
                     }
                     catch(em:Error)
                     {
                     }
                  }
               }
               laf = 1;
               try
               {
                  laf = int(lp["currentFrame"]);
               }
               catch(ef:Error)
               {
               }
               recordedLocalPath.push({
                  "t":lt,
                  "x":lp.x,
                  "y":lp.y,
                  "vx":0,
                  "vy":0,
                  "keyRight":lr,
                  "keyLeft":ll,
                  "keyUp":lu,
                  "keyDown":ld,
                  "animFrame":laf
               });
               lcVx = 0;
               lcVy = 0;
               if(recordedLocalPath.length > 1)
               {
                  lPrev = recordedLocalPath[recordedLocalPath.length - 2];
                  lDt = lt - int(lPrev.t);
                  if(lDt > 0)
                  {
                     lcVx = (Number(lp.x) - Number(lPrev.x)) * 1000 / lDt;
                     lcVy = (Number(lp.y) - Number(lPrev.y)) * 1000 / lDt;
                     lCur2 = recordedLocalPath[recordedLocalPath.length - 1];
                     lCur2.vx = lcVx;
                     lCur2.vy = lcVy;
                  }
               }
               _localOutboundPackets.push({
                  "t":lt,
                  "x":lp.x,
                  "y":lp.y,
                  "vx":lcVx,
                  "vy":lcVy,
                  "packet_vx":int(Math.round(lcVx / 3)),
                  "packet_vy":int(Math.round(lcVy / 3))
               });
            }
         }
         if(isReplayingLocal)
         {
            if(recordedLocalPath.length == 0)
            {
               stopLocalReplay();
               return;
            }
            lrElapsed = getTimer() - _localReplayStartMs;
            while(_localPlaybackIndex + 1 < recordedLocalPath.length && int(recordedLocalPath[_localPlaybackIndex + 1].t) <= lrElapsed)
            {
               _loc3_ = int(_localPlaybackIndex + 1);
               _localPlaybackIndex = _loc3_;
            }
            if(_localPlaybackIndex >= recordedLocalPath.length)
            {
               stopLocalReplay();
               return;
            }
            lrp = recordedLocalPath[_localPlaybackIndex];
            lWantR = Boolean(lrp.keyRight);
            lWantL = Boolean(lrp.keyLeft);
            lWantU = Boolean(lrp.keyUp);
            lWantD = Boolean(lrp.keyDown);
            if(lWantR && !_localHeldR)
            {
               pressArrow(39);
               _localHeldR = true;
            }
            else if(!lWantR && _localHeldR)
            {
               releaseArrow(39);
               _localHeldR = false;
            }
            if(lWantL && !_localHeldL)
            {
               pressArrow(37);
               _localHeldL = true;
            }
            else if(!lWantL && _localHeldL)
            {
               releaseArrow(37);
               _localHeldL = false;
            }
            if(lWantU && !_localHeldU)
            {
               pressArrow(38);
               _localHeldU = true;
            }
            else if(!lWantU && _localHeldU)
            {
               releaseArrow(38);
               _localHeldU = false;
            }
            if(lWantD && !_localHeldD)
            {
               pressArrow(40);
               _localHeldD = true;
            }
            else if(!lWantD && _localHeldD)
            {
               releaseArrow(40);
               _localHeldD = false;
            }
            if(_localPlaybackIndex < 10)
            {
               IxLog.push("[localrp] frame=" + _localPlaybackIndex + " t=" + lrp.t + " kR=" + (lWantR ? 1 : 0) + " kL=" + (lWantL ? 1 : 0) + " kU=" + (lWantU ? 1 : 0) + " kD=" + (lWantD ? 1 : 0));
            }
         }
      }
      
      private static function findAnimMethods(param1:*) : void
      {
         var desc:XML = null;
         var v:XML = null;
         var m:XML = null;
         var crouchCands:Array = null;
         var m2:XML = null;
         var ixCrouch:String = null;
         var ixCrouch2:String = null;
         var cci:int = 0;
         var boolMethods:Array = null;
         var m3:XML = null;
         var ixAC:String = null;
         var ixMr:String = null;
         var ixMl:String = null;
         var ixDown:String = null;
         var ixSide:String = null;
         var ixJfld:String = null;
         var mc:* = undefined;
         var tf:int = 0;
         var mName:String = null;
         var params:XMLList = null;
         var pt1:String = null;
         var pt2:String = null;
         var m2Name:String = null;
         var p2:XMLList = null;
         var p2t1:String = null;
         var p2t2:String = null;
         var m3Name:String = null;
         var p3:XMLList = null;
         var aci:int = 0;
         var mrV:* = undefined;
         var mlV:* = undefined;
         var dV:* = undefined;
         var sV:* = undefined;
         var jV:* = undefined;
         var p:* = param1;
         if(_animMethodsFound || p == null)
         {
            return;
         }
         _animMethodsFound = true;
         try
         {
            desc = describeType(p);
            _animMovieClip = null;
            for each(v in desc..variable)
            {
               if(String(v.@type) == "flash.display::MovieClip")
               {
                  try
                  {
                     mc = p[String(v.@name)];
                     if(mc != null)
                     {
                        tf = int(mc["totalFrames"]);
                        IxLog.push("[anim] MC var: totalFrames=" + tf);
                        if(_animMovieClip == null || tf > _animMovieClip["totalFrames"])
                        {
                           _animMovieClip = mc;
                           _animMovieClipName = String(v.@name);
                        }
                     }
                  }
                  catch(emc:Error)
                  {
                     continue;
                  }
               }
            }
            if(_animMovieClip != null)
            {
               IxLog.push("[anim] Body MC: " + _animMovieClipName + " totalFrames=" + _animMovieClip["totalFrames"]);
            }
            else
            {
               IxLog.push("[anim] NO MovieClip variables found");
            }
            for each(m in desc..method)
            {
               mName = m.@name;
               params = m.parameter;
               if(params.length() == 2)
               {
                  pt1 = params[0].@type;
                  pt2 = params[1].@type;
                  if(pt1 == "Boolean" && pt2 == "int")
                  {
                     _isJumpName = mName;
                     IxLog.push("[anim] is_jump FOUND (Boolean,int): len=" + mName.length);
                     break;
                  }
               }
            }
            crouchCands = [];
            for each(m2 in desc..method)
            {
               m2Name = m2.@name;
               p2 = m2.parameter;
               if(p2.length() == 2)
               {
                  p2t1 = p2[0].@type;
                  p2t2 = p2[1].@type;
                  if(p2t1 == "Boolean" && p2t2 == "Boolean")
                  {
                     crouchCands.push(m2Name);
                  }
               }
            }
            ixCrouch = IxKeys.name("crouch");
            ixCrouch2 = IxKeys.name("crouch2");
            cci = 0;
            while(cci < crouchCands.length)
            {
               if(crouchCands[cci] == ixCrouch)
               {
                  _crouchName = crouchCands[cci];
               }
               if(crouchCands[cci] == ixCrouch2)
               {
                  _crouch2Name = crouchCands[cci];
               }
               cci++;
            }
            if(_crouchName == null && crouchCands.length >= 1)
            {
               _crouchName = crouchCands[0];
            }
            if(_crouch2Name == null && crouchCands.length >= 2)
            {
               _crouch2Name = crouchCands[1];
            }
            IxLog.push("[anim] crouch candidates=" + crouchCands.length + " (crouch=" + (_crouchName != null ? "OK" : "FAIL") + " crouch2=" + (_crouch2Name != null ? "OK" : "FAIL") + " ixMatch=" + (ixCrouch != null && _crouchName == ixCrouch ? "yes" : "no") + ")");
            boolMethods = [];
            for each(m3 in desc..method)
            {
               m3Name = m3.@name;
               p3 = m3.parameter;
               if(p3.length() == 1 && String(p3[0].@type) == "Boolean" && String(m3.@returnType) == "void")
               {
                  boolMethods.push(m3Name);
               }
            }
            IxLog.push("[anim] animation_course candidates: " + boolMethods.length);
            ixAC = IxKeys.name("animation_course");
            if(ixAC != null)
            {
               aci = 0;
               while(aci < boolMethods.length)
               {
                  if(boolMethods[aci] == ixAC)
                  {
                     _animCourseName = ixAC;
                     IxLog.push("[anim] animation_course RESOLVED via IxKeys (matches signature)");
                     break;
                  }
                  aci++;
               }
            }
            if(_animCourseName == null)
            {
               IxLog.push("[anim] animation_course UNRESOLVED — replay will drive walk anim via (8,3) packet velocity only");
            }
            _movingRightName = null;
            _movingLeftName = null;
            _isDownName = null;
            _staticSideName = null;
            _isJumpFieldName = null;
            ixMr = IxKeys.name("MovingRight");
            ixMl = IxKeys.name("MovingLeft");
            ixDown = IxKeys.name("is_down");
            ixSide = IxKeys.name("static_side");
            ixJfld = IxKeys.name("is_jump_field");
            if(ixMr != null)
            {
               try
               {
                  mrV = p[ixMr];
                  _movingRightName = ixMr;
               }
               catch(e4:Error)
               {
               }
            }
            if(ixMl != null)
            {
               try
               {
                  mlV = p[ixMl];
                  _movingLeftName = ixMl;
               }
               catch(e5:Error)
               {
               }
            }
            if(ixDown != null)
            {
               try
               {
                  dV = p[ixDown];
                  _isDownName = ixDown;
               }
               catch(e6:Error)
               {
               }
            }
            if(ixSide != null)
            {
               try
               {
                  sV = p[ixSide];
                  _staticSideName = ixSide;
               }
               catch(e7:Error)
               {
               }
            }
            if(ixJfld != null)
            {
               try
               {
                  jV = p[ixJfld];
                  _isJumpFieldName = ixJfld;
               }
               catch(e8:Error)
               {
               }
            }
            IxLog.push("[anim] SUMMARY: is_jump=" + (_isJumpName != null ? "OK" : "FAIL") + " crouch=" + (_crouchName != null ? "OK" : "FAIL") + " crouch2=" + (_crouch2Name != null ? "OK" : "FAIL") + " course=" + (_animCourseName != null ? "OK" : "SKIP") + " bodyMC=" + (_animMovieClip != null ? "OK(" + _animMovieClip["totalFrames"] + "fr)" : "FAIL") + " MR=" + (_movingRightName != null ? "OK" : "FAIL") + " ML=" + (_movingLeftName != null ? "OK" : "FAIL") + " isDown=" + (_isDownName != null ? "OK" : "FAIL") + " isJumpF=" + (_isJumpFieldName != null ? "OK" : "FAIL"));
         }
         catch(ef:Error)
         {
            IxLog.push("[anim] findAnimMethods error: " + ef.message);
         }
      }
      
      private static function runReplayAnimation(param1:Event) : void
      {
         var _loc2_:Object = null;
         var _loc3_:* = undefined;
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:Object = null;
         var _loc16_:Boolean = false;
         var _loc17_:Boolean = false;
         var _loc18_:Boolean = false;
         var _loc19_:Boolean = false;
         var _loc20_:Boolean = false;
         var _loc21_:Boolean = false;
         var _loc22_:Boolean = false;
         var _loc23_:Boolean = false;
         var _loc24_:Boolean = false;
         var _loc25_:int = 0;
         var _loc26_:int = 0;
         var _loc27_:Boolean = false;
         var _loc28_:Boolean = false;
         var _loc29_:Boolean = false;
         var _loc30_:Boolean = false;
         var _loc31_:Boolean = false;
         var _loc32_:int = 0;
         var _loc34_:Boolean = false;
         var _loc35_:Boolean = false;
         var _loc36_:Boolean = false;
         var _loc37_:Boolean = false;
         var _loc38_:Boolean = false;
         var _loc39_:Number = NaN;
         var _loc40_:Boolean = false;
         var _loc41_:int = 0;
         var _loc42_:Boolean = false;
         var _loc43_:int = 0;
         var _loc44_:Object = null;
         var _loc45_:Boolean = false;
         var _loc46_:Boolean = false;
         var _loc47_:Boolean = false;
         var _loc48_:Boolean = false;
         var _loc49_:Boolean = false;
         if(fakeTpPinned)
         {
            if(IxKeys.isDead() || IxKeys.player() == null)
            {
               fakeTpPinned = false;
            }
            else
            {
               pinPlayerAt(fakeTpX,fakeTpY);
            }
         }
         if(!isReplaying || recordedPath.length == 0)
         {
            return;
         }
         if(playbackIndex < 0 || playbackIndex >= recordedPath.length)
         {
            return;
         }
         _loc2_ = recordedPath[playbackIndex];
         _loc3_ = IxKeys.player();
         if(_loc3_ == null)
         {
            return;
         }
         if(!_animMethodsFound)
         {
            findAnimMethods(_loc3_);
         }
         _loc4_ = _animCourseName;
         _loc5_ = _isJumpName;
         _loc6_ = _crouchName;
         _loc7_ = _crouch2Name;
         if(_loc4_ == null)
         {
            _loc4_ = IxKeys.name("animation_course");
         }
         if(_loc5_ == null)
         {
            _loc5_ = IxKeys.name("jump");
         }
         if(_loc6_ == null)
         {
            _loc6_ = IxKeys.name("crouch");
         }
         if(_loc7_ == null)
         {
            _loc7_ = IxKeys.name("crouch2");
         }
         var _loc8_:String = _movingRightName;
         var _loc9_:String = _movingLeftName;
         var _loc10_:String = _isDownName;
         var _loc11_:String = _staticSideName;
         var _loc12_:String = _isJumpFieldName;
         _loc13_ = Number(_loc2_.vx);
         _loc14_ = Number(_loc2_.vy);
         _loc15_ = _loc2_;
         if(playbackIndex + 1 < recordedPath.length)
         {
            _loc15_ = recordedPath[playbackIndex + 1];
         }
         _loc16_ = _loc15_.keyR !== undefined && _loc15_.keyR !== null;
         if(_loc16_)
         {
            _loc17_ = Boolean(_loc15_.keyR);
            _loc18_ = Boolean(_loc15_.keyL);
            _loc19_ = Boolean(_loc15_.keyU);
            _loc20_ = Boolean(_loc15_.keyD);
         }
         else
         {
            _loc34_ = Boolean(_loc15_.movingRight);
            _loc35_ = Boolean(_loc15_.movingLeft);
            if(_loc34_ == _rpPrevMR)
            {
               _loc36_ = _loc34_;
            }
            else
            {
               _loc36_ = _rpHeldR;
            }
            if(_loc35_ == _rpPrevML)
            {
               _loc37_ = _loc35_;
            }
            else
            {
               _loc37_ = _rpHeldL;
            }
            _rpPrevMR = _loc34_;
            _rpPrevML = _loc35_;
            _loc17_ = _loc36_;
            _loc18_ = _loc37_;
            _loc38_ = Boolean(_loc15_.isJump);
            _loc39_ = Number(_loc15_.y) - Number(_loc2_.y);
            _loc40_ = _loc39_ < -35;
            if(_loc38_ && !_rpPrevIsJump || _loc40_)
            {
               _rpJumpTapStartMs = getTimer();
            }
            _rpPrevIsJump = _loc38_;
            _loc41_ = getTimer() - _rpJumpTapStartMs;
            _loc42_ = Number(_loc15_.bvy) < 0;
            _loc19_ = _rpJumpTapStartMs > 0 && _loc41_ < 900 && _loc38_ && (_loc42_ || _loc41_ < 100);
            if(!_loc19_ && _rpJumpTapStartMs > 0 && !(_loc38_ && !_rpPrevIsJump))
            {
               _rpJumpTapStartMs = -1;
            }
            _loc20_ = Boolean(_loc15_.isDown);
         }
         if(_loc17_ && _loc18_)
         {
            if(_loc13_ > 0)
            {
               _loc18_ = false;
            }
            else
            {
               _loc17_ = false;
            }
         }
         _loc21_ = _rpHeldR;
         _loc22_ = _rpHeldL;
         _loc23_ = _rpHeldU;
         _loc24_ = _rpHeldD;
         _loc25_ = _rpLastKeyedFrame + 1;
         _loc26_ = playbackIndex + 1;
         if(_loc26_ >= recordedPath.length)
         {
            _loc26_ = recordedPath.length - 1;
         }
         if(_loc25_ < 0)
         {
            _loc25_ = 0;
         }
         _loc27_ = _loc21_;
         _loc28_ = _loc22_;
         _loc29_ = _loc23_;
         _loc30_ = _loc24_;
         _loc31_ = _kevTimer != null && _kevTimer.running;
         if(_loc31_)
         {
            _loc27_ = _rpHeldR;
            _loc28_ = _rpHeldL;
            _loc29_ = _rpHeldU;
            _loc30_ = _rpHeldD;
            _rpLastKeyedFrame = _loc26_;
         }
         else
         {
            _loc43_ = _loc25_;
            while(_loc43_ <= _loc26_)
            {
               if(!(_loc43_ < 0 || _loc43_ >= recordedPath.length))
               {
                  _loc44_ = recordedPath[_loc43_];
                  _loc49_ = _loc44_.keyR !== undefined && _loc44_.keyR !== null;
                  if(_loc49_)
                  {
                     _loc45_ = Boolean(_loc44_.keyR);
                     _loc46_ = Boolean(_loc44_.keyL);
                     _loc47_ = Boolean(_loc44_.keyU);
                     _loc48_ = Boolean(_loc44_.keyD);
                  }
                  else
                  {
                     _loc45_ = Boolean(_loc44_.movingRight);
                     _loc46_ = Boolean(_loc44_.movingLeft);
                     _loc47_ = Boolean(_loc44_.isJump);
                     _loc48_ = Boolean(_loc44_.isDown);
                  }
                  if(_loc45_ && _loc46_)
                  {
                     if(Number(_loc44_.vx) > 0)
                     {
                        _loc46_ = false;
                     }
                     else
                     {
                        _loc45_ = false;
                     }
                  }
                  if(_loc45_ != _loc27_)
                  {
                     if(_loc45_)
                     {
                        holdKeyDown(39);
                     }
                     else
                     {
                        holdKeyUp(39);
                     }
                     _loc27_ = _loc45_;
                  }
                  if(_loc46_ != _loc28_)
                  {
                     if(_loc46_)
                     {
                        holdKeyDown(37);
                     }
                     else
                     {
                        holdKeyUp(37);
                     }
                     _loc28_ = _loc46_;
                  }
                  if(_loc47_ != _loc29_)
                  {
                     if(_loc47_)
                     {
                        holdKeyDown(38);
                     }
                     else
                     {
                        holdKeyUp(38);
                     }
                     _loc29_ = _loc47_;
                  }
                  if(_loc48_ != _loc30_)
                  {
                     if(_loc48_)
                     {
                        holdKeyDown(40);
                     }
                     else
                     {
                        holdKeyUp(40);
                     }
                     _loc30_ = _loc48_;
                  }
               }
               _loc43_++;
            }
         }
         _rpLastKeyedFrame = _loc26_;
         _loc17_ = _loc27_;
         _loc18_ = _loc28_;
         _loc19_ = _loc29_;
         _loc20_ = _loc30_;
         _loc32_ = _loc17_ ? 1 : (_loc18_ ? -1 : 0);
         var _loc33_:int = _loc21_ ? 1 : (_loc22_ ? -1 : 0);
         _rpHeldR = _loc17_;
         _rpHeldL = _loc18_;
         _rpHeldU = _loc19_;
         _rpHeldD = _loc20_;
         _rpAnimDir = _loc32_;
         _rpAnimJump = _loc19_;
         _rpAnimDown = _loc20_;
         if(playbackIndex < 3 || _loc21_ != _loc17_ || _loc22_ != _loc18_ || _loc23_ != _loc19_ || _loc24_ != _loc20_)
         {
            IxLog.push("[replay-anim] f=" + playbackIndex + " R:" + (_loc21_ ? 1 : 0) + "->" + (_loc17_ ? 1 : 0) + " L:" + (_loc22_ ? 1 : 0) + "->" + (_loc18_ ? 1 : 0) + " U:" + (_loc23_ ? 1 : 0) + "->" + (_loc19_ ? 1 : 0) + " D:" + (_loc24_ ? 1 : 0) + "->" + (_loc20_ ? 1 : 0) + " y=" + int(_loc2_.y) + " vy=" + int(_loc14_));
         }
      }
      
      private static function resetAnimClip() : void
      {
         _animCourseName = null;
         _isJumpName = null;
         _crouchName = null;
         _crouch2Name = null;
         _animMethodsFound = false;
         _animMovieClip = null;
         _animMovieClipName = null;
         _movingRightName = null;
         _movingLeftName = null;
         _isDownName = null;
         _staticSideName = null;
         _isJumpFieldName = null;
         _rpAnimDir = 0;
         _rpAnimJump = false;
         _rpAnimDown = false;
      }
      
      private static function dumpDisplayTree(param1:*, param2:int, param3:int) : String
      {
         var result:String = null;
         var indent:String = null;
         var s:int = 0;
         var typeName:String = null;
         var frames:int = 0;
         var curFrame:int = 0;
         var curLabel:String = null;
         var w:Number = NaN;
         var h:Number = NaN;
         var numKids:int = 0;
         var i:int = 0;
         var child:* = undefined;
         var obj:* = param1;
         var depth:int = param2;
         var maxDepth:int = param3;
         if(obj == null || depth > maxDepth)
         {
            return "";
         }
         result = "";
         indent = "";
         s = 0;
         while(s < depth)
         {
            indent += "  ";
            s++;
         }
         typeName = "?";
         frames = -1;
         curFrame = -1;
         curLabel = "";
         w = 0;
         h = 0;
         numKids = 0;
         try
         {
            typeName = getQualifiedClassName(obj);
         }
         catch(e:Error)
         {
         }
         try
         {
            frames = int(obj["totalFrames"]);
         }
         catch(e2:Error)
         {
         }
         try
         {
            curFrame = int(obj["currentFrame"]);
         }
         catch(e3:Error)
         {
         }
         try
         {
            curLabel = String(obj["currentLabel"]);
         }
         catch(e4:Error)
         {
         }
         try
         {
            w = Number(obj["width"]);
         }
         catch(e5:Error)
         {
         }
         try
         {
            h = Number(obj["height"]);
         }
         catch(e6:Error)
         {
         }
         try
         {
            numKids = int(obj["numChildren"]);
         }
         catch(e7:Error)
         {
         }
         result += indent + "[" + depth + "] " + typeName + " frames=" + frames + " cur=" + curFrame + " label=\'" + curLabel + "\'" + " size=" + int(w) + "x" + int(h) + " kids=" + numKids + "\n";
         if(numKids > 0)
         {
            i = 0;
            while(i < numKids && i < 30)
            {
               try
               {
                  child = obj["getChildAt"](i);
                  result += dumpDisplayTree(child,depth + 1,maxDepth);
               }
               catch(ec:Error)
               {
                  result += indent + "  [child " + i + " err]\n";
               }
               i++;
            }
         }
         return result;
      }
   }
}

