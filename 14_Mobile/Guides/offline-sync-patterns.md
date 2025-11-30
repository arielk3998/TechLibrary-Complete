# Offline Sync Patterns

**Source of truth:** https://developer.android.com/training/offline and https://developer.apple.com/videos/play/wwdc2022/10096/

## Architectural options
- **Cache-then-network:** Show cached content immediately, refresh in background.
- **Write-behind queue:** Persist mutations locally, replay when connectivity returns.
- **Conflict-free data types:** Use CRDTs or server timestamps for collaborative edits.

## Implementation checklist
1. Detect connectivity with OS APIs and expose status to UI components.
2. Use transactional local storage (Room/Realm/Core Data) with schema migrations.
3. Encrypt sensitive cache data at rest.
4. Batch sync operations, include idempotency keys, and limit retries.
5. Instrument metrics: queue depth, retry count, conflict rate.

## Testing tips
- Simulate airplane mode / network link conditioner scenarios.
- Validate corruption recovery by clearing caches mid-sync.
- Run load tests on replay endpoints to ensure server throttling doesn’t drop updates.
