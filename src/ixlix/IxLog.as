package ixlix
{
   import flash.net.SharedObject;
   import flash.net.URLRequest;
   import flash.net.sendToURL;
   
   public class IxLog
   {
      
      private static var _so:SharedObject;
      
      private static const SO_NAME:String = "ixlix_log";
      
      private static var _lines:Array = [];
      
      private static var _max:int = 300;
      
      private static var _subs:Array = [];
      
      private static var _soBuf:String = "";
      
      private static var _base:String = "http://127.0.0.1:8801";
      
      public function IxLog()
      {
         super();
      }
      
      public static function setBase(param1:String) : void
      {
         if(param1 != null && param1.length > 0)
         {
            _base = param1;
         }
      }
      
      private static function forward(param1:String) : void
      {
         try
         {
            sendToURL(new URLRequest(_base + "/log?m=" + encodeURIComponent(param1)));
         }
         catch(e:Error)
         {
         }
      }
      
      public static function previousSession() : String
      {
         var _loc1_:String = "";
         try
         {
            _so = SharedObject.getLocal(SO_NAME);
            if(Boolean(_so.data) && Boolean(_so.data.lastLog))
            {
               _loc1_ = String(_so.data.lastLog);
            }
            _so.data.lastLog = "";
            _so.flush();
         }
         catch(e:Error)
         {
         }
         return _loc1_;
      }
      
      public static function push(param1:String) : void
      {
         var _loc2_:int = 0;
         _lines.push(param1);
         while(_lines.length > _max)
         {
            _lines.shift();
         }
         forward(param1);
         try
         {
            _soBuf += param1 + "\n";
            if(_soBuf.length > 12000)
            {
               _soBuf = _soBuf.substr(_soBuf.length - 12000);
            }
            if(_so == null)
            {
               _so = SharedObject.getLocal(SO_NAME);
            }
            _so.data.lastLog = _soBuf;
            _so.flush();
         }
         catch(eSO:Error)
         {
         }
         _loc2_ = 0;
         while(_loc2_ < _subs.length)
         {
            try
            {
               (_subs[_loc2_] as Function)(param1);
            }
            catch(e:Error)
            {
            }
            _loc2_++;
         }
      }
      
      public static function all() : Array
      {
         return _lines;
      }
      
      public static function subscribe(param1:Function) : void
      {
         _subs.push(param1);
      }
   }
}

