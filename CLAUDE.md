# lex-cognitive-mycelium

**Level 3 Leaf Documentation**
- **Parent**: `/Users/miverso2/rubymine/legion/extensions-agentic/CLAUDE.md`

## Purpose

Fungal mycelium network metaphor for distributed knowledge. Nodes (knowledge clusters, insight nodes, memory nodes, etc.) are connected by hyphae (connections with nutrient types and strength states). Nutrients transfer through hyphae at an efficiency rate. When a node accumulates sufficient nutrients it becomes ready to fruit, producing a fruiting body (insight, breakthrough, synthesis, etc.). Models how knowledge fragments strengthen through use, dormant connections exist, and concentrated knowledge produces emergent insights.

## Gem Info

- **Gem name**: `lex-cognitive-mycelium`
- **Module**: `Legion::Extensions::CognitiveMycelium`
- **Version**: `0.1.0`
- **Ruby**: `>= 3.4`
- **License**: MIT

## File Structure

```
lib/legion/extensions/cognitive_mycelium/
  version.rb
  client.rb
  helpers/
    constants.rb
    mycelial_node.rb
    hypha.rb
  runners/
    cognitive_mycelium.rb
```

## Key Constants

| Constant | Value | Purpose |
|---|---|---|
| `MAX_NODES` | `200` | Per-engine node capacity |
| `MAX_HYPHAE` | `500` | Per-engine hypha capacity |
| `MAX_FRUITING_BODIES` | `100` | Fruiting body ring buffer size |
| `NUTRIENT_DECAY` | `0.03` | Per-cycle node nutrient decay |
| `TRANSFER_EFFICIENCY` | `0.8` | Fraction of nutrients that transfer through a hypha |
| `FRUITING_THRESHOLD` | `0.7` | Nutrient level at which a node can fruit |
| `NODE_TYPES` | `%i[knowledge_cluster insight_node memory_node skill_node pattern_node creative_node]` | Valid types |
| `NUTRIENT_TYPES` | `%i[information energy pattern association context emotion]` | Valid nutrient categories |
| `HYPHA_STATES` | `%i[growing mature dormant decaying]` | Hypha lifecycle states |
| `FRUITING_TYPES` | `%i[insight breakthrough synthesis connection revelation]` | Fruiting body types |
| `NETWORK_HEALTH_LABELS` | range hash | Network health classification |

## Helpers

### `Helpers::MycelialNode`
Individual network node. Has `id`, `label`, `node_type`, `domain`, `nutrient_level`, `connections` (hypha IDs), and `fruiting_bodies` (array).

- `absorb!(amount, nutrient_type:)` — increases nutrient level (clamped to 1.0)
- `deplete!(amount)` — decreases nutrient level (floor 0)
- `fruiting_ready?` — `nutrient_level >= FRUITING_THRESHOLD`
- `starving?` — `nutrient_level <= 0.1`

### `Helpers::Hypha`
Connection between two nodes. Has `id`, `from_node_id`, `to_node_id`, `nutrient_type`, `strength`, and `state`.

- `reinforce!(amount)` — increases strength; transitions to `:mature` when >= 0.6
- `decay!(amount)` — decreases strength; transitions to `:dormant` when < 0.4, `:decaying` when < 0.2
- `transfer_capacity` — `strength * TRANSFER_EFFICIENCY` (actual nutrients transferred)
- `active?` — state is `:growing` or `:mature`

### Engine (inline in runner/client)
- `create_node(label:, node_type:, domain:)` → node
- `connect(from_id:, to_id:, nutrient_type:)` → hypha
- `transfer_nutrients(hypha_id:, amount:)` → transfer result
- `fruit(node_id:, fruiting_type:)` → fruiting body or `:not_ready`
- Network health calculations

## Runners

Module: `Runners::CognitiveMycelium`

| Runner Method | Description |
|---|---|
| `create_node(label:, node_type:, domain:)` | Register a new node |
| `connect(from_id:, to_id:, nutrient_type:)` | Create a hypha between nodes |
| `transfer_nutrients(hypha_id:, amount:)` | Transfer nutrients through a hypha |
| `fruit(node_id:, fruiting_type:)` | Produce a fruiting body from a ready node |
| `network_status` | Full network health report |

All runners return `{success: true/false, ...}` hashes.

## Integration Points

- `lex-memory`: mycelial nodes parallel memory traces; hyphae parallel Hebbian links
- `lex-dream` `association_walk` phase: walk the mycelium network to find nutrient-rich clusters
- Fruiting bodies (insights) can be injected into `lex-memory` as high-confidence semantic traces
- Nutrient transfer models information propagation through `lex-mesh` between agents
- `TRANSFER_EFFICIENCY = 0.8` means each hop loses 20% — models signal degradation across hops

## Development Notes

- `Client` instantiates the engine (memoized as `@default_engine`)
- Hypha state transitions are: `growing` → `mature` (reinforce to >= 0.6) → `dormant` (decay < 0.4) → `decaying` (decay < 0.2)
- `fruit` requires `fruiting_ready?` to return true; otherwise returns `{success: false, error: :not_ready}`
- `MAX_FRUITING_BODIES = 100` is a ring buffer — oldest fruiting bodies are dropped when full
- `NUTRIENT_DECAY = 0.03` per cycle means a fully charged node (1.0) reaches `FRUITING_THRESHOLD` (0.7) floor in ~10 cycles without reinforcement
