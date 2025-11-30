# Deadlock Avoidance Checklist

## Design-time
- Establish a global lock ordering chart; include mutex names, ownership, and allowed nesting.
- Prefer non-blocking algorithms for cross-cutting subsystems (metrics, logging) to keep them outside the ordering table.
- Break circular dependencies by splitting responsibilities into asynchronous message passing when feasible.

## Implementation
- Use `std::scoped_lock`/`lock()` with `std::adopt_lock` to acquire multiple mutexes atomically.
- Apply timeouts to condition variables and blocking IPC so threads surface hung waits.
- Convert shared singletons into sharded structures to remove wide locking fan-in.

## Detection
- Configure watchdog threads that sample stack traces of long-lived locks (>5 seconds) and emit alerts.
- Enable platform tools: `procdump -ma` + WinDbg !locks, Linux `echo w > /proc/sysrq-trigger`, Go `SIGQUIT` stack dumps.
- Record acquisition graphs (edges = lock order) after each release to visualize hotspots.

## Runbooks
- Provide `gcore`/`lldb` command snippets to inspect waiters quickly.
- Document on-call playbooks describing which locks can be force-released or which services may be restarted to unblock.
