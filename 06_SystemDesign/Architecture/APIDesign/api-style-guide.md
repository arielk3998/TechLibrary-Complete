# API Style Guide

## Principles
- Use resource-oriented URIs with plural nouns; encode hierarchy via path segments, not query parameters.
- Enforce consistent casing (kebab-case for paths, snake_case for JSON keys, UpperCamelCase for gRPC messages).
- Return RFC 7807 problem details for errors with stable `type` URIs tied to docs.

## Versioning
- Support at most two major versions concurrently; encode version either in URI (`/v2`) or via media type `application/vnd.company.v2+json`.
- Provide backward-compatible additive changes whenever possible; document deprecation timelines in the changelog.

## Authentication & Authorization
- Require OAuth2/OIDC bearer tokens over TLS 1.2+; propagate identity claims downstream.
- Include `x-trace-id` and `x-user-id` headers for end-to-end tracing.

## Pagination & Filtering
- Use cursor-based pagination for mutable datasets; include `next` and `prev` cursors.
- Accept filter operators via RSQL-like syntax or explicit params; validate server-side to avoid injection.

## Tooling & Governance
- Store OpenAPI specs next to code; run spectral/linters in CI.
- Publish docs through Stoplight/Redoc and gate merges on successful contract tests.
