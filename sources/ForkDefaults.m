// kes158/Gonerino 포크 전용 기본값.
//
// 원본 소스는 저장된 값이 없으면 "Gonerino 버튼 표시"(GonerinoShowButton)를 켜짐으로 처리합니다
// (Tweak.x 의 ShouldShowNavigationButton, CustomSettings.m 의 valueForSwitchRow·settingsDictionary).
// 세 곳 모두 `[defaults objectForKey:@"GonerinoShowButton"] == nil` 일 때만 켜짐으로 보므로,
// 등록 도메인(registerDefaults)에 끔(NO)을 넣어 두면 사용자가 스위치를 직접 바꾸기 전까지는
// 버튼·설정 스위치·내보내기 값이 모두 꺼짐이 됩니다. 사용자가 바꾼 값은 앱 도메인에 저장되어 이 값보다 우선합니다.
//
// 원본 파일을 고치지 않고 새 파일로만 추가했기 때문에, 원본 업데이트를 받아도(Sync fork) 충돌하지 않습니다.
// Makefile 이 sources 폴더의 *.m 파일을 자동으로 넣으므로 Makefile 은 고칠 필요가 없습니다.

#import <Foundation/Foundation.h>

__attribute__((constructor)) static void GonerinoRegisterForkDefaults(void)
{
    @autoreleasepool
    {
        [[NSUserDefaults standardUserDefaults] registerDefaults:@{@"GonerinoShowButton" : @NO}];
    }
}
