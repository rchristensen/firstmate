#!/usr/bin/env bash
unset FM_SUPERVISOR_TARGET FM_SUPERVISOR_BACKEND TMUX TMUX_PANE HERDR_ENV HERDR_PANE_ID
{
  echo "markers: HC_TERMINAL_ID=$HC_TERMINAL_ID HC_SESSION=$HC_SESSION"
  echo '--- quiet enter'; FM_AFK_MODE=quiet bin/fm-afk-launch.sh enter; echo "exit=$?"
  echo '--- quiet start-native'; FM_AFK_MODE=quiet bin/fm-afk-launch.sh start-native; echo "exit=$?"
} > /tmp/fm-hcdrive.xq3nvg/launch-claude.log 2>&1
FM_AFK_MODE=quiet FM_DAEMON_PRIMARY_HARNESS=claude FM_ESCALATE_BATCH_SECS=0 FM_HOUSEKEEPING_TICK=1 FM_POLL=1 FM_SIGNAL_GRACE=1 \
  FM_HEARTBEAT=999999 FM_CHECK_INTERVAL=999999 FM_STALE_ESCALATE_SECS=999999 FM_INJECT_FAIL_SLEEP=3 \
  nohup bin/fm-afk-start.sh > /tmp/fm-hcdrive.xq3nvg/daemon.out 2>&1 &
echo $! > /tmp/fm-hcdrive.xq3nvg/daemon.pid
CLAUDE_CODE_ENABLE_PROMPT_SUGGESTION=false exec claude --model sonnet --permission-mode plan
