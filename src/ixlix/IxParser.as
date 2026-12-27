package ixlix
{
   import flash.utils.ByteArray;
   import flash.utils.Endian;
   
   public class IxParser
   {
      
      private static var _subs:Array = [];
      
      private static var _lastSeen:Object = new Object();
      
      private static var _seenIds:Object = {};
      
      public function IxParser()
      {
         super();
      }
      
      public static function subscribe(param1:Function) : void
      {
         _subs.push(param1);
      }
      
      public static function unsubscribe(param1:Function) : void
      {
         var _loc2_:* = int(_subs.length - 1);
         while(_loc2_ >= 0)
         {
            if(_subs[_loc2_] === param1)
            {
               _subs.splice(_loc2_,1);
            }
            _loc2_--;
         }
      }
      
      public static function onPacket(param1:ByteArray) : void
      {
         emit(param1);
      }
      
      private static function emit(param1:ByteArray) : void
      {
         var idKey:String;
         var snap:ByteArray = null;
         var sig:String = null;
         var idHi:int = 0;
         var idLo:int = 0;
         var body:ByteArray = null;
         var buf:ByteArray = param1;
         if(buf == null || buf.length < 2)
         {
            return;
         }
         snap = new ByteArray();
         snap.endian = Endian.BIG_ENDIAN;
         try
         {
            buf.position = 0;
            buf.readBytes(snap,0,buf.length);
            snap.position = 0;
         }
         catch(eS:Error)
         {
            return;
         }
         sig = snap.length + ":" + snap[0] + ":" + snap[1];
         if(_lastSeen.sig === sig && _lastSeen.len === snap.length)
         {
            return;
         }
         _lastSeen.sig = sig;
         _lastSeen.len = snap.length;
         idHi = int(snap[0]);
         idLo = int(snap[1]);
         idKey = idHi + "." + idLo;
         if(_seenIds[idKey] == null || idHi == 5 && idLo == 2)
         {
            _seenIds[idKey] = true;
            IxLog.push("[in] <pkt " + idHi + "." + idLo + " len=" + snap.length);
         }
         body = new ByteArray();
         body.endian = Endian.BIG_ENDIAN;
         if(snap.length > 2)
         {
            try
            {
               snap.position = 2;
               snap.readBytes(body,0,snap.length - 2);
            }
            catch(eB:Error)
            {
            }
         }
         body.position = 0;
         dispatch(idHi,idLo,body);
      }
      
      private static function dispatch(param1:int, param2:int, param3:ByteArray) : void
      {
         var idHi:int = param1;
         var idLo:int = param2;
         var body:ByteArray = param3;
         var i:int = 0;
         while(i < _subs.length)
         {
            try
            {
               body.position = 0;
               (_subs[i] as Function)(idHi,idLo,body);
            }
            catch(e:Error)
            {
               IxLog.push("[parser] sub ERR " + e.message);
            }
            i++;
         }
      }
      
      public static function hexPreview(param1:ByteArray, param2:int = 32) : String
      {
         var _loc3_:uint = 0;
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:String = null;
         if(param1 == null)
         {
            return "";
         }
         _loc3_ = param1.position;
         _loc4_ = param1.length < param2 ? int(param1.length) : param2;
         _loc5_ = "";
         try
         {
            param1.position = 0;
            _loc6_ = 0;
            while(_loc6_ < _loc4_)
            {
               _loc7_ = int(param1.readUnsignedByte());
               _loc8_ = _loc7_.toString(16);
               if(_loc8_.length < 2)
               {
                  _loc8_ = "0" + _loc8_;
               }
               _loc5_ += (_loc6_ > 0 ? " " : "") + _loc8_;
               _loc6_++;
            }
            if(param1.length > _loc4_)
            {
               _loc5_ += " ...";
            }
         }
         catch(e:Error)
         {
         }
         try
         {
            param1.position = _loc3_;
         }
         catch(eR:Error)
         {
         }
         return _loc5_;
      }
   }
}

