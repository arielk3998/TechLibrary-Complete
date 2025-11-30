# Bit Rot Detection Plan

Detect silent corruption across warm and cold storage tiers.

## Controls
- **Checksums everywhere**: Store SHA256 for every object; keep manifests in separate bucket.
- **Scheduled scrubbing**: Run monthly verification jobs (AWS S3 Inventory + Lambda) that recompute hashes and compare to manifests.
- **Erasure coding**: Enable S3 Object Lock + Glacier vault lock, or use on-prem Ceph with scrubbing enabled.

## Workflow
1. Generate inventory of target objects.
2. Launch parallel checksum jobs (AWS Batch, GKE) to download and hash each object.
3. Compare to canonical manifest; log results in BigQuery table `media_checksum_audit`.
4. Auto-create incidents if mismatches exceed thresholds (e.g., >1 object per million per run).
5. For Glacier tiers, sample 1% quarterly via expedited retrieval, verify, then re-freeze.

## Alerting
- PagerDuty when mismatch count >0.
- Weekly report summarizing scanned bytes, failures, and remediation status.

## Remediation
- Restore from replica; if both copies corrupted, escalate to Records + Security.
- Recompute manifest once fix applied.

References
- Amazon S3 Integrity Controls: https://docs.aws.amazon.com/AmazonS3/latest/userguide/DataDurability.html
- Google Cloud Storage Object Checksums: https://cloud.google.com/storage/docs/hashes-etags
- LOCKSS "Lots of Copies Keep Stuff Safe" principles: https://www.lockss.org/
