package ixlix
{
   import coms.bit101.components.CheckBox;
   import coms.bit101.components.InputText;
   import coms.bit101.components.Label;
   import coms.bit101.components.Panel;
   import coms.bit101.components.PushButton;
   import coms.bit101.components.Slider;
   import coms.bit101.components.Style;
   import coms.bit101.components.Tooltip;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.GradientType;
   import flash.display.Graphics;
   import flash.display.InteractiveObject;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.geom.Matrix;
   import flash.net.SharedObject;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.getQualifiedClassName;
   import flash.utils.getTimer;
   
   public class IxPanel extends Sprite
   {
      
      private static const WIN_W:int = 390;
      
      private static const TITLE_H:int = 28;
      
      private static const MENU_H:int = 320;
      
      private static const WIN_H:int = TITLE_H + MENU_H;
      
      private static const NATIVE_W:int = 383;
      
      private static const NATIVE_H:int = 320;
      
      private static const NATIVE_X:int = 377;
      
      private static const NATIVE_Y:int = 66;
      
      private static const NATIVE_TIMEOUT:int = 1800;
      
      private static const BEVEL_LIGHT:int = 6986914;
      
      private static const BEVEL_DARK:int = 1384739;
      
      private static const TITLE_TOP:int = 3360922;
      
      private static const TITLE_BOT:int = 1779798;
      
      private static const ICON_LIT:int = 12502340;
      
      private static const FM_WIN:int = 0;
      
      private static const FM_DIE:int = 1;
      
      private static const FM_MOVE:int = 2;
      
      private static const RECORDER_TAB:int = 3;
      
      private static var _tabSettings:Class = IxPanel__tabSettings;
      
      private static var _icoStandard:Class = IxPanel__icoStandard;
      
      private static var _icoFarm:Class = IxPanel__icoFarm;
      
      private static var _icoShaman:Class = IxPanel__icoShaman;
      
      private static var _icoGenetic:Class = IxPanel__icoGenetic;
      
      private static var _icoRecorder:Class = IxPanel__icoRecorder;
      
      private static const FARM_TIME_MIN:int = 5400;
      
      private var _stage:Stage;
      
      private var _bitPanel:Panel;
      
      private var _nativeUi:DisplayObjectContainer;
      
      private var _native:Boolean = false;
      
      private var _windowBuilt:Boolean = false;
      
      private var _winWait:int = 0;
      
      private var _menuUi:Sprite;
      
      private var _forms:Array = [];
      
      private var _tabBtns:Array = [];
      
      private var _tabDivider:Shape;
      
      private var cbTeleport:CheckBox;
      
      private var cbFakeTeleport:CheckBox;
      
      private var cbFly:CheckBox;
      
      private var cbInstantWin:CheckBox;
      
      private var cbImmortal:CheckBox;
      
      private var cbKill:CheckBox;
      
      private var cbAutoWin:CheckBox;
      
      private var cbAutoDie:CheckBox;
      
      private var cbAutoMove:CheckBox;
      
      private var cbMinMice:CheckBox;
      
      private var cbMaxMice:CheckBox;
      
      private var cbMaxWin:CheckBox;
      
      private var cbCollectBox:CheckBox;
      
      private var cbStopFarm:CheckBox;
      
      private var cbChangeRoom:CheckBox;
      
      private var cbExit:CheckBox;
      
      private var ipMinMice:InputText;
      
      private var ipMaxMice:InputText;
      
      private var ipMaxWin:InputText;
      
      private var ipFarmTime:InputText;
      
      private var lbWinCount:Label;
      
      private var pbStart:PushButton;
      
      private var pbShowPage1:PushButton;
      
      private var pbShowPage2:PushButton;
      
      private var pbShowPage3:PushButton;
      
      private var farmPage1:Sprite;
      
      private var farmPage2:Sprite;
      
      private var farmPage3:Sprite;
      
      private var cbAntiMod:CheckBox;
      
      private var _farmStarted:Boolean = false;
      
      private var _winCount:int = 0;
      
      private var _farmMode:int = 0;
      
      private var ipTeleport:InputText;
      
      private var ipFakeTeleport:InputText;
      
      private var ipFly:InputText;
      
      private var ipInstantWin:InputText;
      
      private var ipPortalBlue:InputText;
      
      private var ipPortalOrange:InputText;
      
      private var lbHotkeyErr:Label;
      
      private var _kcTeleport:int = 70;
      
      private var _kcFakeTeleport:int = 86;
      
      private var _kcFly:int = 87;
      
      private var _kcWin:int = 88;
      
      private var ipRecordTarget:InputText;
      
      private var pbRecord:PushButton;
      
      private var pbReplay:PushButton;
      
      private var lbRecordStatus:Label;
      
      private var cbRocketMouse:CheckBox;
      
      private var cbSpeedyBalloon:CheckBox;
      
      private var cbFastCreating:CheckBox;
      
      private var cbDivineMode:CheckBox;
      
      private var cbConjuration:CheckBox;
      
      private var cbPortal:CheckBox;
      
      private var ipSpawnType:InputText;
      
      private var cbSpawnGhost:CheckBox;
      
      private var _shiftSpawning:Boolean = false;
      
      private var _lastSpawnMs:int = 0;
      
      private var _conjureDragging:Boolean = false;
      
      private var _lastConjMs:int = 0;
      
      private var cbGSpeed:CheckBox;
      
      private var sbGSpeed:Slider;
      
      private var cbGJump:CheckBox;
      
      private var sbGJump:Slider;
      
      private var cbGAgility:CheckBox;
      
      private var sbGAgility:Slider;
      
      private var cbGMouseSize:CheckBox;
      
      private var sbGMouseSize:Slider;
      
      private var cbGCheeseSize:CheckBox;
      
      private var sbGCheeseSize:Slider;
      
      private var cbGInterfaceOpacity:CheckBox;
      
      private var sbGInterfaceOpacity:Slider;
      
      private var cbGHidePlayers:CheckBox;
      
      private var _tab:int = 0;
      
      private var _recorderRevealed:Boolean = false;
      
      private var _frames:int = 0;
      
      private var _dragging:Boolean = false;
      
      private var _dx:Number = 0;
      
      private var _dy:Number = 0;
      
      private var _keyArmed:Boolean = false;
      
      private var _readyFrame:int = -1;
      
      private var _setY:int = 10;
      
      public function IxPanel(param1:Stage)
      {
         var _loc3_:Sprite = null;
         super();
         this._stage = param1;
         try
         {
            Style.setStyle(Style.TRANSFORMICE);
         }
         catch(e:Error)
         {
         }
         this._menuUi = new Sprite();
         var _loc2_:int = 0;
         while(_loc2_ < 6)
         {
            _loc3_ = new Sprite();
            _loc3_.visible = false;
            this._menuUi.addChild(_loc3_);
            this._forms.push(_loc3_);
            _loc2_++;
         }
         this.buildStandard(this._forms[0] as Sprite);
         this.buildFarm(this._forms[1] as Sprite);
         this.buildSettings(this._forms[2] as Sprite);
         this.buildRecorder(this._forms[3] as Sprite);
         this.buildShaman(this._forms[4] as Sprite);
         this.buildGenetic(this._forms[5] as Sprite);
         this.buildTabs();
         this.loadHotkeys();
         this.applyHotkeys(false);
         this.selectTab(1);
         this._stage.addEventListener(MouseEvent.MOUSE_UP,this.onDragStop);
         this._stage.addEventListener(MouseEvent.MOUSE_MOVE,this.onDragMove);
         this._stage.addEventListener(Event.ENTER_FRAME,this.onFrame);
      }
      
      private function buildWindow() : Boolean
      {
         var verbose:Boolean = false;
         this._native = false;
         if(IxKeys.ready() && IxKeys.keysLoaded())
         {
            verbose = this._winWait <= 30 || this._winWait % 150 == 0;
            try
            {
               this._native = this.buildNativeWindow(verbose);
            }
            catch(e:Error)
            {
               _native = false;
               if(verbose)
               {
                  IxLog.push("[panel] native window threw: " + e.message);
               }
            }
            if(this._native)
            {
               this.x = 0;
               this.y = 0;
               IxLog.push("[panel] game-native window OK (ui_element_class @ " + NATIVE_X + "," + NATIVE_Y + ")");
               return true;
            }
         }
         if(this._winWait > NATIVE_TIMEOUT)
         {
            this.x = 14;
            this.y = 14;
            this.buildBit101Window();
            IxLog.push("[panel] using bit101 fallback window (native unavailable after " + this._winWait + " frames)");
            return true;
         }
         return false;
      }
      
      private function buildNativeWindow(param1:Boolean = true) : Boolean
      {
         var closeFn:Function;
         var ui:Object = null;
         var self:IxPanel = null;
         var prep:Object = null;
         var verbose:Boolean = param1;
         var uiCls:Class = IxKeys.clazz("ui_element_class");
         var prepCls:Class = IxKeys.clazz("prep_ui_class");
         var setPrepUi:String = IxKeys.name("set_prep_ui");
         var prepInst:String = IxKeys.name("prep_ui1_instance");
         var setBox:String = IxKeys.name("set_box");
         var setDrag:String = IxKeys.name("set_draggable");
         if(uiCls == null || prepCls == null || setPrepUi == null || prepInst == null || setBox == null || setDrag == null)
         {
            if(verbose)
            {
               IxLog.push("[panel] native keys unresolved (uiCls=" + (uiCls != null) + " prepCls=" + (prepCls != null) + ") -> retry/fallback");
            }
            return false;
         }
         try
         {
            ui = new uiCls(NATIVE_W,NATIVE_H);
         }
         catch(e1:Error)
         {
            if(verbose)
            {
               IxLog.push("[panel] native FAIL @ new ui_element_class: " + e1.message);
            }
            return false;
         }
         if(ui == null || !(ui is DisplayObjectContainer))
         {
            if(verbose)
            {
               IxLog.push("[panel] native FAIL: ui not a DisplayObjectContainer (" + getQualifiedClassName(ui) + ")");
            }
            return false;
         }
         try
         {
            prep = prepCls[prepInst];
            ui[setPrepUi](prep,15);
         }
         catch(e2:Error)
         {
            if(verbose)
            {
               IxLog.push("[panel] native FAIL @ set_prep_ui: " + e2.message);
            }
            return false;
         }
         ui.x = NATIVE_X;
         ui.y = NATIVE_Y;
         self = this;
         closeFn = function(... rest):void
         {
            self.visible = false;
         };
         try
         {
            ui[setBox]("qimy TFM · Lushvae",closeFn,11);
         }
         catch(e3:Error)
         {
            if(verbose)
            {
               IxLog.push("[panel] native FAIL @ set_box (game UI assets not ready yet?): " + e3.message);
            }
            return false;
         }
         try
         {
            ui[setDrag]();
         }
         catch(e4:Error)
         {
            if(verbose)
            {
               IxLog.push("[panel] set_draggable warn: " + e4.message);
            }
         }
         IxLog.push("[panel] native window built OK (real TFM ui_element_class)");
         this._nativeUi = ui as DisplayObjectContainer;
         this._menuUi.x = 6;
         this._menuUi.y = 30;
         this._nativeUi.addChild(this._menuUi);
         this.setShape(this._menuUi,0,0,true,NATIVE_W - 12);
         this.repositionTabs(NATIVE_H - 30);
         this.addChild(this._nativeUi as DisplayObject);
         return true;
      }
      
      private function buildBit101Window() : void
      {
         var bar:Sprite;
         var g:Graphics;
         var m:Matrix;
         var title:Label;
         var closeBtn:Sprite;
         var cg:Graphics;
         var close:Label;
         this._bitPanel = new Panel(this,0,0);
         this._bitPanel.afficherFond = true;
         this._bitPanel.couleurFond = Style.FOND_FENETRE;
         this._bitPanel.effetBiseau = true;
         this._bitPanel.setSize(WIN_W,WIN_H);
         bar = new Sprite();
         g = bar.graphics;
         m = new Matrix();
         m.createGradientBox(WIN_W,TITLE_H,Math.PI / 2,0,0);
         g.beginGradientFill(GradientType.LINEAR,[TITLE_TOP,TITLE_BOT],[1,1],[0,255],m);
         g.drawRoundRectComplex(0,0,WIN_W,TITLE_H,3,3,0,0);
         g.endFill();
         g.lineStyle(1,BEVEL_LIGHT,0.5);
         g.moveTo(1,TITLE_H - 1);
         g.lineTo(WIN_W - 1,TITLE_H - 1);
         this._bitPanel.addChild(bar);
         title = new Label(bar,10,3,"qimy TFM · Lushvae");
         title.formatage(Style.TEXTE_TITRE_FENETRE);
         title.draw();
         closeBtn = new Sprite();
         closeBtn.x = WIN_W - 24;
         closeBtn.y = 4;
         cg = closeBtn.graphics;
         cg.lineStyle(1,BEVEL_DARK);
         cg.beginFill(5909032);
         cg.drawRoundRect(0,0,18,18,5);
         cg.endFill();
         this._bitPanel.addChild(closeBtn);
         close = new Label(closeBtn,3,0,"X",-1,14706511);
         close.formatage(new TextFormat("Tahoma",15,15771534,true));
         close.draw();
         closeBtn.mouseEnabled = true;
         closeBtn.buttonMode = true;
         Style.effetLumiere(closeBtn,true,true);
         closeBtn.addEventListener(MouseEvent.CLICK,function(param1:MouseEvent):void
         {
            visible = false;
         });
         bar.addEventListener(MouseEvent.MOUSE_DOWN,this.onDragStart);
         this._menuUi.x = 0;
         this._menuUi.y = TITLE_H;
         this._bitPanel.addChild(this._menuUi);
         this.repositionTabs(WIN_H - TITLE_H);
         this.setShape(this._menuUi,0,0,true,WIN_W);
         this.drawBevelFrame();
      }
      
      private function drawBevelFrame() : void
      {
         var _loc1_:Shape = new Shape();
         var _loc2_:Graphics = _loc1_.graphics;
         _loc2_.lineStyle(1,BEVEL_DARK,0.9);
         _loc2_.drawRoundRectComplex(0,0,WIN_W,WIN_H,3,3,3,3);
         _loc2_.lineStyle(1,BEVEL_LIGHT);
         _loc2_.moveTo(1,WIN_H - 3);
         _loc2_.lineTo(1,3);
         _loc2_.lineTo(WIN_W - 3,1);
         _loc2_.lineStyle(1,BEVEL_DARK);
         _loc2_.moveTo(2,WIN_H - 2);
         _loc2_.lineTo(WIN_W - 2,WIN_H - 2);
         _loc2_.lineTo(WIN_W - 2,2);
         this._bitPanel.addChild(_loc1_);
      }
      
      private function buildTabs() : void
      {
         this._tabDivider = this.setShape(this._menuUi,-4,MENU_H - 47,true,390);
         var _loc1_:Array = ["Standard","Farm","Settings","Recorder","Shaman","Genetic"];
         var _loc2_:int = MENU_H - 40;
         var _loc3_:int = 0;
         while(_loc3_ < _loc1_.length)
         {
            this.makeBadge(_loc3_,String(_loc1_[_loc3_]),0,_loc2_);
            _loc3_++;
         }
         this.relayoutTabs();
      }
      
      private function relayoutTabs() : void
      {
         var _loc3_:Sprite = null;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         while(_loc2_ < this._tabBtns.length)
         {
            _loc3_ = this._tabBtns[_loc2_] as Sprite;
            if(_loc2_ == RECORDER_TAB && !this._recorderRevealed)
            {
               _loc3_.visible = false;
            }
            else
            {
               _loc3_.visible = true;
               _loc3_.x = 4 + _loc1_ * 56;
               _loc1_++;
            }
            _loc2_++;
         }
      }
      
      private function toggleRecorderTab() : void
      {
         this._recorderRevealed = !this._recorderRevealed;
         this.relayoutTabs();
         if(this._recorderRevealed)
         {
            this.visible = true;
            this.selectTab(RECORDER_TAB);
         }
         else if(this._tab == RECORDER_TAB)
         {
            this.selectTab(1);
         }
      }
      
      private function repositionTabs(param1:int) : void
      {
         var _loc2_:int = param1 - 42;
         var _loc3_:int = 0;
         while(_loc3_ < this._tabBtns.length)
         {
            (this._tabBtns[_loc3_] as Sprite).y = _loc2_;
            _loc3_++;
         }
         if(this._tabDivider != null)
         {
            this._tabDivider.y = _loc2_ - 8;
         }
      }
      
      private function makeBadge(param1:int, param2:String, param3:int, param4:int) : void
      {
         var _loc8_:Graphics = null;
         var _loc9_:Label = null;
         var _loc5_:Sprite = new Sprite();
         _loc5_.x = param3;
         _loc5_.y = param4;
         var _loc6_:Graphics = _loc5_.graphics;
         _loc6_.beginFill(0,0);
         _loc6_.drawRect(0,0,40,40);
         _loc6_.endFill();
         var _loc7_:DisplayObject = this.makeAssetIcon(param1);
         if(_loc7_ != null)
         {
            if(_loc7_ is InteractiveObject)
            {
               (_loc7_ as InteractiveObject).mouseEnabled = false;
            }
            if(_loc7_ is DisplayObjectContainer)
            {
               (_loc7_ as DisplayObjectContainer).mouseChildren = false;
            }
            _loc5_.addChild(_loc7_);
         }
         else
         {
            _loc8_ = _loc5_.graphics;
            _loc8_.lineStyle(1,BEVEL_DARK);
            _loc8_.beginFill(Style.FOND_FENETRE);
            _loc8_.drawRoundRect(0,0,40,40,6);
            _loc8_.endFill();
            _loc9_ = new Label(_loc5_,2,12,param2.substr(0,4),-1,ICON_LIT);
            _loc9_.mouseEnabled = false;
            _loc9_.draw();
         }
         _loc5_.buttonMode = true;
         _loc5_.mouseChildren = true;
         Style.effetLumiere(_loc5_,true,true);
         _loc5_.addEventListener(MouseEvent.CLICK,this.onTabClick);
         try
         {
            new Tooltip(_loc5_,param2);
         }
         catch(e:Error)
         {
         }
         this._menuUi.addChild(_loc5_);
         this._tabBtns.push(_loc5_);
      }
      
      private function makeAssetIcon(param1:int) : DisplayObject
      {
         var idx:int = param1;
         try
         {
            if(idx == 0)
            {
               return new _icoStandard() as DisplayObject;
            }
            if(idx == 1)
            {
               return new _icoFarm() as DisplayObject;
            }
            if(idx == 2)
            {
               return new _tabSettings() as DisplayObject;
            }
            if(idx == 3)
            {
               return new _icoRecorder() as DisplayObject;
            }
            if(idx == 4)
            {
               return new _icoShaman() as DisplayObject;
            }
            if(idx == 5)
            {
               return new _icoGenetic() as DisplayObject;
            }
         }
         catch(e:Error)
         {
            IxLog.push("[panel] tab icon " + idx + " failed: " + e.message);
         }
         return null;
      }
      
      private function fitInto(param1:DisplayObject, param2:Number, param3:Number) : void
      {
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         try
         {
            _loc4_ = param1.width;
            _loc5_ = param1.height;
            if(_loc4_ <= 0 || _loc5_ <= 0)
            {
               return;
            }
            _loc6_ = Math.min(param2 / _loc4_,param3 / _loc5_);
            if(_loc6_ > 1)
            {
               _loc6_ = 1;
            }
            param1.scaleX = _loc6_;
            param1.scaleY = _loc6_;
         }
         catch(e:Error)
         {
         }
      }
      
      private function onTabClick(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < this._tabBtns.length)
         {
            if(this._tabBtns[_loc2_] === param1.currentTarget)
            {
               this.selectTab(_loc2_);
               return;
            }
            _loc2_++;
         }
      }
      
      private function selectTab(param1:int) : void
      {
         this._tab = param1;
         var _loc2_:int = 0;
         while(_loc2_ < this._forms.length)
         {
            (this._forms[_loc2_] as Sprite).visible = _loc2_ == param1;
            (this._tabBtns[_loc2_] as Sprite).alpha = _loc2_ == param1 ? 1 : 0.4;
            _loc2_++;
         }
      }
      
      private function buildStandard(param1:Sprite) : void
      {
         var lbDelay:Label;
         var ipDelay:InputText;
         var p:Sprite = param1;
         this.cbTeleport = new CheckBox(p,10,10,"Teleport - [F]");
         this.cbFakeTeleport = new CheckBox(p,10,30,"Fake Teleport - [V]");
         this.cbFly = new CheckBox(p,10,50,"Fly - [W]");
         this.cbInstantWin = new CheckBox(p,10,70,"InstantWin - [X]",null,true,false);
         this.cbImmortal = new CheckBox(p,10,90,"Immortal");
         this.cbKill = new CheckBox(p,10,110,"/mort - [DEL]");
         this.cbKill.selected = true;
         this.cbFakeTeleport.addEventListener(MouseEvent.CLICK,function(param1:MouseEvent):void
         {
            if(!cbFakeTeleport.selected)
            {
               IxHacks.unpinFakeTeleport();
            }
         });
         lbDelay = new Label(p,210,30,"Delay (MS)");
         ipDelay = new InputText(p,lbDelay.x + lbDelay.width + 5,30,"10");
         ipDelay.width = 50;
         lbDelay.visible = false;
         ipDelay.visible = false;
         this.cbImmortal.addEventListener(MouseEvent.CLICK,function(param1:MouseEvent):void
         {
            IxHacks.immortal = cbImmortal.selected;
         });
      }
      
      private function buildFarm(param1:Sprite) : void
      {
         var lbFarmTime:Label;
         var pbReset:PushButton;
         var gn:Sprite;
         var p:Sprite = param1;
         this.farmPage1 = new Sprite();
         this.farmPage2 = new Sprite();
         this.farmPage3 = new Sprite();
         p.addChild(this.farmPage1);
         p.addChild(this.farmPage2);
         p.addChild(this.farmPage3);
         this.farmPage2.visible = false;
         this.farmPage3.visible = false;
         this.cbAutoWin = new CheckBox(this.farmPage1,10,10,"AutoWin",function(param1:MouseEvent):void
         {
            farmSelect(cbAutoWin,FM_WIN);
         },false);
         this.cbAutoWin.selected = true;
         this.cbAutoDie = new CheckBox(this.farmPage1,10,30,"AutoDie",function(param1:MouseEvent):void
         {
            farmSelect(cbAutoDie,FM_DIE);
         },false);
         this.cbAutoMove = new CheckBox(this.farmPage1,10,50,"AutoMove",function(param1:MouseEvent):void
         {
            farmSelect(cbAutoMove,FM_MOVE);
         },false);
         this.pbStart = new PushButton(this.farmPage1,225,10,"Start",function(param1:MouseEvent):void
         {
            _farmStarted = !_farmStarted;
            pbStart.basili2 = _farmStarted;
            IxHacks.farmStarted = _farmStarted;
            IxHacks.farmTimeMs = farmTimeMs();
            IxLog.push("[panel] farm " + (_farmStarted ? "STARTED" : "stopped") + " (FarmTime=" + IxHacks.farmTimeMs + "ms)");
         });
         this.pbStart.width = 150;
         lbFarmTime = new Label(this.farmPage1,225,30,"FarmTime:");
         this.ipFarmTime = new InputText(this.farmPage1,lbFarmTime.x + lbFarmTime.width + 5,30,"5400");
         this.ipFarmTime.width = 142 - lbFarmTime.width;
         this.lbWinCount = new Label(this.farmPage1,225,50,"win:0");
         pbReset = new PushButton(this.farmPage1,275,140,"reset win count",function(param1:MouseEvent):void
         {
            _winCount = 0;
            lbWinCount.text = "win:0";
         });
         this.pbShowPage1 = new PushButton(p,170,165,"Farm",function(param1:MouseEvent):void
         {
            showFarmPage(1);
         });
         this.pbShowPage1.width = 70;
         this.pbShowPage1.basili2 = true;
         this.pbShowPage2 = new PushButton(p,243,165,"Rules",function(param1:MouseEvent):void
         {
            showFarmPage(2);
         });
         this.pbShowPage2.width = 70;
         this.pbShowPage3 = new PushButton(p,316,165,"farmX",function(param1:MouseEvent):void
         {
            showFarmPage(3);
         });
         this.pbShowPage3.width = 70;
         this.cbMinMice = new CheckBox(this.farmPage2,10,10,"MinMice:");
         this.cbMaxMice = new CheckBox(this.farmPage2,10,30,"MaxMice:");
         this.cbMaxWin = new CheckBox(this.farmPage2,10,50,"MaxWin:");
         this.cbMaxWin.selected = true;
         this.cbCollectBox = new CheckBox(this.farmPage2,10,70,"Collect gift box");
         this.ipMinMice = new InputText(this.farmPage2,90,10,"0");
         this.ipMaxMice = new InputText(this.farmPage2,90,30,"0");
         this.ipMaxWin = new InputText(this.farmPage2,90,50,"260");
         this.ipMinMice.width = 60;
         this.ipMaxMice.width = 60;
         this.ipMaxWin.width = 60;
         gn = new Sprite();
         this.farmPage2.addChild(gn);
         this.cbStopFarm = new CheckBox(gn,265,10,"StopFarm",function(param1:MouseEvent):void
         {
            ruleActionSelect(cbStopFarm);
         },false);
         this.cbChangeRoom = new CheckBox(gn,265,30,"ChangeRoom",function(param1:MouseEvent):void
         {
            ruleActionSelect(cbChangeRoom);
         },false);
         this.cbExit = new CheckBox(gn,265,50,"Exit",function(param1:MouseEvent):void
         {
            ruleActionSelect(cbExit);
         },false);
         this.cbStopFarm.selected = true;
         this.setShape(this.farmPage2,252,8,false,50);
         this.cbAntiMod = new CheckBox(this.farmPage3,10,10,"Anti-Mod",function(param1:MouseEvent):void
         {
            IxHacks.antiMod = cbAntiMod.selected;
            IxLog.push("[panel] anti-mod " + (cbAntiMod.selected ? "ON" : "OFF"));
         },false);
         new Label(this.farmPage3,10,32,"Only while the auto-farm is running: checks /mod");
         new Label(this.farmPage3,10,46,"every 10s and prints \"mods online: …\" or \"no mod");
         new Label(this.farmPage3,10,60,"online\". If a mod is online, it stops the farm.");
      }
      
      private function showFarmPage(param1:int) : void
      {
         this.farmPage1.visible = param1 == 1;
         this.farmPage2.visible = param1 == 2;
         this.farmPage3.visible = param1 == 3;
         if(this.pbShowPage1 != null)
         {
            this.pbShowPage1.basili2 = param1 == 1;
         }
         if(this.pbShowPage2 != null)
         {
            this.pbShowPage2.basili2 = param1 == 2;
         }
         if(this.pbShowPage3 != null)
         {
            this.pbShowPage3.basili2 = param1 == 3;
         }
      }
      
      private function farmSelect(param1:CheckBox, param2:int) : void
      {
         this.cbAutoWin.selected = false;
         this.cbAutoDie.selected = false;
         this.cbAutoMove.selected = false;
         param1.selected = true;
         this._farmMode = param2;
         IxLog.push("[panel] farm mode = " + param2);
      }
      
      private function ruleActionSelect(param1:CheckBox) : void
      {
         this.cbStopFarm.selected = false;
         this.cbChangeRoom.selected = false;
         this.cbExit.selected = false;
         param1.selected = true;
      }
      
      private function buildSettings(param1:Sprite) : void
      {
         this.ipTeleport = this.settingsRow(param1,"Teleport","F");
         this.ipFakeTeleport = this.settingsRow(param1,"Fake Teleport","V");
         this.ipFly = this.settingsRow(param1,"Fly","W");
         this.ipInstantWin = this.settingsRow(param1,"InstantWin","X");
         this.ipPortalBlue = this.settingsRow(param1,"Portal (blue)","T");
         this.ipPortalOrange = this.settingsRow(param1,"Portal (orange)","R");
         this.lbHotkeyErr = new Label(param1,10,this._setY + 4,"",-1,12597547);
         this._setY += 20;
      }
      
      private function validHk(param1:InputText) : String
      {
         if(param1 == null)
         {
            return "";
         }
         var _loc2_:String = param1.text;
         if(_loc2_ == null || _loc2_.length != 1)
         {
            return "";
         }
         var _loc3_:String = _loc2_.toUpperCase();
         var _loc4_:int = _loc3_.charCodeAt(0);
         if(_loc4_ >= 65 && _loc4_ <= 90 || _loc4_ >= 48 && _loc4_ <= 57)
         {
            return _loc3_;
         }
         return "";
      }
      
      private function applyHotkeys(param1:Boolean) : void
      {
         var _loc2_:String = this.validHk(this.ipTeleport);
         var _loc3_:String = this.validHk(this.ipFakeTeleport);
         var _loc4_:String = this.validHk(this.ipFly);
         var _loc5_:String = this.validHk(this.ipInstantWin);
         var _loc6_:String = this.validHk(this.ipPortalBlue);
         var _loc7_:String = this.validHk(this.ipPortalOrange);
         if(_loc2_ == "" || _loc3_ == "" || _loc4_ == "" || _loc5_ == "" || _loc6_ == "" || _loc7_ == "")
         {
            this.setHkErr("invalid key — use one letter or number");
            return;
         }
         var _loc8_:Array = [_loc2_,_loc3_,_loc4_,_loc5_,_loc6_,_loc7_];
         _loc8_.sort();
         var _loc9_:int = 1;
         while(_loc9_ < _loc8_.length)
         {
            if(_loc8_[_loc9_] == _loc8_[_loc9_ - 1])
            {
               this.setHkErr("each hotkey must be different");
               return;
            }
            _loc9_++;
         }
         this._kcTeleport = _loc2_.charCodeAt(0);
         this._kcFakeTeleport = _loc3_.charCodeAt(0);
         this._kcFly = _loc4_.charCodeAt(0);
         this._kcWin = _loc5_.charCodeAt(0);
         IxHacks.portalBlueKey = _loc6_.charCodeAt(0);
         IxHacks.portalOrangeKey = _loc7_.charCodeAt(0);
         if(this.cbTeleport != null)
         {
            this.cbTeleport.label = "Teleport - [" + _loc2_ + "]";
            this.cbTeleport.draw();
         }
         if(this.cbFakeTeleport != null)
         {
            this.cbFakeTeleport.label = "Fake Teleport - [" + _loc3_ + "]";
            this.cbFakeTeleport.draw();
         }
         if(this.cbFly != null)
         {
            this.cbFly.label = "Fly - [" + _loc4_ + "]";
            this.cbFly.draw();
         }
         if(this.cbInstantWin != null)
         {
            this.cbInstantWin.label = "InstantWin - [" + _loc5_ + "]";
            this.cbInstantWin.draw();
         }
         this.setHkErr("");
         if(param1)
         {
            this.saveHotkeys(_loc2_,_loc3_,_loc4_,_loc5_,_loc6_,_loc7_);
         }
      }
      
      private function setHkErr(param1:String) : void
      {
         if(this.lbHotkeyErr != null)
         {
            this.lbHotkeyErr.text = param1;
            this.lbHotkeyErr.draw();
         }
      }
      
      private function saveHotkeys(param1:String, param2:String, param3:String, param4:String, param5:String, param6:String) : void
      {
         var _loc7_:SharedObject = null;
         try
         {
            _loc7_ = SharedObject.getLocal("qimy_keys");
            _loc7_.data.tel = param1;
            _loc7_.data.fakeTel = param2;
            _loc7_.data.fly = param3;
            _loc7_.data.win = param4;
            _loc7_.data.pb = param5;
            _loc7_.data.po = param6;
            _loc7_.flush();
         }
         catch(e:Error)
         {
         }
      }
      
      private function loadHotkeys() : void
      {
         var _loc1_:SharedObject = null;
         try
         {
            _loc1_ = SharedObject.getLocal("qimy_keys");
            if(_loc1_ == null || _loc1_.data == null)
            {
               return;
            }
            this.setField(this.ipTeleport,_loc1_.data.tel);
            this.setField(this.ipFakeTeleport,_loc1_.data.fakeTel);
            this.setField(this.ipFly,_loc1_.data.fly);
            this.setField(this.ipInstantWin,_loc1_.data.win);
            this.setField(this.ipPortalBlue,_loc1_.data.pb);
            this.setField(this.ipPortalOrange,_loc1_.data.po);
         }
         catch(e:Error)
         {
         }
      }
      
      private function setField(param1:InputText, param2:*) : void
      {
         if(param1 == null || param2 == null)
         {
            return;
         }
         try
         {
            param1.text = String(param2);
            param1.draw();
         }
         catch(e:Error)
         {
         }
      }
      
      private function settingsRow(param1:Sprite, param2:String, param3:String) : InputText
      {
         var ip:InputText;
         var p:Sprite = param1;
         var name:String = param2;
         var key:String = param3;
         new Label(p,10,this._setY,name);
         ip = new InputText(p,270,this._setY,key);
         ip.maxChars = 1;
         ip.width = 40;
         ip.addEventListener(Event.CHANGE,function(param1:Event):void
         {
            applyHotkeys(true);
         });
         this.setShape(p,10,this._setY + 15,true,370);
         this._setY += 20;
         return ip;
      }
      
      private function buildRecorder(param1:Sprite) : void
      {
         var pbSetSelf:PushButton;
         var pbListPlayers:PushButton;
         var pbClear:PushButton;
         var pbExportMe:PushButton;
         var pbListMaps:PushButton;
         var pbLoadWinners:PushButton;
         var pbRecordMe:PushButton = null;
         var pbClimb:PushButton = null;
         var pbAutoAll:PushButton = null;
         var ipRecMap:InputText = null;
         var winnersBox:Sprite = null;
         var p:Sprite = param1;
         new Label(p,10,10,"Target:");
         this.ipRecordTarget = new InputText(p,60,10,"");
         this.ipRecordTarget.width = 120;
         pbSetSelf = new PushButton(p,190,10,"Set Self",function(param1:MouseEvent):void
         {
            ipRecordTarget.text = IxKeys.playerName();
         });
         pbSetSelf.width = 80;
         pbListPlayers = new PushButton(p,280,10,"List Players",function(param1:MouseEvent):void
         {
            var _loc4_:* = undefined;
            var _loc5_:* = undefined;
            var _loc6_:* = undefined;
            var _loc2_:* = IxKeys.root()[IxKeys.name("ListeJoueur")];
            if(_loc2_ == null)
            {
               IxHacks.adminMessage("No players found.");
               return;
            }
            var _loc3_:* = [];
            for(_loc4_ in _loc2_)
            {
               _loc5_ = _loc2_[_loc4_];
               if(_loc5_ != null)
               {
                  _loc6_ = "";
                  try
                  {
                     _loc6_ = String(_loc5_[IxKeys.name("GameName")]);
                  }
                  catch(e:Error)
                  {
                  }
                  if(_loc6_ != "")
                  {
                     _loc3_.push(_loc6_ + " [" + _loc4_ + "]");
                  }
                  else
                  {
                     _loc3_.push(_loc4_);
                  }
               }
               else
               {
                  _loc3_.push(_loc4_);
               }
            }
            IxHacks.adminMessage("Players: " + _loc3_.join(", "));
         });
         pbListPlayers.width = 80;
         this.pbRecord = new PushButton(p,10,45,"Start Recording",function(param1:MouseEvent):void
         {
            if(IxHacks.isRecording)
            {
               IxHacks.stopRecording();
               pbRecord.label = "Start Recording";
               pbRecord.basili2 = false;
            }
            else
            {
               if(ipRecordTarget.text == "")
               {
                  ipRecordTarget.text = IxKeys.playerName();
               }
               IxHacks.startRecording(ipRecordTarget.text);
               pbRecord.label = "Stop Recording";
               pbRecord.basili2 = true;
            }
         });
         this.pbRecord.width = 140;
         this.pbReplay = new PushButton(p,160,45,"Play Replay",function(param1:MouseEvent):void
         {
            if(IxHacks.isReplaying)
            {
               IxHacks.stopReplay();
               pbReplay.label = "Play Replay";
               pbReplay.basili2 = false;
            }
            else
            {
               IxHacks.startReplay();
               pbReplay.label = "Stop Replay";
               pbReplay.basili2 = true;
            }
         });
         this.pbReplay.width = 140;
         pbClear = new PushButton(p,310,45,"Clear",function(param1:MouseEvent):void
         {
            IxHacks.clearRecord();
            IxHacks.adminMessage("Recording cleared.");
         });
         pbClear.width = 50;
         this.lbRecordStatus = new Label(p,10,80,"Status: Idle");
         this.lbRecordStatus.width = 350;
         new Label(p,10,108,"Record yourself -> win -> Export My Win (registers you in records/<map>, repeatable).");
         pbRecordMe = new PushButton(p,10,124,"Record Myself",function(param1:MouseEvent):void
         {
            if(IxHacks.isRecording)
            {
               IxHacks.stopRecording();
               pbRecordMe.label = "Record Myself";
               pbRecordMe.basili2 = false;
               pbRecord.label = "Start Recording";
               pbRecord.basili2 = false;
            }
            else
            {
               ipRecordTarget.text = IxKeys.playerName();
               IxHacks.startRecording(ipRecordTarget.text);
               pbRecordMe.label = "Stop (rec me)";
               pbRecordMe.basili2 = true;
               pbRecord.label = "Stop Recording";
               pbRecord.basili2 = true;
            }
         });
         pbRecordMe.width = 110;
         pbExportMe = new PushButton(p,128,124,"Export My Win",function(param1:MouseEvent):void
         {
            IxHacks.exportMyWin();
         });
         pbExportMe.width = 110;
         pbClimb = new PushButton(p,246,124,"Climb: OFF",function(param1:MouseEvent):void
         {
            var _loc2_:* = IxHacks.toggleClimbAssist();
            pbClimb.label = _loc2_ ? "Climb: ON" : "Climb: OFF";
            pbClimb.basili2 = _loc2_;
         });
         pbClimb.width = 110;
         new Label(p,10,150,"Climb = auto-taps UP (hold a direction into the wall).");
         this.setShape(p,10,176,true,360);
         new Label(p,10,182,"Auto Record-All (F12): records each NEW round\'s spawned players -> records/<code>/");
         pbAutoAll = new PushButton(p,10,202,"Auto Rec: OFF",function(param1:MouseEvent):void
         {
            IxHacks.toggleAutoRecordAll();
            pbAutoAll.label = IxHacks.autoRecordAll ? "Auto Rec: ON" : "Auto Rec: OFF";
            pbAutoAll.basili2 = IxHacks.autoRecordAll;
         });
         pbAutoAll.width = 110;
         pbListMaps = new PushButton(p,130,202,"List Maps",function(param1:MouseEvent):void
         {
            IxHacks.fetchRecordsList("");
         });
         pbListMaps.width = 100;
         new Label(p,10,230,"Map (blank=current):");
         ipRecMap = new InputText(p,140,230,"");
         ipRecMap.width = 90;
         winnersBox = new Sprite();
         p.addChild(winnersBox);
         pbLoadWinners = new PushButton(p,240,230,"Load Winners",function(param1:MouseEvent):void
         {
            var m:* = undefined;
            var e:MouseEvent = param1;
            m = ipRecMap.text;
            if(m == null || m == "")
            {
               m = IxHacks.currentMapCodeStr();
               ipRecMap.text = m;
            }
            while(winnersBox.numChildren > 0)
            {
               winnersBox.removeChildAt(0);
            }
            IxHacks.fetchWinners(m,function(param1:Array):void
            {
               var yy:*;
               var shown:*;
               var i:*;
               var pr:* = undefined;
               var nm:* = undefined;
               var secs:* = undefined;
               var ts:* = undefined;
               var fileRel:* = undefined;
               var b:* = undefined;
               var players:Array = param1;
               if(players == null || players.length == 0)
               {
                  new Label(winnersBox,10,258,"No winners for map " + m + " yet.");
                  return;
               }
               yy = 256;
               shown = 0;
               i = 0;
               while(i < players.length && shown < 12)
               {
                  pr = players[i];
                  nm = String(pr.name);
                  secs = (Number(pr.winMs) / 1000).toFixed(1);
                  ts = pr.ts != null ? String(pr.ts) : "";
                  fileRel = String(pr.file);
                  b = new PushButton(winnersBox,10,yy,nm + "  " + secs + "s  " + ts + "  >> replay",(function(param1:String, param2:String):Function
                  {
                     var mapC:String = param1;
                     var f:String = param2;
                     return function(param1:MouseEvent):void
                     {
                        IxHacks.loadRecordingByFile(mapC,f);
                     };
                  })(m,fileRel));
                  b.width = 340;
                  yy += 24;
                  shown++;
                  i++;
               }
            });
         });
         pbLoadWinners.width = 100;
      }
      
      private function buildShaman(param1:Sprite) : void
      {
         var quick:Array;
         var qi:int;
         var killAllOn:Boolean = false;
         var pbKillAll:PushButton = null;
         var col:int = 0;
         var row:int = 0;
         var qb:PushButton = null;
         var p:Sprite = param1;
         this.cbRocketMouse = new CheckBox(p,10,10,"Rocket Mouse");
         this.cbSpeedyBalloon = new CheckBox(p,10,30,"Speedy Balloon");
         this.cbFastCreating = new CheckBox(p,10,50,"Fast Creating");
         this.cbDivineMode = new CheckBox(p,10,70,"Divine Mode");
         this.cbConjuration = new CheckBox(p,210,10,"Conjuration - [click]");
         this.cbPortal = new CheckBox(p,210,30,"Portal - [T/R]");
         killAllOn = false;
         pbKillAll = new PushButton(p,210,50,"Kill All",function(param1:MouseEvent):void
         {
            IxHacks.killAllToggle();
            killAllOn = !killAllOn;
            pbKillAll.basili2 = killAllOn;
         });
         pbKillAll.width = 150;
         this._stage.addEventListener(MouseEvent.MOUSE_DOWN,this.onShamanClick);
         this._stage.addEventListener(MouseEvent.MOUSE_MOVE,this.onShamanMove);
         this._stage.addEventListener(MouseEvent.MOUSE_UP,this.onShamanUp);
         this.setShape(p,-3,112,true,388);
         new Label(p,10,120,"Object id:");
         this.ipSpawnType = new InputText(p,70,118,"28");
         this.ipSpawnType.width = 34;
         this.cbSpawnGhost = new CheckBox(p,116,120,"Ghost");
         quick = [["Balloon",28],["Box",1],["Sm.Box",0],["Plank",3],["Ball",4],["Anvil",10],["Cannon",17],["Trampoline",6],["Rune",33],["Nail",34],["BluePortal",26],["OrangePortal",27]];
         qi = 0;
         while(qi < quick.length)
         {
            col = qi % 4;
            row = int(qi / 4);
            qb = new PushButton(p,10 + col * 93,146 + row * 24,String(quick[qi][0]),this.makeSpawnHandler(int(quick[qi][1])));
            qb.width = 88;
            qi++;
         }
         new Label(p,10,146 + 3 * 24 + 2,"Pick an object, then SHIFT+click the map (hold shift & drag = spawn many).");
      }
      
      private function makeSpawnHandler(param1:int) : Function
      {
         var type:int = param1;
         return function(param1:MouseEvent):void
         {
            if(ipSpawnType != null)
            {
               ipSpawnType.text = String(type);
            }
         };
      }
      
      private function onShamanClick(param1:MouseEvent) : void
      {
         try
         {
            if(param1.target is DisplayObject && this.contains(param1.target as DisplayObject))
            {
               return;
            }
         }
         catch(err:Error)
         {
         }
         if(param1.shiftKey && this.ipSpawnType != null)
         {
            this._shiftSpawning = true;
            this._lastSpawnMs = getTimer();
            IxHacks.shamanSpawn(this.intOf(this.ipSpawnType,28),!(this.cbSpawnGhost != null && this.cbSpawnGhost.selected));
            return;
         }
         if(this.cbConjuration != null && this.cbConjuration.selected)
         {
            this._conjureDragging = true;
            this._lastConjMs = getTimer();
            IxHacks.conjuration();
         }
      }
      
      private function onShamanMove(param1:MouseEvent) : void
      {
         var _loc2_:int = getTimer();
         if(this._conjureDragging)
         {
            if(!param1.buttonDown || this.cbConjuration == null || !this.cbConjuration.selected)
            {
               this._conjureDragging = false;
            }
            else if(_loc2_ - this._lastConjMs >= 70)
            {
               this._lastConjMs = _loc2_;
               IxHacks.conjuration();
            }
         }
         if(!this._shiftSpawning)
         {
            return;
         }
         if(!param1.shiftKey || !param1.buttonDown)
         {
            this._shiftSpawning = false;
            return;
         }
         if(this.ipSpawnType == null)
         {
            return;
         }
         if(_loc2_ - this._lastSpawnMs < 70)
         {
            return;
         }
         this._lastSpawnMs = _loc2_;
         IxHacks.shamanSpawn(this.intOf(this.ipSpawnType,28),!(this.cbSpawnGhost != null && this.cbSpawnGhost.selected));
      }
      
      private function onShamanUp(param1:MouseEvent) : void
      {
         this._shiftSpawning = false;
         this._conjureDragging = false;
      }
      
      private function buildGenetic(param1:Sprite) : void
      {
         var _loc2_:int = 150;
         var _loc3_:int = 24;
         var _loc4_:int = 12;
         this.cbGSpeed = new CheckBox(param1,10,_loc4_,"Speed");
         this.sbGSpeed = new Slider("horizontal",param1,_loc2_,_loc4_ + 4);
         this.sbGSpeed.setSliderParams(0,100,0);
         this.attachSliderValue(param1,this.sbGSpeed,_loc4_);
         this.cbGJump = new CheckBox(param1,10,_loc4_ + _loc3_,"Jump");
         this.sbGJump = new Slider("horizontal",param1,_loc2_,_loc4_ + _loc3_ + 4);
         this.sbGJump.setSliderParams(1,2.5,2);
         this.attachSliderValue(param1,this.sbGJump,_loc4_ + _loc3_);
         this.cbGAgility = new CheckBox(param1,10,_loc4_ + _loc3_ * 2,"Agility");
         this.sbGAgility = new Slider("horizontal",param1,_loc2_,_loc4_ + _loc3_ * 2 + 4);
         this.sbGAgility.setSliderParams(0,3,1);
         this.attachSliderValue(param1,this.sbGAgility,_loc4_ + _loc3_ * 2);
         this.cbGMouseSize = new CheckBox(param1,10,_loc4_ + _loc3_ * 3,"Mouse Size");
         this.sbGMouseSize = new Slider("horizontal",param1,_loc2_,_loc4_ + _loc3_ * 3 + 4);
         this.sbGMouseSize.setSliderParams(0,5,1);
         this.attachSliderValue(param1,this.sbGMouseSize,_loc4_ + _loc3_ * 3);
         this.cbGCheeseSize = new CheckBox(param1,10,_loc4_ + _loc3_ * 4,"Cheese Size");
         this.sbGCheeseSize = new Slider("horizontal",param1,_loc2_,_loc4_ + _loc3_ * 4 + 4);
         this.sbGCheeseSize.setSliderParams(1,30,15);
         this.attachSliderValue(param1,this.sbGCheeseSize,_loc4_ + _loc3_ * 4);
         this.cbGInterfaceOpacity = new CheckBox(param1,10,_loc4_ + _loc3_ * 5,"Interface Opacity");
         this.sbGInterfaceOpacity = new Slider("horizontal",param1,_loc2_,_loc4_ + _loc3_ * 5 + 4);
         this.sbGInterfaceOpacity.setSliderParams(0,1,1);
         this.attachSliderValue(param1,this.sbGInterfaceOpacity,_loc4_ + _loc3_ * 5);
         this.cbGHidePlayers = new CheckBox(param1,10,_loc4_ + _loc3_ * 6,"Hide Players");
      }
      
      private function attachSliderValue(param1:Sprite, param2:Slider, param3:int) : void
      {
         var lb:Label = null;
         var p:Sprite = param1;
         var s:Slider = param2;
         var y:int = param3;
         lb = new Label(p,300,y,this.fmtSliderVal(s.value));
         s.addEventListener(Event.CHANGE,function(param1:Event):void
         {
            lb.text = fmtSliderVal(s.value);
         });
      }
      
      private function fmtSliderVal(param1:Number) : String
      {
         if(param1 == int(param1))
         {
            return String(int(param1));
         }
         return (Math.round(param1 * 100) / 100).toFixed(2);
      }
      
      private function setShape(param1:Sprite, param2:int, param3:int, param4:Boolean, param5:int, param6:int = 0, param7:int = 0) : Shape
      {
         if(param6 == 0 && param7 == 0)
         {
            param6 = 3500917;
            param7 = 858652;
         }
         var _loc8_:Shape = new Shape();
         _loc8_.graphics.lineStyle(1,param6);
         if(param4)
         {
            _loc8_.graphics.lineTo(param5,0);
            _loc8_.graphics.moveTo(0,1);
            _loc8_.graphics.lineStyle(1,param7);
            _loc8_.graphics.lineTo(param5,1);
         }
         else
         {
            _loc8_.graphics.lineTo(0,param5);
            _loc8_.graphics.moveTo(1,0);
            _loc8_.graphics.lineStyle(1,param7);
            _loc8_.graphics.lineTo(1,param5);
         }
         _loc8_.x = param2;
         _loc8_.y = param3;
         param1.addChild(_loc8_);
         return _loc8_;
      }
      
      private function onDragStart(param1:MouseEvent) : void
      {
         this._dragging = true;
         this._dx = this.mouseX;
         this._dy = this.mouseY;
      }
      
      private function onDragStop(param1:MouseEvent) : void
      {
         this._dragging = false;
      }
      
      private function onDragMove(param1:MouseEvent) : void
      {
         if(this._dragging)
         {
            this.x = this._stage.mouseX - this._dx;
            this.y = this._stage.mouseY - this._dy;
         }
      }
      
      private function codeOf(param1:InputText, param2:int) : int
      {
         var _loc3_:String = null;
         try
         {
            _loc3_ = param1.text;
            if(_loc3_ != null && _loc3_.length > 0)
            {
               return _loc3_.toUpperCase().charCodeAt(0);
            }
         }
         catch(e:Error)
         {
         }
         return param2;
      }
      
      private function isTyping() : Boolean
      {
         try
         {
            if(this._stage != null && this._stage.focus is TextField)
            {
               return (this._stage.focus as TextField).type == "input";
            }
         }
         catch(e:Error)
         {
         }
         return IxKeys.isChatFocused();
      }
      
      private function onKey(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == 119)
         {
            this.visible = !this.visible;
            return;
         }
         if(param1.keyCode == 120)
         {
            if(IxHacks.isRecordingLocal)
            {
               IxHacks.stopLocalRecord();
            }
            else
            {
               IxHacks.startLocalRecord();
            }
            return;
         }
         if(param1.keyCode == 121)
         {
            IxHacks.exportLocalRecording();
            return;
         }
         if(param1.keyCode == 122)
         {
            IxHacks.exportDebug();
            return;
         }
         if(param1.keyCode == 123)
         {
            IxHacks.toggleAutoRecordAll();
            return;
         }
         if(param1.keyCode == 118)
         {
            IxHacks.cycleReplayWinMode();
            return;
         }
         if(param1.ctrlKey && (param1.keyCode == 50 || param1.keyCode == 98))
         {
            this.toggleRecorderTab();
            return;
         }
         if(this.isTyping())
         {
            return;
         }
         if(param1.keyCode == 27 && IxHacks.fakeTpPinned)
         {
            IxHacks.unpinFakeTeleport();
         }
         if(param1.keyCode == 46 && this.cbKill.selected)
         {
            IxHacks.kill();
         }
         if(param1.keyCode == this._kcTeleport && this.cbTeleport != null && this.cbTeleport.selected)
         {
            IxHacks.teleport(IxKeys.mouseGX(),IxKeys.mouseGY());
         }
         if(param1.keyCode == this._kcFakeTeleport && this.cbFakeTeleport != null && this.cbFakeTeleport.selected)
         {
            if(param1.shiftKey)
            {
               IxHacks.unpinFakeTeleport();
            }
            else
            {
               IxHacks.fakeTeleport(IxKeys.mouseGX(),IxKeys.mouseGY());
            }
         }
         if(param1.keyCode == this._kcFly && this.cbFly.selected)
         {
            IxHacks.fly();
         }
         if(param1.keyCode == this._kcWin && this.cbInstantWin.selected)
         {
            IxHacks.instantWin();
         }
         IxHacks.shamanKey(param1.keyCode);
         IxHacks.geneticSpeedKey(param1.keyCode);
         IxHacks.geneticJumpKey(param1.keyCode);
      }
      
      private function onFrame(param1:Event) : void
      {
         ++this._frames;
         if(!this._keyArmed && IxlixChargeur.gameReady())
         {
            if(this._readyFrame < 0)
            {
               this._readyFrame = this._frames;
            }
            else if(this._frames - this._readyFrame > 240)
            {
               this._stage.addEventListener(KeyboardEvent.KEY_DOWN,this.onKey);
               this._keyArmed = true;
               IxLog.push("[panel] hotkeys armed (F8/F/W/X/DEL)");
            }
         }
         if(!this._windowBuilt)
         {
            ++this._winWait;
            if(this._frames % 15 == 0 || this._winWait > NATIVE_TIMEOUT)
            {
               if(this.buildWindow())
               {
                  this._windowBuilt = true;
               }
            }
            if(!this._windowBuilt)
            {
               return;
            }
         }
         if(!this.visible)
         {
            return;
         }
         if(this.lbRecordStatus != null)
         {
            if(IxHacks.isRecording)
            {
               this.lbRecordStatus.text = "Status: RECORDING (" + IxHacks.recordedPath.length + " frames recorded)";
            }
            else if(IxHacks.isReplaying)
            {
               this.lbRecordStatus.text = "Status: REPLAYING (" + IxHacks.playbackIndex + " / " + IxHacks.recordedPath.length + " frames)";
               if(!IxHacks.isReplaying)
               {
                  this.pbReplay.label = "Play Replay";
                  this.pbReplay.basili2 = false;
               }
            }
            else
            {
               this.lbRecordStatus.text = "Status: Idle (Saved frames: " + IxHacks.recordedPath.length + ")";
               if(this.pbReplay.label == "Stop Replay")
               {
                  this.pbReplay.label = "Play Replay";
                  this.pbReplay.basili2 = false;
               }
            }
         }
         if(this.cbImmortal != null && this.cbImmortal.selected)
         {
            IxKeys.setImmortal(int.MAX_VALUE);
         }
         if(this._farmStarted && !IxHacks.farmStarted)
         {
            this._farmStarted = false;
            if(this.pbStart != null)
            {
               this.pbStart.basili2 = false;
            }
            IxLog.push("[panel] farm stopped by rule");
         }
         IxHacks.farmStarted = this._farmStarted;
         IxHacks.autoWin = this._farmMode == FM_WIN;
         IxHacks.autoDie = this._farmMode == FM_DIE;
         IxHacks.autoMove = this._farmMode == FM_MOVE;
         IxHacks.farmTimeMs = this.farmTimeMs();
         if(this.cbAntiMod != null)
         {
            IxHacks.antiMod = this.cbAntiMod.selected;
            if(this._farmStarted && !IxHacks.farmStarted)
            {
               this._farmStarted = false;
               if(this.pbStart != null)
               {
                  this.pbStart.basili2 = false;
               }
            }
         }
         if(this.cbMinMice != null)
         {
            IxHacks.ruleMinMice = this.cbMinMice.selected;
            IxHacks.ruleMaxMice = this.cbMaxMice.selected;
            IxHacks.ruleMaxWin = this.cbMaxWin.selected;
            IxHacks.minMiceThreshold = this.intOf(this.ipMinMice,0);
            IxHacks.maxMiceThreshold = this.intOf(this.ipMaxMice,0);
            IxHacks.maxWinThreshold = this.intOf(this.ipMaxWin,260);
            IxHacks.collectBox = this.cbCollectBox != null && this.cbCollectBox.selected;
            IxHacks.ruleAction = this.cbChangeRoom.selected ? IxHacks.RULE_CHANGEROOM : (this.cbExit.selected ? IxHacks.RULE_EXIT : IxHacks.RULE_STOP);
         }
         if(this.cbRocketMouse != null)
         {
            IxHacks.shRocketMouse = this.cbRocketMouse.selected;
            IxHacks.shSpeedyBalloon = this.cbSpeedyBalloon.selected;
            IxHacks.shFastCreating = this.cbFastCreating.selected;
            IxHacks.shDivineMode = this.cbDivineMode.selected;
            IxHacks.shConjuration = this.cbConjuration.selected;
            IxHacks.shPortal = this.cbPortal.selected;
         }
         if(this.cbGJump != null)
         {
            if(IxHacks.farmStarted && this.cbGJump.selected)
            {
               this.cbGJump.selected = false;
            }
            IxHacks.gSpeed = this.cbGSpeed.selected;
            IxHacks.gSpeedVal = this.sbGSpeed.value;
            IxHacks.gJump = this.cbGJump.selected;
            IxHacks.gJumpVal = this.sbGJump.value;
            IxHacks.gAgility = this.cbGAgility.selected;
            IxHacks.gAgilityVal = this.sbGAgility.value;
            IxHacks.gMouseSize = this.cbGMouseSize.selected;
            IxHacks.gMouseSizeVal = this.sbGMouseSize.value;
            IxHacks.gCheeseSize = this.cbGCheeseSize.selected;
            IxHacks.gCheeseSizeVal = this.sbGCheeseSize.value;
            IxHacks.gInterfaceOpacity = this.cbGInterfaceOpacity.selected;
            IxHacks.gInterfaceOpacityVal = this.sbGInterfaceOpacity.value;
            IxHacks.gHidePlayers = this.cbGHidePlayers.selected;
         }
         if(this.lbWinCount != null && IxHacks.winCount != this._winCount)
         {
            this._winCount = IxHacks.winCount;
            this.lbWinCount.text = "win:" + this._winCount;
         }
      }
      
      private function intOf(param1:InputText, param2:int) : int
      {
         var _loc3_:String = null;
         var _loc4_:int = 0;
         try
         {
            _loc3_ = param1.text;
            if(_loc3_ != null && _loc3_.length > 0)
            {
               return int(_loc3_);
            }
         }
         catch(e:Error)
         {
         }
         return param2;
      }
      
      private function farmTimeMs() : int
      {
         var _loc2_:int = 0;
         var _loc1_:int = FARM_TIME_MIN;
         try
         {
            _loc2_ = int(this.ipFarmTime.text);
            if(_loc2_ > FARM_TIME_MIN)
            {
               _loc1_ = _loc2_;
            }
         }
         catch(e:Error)
         {
         }
         return _loc1_;
      }
   }
}

