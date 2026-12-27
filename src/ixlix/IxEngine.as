package ixlix
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Loader;
   import flash.events.Event;
   import flash.net.Socket;
   import flash.system.ApplicationDomain;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import flash.utils.Endian;
   import flash.utils.describeType;
   import flash.utils.getQualifiedClassName;
   import flash.utils.getTimer;
   import org.as3commons.bytecode.abc.LNamespace;
   import org.as3commons.bytecode.abc.QualifiedName;
   import org.as3commons.bytecode.abc.enum.NamespaceKind;
   import org.as3commons.bytecode.abc.enum.Opcode;
   import org.as3commons.bytecode.emit.IAbcBuilder;
   import org.as3commons.bytecode.emit.IClassBuilder;
   import org.as3commons.bytecode.emit.ICtorBuilder;
   import org.as3commons.bytecode.emit.IMethodBuilder;
   import org.as3commons.bytecode.emit.IPackageBuilder;
   import org.as3commons.bytecode.emit.impl.AbcBuilder;
   
   public class IxEngine
   {
      
      private static var _domain:ApplicationDomain;
      
      private static var _root:DisplayObject;
      
      private static var _conn:Object;
      
      private static var _sockHolder:Object;
      
      private static var _sockProp:String;
      
      private static var _sockType:String;
      
      private static var _wrapperClass:Class;
      
      private static var _liveWrapper:Object;
      
      private static var _inboundArmed:Boolean = false;
      
      private static var _snoops:int = 0;
      
      private static var _outboundArmed:Boolean = false;
      
      private static var _wrapperBuilding:Boolean = false;
      
      private static var _inCount:int = 0;
      
      private static var _outCount:int = 0;
      
      private static var _frames:int = 0;
      
      private static var _selfLen:int = 0;
      
      private static var _spoofFrames:int = 0;
      
      private static var _spoofHits:int = 0;
      
      private static var _nextFP:int = 0;
      
      private static var _fpInited:Boolean = false;
      
      private static var _streamBuf:ByteArray = new ByteArray();
      
      private static var _diagDone:Boolean = false;
      
      private static var _afkCache:Object = null;
      
      private static var _domainsCache:Array = null;
      
      private static var _domainsFrame:int = -99999;
      
      private static var _connKlass:Class = null;
      
      private static var _connStatic:String = null;
      
      private static var _connEnumFrame:int = -99999;
      
      private static var _afkKlass:Class = null;
      
      private static var _afkStatic:String = null;
      
      private static var _afkEnumFrame:int = -99999;
      
      private static var _afkDomain:ApplicationDomain = null;
      
      private static var _sockEnumFrame:int = -99999;
      
      private static const ENUM_EVERY:int = 120;
      
      private static var _spoofLenFields:Array = null;
      
      private static var _spoofDomFields:Array = null;
      
      private static var _dtCache:Object = {};
      
      private static var _keysInboundArmed:Boolean = false;
      
      private static var _snoopSwaps:int = 0;
      
      private static var _inboundRestored:Boolean = false;
      
      private static var _outAttempts:int = 0;
      
      private static var _sockSeen:int = 0;
      
      private static var _sockConn:int = 0;
      
      private static var _gateKlass:Class = null;
      
      private static var _gateField:String = null;
      
      private static var _gateCfgInst:Object = null;
      
      private static var _gateDelayField:String = null;
      
      private static var _gateCandK:Class = null;
      
      private static var _gateCandF:String = null;
      
      private static var _gateCandV0:int = 0;
      
      private static var _gateCandT0:int = 0;
      
      private static var _gateConfirmFrame:int = -1;
      
      private static var _gateEnumFrame:int = -100000;
      
      public function IxEngine()
      {
         super();
      }
      
      public static function setContext(param1:ApplicationDomain, param2:DisplayObject) : void
      {
         _domain = param1;
         _root = param2;
         IxParser.subscribe(countInbound);
      }
      
      public static function setSelfLen(param1:int) : void
      {
         _selfLen = param1;
      }
      
      public static function spoofHits() : int
      {
         return _spoofHits;
      }
      
      private static function collectAllDomains() : Array
      {
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc8_:DisplayObjectContainer = null;
         var _loc9_:int = 0;
         if(_domainsCache != null && _frames - _domainsFrame < ENUM_EVERY)
         {
            return _domainsCache;
         }
         _domainsFrame = _frames;
         var _loc1_:Array = [];
         var _loc2_:Dictionary = new Dictionary(true);
         addDomain(_domain,_loc2_,_loc1_);
         try
         {
            addDomain(ApplicationDomain.currentDomain,_loc2_,_loc1_);
         }
         catch(e0:Error)
         {
         }
         var _loc3_:Array = [_root];
         var _loc4_:Dictionary = new Dictionary(true);
         var _loc5_:* = 400;
         while(_loc3_.length > 0 && _loc5_-- > 0)
         {
            _loc6_ = _loc3_.shift();
            if(!(_loc6_ == null || _loc4_[_loc6_] != null))
            {
               _loc4_[_loc6_] = true;
               if(_loc6_ is Loader)
               {
                  try
                  {
                     addDomain((_loc6_ as Loader).contentLoaderInfo.applicationDomain,_loc2_,_loc1_);
                  }
                  catch(le:Error)
                  {
                  }
                  try
                  {
                     _loc7_ = (_loc6_ as Loader).content;
                     if(_loc7_ != null)
                     {
                        _loc3_.push(_loc7_);
                     }
                  }
                  catch(le2:Error)
                  {
                  }
               }
               if(_loc6_ is DisplayObjectContainer)
               {
                  _loc8_ = _loc6_ as DisplayObjectContainer;
                  _loc9_ = 0;
                  while(_loc9_ < _loc8_.numChildren)
                  {
                     try
                     {
                        _loc3_.push(_loc8_.getChildAt(_loc9_));
                     }
                     catch(ce:Error)
                     {
                     }
                     _loc9_++;
                  }
               }
            }
         }
         _domainsCache = _loc1_;
         return _loc1_;
      }
      
      private static function addDomain(param1:ApplicationDomain, param2:Dictionary, param3:Array) : void
      {
         if(param1 == null || param2[param1] != null)
         {
            return;
         }
         param2[param1] = true;
         param3.push(param1);
      }
      
      private static function countInbound(param1:int, param2:int, param3:ByteArray) : void
      {
         var _loc5_:int = int(_inCount + 1);
         _inCount = _loc5_;
      }
      
      public static function inCount() : int
      {
         return _inCount;
      }
      
      public static function outCount() : int
      {
         return _outCount;
      }
      
      public static function inboundArmed() : Boolean
      {
         return _inboundArmed;
      }
      
      public static function keysInboundArmed() : Boolean
      {
         return _keysInboundArmed;
      }
      
      public static function outboundArmed() : Boolean
      {
         return _outboundArmed;
      }
      
      public static function socketsWrapped() : int
      {
         return _outboundArmed ? 1 : 0;
      }
      
      public static function snoopCount() : int
      {
         return _snoops;
      }
      
      public static function fpInited() : Boolean
      {
         return _fpInited;
      }
      
      public static function netUp() : Boolean
      {
         try
         {
            if(_liveWrapper != null && (_liveWrapper.wrapped as Socket).connected)
            {
               return true;
            }
         }
         catch(e:Error)
         {
         }
         return false;
      }
      
      public static function forceCloseSockets() : void
      {
         var _loc1_:Class = null;
         var _loc2_:String = null;
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc6_:Object = null;
         var _loc7_:Array = null;
         var _loc8_:String = null;
         var _loc9_:Object = null;
         var _loc10_:* = undefined;
         IxLog.push("[net] forceCloseSockets called — terminating game connections");
         try
         {
            if(_liveWrapper != null && _liveWrapper.wrapped is Socket)
            {
               try
               {
                  (_liveWrapper.wrapped as Socket).close();
               }
               catch(e0:Error)
               {
               }
            }
         }
         catch(e1:Error)
         {
         }
         try
         {
            if(_sockHolder != null && _sockProp != null && _sockHolder[_sockProp] is Socket)
            {
               try
               {
                  (_sockHolder[_sockProp] as Socket).close();
               }
               catch(e2:Error)
               {
               }
            }
         }
         catch(e3:Error)
         {
         }
         try
         {
            _loc1_ = IxKeys.clazz("MoteurReseau");
            _loc2_ = IxKeys.name("Satellite");
            _loc3_ = IxKeys.name("main_socket");
            _loc4_ = IxKeys.name("Socket1");
            _loc5_ = IxKeys.name("serveur");
            _loc6_ = findAfkForSpoof();
            if(_loc6_ != null && _loc6_.instance != null && _loc1_ != null)
            {
               _loc7_ = [_loc2_,_loc3_];
               for each(_loc8_ in _loc7_)
               {
                  if(_loc8_ != null && _loc1_[_loc8_] != null)
                  {
                     _loc9_ = _loc1_[_loc8_];
                     try
                     {
                        if(_loc4_ != null && _loc5_ != null && _loc9_[_loc4_] != null && _loc9_[_loc5_] != null)
                        {
                           _loc10_ = _loc6_.instance[_loc9_[_loc4_]](_loc9_[_loc5_]);
                           if(_loc10_ != null && _loc10_ is Socket)
                           {
                              try
                              {
                                 (_loc10_ as Socket).close();
                              }
                              catch(se:Error)
                              {
                              }
                           }
                        }
                     }
                     catch(e4:Error)
                     {
                        continue;
                     }
                  }
               }
            }
         }
         catch(e5:Error)
         {
         }
      }
      
      public static function state() : String
      {
         if(!_inboundArmed)
         {
            return "hunting for game socket…";
         }
         if(_outboundArmed)
         {
            return "● HOOKED — in+out live";
         }
         return "● sniffing inbound (arming out…)";
      }
      
      public static function tick() : void
      {
         var _loc2_:int = int(_frames + 1);
         _frames = _loc2_;
         if(_domain == null)
         {
            return;
         }
         if(IxConfig.INBOUND_SNOOP && IxKeys.keysLoaded() && _frames % 5 == 0)
         {
            tryArmKeysInbound();
         }
         else if(!IxConfig.INBOUND_SNOOP && !_inboundRestored)
         {
            _inboundRestored = true;
            restoreGameBuffers();
         }
         if(!_inboundArmed)
         {
            if(IxConfig.SPOOF_ENABLED && _spoofFrames < IxConfig.SPOOF_FRAMES)
            {
               _loc2_ = int(_spoofFrames + 1);
               _spoofFrames = _loc2_;
               if(_spoofFrames <= 90 || _frames % 8 == 0)
               {
                  spoofTick();
               }
            }
            if(IxConfig.INBOUND_SNOOP && _frames % 15 == 0)
            {
               tryArmInbound();
            }
            return;
         }
      }
      
      private static function dumpDiag() : void
      {
         var host:Object;
         var d:XML = null;
         var v:* = undefined;
         var t:String = null;
         var iv:int = 0;
         var s:String = null;
         _diagDone = true;
         var afk:Object = null;
         try
         {
            afk = findAfkForSpoof();
         }
         catch(e0:Error)
         {
         }
         IxLog.push("[diag] domains=" + collectAllDomains().length + " selfLen=" + _selfLen);
         if(afk == null)
         {
            IxLog.push("[diag] AFK not found");
            return;
         }
         host = afk.instance != null ? afk.instance : afk.klass;
         IxLog.push("[diag] AFK=" + getQualifiedClassName(host));
         if(IxConfig.SPOOF_DOMAIN_BOOL_FIELD.length > 0)
         {
            try
            {
               IxLog.push("[diag] boolFld=" + afk.klass[IxConfig.SPOOF_DOMAIN_BOOL_FIELD]);
            }
            catch(eb:Error)
            {
               IxLog.push("[diag] boolFld MISSING");
            }
         }
         if(afk.instance != null && IxConfig.SPOOF_LEN_FIELD.length > 0)
         {
            try
            {
               IxLog.push("[diag] lenFld=" + afk.instance[IxConfig.SPOOF_LEN_FIELD]);
            }
            catch(el:Error)
            {
               IxLog.push("[diag] lenFld MISSING");
            }
         }
         if(afk.instance != null)
         {
            try
            {
               d = describeType(afk.instance);
               for each(v in d.variable)
               {
                  t = String(v.@type);
                  try
                  {
                     if(t == "int" || t == "uint" || t == "Number")
                     {
                        iv = int(afk.instance[v.@name]);
                        if(iv == _selfLen || iv > 50000)
                        {
                           IxLog.push("[diag] int ." + escFld(String(v.@name)) + "=" + iv);
                        }
                     }
                     else if(t == "String")
                     {
                        s = afk.instance[v.@name] as String;
                        if(s != null && (s.indexOf("http") >= 0 || s.indexOf("app:") >= 0 || s.indexOf(".swf") >= 0))
                        {
                           IxLog.push("[diag] str ." + escFld(String(v.@name)) + "=" + s.substr(0,64));
                        }
                     }
                  }
                  catch(ev:Error)
                  {
                  }
               }
            }
            catch(ed:Error)
            {
            }
         }
      }
      
      private static function escFld(param1:String) : String
      {
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc2_:String = "";
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            _loc4_ = param1.charCodeAt(_loc3_);
            if(_loc4_ < 32 || _loc4_ > 126)
            {
               _loc5_ = _loc4_.toString(16);
               if(_loc5_.length < 2)
               {
                  _loc5_ = "0" + _loc5_;
               }
               _loc2_ += "\\x" + _loc5_;
            }
            else
            {
               _loc2_ += param1.charAt(_loc3_);
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public static function gameInstance() : Object
      {
         var _loc1_:* = undefined;
         try
         {
            if(_afkKlass != null && _afkStatic != null)
            {
               _loc1_ = _afkKlass[_afkStatic];
               if(_loc1_ != null)
               {
                  return _loc1_;
               }
            }
         }
         catch(e:Error)
         {
         }
         return null;
      }
      
      public static function gameDomain() : ApplicationDomain
      {
         return _afkDomain != null ? _afkDomain : _domain;
      }
      
      public static function spoofNow() : void
      {
         if(!IxConfig.SPOOF_ENABLED)
         {
            return;
         }
         try
         {
            spoofTick();
         }
         catch(e:Error)
         {
         }
      }
      
      private static function spoofTick() : void
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         try
         {
            if(_afkCache == null || _afkCache.instance == null)
            {
               _afkCache = findAfkForSpoof();
            }
            _loc1_ = _afkCache;
            if(_loc1_ != null)
            {
               if(IxConfig.SPOOF_DOMAIN_BOOL_FIELD.length > 0)
               {
                  try
                  {
                     _loc1_.klass[IxConfig.SPOOF_DOMAIN_BOOL_FIELD] = true;
                     var _loc4_:int = int(_spoofHits + 1);
                     _spoofHits = _loc4_;
                  }
                  catch(eb:Error)
                  {
                  }
               }
               if(_loc1_.instance != null && IxConfig.SPOOF_LEN_FIELD.length > 0)
               {
                  try
                  {
                     _loc1_.instance[IxConfig.SPOOF_LEN_FIELD] = IxConfig.SPOOF_LEN;
                     _loc4_ = int(_spoofHits + 1);
                     _spoofHits = _loc4_;
                  }
                  catch(el:Error)
                  {
                  }
               }
               if(_loc1_.instance != null)
               {
                  spoofInstance(_loc1_.instance);
               }
            }
         }
         catch(e1:Error)
         {
         }
         spoofByKey();
         if(_spoofFrames <= 90)
         {
            try
            {
               if(_root != null)
               {
                  spoofVersionOn(_root);
               }
            }
            catch(er1:Error)
            {
            }
            try
            {
               _loc2_ = gameInstance();
               if(_loc2_ != null)
               {
                  spoofVersionOn(_loc2_);
               }
            }
            catch(er2:Error)
            {
            }
         }
      }
      
      private static function spoofByKey() : void
      {
         var _loc5_:Object = null;
         var _loc6_:Object = null;
         var _loc1_:String = null;
         var _loc2_:String = null;
         try
         {
            _loc1_ = IxKeys.name("GameLenght");
         }
         catch(e0:Error)
         {
         }
         try
         {
            _loc2_ = IxKeys.name("GameDomain");
         }
         catch(e1:Error)
         {
         }
         if(_loc1_ == null && _loc2_ == null)
         {
            return;
         }
         var _loc3_:Array = [];
         try
         {
            _loc5_ = gameInstance();
            if(_loc5_ != null)
            {
               _loc3_.push(_loc5_);
            }
         }
         catch(e2:Error)
         {
         }
         if(_root != null)
         {
            _loc3_.push(_root);
         }
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc6_ = _loc3_[_loc4_];
            _loc4_++;
            if(_loc1_ != null)
            {
               try
               {
                  _loc6_[_loc1_] = IxConfig.SPOOF_LEN;
                  var _loc8_:int = int(_spoofHits + 1);
                  _spoofHits = _loc8_;
               }
               catch(eg:Error)
               {
               }
            }
            if(_loc2_ != null)
            {
               try
               {
                  _loc6_[_loc2_] = IxConfig.SPOOF_DOMAIN;
                  _loc8_ = int(_spoofHits + 1);
                  _spoofHits = _loc8_;
               }
               catch(ed:Error)
               {
               }
            }
         }
      }
      
      private static function findAfkForSpoof() : Object
      {
         var domains:Array;
         var di:int;
         var ci:* = undefined;
         var dom:ApplicationDomain = null;
         var names:* = undefined;
         var cn:String = null;
         var klass:Class = null;
         var d:XML = null;
         var hasSocket:Boolean = false;
         var fv:* = undefined;
         var sv:* = undefined;
         var inst:* = undefined;
         if(_afkKlass != null)
         {
            ci = null;
            try
            {
               if(_afkStatic != null)
               {
                  ci = _afkKlass[_afkStatic];
               }
            }
            catch(ec:Error)
            {
            }
            return {
               "klass":_afkKlass,
               "instance":ci
            };
         }
         if(_frames - _afkEnumFrame < ENUM_EVERY)
         {
            return null;
         }
         _afkEnumFrame = _frames;
         domains = collectAllDomains();
         di = 0;
         while(di < domains.length)
         {
            dom = domains[di] as ApplicationDomain;
            di++;
            try
            {
               names = dom.getQualifiedDefinitionNames();
               if(names != null)
               {
                  for each(cn in names)
                  {
                     if(!(cn == null || cn.indexOf("flash.") == 0))
                     {
                        try
                        {
                           klass = dom.getDefinition(cn) as Class;
                        }
                        catch(e2:Error)
                        {
                           continue;
                        }
                        if(klass != null)
                        {
                           try
                           {
                              d = describeType(klass);
                           }
                           catch(e3:Error)
                           {
                              continue;
                           }
                           hasSocket = false;
                           for each(fv in d.factory[0].variable)
                           {
                              if(String(fv.@type) == "flash.net::Socket")
                              {
                                 hasSocket = true;
                                 break;
                              }
                           }
                           if(hasSocket)
                           {
                              for each(sv in d.variable)
                              {
                                 if(String(sv.@type) == cn)
                                 {
                                    _afkKlass = klass;
                                    _afkStatic = String(sv.@name);
                                    _afkDomain = dom;
                                    try
                                    {
                                       inst = klass[sv.@name];
                                       return {
                                          "klass":klass,
                                          "instance":inst
                                       };
                                    }
                                    catch(ge:Error)
                                    {
                                    }
                                 }
                              }
                              _afkKlass = klass;
                              _afkDomain = dom;
                              return {
                                 "klass":klass,
                                 "instance":null
                              };
                           }
                        }
                     }
                  }
               }
            }
            catch(e:Error)
            {
            }
         }
         return null;
      }
      
      private static function spoofInstance(param1:*) : void
      {
         var lenF:Array;
         var domF:Array;
         var i:int = 0;
         var d:XML = null;
         var v:* = undefined;
         var t:String = null;
         var nm:String = null;
         var s:String = null;
         var inst:* = param1;
         if(inst == null)
         {
            return;
         }
         if(_spoofLenFields != null)
         {
            i = 0;
            while(i < _spoofLenFields.length)
            {
               try
               {
                  inst[_spoofLenFields[i]] = IxConfig.SPOOF_LEN;
                  var _loc4_:int = int(_spoofHits + 1);
                  _spoofHits = _loc4_;
               }
               catch(e1:Error)
               {
               }
               i++;
            }
            i = 0;
            while(i < _spoofDomFields.length)
            {
               try
               {
                  inst[_spoofDomFields[i]] = IxConfig.SPOOF_DOMAIN;
                  _loc4_ = int(_spoofHits + 1);
                  _spoofHits = _loc4_;
               }
               catch(e2:Error)
               {
               }
               i++;
            }
            return;
         }
         if(_spoofFrames > 120)
         {
            return;
         }
         try
         {
            d = describeType(inst);
         }
         catch(e:Error)
         {
            return;
         }
         lenF = [];
         domF = [];
         for each(v in d.variable)
         {
            t = String(v.@type);
            nm = String(v.@name);
            try
            {
               if(t == "int" || t == "uint" || t == "Number")
               {
                  if(_selfLen > 0 && int(inst[nm]) == _selfLen)
                  {
                     inst[nm] = IxConfig.SPOOF_LEN;
                     lenF.push(nm);
                     var _loc6_:int = int(_spoofHits + 1);
                     _spoofHits = _loc6_;
                  }
               }
               else if(t == "String")
               {
                  s = inst[nm] as String;
                  if(s != null && s != IxConfig.SPOOF_DOMAIN && markerMatch(s))
                  {
                     inst[nm] = IxConfig.SPOOF_DOMAIN;
                     domF.push(nm);
                     _loc6_ = int(_spoofHits + 1);
                     _spoofHits = _loc6_;
                  }
               }
            }
            catch(ev:Error)
            {
            }
         }
         if(lenF.length > 0 || domF.length > 0)
         {
            _spoofLenFields = lenF;
            _spoofDomFields = domF;
         }
      }
      
      private static function spoofVersionOn(param1:*) : void
      {
         var d:XML;
         var qcn:String = null;
         var v:* = undefined;
         var t:String = null;
         var nm:String = null;
         var s:String = null;
         var inst:* = param1;
         if(inst == null)
         {
            return;
         }
         try
         {
            qcn = getQualifiedClassName(inst);
         }
         catch(eq:Error)
         {
            return;
         }
         d = dtOf(inst,qcn);
         if(d == null)
         {
            return;
         }
         for each(v in d.variable)
         {
            t = String(v.@type);
            nm = String(v.@name);
            try
            {
               if(t == "int" || t == "uint" || t == "Number")
               {
                  if(_selfLen > 0 && int(inst[nm]) == _selfLen)
                  {
                     inst[nm] = IxConfig.SPOOF_LEN;
                     var _loc6_:int = int(_spoofHits + 1);
                     _spoofHits = _loc6_;
                  }
               }
               else if(t == "String")
               {
                  s = inst[nm] as String;
                  if(s != null && s != IxConfig.SPOOF_DOMAIN && markerMatch(s))
                  {
                     inst[nm] = IxConfig.SPOOF_DOMAIN;
                     _loc6_ = int(_spoofHits + 1);
                     _spoofHits = _loc6_;
                  }
               }
            }
            catch(ev2:Error)
            {
            }
         }
      }
      
      private static function markerMatch(param1:String) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         var _loc2_:String = param1.toLowerCase();
         var _loc3_:int = 0;
         while(_loc3_ < IxConfig.SPOOF_HOST_MARKERS.length)
         {
            if(_loc2_.indexOf(String(IxConfig.SPOOF_HOST_MARKERS[_loc3_]).toLowerCase()) >= 0)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      private static function dtOf(param1:*, param2:String) : XML
      {
         var x:XML;
         var obj:* = param1;
         var qcn:String = param2;
         if(qcn != null && _dtCache[qcn] != null)
         {
            return _dtCache[qcn] as XML;
         }
         x = null;
         try
         {
            x = describeType(obj);
         }
         catch(e:Error)
         {
            return null;
         }
         if(qcn != null)
         {
            _dtCache[qcn] = x;
         }
         return x;
      }
      
      private static function valueSpoofWalk() : void
      {
         var obj:* = undefined;
         var qcn:String = null;
         var d:XML = null;
         var dc0:DisplayObjectContainer = null;
         var j:int = 0;
         var v:* = undefined;
         var vt:String = null;
         var sval:* = undefined;
         var oval:* = undefined;
         var dc:DisplayObjectContainer = null;
         var i:int = 0;
         var lc:* = undefined;
         var queue:Array = [_root];
         var visited:Dictionary = new Dictionary(true);
         var budget:int = 1200;
         while(queue.length > 0 && budget-- > 0)
         {
            obj = queue.shift();
            if(!(obj == null || visited[obj] != null))
            {
               visited[obj] = true;
               try
               {
                  qcn = getQualifiedClassName(obj);
               }
               catch(qe:Error)
               {
                  continue;
               }
               if(qcn == null || qcn.indexOf("flash.") == 0)
               {
                  if(obj is DisplayObjectContainer)
                  {
                     dc0 = obj as DisplayObjectContainer;
                     j = 0;
                     while(j < dc0.numChildren)
                     {
                        try
                        {
                           queue.push(dc0.getChildAt(j));
                        }
                        catch(ce0:Error)
                        {
                        }
                        j++;
                     }
                  }
               }
               else
               {
                  d = dtOf(obj,qcn);
                  if(d != null)
                  {
                     for each(v in d.variable)
                     {
                        vt = String(v.@type);
                        try
                        {
                           if(vt == "String")
                           {
                              sval = obj[v.@name];
                              if(sval is String && markerMatch(sval as String))
                              {
                                 obj[v.@name] = IxConfig.SPOOF_DOMAIN;
                                 var _loc5_:int = int(_spoofHits + 1);
                                 _spoofHits = _loc5_;
                              }
                           }
                           else if(vt == "int" || vt == "uint" || vt == "Number")
                           {
                              if(_selfLen > 0 && int(obj[v.@name]) == _selfLen)
                              {
                                 obj[v.@name] = IxConfig.SPOOF_LEN;
                                 _loc5_ = int(_spoofHits + 1);
                                 _spoofHits = _loc5_;
                              }
                           }
                           else if(vt != "Boolean" && vt != "Function" && vt != "flash.utils::ByteArray" && vt != "flash.geom::Point" && vt != "flash.geom::Rectangle")
                           {
                              oval = obj[v.@name];
                              if(oval != null)
                              {
                                 queue.push(oval);
                              }
                           }
                        }
                        catch(pe:Error)
                        {
                        }
                     }
                  }
                  if(obj is DisplayObjectContainer)
                  {
                     dc = obj as DisplayObjectContainer;
                     i = 0;
                     while(i < dc.numChildren)
                     {
                        try
                        {
                           queue.push(dc.getChildAt(i));
                        }
                        catch(ce:Error)
                        {
                        }
                        i++;
                     }
                  }
                  if(obj is Loader)
                  {
                     try
                     {
                        lc = (obj as Loader).content;
                        if(lc != null)
                        {
                           queue.push(lc);
                        }
                     }
                     catch(le:Error)
                     {
                        continue;
                     }
                  }
               }
            }
         }
      }
      
      private static function restoreGameBuffers() : void
      {
         var moteur:Class = null;
         var sdName:String = null;
         var holders:Array = null;
         var i:int = 0;
         var hn:String = null;
         var holder:Object = null;
         try
         {
            moteur = IxKeys.clazz("MoteurReseau");
            if(moteur == null)
            {
               return;
            }
            sdName = IxKeys.name("socket_data");
            if(sdName == null)
            {
               return;
            }
            holders = [IxKeys.name("main_socket"),IxKeys.name("Satellite")];
            i = 0;
            while(i < holders.length)
            {
               hn = holders[i];
               i++;
               if(hn != null)
               {
                  try
                  {
                     holder = moteur[hn];
                     if(holder != null && holder[sdName] is IxSnoopBuffer)
                     {
                        holder[sdName] = new ByteArray();
                        IxLog.push("[in] restored game buffer on " + hn + " (snoop disabled)");
                     }
                  }
                  catch(eh:Error)
                  {
                     continue;
                  }
               }
            }
         }
         catch(e:Error)
         {
            IxLog.push("[in] restore err: " + e.message);
         }
      }
      
      private static function tryArmKeysInbound() : void
      {
         var _loc1_:Class = IxKeys.clazz("MoteurReseau");
         if(_loc1_ == null)
         {
            return;
         }
         var _loc2_:Boolean = swapSocketData(_loc1_,"main_socket","main");
         var _loc3_:Boolean = swapSocketData(_loc1_,"Satellite","bulle");
         if(!_keysInboundArmed && _loc2_ && _loc3_)
         {
            _keysInboundArmed = true;
            IxLog.push("[in] keys-snoop armed (main+bulle socket_data)");
         }
      }
      
      private static function swapSocketData(param1:Class, param2:String, param3:String) : Boolean
      {
         var holderName:String = null;
         var sdName:String = null;
         var holder:Object = null;
         var cur:* = undefined;
         var snoop:IxSnoopBuffer = null;
         var old:ByteArray = null;
         var moteur:Class = param1;
         var holderKey:String = param2;
         var label:String = param3;
         try
         {
            holderName = IxKeys.name(holderKey);
            sdName = IxKeys.name("socket_data");
            if(holderName == null || sdName == null)
            {
               return false;
            }
            holder = moteur[holderName];
            if(holder == null)
            {
               return false;
            }
            try
            {
               cur = holder[sdName];
            }
            catch(ge:Error)
            {
               return false;
            }
            if(cur is IxSnoopBuffer)
            {
               return true;
            }
            snoop = new IxSnoopBuffer(IxParser.onPacket);
            if(cur is ByteArray)
            {
               try
               {
                  old = cur as ByteArray;
                  if(old.length >= 2)
                  {
                     old.position = 0;
                     old.readBytes(snoop,0,old.length);
                  }
               }
               catch(ce:Error)
               {
               }
            }
            holder[sdName] = snoop;
            var _loc6_:int = int(_snoopSwaps + 1);
            _snoopSwaps = _loc6_;
            IxLog.push("[in] snoop socket_data on " + label + (cur == null ? " (fresh)" : " (RE-SWAP #" + _snoopSwaps + " — game replaced buffer)"));
            return true;
         }
         catch(e:Error)
         {
            IxLog.push("[in] snoop " + label + " err: " + e.message);
         }
         return false;
      }
      
      private static function tryArmInbound() : void
      {
         var d:XML = null;
         var v:* = undefined;
         var cur:* = undefined;
         var snoop:IxSnoopBuffer = null;
         if(_conn == null)
         {
            _conn = findConnectionInstance();
         }
         if(_conn == null)
         {
            return;
         }
         try
         {
            d = describeType(_conn);
            for each(v in d.variable)
            {
               if(String(v.@type) == "flash.utils::ByteArray")
               {
                  try
                  {
                     cur = _conn[v.@name];
                  }
                  catch(ge:Error)
                  {
                     continue;
                  }
                  if(!(cur is IxSnoopBuffer))
                  {
                     try
                     {
                        snoop = new IxSnoopBuffer(IxParser.onPacket);
                        _conn[v.@name] = snoop;
                        var _loc5_:int = int(_snoops + 1);
                        _snoops = _loc5_;
                        IxLog.push("[in] snoop on ." + v.@name);
                     }
                     catch(se:Error)
                     {
                     }
                     continue;
                  }
               }
            }
            if(_snoops > 0)
            {
               _inboundArmed = true;
               IxLog.push("[in] armed (" + _snoops + " buffer(s))");
            }
         }
         catch(e:Error)
         {
         }
      }
      
      private static function findConnectionInstance() : Object
      {
         var domains:Array;
         var di:int;
         var cinst:* = undefined;
         var dom:ApplicationDomain = null;
         var names:* = undefined;
         var cn:String = null;
         var klass:Class = null;
         var inst:Object = null;
         var kd:XML = null;
         var sv:* = undefined;
         if(_connKlass != null)
         {
            if(_connStatic != null)
            {
               try
               {
                  cinst = _connKlass[_connStatic];
                  if(cinst != null)
                  {
                     return cinst;
                  }
               }
               catch(ec:Error)
               {
               }
            }
            return null;
         }
         if(_frames - _connEnumFrame < ENUM_EVERY)
         {
            return null;
         }
         _connEnumFrame = _frames;
         domains = collectAllDomains();
         di = 0;
         while(di < domains.length)
         {
            dom = domains[di] as ApplicationDomain;
            di++;
            try
            {
               names = dom.getQualifiedDefinitionNames();
               if(names != null)
               {
                  for each(cn in names)
                  {
                     if(!(cn == null || cn.indexOf("flash.") == 0))
                     {
                        try
                        {
                           klass = dom.getDefinition(cn) as Class;
                        }
                        catch(e2:Error)
                        {
                           continue;
                        }
                        if(!(klass == null || !classMatchesConnection(klass,true)))
                        {
                           _connKlass = klass;
                           try
                           {
                              kd = describeType(klass);
                              for each(sv in kd.variable)
                              {
                                 if(String(sv.@type) == cn)
                                 {
                                    _connStatic = String(sv.@name);
                                    break;
                                 }
                              }
                           }
                           catch(ekd:Error)
                           {
                           }
                           IxLog.push("[in] connection class: " + cn);
                           inst = staticInstanceOf(klass,cn);
                           if(inst != null)
                           {
                              return inst;
                           }
                        }
                     }
                  }
               }
            }
            catch(eEnum:Error)
            {
            }
         }
         return null;
      }
      
      private static function staticInstanceOf(param1:Class, param2:String) : Object
      {
         var _loc3_:XML = null;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         try
         {
            _loc3_ = describeType(param1);
            for each(_loc4_ in _loc3_.variable)
            {
               if(String(_loc4_.@type) == param2)
               {
                  try
                  {
                     _loc5_ = param1[_loc4_.@name];
                     if(_loc5_ != null)
                     {
                        return _loc5_;
                     }
                  }
                  catch(ge:Error)
                  {
                     continue;
                  }
               }
            }
         }
         catch(e:Error)
         {
         }
         return null;
      }
      
      private static function classMatchesConnection(param1:*, param2:Boolean) : Boolean
      {
         var _loc3_:XML = null;
         var _loc4_:XML = null;
         var _loc5_:XMLList = null;
         var _loc6_:XMLList = null;
         var _loc7_:XMLList = null;
         var _loc8_:* = undefined;
         try
         {
            _loc3_ = describeType(param1);
            _loc4_ = param2 ? _loc3_.factory[0] : null;
            _loc5_ = param2 ? _loc4_.extendsClass : _loc3_.extendsClass;
            _loc6_ = param2 ? _loc4_.implementsInterface : _loc3_.implementsInterface;
            _loc7_ = param2 ? _loc4_.method : _loc3_.method;
            if(_loc5_.length() != 1 || String(_loc5_[0].@type) != "Object")
            {
               return false;
            }
            if(_loc6_.length() != 0)
            {
               return false;
            }
            for each(_loc8_ in _loc7_)
            {
               if(_loc8_.parameter.length() == 1 && String(_loc8_.parameter[0].@type) == "flash.events::SecurityErrorEvent")
               {
                  return true;
               }
            }
         }
         catch(e:Error)
         {
         }
         return false;
      }
      
      private static function tryArmOutbound() : void
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         if(_sockHolder == null)
         {
            if(_frames - _sockEnumFrame < ENUM_EVERY)
            {
               return;
            }
            _sockEnumFrame = _frames;
            var _loc4_:int = int(_outAttempts + 1);
            _outAttempts = _loc4_;
            _loc1_ = findSocketHolder();
            if(_loc1_ == null)
            {
               _loc2_ = null;
               try
               {
                  _loc2_ = gameInstance();
               }
               catch(eg:Error)
               {
               }
               IxLog.push("[out] no socket found (attempt " + _outAttempts + " gameInst=" + (_loc2_ != null ? "OK" : "NULL") + " socketsSeen=" + _sockSeen + " connected=" + _sockConn + ")");
               return;
            }
            _sockHolder = _loc1_.holder;
            _sockProp = _loc1_.prop;
            _sockType = _loc1_.type;
            IxLog.push("[out] socket " + _sockType + " on ." + _sockProp + " connected=" + _loc1_.connected);
         }
         buildWrapper();
      }
      
      private static function findSocketHolder() : Object
      {
         var queue:Array;
         var visited:Dictionary;
         var budget:int;
         var fallback:Object;
         var obj:* = undefined;
         var qcn:String = null;
         var d:XML = null;
         var v:* = undefined;
         var vt:String = null;
         var sock:* = undefined;
         var isConn:Boolean = false;
         var rec:Object = null;
         var val:* = undefined;
         var dc:DisplayObjectContainer = null;
         var i:int = 0;
         var lc:* = undefined;
         var afkInst:Object = null;
         try
         {
            afkInst = gameInstance();
         }
         catch(eg:Error)
         {
         }
         queue = [afkInst,_root,_conn];
         visited = new Dictionary(true);
         budget = 4000;
         fallback = null;
         _sockSeen = 0;
         _sockConn = 0;
         while(queue.length > 0 && budget-- > 0)
         {
            obj = queue.shift();
            if(!(obj == null || visited[obj] != null))
            {
               visited[obj] = true;
               try
               {
                  qcn = getQualifiedClassName(obj);
               }
               catch(qe:Error)
               {
                  continue;
               }
               if(qcn != null)
               {
                  d = dtOf(obj,qcn);
                  if(d != null)
                  {
                     for each(v in d.variable)
                     {
                        vt = String(v.@type);
                        if(vt == "flash.net::Socket")
                        {
                           try
                           {
                              sock = obj[v.@name];
                           }
                           catch(ge:Error)
                           {
                              sock = null;
                           }
                           if(sock is Socket)
                           {
                              var _loc5_:int = int(_sockSeen + 1);
                              _sockSeen = _loc5_;
                              isConn = false;
                              try
                              {
                                 isConn = (sock as Socket).connected;
                              }
                              catch(ce2:Error)
                              {
                              }
                              rec = {
                                 "holder":obj,
                                 "prop":String(v.@name),
                                 "type":getQualifiedClassName(sock),
                                 "connected":isConn
                              };
                              if(isConn)
                              {
                                 _loc5_ = int(_sockConn + 1);
                                 _sockConn = _loc5_;
                                 return rec;
                              }
                              if(fallback == null)
                              {
                                 fallback = rec;
                              }
                           }
                        }
                        else if(qcn.indexOf("flash.") != 0)
                        {
                           if(!(vt == "int" || vt == "uint" || vt == "Number" || vt == "Boolean" || vt == "String" || vt == "Function" || vt == "flash.utils::ByteArray"))
                           {
                              try
                              {
                                 val = obj[v.@name];
                                 if(val != null)
                                 {
                                    queue.push(val);
                                 }
                              }
                              catch(pe:Error)
                              {
                                 continue;
                              }
                           }
                        }
                     }
                  }
                  if(obj is DisplayObjectContainer)
                  {
                     dc = obj as DisplayObjectContainer;
                     i = 0;
                     while(i < dc.numChildren)
                     {
                        try
                        {
                           queue.push(dc.getChildAt(i));
                        }
                        catch(ce:Error)
                        {
                        }
                        i++;
                     }
                  }
                  if(obj is Loader)
                  {
                     try
                     {
                        lc = (obj as Loader).content;
                        if(lc != null)
                        {
                           queue.push(lc);
                        }
                     }
                     catch(le:Error)
                     {
                        continue;
                     }
                  }
               }
            }
         }
         return fallback;
      }
      
      private static function walkForConnection() : Object
      {
         var obj:* = undefined;
         var qcn:String = null;
         var d:XML = null;
         var v:* = undefined;
         var vt:String = null;
         var val:* = undefined;
         var dc:DisplayObjectContainer = null;
         var i:int = 0;
         var lc:* = undefined;
         var queue:Array = [_root];
         var visited:Dictionary = new Dictionary(true);
         var budget:int = 6000;
         while(queue.length > 0 && budget-- > 0)
         {
            obj = queue.shift();
            if(!(obj == null || visited[obj] != null))
            {
               visited[obj] = true;
               try
               {
                  qcn = getQualifiedClassName(obj);
               }
               catch(qe:Error)
               {
                  continue;
               }
               if(qcn != null && qcn.indexOf("flash.") != 0 && classMatchesConnection(obj,false))
               {
                  return obj;
               }
               try
               {
                  d = describeType(obj);
               }
               catch(de:Error)
               {
                  d = null;
               }
               if(d != null)
               {
                  for each(v in d.variable)
                  {
                     vt = String(v.@type);
                     if(!(vt == "int" || vt == "uint" || vt == "Number" || vt == "Boolean" || vt == "String" || vt == "Function"))
                     {
                        try
                        {
                           val = obj[v.@name];
                           if(val != null)
                           {
                              queue.push(val);
                           }
                        }
                        catch(pe:Error)
                        {
                           continue;
                        }
                     }
                  }
               }
               if(obj is DisplayObjectContainer)
               {
                  dc = obj as DisplayObjectContainer;
                  i = 0;
                  while(i < dc.numChildren)
                  {
                     try
                     {
                        queue.push(dc.getChildAt(i));
                     }
                     catch(ce:Error)
                     {
                     }
                     i++;
                  }
               }
               if(obj is Loader)
               {
                  try
                  {
                     lc = (obj as Loader).content;
                     if(lc != null)
                     {
                        queue.push(lc);
                     }
                  }
                  catch(le:Error)
                  {
                     continue;
                  }
               }
            }
         }
         return null;
      }
      
      private static function buildWrapper() : void
      {
         var abc:IAbcBuilder = null;
         var pkg:IPackageBuilder = null;
         var cls:IClassBuilder = null;
         var blank:LNamespace = null;
         var wrapped:QualifiedName = null;
         var observer:QualifiedName = null;
         var sockWriteBytes:QualifiedName = null;
         var sockFlush:QualifiedName = null;
         var ctor:ICtorBuilder = null;
         var wb:IMethodBuilder = null;
         var fl:IMethodBuilder = null;
         if(_wrapperBuilding)
         {
            return;
         }
         _wrapperBuilding = true;
         try
         {
            abc = new AbcBuilder();
            pkg = abc.definePackage("");
            cls = pkg.defineClass("IxSocketWrapper",_sockType);
            cls.defineProperty("wrapped","flash.net::Socket");
            cls.defineProperty("observer","Function");
            blank = new LNamespace(NamespaceKind.PACKAGE_NAMESPACE,"");
            wrapped = new QualifiedName("wrapped",blank);
            observer = new QualifiedName("observer",blank);
            sockWriteBytes = new QualifiedName("writeBytes",blank);
            sockFlush = new QualifiedName("flush",blank);
            ctor = cls.defineConstructor();
            ctor.defineArgument("flash.net::Socket");
            ctor.defineArgument("Function");
            ctor.addOpcode(Opcode.getlocal_0).addOpcode(Opcode.pushscope).addOpcode(Opcode.getlocal_0).addOpcode(Opcode.constructsuper,[0]).addOpcode(Opcode.getlocal_0).addOpcode(Opcode.getlocal_1).addOpcode(Opcode.setproperty,[wrapped]).addOpcode(Opcode.getlocal_0).addOpcode(Opcode.getlocal_2).addOpcode(Opcode.setproperty,[observer]).addOpcode(Opcode.returnvoid);
            wb = cls.defineMethod("writeBytes");
            wb.isOverride = true;
            wb.defineArgument("flash.utils::ByteArray");
            wb.defineArgument("uint",true,0);
            wb.defineArgument("uint",true,0);
            wb.addOpcode(Opcode.getlocal_0).addOpcode(Opcode.pushscope).addOpcode(Opcode.getlocal_0).addOpcode(Opcode.getproperty,[observer]).addOpcode(Opcode.pushnull).addOpcode(Opcode.getlocal_1).addOpcode(Opcode.getlocal_2).addOpcode(Opcode.getlocal_3).addOpcode(Opcode.callpropvoid,[new QualifiedName("call",blank),4]).addOpcode(Opcode.getlocal_0).addOpcode(Opcode.getproperty,[wrapped]).addOpcode(Opcode.getlocal_1).addOpcode(Opcode.getlocal_2).addOpcode(Opcode.getlocal_3).addOpcode(Opcode.callpropvoid,[sockWriteBytes,3]).addOpcode(Opcode.returnvoid);
            fl = cls.defineMethod("flush");
            fl.isOverride = true;
            fl.addOpcode(Opcode.getlocal_0).addOpcode(Opcode.pushscope).addOpcode(Opcode.getlocal_0).addOpcode(Opcode.getproperty,[wrapped]).addOpcode(Opcode.callpropvoid,[sockFlush,0]).addOpcode(Opcode.returnvoid);
            abc.addEventListener(Event.COMPLETE,onWrapperBuilt);
            abc.buildAndLoad(_domain,_domain);
         }
         catch(be:Error)
         {
            IxLog.push("[out] wrapper build err: " + be.message);
            _wrapperBuilding = false;
         }
      }
      
      private static function onWrapperBuilt(param1:Event) : void
      {
         var realSock:Socket = null;
         var wrap:* = undefined;
         var e:Event = param1;
         try
         {
            _wrapperClass = _domain.getDefinition("IxSocketWrapper") as Class;
         }
         catch(er:Error)
         {
            IxLog.push("[out] wrapper resolve err");
            _wrapperBuilding = false;
            return;
         }
         if(_wrapperClass == null)
         {
            _wrapperBuilding = false;
            return;
         }
         try
         {
            realSock = _sockHolder[_sockProp] as Socket;
            if(realSock == null)
            {
               _wrapperBuilding = false;
               return;
            }
            wrap = new _wrapperClass(realSock,observeWrite);
            _sockHolder[_sockProp] = wrap;
            _liveWrapper = wrap;
            _outboundArmed = true;
            IxLog.push("[out] armed — wrapper on ." + _sockProp);
         }
         catch(se:Error)
         {
            IxLog.push("[out] swap err: " + se.message);
         }
      }
      
      public static function observeWrite(param1:ByteArray, param2:uint, param3:uint) : void
      {
         var _loc4_:uint = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:Boolean = false;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:ByteArray = null;
         var _loc12_:int = 0;
         var _loc14_:int = int(_outCount + 1);
         _outCount = _loc14_;
         try
         {
            _loc4_ = param3 == 0 ? uint(param1.length - param2) : param3;
            _streamBuf.position = _streamBuf.length;
            _streamBuf.writeBytes(param1,param2,_loc4_);
            while(_streamBuf.length >= 1)
            {
               _streamBuf.position = 0;
               _loc5_ = 0;
               _loc6_ = 0;
               _loc7_ = 0;
               _loc8_ = false;
               while(_streamBuf.position < _streamBuf.length)
               {
                  _loc12_ = int(_streamBuf.readUnsignedByte());
                  _loc7_++;
                  _loc5_ |= (_loc12_ & 0x7F) << _loc6_;
                  if((_loc12_ & 0x80) == 0)
                  {
                     _loc8_ = true;
                     break;
                  }
                  _loc6_ += 7;
                  if(_loc6_ > 28)
                  {
                     _loc8_ = false;
                     break;
                  }
               }
               if(!_loc8_)
               {
                  break;
               }
               _loc9_ = _loc7_ + 1 + _loc5_;
               if(_streamBuf.length < _loc9_)
               {
                  break;
               }
               _streamBuf.position = _loc7_;
               _loc10_ = int(_streamBuf.readUnsignedByte());
               _nextFP = (_loc10_ + 1) % 100;
               _fpInited = true;
               _loc11_ = new ByteArray();
               _loc11_.endian = Endian.BIG_ENDIAN;
               if(_streamBuf.length - _loc9_ > 0)
               {
                  _streamBuf.position = _loc9_;
                  _streamBuf.readBytes(_loc11_,0,_streamBuf.length - _loc9_);
               }
               _streamBuf = _loc11_;
            }
         }
         catch(er:Error)
         {
         }
      }
      
      public static function send(param1:int, param2:int, param3:ByteArray) : Boolean
      {
         var bodyLen:int = 0;
         var packetLen:int = 0;
         var framed:ByteArray = null;
         var n:int = 0;
         var realSock:Socket = null;
         var fb:int = 0;
         var c:int = param1;
         var cc:int = param2;
         var body:ByteArray = param3;
         if(!_outboundArmed || _liveWrapper == null)
         {
            IxLog.push("[send] not armed");
            return false;
         }
         try
         {
            bodyLen = body != null ? int(body.length) : 0;
            packetLen = 2 + bodyLen;
            framed = new ByteArray();
            framed.endian = Endian.BIG_ENDIAN;
            n = packetLen;
            do
            {
               fb = n & 0x7F;
               n >>>= 7;
               if(n != 0)
               {
                  fb |= 128;
               }
               framed.writeByte(fb);
            }
            while(n != 0);
            framed.writeByte(_nextFP & 0xFF);
            framed.writeByte(c & 0xFF);
            framed.writeByte(cc & 0xFF);
            if(body != null && bodyLen > 0)
            {
               body.position = 0;
               framed.writeBytes(body,0,bodyLen);
            }
            realSock = _liveWrapper.wrapped as Socket;
            if(realSock == null || !realSock.connected)
            {
               IxLog.push("[send] socket not connected");
               return false;
            }
            realSock.writeBytes(framed);
            realSock.flush();
            _nextFP = (_nextFP + 1) % 100;
            IxLog.push("[>] " + c + "." + cc + " fp=" + (_nextFP + 99) % 100 + " len=" + (3 + bodyLen));
            return true;
         }
         catch(er:Error)
         {
            IxLog.push("[send] err: " + er.message);
            return false;
         }
      }
      
      public static function syncGateResolved() : Boolean
      {
         return _gateKlass != null && _gateField != null;
      }
      
      public static function reResolveSyncGate() : void
      {
         _gateKlass = null;
         _gateField = null;
         _gateCfgInst = null;
         _gateDelayField = null;
         _gateCandK = null;
         _gateCandF = null;
         _gateEnumFrame = -100000;
      }
      
      public static function syncGateSaneNow() : Boolean
      {
         var now:int;
         var v:int = 0;
         if(!syncGateResolved())
         {
            return false;
         }
         now = getTimer();
         try
         {
            v = int(_gateKlass[_gateField]);
         }
         catch(e:Error)
         {
            return false;
         }
         return v >= now - 5000 && v <= now + 10000;
      }
      
      public static function nextSyncTime() : int
      {
         try
         {
            return int(_gateKlass[_gateField]);
         }
         catch(e:Error)
         {
         }
         return 0;
      }
      
      public static function armNextSyncTime(param1:int) : void
      {
         try
         {
            _gateKlass[_gateField] = param1;
         }
         catch(e:Error)
         {
         }
      }
      
      public static function syncDelayMs() : int
      {
         var d:int = 0;
         if(_gateCfgInst == null || _gateDelayField == null)
         {
            return 0;
         }
         try
         {
            d = int(_gateCfgInst[_gateDelayField]);
         }
         catch(e:Error)
         {
            return 0;
         }
         return d < 0 || d > 5000 ? 0 : d;
      }
      
      public static function resolveSyncGate(param1:int) : void
      {
         var now:int;
         var hits:Array;
         var doms:Array;
         var di:int;
         var t1:int = 0;
         var v1:int = 0;
         var elapsed:int = 0;
         var delta:int = 0;
         var looksLikeClock:Boolean = false;
         var stayedConstant:Boolean = false;
         var jumpedToNow:Boolean = false;
         var dom:ApplicationDomain = null;
         var names:* = undefined;
         var cn:String = null;
         var klass:Class = null;
         var d:XML = null;
         var sv:* = undefined;
         var nm:String = null;
         var v:int = 0;
         var frame:int = param1;
         if(syncGateResolved())
         {
            return;
         }
         if(_gateCandK != null)
         {
            if(frame - _gateConfirmFrame < 30)
            {
               return;
            }
            t1 = getTimer();
            try
            {
               v1 = int(_gateCandK[_gateCandF]);
            }
            catch(e:Error)
            {
               _gateCandK = null;
               return;
            }
            elapsed = t1 - _gateCandT0;
            delta = v1 - _gateCandV0;
            looksLikeClock = delta > elapsed * 0.5 && delta < elapsed * 1.5;
            stayedConstant = delta == 0;
            jumpedToNow = v1 >= t1 - 2000 && v1 <= t1 + 8000;
            if(!looksLikeClock && (stayedConstant || jumpedToNow))
            {
               _gateKlass = _gateCandK;
               _gateField = _gateCandF;
               IxLog.push("[gate] nextSyncTime resolved: " + getQualifiedClassName(_gateKlass) + "." + _gateField);
               try
               {
                  resolveSyncDelaySoft();
               }
               catch(_ed:Error)
               {
               }
            }
            _gateCandK = null;
            return;
         }
         if(frame - _gateEnumFrame < 30)
         {
            return;
         }
         _gateEnumFrame = frame;
         now = getTimer();
         hits = [];
         doms = collectAllDomains();
         di = 0;
         for(; di < doms.length; di++)
         {
            dom = doms[di] as ApplicationDomain;
            try
            {
               names = dom.getQualifiedDefinitionNames();
            }
            catch(e0:Error)
            {
               continue;
            }
            if(names != null)
            {
               for each(cn in names)
               {
                  if(!(cn == null || cn.indexOf("flash.") == 0))
                  {
                     try
                     {
                        klass = dom.getDefinition(cn) as Class;
                     }
                     catch(e1:Error)
                     {
                        continue;
                     }
                     if(klass != null)
                     {
                        try
                        {
                           d = describeType(klass);
                        }
                        catch(e2:Error)
                        {
                           continue;
                        }
                        for each(sv in d.variable)
                        {
                           if(String(sv.@type) == "int")
                           {
                              nm = String(sv.@name);
                              try
                              {
                                 v = int(klass[nm]);
                              }
                              catch(e3:Error)
                              {
                                 continue;
                              }
                              if(v >= now - 2000 && v <= now + 8000)
                              {
                                 hits.push({
                                    "k":klass,
                                    "f":nm,
                                    "v":v
                                 });
                              }
                           }
                        }
                     }
                  }
               }
            }
         }
         if(hits.length == 1)
         {
            _gateCandK = hits[0].k;
            _gateCandF = hits[0].f;
            _gateCandV0 = hits[0].v;
            _gateCandT0 = now;
            _gateConfirmFrame = frame;
         }
      }
      
      private static function resolveSyncDelaySoft() : void
      {
         var dom:ApplicationDomain = null;
         var names:* = undefined;
         var cn:String = null;
         var klass:Class = null;
         var d:XML = null;
         var hasSock:Boolean = false;
         var sv:* = undefined;
         var fv:* = undefined;
         var inst:* = undefined;
         var id:XML = null;
         var iv:* = undefined;
         var nm:String = null;
         var val:int = 0;
         var doms:Array = collectAllDomains();
         var di:int = 0;
         for(; di < doms.length; di++)
         {
            dom = doms[di] as ApplicationDomain;
            try
            {
               names = dom.getQualifiedDefinitionNames();
            }
            catch(e0:Error)
            {
               continue;
            }
            if(names != null)
            {
               for each(cn in names)
               {
                  if(!(cn == null || cn.indexOf("flash.") == 0))
                  {
                     try
                     {
                        klass = dom.getDefinition(cn) as Class;
                     }
                     catch(e1:Error)
                     {
                        continue;
                     }
                     if(klass != null)
                     {
                        try
                        {
                           d = describeType(klass);
                        }
                        catch(e2:Error)
                        {
                           continue;
                        }
                        hasSock = false;
                        try
                        {
                           for each(fv in d.factory[0].variable)
                           {
                              if(String(fv.@type) == "flash.net::Socket")
                              {
                                 hasSock = true;
                                 break;
                              }
                           }
                        }
                        catch(_ehs:Error)
                        {
                        }
                        if(!hasSock)
                        {
                           for each(sv in d.variable)
                           {
                              if(String(sv.@type) == cn)
                              {
                                 try
                                 {
                                    inst = klass[sv.@name];
                                 }
                                 catch(e3:Error)
                                 {
                                    continue;
                                 }
                                 if(inst != null)
                                 {
                                    try
                                    {
                                       id = describeType(inst);
                                    }
                                    catch(e4:Error)
                                    {
                                       continue;
                                    }
                                    for each(iv in id.variable)
                                    {
                                       if(String(iv.@type) == "int")
                                       {
                                          nm = String(iv.@name);
                                          try
                                          {
                                             val = int(inst[nm]);
                                          }
                                          catch(e5:Error)
                                          {
                                             continue;
                                          }
                                          if(val == 0 || val > 0 && val <= 10000 && val % 1000 == 0)
                                          {
                                             _gateCfgInst = inst;
                                             _gateDelayField = nm;
                                             IxLog.push("[gate] syncDelay resolved (soft): " + getQualifiedClassName(klass) + "." + nm + "=" + val);
                                             return;
                                          }
                                       }
                                    }
                                 }
                              }
                           }
                        }
                     }
                  }
               }
            }
         }
      }
   }
}

