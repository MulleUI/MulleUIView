# MulleUIView

#### Part of [MulleUI](https://github.com/MulleUI) — UIKit-shaped modular GUI libraries for mulle-objc.

![mulle tiny logo](mulle-tiny-logo-255x256.png)

A UIView combines one or multiple UILayers. Multiple UIViews form a hierarchy.
Whereas a UILayer is independent of any other UILayer, a UIView
can have a parent, siblings and descendants. UILayer is a protocol,
typically `CALayer` will be the concrete class being used as layer.

A UIView provides two services in a program

* layout
* event processing

A UIView does no drawing. All drawing is done by CALayer and its subclasses.
Every UIView must have at least one CALayer. But a CALayer can be invisible.

UIView therefore imposes a structure (layout) on CALayers and facilitates the
routing of events from the event receiver (usually a UIWindow or the
UIApplication) to the code managing the CALayer (a UIView subclass).

MulleUIView provides these pure layouting views (UIViews that don't draw)

* UIGridView
* UIStackView
* UIScrollView



| Release Version                                       | Release Notes  | AI Documentation
|-------------------------------------------------------|----------------|---------------
| ![Mulle kybernetiK tag](https://img.shields.io/github/tag/MulleUI/MulleUIView.svg) [![Build Status](https://github.com/MulleUI/MulleUIView/workflows/CI/badge.svg)](//github.com/MulleUI/MulleUIView/actions) | [RELEASENOTES](RELEASENOTES.md) | [DeepWiki for MulleUIView](https://deepwiki.com/MulleUI/MulleUIView)




## Documentation & Guides

* [API Summary](asset/dox/api/toc)
* [Coder Guide](asset/howto/coder/mulle-ui-animation)
* [Debugger Guide](asset/howto/debugger/mulle-ui-animation)
* [Verifier Guide](asset/howto/verifier/mulle-ui-animation)

## Usage

A `UIView` is the interactive building block. It does no drawing itself, it
imposes a layout structure on its `CALayer`s and routes events. Build a
hierarchy by nesting views:

``` objc
#import <MulleUIView/MulleUIView.h>

int  main( void)
{
   UIView   *content;
   UIView   *redView;
   UIView   *blueView;
   CGRect   contentRect;

   contentRect = CGRectMake( 0.0, 0.0, 200.0, 200.0);

   content  = [UIView viewWithFrame:contentRect];
   [content setBackgroundColor:CGColorMakeWhite()];

   redView  = [UIView viewWithFrame:CGRectInset( contentRect, 20.0, 20.0)];
   [redView setBackgroundColor:CGColorMakeRed()];
   [content addSubview:redView];

   blueView = [UIView viewWithFrame:CGRectMake( 50.0, 50.0, 40.0, 40.0)];
   [blueView setBackgroundColor:CGColorMakeBlue()];
   [redView addSubview:blueView];

   return( 0);
}
```

Every `UIView` must have at least one `CALayer`. The pure layouting views
(`UIGridView`, `UIStackView`, `UIScrollView`) don't draw anything by
themselves.

## Build the demo

The `demo/` folder is a [mulle-sde](https://mulle-sde.github.io/) project:

``` sh
cd demo
mulle-sde craft
```


### You are here

![Overview](overview.dot.svg)





## Add





### Add MulleUIView as a cmake subproject

In your code include its header:

``` c
#include <MulleUIView/MulleUIView.h>
```

Add MulleUIView and its dependencies to your `CMakeLists.txt` with
[FetchContent](https://cmake.org/cmake/help/latest/module/FetchContent.html):

``` cmake
include( FetchContent)

include_directories( SYSTEM "${CMAKE_BINARY_DIR}/include")

set( STDTHREADS_TAG "master" CACHE STRING "branch or tag to fetch stdthreads from")

FetchContent_Declare( STDTHREADS
   GIT_REPOSITORY 
   GIT_TAG        "${STDTHREADS_TAG}")
FetchContent_MakeAvailable( STDTHREADS)

set( PTHREAD_TAG "master" CACHE STRING "branch or tag to fetch pthread from")

FetchContent_Declare( PTHREAD
   GIT_REPOSITORY 
   GIT_TAG        "${PTHREAD_TAG}")
FetchContent_MakeAvailable( PTHREAD)

set( MULLE__CORE_TAG "master" CACHE STRING "branch or tag to fetch mulle-core from")

FetchContent_Declare( MULLE__CORE
   GIT_REPOSITORY https://github.com/mulle-core/mulle-core.git
   GIT_TAG        "${MULLE__CORE_TAG}")
FetchContent_MakeAvailable( MULLE__CORE)

set( MULLE__CORE__ALL__LOAD_TAG "master" CACHE STRING "branch or tag to fetch mulle-core-all-load from")

FetchContent_Declare( MULLE__CORE__ALL__LOAD
   GIT_REPOSITORY https://github.com/mulle-core/mulle-core-all-load.git
   GIT_TAG        "${MULLE__CORE__ALL__LOAD_TAG}")
FetchContent_MakeAvailable( MULLE__CORE__ALL__LOAD)

set( MULLE__OBJC__RUNTIME_TAG "master" CACHE STRING "branch or tag to fetch mulle-objc-runtime from")

FetchContent_Declare( MULLE__OBJC__RUNTIME
   GIT_REPOSITORY https://github.com/mulle-objc/mulle-objc-runtime.git
   GIT_TAG        "${MULLE__OBJC__RUNTIME_TAG}")
FetchContent_MakeAvailable( MULLE__OBJC__RUNTIME)

set( MULLE__OBJC__DEBUG_TAG "master" CACHE STRING "branch or tag to fetch mulle-objc-debug from")

FetchContent_Declare( MULLE__OBJC__DEBUG
   GIT_REPOSITORY https://github.com/mulle-objc/mulle-objc-debug.git
   GIT_TAG        "${MULLE__OBJC__DEBUG_TAG}")
FetchContent_MakeAvailable( MULLE__OBJC__DEBUG)

set( MULLE__OBJC__CC_TAG "master" CACHE STRING "branch or tag to fetch mulle-objc-cc from")

FetchContent_Declare( MULLE__OBJC__CC
   GIT_REPOSITORY https://github.com/mulle-cc/mulle-objc-cc.git
   GIT_TAG        "${MULLE__OBJC__CC_TAG}")
FetchContent_MakeAvailable( MULLE__OBJC__CC)

set( MULLEOBJC_TAG "master" CACHE STRING "branch or tag to fetch MulleObjC from")

FetchContent_Declare( MULLEOBJC
   GIT_REPOSITORY https://github.com/mulle-objc/MulleObjC.git
   GIT_TAG        "${MULLEOBJC_TAG}")
FetchContent_MakeAvailable( MULLEOBJC)

set( MULLEOBJCTIMEFOUNDATION_TAG "master" CACHE STRING "branch or tag to fetch MulleObjCTimeFoundation from")

FetchContent_Declare( MULLEOBJCTIMEFOUNDATION
   GIT_REPOSITORY https://github.com/MulleFoundation/MulleObjCTimeFoundation.git
   GIT_TAG        "${MULLEOBJCTIMEFOUNDATION_TAG}")
FetchContent_MakeAvailable( MULLEOBJCTIMEFOUNDATION)

set( ZLIB_TAG "master" CACHE STRING "branch or tag to fetch zlib from")

FetchContent_Declare( ZLIB
   GIT_REPOSITORY https://github.com/madler/zlib.git
   GIT_TAG        "${ZLIB_TAG}")
FetchContent_MakeAvailable( ZLIB)

set( MULLE__GFX_TAG "master" CACHE STRING "branch or tag to fetch mulle-gfx from")

FetchContent_Declare( MULLE__GFX
   GIT_REPOSITORY https://github.com/mulle-gfx/mulle-gfx.git
   GIT_TAG        "${MULLE__GFX_TAG}")
FetchContent_MakeAvailable( MULLE__GFX)

set( MULLEUIBASE_TAG "master" CACHE STRING "branch or tag to fetch MulleUIBase from")

FetchContent_Declare( MULLEUIBASE
   GIT_REPOSITORY https://github.com/MulleUI/MulleUIBase.git
   GIT_TAG        "${MULLEUIBASE_TAG}")
FetchContent_MakeAvailable( MULLEUIBASE)

set( MULLEUIAPPLICATION_TAG "master" CACHE STRING "branch or tag to fetch MulleUIApplication from")

FetchContent_Declare( MULLEUIAPPLICATION
   GIT_REPOSITORY https://github.com/MulleUI/MulleUIApplication.git
   GIT_TAG        "${MULLEUIAPPLICATION_TAG}")
FetchContent_MakeAvailable( MULLEUIAPPLICATION)

set( MULLE__OBJC__TOOLS_TAG "master" CACHE STRING "branch or tag to fetch mulle-objc-tools from")

FetchContent_Declare( MULLE__OBJC__TOOLS
   GIT_REPOSITORY https://github.com/mulle-objc/mulle-objc-tools.git
   GIT_TAG        "${MULLE__OBJC__TOOLS_TAG}")
FetchContent_MakeAvailable( MULLE__OBJC__TOOLS)

set( MULLEUIVIEW_TAG "master" CACHE STRING "branch or tag to fetch MulleUIView from")

FetchContent_Declare( MULLEUIVIEW
   GIT_REPOSITORY https://github.com/MulleUI/MulleUIView.git
   GIT_TAG        "${MULLEUIVIEW_TAG}")
FetchContent_MakeAvailable( MULLEUIVIEW)

target_link_libraries( ${PROJECT_NAME} PUBLIC MulleUIView)
```

Or add to your mulle-sde project with:

``` sh
mulle-sde add github:MulleUI/MulleUIView
```

## Install

Use [mulle-sde](https://mulle-sde.github.io/) to build and install MulleUIView and all dependencies:

``` sh
mulle-sde install --prefix /usr/local \
   https://github.com/MulleUI/MulleUIView/archive/latest.tar.gz
```

### Manual Installation

Install the requirements:

| Requirements                                 | Description
|----------------------------------------------|-----------------------
| [MulleUIApplication](https://github.com/MulleUI/MulleUIApplication)             | Part of [MulleUI](https://github.com/MulleUI) — UIKit-shaped modular GUI libraries for mulle-objc.
| [mulle-objc-tools](https://github.com/mulle-objc/mulle-objc-tools)             | 📒 Lists mulle-objc runtime information contained in executables.

Download the latest [tar](https://github.com/MulleUI/MulleUIView/archive/refs/tags/latest.tar.gz) or [zip](https://github.com/MulleUI/MulleUIView/archive/refs/tags/latest.zip) archive and unpack it.

Install **MulleUIView** into `/usr/local` with [cmake](https://cmake.org):

``` sh
PREFIX_DIR="/usr/local"
cmake -B build                               \
      -DMULLE_SDK_PATH="${PREFIX_DIR}"       \
      -DCMAKE_INSTALL_PREFIX="${PREFIX_DIR}" \
      -DCMAKE_PREFIX_PATH="${PREFIX_DIR}"    \
      -DCMAKE_BUILD_TYPE=Release &&
cmake --build build --config Release &&
cmake --install build --config Release
```


## Author

[Nat!](https://mulle-kybernetik.com/weblog) for Mulle kybernetiK  



