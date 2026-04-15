@echo off
chcp 65001 > nul
cls

echo ========================================
echo Obsidian과 Gemma 4 연동 시스템
echo ========================================
echo.
echo 현재 디렉토리: %cd%
echo.
echo Python 스크립트를 실행합니다...
echo.

python obsidian_gemma_sync.py

if %errorlevel% equ 0 (
    echo.
    echo ========================================
    echo 성공! 다음 파일을 확인하세요:
    echo - gemma_system_prompt.txt
    echo - obsidian_gemma_sync_info.json
    echo ========================================
    echo.
    echo 다음 단계:
    echo 1. gemma_system_prompt.txt 를 열기
    echo 2. 내용을 모두 복사
    echo 3. Open WebUI 접속
    echo 4. 설정 > Admin Settings > Models > System Prompt
    echo 5. 붙여넣기 > 저장
    echo.
    pause
) else (
    echo.
    echo ========================================
    echo 오류 발생!
    echo ========================================
    echo.
    echo 확인 사항:
    echo - Python이 설치되어 있나요?
    echo - Obsidian 폴더 경로가 맞나요?
    echo - D:\Obsidian\Obsidian\MoneyGrandpa 가 있나요?
    echo.
    pause
)
