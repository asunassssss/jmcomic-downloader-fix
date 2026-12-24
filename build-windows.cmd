@echo off
setlocal
pushd "%~dp0"
where cargo >nul || goto missing
where pnpm >nul || goto missing
where node >nul || goto missing
call pnpm install --frozen-lockfile || goto failed
call pnpm tauri build --no-bundle || goto failed
cargo test --manifest-path src-tauri\Cargo.toml --lib profile_fname_compatibility || goto failed
copy /Y "src-tauri\target\release\jmcomic-downloader.exe" "jmcomic-fixed.exe" || goto failed
echo Ready: jmcomic-fixed.exe
goto done
:missing
echo Install Rust MSVC, Visual Studio C++ Build Tools, Node.js and pnpm 9 first.
:failed
echo Build or test failed. Check the first error above.
pause
popd
exit /b 1
:done
pause
popd
