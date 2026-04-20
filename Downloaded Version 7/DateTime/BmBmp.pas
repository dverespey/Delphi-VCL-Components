Unit BmBmp;

interface

uses
  WinTypes, WinProcs, Classes, Graphics;

{ Drawing of a bitmap on a canvas, with transparency
  (adapted from code found in the Microsoft Knowledge Base)}

procedure DrawTransparentBitmap (canvas: TCanvas; bmp: TBitmap;
                                 aRect : tRect;
                                 cTransparentColor: LongInt;
                                 Stretched : Boolean);
procedure DrawLine(Canvas: TCanvas; X1, Y1, X2, Y2: integer);
function DrawDisabledText (Canvas : tCanvas; Str: PChar; Count: Integer;
                           var Rect: TRect;  Format: Word): Integer;
function CreateRgnFromBmp (aBitmap : tBitmap; TransparentColor : tColor) : hRgn;
{Thanks to Grigoriev Anton for BitmapToRgn function}

implementation

{****************** Draw Transparent Bitmap ***************
 ***** This function draws a bitmap with              *****
 *****  a transparent color.                          *****
 *****   adapted from code found in the               *****
 *       Microsoft Knowledge Base                     *****
 **********************************************************}
procedure DrawTransparentBitmap (canvas: TCanvas; bmp: TBitmap;
                                 aRect: tRect;
                                 cTransparentColor: LongInt;
                                 Stretched : Boolean);
var bm: WinTypes.TBitmap;
  cColor: TColorRef;
  bmAndBack, bmAndObject, bmAndMem, bmSave, oldBmp: HBITMAP;
  bmBackOld, bmObjectOld, bmMemOld, bmSaveOld, hBmp: HBITMAP;
  hdcMem, hdcBack, hdcObject, hdcTemp, hdcSave, dc: HDC;
  ptSize: WinTypes.TPoint;
  temp_bitmap: TBitmap;
begin
  temp_bitmap := TBitmap.Create;
  temp_bitmap.Assign(bmp);
  try
    dc := canvas.Handle;
    hBmp := temp_bitmap.Handle;
    hdcTemp := CreateCompatibleDC(dc);
    oldBmp := SelectObject(hdcTemp, hBmp);

    GetObject(hBmp, SizeOf(bm), @bm);
    ptSize.x := bm.bmWidth;
    ptSize.y := bm.bmHeight;

    hdcBack   := CreateCompatibleDC(dc);
    hdcObject := CreateCompatibleDC(dc);
    hdcMem    := CreateCompatibleDC(dc);
    hdcSave   := CreateCompatibleDC(dc);

    bmAndBack   := CreateBitmap(ptSize.x, ptSize.y, 1, 1, nil);

    bmAndObject := CreateBitmap(ptSize.x, ptSize.y, 1, 1, nil);

    bmAndMem    := CreateCompatibleBitmap(dc, ptSize.x, ptSize.y);
    bmSave      := CreateCompatibleBitmap(dc, ptSize.x, ptSize.y);

    bmBackOld   := SelectObject(hdcBack, bmAndBack);
    bmObjectOld := SelectObject(hdcObject, bmAndObject);
    bmMemOld    := SelectObject(hdcMem, bmAndMem);
    bmSaveOld   := SelectObject(hdcSave, bmSave);

    SetMapMode(hdcTemp, GetMapMode(dc));

    BitBlt(hdcSave, 0, 0, ptSize.x, ptSize.y, hdcTemp, 0, 0, SRCCOPY);

    cColor := SetBkColor(hdcTemp, cTransparentColor);

    BitBlt(hdcObject, 0, 0, ptSize.x, ptSize.y, hdcTemp, 0, 0, SRCCOPY);

    SetBkColor(hdcTemp, cColor);

    BitBlt(hdcBack, 0, 0, ptSize.x, ptSize.y, hdcObject, 0, 0, NOTSRCCOPY);
    If not Stretched
      then BitBlt (hdcMem, 0, 0, ptSize.x, ptSize.y,
                   dc, aRect.Left, aRect.Top, SRCCOPY)
      else StretchBlt (hdcMem, 0, 0, ptSize.x, ptSize.y,
                       dc, aRect.Left, aRect.Top,
                       aRect.Right-aRect.Left, aRect.Bottom-aRect.Top, SRCCOPY);
    BitBlt(hdcMem, 0, 0, ptSize.x, ptSize.y, hdcObject, 0, 0, SRCAND);
    BitBlt(hdcTemp, 0, 0, ptSize.x, ptSize.y, hdcBack, 0, 0, SRCAND);
    BitBlt(hdcMem, 0, 0, ptSize.x, ptSize.y, hdcTemp, 0, 0, SRCPAINT);
    If not Stretched
      then BitBlt (dc, aRect.Left, aRect.Top, ptSize.x, ptSize.y,
                   hdcMem, 0, 0, SRCCOPY)
      else StretchBlt (dc, aRect.Left, aRect.Top,
                       aRect.Right-aRect.Left, aRect.Bottom-aRect.Top,
                       hdcMem, 0, 0, ptSize.x, ptSize.y, SRCCOPY);
    BitBlt(hdcTemp, 0, 0, ptSize.x, ptSize.y, hdcSave, 0, 0, SRCCOPY);

    DeleteObject(SelectObject(hdcBack, bmBackOld));
    DeleteObject(SelectObject(hdcObject, bmObjectOld));
    DeleteObject(SelectObject(hdcMem, bmMemOld));
    DeleteObject(SelectObject(hdcSave, bmSaveOld));

    SelectObject(hdcTemp, oldBmp);

    DeleteDC(hdcMem);
    DeleteDC(hdcBack);
    DeleteDC(hdcObject);
    DeleteDC(hdcSave);
    DeleteDC(hdcTemp);
    finally
      temp_bitmap.Free;
  end;
end;

{********************** Draw Line *************************
 *****  Draw a line from point X1, Y1                 *****
 *****  to point X2, Y2.                              *****
 **********************************************************}
procedure DrawLine(Canvas: TCanvas; X1, Y1, X2, Y2: integer);
begin
  Canvas.MoveTo(X1,Y1);
  Canvas.LineTo(X2,Y2);
end;

{************************ Draw Disabled Text **************
 ***** This function draws text in "disabled" style.  *****
 ***** i.e. the text is grayed .                      *****
 **********************************************************}
function DrawDisabledText (Canvas : tCanvas; Str: PChar; Count: Integer;
                           var Rect: TRect;  Format: Word): Integer;
begin
  SetBkMode(Canvas.Handle, TRANSPARENT);

  OffsetRect(Rect, 1, 1);
  Canvas.Font.color:= ClbtnHighlight;
  DrawText (Canvas.Handle, Str, Count, Rect,Format);

  Canvas.Font.Color:= ClbtnShadow;
  OffsetRect(Rect, -1, -1);
  Result := DrawText (Canvas.Handle, Str, Count, Rect, Format);
end;

{********************** BitmapToRgn ***********************
 ***** internal use....                               *****
 **********************************************************}
function BitmapToRgn(Bitmap:TBitmap; TransColor : tColor):HRgn;
const
  AllocUnit=100;
{compatibilite}
  FInverted = false;
var BMP:TBitmap;
    MaxRects:Integer;
    HData:HGlobal;
    PData:PRgnData;
    CB,CR,CG,LR,LG,LB:Byte;
    P32:Pointer;
    X,X0,Y:Integer;
    P:PLongInt;
    PR:PRect;
    H:Hrgn;
begin
  Result:=0;
  BMP:=TBitmap.Create;
  BMP.Assign(Bitmap);
  BMP.HandleType:=bmDIB;
  BMP.PixelFormat:=pf32bit;
  MaxRects:=AllocUnit;
  HData:=GlobalAlloc(GMem_Moveable,SizeOf(TRgnDataHeader)+SizeOf(TRect)*MaxRects);
  PData := GlobalLock(HData);
  PData^.RDH.dwSize:=SizeOf(TRgnDataHeader);
  PData^.RDH.iType:=RDH_Rectangles;
  PData^.RDH.nCount:=0;
  PData^.RDH.nRgnSize:=0;
  SetRect(PData^.RDH.rcBound,MaxInt,MaxInt,0,0);
  LR:=GetRValue(ColorToRGB(TransColor));
  LG:=GetGValue(ColorToRGB(TransColor));
  LB:=GetBValue(ColorToRGB(TransColor));
  for Y:=0 to Bitmap.Height-1 do
   begin
    X:=-1;
    P32:=BMP.ScanLine[Y];
    while X+1<Bitmap.Width do
     begin
      Inc(X);
      X0:=X;
      P:=PLongInt(P32);
      Inc(PChar(P),X*SizeOf(LongInt));
      while X<Bitmap.Width do
       begin
        CR:=GetBValue(P^);
        CG:=GetGValue(P^);
        CB:=GetRValue(P^);
        if ((CR=LR) and (CG=LG) and (CB=LB)) xor FInverted then
         Break;
        Inc(PChar(P),SizeOf(LongInt));
        Inc(X)
       end;
      if X>X0 then
       begin
        if PData^.RDH.nCount>=MaxRects then
         begin
          GlobalUnlock(HData);
          Inc(MaxRects,AllocUnit);
          HData:=GlobalReAlloc(HData,SizeOf(TRgnDataHeader)+SizeOf(TRect)*MaxRects,GMem_Moveable);
          PData:=GlobalLock(HData)
         end;
        PR:=@PData^.Buffer[PData^.RDH.nCount*SizeOf(TRect)];
        SetRect(PR^,X0,Y,X,Y+1);
        if X0<PData^.RDH.rcBound.Left then
         PData^.RDH.rcBound.Left:=X0;
        if Y<PData^.RDH.rcBound.Top then
         PData^.RDH.rcBound.Top:=Y;
        if X>PData^.RDH.rcBound.Right then
         PData^.RDH.rcBound.Left:=X;
        if Y+1>PData^.RDH.rcBound.Bottom then
         PData^.RDH.rcBound.Bottom:=Y+1;
        Inc(PData^.RDH.nCount);
        if PData^.RDH.nCount=2000 then
         begin
          H:=ExtCreateRegion(nil,SizeOf(TRgnDataHeader)+(SizeOf(TRect)*MaxRects),PData^);
          if Result<>0 then
           begin
            CombineRgn(Result,Result,H,RGN_OR);
            DeleteObject(H);
           end
          else
           Result:=H;
          PData^.RDH.nCount:=0;
          SetRect(PData^.RDH.rcBound,MaxInt,MaxInt,0,0)
         end
       end
     end
   end;
  H:=ExtCreateRegion(nil,SizeOf(TRgnDataHeader)+(SizeOf(TRect)*MaxRects),PData^);
  if Result<>0 then
   begin
    CombineRgn(Result,Result,H,RGN_OR);
    DeleteObject(H);
   end
  else
   Result:=H;
  GlobalFree(HData);
  BMP.Free
end;

{**************** Create Region From Bitmap ***************
 ***** This function creates a region,                *****
 ***** using a bitmap as mask.                        *****
 **********************************************************}
function CreateRgnFromBmp (aBitmap : tBitmap; TransparentColor : tColor) : hRgn;
begin
  Result := BitmapToRgn(aBitmap, TransparentColor);
end;

end.
