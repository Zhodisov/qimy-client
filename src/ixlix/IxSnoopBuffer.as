package ixlix
{
   import flash.utils.ByteArray;
   
   public class IxSnoopBuffer extends ByteArray
   {
      
      private var _cb:Function;
      
      public function IxSnoopBuffer(param1:Function)
      {
         super();
         this._cb = param1;
      }
      
      override public function clear() : void
      {
         if(length >= 2 && this._cb != null)
         {
            try
            {
               this._cb(this);
            }
            catch(e:Error)
            {
            }
         }
         super.clear();
      }
   }
}

