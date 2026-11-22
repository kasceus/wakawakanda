# Factorio Entity Prototype Reference (Local)

Purpose: local, repo-stored checklist for validating prototype edits in `prototypes/entity/*.lua` without re-browsing docs every pass.

Baseline used for this reference:
- Factorio prototype docs version: 2.1.12
- API root: https://lua-api.factorio.com/latest/index-prototype.html

## Common clone-helper checks

For files using `helpers.clone_entity(type, source_name, new_name, icon, minable_result)`:
- `type` must be a valid `data.raw` prototype table key.
- `source_name` must exist in that table for the active mod set.
- `new_name` must be unique.
- `icon`/`icon_size` are valid inherited `EntityPrototype` fields.
- `minable.result` must reference an existing item prototype.

## Entity types used in Wakawakanda and key properties we modify

### AssemblingMachinePrototype
Doc: https://lua-api.factorio.com/latest/prototypes/AssemblingMachinePrototype.html
- `crafting_speed`: valid (`double`)
- `module_slots`: valid (`ItemStackIndex`)
- `energy_usage`: valid (`Energy`), must be > 0

### SimpleEntityPrototype
Doc: https://lua-api.factorio.com/latest/prototypes/SimpleEntityPrototype.html
- `max_health`: valid inherited health property (`float`)

### RailRampPrototype
Doc: https://lua-api.factorio.com/latest/prototypes/RailRampPrototype.html
- No custom fields modified in this repo; clone-only pattern is valid.

### RailSupportPrototype
Doc: https://lua-api.factorio.com/latest/prototypes/RailSupportPrototype.html
- No custom fields modified in this repo; clone-only pattern is valid.

### RailPrototype
Docs:
- https://lua-api.factorio.com/latest/prototypes/RailPrototype.html
- https://lua-api.factorio.com/latest/prototypes/RailPlannerPrototype.html

- The rail planner's `rails` array must name the rail entities that it places; retaining the base array makes a custom rail planner place base-game rails.
- Wakawakanda clones the concrete straight, curved-A/B, half-diagonal, elevated, and legacy rail prototypes when available.
- The planner's `rail-ramp` entry maps to the cloned `wakawakanda-hover-elevator`.
- The planner's `place_result` points to the custom straight rail for direct placement.
- Each cloned rail is minable into `wakawakanda-hover-rail`; `minable.results` is cleared so the inherited base-game result cannot override it.
- The cloned planner's `support` field points to `wakawakanda-hover-rail-support`.

### CargoWagonPrototype
Doc: https://lua-api.factorio.com/latest/prototypes/CargoWagonPrototype.html
- `friction_force`: valid inherited `VehiclePrototype` property (`double`), must be positive
- `max_speed`: valid inherited `RollingStockPrototype` property (`double`)

### FluidWagonPrototype
Doc: https://lua-api.factorio.com/latest/prototypes/FluidWagonPrototype.html
- `friction_force`: valid inherited `VehiclePrototype` property (`double`), must be positive
- `max_speed`: valid inherited `RollingStockPrototype` property (`double`)

### LocomotivePrototype
Doc: https://lua-api.factorio.com/latest/prototypes/LocomotivePrototype.html
- `energy_source`: valid, allowed union includes `VoidEnergySource`
- `max_speed`: valid inherited `RollingStockPrototype` property
- `max_power`: valid `Energy`
- `friction_force`: valid inherited `VehiclePrototype` property, must be positive
- `air_resistance`: valid inherited `RollingStockPrototype` property
- `reversing_power_modifier`: valid `double`

### TrainStopPrototype
Doc: https://lua-api.factorio.com/latest/prototypes/TrainStopPrototype.html
- No custom fields modified in this repo; clone-only pattern is valid.

### RadarPrototype
Doc: https://lua-api.factorio.com/latest/prototypes/RadarPrototype.html
- No custom fields modified in this repo; clone-only pattern is valid.

### ContainerPrototype
Doc: https://lua-api.factorio.com/latest/prototypes/ContainerPrototype.html
- No custom fields modified in this repo; clone-only pattern is valid.

### AccumulatorPrototype
Doc: https://lua-api.factorio.com/latest/prototypes/AccumulatorPrototype.html
- `energy_source.buffer_capacity`: valid nested `ElectricEnergySource` field

### MiningDrillPrototype
Doc: https://lua-api.factorio.com/latest/prototypes/MiningDrillPrototype.html
- `module_slots`: valid (`ItemStackIndex`)
- `mining_speed`: valid (`double`)

### ReactorPrototype
Doc: https://lua-api.factorio.com/latest/prototypes/ReactorPrototype.html
- No custom fields modified in this repo; clone-only pattern is valid.

### RoboportPrototype
Doc: https://lua-api.factorio.com/latest/prototypes/RoboportPrototype.html
- `logistics_radius`: valid (`float`), cannot be negative
- `construction_radius`: valid (`float`), cannot be negative

## Constraint quick-check used by this repo

- All `Energy` strings must be positive values with valid suffixes (W, kW, MW, J, kJ, MJ, etc.).
- `friction_force` values must be > 0.
- Radius values (`logistics_radius`, `construction_radius`) must be >= 0.
- Module slot values should be non-negative integers.
- Rolling stock speed/power edits should remain physically plausible for gameplay, but this is balance, not API validity.

## Known compatibility notes (Factorio 2.x)

- Rail item prototypes are under `data.raw["rail-planner"]`, not `data.raw["rail"]`.
- Rail entity prototypes use concrete type names (for example `straight-rail` and `curved-rail-a`); there is no generic `rail` entity type to clone.
