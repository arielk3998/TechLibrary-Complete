# PDF Hardening Baseline

Ensure every PDF we distribute resists script injection, unauthorized modification, and misuse.

## Requirements
- Follow PDF/UA + PDF/A-2b for tagged content and embedded fonts.
- Disallow JavaScript, multimedia annotations, embedded files unless explicitly approved.
- Apply digital signatures using ETSI PAdES Baseline-B or DocuSign equivalents.

## Hardening steps
1. **Normalize** with `qpdf --linearize --object-streams=generate input.pdf sanitized.pdf`.
2. **Remove active content** using `qpdf --remove-restrictions` and ExifTool `-JavaScript=`.
3. **Tag for accessibility** via Adobe Acrobat Preflight or Ghostscript `-dPDFA=2 -sProcessColorModel=DeviceRGB`.
4. **Apply signatures**
   - Use DSS or DocuSign with eIDAS-compliant certs; embed revocation info (OCSP/CRL).
5. **Encrypt when necessary**
   - AES-256 passwordless encryption (certificate-based) for internal docs; never rely on password-only protection.
6. **Validation**
   - Run veraPDF (https://verapdf.org/) to ensure PDF/A compliance.
   - Use `qpdf --check` to confirm structure integrity.

## Incident response
- If a distributed PDF fails validation downstream, revoke via DocuSign or update release notes with corrected version.
- Maintain audit log of signing certs and timestamp authorities.
