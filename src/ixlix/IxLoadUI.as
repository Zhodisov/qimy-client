package ixlix
{
   import flash.display.Bitmap;
   import flash.display.GradientType;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.geom.Matrix;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFieldType;
   import flash.text.TextFormat;
   import flash.text.TextFormatAlign;
   import flash.ui.Keyboard;
   
   public class IxLoadUI extends Sprite
   {
      
      private static const BG_TOP:uint = 15984585;
      
      private static const BG_BOTTOM:uint = 14467205;
      
      private static const INK:uint = 5914139;
      
      private static const INK_SOFT:uint = 9071160;
      
      private static const ACCENT:uint = 47500;
      
      private static const ACCENT_DK:uint = 40054;
      
      private static const ERROR:uint = 12597547;
      
      private static const FIELD_BG:uint = 16777215;
      
      private static var DiscordIcon:Class = IxLoadUI_DiscordIcon;
      
      private static const DISCORD_INVITE:String = "https://github.com/Zhodisov/qimy-client";
      
      private var _stage:Stage;
      
      private var _bg:Shape;
      
      private var _barBg:Shape;
      
      private var _barFill:Shape;
      
      private var _title:TextField;
      
      private var _sub:TextField;
      
      private var _discord:Sprite;
      
      private var _fieldBg:Shape;
      
      private var _keyInput:TextField;
      
      private var _actBtn:Sprite;
      
      private var _actLbl:TextField;
      
      private var _err:TextField;
      
      private var _onActivate:Function = null;
      
      private var _promptBuilt:Boolean = false;
      
      private var _mode:String = "load";
      
      private var _barW:Number = 360;
      
      private var _barH:Number = 16;
      
      private var _frac:Number = 0;
      
      private var _showBar:Boolean = true;
      
      private var _fieldW:Number = 380;
      
      private var _fieldH:Number = 42;
      
      private var _btnW:Number = 170;
      
      private var _btnH:Number = 40;
      
      public function IxLoadUI(param1:Stage)
      {
         super();
         this._stage = param1;
         mouseEnabled = false;
         mouseChildren = true;
         this._bg = new Shape();
         addChild(this._bg);
         this._barBg = new Shape();
         addChild(this._barBg);
         this._barFill = new Shape();
         addChild(this._barFill);
         this._title = this.mkText(30,INK,true);
         addChild(this._title);
         this._sub = this.mkText(15,INK_SOFT,false);
         addChild(this._sub);
         this.buildDiscord();
         this._title.text = "qimy TFM";
         this._sub.text = "loading…";
         this.redraw();
      }
      
      private function buildDiscord() : void
      {
         var bmp:Bitmap = null;
         var lbl:TextField = null;
         try
         {
            this._discord = new Sprite();
            this._discord.buttonMode = true;
            this._discord.useHandCursor = true;
            this._discord.mouseChildren = false;
            bmp = new DiscordIcon() as Bitmap;
            if(bmp != null)
            {
               bmp.smoothing = true;
               bmp.width = 30;
               bmp.height = 30;
               this._discord.addChild(bmp);
            }
            lbl = this.mkText(15,INK,true);
            lbl.multiline = false;
            lbl.wordWrap = false;
            lbl.autoSize = TextFieldAutoSize.LEFT;
            lbl.text = "Lushvae · Official GitHub";
            lbl.x = 38;
            lbl.y = 5;
            this._discord.addChild(lbl);
            this._discord.addEventListener(MouseEvent.CLICK,function(param1:MouseEvent):void
            {
               try
               {
                  navigateToURL(new URLRequest(DISCORD_INVITE),"_blank");
               }
               catch(er:Error)
               {
               }
            });
            addChild(this._discord);
         }
         catch(e:Error)
         {
         }
      }
      
      private function buildPrompt() : void
      {
         if(this._promptBuilt)
         {
            return;
         }
         this._promptBuilt = true;
         this._fieldBg = new Shape();
         addChild(this._fieldBg);
         this._keyInput = new TextField();
         this._keyInput.type = TextFieldType.INPUT;
         this._keyInput.multiline = false;
         this._keyInput.wordWrap = false;
         this._keyInput.border = false;
         this._keyInput.background = false;
         this._keyInput.maxChars = 40;
         this._keyInput.restrict = "A-Za-z0-9\\-";
         this._keyInput.selectable = true;
         this._keyInput.mouseEnabled = true;
         this._keyInput.defaultTextFormat = new TextFormat("_typewriter",20,INK,true,null,null,null,null,TextFormatAlign.CENTER);
         this._keyInput.addEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDown);
         addChild(this._keyInput);
         this._actLbl = this.mkText(16,16777215,true);
         this._actLbl.autoSize = TextFieldAutoSize.CENTER;
         this._actLbl.text = "Activate";
         this._actBtn = new Sprite();
         this._actBtn.buttonMode = true;
         this._actBtn.useHandCursor = true;
         this._actBtn.mouseChildren = false;
         this._actBtn.addChild(this._actLbl);
         this._actBtn.addEventListener(MouseEvent.CLICK,this.onActivateClick);
         this._actBtn.addEventListener(MouseEvent.MOUSE_OVER,function(param1:MouseEvent):void
         {
            drawButton(true);
         });
         this._actBtn.addEventListener(MouseEvent.MOUSE_OUT,function(param1:MouseEvent):void
         {
            drawButton(false);
         });
         addChild(this._actBtn);
         this._err = this.mkText(14,ERROR,false);
         addChild(this._err);
      }
      
      private function setPromptVisible(param1:Boolean) : void
      {
         if(!this._promptBuilt)
         {
            return;
         }
         this._fieldBg.visible = param1;
         this._keyInput.visible = param1;
         this._actBtn.visible = param1;
         this._err.visible = param1 && this._err.text != null && this._err.text != "";
      }
      
      private function mkText(param1:int, param2:uint, param3:Boolean) : TextField
      {
         var _loc4_:TextField = new TextField();
         _loc4_.selectable = false;
         _loc4_.mouseEnabled = false;
         _loc4_.multiline = true;
         _loc4_.wordWrap = true;
         _loc4_.autoSize = TextFieldAutoSize.CENTER;
         _loc4_.defaultTextFormat = new TextFormat("_sans",param1,param2,param3,null,null,null,null,TextFormatAlign.CENTER);
         return _loc4_;
      }
      
      private function sw() : Number
      {
         return this._stage != null && this._stage.stageWidth > 0 ? this._stage.stageWidth : 800;
      }
      
      private function sh() : Number
      {
         return this._stage != null && this._stage.stageHeight > 0 ? this._stage.stageHeight : 600;
      }
      
      public function redraw() : void
      {
         var _loc8_:Number = NaN;
         var _loc1_:Number = this.sw();
         var _loc2_:Number = this.sh();
         var _loc3_:Matrix = new Matrix();
         _loc3_.createGradientBox(_loc1_,_loc2_,Math.PI / 2,0,0);
         this._bg.graphics.clear();
         this._bg.graphics.beginGradientFill(GradientType.LINEAR,[BG_TOP,BG_BOTTOM],[1,1],[0,255],_loc3_);
         this._bg.graphics.drawRect(0,0,_loc1_,_loc2_);
         this._bg.graphics.endFill();
         var _loc4_:Number = _loc1_ / 2;
         var _loc5_:Number = _loc2_ / 2;
         if(this._mode == "prompt")
         {
            this.layoutPrompt(_loc4_,_loc5_,_loc1_);
            return;
         }
         this._title.width = Math.min(_loc1_ - 40,640);
         this._title.x = _loc4_ - this._title.width / 2;
         this._title.y = _loc5_ - 70;
         this._sub.width = Math.min(_loc1_ - 40,640);
         this._sub.x = _loc4_ - this._sub.width / 2;
         this._sub.y = _loc5_ + 24;
         var _loc6_:Number = _loc4_ - this._barW / 2;
         var _loc7_:Number = _loc5_ - 8;
         this._barBg.graphics.clear();
         this._barFill.graphics.clear();
         if(this._showBar)
         {
            this._barBg.graphics.beginFill(16777215,0.55);
            this._barBg.graphics.drawRoundRect(_loc6_,_loc7_,this._barW,this._barH,this._barH,this._barH);
            this._barBg.graphics.endFill();
            this._barBg.graphics.lineStyle(1,INK,0.25);
            this._barBg.graphics.drawRoundRect(_loc6_,_loc7_,this._barW,this._barH,this._barH,this._barH);
            _loc8_ = Math.max(0,Math.min(1,this._frac)) * this._barW;
            if(_loc8_ > 2)
            {
               this._barFill.graphics.beginFill(ACCENT,1);
               this._barFill.graphics.drawRoundRect(_loc6_,_loc7_,_loc8_,this._barH,this._barH,this._barH);
               this._barFill.graphics.endFill();
            }
         }
         if(this._discord != null)
         {
            this._discord.x = _loc4_ - this._discord.width / 2;
            this._discord.y = _loc5_ + 62;
         }
      }
      
      private function layoutPrompt(param1:Number, param2:Number, param3:Number) : void
      {
         this._barBg.graphics.clear();
         this._barFill.graphics.clear();
         this._title.width = Math.min(param3 - 40,640);
         this._title.x = param1 - this._title.width / 2;
         this._title.y = param2 - 128;
         this._sub.width = Math.min(param3 - 40,640);
         this._sub.x = param1 - this._sub.width / 2;
         this._sub.y = param2 - 84;
         this._fieldW = Math.min(param3 - 60,380);
         var _loc4_:Number = param1 - this._fieldW / 2;
         var _loc5_:Number = param2 - 34;
         this._fieldBg.graphics.clear();
         this._fieldBg.graphics.lineStyle(2,ACCENT,0.9);
         this._fieldBg.graphics.beginFill(FIELD_BG,1);
         this._fieldBg.graphics.drawRoundRect(_loc4_,_loc5_,this._fieldW,this._fieldH,12,12);
         this._fieldBg.graphics.endFill();
         this._keyInput.width = this._fieldW - 24;
         this._keyInput.height = 28;
         this._keyInput.x = _loc4_ + 12;
         this._keyInput.y = _loc5_ + (this._fieldH - 24) / 2;
         var _loc6_:Number = _loc5_ + this._fieldH + 18;
         var _loc7_:Number = param1 - this._btnW / 2;
         this._actBtn.x = _loc7_;
         this._actBtn.y = _loc6_;
         this.drawButton(false);
         this._actLbl.x = (this._btnW - this._actLbl.width) / 2;
         this._actLbl.y = (this._btnH - this._actLbl.height) / 2;
         this._err.width = Math.min(param3 - 40,520);
         this._err.x = param1 - this._err.width / 2;
         this._err.y = _loc6_ + this._btnH + 12;
         if(this._discord != null)
         {
            this._discord.x = param1 - this._discord.width / 2;
            this._discord.y = _loc6_ + this._btnH + 50;
         }
      }
      
      private function drawButton(param1:Boolean) : void
      {
         if(this._actBtn == null)
         {
            return;
         }
         this._actBtn.graphics.clear();
         this._actBtn.graphics.beginFill(param1 ? ACCENT_DK : ACCENT,1);
         this._actBtn.graphics.drawRoundRect(0,0,this._btnW,this._btnH,12,12);
         this._actBtn.graphics.endFill();
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == Keyboard.ENTER)
         {
            this.fireActivate();
         }
      }
      
      private function onActivateClick(param1:MouseEvent) : void
      {
         this.fireActivate();
      }
      
      private function fireActivate() : void
      {
         var _loc1_:String = this._keyInput != null && this._keyInput.text != null ? this._keyInput.text.replace(/^\s+|\s+$/g,"") : "";
         if(_loc1_ == "")
         {
            this._err.text = "Please enter your license key.";
            this._err.visible = true;
            this.redraw();
            return;
         }
         if(this._onActivate != null)
         {
            this._onActivate(_loc1_);
         }
      }
      
      public function loading(param1:Number, param2:String) : void
      {
         this._mode = "load";
         this.setPromptVisible(false);
         this._showBar = true;
         this._frac = param1;
         this._title.textColor = INK;
         this._title.text = "qimy TFM";
         if(param2 != null)
         {
            this._sub.text = param2;
         }
         this.redraw();
      }
      
      public function message(param1:String, param2:String, param3:Boolean) : void
      {
         this._mode = "message";
         this.setPromptVisible(false);
         this._showBar = false;
         this._title.textColor = param3 ? ERROR : INK;
         this._title.text = param1;
         this._sub.text = param2 != null ? param2 : "";
         this.redraw();
      }
      
      public function promptKey(param1:String, param2:String, param3:Function) : void
      {
         this.buildPrompt();
         this._mode = "prompt";
         this._onActivate = param3;
         this._showBar = false;
         this._title.textColor = INK;
         this._title.text = "qimy TFM";
         this._sub.text = "Enter your license key to activate";
         this._keyInput.text = param1 != null ? param1 : "";
         this._err.text = param2 != null ? param2 : "";
         this.setPromptVisible(true);
         this.redraw();
         try
         {
            this._stage.focus = this._keyInput;
         }
         catch(e:Error)
         {
         }
         try
         {
            this._keyInput.setSelection(this._keyInput.length,this._keyInput.length);
         }
         catch(e2:Error)
         {
         }
      }
   }
}

