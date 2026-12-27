package ixlix
{
   import flash.utils.ByteArray;
   
   public class IxNet
   {
      
      private static var _netLogCtr:int = 0;
      
      public function IxNet()
      {
         super();
      }
      
      public static function parsePacket(param1:int, param2:int, param3:ByteArray) : Boolean
      {
         var recvCls:Class = null;
         var recvName:String = null;
         var ba:ByteArray = null;
         var c:int = param1;
         var cc:int = param2;
         var body:ByteArray = param3;
         var bodyLen:int = body != null ? int(body.length) : 0;
         try
         {
            recvCls = IxKeys.clazz("ClassReciv");
            recvName = IxKeys.name("Recive");
            if(recvCls == null || recvName == null)
            {
               IxLog.push("[net] parsePacket " + c + "." + cc + " unresolved: ClassReciv=" + (recvCls != null ? "OK" : "NULL") + " Recive=" + (recvName != null ? "OK" : "NULL"));
               return false;
            }
            ba = new ByteArray();
            ba.writeByte(c);
            ba.writeByte(cc);
            if(bodyLen > 0)
            {
               body.position = 0;
               ba.writeBytes(body);
            }
            recvCls[recvName](ba);
            var _loc6_:int = int(_netLogCtr + 1);
            _netLogCtr = _loc6_;
            if(_netLogCtr % 60 == 1)
            {
               IxLog.push("[net] <in " + c + "." + cc + " len=" + (2 + bodyLen) + " OK (throttled)");
            }
            return true;
         }
         catch(e:Error)
         {
            IxLog.push("[net] parsePacket " + c + "." + cc + " err: " + e.message);
         }
         return false;
      }
      
      public static function sendPacket(param1:int, param2:int, param3:ByteArray) : Boolean
      {
         var pktCls:Class = null;
         var moteur:Class = null;
         var sat:String = null;
         var envoi:String = null;
         var sdata:String = null;
         var pkt:* = undefined;
         var c:int = param1;
         var cc:int = param2;
         var body:ByteArray = param3;
         var bodyLen:int = body != null ? int(body.length) : 0;
         try
         {
            pktCls = IxKeys.clazz("packet_out_class");
            moteur = IxKeys.clazz("MoteurReseau");
            sat = IxKeys.name("Satellite");
            envoi = IxKeys.name("envoieMessage");
            sdata = IxKeys.name("socket_data");
            if(pktCls == null || moteur == null || sat == null || envoi == null || sdata == null)
            {
               IxLog.push("[net] sendPacket " + c + "." + cc + " unresolved: packet_out_class=" + (pktCls != null ? "OK" : "NULL") + " MoteurReseau=" + (moteur != null ? "OK" : "NULL") + " Satellite=" + (sat != null ? "OK" : "NULL") + " envoieMessage=" + (envoi != null ? "OK" : "NULL") + " socket_data=" + (sdata != null ? "OK" : "NULL"));
               return false;
            }
            pkt = new pktCls(c,cc);
            if(bodyLen > 0)
            {
               body.position = 0;
               pkt[sdata].writeBytes(body);
            }
            moteur[sat][envoi](pkt);
            IxLog.push("[net] >out " + c + "." + cc + " len=" + (2 + bodyLen) + " OK");
            return true;
         }
         catch(e:Error)
         {
            IxLog.push("[net] sendPacket " + c + "." + cc + " err: " + e.message);
         }
         return false;
      }
      
      public static function applyMovePlayer(param1:int, param2:int, param3:Boolean, param4:int, param5:int, param6:Boolean) : Boolean
      {
         var ba:ByteArray = null;
         var x:int = param1;
         var y:int = param2;
         var tp:Boolean = param3;
         var vx:int = param4;
         var vy:int = param5;
         var b:Boolean = param6;
         try
         {
            ba = new ByteArray();
            lst_rev(ba,x);
            lst_rev(ba,y);
            ba.writeByte(int(tp));
            lst_rev(ba,vx);
            lst_rev(ba,vy);
            ba.writeByte(int(b));
            return parsePacket(8,3,ba);
         }
         catch(e:Error)
         {
            IxLog.push("[net] applyMovePlayer err: " + e.message);
         }
         return false;
      }
      
      public static function parseOldPacket(param1:int, param2:int, ... rest) : Boolean
      {
         var inner:ByteArray = null;
         var i:int = 0;
         var outer:ByteArray = null;
         var c:int = param1;
         var cc:int = param2;
         try
         {
            inner = new ByteArray();
            inner.writeByte(c);
            inner.writeByte(cc);
            i = 0;
            while(i < rest.length)
            {
               inner.writeByte(1);
               inner.writeUTFBytes(String(rest[i]));
               i++;
            }
            outer = new ByteArray();
            outer.writeShort(inner.length);
            outer.writeBytes(inner,0,inner.length);
            return parsePacket(1,1,outer);
         }
         catch(e:Error)
         {
            IxLog.push("[net] parseOldPacket err: " + e.message);
         }
         return false;
      }
      
      private static function lst_rev(param1:*, param2:*) : void
      {
         var _loc3_:* = param2 >> 7;
         if(_loc3_ == 0)
         {
            param1.writeByte(param2 & 0x7F | 0x80);
            param1.writeByte(0);
            return;
         }
         while(_loc3_ != 0)
         {
            if(_loc3_ == param2)
            {
               param1.writeByte(param2 & 0x7F);
               return;
            }
            param1.writeByte(param2 & 0x7F | 0x80);
            param2 = _loc3_;
            _loc3_ >>= 7;
         }
         param1.writeByte(param2 & 0x7F);
      }
      
      public static function classRecivResolved() : Boolean
      {
         return IxKeys.clazz("ClassReciv") != null;
      }
      
      public static function moteurResolved() : Boolean
      {
         return IxKeys.clazz("MoteurReseau") != null;
      }
      
      public static function status() : String
      {
         return "ClassReciv=" + (classRecivResolved() ? "OK" : "NULL") + " MoteurReseau=" + (moteurResolved() ? "OK" : "NULL") + " packet_out=" + (IxKeys.clazz("packet_out_class") != null ? "OK" : "NULL");
      }
   }
}

