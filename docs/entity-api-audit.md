# Wakawakanda Entity API Audit

Scope: all files in `prototypes/entity/` excluding loader/helper modules.

Audit method:
- Verified clone source type/name per file.
- Checked modified fields against Factorio prototype docs (2.1.12).
- Checked value-shape constraints where applicable.

## Results

- PASS: `prototypes/entity/assembling_machine_4.lua`
  - Clone source: `assembling-machine/assembling-machine-3`
  - Modified fields: `crafting_speed`, `module_slots`, `energy_usage`
  - API status: valid for `AssemblingMachinePrototype`

- PASS: `prototypes/entity/big_vibrum_rock.lua`
  - Clone source: `simple-entity/big-rock`
  - Modified fields: `max_health`
  - API status: valid inherited health field

- PASS: `prototypes/entity/hover_elevator.lua`
  - Clone source: `rail-ramp/rail-ramp`
  - Modified fields: none (clone-only)
  - API status: valid for `RailRampPrototype`

- PASS: `prototypes/entity/hover_rail_support.lua`
  - Clone source: `rail-support/rail-support`
  - Modified fields: none (clone-only)
  - API status: valid for `RailSupportPrototype`

- PASS: `prototypes/entity/hover_rail.lua`
  - Clone sources: concrete straight, curved-A/B, half-diagonal, elevated, and legacy rail prototypes
  - Modified fields: entity `name`, `localised_name`, `minable.result`, `minable.results`
  - API status: valid for the corresponding `RailPrototype` children
  - Rail planner's `rails` list and `support` reference the Wakawakanda prototypes
- PASS: `prototypes/item/logistics/hover_rail.lua`
  - Modified fields: rail planner `rails`, `support`, and `place_result`
  - API status: valid for `RailPlannerPrototype`

- PASS: `prototypes/entity/maglev_cargo_wagon.lua`
  - Clone source: `cargo-wagon/cargo-wagon`
  - Modified fields: `friction_force`, `max_speed`
  - API status: valid inherited `VehiclePrototype` + `RollingStockPrototype` fields

- PASS: `prototypes/entity/maglev_fluid_wagon.lua`
  - Clone source: `fluid-wagon/fluid-wagon`
  - Modified fields: `friction_force`, `max_speed`
  - API status: valid inherited `VehiclePrototype` + `RollingStockPrototype` fields

- PASS: `prototypes/entity/maglev_locomotive.lua`
  - Clone source: `locomotive/locomotive`
  - Modified fields: `energy_source`, `max_speed`, `max_power`, `friction_force`, `air_resistance`, `reversing_power_modifier`
  - API status: valid for `LocomotivePrototype` (void energy source is allowed)

- PASS: `prototypes/entity/maglev_train_stop.lua`
  - Clone source: `train-stop/train-stop`
  - Modified fields: none (clone-only)
  - API status: valid for `TrainStopPrototype`

- PASS: `prototypes/entity/planetary_teleporter.lua`
  - Clone source: `radar/radar`
  - Modified fields: none (clone-only)
  - API status: valid for `RadarPrototype`

- PASS: `prototypes/entity/space_teleporter_receiver.lua`
  - Clone source: `container/steel-chest`
  - Modified fields: none (clone-only)
  - API status: valid for `ContainerPrototype`

- PASS: `prototypes/entity/space_teleporter_sender.lua`
  - Clone source: `container/steel-chest`
  - Modified fields: none (clone-only)
  - API status: valid for `ContainerPrototype`

- PASS: `prototypes/entity/super_train_stop.lua`
  - Clone source: `train-stop/train-stop`
  - Modified fields: none (clone-only)
  - API status: valid for `TrainStopPrototype`

- PASS: `prototypes/entity/vibe_accumulator.lua`
  - Clone source: `accumulator/accumulator`
  - Modified fields: `energy_source.buffer_capacity`
  - API status: valid for `AccumulatorPrototype`

- PASS: `prototypes/entity/vibro_pump.lua`
  - Clone source: `mining-drill/pumpjack`
  - Modified fields: `module_slots`, `mining_speed`
  - API status: valid for `MiningDrillPrototype`

- PASS: `prototypes/entity/vibroactor.lua`
  - Clone source: `reactor/nuclear-reactor`
  - Modified fields: none (clone-only)
  - API status: valid for `ReactorPrototype`

- PASS: `prototypes/entity/vibrum_roboport.lua`
  - Clone source: `roboport/roboport`
  - Modified fields: `logistics_radius`, `construction_radius`
  - API status: valid for `RoboportPrototype`

## Outcome

- No additional API-invalid entity fields were found in `prototypes/entity/*.lua`.
- Remaining risk is runtime availability of source prototypes under specific mod combinations; with current Space Age requirement, clone sources used here are expected to exist.
