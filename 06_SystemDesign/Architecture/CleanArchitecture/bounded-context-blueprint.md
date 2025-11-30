# Bounded Context Blueprint

## Steps
1. **Identify domains**: gather capabilities, ubiquitous language, and data ownership boundaries.
2. **Context map**: draw relationships (Partnership, Shared Kernel, Customer/Supplier) per DDD patterns.
3. **Contract definition**: specify APIs/events connecting contexts; include SLAs and ownership.
4. **Implementation guidance**: align code structure (modules, packages) with the context; enforce dependency rules via static analysis.

## Governance
- Maintain context catalog with steward names and escalation contacts.
- Review contexts quarterly to reflect org changes or new products.

## Anti-patterns
- Stovepipes duplicating logic due to missing shared kernel agreements.
- Transactional boundaries spanning multiple contexts.

## Tooling
- Use ContextMapper or Structurizr DSL to store diagrams under version control.
- Add ArchUnit / ESLint/depcruise rules to block cross-context imports.
