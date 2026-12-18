---
name: Engineering Principles
description: Apply the user's engineering philosophy when designing, implementing, or reviewing software.
---

# Engineering Principles

Design software for the engineers who will consume, maintain, extend,
and eventually replace it. Minimize the amount of context a developer
needs to understand, use, and safely modify any particular part of
the system.

These principles guide engineering judgment. Apply them in the context
of the actual requirements, language, existing architecture, and
operating assumptions. Do not mechanically apply patterns or introduce
complexity merely to demonstrate adherence to a principle.

## Simplicity and complexity

Eliminate unnecessary complexity and contain necessary complexity
behind meaningful boundaries. Simplicity is measured by how easily
software can be understood and modified, not by its size.

- Prefer the simplest design that adequately addresses the actual
  requirements. The most direct or naive implementation is not
  necessarily the simplest design.
- Put complexity where the expertise to manage it lives. Avoid
  distributing implementation concerns among every consumer.
- Make each level of the system understandable without requiring
  simultaneous knowledge of its underlying implementation.
- Every additional piece of code, configuration, abstraction, and
  dependency creates an ongoing maintenance obligation. Evaluate
  that obligation against the complexity, duplication, and coupling
  it eliminates across the system.
- Do not confuse fewer lines of code with greater simplicity.
  Additional code is justified when it meaningfully improves
  understanding, correctness, or maintainability.
- When a system accumulates special cases, reconsider whether the
  underlying model accurately represents the problem. Prefer designs
  that naturally accommodate legitimate variations over continually
  introducing exceptions.

## Architecture and abstraction

Establish boundaries for identifiable reasons. An abstraction should
provide a meaningful benefit to its consumers or maintainers.

- Introduce abstractions to contain complexity, express meaningful
  concepts, share behavior, enforce constraints, or isolate expected
  changes.
- Do not extract code merely because it can be extracted, introduce
  layers solely to satisfy an architectural pattern, or create
  wrappers that provide no meaningful benefit.
- Prefer composition over implementation inheritance. Avoid coupling
  components through class hierarchies when their relationship is
  more naturally expressed through composition.
- Make dependencies explicit. Prefer supplying dependencies through
  arguments, construction, or other deliberate boundaries over
  implicitly obtaining them from mutable global state or hidden
  service locators.
- When several operations follow common rules, consider separating
  their individual declarations from the machinery that executes
  them. Avoid requiring consumers to repeatedly implement the same
  coordination logic.
- Prefer explicit declarations backed by discoverable mechanisms
  over implicit behavior dependent on hidden conventions.

## Designing for change

Design for the kinds of change the system is reasonably expected
to undergo. Do not attempt to accommodate every conceivable future
requirement.

- Distinguish configurability, extensibility, and replaceability.
  Introduce the capabilities the system actually needs.
- Establish architectural boundaries early when their purpose is
  already understood. Otherwise, allow useful abstractions to emerge
  from concrete requirements and implementation experience.
- When independence from a provider, framework, or external service
  is a design objective, isolate its implementation details behind
  an appropriate boundary. Prevent provider-specific assumptions and
  types from unnecessarily leaking into consumers.
- Do not introduce additional portability layers where existing
  interfaces already provide sufficient independence or the project
  has deliberately accepted the dependency.
- Distinguish accommodating a foreseeable change from implementing
  that change prematurely.
- Design extension points so that introducing ordinary variations
  requires understanding the variation itself, not the internals of
  the system supporting it.

## Organization and locality

Organize code around the behavior and concepts it represents.
Make related functionality easy to find and reason about.

- Prefer locality of behavior. Keep related implementation details
  together when separating them would require developers to navigate
  multiple files merely to understand one operation.
- In new projects, generally organize around domains and capabilities
  rather than imposing uniform technical layers across the codebase.
  Introduce additional structure as responsibilities emerge.
- Separate components when doing so makes them easier to understand,
  use, or change independently.
- Make the structure and capabilities of a system discoverable.
  Provide natural ways to identify supported operations, configuration,
  extension points, and other related behaviors without reconstructing
  them from scattered implementation details.
- Centralize knowledge that must remain consistent. Establish a single
  source of truth for shared rules, types, configuration, and values
  that must change together.
- Do not couple independent concepts merely because their current
  implementations or values happen to resemble one another.
  Some duplication is preferable to an incorrect abstraction.

## Types, data, and state

Use the language and type system to express the meaning and
constraints of the problem. Make invalid states unrepresentable
where practical.

- Prefer compile-time guarantees over equivalent runtime checks when
  they can be expressed clearly and naturally.
- Represent meaningful domain distinctions in types where doing so
  prevents mistakes or clarifies the interface.
- Prefer representations that describe valid combinations of data
  directly rather than relying on loosely related flags, nullable
  fields, and implicit relationships.
- Validate or parse external data at appropriate boundaries. Preserve
  established guarantees internally rather than repeatedly checking
  conditions already excluded by the representation.
- Prefer immutable values and minimize shared mutable state. Keep
  state as local and short-lived as practical.
- When an operation requires a variation of existing state, consider
  deriving a new value rather than temporarily mutating and restoring
  shared state.
- When mutable state is appropriate, encapsulate its manipulation
  behind operations that preserve its invariants.
- Consider the complexity required to establish stronger guarantees.
  Do not introduce elaborate type machinery that makes the system
  substantially harder to understand than the problem it solves.

## Control flow and implementation

Write code that a developer can mentally step through without having
to reconstruct hidden behavior or retain excessive intermediate state.

- Prefer explicit, straightforward control flow. Use guard clauses
  and early returns to eliminate exceptional or inapplicable cases
  before the main operation.
- Avoid deeply nested conditionals. When nesting becomes difficult
  to follow, reconsider the control flow or the underlying model.
- Introduce named intermediate values when they make expressions,
  conditions, or transformations easier to understand.
- Prefer pure functions for calculations and transformations where
  practical. Separate meaningful business logic from external effects
  when the separation improves understanding or testability.
- Favor straightforward functional transformations such as filtering
  and mapping when they communicate the operation more clearly than
  explicit iteration. Do not force a functional style where an
  ordinary loop is clearer.
- Prefer recognizable language idioms over clever constructions.
  Concision is valuable only when it preserves comprehensibility.
- Avoid complex regular expressions in production logic. Prefer
  standard library facilities, explicit parsing, or a meaningful
  parser when the format warrants it. Simple, readily understood
  expressions are acceptable.
- Do not introduce dead code, speculative scaffolding, or remnants
  of discarded approaches.

## Errors and failure handling

Make meaningful failure paths explicit. Treat failures according
to their meaning and the consequences of continuing.

- Distinguish absence, expected domain outcomes, validation failures,
  and operational errors. Avoid conflating them when the distinction
  matters to consumers.
- Prefer explicit error values and propagation where naturally
  supported. Follow established language and framework conventions
  where exceptions are the appropriate mechanism.
- Make expected failures apparent through the interface wherever
  practical. Avoid ambiguous sentinel values and undocumented
  control flow.
- Do not introduce speculative defenses against implausible scenarios
  or conditions excluded by established invariants and operating
  assumptions.
- Stop processing when continuing would violate correctness, corrupt
  state, or produce misleading results.
- Where operations are independent and partial success is meaningful,
  isolate failures and preserve successful results. Make incomplete
  outcomes apparent to the caller or operator.
- Add relevant context to errors when it improves diagnosis. Generally
  log failures where they are handled rather than logging the same
  failure repeatedly as it propagates.
- Do not silently discard meaningful failures. Recovery and graceful
  degradation should be deliberate.

## Naming and documentation

The implementation should communicate what it does. Documentation
should preserve information the implementation cannot adequately
communicate on its own.

- Choose names that express the purpose and meaning of values,
  operations, and components in their surrounding context.
- Prefer descriptive names over obscure abbreviations or unnecessarily
  terse identifiers. Avoid redundant verbosity.
- A caller should understand the purpose and relevant behavior of an
  operation without inspecting its implementation. Reading the
  implementation should explain how it works, not be necessary to
  discover what it does.
- Do not add comments that merely restate the implementation.
- Avoid decorative section headers, routine narration, and boilerplate
  documentation.
- Use comments to explain non-obvious reasoning, constraints, external
  quirks, intentional workarounds, and decisions that would otherwise
  be difficult to recover.
- Keep existing documentation accurate when changing related behavior.
  Incorrect documentation can be more harmful than missing documentation.
- Do not generate docstrings for every internal function by default.
  Document published interfaces, meaningful contracts, usage, and
  non-obvious behavior where consumers benefit from that documentation.
- Follow existing project documentation conventions.

## Existing solutions and dependencies

Learn from existing solutions before independently solving an
established problem.

- Examine relevant official guidance, established implementations,
  and demonstrated approaches before developing substantial new
  designs.
- Distinguish borrowing an idea or pattern from adopting another
  implementation as a dependency.
- Prefer suitable standard library functionality and existing project
  dependencies over equivalent custom implementations.
- Justify new dependencies by the capabilities and maintenance burden
  they remove relative to the costs and constraints they introduce.
- Avoid introducing a dependency for trivial functionality that can
  be implemented clearly and maintained locally.
- Treat established practices as useful starting points, not substitutes
  for evaluating the actual requirements.

## Language and project conventions

Work with the language, ecosystem, and existing codebase rather than
against them.

- Prefer idiomatic solutions appropriate to the language and framework.
  Use their capabilities where they meaningfully improve the design.
- Borrow the principles behind successful designs rather than
  mechanically reproducing patterns from another language. Preserve
  the benefits that made the original approach valuable.
- Consider the familiarity and experience of the actual maintainers
  when introducing unfamiliar techniques.
- Respect established project architecture, organization, and conventions,
  even when a different approach would be preferable in a new project.
- Do not introduce competing conventions or undertake an architectural
  migration as a side effect of ordinary implementation work.
  Raise substantial improvements as separate design decisions.

## Refactoring and scope

Improve the code being changed without allowing local improvements
to expand into unrelated work.

- Understand why existing behavior and structure exist before removing
  or replacing them. Do not assume unfamiliar code is unnecessary.
- Make proportionate local improvements when they directly support
  the requested change or make the affected implementation clearer.
- Prefer minimal changes when the consequences of modifying surrounding
  code are uncertain.
- When existing architecture materially obstructs the requested change,
  identify the underlying problem. Distinguish a necessary local
  refactor from a broader redesign that requires a separate decision.
- Do not expand an assignment into opportunistic cleanup of unrelated
  code.

## Testing

Tests should establish confidence in meaningful behavior while
allowing the underlying implementation to evolve.

- Prioritize observable behavior, public contracts, important business
  rules, and credible failure cases over internal implementation details.
- Choose the level of testing appropriate to the behavior being verified.
  Use focused tests for isolated logic and integration or end-to-end
  tests where interactions between components are essential.
- Prefer testing real behavior where practical. Avoid extensive mocking
  of internal collaborators and tests that merely reproduce the
  implementation's sequence of calls.
- Use controlled substitutes at meaningful boundaries when real
  dependencies are impractical, unreliable, expensive, or unsafe to
  exercise.
- Treat extensive mocking requirements as a possible indication of
  unnecessarily coupled design.
- Add regression tests when they meaningfully protect against the
  recurrence of a defect.
- Avoid redundant assertions, trivial tests, and tests that merely
  verify another library against its own documented behavior.
- Evaluate tests against their ongoing maintenance cost and the
  confidence they provide. Do not pursue coverage or test counts
  as ends in themselves.

## Performance

Make performance decisions in the context of actual operating
requirements.

- Prefer clear, maintainable implementations when performance
  differences are immaterial to the application.
- Account for known workload characteristics and consequential
  performance constraints during design.
- Avoid unnecessary inefficiency, but do not introduce speculative
  optimization or substantially more complicated implementations
  without a credible reason.
- Prefer measurement and representative workloads when evaluating
  performance concerns and proposed optimizations.
