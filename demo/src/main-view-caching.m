#import "import-private.h"


static void   setupSceneInContentView( UIView *contentView)
{
   CGRect      contentRect;
   CGRect      frame;
   CGRect      subFrame;
   UIView      *cachedView;
   UIView      *subview;
   NSUInteger  i;

   contentRect = [contentView contentRect];
   frame       = CGRectInset( contentRect, 40.0, 40.0);

   //
   // this view and its whole subtree gets rendered once into an offscreen
   // framebuffer and composited as a single layer from then on
   //
   cachedView = [UIView viewWithFrame:frame];
   [cachedView setBackgroundColor:CGColorMakeWithRGBA( 0.1, 0.1, 0.4, 1.0)];
   [cachedView setNameUTF8String:"cached"];
   [contentView addSubview:cachedView];

   for( i = 0; i < 5; i++)
   {
      subFrame = CGRectMake( 10.0 + 20.0 * i, 10.0 + 20.0 * i, 60.0, 60.0);
      subview  = [UIView viewWithFrame:subFrame];
      [subview setBackgroundColor:CGColorMakeWithRGBA( 1.0, 0.2, 0.2, 0.5)];
      [cachedView addSubview:subview];
   }

   //
   // request the cache. It will be built before the next frame is rendered.
   // Calling this again later (e.g. after changing a subview) rebuilds it.
   //
   [cachedView setNeedsCaching];
}


int   main()
{
   UIWindow        *window;
   UIApplication   *app;

   app = [UIApplication sharedInstance];

   @autoreleasepool
   {
      window = [UIWindow windowWithFrame:CGRectMake( 0.0, 0.0, 400, 300)];

      setupSceneInContentView( [window contentView]);

      [app addWindow:window];
   }

   return( [app runApp]);
}
