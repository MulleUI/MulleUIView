#import <MulleUIView/MulleUIView.h>


//
// A minimal stand-in for UIWindow that only answers what MulleUIView asks of
// it. The real UIWindow lives in MulleUIWindow.
//
static int     _tracking;
static int     _count;
static CGRect  _last;


@interface FakeWindow : NSObject
- (BOOL) isLayoutedView:(id) view;
@end


@implementation FakeWindow

- (BOOL) tracksDirtyRects
{
   return( _tracking);
}

- (BOOL) isLayoutedView:(id) view
{
   return( NO);
}

@end


//
// MulleUIWindow normally implements -setNeedsDisplayInRect: on UIView. Here we
// only record that it was called (the rect is in the view's own bounds space).
//
@implementation UIView( TestDirtyRect)

- (void) setNeedsDisplayInRect:(CGRect) rect
{
   _count++;
   _last = rect;
}

@end


static void   reset( void)
{
   _count = 0;
   _last  = CGRectNull;
}


int   main( void)
{
   UIView       *parent;
   UIView       *sub;
   UIView       *added;
   UIView       *detached;
   FakeWindow   *window;

   window = [FakeWindow new];
   parent = [UIView viewWithFrame:CGRectMake( 0, 0, 100, 100)];
   [parent setWindow:(id) window];

   //
   // no window: nothing is notified
   //
   detached = [UIView viewWithFrame:CGRectMake( 0, 0, 10, 10)];
   reset();
   [detached setFrame:CGRectMake( 5, 5, 10, 10)];
   mulle_printf( "detached-frame: %d\n", _count);

   //
   // window present but not tracking: nothing is notified
   //
   _tracking = 0;
   reset();
   sub = [UIView viewWithFrame:CGRectMake( 10, 10, 20, 20)];
   [parent addSubview:sub];
   mulle_printf( "untracked-add: %d\n", _count);

   //
   // tracking on: frame, hidden, add and remove all notify
   //
   _tracking = 1;

   reset();
   [sub setFrame:CGRectMake( 30, 30, 20, 20)];
   mulle_printf( "tracked-frame: %d %s\n", _count, CGRectUTF8String( _last));

   reset();
   [sub setHidden:YES];
   mulle_printf( "tracked-hidden: %d\n", _count);

   reset();
   added = [UIView viewWithFrame:CGRectMake( 1, 1, 5, 5)];
   [parent addSubview:added];
   mulle_printf( "tracked-add: %d %s\n", _count, CGRectUTF8String( _last));

   reset();
   [parent removeFromSubviews:added];
   mulle_printf( "tracked-remove: %d\n", _count);

   // detach the tree so the view deallocation assertion is happy
   [parent setWindow:nil];

   [window release];
   return( 0);
}
