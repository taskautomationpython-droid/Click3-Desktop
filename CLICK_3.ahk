;@Ahk2Exe-SetName Dumok Data Lab Auto Coupon
;@Ahk2Exe-SetDescription 3-Click Automation Test Executable
;@Ahk2Exe-SetCompanyName Dumok Data Lab
;@Ahk2Exe-SetProductName DX Zero Click Business
;@Ahk2Exe-SetVersion 1.0.0
;@Ahk2Exe-SetCopyright © 2025 Dumok Data Lab

; ════════════════════════════════════════════════════════════════
; CLICK_3.ahk - 3회 클릭 자동화 프로그램 (90일 체험판)
; ════════════════════════════════════════════════════════════════

#NoEnv
#SingleInstance Force
SetWorkingDir %A_ScriptDir%

Menu, Tray, NoStandard
Menu, Tray, Icon
CoordMode, Mouse, Screen

; ════════════════════════════════════════════════════════════════
; 90일 체험 제한 시스템
; ════════════════════════════════════════════════════════════════

; 하드웨어 ID 생성
hwid := GetHardwareID()

; 레지스트리 키
RegKey := "HKEY_CURRENT_USER\Software\DXZCBZ\" . hwid

; 숨김 파일 경로
hiddenFile := A_AppData . "\.dxz_" . hwid

; 설치일 확인 (레지스트리 우선)
RegRead, InstallDate, %RegKey%, InstallDate

if (ErrorLevel)
{
    ; 레지스트리에 없으면 숨김 파일 확인
    FileRead, backupDate, %hiddenFile%
    
    if (backupDate != "" && backupDate != "ERROR")
    {
        ; 숨김 파일에 있으면 레지스트리에 복구
        InstallDate := backupDate
        RegWrite, REG_SZ, %RegKey%, InstallDate, %InstallDate%
        
        ToolTip, ⚠️ 데이터 복구됨
        Sleep 2000
        ToolTip
    }
    else
    {
        ; 최초 실행 - 오늘 날짜 저장
        FormatTime, InstallDate, , yyyyMMdd
        RegWrite, REG_SZ, %RegKey%, InstallDate, %InstallDate%
        
        ; 숨김 파일에도 백업 저장
        FileAppend, %InstallDate%, %hiddenFile%
        FileSetAttrib, +H, %hiddenFile%
        
        ; 만료일 계산
        expiryDate := AddDays(InstallDate, 90)
        
        ; 시작 알림
        ToolTip, 
        (
        ┌─────────────────────────────┐
        │  CLICK_3 체험판 시작        │
        ├─────────────────────────────┤
        │  체험 기간: 90일            │
        │  시작일: %InstallDate%      │
        │  만료일: %expiryDate%       │
        ├─────────────────────────────┤
        │  사용법:                    │
        │  CapsLock+1,2,3: 위치 저장  │
        │  CapsLock+Space: 자동 클릭  │
        │  CapsLock+F: 위치 확인      │
        │  CapsLock+R: 초기화         │
        │  CapsLock+Esc: 종료         │
        └─────────────────────────────┘
        )
        Sleep 8000
        ToolTip
    }
}
else
{
    ; 레지스트리에서 읽은 설치일 검증
    ; 숨김 파일과 대조
    FileRead, backupDate, %hiddenFile%
    
    ; 파일이 있고 날짜가 다르면 레지스트리 조작 의심
    if (backupDate != "" && backupDate != "ERROR" && backupDate != InstallDate)
    {
        InstallDate := backupDate
        RegWrite, REG_SZ, %RegKey%, InstallDate, %InstallDate%
    }
    
    ; 파일이 없으면 레지스트리 값으로 복구
    if (backupDate = "" || backupDate = "ERROR")
    {
        FileAppend, %InstallDate%, %hiddenFile%
        FileSetAttrib, +H, %hiddenFile%
    }
}

; 현재 날짜
FormatTime, Today, , yyyyMMdd

; 경과 일수 계산
DaysPassed := DateDiff(Today, InstallDate)

; 90일 체크
if (DaysPassed > 90)
{
    MsgBox, 16, 체험 기간 만료, 
    (
    체험 기간(90일)이 만료되었습니다.
    
    ▶ 설치일: %InstallDate%
    ▶ 오늘: %Today%
    ▶ 경과: %DaysPassed%일
    
    계속 사용하시려면 구매해주세요.
    
    문의: contact@dumokdatalab.com
    웹사이트: https://dumokdatalab.com/
    )
    ExitApp
}

; 남은 기간 계산
RemainingDays := 90 - DaysPassed

; 프로그램 시작 알림 (경고 없이 간단하게)
ToolTip, 
(
✓ CLICK_3 시작됨
체험 기간: %RemainingDays%일 남음
)
Sleep 2000
ToolTip

; ════════════════════════════════════════════════════════════════
; 메인 기능 - 3회 클릭 자동화
; ════════════════════════════════════════════════════════════════

; 위치 저장 변수 초기화
pos1X := ""
pos1Y := ""
pos2X := ""
pos2Y := ""
pos3X := ""
pos3Y := ""

; 프로그램 시작 시 저장된 좌표 불러오기
LoadPositions()

; CapsLock 단독 입력 시 본래 기능 유지
CapsLock::
{
    SetCapsLockState, % !GetKeyState("CapsLock", "T")
    return
}

; CapsLock + 1: 첫 번째 위치 저장
CapsLock & 1::
{
    MouseGetPos pos1X, pos1Y
    
    ; 레지스트리에 저장
    RegWrite, REG_SZ, %RegKey%, Pos1X, %pos1X%
    RegWrite, REG_SZ, %RegKey%, Pos1Y, %pos1Y%
    
    ToolTip, ✓ 1번 위치 저장됨: X=%pos1X%`, Y=%pos1Y%
    SetTimer, RemoveToolTip, 1500
    return
}

; CapsLock + 2: 두 번째 위치 저장
CapsLock & 2::
{
    MouseGetPos pos2X, pos2Y
    
    ; 레지스트리에 저장
    RegWrite, REG_SZ, %RegKey%, Pos2X, %pos2X%
    RegWrite, REG_SZ, %RegKey%, Pos2Y, %pos2Y%
    
    ToolTip, ✓ 2번 위치 저장됨: X=%pos2X%`, Y=%pos2Y%
    SetTimer, RemoveToolTip, 1500
    return
}

; CapsLock + 3: 세 번째 위치 저장
CapsLock & 3::
{
    MouseGetPos pos3X, pos3Y
    
    ; 레지스트리에 저장
    RegWrite, REG_SZ, %RegKey%, Pos3X, %pos3X%
    RegWrite, REG_SZ, %RegKey%, Pos3Y, %pos3Y%
    
    ToolTip, ✓ 3번 위치 저장됨: X=%pos3X%`, Y=%pos3Y%
    SetTimer, RemoveToolTip, 1500
    return
}

; CapsLock + Space: 저장된 위치를 순서대로 클릭 (각 1초 간격)
CapsLock & Space::
{
    if (pos1X = "" || pos2X = "" || pos3X = "")
    {
        ToolTip, ⚠️ 3개 위치를 모두 저장해주세요!
        Sleep 2000
        ToolTip
        return
    }
    
    ; 실행 알림
    ToolTip, ▶ 자동 클릭 시작...
    Sleep 500
    
    ; 1번 위치 클릭
    Click %pos1X%, %pos1Y%
    ToolTip, ✓ 1번 클릭 완료
    Sleep 1000
    
    ; 2번 위치 클릭
    Click %pos2X%, %pos2Y%
    ToolTip, ✓ 2번 클릭 완료
    Sleep 1000
    
    ; 3번 위치 클릭
    Click %pos3X%, %pos3Y%
    ToolTip, ✓ 3번 클릭 완료
    Sleep 500
    
    ToolTip, ✓ 자동 클릭 완료!
    SetTimer, RemoveToolTip, 2000
    
    return
}

; CapsLock + R: 저장된 위치 초기화
CapsLock & r::
{
    ; 메모리 초기화
    pos1X := ""
    pos1Y := ""
    pos2X := ""
    pos2Y := ""
    pos3X := ""
    pos3Y := ""
    
    ; 레지스트리에서도 삭제
    RegDelete, %RegKey%, Pos1X
    RegDelete, %RegKey%, Pos1Y
    RegDelete, %RegKey%, Pos2X
    RegDelete, %RegKey%, Pos2Y
    RegDelete, %RegKey%, Pos3X
    RegDelete, %RegKey%, Pos3Y
    
    ToolTip, ✓ 저장된 모든 위치가 초기화되었습니다.
    SetTimer, RemoveToolTip, 2000
    return
}

; CapsLock + F: 저장된 위치 확인
CapsLock & f::
{
    info := "━━━━━━━━━━━━━━━━━━━━━━`n"
    info .= "저장된 위치 확인`n"
    info .= "━━━━━━━━━━━━━━━━━━━━━━`n`n"
    
    if (pos1X != "")
        info .= "1번: X=" . pos1X . ", Y=" . pos1Y . "`n"
    else
        info .= "1번: 미저장`n"
        
    if (pos2X != "")
        info .= "2번: X=" . pos2X . ", Y=" . pos2Y . "`n"
    else
        info .= "2번: 미저장`n"
        
    if (pos3X != "")
        info .= "3번: X=" . pos3X . ", Y=" . pos3Y . "`n"
    else
        info .= "3번: 미저장`n"
    
    info .= "`n━━━━━━━━━━━━━━━━━━━━━━`n"
    info .= "체험 기간: " . RemainingDays . "일 남음`n"
    info .= "━━━━━━━━━━━━━━━━━━━━━━"
        
    MsgBox, 64, 위치 확인, %info%
    return
}

; CapsLock + Esc: 프로그램 종료 (툴팁 2초)
CapsLock & Esc::
{
    ToolTip, ✓ CLICK_3 종료합니다...
    Sleep 2000
    ToolTip
    ExitApp
    return
}

; ToolTip 제거
RemoveToolTip:
SetTimer, RemoveToolTip, Off
ToolTip
return

; ════════════════════════════════════════════════════════════════
; 보조 함수들
; ════════════════════════════════════════════════════════════════

; 저장된 좌표 불러오기
LoadPositions()
{
    global pos1X, pos1Y, pos2X, pos2Y, pos3X, pos3Y, RegKey
    
    ; 1번 좌표
    RegRead, pos1X, %RegKey%, Pos1X
    if (ErrorLevel)
        pos1X := ""
    
    RegRead, pos1Y, %RegKey%, Pos1Y
    if (ErrorLevel)
        pos1Y := ""
    
    ; 2번 좌표
    RegRead, pos2X, %RegKey%, Pos2X
    if (ErrorLevel)
        pos2X := ""
    
    RegRead, pos2Y, %RegKey%, Pos2Y
    if (ErrorLevel)
        pos2Y := ""
    
    ; 3번 좌표
    RegRead, pos3X, %RegKey%, Pos3X
    if (ErrorLevel)
        pos3X := ""
    
    RegRead, pos3Y, %RegKey%, Pos3Y
    if (ErrorLevel)
        pos3Y := ""
}

; 하드웨어 ID 생성 함수
GetHardwareID()
{
    ; CPU 및 메인보드 정보로 고유 ID 생성
    objWMI := ComObjGet("winmgmts:{impersonationLevel=impersonate}!\\.\root\cimv2")
    
    cpuId := ""
    mbSerial := ""
    
    ; CPU ID
    colItems := objWMI.ExecQuery("SELECT ProcessorId FROM Win32_Processor")
    for item in colItems
    {
        cpuId := item.ProcessorId
        break
    }
    
    ; 메인보드 시리얼
    colItems := objWMI.ExecQuery("SELECT SerialNumber FROM Win32_BaseBoard")
    for item in colItems
    {
        mbSerial := item.SerialNumber
        break
    }
    
    ; 조합하여 해시 생성
    hwid := cpuId . mbSerial
    
    ; 간단한 해시 함수
    hash := 0
    Loop, Parse, hwid
    {
        hash := Mod((hash * 31 + Asc(A_LoopField)), 0xFFFFFFFF)
    }
    
    return Format("{:08X}", hash)
}

; 날짜 차이 계산 함수 (일 수)
DateDiff(date1, date2)
{
    y1 := SubStr(date1, 1, 4)
    m1 := SubStr(date1, 5, 2)
    d1 := SubStr(date1, 7, 2)
    
    y2 := SubStr(date2, 1, 4)
    m2 := SubStr(date2, 5, 2)
    d2 := SubStr(date2, 7, 2)
    
    ; yyyyMMdd 형식을 AutoHotkey 날짜로 변환
    date1 := y1 . m1 . d1
    date2 := y2 . m2 . d2
    
    ; 날짜 차이 계산
    EnvSub, date1, %date2%, days
    
    ; 절대값 반환
    return Abs(date1)
}

; 날짜에 일수 더하기 함수
AddDays(dateStr, days)
{
    y := SubStr(dateStr, 1, 4)
    m := SubStr(dateStr, 5, 2)
    d := SubStr(dateStr, 7, 2)
    
    baseDate := y . m . d
    baseDate += %days%, days
    
    FormatTime, result, %baseDate%, yyyyMMdd
    return result
}