package
{
   import flash.display.Loader;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.ProgressEvent;
   import flash.events.SecurityErrorEvent;
   import flash.net.SharedObject;
   import flash.net.URLLoader;
   import flash.net.URLLoaderDataFormat;
   import flash.net.URLRequest;
   import flash.system.Capabilities;
   import flash.system.LoaderContext;
   import flash.system.Security;
   import flash.utils.ByteArray;
   import flash.utils.getTimer;
   import flash.utils.setTimeout;
   import ixlix.IxConfig;
   import ixlix.IxEngine;
   import ixlix.IxHacks;
   import ixlix.IxKeys;
   import ixlix.IxLicense;
   import ixlix.IxLoadUI;
   import ixlix.IxLog;
   import ixlix.IxPanel;
   import ixlix.IxSwfParser;
   
   [SWF(width="800",height="600",backgroundColor="#1a1a1a",frameRate="30")]
   public class IxlixChargeur extends Sprite
   {
      
      public static var instance:IxlixChargeur;
      
      private static var _gameReady:Boolean = false;
      
      private var rawLoader:URLLoader;
      
      private var loader:Loader;
      
      private var ui:IxLoadUI;
      
      private var panel:IxPanel;
      
      private var frameCount:int = 0;
      
      private var ticking:Boolean = false;
      
      private var _keyTries:int = 0;
      
      private var _rawStarted:Boolean = false;
      
      private var _rawTries:int = 0;
      
      private var _rawGen:int = 0;
      
      private var _spoofLogged:Boolean = false;
      
      private static const TFM_URLS:Array = [
         "http://transformice.com/Transformice.swf",
         "http://141.95.127.87/Transformice.swf",
         "http://51.75.128.119/Transformice.swf",
         "http://www.transformice.com/Transformice.swf"
      ];
      
      public function IxlixChargeur()
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         super();
         instance = this;
         if(IxConfig.LICENSE_ENABLED && Capabilities.isDebugger)
         {
            try
            {
               this.ui = new IxLoadUI(stage);
               addChild(this.ui);
               this.ui.message("Unsupported player","please use the standard (non-debug) Flash Player",true);
            }
            catch(dbg:Error)
            {
            }
            return;
         }
         try
         {
            Security.allowDomain("*");
         }
         catch(e1:Error)
         {
         }
         try
         {
            Security.allowInsecureDomain("*");
         }
         catch(e2:Error)
         {
         }
         try
         {
            Security.loadPolicyFile("http://www.transformice.com/crossdomain.xml");
         }
         catch(e3b:Error)
         {
         }
         try
         {
            this.loaderInfo.uncaughtErrorEvents.addEventListener("uncaughtError",this.onUncaught);
         }
         catch(uee:Error)
         {
         }
         var _loc1_:String = IxLog.previousSession();
         if(_loc1_ != null && _loc1_.length > 0)
         {
            IxLog.push("[prev] ---- last session ----");
            _loc2_ = _loc1_.split("\n");
            _loc3_ = _loc2_.length > 40 ? int(_loc2_.length - 40) : 0;
            while(_loc3_ < _loc2_.length)
            {
               if(String(_loc2_[_loc3_]).length > 0)
               {
                  IxLog.push(String(_loc2_[_loc3_]));
               }
               _loc3_++;
            }
            IxLog.push("[prev] ---- end ----");
         }
         if(stage != null)
         {
            this.init();
         }
         else
         {
            this.addEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
         }
      }
      
      public static function gameReady() : Boolean
      {
         return _gameReady;
      }
      
      private function onAddedToStage(param1:Event) : void
      {
         this.removeEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
         this.init();
      }
      
      private function init() : void
      {
         var self1:IxlixChargeur = null;
         this.ui = new IxLoadUI(stage);
         addChild(this.ui);
         this.ui.loading(0,"loading…");
         self1 = this;
         try
         {
            stage.addEventListener(Event.RESIZE,function(param1:Event):void
            {
               if(self1.ui != null)
               {
                  self1.ui.redraw();
               }
            });
         }
         catch(er:Error)
         {
         }
         try
         {
            IxLog.setBase(this.serverBase());
         }
         catch(lb0:Error)
         {
         }
         try
         {
            Security.loadPolicyFile(this.serverBase() + "/crossdomain.xml");
         }
         catch(pf:Error)
         {
         }
         if(IxConfig.LICENSE_ENABLED)
         {
            this.beginLicense();
         }
         else
         {
            this.buildPanel();
            this.startRawLoad();
         }
         IxLog.push("[ixlix] init");
      }
      
      private function buildPanel() : void
      {
         if(this.panel != null)
         {
            return;
         }
         this.panel = new IxPanel(stage);
         stage.addChild(this.panel);
      }
      
      private function rootParams() : Object
      {
         try
         {
            if(stage != null && stage.loaderInfo != null)
            {
               return stage.loaderInfo.parameters;
            }
         }
         catch(e:Error)
         {
         }
         try
         {
            return this.loaderInfo.parameters;
         }
         catch(e2:Error)
         {
         }
         return null;
      }
      
      private function serverBase() : String
      {
         var _loc1_:String = null;
         var _loc2_:String = null;
         var _loc3_:SharedObject = null;
         var _loc4_:String = null;
         try
         {
            _loc1_ = stage != null && stage.loaderInfo != null ? stage.loaderInfo.url : this.loaderInfo.url;
            _loc2_ = this.originOf(_loc1_);
            if(_loc2_.length > 0)
            {
               return _loc2_;
            }
         }
         catch(e:Error)
         {
         }
         try
         {
            _loc3_ = SharedObject.getLocal("qimy_boot");
            if(_loc3_ != null && _loc3_.data != null && _loc3_.data.base != null)
            {
               _loc4_ = this.originOf(String(_loc3_.data.base));
               if(_loc4_.length > 0)
               {
                  return _loc4_;
               }
            }
         }
         catch(se:Error)
         {
         }
         return IxConfig.LICENSE_BASE;
      }
      
      private function originOf(param1:String) : String
      {
         if(param1 == null)
         {
            return "";
         }
         if(param1.indexOf("http://") != 0 && param1.indexOf("https://") != 0)
         {
            return "";
         }
         var _loc2_:int = param1.indexOf("://") + 3;
         var _loc3_:int = param1.indexOf("/",_loc2_);
         var _loc4_:int = param1.indexOf("?",_loc2_);
         var _loc5_:int = param1.length;
         if(_loc3_ >= 0 && _loc3_ < _loc5_)
         {
            _loc5_ = _loc3_;
         }
         if(_loc4_ >= 0 && _loc4_ < _loc5_)
         {
            _loc5_ = _loc4_;
         }
         return param1.substring(0,_loc5_);
      }
      
      private function licenseKey() : String
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:SharedObject = null;
         var _loc5_:SharedObject = null;
         var _loc1_:String = "";
         try
         {
            _loc2_ = stage != null && stage.numChildren > 0 ? stage.getChildAt(0) : null;
            if(Boolean(_loc2_ != null) && Boolean(_loc2_.hasOwnProperty("activeKey")) && _loc2_["activeKey"] != null)
            {
               _loc1_ = String(_loc2_["activeKey"]).replace(/^\s+|\s+$/g,"");
            }
         }
         catch(ebk:Error)
         {
         }
         if(_loc1_.length == 0)
         {
            try
            {
               _loc3_ = this.rootParams();
               if(_loc3_ != null && _loc3_.lk != null)
               {
                  _loc1_ = String(_loc3_.lk);
               }
            }
            catch(e:Error)
            {
            }
         }
         if(_loc1_ == null)
         {
            _loc1_ = "";
         }
         _loc1_ = _loc1_.replace(/^\s+|\s+$/g,"");
         if(_loc1_.length == 0)
         {
            try
            {
               _loc4_ = SharedObject.getLocal("qimy_boot","/");
               if(_loc4_ != null && _loc4_.data != null && _loc4_.data.key != null)
               {
                  _loc1_ = String(_loc4_.data.key).replace(/^\s+|\s+$/g,"");
               }
            }
            catch(se:Error)
            {
            }
            if(_loc1_.length == 0)
            {
               try
               {
                  _loc5_ = SharedObject.getLocal("qimy_boot");
                  if(_loc5_ != null && _loc5_.data != null && _loc5_.data.key != null)
                  {
                     _loc1_ = String(_loc5_.data.key).replace(/^\s+|\s+$/g,"");
                  }
               }
               catch(se2:Error)
               {
               }
            }
         }
         if(_loc1_ != null)
         {
            _loc1_ = _loc1_.toUpperCase();
         }
         IxLog.push("[lic] key: " + (_loc1_.length > 0 ? _loc1_.substr(0,8) + "…" : "NONE"));
         return _loc1_;
      }
      
      private function beginLicense() : void
      {
         var self:IxlixChargeur = null;
         self = this;
         var lk:String = this.licenseKey();
         if(lk.length == 0)
         {
            this.showDenied("please provide a key");
            return;
         }
         IxLicense.begin(this.serverBase(),IxConfig.LICENSE_SECRET,lk,function(param1:Boolean, param2:String):void
         {
            if(param1)
            {
               self.buildPanel();
               self.fetchKeys();
               self.startRawLoad();
            }
            else
            {
               self.showDenied(self.friendlyDenial(param2));
            }
         },function(param1:String):void
         {
            self.killSession(param1);
         });
      }
      
      private function friendlyDenial(param1:String) : String
      {
         if(param1 == null)
         {
            param1 = "";
         }
         if(param1 == "invalid key")
         {
            return "not a valid key, retry later";
         }
         if(param1 == "missing key/uid")
         {
            return "please provide a key";
         }
         if(param1 == "server unreachable")
         {
            return "can\'t reach server: " + this.serverBase();
         }
         if(param1 == "key expired")
         {
            return "key expired — renew to continue";
         }
         if(param1 == "key revoked")
         {
            return "key revoked";
         }
         if(param1 == "key locked to another device")
         {
            return "this key is active on another device — please close it there first (or wait 2 min)";
         }
         if(param1 == "key has been activated on another device")
         {
            return "this key is active on another device — please close it there first (or wait 2 min)";
         }
         if(param1 == "key is in use on another device")
         {
            return "this key is active on another device — please close it there first (or wait 2 min)";
         }
         return param1;
      }
      
      private function showDenied(param1:String) : void
      {
         var prefill:String;
         var self:IxlixChargeur = null;
         var reason:String = param1;
         try
         {
            IxHacks.disableAll();
         }
         catch(e0:Error)
         {
         }
         try
         {
            if(this.panel != null)
            {
               if(this.panel.parent != null)
               {
                  this.panel.parent.removeChild(this.panel);
               }
               this.panel = null;
            }
         }
         catch(e1:Error)
         {
         }
         prefill = "";
         try
         {
            prefill = IxLicense.key();
         }
         catch(ek:Error)
         {
         }
         if(prefill == null || prefill.length == 0)
         {
            prefill = this.licenseKey();
         }
         if(this.ui == null)
         {
            this.ui = new IxLoadUI(stage);
            addChild(this.ui);
         }
         else
         {
            try
            {
               if(this.ui.parent == null)
               {
                  stage.addChild(this.ui);
               }
            }
            catch(ea:Error)
            {
            }
         }
         self = this;
         this.ui.promptKey(prefill,"Sorry — " + reason,function(param1:String):void
         {
            self.retryWithKey(param1);
         });
         try
         {
            stage.setChildIndex(this.ui,stage.numChildren - 1);
         }
         catch(e2:Error)
         {
         }
         IxLog.push("[lic] BLOCKED: " + reason);
      }
      
      private function retryWithKey(param1:String) : void
      {
         var _loc2_:SharedObject = null;
         var _loc3_:SharedObject = null;
         if(param1 == null)
         {
            param1 = "";
         }
         param1 = param1.replace(/^\s+|\s+$/g,"").toUpperCase();
         if(param1.length == 0)
         {
            this.showDenied("please provide a key");
            return;
         }
         try
         {
            _loc2_ = SharedObject.getLocal("qimy_boot","/");
            _loc2_.data.key = param1;
            try
            {
               _loc2_.data.base = this.serverBase();
            }
            catch(eb:Error)
            {
            }
            try
            {
               _loc2_.flush();
            }
            catch(fe:Error)
            {
            }
         }
         catch(e:Error)
         {
         }
         try
         {
            _loc3_ = SharedObject.getLocal("qimy_boot");
            _loc3_.data.key = param1;
            try
            {
               _loc3_.data.base = this.serverBase();
            }
            catch(eb2:Error)
            {
            }
            try
            {
               _loc3_.flush();
            }
            catch(fe2:Error)
            {
            }
         }
         catch(e2:Error)
         {
         }
         try
         {
            if(stage != null && stage.loaderInfo != null && stage.loaderInfo.parameters != null)
            {
               stage.loaderInfo.parameters.lk = param1;
            }
         }
         catch(e3:Error)
         {
         }
         try
         {
            if(this.ui != null)
            {
               this.ui.loading(0,"activating …");
            }
         }
         catch(e4:Error)
         {
         }
         IxLog.push("[lic] retry with new key");
         this.beginLicense();
      }
      
      private function killSession(param1:String) : void
      {
         var prefill:String;
         var self:IxlixChargeur = null;
         var reason:String = param1;
         IxLog.push("[lic] SESSION KILLED: " + reason);
         try
         {
            IxHacks.disableAll();
         }
         catch(e0:Error)
         {
         }
         try
         {
            IxEngine.forceCloseSockets();
         }
         catch(es:Error)
         {
         }
         try
         {
            if(this.panel != null && this.panel.parent != null)
            {
               this.panel.parent.removeChild(this.panel);
               this.panel = null;
            }
         }
         catch(e1:Error)
         {
         }
         prefill = "";
         try
         {
            prefill = IxLicense.key();
         }
         catch(ek:Error)
         {
         }
         if(prefill == null || prefill.length == 0)
         {
            prefill = this.licenseKey();
         }
         try
         {
            if(this.ui == null)
            {
               this.ui = new IxLoadUI(stage);
            }
            if(this.ui.parent == null)
            {
               stage.addChild(this.ui);
            }
            self = this;
            this.ui.promptKey(prefill,"Session ended — " + reason,function(param1:String):void
            {
               self.retryKillWithKey(param1);
            });
            stage.setChildIndex(this.ui,stage.numChildren - 1);
         }
         catch(e2:Error)
         {
         }
      }
      
      private function retryKillWithKey(param1:String) : void
      {
         var self:IxlixChargeur = null;
         var so:SharedObject = null;
         var br:* = undefined;
         var k:String = param1;
         if(k == null)
         {
            k = "";
         }
         k = k.replace(/^\s+|\s+$/g,"");
         if(k.length == 0)
         {
            this.killSession("please provide a key");
            return;
         }
         try
         {
            so = SharedObject.getLocal("qimy_boot","/");
            so.data.key = k;
            try
            {
               br = stage != null && stage.numChildren > 0 ? stage.getChildAt(0) : null;
               if(br != null && Boolean(br.hasOwnProperty("activeKey")))
               {
                  br["activeKey"] = k;
               }
            }
            catch(eb2:Error)
            {
            }
            try
            {
               so.data.base = this.serverBase();
            }
            catch(eb:Error)
            {
            }
            so.flush();
         }
         catch(e:Error)
         {
         }
         try
         {
            if(stage != null && stage.loaderInfo != null && stage.loaderInfo.parameters != null)
            {
               stage.loaderInfo.parameters.lk = k;
            }
         }
         catch(e2:Error)
         {
         }
         try
         {
            if(this.ui != null)
            {
               this.ui.loading(0,"activating …");
            }
         }
         catch(e3:Error)
         {
         }
         self = this;
         IxLog.push("[lic] re-auth with new key");
         IxLicense.begin(this.serverBase(),IxConfig.LICENSE_SECRET,k,function(param1:Boolean, param2:String):void
         {
            if(param1)
            {
               self.buildPanel();
               self.hideUI();
               try
               {
                  if(self.panel != null)
                  {
                     stage.setChildIndex(self.panel,stage.numChildren - 1);
                  }
               }
               catch(e4:Error)
               {
               }
            }
            else
            {
               self.killSession(self.friendlyDenial(param2));
            }
         },function(param1:String):void
         {
            self.killSession(param1);
         });
      }
      
      private function fetchKeys() : void
      {
         var self:IxlixChargeur = null;
         var kl:URLLoader = null;
         var kbase:String = null;
         var ku:String = null;
         if(IxKeys.keysLoaded())
         {
            return;
         }
         ++this._keyTries;
         try
         {
            self = this;
            kl = new URLLoader();
            kl.dataFormat = IxConfig.LICENSE_ENABLED ? URLLoaderDataFormat.BINARY : URLLoaderDataFormat.TEXT;
            kl.addEventListener(Event.COMPLETE,function(param1:Event):void
            {
               var _loc2_:String = null;
               var _loc3_:ByteArray = null;
               if(IxConfig.LICENSE_ENABLED)
               {
                  _loc3_ = IxLicense.decrypt((param1.currentTarget as URLLoader).data as ByteArray);
                  _loc2_ = _loc3_.readUTFBytes(_loc3_.length);
               }
               else
               {
                  _loc2_ = String((param1.currentTarget as URLLoader).data);
               }
               IxKeys.loadJson(_loc2_);
               if(!IxKeys.keysLoaded())
               {
                  self.scheduleKeyRetry();
               }
               else
               {
                  self.ensureRawLoad();
               }
            });
            kl.addEventListener(IOErrorEvent.IO_ERROR,function(param1:Event):void
            {
               self.scheduleKeyRetry();
            });
            kl.addEventListener(SecurityErrorEvent.SECURITY_ERROR,function(param1:Event):void
            {
               self.scheduleKeyRetry();
            });
            kbase = self.serverBase();
            ku = kbase + "/keys.json?d=" + getTimer();
            if(IxConfig.LICENSE_ENABLED)
            {
               ku += "&" + IxLicense.authQuery();
            }
            kl.load(new URLRequest(ku));
         }
         catch(e:Error)
         {
            this.scheduleKeyRetry();
         }
      }
      
      private function scheduleKeyRetry() : void
      {
         if(IxKeys.keysLoaded())
         {
            return;
         }
         if(this._keyTries == 1)
         {
            IxLog.push("[keys] keys.json not ready yet — retrying (serve.py extracting)…");
         }
         if(this._keyTries >= 40)
         {
            IxLog.push("[keys] GAVE UP after " + this._keyTries + " tries — on STALE built-in keys; only plaintext (Immortal) hacks will work. Is serve.py running + keys.json served?");
            return;
         }
         setTimeout(this.fetchKeys,1000);
      }
      
      private function onUncaught(param1:Object) : void
      {
         try
         {
            param1.preventDefault();
         }
         catch(e:Error)
         {
         }
         try
         {
            IxLog.push("[uncaught] " + param1.error);
         }
         catch(e2:Error)
         {
         }
      }
      
      private function onGameUncaught(param1:Object) : void
      {
         var _loc3_:String = null;
         var _loc2_:String = "?";
         try
         {
            _loc2_ = String(param1.error);
         }
         catch(e:Error)
         {
         }
         try
         {
            if(param1.error != null && param1.error.getStackTrace != null)
            {
               _loc3_ = String(param1.error.getStackTrace());
               if(_loc3_ != null && _loc3_.length > 0)
               {
                  _loc2_ = _loc3_;
               }
            }
         }
         catch(e2:Error)
         {
         }
         IxLog.push("[game-uncaught] " + _loc2_);
         try
         {
            param1.preventDefault();
         }
         catch(e3:Error)
         {
         }
      }
      
      private function gameUrl() : String
      {
         var _loc2_:* = undefined;
         var _loc1_:String = IxConfig.LICENSE_ENABLED ? (this.serverBase() + "/transformice.swf") : String(TFM_URLS[this._rawTries % TFM_URLS.length]);
         try
         {
            _loc2_ = this.rootParams();
            if(_loc2_ != null && _loc2_.game_url != null)
            {
               _loc1_ = String(_loc2_.game_url);
            }
         }
         catch(e:Error)
         {
         }
         return _loc1_;
      }
      
      private function ensureRawLoad() : void
      {
         if(this._rawStarted)
         {
            return;
         }
         this._rawStarted = true;
         this.startRawLoad();
      }
      
      private function startRawLoad() : void
      {
         var self:IxlixChargeur = this;
         this._rawStarted = true;
         ++this._rawGen;
         var gen:int = this._rawGen;
         if(this.rawLoader != null)
         {
            try
            {
               this.rawLoader.close();
            }
            catch(ce:Error)
            {
            }
         }
         var q:String;
         var url:String = this.gameUrl();
         var org:String = this.originOf(url);
         if(org.length > 0)
         {
            try
            {
               Security.loadPolicyFile(org + "/crossdomain.xml");
            }
            catch(pf:Error)
            {
            }
         }
         IxLog.push("[fetch] " + url);
         var ldr:URLLoader = new URLLoader();
         this.rawLoader = ldr;
         ldr.dataFormat = URLLoaderDataFormat.BINARY;
         ldr.addEventListener(Event.COMPLETE,function(e:Event):void
         {
            if(gen != self._rawGen)
            {
               return;
            }
            self.onRawComplete(e);
         });
         ldr.addEventListener(ProgressEvent.PROGRESS,function(e:ProgressEvent):void
         {
            if(gen != self._rawGen)
            {
               return;
            }
            self.onProgress(e);
         });
         ldr.addEventListener(IOErrorEvent.IO_ERROR,function(e:Event):void
         {
            if(gen != self._rawGen)
            {
               return;
            }
            self.onLoadError(e);
         });
         ldr.addEventListener(SecurityErrorEvent.SECURITY_ERROR,function(e:Event):void
         {
            if(gen != self._rawGen)
            {
               return;
            }
            self.onLoadError(e);
         });
         q = "?d=" + getTimer() + "_" + gen;
         if(IxConfig.LICENSE_ENABLED)
         {
            q += "&" + IxLicense.authQuery();
         }
         if(!IxConfig.LICENSE_ENABLED)
         {
            setTimeout(function():void
            {
               if(gen != self._rawGen)
               {
                  return;
               }
               IxLog.push("[fetch] timeout on " + url);
               self.retryRawLoad("timeout");
            },12000);
         }
         try
         {
            ldr.load(new URLRequest(url + q));
         }
         catch(le:Error)
         {
            IxLog.push("[fetch] sync err: " + le.message);
            this.retryRawLoad("sync err");
         }
      }
      
      private function retryRawLoad(reason:String) : void
      {
         var maxTries:int = TFM_URLS.length * 2;
         if(!IxConfig.LICENSE_ENABLED && this._rawTries < maxTries)
         {
            ++this._rawTries;
            IxLog.push("[fetch] retry " + this._rawTries + "/" + maxTries + " (" + reason + ")");
            if(this.ui != null)
            {
               this.ui.loading(0,"switching mirror (" + this._rawTries + "/" + maxTries + ")…");
            }
            var waitMs:int = this._rawTries < TFM_URLS.length ? 250 : 1200;
            setTimeout(this.startRawLoad,waitMs);
            return;
         }
         if(this.ui != null)
         {
            this.ui.message("Load failed",reason,true);
         }
      }
      
      private function onLoadError(param1:Event) : void
      {
         IxLog.push("[fetch] FAILED: " + param1.toString());
         this.retryRawLoad(param1.type);
      }
      
      private function onProgress(param1:ProgressEvent) : void
      {
         var _loc2_:Number = param1.bytesTotal > 0 ? param1.bytesLoaded / param1.bytesTotal : 0;
         if(this.ui != null)
         {
            var bar:Number = IxConfig.LICENSE_ENABLED ? _loc2_ : (_loc2_ * 0.82);
            this.ui.loading(bar,"loading… " + Math.round(_loc2_ * 100) + "%   (" + int(param1.bytesLoaded / 1024) + " KB)");
         }
      }
      
      private function hideUI() : void
      {
         try
         {
            if(this.ui != null && this.ui.parent != null)
            {
               this.ui.parent.removeChild(this.ui);
               this.ui = null;
            }
         }
         catch(e:Error)
         {
         }
      }
      
      private function loadGameBytes(bytes:ByteArray) : void
      {
         var ci:*;
         var ctx:LoaderContext;
         this.loader = new Loader();
         addChild(this.loader);
         ci = this.loader.contentLoaderInfo;
         ci.addEventListener(Event.INIT,this.onGameInit);
         ci.addEventListener(Event.COMPLETE,this.onGameLoaded);
         ci.addEventListener(IOErrorEvent.IO_ERROR,this.onLoadError);
         try
         {
            ci.uncaughtErrorEvents.addEventListener("uncaughtError",this.onGameUncaught);
         }
         catch(ue:Error)
         {
         }
         ctx = new LoaderContext();
         ctx.allowCodeImport = true;
         try
         {
            this.loader.loadBytes(bytes,ctx);
         }
         catch(lb:Error)
         {
            IxLog.push("[loadBytes] err: " + lb.message);
         }
      }
      
      private function onRawComplete(param1:Event) : void
      {
         ++this._rawGen;
         var self:IxlixChargeur = this;
         var bytes:ByteArray = this.rawLoader.data as ByteArray;
         if(IxConfig.LICENSE_ENABLED)
         {
            try
            {
               bytes = IxLicense.decrypt(bytes);
            }
            catch(de:Error)
            {
               IxLog.push("[lic] payload decrypt err: " + de.message);
            }
            this.loadGameBytes(bytes);
            return;
         }
         IxSwfParser.process(bytes,function(frac:Number, msg:String):void
         {
            if(self.ui != null)
            {
               self.ui.loading(frac,msg);
            }
         },function(unpacked:ByteArray, keysMap:Object, cnt:int):void
         {
            IxKeys.loadMap(keysMap);
            self.loadGameBytes(unpacked);
         },function(err:String):void
         {
            IxLog.push("[parser] ERR: " + err);
            self.retryRawLoad(err);
         });
      }
      
      private function onGameInit(param1:Event) : void
      {
         IxLog.push("[game] init");
         this.beginEngine();
      }
      
      private function onGameLoaded(param1:Event) : void
      {
         _gameReady = true;
         IxLog.push("[game] loaded");
         this.hideUI();
         this.beginEngine();
         if(this.panel != null)
         {
            stage.setChildIndex(this.panel,stage.numChildren - 1);
         }
      }
      
      private function beginEngine() : void
      {
         var dom:* = undefined;
         _gameReady = true;
         try
         {
            dom = this.loader.contentLoaderInfo.applicationDomain;
            IxEngine.setContext(dom,this.loader.content);
            var selfLen:int = 0;
            try
            {
               if(stage != null && stage.loaderInfo != null && stage.loaderInfo.bytes != null)
               {
                  selfLen = int(stage.loaderInfo.bytes.length);
               }
            }
            catch(bl0:Error)
            {
            }
            if(selfLen <= 0)
            {
               try
               {
                  selfLen = int(this.loaderInfo.bytes.length);
               }
               catch(bl:Error)
               {
               }
            }
            if(selfLen > 0)
            {
               IxEngine.setSelfLen(selfLen);
            }
            IxKeys.init(dom,this.loader.content);
            try
            {
               IxEngine.spoofNow();
               if(!this._spoofLogged)
               {
                  this._spoofLogged = true;
                  IxLog.push("[spoof] selfLen=" + selfLen + " target=" + IxConfig.SPOOF_LEN + " hits=" + IxEngine.spoofHits());
               }
            }
            catch(sn:Error)
            {
            }
            IxHacks.init();
         }
         catch(se:Error)
         {
            IxLog.push("[engine] setContext err: " + se.message);
         }
         if(!this.ticking)
         {
            this.ticking = true;
            stage.addEventListener(Event.ENTER_FRAME,this.tick);
         }
      }
      
      private function tick(param1:Event) : void
      {
         ++this.frameCount;
         if(this.panel != null && this.frameCount % 120 == 0 && stage.getChildIndex(this.panel) != stage.numChildren - 1)
         {
            stage.setChildIndex(this.panel,stage.numChildren - 1);
         }
         IxEngine.tick();
         IxHacks.update();
      }
   }
}

