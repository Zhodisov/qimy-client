package coms.bit101.components
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.events.MouseEvent;
   
   public class Tooltip extends Panel
   {
      
      public var _label:Label;
      
      public var _label2:Label;
      
      public var xSprite:Sprite = new Sprite();
      
      public var _color_:int = 0;
      
      private var _target:DisplayObject;
      
      public function Tooltip(param1:DisplayObjectContainer = null, param2:String = "pgiex", param3:int = 1, param4:int = 0)
      {
         var _loc5_:DisplayObjectContainer = null;
         var _loc6_:int = 0;
         this._target = param1;
         _loc5_ = param1;
         _loc6_ = 0;
         while(_loc6_ < param3 && _loc5_ != null && _loc5_.parent != null)
         {
            _loc5_ = _loc5_.parent;
            _loc6_++;
         }
         super(_loc5_,5,2);
         if(param2.indexOf("remium") != -1)
         {
            this._color_ = 1498111;
         }
         else if(param2.indexOf("ERROR") != -1)
         {
            this._color_ = 16711680;
         }
         else
         {
            this._color_ = 12238127;
         }
         this._label = new Label(this.xSprite,5,2,param2,-1,this._color_);
         super.addChild(this.xSprite);
         if(param4 == 3)
         {
            this._label2 = new Label(this.xSprite,this._label.width + this._label.x + 0,2,"[Pro]",-1,4119536);
         }
         else if(param4 == 1)
         {
            this._label2 = new Label(this.xSprite,this._label.width + this._label.x + 0,2,"[Free]",-1,16777215);
         }
         else if(param4 == 2)
         {
            this._label2 = new Label(this.xSprite,this._label.width + this._label.x + 0,2,"[Plus]",-1,16763196);
         }
         super.width = this.xSprite.width + 8;
         super.height = this.xSprite.height + 4;
         super.afficherFond = true;
         super.visible = false;
         param1.addEventListener(MouseEvent.MOUSE_MOVE,this.onMove);
         param1.addEventListener(MouseEvent.MOUSE_OUT,this.onOut);
      }
      
      private function onMove(param1:MouseEvent) : void
      {
         var _loc2_:Stage = null;
         try
         {
            _loc2_ = this._target.stage;
         }
         catch(e:Error)
         {
         }
         if(_loc2_ == null)
         {
            return;
         }
         if(_loc2_.mouseX + this.xSprite.width + 14 > _loc2_.stageWidth)
         {
            this.x = _loc2_.stageWidth - this.xSprite.width - 8;
         }
         else
         {
            this.x = _loc2_.mouseX;
         }
         if(_loc2_.mouseY + this.xSprite.height + 10 > _loc2_.stageHeight)
         {
            this.y = _loc2_.stageHeight - this.xSprite.height - 4;
         }
         else
         {
            this.y = _loc2_.mouseY + 25;
         }
         try
         {
            _loc2_.addChild(this.xSprite.parent.parent);
         }
         catch(e2:Error)
         {
         }
         this.visible = true;
      }
      
      private function onOut(param1:MouseEvent) : void
      {
         this.visible = false;
      }
      
      public function set text(param1:String) : *
      {
         this.xSprite.removeChildAt(0);
         this._label = new Label(this.xSprite,5,2,param1,-1,12238127);
         super.width = this.xSprite.width + 10;
         super.height = this.xSprite.height + 4;
      }
   }
}

