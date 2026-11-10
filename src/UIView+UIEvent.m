//
//  UIView+UIEvent.m
//  MulleUIView
//
//  Copyright (c) 2018 Nat! - Mulle kybernetiK.
//  All rights reserved.
//
//
//  Redistribution and use in source and binary forms, with or without
//  modification, are permitted provided that the following conditions are met:
//
//  Redistributions of source code must retain the above copyright notice, this
//  list of conditions and the following disclaimer.
//
//  Redistributions in binary form must reproduce the above copyright notice,
//  this list of conditions and the following disclaimer in the documentation
//  and/or other materials provided with the distribution.
//
//  Neither the name of Mulle kybernetiK nor the names of its contributors
//  may be used to endorse or promote products derived from this software
//  without specific prior written permission.
//
//  THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
//  AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
//  IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
//  ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE
//  LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
//  CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
//  SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
//  INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
//  CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
//  ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
//  POSSIBILITY OF SUCH DAMAGE.
//
#import "UIView+UIEvent.h"

#import "UIInputEvent+UIView.h"

#import "UIView+DebugPrivate.h"
#import "UIView+CGGeometry.h"



// just get rid of some warnings
@interface NSObject( UIResponder)

- (UIMouseMotionEvent *) handleMouseMotionEvent:(UIMouseMotionEvent *) event;
- (UIEvent *) handleEvent:(UIEvent *) event;
- (BOOL) performKeyEquivalent:(UIKeyboardEvent *) event;

@end


//#define EVENT_DEBUG
//#define EVENT_DEBUG_VERBOSE
// #define HITTEST_DEBUG

@implementation UIView ( UIEvent)

+ (CGFloat) mouseMotionSuppressionDelay
{
   return( 0.1);
}


// flat, doesn't recurse
- (UIView *) subviewAtContentLocation:(CGPoint) point
{
   UIView   *view;

   mulle_pointerarray_for_reverse( &_subviews, view)
   {
      if( CGRectContainsPoint( [view frame], point))
         break;
   }
   return( view);
}


- (id <UILayer>) layerAtContentLocation:(CGPoint) point
{
   id <UILayer>   layer;
   CGRect         frame;

   frame    = [self frame];
   point.x += frame.origin.x;
   point.y += frame.origin.y;

   mulle_pointerarray_for_reverse( &_layers, layer)
   {
      if( CGRectContainsPoint( [layer frame], point))
         break;
   }
   return( layer);
}


- (BOOL) pointInside:(CGPoint) point
           withEvent:(UIEvent *) event
{
   BOOL     flag;
   CGRect   rect;
   CGRect   bounds;

   rect = [self contentRect];
   flag = CGRectContainsPoint( rect, point);
   if( flag)
   {
      bounds = [self bounds];
      flag   = CGRectContainsPoint( bounds, point);
   }
   UIViewEventLogVerbose( event, "%s -> %btd", CGPointUTF8String( point), flag);
   return( flag);
}


- (BOOL) respondsToInputEvents
{
   if( ! [self isUserInteractionEnabled])
      return( NO);

   // if hidden or invisible
   if( [self isHidden] || ([self alpha] < 0.01))
      return( NO);
   return( YES);
}


//
// UIResponder
//
- (UIMouseMotionEvent *) handleMouseMotionEvent:(UIMouseMotionEvent *) event
{
   // _eventCallback is never nil
   event = (self->_mouseMotionEventCallback)( self, event);
   if( ! event)
      return( event);

   // this will end up in UIResponder
   return( [super handleMouseMotionEvent:event]);
}


- (UIInputEvent *) handleInputEvent:(UIInputEvent *) event
{
   CGPoint        location;
   CGPoint        contentLocation;
   UIView         *view;
   UIInputEvent   *changableEvent;
   CGRect         frame;
   CGRect         bounds;

// from UIView+CGGeometry
   location        = [(UIInputEvent *) event locationInWindow];
   frame           = [self frame];
   bounds          = [self bounds];
   contentLocation = CGPointProjectToBounds( location, frame, bounds);

   UIViewEventLogVerbose( event, "translated: %s -> %s [c=%s]\n",
                                 CGPointUTF8String( location),
                                 CGPointUTF8String( contentLocation),
                                 CGRectUTF8String( bounds));

   if( ! [self directHitTest:contentLocation
              withInputEvent:event])
      return( event);

   changableEvent = event;
   view           = [self hitSearchSubviews:contentLocation
                      withInputEventPointer:&changableEvent];
   if( changableEvent)
      changableEvent = (UIInputEvent *) [view handleEvent:changableEvent];
   return( changableEvent);
}


// this is called by the controller, to avoid recursion in handleEvent:
- (UIEvent *) handleForwardedEvent:(UIEvent *) event
{
   // end up in UIResponder
   return( [super handleEvent:event]);
}


- (UIEvent *) handleEvent:(UIEvent *) event
{
   // _eventCallback is never nil
   event = (self->_eventCallback)( self, event);
   if( ! event)
      return( event);

   // end up in UIResponder
   return( [super handleEvent:event]);
}


//
// A key equivalent is a shortcut (Ctrl+Z, Ctrl+S). The window offers the key
// to the view hierarchy before dispatching it to the first responder, so a
// shortcut runs no matter who has the focus. A view opts in by overriding
// this and returning YES for the keys it wants. The default just passes the
// key down to the subviews, topmost first, the way hit testing looks at them.
//
- (BOOL) performKeyEquivalent:(UIKeyboardEvent *) event
{
   UIView   *subview;

   if( [self isHidden])
      return( NO);

   mulle_pointerarray_for_reverse( &_subviews, subview)
   {
      if( [subview performKeyEquivalent:event])
         return( YES);
   }
   return( NO);
}


- (id <UIResponder>) nextResponder
{
   return( _superview);  // AppKit also does direct reads here
}


- (void) didBecomeFirstResponder
{
   UIViewEventLog( nil,  "");
}


- (void) didResignFirstResponder
{
   UIViewEventLog( nil,  "");
}


// will be clobbered by MulleUIWindow category on UIView
- (BOOL) becomeFirstResponder
{
   return( NO);
}


// will be clobbered by MulleUIWindow category on UIView
- (BOOL) resignFirstResponder
{
   if( ! [self isFirstResponder])
      return( YES);

   return( NO);
}


// will be clobbered by MulleUIWindow category on UIView
- (BOOL) isFirstResponder
{
   return( NO);
}


//
// this is no longer used by UIWindow to determine the view for 
// the event reception. If you pass in an event, the locationInView: of
// the event will be set, if the hitTest succeeds.
//
- (UIView *) hitTest:(CGPoint) point
           withEvent:(UIEvent *) event
{
   CGPoint   contentLocation;
   UIView    *found;
   UIView    *view;

   if( ! [self respondsToInputEvents])
   {
      UIViewEventLog( event, "Invisible or disabled view ignores event %#@", event);
      return( nil);
   }

   if( ! [self pointInside:point
                 withEvent:event])
   {
      UIViewEventLogVerbose( event, "Event %#@ does not hit", event);
      return( nil);
   }

   found = nil;
   mulle_pointerarray_for_reverse( &_subviews, view)
   {
      // "view" is located in the contentRect of self, so location is with
      // respect to "view" now the location within the superview
      contentLocation = [view contentLocationForLocation:point];
      found           = [view hitTest:contentLocation
                            withEvent:event];
      if( found)
         break;
   }

   // if we found a subview the location set has been done already
   if( found)
      return( found);

   [(UIInputEvent *) event _setLocation:point
                                forView:self];
   return( self);
}


//
// Enable "enclosing" views to filter events for the user interaction
// enabled subview, that will get the event.
//
// Check that the hit is inside and that the view is user
// interaction enabled, if not search subviews for a recipient.
//
// Q: isn't this always the main window though ? likely at first...
//    but it will then step through the nextUserInteractionEnabledViewAtPoint:
//    subviews, which will then use this method again.
//
// This functionality is needed for events that are transformed into different
// events, to be passed "forwards"
//
- (BOOL) directHitTest:(CGPoint) point
        withInputEvent:(UIInputEvent *) event
{
   if( ! [self respondsToInputEvents])
      return( NO);

   if( ! [self pointInside:point
                 withEvent:event])
      return( NO);

   [event _setLocation:point
               forView:self];
   return( YES);
}


- (UIView *) hitSearchSubviews:(CGPoint) contentLocation
         withInputEventPointer:(UIInputEvent **) event_p
{
   CGPoint        location;
   UIView         *view;
   UIView         *found;
   UIView         *best;
   UIInputEvent   *event;
   UIInputEvent   *oldEvent;

   if( ! event_p)
      return( nil);

   event    = *event_p;

   best     = nil;
   location = contentLocation;
   mulle_pointerarray_for_reverse( &_subviews, view)
   {
      // "view" is located in the contentRect of self, so location is with
      // respect to "view" now the location within the superview

      contentLocation = [view contentLocationForLocation:location];
      if( ! [view directHitTest:contentLocation
                 withInputEvent:event])
      {
         continue;
      }

      oldEvent = event;
      found    = [view hitSearchSubviews:contentLocation
                   withInputEventPointer:&event];
      if( event != oldEvent)
      {
         if( ! event)
         {
            *event_p = event;
            return( nil);
         }

         // need to recalc location now
         location = [event locationInWindow];
         location = [self convertPoint:location
                              fromView:nil];
      }
      if( found && ! best)
         best = found;
   }

   *event_p = event;
   return( best ? best : self);
}

@end

