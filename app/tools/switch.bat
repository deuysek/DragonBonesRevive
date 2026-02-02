@echo off

::Set the code page to utf-8.
chcp 65001
cls

set adlUrl=%1
set runTimeUrl=%2
set metaDataUrl=%3
set rootDirectoryUrl=%4

set arg=-runtime %runTimeUrl% -nodebug %metaDataUrl% %rootDirectoryUrl%

::Run command.
%adlUrl% %arg%