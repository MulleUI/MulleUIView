#import <MulleUIView/MulleUIView.h>


#include "screen.inc"


int   main( void)
{
   UIView       *view;
   UIView       *subview;
   NSUInteger   contentMode;
   CGRect       frame;
   CGRect       frame2;
   int          rval;

   rval = 0;
   for( contentMode = 0; contentMode <= UIViewAutoresizingContentModeBits; contentMode++)
   {
      if( ! CGContentModeIsValid( contentMode))
         continue;

      view    = [UIView viewWithFrame:CGRectMake( 0, 0, SCREEN_W, SCREEN_H)];
      [view setPadding:UIEdgeInsetsMake( 1, 1, 1, 1)];

      // must place it within padding though
      subview = [UIView viewWithFrame:CGRectMake( 4, 3, 3, 4)];
      [subview setAutoresizingMask:contentMode];
      [view addSubview:subview];

      [view layout];
      frame = UIViewIntegralFrame( [subview frame]);

      // a second layout must not move the subview, since the parent
      // did not change size
      [view layout];
      frame2 = UIViewIntegralFrame( [subview frame]);
      if( ! CGRectEqualToRect( frame, frame2))
      {
         mulle_fprintf( stderr, "contentMode %lu unstable: {%g,%g,%g,%g} -> {%g,%g,%g,%g}\n",
                        (unsigned long) contentMode,
                        frame.origin.x, frame.origin.y,
                        frame.size.width, frame.size.height,
                        frame2.origin.x, frame2.origin.y,
                        frame2.size.width, frame2.size.height);
         rval = 1;
      }
   }

   return( rval ? 1 : 0);
}
