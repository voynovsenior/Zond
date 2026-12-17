# AUREON ISLAND — Roblox Studio Project

AUREON is an original multiplayer open-world island experience for Roblox. The project is being migrated from the former browser prototype to **Luau + Roblox Studio**.

## Current status

This repository contains the initial Roblox project foundation:
- Rojo project mapping and clean folder architecture.
- Shared configuration for districts, vehicles, properties, premium content and item rarity.
- Server-side service skeletons for player data, economy, garages, properties, premium entitlements and treasure chests.
- Client bootstrap.

**The island, 3D assets, vehicle physics, UI, missions and playable content are not built yet.** They will be implemented in stages and tested in Roblox Studio.

## Open in Roblox Studio

Recommended workflow: Roblox Studio + Rojo.

1. Install Roblox Studio.
2. Install the Rojo command-line tool on Windows.
3. In Roblox Studio, install/enable the Rojo plugin.
4. Clone or download this repository.
5. In this folder, run `rojo serve default.project.json`.
6. In Studio, connect the Rojo plugin to the local server.
7. Save the place as an `.rbxl` file from Studio.

If you do not want to use Rojo, the Luau files can also be copied into matching Script / ModuleScript instances manually, following the tree below.

## Project tree

```
src/
  ReplicatedStorage/
    Shared/
      Config/
        GameConfig.lua
        RarityConfig.lua
        VehicleConfig.lua
        PropertyConfig.lua
  ServerScriptService/
    Bootstrap.server.lua
    Services/
      DataService.lua
      EconomyService.lua
      GarageService.lua
      PropertyService.lua
      PremiumService.lua
      ChestService.lua
  StarterPlayer/
    StarterPlayerScripts/
      ClientBootstrap.client.lua
```

## Design rules

- The core game loop and standard progression are free. Robux are reserved for clearly marked premium extras.
- Exactly three banks exist on the island: Fortun Beach Bank, Aureon Central Bank and Highland Bank.
- Every player starts with a free old pickup and a two-slot starter garage.
- Standard homes and progression vehicles are earned with in-game currency. Premium properties are three mansions and two penthouses, each with 15 vehicle slots.
- Weapon rarity colors: Uncommon = blue, Rare = green, Modified = purple, Legendary = gold. Legendary weapons are discovered in the world, not sold.
- The Highland Bank rooftop chest contains $5,000, a legendary sniper item and a clue to the hidden AUREON F-01 prototype near the abandoned mountain church.
- Fortun Beach Bank's special event features the fictional DIABLO CLASSIC display car. Aureon Central Bank's event uses a fictional puzzle and cinematic rooftop transition to a helicopter.
- All ownership, money, rewards and persistence must be validated on the server.

## Development order

1. Data and player lifecycle.
2. Character spawn, camera, mobile input and vehicle controller.
3. Test road and first vehicle.
4. Island terrain, coastline, roads and districts.
5. Property, garage, dealerships, marina and airport.
6. Economy, inventory, treasure chests and activities.
7. Map/HUD, missions, multiplayer polish and optimization.

## Safety and quality

Robbery events are fictional arcade missions with abstract puzzles and scripted transitions. They are not simulations of real-world security bypasses or criminal tactics. Keep gameplay balanced for mobile and PC, and never trust client-provided prices, ownership or reward amounts.
