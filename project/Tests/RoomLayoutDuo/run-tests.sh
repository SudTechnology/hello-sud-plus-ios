#!/bin/zsh
set -euo pipefail
fixtures=${0:A:h}
repo_root=${1:-}
test_udid=${2:-${SUD_TEST_UDID:-}}
ruby_path=${SUD_RUBY:-ruby}
if [[ -z "$repo_root" || -z "$test_udid" ]]; then
  print -u2 'Usage: SUD_RUBY=ruby run-tests.sh REPOSITORY_ROOT SIMULATOR_UDID'
  exit 2
fi
validation_root=${SUD_ROOM_LAYOUT_TEST_WORK_ROOT:-$(mktemp -d /private/tmp/sud-plus-room-layout.XXXXXX)}
mkdir -p "$validation_root"
"$ruby_path" "$fixtures/make-project.rb" "$repo_root" "$validation_root"
run_root=$(mktemp -d "$validation_root/run.XXXXXX")
xcrun simctl list devices -j > "$run_root/devices-before.json"
initial_state=$(python3 - "$run_root/devices-before.json" "$test_udid" <<'PY'
import json,sys
found=[d for devices in json.load(open(sys.argv[1]))['devices'].values() for d in devices if d['udid']==sys.argv[2]]
assert len(found)==1,'Specified simulator not found'
assert found[0].get('isAvailable',False),'Specified simulator is unavailable'
print(found[0]['state'])
PY
)
started_here=0
cleanup() {
  local run_status=$?
  if (( started_here )); then xcrun simctl shutdown "$test_udid"; fi
  xcrun simctl list devices -j > "$run_root/devices-after.json"
  return "$run_status"
}
trap cleanup EXIT
if [[ "$initial_state" == Shutdown ]]; then
  xcrun simctl boot "$test_udid"
  started_here=1
elif [[ "$initial_state" != Booted ]]; then
  print -u2 "Simulator is in transitional state: $initial_state"
  exit 2
fi
print "Run directory: $run_root"
xcodebuild test \
  -project "$validation_root/RoomLayoutValidation.xcodeproj" \
  -scheme RoomLayoutDuoTests \
  -configuration Debug \
  -destination "platform=iOS Simulator,id=$test_udid" \
  -parallel-testing-enabled NO \
  -derivedDataPath "$validation_root/DerivedData" \
  -resultBundlePath "$run_root/RoomLayoutTests.xcresult" \
  CODE_SIGNING_ALLOWED=NO > "$run_root/test.log" 2>&1 || {
    tail -35 "$run_root/test.log"
    exit 1
  }
python3 - "$run_root/test.log" <<'PY'
import sys
from pathlib import Path
log=Path(sys.argv[1]).read_text()
for line in log.splitlines():
 if "Test Case '" in line and ('passed' in line or 'failed' in line) or 'Executed ' in line or '** TEST ' in line:
  print(line)
assert '** TEST SUCCEEDED **' in log
PY
