// license:GPLv3+

#include "core/stdafx.h"
#include "VPinballLib_iOS.h"
#include "VPinballLib.h"

#include <SDL3/SDL.h>
#include <CoreFoundation/CoreFoundation.h>

static void (*s_iosStartupHandler)(void*) = nullptr;
static void (*s_iosOpenURLHandler)(const char*) = nullptr;
static void (*s_iosFrameRateHandler)(int, int) = nullptr;

extern "C" void VPinball_SetIOSStartupHandler(void (*handler)(void* window))
{
   s_iosStartupHandler = handler;
}

extern "C" void VPinball_SetIOSOpenURLHandler(void (*handler)(const char* url))
{
   s_iosOpenURLHandler = handler;
}

extern "C" void VPinball_CallIOSOpenURLHandler(const char* url)
{
   if (s_iosOpenURLHandler && url)
      s_iosOpenURLHandler(url);
}

extern "C" void VPinball_SetIOSFrameRateHandler(void (*handler)(int fps, int feedback))
{
   s_iosFrameRateHandler = handler;
}

namespace VPinballLib {

void SetIOSFrameRate(int fps, bool feedback)
{
   if (s_iosFrameRateHandler)
      s_iosFrameRateHandler(fps, feedback ? 1 : 0);
}

bool InitIOS(void* pWindow)
{
   if (!pWindow)
      return false;

   SDL_Window* pSDLWindow = static_cast<SDL_Window*>(pWindow);

   VPinballLib& lib = VPinballLib::Instance();

   void* pMetalLayer = SDL_GetRenderMetalLayer(SDL_CreateRenderer(pSDLWindow, "Metal"));
   if (pMetalLayer == nullptr)
      return false;

   lib.SetMetalLayer(pMetalLayer);

   if (s_iosStartupHandler) {
      SDL_PropertiesID props = SDL_GetWindowProperties(pSDLWindow);
      void* uiWindow = SDL_GetPointerProperty(props, SDL_PROP_WINDOW_UIKIT_WINDOW_POINTER, NULL);
      s_iosStartupHandler(uiWindow);
   }

   return true;
}


void PumpIOSEvents()
{
   SInt32 result;
   do {
      result = CFRunLoopRunInMode(CFSTR("UITrackingRunLoopMode"), 0.000002, true);
   } while (result == kCFRunLoopRunHandledSource);
}

}
