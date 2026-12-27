package ixlix
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.system.ApplicationDomain;
   import flash.text.TextField;
   import flash.utils.describeType;
   import flash.utils.getTimer;
   
   public class IxKeys
   {
      
      private static var _domain:ApplicationDomain;
      
      private static var _root:Object;
      
      private static var TOK:Object = {
         "AFKc":"664574725",
         "ProxyInstance":"277243436124",
         "GameLenght":"66155426114",
         "GameDomain":"31625371354",
         "tempsPartieZero":"tempsPartieZero",
         "set_mouseSize":"4348866643223",
         "GameName":"616112561241",
         "ClipJoueur":"182147676758",
         "LsTS":"23155212524",
         "CheeHoleC":"742825168133",
         "CheeHole1":"4128766351224",
         "Hole2":"83425617112",
         "ClipFromage":"52564843284",
         "Puloc":"3138664127322",
         "Pulo1":"417183621666",
         "Pulo2":"47614827137",
         "CreationClass":"86525413774",
         "Creation_Object":"255485814648",
         "Guide":"317151348326",
         "ListeJoueur":"7368854463252",
         "player_id2":"51154447445",
         "Mort":"4385525568247",
         "ClassReciv":"75426144548",
         "Recive":"82343177836",
         "packet_out_class":"7456264256147",
         "socket_data":"642715345533",
         "MoteurReseau":"637745765748",
         "Satellite":"76316664368",
         "envoieMessage":"474231456343",
         "LeveC":"1257836667",
         "movingFunction1":"564623367213",
         "movingFunction2":"74824287311",
         "Leve1":"866277217237",
         "Leve_C":"3528852266",
         "Leve_1":"3824762535622",
         "player_id":"635286837513",
         "main_socket":"53382516517",
         "Socket1":"28582575135",
         "serveur":"272626316462",
         "data_len":"1254727878423",
         "data_offset":"278132468316",
         "data_id":"473333888758",
         "read_data":"181885686474",
         "jump":"562277783383",
         "is_jump":"5425467862155",
         "is_jump_field":"5425467862155",
         "is_down":"25772538186",
         "animation_course":"68868478662",
         "crouch":"8468721241322",
         "crouch2":"56646373537",
         "MovingRight":"53232386815",
         "MovingLeft":"64622171832",
         "static_side":"21521814243",
         "chatCommand":"1751856383178",
         "get_disconnect":"3784184528456",
         "chat_container":"56367483851",
         "chat_text_field":"43525231478",
         "CSync":"6768346635318",
         "Synchroniseur":"58764417153",
         "DistanceInvocClass":"7156562318126",
         "DistanceInvoc":"5468314274727",
         "getWing":"6816334475747",
         "setWing":"3135651314731",
         "round_code":"1558554171",
         "ui_element_class":"331628571",
         "set_prep_ui":"414778353557",
         "prep_ui_class":"244248663618",
         "prep_ui1_instance":"462451857822",
         "set_box":"38336342333",
         "set_draggable":"58865422418",
         "add_ui_element":"17473773716"
      };
      
      private static var _n:Object = {};
      
      private static var _ready:Boolean = false;
      
      private static var _keysLoaded:Boolean = false;
      
      private static var _clsCache:Object = {};
      
      private static var _qnameCache:Object = null;
      
      private static var _rootCache:Object = null;
      
      private static const MAP_CODE_KEYS:Array = ["map_code_int","map_code","CodeMap","codeMap","mapCode","num_map"];
      
      private static const MICE_COUNT_KEYS:Array = ["miceCount","mice_count","nbJoueurs","nb_joueurs","nbMice","totalMice","nbMiceRound"];
      
      private static const ROUND_CODE_KEYS:Array = ["round_code","CodeEnPart","round_code_int","roundCode"];
      
      private static var _mapField:String = null;
      
      private static var _mapHolder:Object = null;
      
      private static var _mapProbeAt:int = -100000;
      
      private static var _screenCache:String = "";
      
      private static var _screenAt:int = -100000;
      
      private static var _jumpDiag:Boolean = false;
      
      private static var _wingDiag:Boolean = false;
      
      private static var _probed:Boolean = false;
      
      public function IxKeys()
      {
         super();
      }
      
      public static function keysLoaded() : Boolean
      {
         return _keysLoaded;
      }
      
      public static function init(param1:ApplicationDomain, param2:Object) : void
      {
         var _loc3_:String = null;
         _domain = param1;
         _root = param2;
         for(_loc3_ in TOK)
         {
            _n[_loc3_] = getToken(String(TOK[_loc3_]));
         }
         _ready = true;
         IxLog.push("[keys] resolved " + count() + " keys");
      }
      
      private static function count() : int
      {
         var _loc2_:String = null;
         var _loc1_:int = 0;
         for(_loc2_ in _n)
         {
            _loc1_++;
         }
         return _loc1_;
      }
      
      public static function ready() : Boolean
      {
         return _ready && _root != null;
      }
      
      public static function loadMap(param1:Object) : void
      {
         var k:String = null;
         var merged:int = 0;
         if(param1 == null)
         {
            return;
         }
         for(k in param1)
         {
            if(k != "keys" && param1[k] != null)
            {
               TOK[k] = String(param1[k]);
               merged++;
            }
         }
         for(k in TOK)
         {
            _n[k] = getToken(String(TOK[k]));
         }
         _clsCache = {};
         _qnameCache = null;
         if(merged > 0)
         {
            _keysLoaded = true;
         }
         IxLog.push("[keys] loaded in-swf (" + merged + " fresh keys)");
         diag();
      }
      
      public static function loadJson(param1:String) : void
      {
         var re:RegExp = null;
         var merged:int = 0;
         var m:Object = null;
         var k:String = null;
         var key:String = null;
         var val:String = null;
         var json:String = param1;
         if(json == null || json.length == 0)
         {
            return;
         }
         try
         {
            re = /"([A-Za-z_][A-Za-z0-9_]*)"[ \t\r\n]*:[ \t\r\n]*"([^"]*)"/g;
            merged = 0;
            m = re.exec(json);
            while(m != null)
            {
               key = String(m[1]);
               val = String(m[2]);
               if(key != "keys")
               {
                  TOK[key] = val;
                  merged++;
               }
               m = re.exec(json);
            }
            for(k in TOK)
            {
               _n[k] = getToken(String(TOK[k]));
            }
            _clsCache = {};
            _qnameCache = null;
            if(merged > 0)
            {
               _keysLoaded = true;
            }
            IxLog.push("[keys] loaded keys.json (" + merged + " fresh keys, manual parse)");
            diag();
         }
         catch(e:Error)
         {
            IxLog.push("[keys] keys.json parse err: " + e.message);
         }
      }
      
      public static function diag() : void
      {
         if(root() == null)
         {
            IxLog.push("[keys/diag] keysLoaded=" + _keysLoaded + " (root not set yet)");
            return;
         }
         IxLog.push("[keys/diag] keysLoaded=" + _keysLoaded + " ClipJoueur=" + escName(String(_n["ClipJoueur"])) + " player=" + (player() != null ? "OK" : "NULL") + " cheese=" + (cheese() != null ? "OK" : "NULL") + " hole=" + (hole() != null ? "OK" : "NULL"));
      }
      
      private static function escName(param1:String) : String
      {
         var _loc4_:int = 0;
         if(param1 == null)
         {
            return "(null)";
         }
         var _loc2_:String = "";
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            _loc4_ = param1.charCodeAt(_loc3_);
            _loc2_ += _loc4_ < 32 || _loc4_ > 126 ? "\\x" + _loc4_.toString(16) : param1.charAt(_loc3_);
            _loc3_++;
         }
         return _loc2_;
      }
      
      private static function getToken(param1:String) : String
      {
         var _loc4_:int = 0;
         var _loc2_:String = "";
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            _loc4_ = param1.charCodeAt(_loc3_);
            if(_loc4_ >= 49 && _loc4_ <= 56)
            {
               _loc2_ += String.fromCharCode(_loc4_ - 48);
            }
            else
            {
               if(_loc4_ != 57)
               {
                  return param1;
               }
               _loc2_ += "\t";
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public static function name(param1:String) : String
      {
         return _n[param1];
      }
      
      public static function clazz(param1:String) : Class
      {
         return cls(param1);
      }
      
      private static function cls(param1:String) : Class
      {
         var _loc3_:Class = null;
         var _loc4_:String = null;
         var _loc5_:Class = null;
         if(_clsCache[param1] != null)
         {
            return _clsCache[param1] as Class;
         }
         var _loc2_:String = _n[param1];
         if(_loc2_ == null)
         {
            return null;
         }
         try
         {
            _loc3_ = dom().getDefinition(_loc2_) as Class;
            if(_loc3_ != null)
            {
               _clsCache[param1] = _loc3_;
               return _loc3_;
            }
         }
         catch(e:Error)
         {
         }
         try
         {
            _loc4_ = qnameFor(_loc2_);
            if(_loc4_ != null)
            {
               _loc5_ = dom().getDefinition(_loc4_) as Class;
               if(_loc5_ != null)
               {
                  _clsCache[param1] = _loc5_;
                  return _loc5_;
               }
            }
         }
         catch(e2:Error)
         {
         }
         return null;
      }
      
      private static function qnameFor(param1:String) : String
      {
         var built:Object;
         var names:* = undefined;
         var qn:String = null;
         var idx:int = 0;
         var lp:String = null;
         var local:String = param1;
         if(_qnameCache != null)
         {
            return _qnameCache[local];
         }
         if(dom() == null)
         {
            return null;
         }
         built = {};
         try
         {
            names = dom().getQualifiedDefinitionNames();
            if(names == null)
            {
               return null;
            }
            for each(qn in names)
            {
               if(qn != null)
               {
                  idx = qn.indexOf("::");
                  lp = idx >= 0 ? qn.substring(idx + 2) : qn;
                  if(built[lp] == null)
                  {
                     built[lp] = qn;
                  }
               }
            }
            _qnameCache = built;
         }
         catch(e:Error)
         {
            return null;
         }
         return _qnameCache[local];
      }
      
      public static function root() : Object
      {
         var _loc1_:Object = null;
         if(_rootCache != null)
         {
            return _rootCache;
         }
         try
         {
            _loc1_ = IxEngine.gameInstance();
            if(_loc1_ != null)
            {
               _rootCache = _loc1_;
               return _loc1_;
            }
         }
         catch(e:Error)
         {
         }
         return _root;
      }
      
      private static function dom() : ApplicationDomain
      {
         var _loc1_:ApplicationDomain = null;
         try
         {
            _loc1_ = IxEngine.gameDomain();
            if(_loc1_ != null)
            {
               return _loc1_;
            }
         }
         catch(e:Error)
         {
         }
         return _domain;
      }
      
      public static function player() : Object
      {
         try
         {
            return root()[_n["ClipJoueur"]];
         }
         catch(e:Error)
         {
         }
         return null;
      }
      
      public static function cheese() : Object
      {
         var _loc1_:Class = null;
         try
         {
            _loc1_ = cls("CheeHoleC");
            return _loc1_[_n["CheeHole1"]][_n["ClipFromage"]];
         }
         catch(e:Error)
         {
         }
         return null;
      }
      
      public static function hole() : Object
      {
         var _loc1_:Class = null;
         var _loc2_:* = undefined;
         try
         {
            _loc1_ = cls("CheeHoleC");
            _loc2_ = _loc1_[_n["CheeHole1"]][_n["Hole2"]][_n["LsTS"]];
            if(_loc2_ != null && _loc2_.length >= 3)
            {
               return _loc2_;
            }
         }
         catch(e:Error)
         {
         }
         return null;
      }
      
      public static function playerId2() : int
      {
         try
         {
            return int(player()[_n["player_id2"]]);
         }
         catch(e:Error)
         {
         }
         return 0;
      }
      
      public static function isDead() : Boolean
      {
         var _loc1_:Object = null;
         try
         {
            _loc1_ = player();
            return _loc1_ == null ? false : Boolean(_loc1_[_n["Mort"]]);
         }
         catch(e:Error)
         {
         }
         return false;
      }
      
      public static function hasCheese() : int
      {
         var _loc1_:String = null;
         var _loc2_:Object = null;
         try
         {
            _loc1_ = _n["has_cheese"];
            if(_loc1_ == null)
            {
               return -1;
            }
            _loc2_ = player();
            return _loc2_ == null ? 0 : int(_loc2_[_loc1_]);
         }
         catch(e:Error)
         {
         }
         return 0;
      }
      
      public static function playerName() : String
      {
         try
         {
            return String(player()[_n["GameName"]]);
         }
         catch(e:Error)
         {
         }
         return "";
      }
      
      public static function roundStamp() : Number
      {
         try
         {
            return Number(root()[_n["tempsPartieZero"]]);
         }
         catch(e:Error)
         {
         }
         return NaN;
      }
      
      private static function readIntField(param1:Array, param2:int) : int
      {
         var _loc5_:String = null;
         var _loc6_:* = undefined;
         var _loc3_:Object = root();
         if(_loc3_ == null)
         {
            return param2;
         }
         var _loc4_:int = 0;
         for(; _loc4_ < param1.length; _loc4_++)
         {
            _loc5_ = _n[param1[_loc4_]];
            if(_loc5_ != null)
            {
               try
               {
                  _loc6_ = _loc3_[_loc5_];
                  if(_loc6_ != null)
                  {
                     return int(_loc6_);
                  }
               }
               catch(e:Error)
               {
                  continue;
               }
            }
         }
         return param2;
      }
      
      public static function mapCodeLive() : int
      {
         var _loc2_:int = 0;
         if(_mapField != null && _mapHolder != null)
         {
            try
            {
               _loc2_ = parseAtCode(_mapHolder[_mapField]);
               if(_loc2_ > 0)
               {
                  return _loc2_;
               }
            }
            catch(e:Error)
            {
            }
            _mapField = null;
            _mapHolder = null;
         }
         var _loc1_:int = readIntField(MAP_CODE_KEYS,-1);
         if(_loc1_ > 0)
         {
            return _loc1_;
         }
         discoverMapField();
         if(_mapField != null && _mapHolder != null)
         {
            try
            {
               return parseAtCode(_mapHolder[_mapField]);
            }
            catch(e2:Error)
            {
            }
         }
         return -1;
      }
      
      private static function parseAtCode(param1:*) : int
      {
         var _loc5_:int = 0;
         if(param1 == null)
         {
            return -1;
         }
         var _loc2_:String = String(param1);
         if(_loc2_.length < 2 || _loc2_.charAt(0) != "@")
         {
            return -1;
         }
         var _loc3_:int = 1;
         while(_loc3_ < _loc2_.length)
         {
            _loc5_ = _loc2_.charCodeAt(_loc3_);
            if(_loc5_ < 48 || _loc5_ > 57)
            {
               return -1;
            }
            _loc3_++;
         }
         var _loc4_:int = int(_loc2_.substr(1));
         return _loc4_ > 0 ? _loc4_ : -1;
      }
      
      private static function discoverMapField() : void
      {
         var _loc5_:* = undefined;
         var _loc1_:int = getTimer();
         if(_loc1_ - _mapProbeAt < 1000)
         {
            return;
         }
         _mapProbeAt = _loc1_;
         var _loc2_:Array = [];
         var _loc3_:Object = root();
         if(_loc3_ != null)
         {
            try
            {
               _loc5_ = _loc3_[_n["ProxyInstance"]];
               if(_loc5_ != null)
               {
                  _loc2_.push(_loc5_);
               }
            }
            catch(ep:Error)
            {
            }
            _loc2_.push(_loc3_);
         }
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_.length)
         {
            if(scanHolderForAtCode(_loc2_[_loc4_]))
            {
               return;
            }
            _loc4_++;
         }
      }
      
      private static function scanHolderForAtCode(param1:Object) : Boolean
      {
         var _loc2_:String = null;
         var _loc3_:XML = null;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc8_:String = null;
         if(param1 == null)
         {
            return false;
         }
         try
         {
            for(_loc2_ in param1)
            {
               try
               {
                  if(parseAtCode(param1[_loc2_]) > 0)
                  {
                     _mapField = _loc2_;
                     _mapHolder = param1;
                     return true;
                  }
               }
               catch(ed:Error)
               {
               }
            }
         }
         catch(efi:Error)
         {
         }
         try
         {
            _loc3_ = describeType(param1);
            for each(_loc4_ in _loc3_.variable)
            {
               _loc6_ = String(_loc4_.@type);
               if(_loc6_ == "String")
               {
                  _loc7_ = String(_loc4_.@name);
                  try
                  {
                     if(parseAtCode(param1[_loc7_]) > 0)
                     {
                        _mapField = _loc7_;
                        _mapHolder = param1;
                        return true;
                     }
                  }
                  catch(ev:Error)
                  {
                     continue;
                  }
               }
            }
            for each(_loc5_ in _loc3_.accessor)
            {
               if(!(String(_loc5_.@type) != "String" || String(_loc5_.@access) == "writeonly"))
               {
                  _loc8_ = String(_loc5_.@name);
                  try
                  {
                     if(parseAtCode(param1[_loc8_]) > 0)
                     {
                        _mapField = _loc8_;
                        _mapHolder = param1;
                        return true;
                     }
                  }
                  catch(ea:Error)
                  {
                     continue;
                  }
               }
            }
         }
         catch(edt:Error)
         {
         }
         return false;
      }
      
      public static function miceCountLive() : int
      {
         var _loc1_:* = undefined;
         var _loc2_:int = 0;
         var _loc3_:String = null;
         try
         {
            _loc1_ = root()[_n["ListeJoueur"]];
            if(_loc1_ != null)
            {
               _loc2_ = 0;
               for(_loc3_ in _loc1_)
               {
                  if(_loc1_[_loc3_] != null)
                  {
                     _loc2_++;
                  }
               }
               return _loc2_;
            }
         }
         catch(e:Error)
         {
         }
         return readIntField(MICE_COUNT_KEYS,-1);
      }
      
      public static function roundCodeLive() : int
      {
         return readIntField(ROUND_CODE_KEYS,0);
      }
      
      public static function mouseGX() : Number
      {
         try
         {
            return Number(player().parent.mouseX);
         }
         catch(e:Error)
         {
         }
         return 0;
      }
      
      public static function mouseGY() : Number
      {
         try
         {
            return Number(player().parent.mouseY);
         }
         catch(e:Error)
         {
         }
         return 0;
      }
      
      public static function setImmortal(param1:Number) : void
      {
         try
         {
            root()[_n["tempsPartieZero"]] = param1;
         }
         catch(e:Error)
         {
         }
      }
      
      public static function isChatFocused() : Boolean
      {
         var _loc1_:Object = null;
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         try
         {
            _loc1_ = root();
            if(_loc1_ == null || _loc1_[_n["ClipJoueur"]] == null)
            {
               return false;
            }
            _loc2_ = _loc1_.stage;
            if(_loc2_ == null)
            {
               return false;
            }
            _loc3_ = _loc1_[_n["chat_container"]][_n["chat_text_field"]];
            return _loc3_ != null && _loc2_.focus == _loc3_;
         }
         catch(e:Error)
         {
         }
         return false;
      }
      
      public static function chatLogText() : String
      {
         var _loc1_:Object = null;
         var _loc2_:* = undefined;
         try
         {
            _loc1_ = root();
            if(_loc1_ != null)
            {
               _loc2_ = _loc1_[_n["chat_container"]][_n["chat_text_field"]];
               if(_loc2_ != null && _loc2_.text != null)
               {
                  return String(_loc2_.text);
               }
            }
         }
         catch(e:Error)
         {
         }
         return "";
      }
      
      public static function screenText() : String
      {
         var _loc3_:Object = null;
         var _loc4_:* = undefined;
         var _loc1_:int = getTimer();
         if(_loc1_ - _screenAt < 500)
         {
            return _screenCache;
         }
         _screenAt = _loc1_;
         var _loc2_:Array = [];
         try
         {
            _loc3_ = root();
            _loc4_ = _loc3_ != null ? _loc3_.stage : null;
            if(_loc4_ is DisplayObjectContainer)
            {
               collectText(_loc4_ as DisplayObjectContainer,0,_loc2_,new Array(0));
            }
         }
         catch(e:Error)
         {
         }
         _screenCache = _loc2_.join("\n");
         return _screenCache;
      }
      
      private static function collectText(param1:DisplayObjectContainer, param2:int, param3:Array, param4:Array) : void
      {
         var i:int;
         var n:int = 0;
         var ch:DisplayObject = null;
         var t:String = null;
         var c:DisplayObjectContainer = param1;
         var depth:int = param2;
         var sb:Array = param3;
         var count:Array = param4;
         if(c == null || depth > 10 || int(count[0]) > 1500)
         {
            return;
         }
         try
         {
            n = c.numChildren;
         }
         catch(e:Error)
         {
            return;
         }
         i = 0;
         while(i < n && int(count[0]) <= 1500)
         {
            count[0] = int(count[0]) + 1;
            try
            {
               ch = c.getChildAt(i);
            }
            catch(ec:Error)
            {
               i++;
               continue;
            }
            if(ch is TextField)
            {
               try
               {
                  t = (ch as TextField).text;
                  if(t != null && t.length > 0)
                  {
                     sb.push(t);
                  }
               }
               catch(et:Error)
               {
               }
            }
            else if(ch is DisplayObjectContainer)
            {
               collectText(ch as DisplayObjectContainer,depth + 1,sb,count);
            }
            i++;
         }
      }
      
      public static function chatCommand(param1:String) : void
      {
         var cmd:String = param1;
         var nm:String = _n["chatCommand"];
         if(nm == null)
         {
            IxLog.push("[hack] chatCommand: key unresolved");
            return;
         }
         try
         {
            root()[nm](cmd);
         }
         catch(e:Error)
         {
            IxLog.push("[hack] chatCommand err: " + e.message);
         }
      }
      
      public static function getDisconnect(param1:String) : void
      {
         var msg:String = param1;
         var nm:String = _n["get_disconnect"];
         if(nm == null)
         {
            IxLog.push("[hack] getDisconnect: key unresolved");
            return;
         }
         try
         {
            root()[nm](null,msg);
         }
         catch(e:Error)
         {
            IxLog.push("[hack] getDisconnect err: " + e.message);
         }
      }
      
      public static function setJump(param1:Number) : void
      {
         var c:Class = null;
         var before:* = undefined;
         var v:Number = param1;
         try
         {
            c = cls("Puloc");
            if(c == null)
            {
               if(!_jumpDiag)
               {
                  _jumpDiag = true;
                  IxLog.push("[keys] setJump: Puloc class UNRESOLVED — jump can\'t apply");
               }
               return;
            }
            if(!_jumpDiag)
            {
               _jumpDiag = true;
               before = "?";
               try
               {
                  before = c[_n["Pulo1"]][_n["Pulo2"]];
               }
               catch(eb:Error)
               {
               }
               IxLog.push("[keys] setJump: Puloc OK, Pulo1=" + escName(String(_n["Pulo1"])) + " Pulo2=" + escName(String(_n["Pulo2"])) + " before=" + before + " -> " + v);
            }
            c[_n["Pulo1"]][_n["Pulo2"]] = v;
         }
         catch(e:Error)
         {
            if(!_jumpDiag)
            {
               _jumpDiag = true;
               IxLog.push("[keys] setJump err: " + e.message);
            }
         }
      }
      
      public static function getJump() : Number
      {
         var _loc1_:Class = null;
         try
         {
            _loc1_ = cls("Puloc");
            if(_loc1_ != null)
            {
               return Number(_loc1_[_n["Pulo1"]][_n["Pulo2"]]);
            }
         }
         catch(e:Error)
         {
         }
         return NaN;
      }
      
      public static function setMouseSize(param1:Number) : void
      {
         var _loc2_:Object = null;
         try
         {
            _loc2_ = player();
            if(_loc2_ != null)
            {
               _loc2_[_n["set_mouseSize"]](param1);
            }
         }
         catch(e:Error)
         {
         }
      }
      
      public static function setLeve(param1:Number) : void
      {
         var _loc2_:Class = null;
         var _loc3_:Class = null;
         var _loc4_:Object = null;
         try
         {
            _loc2_ = cls("Leve_C");
            if(_loc2_ != null)
            {
               _loc2_[_n["Leve_1"]] = false;
            }
         }
         catch(e1:Error)
         {
         }
         try
         {
            _loc3_ = cls("LeveC");
            _loc4_ = player();
            if(_loc3_ != null && _loc4_ != null)
            {
               _loc3_[_n["Leve1"]](_loc4_,param1);
            }
         }
         catch(e2:Error)
         {
         }
      }
      
      public static function setDistanceInvoc(param1:Number) : void
      {
         var _loc2_:Class = null;
         try
         {
            _loc2_ = cls("DistanceInvocClass");
            if(_loc2_ != null)
            {
               _loc2_[_n["DistanceInvoc"]] = param1;
            }
         }
         catch(e:Error)
         {
         }
      }
      
      public static function isGuide() : Boolean
      {
         var _loc1_:Object = null;
         try
         {
            _loc1_ = player();
            return _loc1_ != null && Boolean(_loc1_[_n["Guide"]]);
         }
         catch(e:Error)
         {
         }
         return false;
      }
      
      public static function setGuide(param1:Boolean) : void
      {
         var _loc2_:Object = null;
         try
         {
            _loc2_ = player();
            if(_loc2_ != null)
            {
               _loc2_[_n["Guide"]] = param1;
            }
         }
         catch(e:Error)
         {
         }
         try
         {
            root()[_n["Guide"]] = param1;
         }
         catch(e2:Error)
         {
         }
      }
      
      public static function applyWings() : void
      {
         var p:Object = null;
         var wc:Class = null;
         try
         {
            p = player();
            if(p == null)
            {
               return;
            }
            wc = cls("setWing");
            if(!_wingDiag)
            {
               _wingDiag = true;
               IxLog.push("[keys] wings: getWing=" + escName(String(_n["getWing"])) + " setWing class=" + (wc != null ? "OK" : "NULL"));
            }
            if(wc != null && p[_n["getWing"]] == null)
            {
               p[_n["Guide"]] = true;
               p[_n["getWing"]] = new wc(p);
            }
         }
         catch(e:Error)
         {
            if(!_wingDiag)
            {
               _wingDiag = true;
               IxLog.push("[keys] wings err: " + e.message);
            }
         }
      }
      
      public static function probePlayerFields(param1:Boolean = false) : void
      {
         var p:Object;
         var bools:String;
         var ints:String;
         var n:int;
         var dk:String = null;
         var dv:* = undefined;
         var d:XML = null;
         var v:* = undefined;
         var t:String = null;
         var nm:String = null;
         var force:Boolean = param1;
         if(_probed && !force)
         {
            return;
         }
         p = player();
         if(p == null)
         {
            IxLog.push("[keys/probe] player() NULL");
            return;
         }
         _probed = true;
         bools = "";
         ints = "";
         n = 0;
         try
         {
            for(dk in p)
            {
               if(n > 80)
               {
                  break;
               }
               try
               {
                  dv = p[dk];
               }
               catch(ed:Error)
               {
                  continue;
               }
               if(dv is Boolean)
               {
                  bools += escName(dk) + "=" + dv + " ";
                  n++;
               }
               else if(dv is int || dv is uint)
               {
                  ints += escName(dk) + "=" + dv + " ";
                  n++;
               }
            }
         }
         catch(efi:Error)
         {
         }
         try
         {
            d = describeType(p);
            for each(v in d.variable)
            {
               t = String(v.@type);
               nm = escName(String(v.@name));
               try
               {
                  if(t == "Boolean")
                  {
                     bools += nm + "=" + p[v.@name] + " ";
                  }
                  else if(t == "int" || t == "uint")
                  {
                     ints += nm + "=" + p[v.@name] + " ";
                  }
               }
               catch(ev:Error)
               {
               }
            }
         }
         catch(edt:Error)
         {
         }
         IxLog.push("[keys/probe] player bools: " + (bools.length > 0 ? bools : "(none)"));
         IxLog.push("[keys/probe] player ints:  " + (ints.length > 0 ? ints : "(none)"));
         IxLog.push("[keys/probe] resolved-key state: Mort=" + fieldState(p,"Mort") + " MovingRight=" + fieldState(p,"MovingRight") + " player_id2=" + fieldState(p,"player_id2"));
      }
      
      private static function fieldState(param1:Object, param2:String) : String
      {
         var _loc3_:String = _n[param2];
         if(_loc3_ == null)
         {
            return "UNRESOLVED";
         }
         try
         {
            return param1.hasOwnProperty(_loc3_) ? "OK(" + param1[_loc3_] + ")" : "MISSING";
         }
         catch(e:Error)
         {
         }
         return "err";
      }
      
      public static function createObject(param1:int, param2:int, param3:int, param4:int = 0, param5:Number = 0, param6:Number = 0, param7:Boolean = true) : void
      {
         var _loc8_:Object = null;
         var _loc9_:Class = null;
         try
         {
            try
            {
               _loc9_ = cls("CSync");
               if(_loc9_ != null)
               {
                  _loc9_[_n["Synchroniseur"]] = true;
               }
            }
            catch(ecs:Error)
            {
            }
            _loc8_ = player();
            if(_loc8_ != null)
            {
               _loc8_[_n["Guide"]] = true;
            }
            root()[_n["Guide"]] = true;
            cls("CreationClass")[_n["Creation_Object"]](param1,param2,param3,param4,param5,param6,param7);
         }
         catch(e:Error)
         {
         }
      }
   }
}

