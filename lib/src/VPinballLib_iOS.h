// license:GPLv3+

#pragma once

#ifdef __cplusplus
extern "C" {
#endif

void VPinball_SetIOSStartupHandler(void (*handler)(void* window));
void VPinball_SetIOSOpenURLHandler(void (*handler)(const char* url));
void VPinball_CallIOSOpenURLHandler(const char* url);
// The app asks the screen for this frame rate (60 or 120); feedback: the player chose it (haptic tick)
void VPinball_SetIOSFrameRateHandler(void (*handler)(int fps, int feedback));

#ifdef __cplusplus
}
#endif

#ifdef __cplusplus
namespace VPinballLib {

bool InitIOS(void* pWindow);
void PumpIOSEvents();
void SetIOSFrameRate(int fps, bool feedback);

}
#endif
