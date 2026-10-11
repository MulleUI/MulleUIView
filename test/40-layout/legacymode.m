#import <MulleUIView/MulleUIView.h>


#include "screen.inc"


#define START   0x10000
#define END     UIViewAutoresizingLegacyBits // inclusive
#define STEP    0x10000


int   main( void)
{
   UIView       *view;
   UIView       *subview;
   NSUInteger   autoresizingMask;
   CGRect       frame;
   CGRect       frame2;
   int          rval;

   rval = 0;
   for( autoresizingMask = START; autoresizingMask <= END; autoresizingMask += STEP)
   {
      view    = [UIView viewWithFrame:CGRectMake( 0, 0, SCREEN_W / 3 * 2, SCREEN_H / 3 * 2)];
      [view setPadding:UIEdgeInsetsMake( 1, 1, 1, 1)];

      // must place it within padding though
      subview = [UIView viewWithFrame:CGRectMake( 3, 2, 2, 3)];
      [subview setAutoresizingMask:autoresizingMask];
      [view addSubview:subview];

      // initial layout
      [view layout];
      frame = UIViewIntegralFrame( [subview frame]);

      // layouting it now, shouldn't change anything (since the parent view
      // did not get resized)
      [view layout];
      frame2 = UIViewIntegralFrame( [subview frame]);
      if( ! CGRectEqualToRect( frame, frame2))
      {
         mulle_fprintf( stderr, "mask %#lx unstable: {%g,%g,%g,%g} -> {%g,%g,%g,%g}\n",
                        (unsigned long) autoresizingMask,
                        frame.origin.x, frame.origin.y,
                        frame.size.width, frame.size.height,
                        frame2.origin.x, frame2.origin.y,
                        frame2.size.width, frame2.size.height);
         rval = 1;
      }

      // now change the parent, so subviews will be autoresizing
      [view setFrame:CGRectMake( 0, 0, SCREEN_W, SCREEN_H)];
      [view layout];
      frame = UIViewIntegralFrame( [subview frame]);

      // a second run should not change anything
      [view layout];
      frame2 = UIViewIntegralFrame( [subview frame]);
      if( ! CGRectEqualToRect( frame, frame2))
      {
         mulle_fprintf( stderr, "mask %#lx unstable after resize: {%g,%g,%g,%g} -> {%g,%g,%g,%g}\n",
                        (unsigned long) autoresizingMask,
                        frame.origin.x, frame.origin.y,
                        frame.size.width, frame.size.height,
                        frame2.origin.x, frame2.origin.y,
                        frame2.size.width, frame2.size.height);
         rval = 1;
      }
   }

   return( rval ? 1 : 0);
}
