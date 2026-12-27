package ixlix
{
   public class IxConfig
   {
      
      private static const PAD:Vector.<int> = new <int>[55,155,76,226,109,20,168,95];
      
      private static const SECRET_ENC:Vector.<int> = new <int>[94,202,111,198,171,186,102,115,72,222,179,16,228,103,166,89,151,68,200,138,107,127,26,149,214,251,5,137,41,208,3,203,118,228,7,29,144,157,138,4,109,108,149,100,85,25,197,234,228,114,44,255];
      
      private static const GAMEURL_ENC:Vector.<int> = new <int>[95,198,106,233,243,246,113,113,77,221,248,17,175,49,184,9,157,26,150,217,104,102,90,130,142,244,21,215,126,195,11,193,116,183,16,10,222,159];
      
      private static const BASE_ENC:Vector.<int> = new <int>[95,198,106,233,243,246,113,113,77,221,248,17,175,49,184,9,157,26,150,217,104];
      
      private static const SPOOF_ENC:Vector.<int> = new <int>[86,194,110,163,230,141,44,33,17,153,176,78,243,108,255,91,194,99,231,187,119,58,89,150,192,193,61,245,72,255,39,229,94,145,99,36,134,203,145,59,4,78,175,79,32,108,191,155,218,31,97,253];
      
      public static var GAME_URL:String = dec(GAMEURL_ENC);
      
      public static const LICENSE_ENABLED:Boolean = false;
      
      public static var LICENSE_BASE:String = dec(BASE_ENC);
      
      public static var LICENSE_SECRET:String = dec(SECRET_ENC);
      
      public static const SPOOF_ENABLED:Boolean = true;
      
      public static const INBOUND_SNOOP:Boolean = false;
      
      public static var SPOOF_DOMAIN:String = dec(SPOOF_ENC);
      
      public static const SPOOF_LEN:int = 8125;
      
      public static const SPOOF_HOST_MARKERS:Array = ["file:","127.0.0.1","localhost","ixlix",".swf/[[dynamic]]","transformice.swf?"];
      
      public static const SPOOF_DOMAIN_BOOL_FIELD:String = "\x06\x05\x05\x06\x03\x06\x06\b\x03\x07";
      
      public static const SPOOF_LEN_FIELD:String = "\x06\x06\x01\x05\x05\x04\x02\x06\x01\x01\x04";
      
      public static const SPOOF_FRAMES:int = 500;
      
      public function IxConfig()
      {
         super();
      }
      
      private static function dec(param1:Vector.<int>) : String
      {
         var _loc2_:String = "";
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ += String.fromCharCode((int(param1[_loc3_]) ^ PAD[_loc3_ % PAD.length] ^ _loc3_ * 41 & 0xFF) & 0xFF);
            _loc3_++;
         }
         return _loc2_;
      }
   }
}

