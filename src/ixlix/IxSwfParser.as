package ixlix
{
   import flash.utils.ByteArray;
   import flash.utils.Endian;
   import flash.utils.getTimer;
   import flash.utils.setTimeout;
   
   public class IxSwfParser
   {
      
      private static var _u30Ops:Object = makeSet([0x04,0x05,0x06,0x08,0x25,0x2c,0x2d,0x2e,0x2f,0x31,0x40,0x41,0x42,0x49,0x53,0x55,0x56,0x58,0x59,0x5a,0x5d,0x5e,0x5f,0x60,0x61,0x62,0x63,0x66,0x67,0x68,0x6a,0x6c,0x6d,0x6e,0x6f,0x80,0x86,0x92,0x94,0xb2,0xc2,0xc3,0xf0,0xf1,0xf2]);
      
      private static var _pairOps:Object = makeSet([0x32,0x43,0x44,0x45,0x46,0x4a,0x4c,0x4e,0x4f]);
      
      private static var _nameOps:Object = makeSet([0x04,0x05,0x45,0x46,0x4a,0x4c,0x4e,0x4f,0x5d,0x5e,0x5f,0x60,0x61,0x66,0x68,0x6a,0x80,0x86,0xb2]);
      
      private static var _endOps:Object = makeSet([0x10,0x47,0x48,0x03,0x1b]);
      
      private static var _noiseOps:Object = makeSet([0x09,0x02,0x08,0xef,0xf0,0xf1]);
      
      private static const HEX:String = "0123456789abcdef";
      
      public function IxSwfParser()
      {
         super();
      }
      
      private static function makeSet(arr:Array) : Object
      {
         var o:Object = {};
         var i:int = 0;
         while(i < arr.length)
         {
            o[arr[i]] = true;
            i++;
         }
         return o;
      }
      
      private static function hex2(v:int) : String
      {
         return HEX.charAt((v >>> 4) & 15) + HEX.charAt(v & 15);
      }
      
      private static function isWordOrDot(c:int) : Boolean
      {
         return (c >= 48 && c <= 57) || (c >= 65 && c <= 90) || (c >= 97 && c <= 122) || c == 95 || c == 46;
      }
      
      private static function maskObf(s:String) : String
      {
         var n:int = s.length;
         var out:String = "";
         var i:int = 0;
         while(i < n)
         {
            var c:int = s.charCodeAt(i);
            if(c >= 48 && c <= 57 && (i == 0 || !isWordOrDot(s.charCodeAt(i - 1))))
            {
               var j:int = i;
               while(j < n)
               {
                  var cj:int = s.charCodeAt(j);
                  if(cj < 48 || cj > 57)
                  {
                     break;
                  }
                  j++;
               }
               if(j - i >= 6 && (j == n || !isWordOrDot(s.charCodeAt(j))))
               {
                  out += "#";
                  i = j;
                  continue;
               }
            }
            out += s.charAt(i);
            i++;
         }
         return out;
      }
      
      private static function mapObfA(s:String, mp:Object) : String
      {
         var n:int = s.length;
         var out:String = "";
         var i:int = 0;
         while(i < n)
         {
            var c:int = s.charCodeAt(i);
            if(c >= 48 && c <= 57 && (i == 0 || !isWordOrDot(s.charCodeAt(i - 1))))
            {
               var j:int = i;
               while(j < n)
               {
                  var cj:int = s.charCodeAt(j);
                  if(cj < 48 || cj > 57)
                  {
                     break;
                  }
                  j++;
               }
               if(j - i >= 6 && (j == n || !isWordOrDot(s.charCodeAt(j))))
               {
                  var tok:String = s.substring(i,j);
                  var r:String = mp[tok];
                  out += r != null ? r : "#";
                  i = j;
                  continue;
               }
            }
            out += s.charAt(i);
            i++;
         }
         return out;
      }
      
      private static function mapObfB(s:String, inv:Object) : String
      {
         var n:int = s.length;
         var out:String = "";
         var i:int = 0;
         while(i < n)
         {
            var c:int = s.charCodeAt(i);
            if(c >= 48 && c <= 57 && (i == 0 || !isWordOrDot(s.charCodeAt(i - 1))))
            {
               var j:int = i;
               while(j < n)
               {
                  var cj:int = s.charCodeAt(j);
                  if(cj < 48 || cj > 57)
                  {
                     break;
                  }
                  j++;
               }
               if(j - i >= 6 && (j == n || !isWordOrDot(s.charCodeAt(j))))
               {
                  var tok:String = s.substring(i,j);
                  out += inv[tok] != null ? tok : "#";
                  i = j;
                  continue;
               }
            }
            out += s.charAt(i);
            i++;
         }
         return out;
      }
      
      private static function fnv1a(s:String) : uint
      {
         var h:uint = 0x811c9dc5;
         var n:int = s.length;
         var i:int = 0;
         while(i < n)
         {
            h ^= s.charCodeAt(i) & 0xFF;
            h = uint(((h << 24) >>> 0) + (h * 403));
            i++;
         }
         return h;
      }
      
      private static function fnvArr(arr:Array, start:int, count:int) : uint
      {
         var h:uint = 0x811c9dc5;
         var end:int = start + count;
         var i:int = start;
         while(i < end)
         {
            if(i > start)
            {
               h ^= 10;
               h = uint(((h << 24) >>> 0) + (h * 403));
            }
            var s:String = String(arr[i]);
            var sn:int = s.length;
            var j:int = 0;
            while(j < sn)
            {
               h ^= s.charCodeAt(j) & 0xFF;
               h = uint(((h << 24) >>> 0) + (h * 403));
               j++;
            }
            i++;
         }
         return h;
      }
      
      private static function toSym(s:String) : String
      {
         var n:int = s.length;
         if(n < 6)
         {
            return s;
         }
         var out:String = "";
         var i:int = 0;
         while(i < n)
         {
            var c:int = s.charCodeAt(i);
            if(c < 1 || c > 9)
            {
               return s;
            }
            out += String.fromCharCode(c + 48);
            i++;
         }
         return out;
      }
      
      private static function isObf(s:String) : Boolean
      {
         var n:int = s.length;
         if(n < 6)
         {
            return false;
         }
         var i:int = 0;
         while(i < n)
         {
            var c:int = s.charCodeAt(i);
            if(c < 48 || c > 57)
            {
               return false;
            }
            i++;
         }
         return true;
      }
      
      private static function readU30(b:ByteArray) : uint
      {
         var b0:uint = b.readUnsignedByte();
         if(b0 < 0x80)
         {
            return b0;
         }
         var v:uint = b0 & 0x7F;
         var b1:uint = b.readUnsignedByte();
         v |= (b1 & 0x7F) << 7;
         if(b1 < 0x80)
         {
            return v;
         }
         var b2:uint = b.readUnsignedByte();
         v |= (b2 & 0x7F) << 14;
         if(b2 < 0x80)
         {
            return v;
         }
         var b3:uint = b.readUnsignedByte();
         v |= (b3 & 0x7F) << 21;
         if(b3 < 0x80)
         {
            return v;
         }
         var b4:uint = b.readUnsignedByte();
         return uint(v | ((b4 & 0x7F) << 28));
      }
      
      private static function readS24(b:ByteArray) : int
      {
         var b0:int = b.readUnsignedByte();
         var b1:int = b.readUnsignedByte();
         var b2:int = b.readUnsignedByte();
         var v:int = b0 | (b1 << 8) | (b2 << 16);
         return (v & 0x800000) != 0 ? (v - 0x1000000) : v;
      }
      
      private static function readSwfTags(raw:ByteArray) : Array
      {
         if(raw == null || raw.length < 9)
         {
            throw new Error("short swf");
         }
         var s0:int = raw[0];
         var s1:int = raw[1];
         var s2:int = raw[2];
         var isCws:Boolean = (s0 == 67 && s1 == 87 && s2 == 83);
         var isFws:Boolean = (s0 == 70 && s1 == 87 && s2 == 83);
         if(!isCws && !isFws)
         {
            throw new Error("bad swf sig");
         }
         var declared:uint = raw[4] | (raw[5] << 8) | (raw[6] << 16) | (raw[7] << 24);
         var body:ByteArray = new ByteArray();
         body.endian = Endian.LITTLE_ENDIAN;
         body.writeBytes(raw,8,raw.length - 8);
         if(isCws)
         {
            body.uncompress();
         }
         if(body.length + 8 != declared)
         {
            throw new Error("truncated swf");
         }
         var nbits:int = body[0] >>> 3;
         var pos:int = int((5 + nbits * 4 + 7) / 8) + 4;
         var tags:Array = [];
         var len:int = body.length;
         while(pos < len)
         {
            var h:int = body[pos] | (body[pos + 1] << 8);
            pos += 2;
            var kind:int = h >>> 6;
            var tlen:int = h & 63;
            if(tlen == 63)
            {
               tlen = body[pos] | (body[pos + 1] << 8) | (body[pos + 2] << 16) | (body[pos + 3] << 24);
               pos += 4;
            }
            var payload:ByteArray = new ByteArray();
            payload.endian = Endian.LITTLE_ENDIAN;
            if(tlen > 0)
            {
               payload.writeBytes(body,pos,tlen);
               payload.position = 0;
            }
            tags.push({"kind":kind,"data":payload});
            pos += tlen;
            if(kind == 0)
            {
               break;
            }
         }
         return tags;
      }
      
      private static function parseAbc(data:ByteArray) : Object
      {
         data.endian = Endian.LITTLE_ENDIAN;
         data.position = 0;
         var minor:int = data.readUnsignedShort();
         var major:int = data.readUnsignedShort();
         var i:int = 0;
         var j:int = 0;
         var n:int = 0;
         n = int(readU30(data));
         var ints:Array = [0];
         for(i = 1; i < n; i++)
         {
            ints.push(int(readU30(data)));
         }
         n = int(readU30(data));
         var uints:Array = [0];
         for(i = 1; i < n; i++)
         {
            uints.push(readU30(data));
         }
         n = int(readU30(data));
         var doubles:Array = [NaN];
         for(i = 1; i < n; i++)
         {
            doubles.push(data.readDouble());
         }
         if(major == 47)
         {
            var nf:int = int(readU30(data));
            if(nf > 1)
            {
               data.position += 4 * (nf - 1);
            }
         }
         n = int(readU30(data));
         var strings:Array = [""];
         for(i = 1; i < n; i++)
         {
            var slen:int = int(readU30(data));
            strings.push(slen > 0 ? data.readUTFBytes(slen) : "");
         }
         n = int(readU30(data));
         var nsKind:Array = [0];
         var nsName:Array = [""];
         for(i = 1; i < n; i++)
         {
            nsKind.push(data.readUnsignedByte());
            nsName.push(strings[readU30(data)]);
         }
         n = int(readU30(data));
         for(i = 1; i < n; i++)
         {
            var nsc:int = int(readU30(data));
            for(j = 0; j < nsc; j++)
            {
               readU30(data);
            }
         }
         n = int(readU30(data));
         var nmKind:Array = [0];
         var nmText:Array = ["*"];
         var nmNs:Array = [0];
         var nmParams:Array = [null];
         for(i = 1; i < n; i++)
         {
            var mk:int = data.readUnsignedByte();
            nmKind.push(mk);
            if(mk == 7 || mk == 13)
            {
               nmNs.push(int(readU30(data)));
               nmText.push(strings[readU30(data)]);
               nmParams.push(null);
            }
            else if(mk == 15 || mk == 16)
            {
               nmNs.push(0);
               nmText.push(strings[readU30(data)]);
               nmParams.push(null);
            }
            else if(mk == 17 || mk == 18)
            {
               nmNs.push(0);
               nmText.push("");
               nmParams.push(null);
            }
            else if(mk == 9 || mk == 14)
            {
               nmNs.push(0);
               nmText.push(strings[readU30(data)]);
               readU30(data);
               nmParams.push(null);
            }
            else if(mk == 27 || mk == 28)
            {
               nmNs.push(0);
               nmText.push("");
               readU30(data);
               nmParams.push(null);
            }
            else if(mk == 29)
            {
               nmNs.push(int(readU30(data)));
               nmText.push("");
               var pc:int = int(readU30(data));
               var ps:Array = [];
               for(j = 0; j < pc; j++)
               {
                  ps.push(int(readU30(data)));
               }
               nmParams.push(ps);
            }
            else
            {
               throw new Error("bad multiname " + mk);
            }
         }
         var nmCount:int = nmKind.length;
         var symCache:Array = new Array(nmCount);
         var obfCache:Array = new Array(nmCount);
         var fullCache:Array = new Array(nmCount);
         for(i = 0; i < nmCount; i++)
         {
            var si:int = i;
            while(nmKind[si] == 29)
            {
               si = nmNs[si];
            }
            var ts:String = toSym(nmText[si]);
            symCache[i] = ts;
            obfCache[i] = isObf(ts);
         }
         var getFull:Function = function(idx:int):String
         {
            if(fullCache[idx] != null)
            {
               return fullCache[idx];
            }
            var k:int = nmKind[idx];
            var res:String;
            if(k == 29)
            {
               var pArr:Array = nmParams[idx];
               var parts:Array = [];
               var pi:int = 0;
               while(pi < pArr.length)
               {
                  parts.push(getFull(pArr[pi]));
                  pi++;
               }
               res = getFull(nmNs[idx]) + "<" + parts.join(",") + ">";
            }
            else
            {
               var baseSym:String = symCache[idx];
               if(k == 7 || k == 13)
               {
                  var nsi:int = nmNs[idx];
                  if(nsKind[nsi] == 5)
                  {
                     res = "priv::" + baseSym;
                  }
                  else
                  {
                     var nss:String = nsName[nsi];
                     res = nss.length > 0 ? (toSym(nss) + "::" + baseSym) : baseSym;
                  }
               }
               else
               {
                  res = baseSym;
               }
            }
            fullCache[idx] = res;
            return res;
         };
         for(i = 0; i < nmCount; i++)
         {
            getFull(i);
         }
         var mCount:int = int(readU30(data));
         var methods:Array = new Array(mCount);
         for(i = 0; i < mCount; i++)
         {
            var mpc:int = int(readU30(data));
            var mret:int = int(readU30(data));
            var mps:Array = new Array(mpc);
            for(j = 0; j < mpc; j++)
            {
               mps[j] = int(readU30(data));
            }
            readU30(data);
            var mflags:int = data.readUnsignedByte();
            if((mflags & 8) != 0)
            {
               var oc:int = int(readU30(data));
               for(j = 0; j < oc; j++)
               {
                  readU30(data);
                  data.readUnsignedByte();
               }
            }
            if((mflags & 128) != 0)
            {
               for(j = 0; j < mpc; j++)
               {
                  readU30(data);
               }
            }
            methods[i] = {"params":mps,"ret":mret,"code":null,"excs":null};
         }
         var metaCount:int = int(readU30(data));
         for(i = 0; i < metaCount; i++)
         {
            readU30(data);
            var mic:int = int(readU30(data)) * 2;
            for(j = 0; j < mic; j++)
            {
               readU30(data);
            }
         }
         var readTraits:Function = function():Array
         {
            var tc:int = int(readU30(data));
            var arr:Array = new Array(tc);
            var ti:int = 0;
            while(ti < tc)
            {
               var tnm:int = int(readU30(data));
               var tag:int = data.readUnsignedByte();
               var tk:int = tag & 15;
               var targ:int = 0;
               var tidx:int = 0;
               var tvk:int = 0;
               if(tk == 0 || tk == 6)
               {
                  readU30(data);
                  targ = int(readU30(data));
                  tidx = int(readU30(data));
                  tvk = tidx != 0 ? data.readUnsignedByte() : 0;
               }
               else if(tk == 1 || tk == 2 || tk == 3)
               {
                  readU30(data);
                  targ = int(readU30(data));
               }
               else if(tk == 4 || tk == 5)
               {
                  readU30(data);
                  targ = int(readU30(data));
               }
               if((tag & 64) != 0)
               {
                  var tmc:int = int(readU30(data));
                  var tmj:int = 0;
                  while(tmj < tmc)
                  {
                     readU30(data);
                     tmj++;
                  }
               }
               arr[ti] = [tk,tnm,targ,tidx,tvk];
               ti++;
            }
            return arr;
         };
         var cCount:int = int(readU30(data));
         var classes:Array = new Array(cCount);
         for(i = 0; i < cCount; i++)
         {
            var cname:int = int(readU30(data));
            var cpar:int = int(readU30(data));
            var cflags:int = data.readUnsignedByte();
            if((cflags & 8) != 0)
            {
               readU30(data);
            }
            var ifc:int = int(readU30(data));
            for(j = 0; j < ifc; j++)
            {
               readU30(data);
            }
            var cinit0:int = int(readU30(data));
            var ctraits:Array = readTraits();
            classes[i] = {"name":cname,"parent":cpar,"init":cinit0,"traits":ctraits,"cinit":-1,"statics":null};
         }
         for(i = 0; i < cCount; i++)
         {
            classes[i].cinit = int(readU30(data));
            classes[i].statics = readTraits();
         }
         var sCount:int = int(readU30(data));
         for(i = 0; i < sCount; i++)
         {
            readU30(data);
            readTraits();
         }
         var bCount:int = int(readU30(data));
         for(i = 0; i < bCount; i++)
         {
            var mid:int = int(readU30(data));
            readU30(data);
            readU30(data);
            readU30(data);
            readU30(data);
            var clen:int = int(readU30(data));
            var code:ByteArray = new ByteArray();
            code.endian = Endian.LITTLE_ENDIAN;
            if(clen > 0)
            {
               code.writeBytes(data,data.position,clen);
               data.position += clen;
               code.position = 0;
            }
            var ec:int = int(readU30(data));
            var excs:Array = ec > 0 ? new Array(ec) : null;
            for(j = 0; j < ec; j++)
            {
               readU30(data);
               readU30(data);
               excs[j] = int(readU30(data));
               readU30(data);
               readU30(data);
            }
            readTraits();
            methods[mid].code = code;
            methods[mid].excs = excs;
         }
         return {
            "ints":ints,
            "uints":uints,
            "doubles":doubles,
            "strings":strings,
            "nmText":nmText,
            "sym":symCache,
            "obf":obfCache,
            "full":fullCache,
            "methods":methods,
            "classes":classes
         };
      }
      
      private static function decodeOps(code:ByteArray) : Array
      {
         var out:Array = [];
         if(code == null || code.length == 0)
         {
            return out;
         }
         code.position = 0;
         var len:int = code.length;
         while(code.position < len)
         {
            var st:int = code.position;
            var op:int = code.readUnsignedByte();
            var a0:int = 0;
            var a1:int = 0;
            var sw:Array = null;
            if(op >= 0x0c && op <= 0x1a)
            {
               a0 = readS24(code);
            }
            else if(op == 0x1b)
            {
               a0 = readS24(code);
               var sc:int = int(readU30(code));
               sw = new Array(sc + 1);
               var si:int = 0;
               while(si <= sc)
               {
                  sw[si] = readS24(code);
                  si++;
               }
            }
            else if(op == 0x24 || op == 0x65)
            {
               a0 = code.readUnsignedByte();
            }
            else if(op == 0x25)
            {
               a0 = int(readU30(code));
            }
            else if(_u30Ops[op])
            {
               a0 = int(readU30(code));
            }
            else if(_pairOps[op])
            {
               a0 = int(readU30(code));
               a1 = int(readU30(code));
            }
            else if(op == 0xef)
            {
               code.readUnsignedByte();
               readU30(code);
               code.readUnsignedByte();
               readU30(code);
            }
            out.push([st,op,a0,a1,code.position,sw]);
         }
         return out;
      }
      
      public static function unpackGame(raw:ByteArray) : ByteArray
      {
         var tags:Array = readSwfTags(raw);
         var abcs:Array = [];
         var bins:Object = {};
         var syms:Object = {};
         var i:int = 0;
         var t:Object;
         var payload:ByteArray;
         while(i < tags.length)
         {
            t = tags[i];
            payload = t.data as ByteArray;
            if(t.kind == 82)
            {
               payload.position = 4;
               while(payload.position < payload.length && payload.readUnsignedByte() != 0)
               {
               }
               var abcBa:ByteArray = new ByteArray();
               abcBa.endian = Endian.LITTLE_ENDIAN;
               abcBa.writeBytes(payload,payload.position,payload.length - payload.position);
               abcs.push(parseAbc(abcBa));
            }
            else if(t.kind == 72)
            {
               abcs.push(parseAbc(payload));
            }
            else if(t.kind == 87)
            {
               payload.position = 0;
               var cid:int = payload.readUnsignedShort();
               var binBa:ByteArray = new ByteArray();
               binBa.writeBytes(payload,6,payload.length - 6);
               bins[cid] = binBa;
            }
            else if(t.kind == 76)
            {
               payload.position = 0;
               var cnt:int = payload.readUnsignedShort();
               var j:int = 0;
               while(j < cnt)
               {
                  var sid:int = payload.readUnsignedShort();
                  var p0:int = payload.position;
                  while(payload.position < payload.length && payload.readUnsignedByte() != 0)
                  {
                  }
                  var sl:int = payload.position - p0 - 1;
                  payload.position = p0;
                  var sn:String = sl > 0 ? payload.readUTFBytes(sl) : "";
                  payload.readUnsignedByte();
                  syms[sid] = sn;
                  j++;
               }
            }
            i++;
         }
         var ai:int = 0;
         while(ai < abcs.length)
         {
            var ca:Array = abcs[ai].classes;
            var ci:int = 0;
            while(ci < ca.length)
            {
               if(abcs[ai].full[ca[ci].parent] == "flash.display::MovieClip")
               {
                  return raw;
               }
               ci++;
            }
            ai++;
         }
         var nameToBin:Object = {};
         for(var kStr:String in syms)
         {
            if(bins[kStr] != null)
            {
               nameToBin[syms[kStr]] = bins[kStr];
            }
         }
         var a:Object = abcs[0];
         var wrapper:Object = null;
         for(i = 0; i < a.classes.length; i++)
         {
            if(a.full[a.classes[i].parent] == "flash.display::Sprite")
            {
               wrapper = a.classes[i];
               break;
            }
         }
         if(wrapper == null)
         {
            throw new Error("wrapper class missing");
         }
         var alphabet:String = "";
         var cinitOps:Array = decodeOps(a.methods[wrapper.cinit].code);
         for(i = 0; i < cinitOps.length; i++)
         {
            if(cinitOps[i][1] == 0x2c)
            {
               var candS:String = a.strings[cinitOps[i][2]];
               if(candS.length >= 16)
               {
                  alphabet = candS;
                  break;
               }
            }
         }
         if(alphabet.length == 0)
         {
            var sts:Array = wrapper.statics;
            for(i = 0; i < sts.length; i++)
            {
               if((sts[i][0] == 0 || sts[i][0] == 6) && sts[i][4] == 1 && sts[i][3] != 0)
               {
                  var sv:String = a.strings[sts[i][3]];
                  if(sv.length >= 16)
                  {
                     alphabet = sv;
                     break;
                  }
               }
            }
         }
         var charMap:Object = {};
         var traits:Array = wrapper.traits;
         for(i = 0; i < traits.length; i++)
         {
            var tr:Array = traits[i];
            if(tr[0] != 1 && tr[0] != 2 && tr[0] != 3)
            {
               continue;
            }
            var mOps:Array = decodeOps(a.methods[tr[2]].code);
            if(mOps.length > 10)
            {
               continue;
            }
            var idx:int = -1;
            var oi:int = 0;
            while(oi < mOps.length)
            {
               var mop:int = mOps[oi][1];
               if(mop == 0x24 || mop == 0x25)
               {
                  idx = mOps[oi][2];
               }
               else if(mop == 0x2d)
               {
                  idx = a.ints[mOps[oi][2]];
               }
               else if(mop == 0x2e)
               {
                  idx = int(a.uints[mOps[oi][2]]);
               }
               oi++;
            }
            if(idx >= 0 && idx < alphabet.length)
            {
               charMap[a.nmText[tr[1]]] = alphabet.charAt(idx);
            }
         }
         var propToBin:Object = {};
         var propNames:Array = [];
         var initOps:Array = decodeOps(a.methods[wrapper.init].code);
         for(i = 0; i < initOps.length - 1; i++)
         {
            if(initOps[i][1] == 0x60 && initOps[i + 1][1] == 0x68)
            {
               var cn:String = a.nmText[initOps[i][2]];
               var pn:String = a.nmText[initOps[i + 1][2]];
               if(nameToBin[cn] != null)
               {
                  propToBin[pn] = nameToBin[cn];
                  propNames.push(pn);
               }
            }
         }
         var mids:Array = [wrapper.init];
         for(i = 0; i < traits.length; i++)
         {
            if(traits[i][0] == 1 || traits[i][0] == 2 || traits[i][0] == 3)
            {
               mids.push(traits[i][2]);
            }
         }
         var chars:Array = [];
         for(i = 0; i < mids.length; i++)
         {
            var ops2:Array = decodeOps(a.methods[mids[i]].code);
            var k2:int = 0;
            while(k2 < ops2.length)
            {
               if(ops2[k2][1] == 0x46 && ops2[k2][3] == 0)
               {
                  var ch:String = charMap[a.nmText[ops2[k2][2]]];
                  if(ch != null)
                  {
                     chars.push(ch);
                  }
               }
               k2++;
            }
         }
         var script:String = chars.join("");
         propNames.sort(function(x:String, y:String):int
         {
            return y.length - x.length;
         });
         var escNames:Array = [];
         for(i = 0; i < propNames.length; i++)
         {
            escNames.push(propNames[i].replace(/([.*+?^${}()|\[\]\\])/g,"\\$1"));
         }
         var re:RegExp = new RegExp("writeBytes(" + escNames.join("|") + ")","g");
         var outSwf:ByteArray = new ByteArray();
         var m:Object = re.exec(script);
         var chunks:int = 0;
         while(m != null)
         {
            var chunk:ByteArray = propToBin[String(m[1])] as ByteArray;
            if(chunk != null)
            {
               outSwf.writeBytes(chunk,0,chunk.length);
               chunks++;
            }
            m = re.exec(script);
         }
         if(chunks == 0 || outSwf.length < 100000)
         {
            throw new Error("unpack empty (" + chunks + ")");
         }
         outSwf.position = 0;
         return outSwf;
      }
      
      private static function parseLiveClassesAsync(swf:ByteArray, onProgress:Function, onDone:Function, onError:Function) : void
      {
         var tags:Array;
         var bestAbc:Object = null;
         var i:int = 0;
         try
         {
            tags = readSwfTags(swf);
            while(i < tags.length)
            {
               var t:Object = tags[i];
               if(t.kind == 82 || t.kind == 72)
               {
                  var payload:ByteArray = t.data as ByteArray;
                  var abcBa:ByteArray = payload;
                  if(t.kind == 82)
                  {
                     payload.position = 4;
                     while(payload.position < payload.length && payload.readUnsignedByte() != 0)
                     {
                     }
                     abcBa = new ByteArray();
                     abcBa.endian = Endian.LITTLE_ENDIAN;
                     abcBa.writeBytes(payload,payload.position,payload.length - payload.position);
                  }
                  var abc:Object = parseAbc(abcBa);
                  if(bestAbc == null || abc.classes.length > bestAbc.classes.length)
                  {
                     bestAbc = abc;
                  }
               }
               i++;
            }
         }
         catch(e0:Error)
         {
            if(onError != null)
            {
               onError("abc: " + e0.message);
            }
            return;
         }
         if(bestAbc == null)
         {
            if(onError != null)
            {
               onError("abc missing");
            }
            return;
         }
         var a:Object = bestAbc;
         var sym:Array = a.sym;
         var obf:Array = a.obf;
         var full:Array = a.full;
         var strings:Array = a.strings;
         var ints:Array = a.ints;
         var uints:Array = a.uints;
         var doubles:Array = a.doubles;
         var methods:Array = a.methods;
         
         var cleanMethod:Function = function(mid:int):Object
         {
            var mobj:Object = methods[mid];
            var code:ByteArray = mobj.code as ByteArray;
            if(code == null || code.length == 0)
            {
               return {"bh":fnv1a(""),"omlen":0,"obfs":[],"om":[],"io":[]};
            }
            var raw:Array = decodeOps(code);
            var rn:int = raw.length;
            var starts:Vector.<int> = new Vector.<int>(rn,true);
            var ri:int = 0;
            while(ri < rn)
            {
               starts[ri] = raw[ri][0];
               ri++;
            }
            var at:Function = function(off:int):int
            {
               var lo:int = 0;
               var hi:int = rn;
               while(lo < hi)
               {
                  var md:int = (lo + hi) >>> 1;
                  if(starts[md] < off)
                  {
                     lo = md + 1;
                  }
                  else
                  {
                     hi = md;
                  }
               }
               return lo < rn ? lo : -1;
            };
            var seen:Vector.<int> = new Vector.<int>(rn,true);
            var todo:Array = [0];
            var excs:Array = mobj.excs;
            if(excs != null)
            {
               for(ri = 0; ri < excs.length; ri++)
               {
                  var ti:int = at(excs[ri]);
                  if(ti >= 0)
                  {
                     todo.push(ti);
                  }
               }
            }
            while(todo.length > 0)
            {
               var k:int = int(todo.pop());
               while(k >= 0 && k < rn && seen[k] == 0)
               {
                  seen[k] = 1;
                  var ins:Array = raw[k];
                  var op:int = ins[1];
                  if(op >= 0x0c && op <= 0x1a)
                  {
                     todo.push(at(ins[4] + ins[2]));
                  }
                  else if(op == 0x1b)
                  {
                     todo.push(at(ins[0] + ins[2]));
                     var sw:Array = ins[5];
                     for(ri = 0; ri < sw.length; ri++)
                     {
                        todo.push(at(ins[0] + sw[ri]));
                     }
                  }
                  k = _endOps[op] ? -1 : (k + 1);
               }
            }
            var fIdx:Array = [];
            var fKind:Array = [];
            var fVal:Array = [];
            for(k = 0; k < rn; k++)
            {
               if(seen[k] == 0)
               {
                  continue;
               }
               ins = raw[k];
               op = ins[1];
               if(_noiseOps[op])
               {
                  continue;
               }
               var fl:int = fKind.length;
               if(op == 0x24)
               {
                  var bv:int = ins[2];
                  fIdx.push(k);
                  fKind.push(1);
                  fVal.push(Number(bv >= 128 ? (bv - 256) : bv));
               }
               else if(op == 0x25)
               {
                  fIdx.push(k);
                  fKind.push(1);
                  fVal.push(Number(ins[2]));
               }
               else if(op == 0x2d)
               {
                  fIdx.push(k);
                  fKind.push(1);
                  fVal.push(Number(ints[ins[2]]));
               }
               else if(op == 0x2e)
               {
                  fIdx.push(k);
                  fKind.push(1);
                  fVal.push(Number(uints[ins[2]]));
               }
               else if(op == 0x2f)
               {
                  fIdx.push(k);
                  fKind.push(1);
                  fVal.push(Number(doubles[ins[2]]));
               }
               else if((op == 0xa0 || op == 0xa1 || op == 0xa2 || op == 0xa3 || op == 0xc5 || op == 0xc6 || op == 0xc7) && fl >= 2 && fKind[fl - 1] == 1 && fKind[fl - 2] == 1)
               {
                  var nb:Number = Number(fVal.pop());
                  fKind.pop();
                  fIdx.pop();
                  var na:Number = Number(fVal[fl - 2]);
                  var nr:Number;
                  if(op == 0xa0)
                  {
                     nr = na + nb;
                  }
                  else if(op == 0xa1)
                  {
                     nr = na - nb;
                  }
                  else if(op == 0xa2)
                  {
                     nr = na * nb;
                  }
                  else if(op == 0xa3)
                  {
                     nr = nb != 0 ? (na / nb) : NaN;
                  }
                  else if(op == 0xc5)
                  {
                     nr = int(na + nb);
                  }
                  else if(op == 0xc6)
                  {
                     nr = int(na - nb);
                  }
                  else
                  {
                     nr = int(na * nb);
                  }
                  fVal[fl - 2] = nr;
               }
               else if((op == 0x90 || op == 0xc4 || op == 0x73 || op == 0x74 || op == 0x75) && fl >= 1 && fKind[fl - 1] == 1)
               {
                  na = Number(fVal[fl - 1]);
                  if(op == 0x90)
                  {
                     nr = -na;
                  }
                  else if(op == 0xc4)
                  {
                     nr = -int(na);
                  }
                  else if(op == 0x73 || op == 0x74)
                  {
                     nr = int(na);
                  }
                  else
                  {
                     nr = Number(na);
                  }
                  fVal[fl - 1] = nr;
               }
               else
               {
                  fIdx.push(k);
                  fKind.push(0);
                  fVal.push(ins);
               }
            }
            var fn:int = fKind.length;
            var rank:Vector.<int> = new Vector.<int>(rn,true);
            for(ri = 0; ri < rn; ri++)
            {
               rank[ri] = -1;
            }
            for(ri = 0; ri < fn; ri++)
            {
               rank[fIdx[ri]] = ri;
            }
            var rel:Function = function(off:int):int
            {
               var ki:int = at(off);
               while(ki >= 0 && ki < rn && rank[ki] < 0)
               {
                  ki++;
               }
               return (ki >= 0 && ki < rn) ? rank[ki] : -1;
            };
            var om:Array = [];
            var io:Array = [];
            var obfs:Array = [];
            for(ri = 0; ri < fn; ri++)
            {
               if(fKind[ri] == 1)
               {
                  var fv:Number = Number(fVal[ri]);
                  om.push((isNaN(fv) || !isFinite(fv)) ? "C:nan" : ("C:" + String(Math.round(fv * 1000))));
                  io.push(null);
                  continue;
               }
               ins = fVal[ri];
               op = ins[1];
               if(op >= 0x0c && op <= 0x1a)
               {
                  var tr2:int = rel(ins[4] + ins[2]);
                  if(op == 0x10 && tr2 == ri + 1)
                  {
                     continue;
                  }
                  om.push(hex2(op) + "->" + tr2);
                  io.push(null);
               }
               else if(op == 0x1b)
               {
                  var swd:int = rel(ins[0] + ins[2]);
                  var swa:Array = ins[5];
                  var swp:Array = new Array(swa.length);
                  for(var sj:int = 0; sj < swa.length; sj++)
                  {
                     swp[sj] = rel(ins[0] + swa[sj]);
                  }
                  om.push("1b:" + swd + ":" + swp.join(","));
                  io.push(null);
               }
               else if(_nameOps[op])
               {
                  var ni:int = ins[2];
                  var tail:String = _pairOps[op] ? ("," + ins[3]) : "";
                  if(obf[ni])
                  {
                     var osym:String = sym[ni];
                     om.push(hex2(op) + ":#" + tail);
                     io.push(osym);
                     obfs.push(osym);
                  }
                  else
                  {
                     om.push(hex2(op) + ":" + sym[ni] + tail);
                     io.push(null);
                  }
               }
               else if(op == 0x2c)
               {
                  om.push("2c:" + strings[ins[2]]);
                  io.push(null);
               }
               else if(_pairOps[op])
               {
                  om.push(hex2(op) + ":" + ins[2] + "," + ins[3]);
                  io.push(null);
               }
               else if(_u30Ops[op] || op == 0x65)
               {
                  om.push(hex2(op) + ":" + ins[2]);
                  io.push(null);
               }
               else
               {
                  om.push(hex2(op));
                  io.push(null);
               }
            }
            return {"bh":fnvArr(om,0,om.length),"omlen":om.length,"obfs":obfs,"om":om,"io":io};
         };
         
         var liveC:Object = {};
         var liveIds:Object = {};
         var typeB:Object = {};
         var addTypeB:Function = function(nm:String, tag:String):void
         {
            var o:Object = typeB[nm];
            if(o == null)
            {
               o = {};
               typeB[nm] = o;
            }
            o[tag] = true;
         };
         var cArr:Array = a.classes;
         var cTotal:int = cArr.length;
         var cIdx:int = 0;
         var stepClasses:Function = function():void
         {
            try
            {
               var limit:int = cIdx + 200;
               if(limit > cTotal)
               {
                  limit = cTotal;
               }
               while(cIdx < limit)
               {
                  var c:Object = cArr[cIdx];
                  var cn:String = sym[c.name];
                  var sup:String = sym[c.parent];
                  if(isObf(cn))
                  {
                     liveIds[cn] = true;
                  }
                  var sl:Array = [];
                  var ms:Array = [];
                  var pass:int = 0;
                  while(pass < 2)
                  {
                     var isSt:Boolean = (pass == 0);
                     var tlist:Array = isSt ? c.statics : c.traits;
                     var ti2:int = 0;
                     while(ti2 < tlist.length)
                     {
                        var tr3:Array = tlist[ti2];
                        var tk3:int = tr3[0];
                        var tnm3:String = sym[tr3[1]];
                        if(isObf(tnm3))
                        {
                           liveIds[tnm3] = true;
                        }
                        if(tk3 == 0 || tk3 == 6)
                        {
                           var ttp:String = full[tr3[2]];
                           sl.push([tnm3,isSt,ttp]);
                           addTypeB(tnm3,(isSt ? "S:" : "I:") + maskObf(ttp));
                        }
                        else if(tk3 == 1 || tk3 == 2 || tk3 == 3)
                        {
                           var mo:Object = methods[tr3[2]];
                           var pStrs:Array = [];
                           for(var pk:int = 0; pk < mo.params.length; pk++)
                           {
                              pStrs.push(full[mo.params[pk]]);
                           }
                           var sig3:String = tk3 + "|" + (isSt ? "1" : "0") + "|" + full[mo.ret] + "|" + pStrs.join(",");
                           addTypeB(tnm3,"M:" + maskObf(sig3));
                           var cm3:Object = cleanMethod(tr3[2]);
                           ms.push([tnm3,sig3,cm3.bh,cm3.omlen,cm3.obfs,cm3.om,cm3.io]);
                        }
                        ti2++;
                     }
                     pass++;
                  }
                  var cmInit:Object = cleanMethod(c.init);
                  ms.push(["<ctor>","0|0||",cmInit.bh,cmInit.omlen,cmInit.obfs,cmInit.om,cmInit.io]);
                  var cmCinit:Object = cleanMethod(c.cinit);
                  ms.push(["<cinit>","0|1||",cmCinit.bh,cmCinit.omlen,cmCinit.obfs,cmCinit.om,cmCinit.io]);
                  liveC[cn] = [cn,sup,sl,ms];
                  cIdx++;
               }
               if(cIdx < cTotal)
               {
                  if(onProgress != null)
                  {
                     onProgress(0.86 + (0.09 * cIdx / cTotal),"parsing ABC keys… " + Math.round(100 * cIdx / cTotal) + "%");
                  }
                  setTimeout(stepClasses,1);
               }
               else if(onDone != null)
               {
                  onDone({"classes":liveC,"ids":liveIds,"types":typeB});
               }
            }
            catch(eS:Error)
            {
               if(onError != null)
               {
                  onError("parse: " + eS.message);
               }
            }
         };
         setTimeout(stepClasses,1);
      }
      
      private static function loadEmbeddedRef() : Object
      {
         var raw:ByteArray = new IxRefData() as ByteArray;
         var ba:ByteArray = new ByteArray();
         ba.writeBytes(raw,0,raw.length);
         ba.uncompress();
         ba.endian = Endian.LITTLE_ENDIAN;
         ba.position = 0;
         var rstr:Function = function():String
         {
            var ln:int = int(readU30(ba));
            return ln > 0 ? ba.readUTFBytes(ln) : "";
         };
         var kCount:int = int(readU30(ba));
         var refKeys:Object = {};
         var wantIds:Object = {};
         var i:int = 0;
         for(i = 0; i < kCount; i++)
         {
            var kk:String = rstr();
            var kv:String = rstr();
            refKeys[kk] = kv;
            if(isObf(kv))
            {
               wantIds[kv] = true;
            }
         }
         var sCount:int = int(readU30(ba));
         var syms:Array = new Array(sCount);
         for(i = 0; i < sCount; i++)
         {
            syms[i] = rstr();
         }
         var cCount:int = int(readU30(ba));
         var refC:Object = {};
         var typeA:Object = {};
         var addTypeA:Function = function(nm:String, tag:String):void
         {
            var o:Object = typeA[nm];
            if(o == null)
            {
               o = {};
               typeA[nm] = o;
            }
            o[tag] = true;
         };
         for(i = 0; i < cCount; i++)
         {
            var cn:String = syms[readU30(ba)];
            var sup:String = syms[readU30(ba)];
            var slCount:int = int(readU30(ba));
            var sl:Array = new Array(slCount);
            var j:int = 0;
            for(j = 0; j < slCount; j++)
            {
               var snm:String = syms[readU30(ba)];
               var sst:Boolean = ba.readUnsignedByte() != 0;
               var stp:String = syms[readU30(ba)];
               sl[j] = [snm,sst,stp];
               addTypeA(snm,(sst ? "S:" : "I:") + maskObf(stp));
            }
            var mCount:int = int(readU30(ba));
            var ms:Array = new Array(mCount);
            for(j = 0; j < mCount; j++)
            {
               var mnm:String = syms[readU30(ba)];
               var msig:String = syms[readU30(ba)];
               var mbh:uint = ba.readUnsignedInt();
               var momlen:int = int(readU30(ba));
               var obfCnt:int = int(readU30(ba));
               var obfs:Array = new Array(obfCnt);
               var k:int = 0;
               for(k = 0; k < obfCnt; k++)
               {
                  obfs[k] = syms[readU30(ba)];
               }
               if(mnm != "<ctor>" && mnm != "<cinit>")
               {
                  addTypeA(mnm,"M:" + maskObf(msig));
               }
               ms[j] = [mnm,msig,mbh,momlen,obfs];
            }
            refC[cn] = [cn,sup,sl,ms];
         }
         var aCount:int = int(readU30(ba));
         var anchors:Array = new Array(aCount);
         for(i = 0; i < aCount; i++)
         {
            var acn:String = syms[readU30(ba)];
            var amnm:String = syms[readU30(ba)];
            var asig:String = syms[readU30(ba)];
            var pCnt:int = int(readU30(ba));
            var khs:Vector.<uint> = new Vector.<uint>(pCnt,true);
            var oids:Array = new Array(pCnt);
            for(j = 0; j < pCnt; j++)
            {
               khs[j] = ba.readUnsignedInt();
               oids[j] = syms[readU30(ba)];
            }
            anchors[i] = [acn,amnm,asig,khs,oids];
         }
         return {"keys":refKeys,"want":wantIds,"classes":refC,"types":typeA,"anchors":anchors};
      }
      
      private static function matchKeys(refData:Object, liveData:Object) : Object
      {
         var refKeys:Object = refData.keys;
         var wantIds:Object = refData.want;
         var refC:Object = refData.classes;
         var typeA:Object = refData.types;
         var anchors:Array = refData.anchors;
         var liveC:Object = liveData.classes;
         var liveIds:Object = liveData.ids;
         var typeB:Object = liveData.types;
         
         var mp:Object = {};
         var inv:Object = {};
         var votes:Object = {};
         var done:Object = {};
         
         var compat:Function = function(a:String, b:String):Boolean
         {
            var ta:Object = typeA[a];
            var tb:Object = typeB[b];
            if(ta == null || tb == null)
            {
               return true;
            }
            for(var k:String in ta)
            {
               if(tb[k])
               {
                  return true;
               }
            }
            return false;
         };
         var bind:Function = function(a:String, b:String):int
         {
            if(!isObf(a) || !isObf(b) || mp[a] != null || inv[b] != null)
            {
               return 0;
            }
            mp[a] = b;
            inv[b] = a;
            return 1;
         };
         var caStr:Function = function(s:String):String
         {
            return mapObfA(s,mp);
         };
         var cbStr:Function = function(s:String):String
         {
            return mapObfB(s,inv);
         };
         var addVote:Function = function(x:String, y:String):void
         {
            var c:Object = votes[x];
            if(c == null)
            {
               c = {};
               votes[x] = c;
            }
            c[y] = (c[y] != null ? int(c[y]) : 0) + 1;
         };
         
         var tour:int = 0;
         while(tour < 10)
         {
            var got:int = 0;
            var ka:Object = {};
            var kb:Object = {};
            var cn:String;
            var cObj:Array;
            var sl:Array;
            var ms:Array;
            var sArr:Array;
            var mArr:Array;
            var idx:int;
            var kKey:String;
            var arr:Array;
            for(cn in refC)
            {
               if(mp[cn] != null)
               {
                  continue;
               }
               cObj = refC[cn];
               sl = cObj[2];
               ms = cObj[3];
               sArr = new Array(sl.length);
               for(idx = 0; idx < sl.length; idx++)
               {
                  sArr[idx] = (sl[idx][1] ? "S" : "I") + caStr(sl[idx][2]);
               }
               sArr.sort();
               mArr = new Array(ms.length);
               for(idx = 0; idx < ms.length; idx++)
               {
                  mArr[idx] = caStr(ms[idx][1]);
               }
               mArr.sort();
               kKey = caStr(cObj[1]) + "|" + sArr.join("\n") + "||" + mArr.join("\n");
               arr = ka[kKey];
               if(arr == null)
               {
                  ka[kKey] = [cn];
               }
               else
               {
                  arr.push(cn);
               }
            }
            for(cn in liveC)
            {
               if(inv[cn] != null)
               {
                  continue;
               }
               cObj = liveC[cn];
               sl = cObj[2];
               ms = cObj[3];
               sArr = new Array(sl.length);
               for(idx = 0; idx < sl.length; idx++)
               {
                  sArr[idx] = (sl[idx][1] ? "S" : "I") + cbStr(sl[idx][2]);
               }
               sArr.sort();
               mArr = new Array(ms.length);
               for(idx = 0; idx < ms.length; idx++)
               {
                  mArr[idx] = cbStr(ms[idx][1]);
               }
               mArr.sort();
               kKey = cbStr(cObj[1]) + "|" + sArr.join("\n") + "||" + mArr.join("\n");
               arr = kb[kKey];
               if(arr == null)
               {
                  kb[kKey] = [cn];
               }
               else
               {
                  arr.push(cn);
               }
            }
            for(kKey in ka)
            {
               var la:Array = ka[kKey];
               var lb:Array = kb[kKey];
               if(lb != null && la.length == 1 && lb.length == 1)
               {
                  got += bind(la[0],lb[0]);
               }
            }
            var mappedSnap:Array = [];
            for(var ma:String in mp)
            {
               mappedSnap.push(ma);
            }
            for(var si:int = 0; si < mappedSnap.length; si++)
            {
               var a:String = mappedSnap[si];
               var b:String = mp[a];
               var caC:Array = refC[a];
               var cbC:Array = liveC[b];
               if(caC == null || cbC == null)
               {
                  continue;
               }
               var sa:Object = {};
               var sb:Object = {};
               sl = caC[2];
               for(idx = 0; idx < sl.length; idx++)
               {
                  kKey = (sl[idx][1] ? "S" : "I") + caStr(sl[idx][2]);
                  arr = sa[kKey];
                  if(arr == null)
                  {
                     sa[kKey] = [sl[idx][0]];
                  }
                  else
                  {
                     arr.push(sl[idx][0]);
                  }
               }
               sl = cbC[2];
               for(idx = 0; idx < sl.length; idx++)
               {
                  kKey = (sl[idx][1] ? "S" : "I") + cbStr(sl[idx][2]);
                  arr = sb[kKey];
                  if(arr == null)
                  {
                     sb[kKey] = [sl[idx][0]];
                  }
                  else
                  {
                     arr.push(sl[idx][0]);
                  }
               }
               for(kKey in sa)
               {
                  la = sa[kKey];
                  lb = sb[kKey];
                  if(lb != null && la.length == 1 && lb.length == 1)
                  {
                     got += bind(la[0],lb[0]);
                  }
               }
               var ga:Object = {};
               var gb:Object = {};
               ms = caC[3];
               for(idx = 0; idx < ms.length; idx++)
               {
                  var mm:Array = ms[idx];
                  if(mp[mm[0]] == null && mm[0] != "<ctor>" && mm[0] != "<cinit>")
                  {
                     kKey = caStr(mm[1]);
                     arr = ga[kKey];
                     if(arr == null)
                     {
                        ga[kKey] = [mm];
                     }
                     else
                     {
                        arr.push(mm);
                     }
                  }
               }
               ms = cbC[3];
               for(idx = 0; idx < ms.length; idx++)
               {
                  mm = ms[idx];
                  if(inv[mm[0]] == null && mm[0] != "<ctor>" && mm[0] != "<cinit>")
                  {
                     kKey = cbStr(mm[1]);
                     arr = gb[kKey];
                     if(arr == null)
                     {
                        gb[kKey] = [mm];
                     }
                     else
                     {
                        arr.push(mm);
                     }
                  }
               }
               for(kKey in ga)
               {
                  la = ga[kKey];
                  lb = gb[kKey];
                  if(lb == null)
                  {
                     continue;
                  }
                  if(la.length == 1 && lb.length == 1)
                  {
                     got += bind(la[0][0],lb[0][0]);
                  }
                  else
                  {
                     var ha:Object = {};
                     var hb:Object = {};
                     var j:int;
                     var oi:int;
                     var ob:Array;
                     var parts:Array;
                     for(j = 0; j < la.length; j++)
                     {
                        mm = la[j];
                        ob = mm[4];
                        parts = new Array(ob.length);
                        for(oi = 0; oi < ob.length; oi++)
                        {
                           var rv:String = mp[ob[oi]];
                           parts[oi] = rv != null ? rv : "#";
                        }
                        var hk:String = mm[2] + ":" + mm[3] + ":" + parts.join(",");
                        arr = ha[hk];
                        if(arr == null)
                        {
                           ha[hk] = [mm[0]];
                        }
                        else
                        {
                           arr.push(mm[0]);
                        }
                     }
                     for(j = 0; j < lb.length; j++)
                     {
                        mm = lb[j];
                        ob = mm[4];
                        parts = new Array(ob.length);
                        for(oi = 0; oi < ob.length; oi++)
                        {
                           parts[oi] = inv[ob[oi]] != null ? ob[oi] : "#";
                        }
                        hk = mm[2] + ":" + mm[3] + ":" + parts.join(",");
                        arr = hb[hk];
                        if(arr == null)
                        {
                           hb[hk] = [mm[0]];
                        }
                        else
                        {
                           arr.push(mm[0]);
                        }
                     }
                     for(hk in ha)
                     {
                        var xs:Array = ha[hk];
                        var ys:Array = hb[hk];
                        if(ys != null && xs.length == 1 && ys.length == 1)
                        {
                           got += bind(xs[0],ys[0]);
                        }
                     }
                  }
               }
            }
            for(si = 0; si < mappedSnap.length; si++)
            {
               a = mappedSnap[si];
               b = mp[a];
               caC = refC[a];
               cbC = liveC[b];
               if(caC == null || cbC == null)
               {
                  continue;
               }
               var mb:Object = {};
               ms = cbC[3];
               for(idx = 0; idx < ms.length; idx++)
               {
                  mb[ms[idx][0]] = ms[idx];
               }
               ms = caC[3];
               for(idx = 0; idx < ms.length; idx++)
               {
                  mm = ms[idx];
                  var tn:String = (mm[0] == "<ctor>" || mm[0] == "<cinit>") ? mm[0] : mp[mm[0]];
                  if(tn == null)
                  {
                     continue;
                  }
                  var other:Array = mb[tn];
                  if(other == null)
                  {
                     continue;
                  }
                  var dk:String = a + "|" + mm[0];
                  if(done[dk])
                  {
                     continue;
                  }
                  if(mm[2] == other[2] && mm[3] == other[3] && mm[4].length == other[4].length)
                  {
                     done[dk] = true;
                     var oa:Array = mm[4];
                     var ob2:Array = other[4];
                     for(oi = 0; oi < oa.length; oi++)
                     {
                        addVote(oa[oi],ob2[oi]);
                     }
                  }
               }
            }
            for(var vx:String in votes)
            {
               if(mp[vx] != null)
               {
                  continue;
               }
               var vc:Object = votes[vx];
               var topY:String = null;
               var topV:int = 0;
               var secV:int = 0;
               for(var vy:String in vc)
               {
                  var vv:int = int(vc[vy]);
                  if(vv > topV)
                  {
                     secV = topV;
                     topV = vv;
                     topY = vy;
                  }
                  else if(vv > secV)
                  {
                     secV = vv;
                  }
               }
               if(topY != null && topV >= 2 && topV >= 3 * secV && inv[topY] == null && compat(vx,topY))
               {
                  got += bind(vx,topY);
               }
            }
            if(got == 0)
            {
               break;
            }
            tour++;
         }
         
         var ai2:int = 0;
         while(ai2 < anchors.length)
         {
            var anc:Array = anchors[ai2];
            ai2++;
            var oids:Array = anc[4];
            var need:Boolean = false;
            for(idx = 0; idx < oids.length; idx++)
            {
               if(mp[oids[idx]] == null)
               {
                  need = true;
                  break;
               }
            }
            if(!need)
            {
               continue;
            }
            var ab:String = mp[anc[0]];
            if(ab == null)
            {
               continue;
            }
            var cbA:Array = liveC[ab];
            if(cbA == null)
            {
               continue;
            }
            var amnm:String = anc[1];
            var tnm2:String = (amnm == "<ctor>" || amnm == "<cinit>") ? amnm : mp[amnm];
            var cands:Array = [];
            ms = cbA[3];
            if(tnm2 != null)
            {
               for(idx = 0; idx < ms.length; idx++)
               {
                  if(ms[idx][0] == tnm2)
                  {
                     cands.push(ms[idx]);
                     break;
                  }
               }
            }
            else
            {
               var csig:String = caStr(anc[2]);
               for(idx = 0; idx < ms.length; idx++)
               {
                  if(inv[ms[idx][0]] == null && cbStr(ms[idx][1]) == csig)
                  {
                     cands.push(ms[idx]);
                  }
               }
            }
            if(cands.length == 0)
            {
               continue;
            }
            var idxB:Object = {};
            for(var ci2:int = 0; ci2 < cands.length; ci2++)
            {
               var omB:Array = cands[ci2][5];
               var ioB:Array = cands[ci2][6];
               var mnB:String = cands[ci2][0];
               if(omB.length < 5)
               {
                  continue;
               }
               for(j = 0; j <= omB.length - 5; j++)
               {
                  var midSym:String = ioB[j + 2];
                  if(midSym != null)
                  {
                     var khB:uint = fnvArr(omB,j,5);
                     var prev:Object = idxB[khB];
                     if(prev == null)
                     {
                        idxB[khB] = [midSym,mnB];
                     }
                     else if(prev[0] != midSym)
                     {
                        prev[0] = "";
                     }
                  }
               }
            }
            var khs:Vector.<uint> = anc[3];
            var mVotes:Object = {};
            for(idx = 0; idx < khs.length; idx++)
            {
               var hit:Array = idxB[khs[idx]];
               if(hit != null && hit[0] != "")
               {
                  addVote(oids[idx],hit[0]);
                  var hm:String = hit[1];
                  mVotes[hm] = (mVotes[hm] != null ? int(mVotes[hm]) : 0) + 1;
               }
            }
            if(tnm2 == null && isObf(amnm) && mp[amnm] == null)
            {
               var mTopY:String = null;
               var mTopV:int = 0;
               var mSecV:int = 0;
               for(var mvy:String in mVotes)
               {
                  var mvv:int = int(mVotes[mvy]);
                  if(mvv > mTopV)
                  {
                     mSecV = mTopV;
                     mTopV = mvv;
                     mTopY = mvy;
                  }
                  else if(mvv > mSecV)
                  {
                     mSecV = mvv;
                  }
               }
               if(mTopY != null && mTopV >= 2 && mTopV >= 3 * mSecV && inv[mTopY] == null && compat(amnm,mTopY))
               {
                  bind(amnm,mTopY);
               }
            }
         }
         
         for(var wx:String in wantIds)
         {
            if(mp[wx] != null)
            {
               continue;
            }
            vc = votes[wx];
            if(vc == null)
            {
               continue;
            }
            topY = null;
            topV = 0;
            secV = 0;
            for(vy in vc)
            {
               vv = int(vc[vy]);
               if(vv > topV)
               {
                  secV = topV;
                  topV = vv;
                  topY = vy;
               }
               else if(vv > secV)
               {
                  secV = vv;
               }
            }
            if(topY != null && topV >= 1 && (secV == 0 || topV >= 3 * secV) && inv[topY] == null && compat(wx,topY))
            {
               bind(wx,topY);
            }
         }
         
         var afkLive:String = mp[refKeys["AFKc"]];
         if(afkLive != null && liveC[afkLive] != null)
         {
            var afkMs:Array = liveC[afkLive][3];
            for(idx = 0; idx < afkMs.length; idx++)
            {
               var aom:Array = afkMs[idx][5];
               var aio:Array = afkMs[idx][6];
               for(j = 0; j < aom.length - 2; j++)
               {
                  if(aom[j] == "66:loaderInfo" && aom[j + 1] == "66:loaderURL" && aom[j + 2] == "68:#" && aio[j + 2] != null)
                  {
                     mp[refKeys["GameDomain"]] = aio[j + 2];
                  }
                  if(j + 3 < aom.length && aom[j] == "66:loaderInfo" && aom[j + 1] == "66:bytes" && aom[j + 2] == "66:length" && aom[j + 3] == "68:#" && aio[j + 3] != null)
                  {
                     mp[refKeys["GameLenght"]] = aio[j + 3];
                  }
               }
            }
         }
         
         var outKeys:Object = {};
         var resolved:int = 0;
         for(var qk:String in refKeys)
         {
            var rv0:String = refKeys[qk];
            if(!isObf(rv0))
            {
               outKeys[qk] = rv0;
               resolved++;
            }
            else if(mp[rv0] != null && liveIds[mp[rv0]])
            {
               outKeys[qk] = mp[rv0];
               resolved++;
            }
         }
         if(outKeys["is_jump"] != null && outKeys["is_jump_field"] == null)
         {
            outKeys["is_jump_field"] = outKeys["is_jump"];
         }
         if(outKeys["AFKc"] != null && outKeys["Puloc"] == null)
         {
            outKeys["Puloc"] = outKeys["AFKc"];
         }
         if(outKeys["ProxyInstance"] != null && outKeys["Pulo1"] == null)
         {
            outKeys["Pulo1"] = outKeys["ProxyInstance"];
         }
         return {"keys":outKeys,"count":resolved};
      }
      
      public static function keysToJson(keys:Object) : String
      {
         var parts:Array = [];
         for(var k:String in keys)
         {
            parts.push("\"" + k + "\":\"" + String(keys[k]) + "\"");
         }
         return "{\"keys\":[{" + parts.join(",") + "}]}";
      }
      
      public static function process(raw:ByteArray, onProgress:Function, onDone:Function, onError:Function) : void
      {
         var t0:int = getTimer();
         var unpacked:ByteArray = null;
         try
         {
            if(onProgress != null)
            {
               onProgress(0.84,"unpacking Transformice…");
            }
         }
         catch(e0:Error)
         {
         }
         setTimeout(function():void
         {
            try
            {
               unpacked = unpackGame(raw);
               if(onProgress != null)
               {
                  onProgress(0.86,"parsing ABC keys…");
               }
            }
            catch(e1:Error)
            {
               if(onError != null)
               {
                  onError("unpack: " + e1.message);
               }
               return;
            }
            parseLiveClassesAsync(unpacked,onProgress,function(liveData:Object):void
            {
               try
               {
                  if(onProgress != null)
                  {
                     onProgress(0.96,"matching keys…");
                  }
               }
               catch(eP:Error)
               {
               }
               setTimeout(function():void
               {
                  try
                  {
                     var refData:Object = loadEmbeddedRef();
                     var res:Object = matchKeys(refData,liveData);
                     IxLog.push("[parser] in-swf OK: " + res.count + " keys in " + (getTimer() - t0) + "ms (GameLenght=" + res.keys["GameLenght"] + ")");
                     if(onDone != null)
                     {
                        onDone(unpacked,res.keys,res.count);
                     }
                  }
                  catch(e3:Error)
                  {
                     if(onError != null)
                     {
                        onError("match: " + e3.message);
                     }
                  }
               },10);
            },onError);
         },10);
      }
   }
}
