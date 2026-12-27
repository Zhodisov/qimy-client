package ixlix
{
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.SecurityErrorEvent;
   import flash.events.TimerEvent;
   import flash.net.SharedObject;
   import flash.net.URLLoader;
   import flash.net.URLLoaderDataFormat;
   import flash.net.URLRequest;
   import flash.system.Capabilities;
   import flash.utils.ByteArray;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class IxLicense
   {
      
      private static var _hbTimer:Timer;
      
      private static var _onKicked:Function;
      
      private static var _base:String = "";
      
      private static var _secret:String = "";
      
      private static var _key:String = "";
      
      private static var _uid:String = "";
      
      private static var _anchor:String = "";
      
      private static var _token:String = "";
      
      private static var _authorized:Boolean = false;
      
      private static var _hbEvery:int = 30;
      
      private static const SOL_NAME:String = "pgeix_8b2f41c9d7e6a30";
      
      private static const MIGRATE_OLD:String = "ixterr_id";
      
      private static const SOL_SECRET:String = "ixq_sol_7c1f3a9b2e";
      
      public function IxLicense()
      {
         super();
      }
      
      public static function authorized() : Boolean
      {
         return _authorized;
      }
      
      public static function key() : String
      {
         return _key;
      }
      
      public static function uid() : String
      {
         return _uid;
      }
      
      public static function token() : String
      {
         return _token;
      }
      
      private static function machineSig() : String
      {
         var _loc1_:String = null;
         try
         {
            _loc1_ = esc(Capabilities.os);
            if(_loc1_.indexOf("Windows") == 0)
            {
               _loc1_ = "Windows";
            }
            else if(_loc1_.indexOf("Mac") == 0)
            {
               _loc1_ = "Mac";
            }
            else if(_loc1_.indexOf("Linux") == 0)
            {
               _loc1_ = "Linux";
            }
            return _loc1_ + "|" + esc(Capabilities.cpuArchitecture) + "|" + esc(Capabilities.manufacturer);
         }
         catch(e:Error)
         {
         }
         return "unknown";
      }
      
      private static function solKey() : ByteArray
      {
         var _loc1_:ByteArray = new ByteArray();
         _loc1_.writeUTFBytes(SOL_SECRET);
         return _loc1_;
      }
      
      private static function readBlob() : Object
      {
         var _loc1_:SharedObject = null;
         var _loc2_:ByteArray = null;
         var _loc3_:String = null;
         var _loc4_:Array = null;
         try
         {
            _loc1_ = SharedObject.getLocal(SOL_NAME,"/");
            if(_loc1_.data == null || _loc1_.data.blob == null)
            {
               return null;
            }
            _loc2_ = rc4(solKey(),_loc1_.data.blob as ByteArray,256);
            _loc2_.position = 0;
            _loc3_ = _loc2_.readUTFBytes(_loc2_.length);
            _loc4_ = _loc3_.split("\n");
            if(_loc4_.length >= 2 && String(_loc4_[0]).length > 0)
            {
               return {
                  "uid":String(_loc4_[0]),
                  "anchor":String(_loc4_[1])
               };
            }
         }
         catch(e:Error)
         {
         }
         return null;
      }
      
      private static function writeBlob(param1:String, param2:String) : void
      {
         var _loc3_:ByteArray = null;
         var _loc4_:ByteArray = null;
         var _loc5_:SharedObject = null;
         var _loc6_:SharedObject = null;
         try
         {
            _loc3_ = new ByteArray();
            _loc3_.writeUTFBytes(param1 + "\n" + (param2 == null ? "" : param2) + "\n" + machineSig());
            _loc4_ = rc4(solKey(),_loc3_,256);
            _loc5_ = SharedObject.getLocal(SOL_NAME,"/");
            _loc5_.data.blob = _loc4_;
            try
            {
               _loc5_.flush();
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
            _loc6_ = SharedObject.getLocal("qimy_boot","/");
            if(_loc6_ != null && _loc6_.data != null)
            {
               _loc6_.data.uid = param1;
               if(param2 != null && param2.length > 0)
               {
                  _loc6_.data.anchor = param2;
               }
               try
               {
                  _loc6_.flush();
               }
               catch(fbe:Error)
               {
               }
            }
         }
         catch(e2:Error)
         {
         }
      }
      
      private static function readLegacy() : Object
      {
         var _loc1_:SharedObject = null;
         var _loc2_:Object = null;
         var _loc3_:SharedObject = null;
         var _loc4_:Object = null;
         try
         {
            _loc1_ = SharedObject.getLocal(MIGRATE_OLD,"/");
            _loc2_ = _loc1_.data.uid;
            if(_loc2_ != null && String(_loc2_).length > 0)
            {
               return {
                  "uid":String(_loc2_),
                  "anchor":(_loc1_.data.anchor != null ? String(_loc1_.data.anchor) : "")
               };
            }
         }
         catch(e:Error)
         {
         }
         try
         {
            _loc3_ = SharedObject.getLocal(MIGRATE_OLD);
            _loc4_ = _loc3_.data.uid;
            if(_loc4_ != null && String(_loc4_).length > 0)
            {
               return {
                  "uid":String(_loc4_),
                  "anchor":(_loc3_.data.anchor != null ? String(_loc3_.data.anchor) : "")
               };
            }
         }
         catch(e2:Error)
         {
         }
         return null;
      }
      
      private static function readFallback() : Object
      {
         var _loc1_:SharedObject = null;
         try
         {
            _loc1_ = SharedObject.getLocal("qimy_boot","/");
            if(_loc1_ != null && _loc1_.data != null && _loc1_.data.uid != null && String(_loc1_.data.uid).length > 0)
            {
               return {
                  "uid":String(_loc1_.data.uid),
                  "anchor":(_loc1_.data.anchor != null ? String(_loc1_.data.anchor) : "")
               };
            }
         }
         catch(e:Error)
         {
         }
         return null;
      }
      
      public static function ensureUid() : String
      {
         if(_uid != null && _uid.length > 0)
         {
            return _uid;
         }
         var _loc1_:Object = readBlob();
         if(_loc1_ == null)
         {
            _loc1_ = readFallback();
         }
         if(_loc1_ == null)
         {
            _loc1_ = readLegacy();
         }
         if(_loc1_ != null)
         {
            _uid = _loc1_.uid;
            _anchor = _loc1_.anchor;
            writeBlob(_uid,_anchor);
            return _uid;
         }
         _uid = "IX-" + getTimer().toString(36) + "-" + int(Math.random() * 2147483647).toString(36) + int(Math.random() * 2147483647).toString(36);
         _anchor = "";
         writeBlob(_uid,_anchor);
         return _uid;
      }
      
      private static function readAnchor() : String
      {
         if(_anchor != null && _anchor.length > 0)
         {
            return _anchor;
         }
         var _loc1_:Object = readBlob();
         if(_loc1_ == null)
         {
            _loc1_ = readFallback();
         }
         if(_loc1_ != null)
         {
            _anchor = _loc1_.anchor;
         }
         return _anchor == null ? "" : _anchor;
      }
      
      private static function writeAnchor(param1:String) : void
      {
         if(param1 == null)
         {
            param1 = "";
         }
         _anchor = param1;
         writeBlob(_uid,_anchor);
      }
      
      private static function fingerprint() : String
      {
         try
         {
            return esc(Capabilities.os) + "|" + Capabilities.screenResolutionX + "x" + Capabilities.screenResolutionY + "|" + esc(Capabilities.language) + "|" + esc(Capabilities.version) + "|" + esc(Capabilities.cpuArchitecture);
         }
         catch(e:Error)
         {
         }
         return "?";
      }
      
      private static function esc(param1:String) : String
      {
         if(param1 == null)
         {
            return "";
         }
         return param1.split("&").join("").split("|").join("").split(" ").join("_");
      }
      
      public static function begin(param1:String, param2:String, param3:String, param4:Function, param5:Function = null) : void
      {
         var url:String;
         var ldr:URLLoader;
         var fail:Function;
         var base:String = param1;
         var secret:String = param2;
         var licenseKey:String = param3;
         var onResult:Function = param4;
         var onKicked:Function = param5;
         _base = base;
         _secret = secret;
         _key = licenseKey == null ? "" : licenseKey.replace(/^\s+|\s+$/g,"").toUpperCase();
         _onKicked = onKicked;
         ensureUid();
         IxLog.push("[lic] auth uid=" + _uid + " key=" + (_key.length > 0 ? _key.substr(0,8) + "…" : "(none)"));
         url = _base + "/auth?key=" + enc(_key) + "&uid=" + enc(_uid) + "&fp=" + enc(fingerprint()) + "&a=" + enc(readAnchor()) + "&d=" + getTimer();
         ldr = new URLLoader();
         ldr.dataFormat = URLLoaderDataFormat.TEXT;
         ldr.addEventListener(Event.COMPLETE,function(param1:Event):void
         {
            var _loc5_:String = null;
            var _loc2_:String = String((param1.currentTarget as URLLoader).data);
            var _loc3_:Boolean = parseBool(_loc2_,"ok");
            var _loc4_:String = parseStr(_loc2_,"reason");
            if(_loc3_)
            {
               _token = parseStr(_loc2_,"token");
               _loc5_ = parseStr(_loc2_,"heartbeat");
               if(_loc5_ != null && _loc5_.length > 0)
               {
                  _hbEvery = int(_loc5_);
               }
               writeAnchor(parseStr(_loc2_,"anchor"));
               _authorized = _token != null && _token.length > 0;
               IxLog.push("[lic] AUTH OK (session " + _token.substr(0,8) + "… hb=" + _hbEvery + "s)");
               startHeartbeat();
            }
            else
            {
               _authorized = false;
               IxLog.push("[lic] AUTH DENIED: " + _loc4_);
            }
            safeCall(onResult,[_authorized,_authorized ? "ok" : _loc4_]);
         });
         fail = function(param1:Event):void
         {
            _authorized = false;
            IxLog.push("[lic] auth request failed: " + param1.toString());
            safeCall(onResult,[false,"server unreachable"]);
         };
         ldr.addEventListener(IOErrorEvent.IO_ERROR,fail);
         ldr.addEventListener(SecurityErrorEvent.SECURITY_ERROR,fail);
         try
         {
            ldr.load(new URLRequest(url));
         }
         catch(le:Error)
         {
            safeCall(onResult,[false,"load error: " + le.message]);
         }
      }
      
      private static function startHeartbeat() : void
      {
         if(_hbTimer != null)
         {
            return;
         }
         _hbTimer = new Timer(_hbEvery * 1000);
         _hbTimer.addEventListener(TimerEvent.TIMER,onHeartbeat);
         _hbTimer.start();
      }
      
      private static function onHeartbeat(param1:TimerEvent) : void
      {
         var e:TimerEvent = param1;
         var url:String = _base + "/heartbeat?key=" + enc(_key) + "&uid=" + enc(_uid) + "&t=" + enc(_token) + "&d=" + getTimer();
         var ldr:URLLoader = new URLLoader();
         ldr.dataFormat = URLLoaderDataFormat.TEXT;
         ldr.addEventListener(Event.COMPLETE,function(param1:Event):void
         {
            var _loc2_:String = String((param1.currentTarget as URLLoader).data);
            if(!parseBool(_loc2_,"ok"))
            {
               _authorized = false;
               IxLog.push("[lic] session ended: " + parseStr(_loc2_,"reason"));
               if(_hbTimer != null)
               {
                  _hbTimer.stop();
               }
               safeCall(_onKicked,[parseStr(_loc2_,"reason")]);
            }
         });
         try
         {
            ldr.load(new URLRequest(url));
         }
         catch(le:Error)
         {
         }
      }
      
      public static function authQuery() : String
      {
         return "key=" + enc(_key) + "&uid=" + enc(_uid) + "&t=" + enc(_token);
      }
      
      public static function decrypt(param1:ByteArray) : ByteArray
      {
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.writeUTFBytes(_key + ":" + _secret + ":" + _token);
         return rc4(_loc2_,param1,256);
      }
      
      public static function rc4(param1:ByteArray, param2:ByteArray, param3:int) : ByteArray
      {
         var _loc4_:Vector.<int> = new Vector.<int>(256,true);
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < 256)
         {
            _loc4_[_loc5_] = _loc5_;
            _loc5_++;
         }
         var _loc9_:int = int(param1.length);
         if(_loc9_ == 0)
         {
            _loc9_ = 1;
         }
         _loc5_ = 0;
         while(_loc5_ < 256)
         {
            _loc6_ = _loc6_ + _loc4_[_loc5_] + (param1.length > 0 ? param1[_loc5_ % param1.length] : 0) & 0xFF;
            _loc7_ = _loc4_[_loc5_];
            _loc4_[_loc5_] = _loc4_[_loc6_];
            _loc4_[_loc6_] = _loc7_;
            _loc5_++;
         }
         _loc5_ = 0;
         _loc6_ = 0;
         _loc8_ = 0;
         while(_loc8_ < param3)
         {
            _loc5_ = _loc5_ + 1 & 0xFF;
            _loc6_ = _loc6_ + _loc4_[_loc5_] & 0xFF;
            _loc7_ = _loc4_[_loc5_];
            _loc4_[_loc5_] = _loc4_[_loc6_];
            _loc4_[_loc6_] = _loc7_;
            _loc8_++;
         }
         var _loc10_:ByteArray = new ByteArray();
         var _loc11_:int = int(param2.length);
         _loc8_ = 0;
         while(_loc8_ < _loc11_)
         {
            _loc5_ = _loc5_ + 1 & 0xFF;
            _loc6_ = _loc6_ + _loc4_[_loc5_] & 0xFF;
            _loc7_ = _loc4_[_loc5_];
            _loc4_[_loc5_] = _loc4_[_loc6_];
            _loc4_[_loc6_] = _loc7_;
            _loc10_.writeByte(param2[_loc8_] ^ _loc4_[_loc4_[_loc5_] + _loc4_[_loc6_] & 0xFF]);
            _loc8_++;
         }
         _loc10_.position = 0;
         return _loc10_;
      }
      
      private static function enc(param1:String) : String
      {
         return encodeURIComponent(param1 == null ? "" : param1);
      }
      
      private static function parseBool(param1:String, param2:String) : Boolean
      {
         var _loc3_:RegExp = new RegExp("\"" + param2 + "\"\\s*:\\s*(true|false)");
         var _loc4_:Object = _loc3_.exec(param1);
         return _loc4_ != null && String(_loc4_[1]) == "true";
      }
      
      private static function parseStr(param1:String, param2:String) : String
      {
         var _loc3_:RegExp = new RegExp("\"" + param2 + "\"\\s*:\\s*(?:\"([^\"]*)\"|([0-9]+))");
         var _loc4_:Object = _loc3_.exec(param1);
         if(_loc4_ == null)
         {
            return "";
         }
         return _loc4_[1] != null ? String(_loc4_[1]) : String(_loc4_[2]);
      }
      
      private static function safeCall(param1:Function, param2:Array) : void
      {
         if(param1 != null)
         {
            try
            {
               param1.apply(null,param2);
            }
            catch(e:Error)
            {
            }
         }
      }
   }
}

