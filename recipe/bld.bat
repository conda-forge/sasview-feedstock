@echo on

:: The GitHub archive has no git metadata for hatch-vcs to read the version from
set "SETUPTOOLS_SCM_PRETEND_VERSION=%PKG_VERSION%"

:: The hatch build hooks generate the Qt UI modules and the bundled HTML docs
%PYTHON% -m pip install . -vv --no-deps --no-build-isolation
if errorlevel 1 exit 1
