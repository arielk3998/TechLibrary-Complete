# Function Calling Implementation Guide

**Source of truth:** https://platform.openai.com/docs/guides/function-calling

## Objectives
- Capture user intent as structured arguments for deterministic tool calls.
- Keep prompts concise while exposing the schema to the model.
- Prevent tool abuse by validating and rate limiting downstream invocations.

## Checklist
1. Model schema:
   - Define functions with JSONSchema-like parameters.
   - Include descriptions for every field; prefer enums for constrained inputs.
2. Request formatting:
   - Provide the system prompt, user message, and relevant context (docs, state).
   - List *only* the allowed functions for this turn.
3. Response handling:
   - Parse `tool_calls` payload; never eval generated code.
   - Validate arguments against your own schema before executing tools.
4. Auditing:
   - Log prompt, tool invocation, duration, and result.
   - Implement retries/backoff when the model sends incomplete args.

## Tips
- Use deterministic temperature (<=0.2) for critical automations.
- Chain-of-thought stays internal; return only structured tool output to the user.
