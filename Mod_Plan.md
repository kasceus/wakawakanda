# Wakawakanda mod
The purpose of this mod is to add a new planet to the space age game. This requires the space age mod and at least version 2.1.
This new planet will need to have a planetary image for use with the space-age viewer as seen from a platform. 
This will be placed on the space map by vulcanus.  this will essentially be a twin planet/moon of vulcanus.  The player can't go to wakawakanda without first unlocking the foundry - ensuring that players will have visited vulcanus first.

## Setting:
The new planet is a dark and mysterious planet that has a seemingly large abandoned factory and mine. When the player lands on the planet, they land at an existing cargo bay.
The cargo bay is surrounded by various vibrum-enhanced factories (a new level 4 factory). There is a series of railways that seemingly go nowhere - just short tracks from the cargo bay to a train station surrounded by what look like batteries. (side note, i need to find a way to make all the landing items area as not mineable and cannot be taken from the original part until the player gains the technology tree to use the thing). There are many familiar looking things that are slightly off from what the player has access to via their own technologies.  These are new automation, chemical processing, and manufacturing facilities that are all vibrum enhanced. The planet has a faint blue glow at night and is darker with a purple hue during the day. The planet has some plants, rocks, etc.  The real fun beings once the player extracts a bit of vibrum from a patch using their minig equipment.  That will open the first tech tree for the mod.


The name of this new planet is Wakawakanda. The planet comes with a new resource called Vibrum. Possibly add in a farmable plant to make power pellets for a new type of science bottle.

## New Dynamics

### Vibes
Much like pollution, vibes attract enemies and cause more to spawn and get stronger the more vibes there are.
All vibrum based technology emits vibes.  Cleaner Vibrum tech methods can be researched that reduce how many vibes are produced by things.  (maybe add in a vibes suppression module that can cut down vibes on certain things. Also, higher quality things emit fewer vibes - if the quality module mod is enabled. )  

## New Items:
This mod adds quite a lot to the game in terms of new content and overhauls.

### Logistics:
#### Hover Rail
    This is the vibrum enhanced rail that is what the maglev operates on. The hover rail also operates as a sort of electric transport system sicne the whole thing requires electricity to operate.
##### Recipe
    * 1 rail
    * 50 copper wire
    * 5 Refined Vibrum
    product = 1 hover rail
##### Properties
    * stack size: 50
    * Rocket capacity: 25
    * mining time: 3
    * produced by Assembly machine 4
    * Vibe production: 1/m

##### Notes:
    - If any end of the rail is not connected to a substation, then the whole rail loses power.
    - If a tram is running on an elevated rail, then it falls off the tracks and is destroyed.  
    - If a tram is on ground-level railing, then it drops to the ground and damages the cars and tracks that it slides along until coming to a halt. 

#### Hover Elevator
    - This is what allows maglevs to move from elevated to ground level. (Equivilent to the rail ramp)
##### Recipe
    * 1 rail ramp
    * 50 copper wire
    * 25 refined vibrum
    product = 1 Hover Elevator
##### Properties
    * manufacture time: 1 s
    * stack size: 25
    * rocket capacity: 25
    * mining time: 3
    * produced by assembly machine 4
    * vibe production: 1/m
    health and restances taken from rail ramp

#### Hover Rail Support
    - Also like the elevated rail support.
    - twice the distance allowed between supports allowed since the maglev doesn't actually touch the rails.
    - offers a supply area around each support for placing items on the electrical grid (same as a normal substation)
##### Recipe
    * 1 rail support
    * 5 substation
    * 2 vibe accumulators
    * 15 vibrum plate
    * manufacture time: 1 s
    produces 1 hover rail support
##### Properties
    * stack size: 20
    * rocket capacity: 5
    * dimensions: 6x6
    * mining time: 3
    * energy capacity: 5MJ (useful for if the rail is disconnected from the network- saves trains from derailing if the connection is severed and is repaired before the remaining rail system loses power)
    health and resistances copied from the rail support

#### Maglev Train stop
    This is a normal train stop, but usable by maglev trains


#### Super Train Stop
    - This can only be used by maglev trains.  This station can teleport trains from station to station - as long as there is not a train at the target station and does not have an inbound train at the station.
##### Recipe
    * 5 seconds
    * 1 train stop
    * 10 refined vibrum
    * 2 vibe accumulators
    * 50 quantum processors

##### Notes
    - can be used like a traditional train stop and does support back and forth transit.  
    - Default train station can only support 1 car teleporting every 5 minutes. (research will speed up this timeout)
    - By default, teleporting takes 20 seconds to perform the activation animation and "Warm-up" before teleporting.  If the car is removed from the station, then the warm up is aborted and all progress restarts - in case a user wants to abort a teleportation.
    - Can teleport to any station on planet
    - Telport uses vibe accumulator. two required per car (after the default 1 car offered by the station)
        - teleport causes the entire accumulator to discharge and release a massive amount of vibes 
    

#### Maglev Cargo Train
    - A cargo train car does not require a locomotive to move back and forth on the maglev track.  The speed is significantly reduced due to air resistance and whatnot. This will allow the initial Super train stations to be useful before the player can research more advanced tenchnologies. 
    - solo top speed is 100km/h
    - acceleration power: 600kW
#### Maglev Fluid Trains
    - Much like the cargo train, this can be a solo car that moves at a much more reduced speed on the rail.
    - solo top speed is 100km/h
    - acceleration power: 600kW
#### Maglev Locomotive
    - This allows a more wind-resitant experience for the maglev and offers super speeds not available to solo 
    cars. However, any teleports will be required to transport the locomotive and cars with it.
    - solo top speed is 500km/h
    - acceleration power: 1GW
#### Vibrum-enhanced robo-port
    This allows robo-ports to be designated with colors and have robots teleport between color-coded ports on the same planet - as long as there's enough ambient vibes energy near the sending and receiving ports. 
    - Putting vibe accumulators in the operating area of the roboports will allow that energy to be tapped for use. 
    - Robots can teleport instantly and consume 500 kj (within 30 block range it doubles per 10 blocks teleported after that) worth of vibe energy per teleport at receiving and sending (1Mj split between sender and receiver)

#### Vibrum enriched soil
    This is a soil that is capable of cultivating the sonic herbs. Requires the biolab to be able to create more of this.  
##### Recipe:
    * 10 raw vibrum
    * 20 soil
    * 10 sonic herb seed
    * 100 water
    product = 10 Vibrum enhanced soil


### Production:

#### Vibe Accumulator
    - These are Vibrum enhanced Accumulators that absorb and build up vibes needed to activate the teleporter. 
    - Two batteries are required per car for teleportation.   They can be used to capture stray vibes and reduce overall vibes being sent out.  However, when used, they release all those stored vibes into the area in a wave.
##### Recipe
    * 10 accumulator
    * 20 Vibrum-tungsten alloy
    product = 1 Vibe accumulator

#### Level 4 Assembling Machine
    This is the next level in assemblers that requires level 3 and various vibrum-based materials to create.
##### Recipe:
    * 4 level 3 assembling machines
    * 10 vibrum plate
    * 5 processing units
    * 5 vibrum-tungsten alloy


#### Vibro-Pump
    This is similar to fracking! Except, it sends sonic pulses into the ground to increase the rate of production for a liquid. (it's roughly equivilent to the pumpjack with 2 level 3 speed modules.  This has 4 module slots to increase the rate even further.)
##### Recipe
    * 1 pump jack
    * 10 vibrum plate
    * 1 vibrum-tungsten alloy

#### Lab 2
    This is a vibrum enhanced lab that offers a starting speed of 1.75
##### Recipe
    * 5 labs
    * 25 vibrum ore
    * 5 level 2 speed modules
##### Properties
    * stack size: 10
    * rocket capacity: 25


#### Vibroactor
    This is a reactor that takes highly highly compressed vibrium and uses heavy water to breaks it down into a plasma usable by the plasma generator.  

### Intermediate Products:

#### Vibrum
    This is a minable resource that can be mined with the big mining drill or electric mining drills only.
#### Properties
    * stack size: 50
    * rocket capacity: 500
    * Prototype item type: resource
    * produced by: Electric mining drill or big mining drill
##### Notes
    * requires lubricant to mine this ore
    
#### Refined Vibrum
    This is a purified version of vibrum metal.
    - Only available to be processed by a foundry or level 4 assembling machine.
##### Recipe:
    * 5 s
    * 5 raw vibrum
    produce 1 refined vibrum
##### Properties
    * stack size: 100
    * rocket capacity: 1000
    * prototype type: item

#### Vibrum plate
    tinted version of the iron plate which is usable in several recipes.  Created by processing refined vibrum.
##### Recipe
    5 refined vibrum = 1 vibrum 
##### Properties
    * stack size: 100
    * rocket capacity: 500
    * prototype type: item



#### Vibrum-Tungsten Alloy
    - This is used in manufacturing the vibrum-enhanced weapons.
##### Recipe:
    * 5 Tungsten 
    * 2 vibrum plate
    * 20 refined vibrum 
    product = 2 vibrum tungsten alloy
##### Properties
    * prototype type: item
    * stack size: 25
    * rocket capacity: 100

#### Sonic Herb
    This is a plant that is able to be mined manually, but must be grown in vibrum enriched soil using the agricultural tower.
##### Properties
    * prototype type: capsule
    * spoil time: 30 min
    * spoil result: spoilage
    * stack size: 50
    * rocket capacity: 500
    * does 50 damage directly to the player if consumed  (ignores armor and shield)




#### Sonic Scicence Pack
    Science pack required to research vibrum based technologies.
##### Research requirements:
    Unlocks by user getting first vibrum from mining a Big Vibrum Rock
##### Recipe:
    * 10 Seconds
    * 5 Vibrum-Tungsten Alloy
    * 10 Vibrum plate
    product = 1 sonic science pack

### Space:
#### Space Teleporter - sender
    This allows items placed in this chamber to be teleported to a receiver on a space platform.
##### Notes
    - modify the landing pad unloading bay
    - Needs to reverse the direction of capability. The unloading bay only allows things to be taken from it, the space teleporter needs to only accept items from a cargo train/hover cargo train.

#### Space Teleporter - receiver
    This is only buildable on a space platform.  It is a separate entity from the cargo pad and is not attachable to it.  It operates as a standalone container, but items can be added or removed via inserters and moved to the platform's main cargo hub.

#### Planetary Teleporter
    This allows players to instantly teleport between planets and any space platform that has a receiver within 15k KM. (this should cover all inner planets if each planet has a teleporter and can tactically be implemented to allow travel to and from Aquillo if there are enough platforms in transit at just the right spacing to allow jumping between them. )
##### Recipe
    * 1 space teleporter - sender
    * 1 space teleporter -receiver
    * 50 vibe accumulators
    * 100 quantum processors
    product = 1 Planetary teleporter
##### Properties:
    * stack size = 1
    * rocket limit = 1
    * can only be crafted on Wakawakanda using a level 4 assembly machine only

### Liquids:

#### Heavy Water
    This is a required component for use with the Vibroactor.  Heavy water is created in a centrifuge or cryogenic plant only.  It takes in 50 uranium fuel cells, 100 uranium-238, and 50 water barrels to make heavy water.
    - The byproducts are 50 barrels of heavy water, and 50 depleted uranium cells.



### Combat


### Environment
#### Big Vibrum Rock
    This is the required for the player to unlock the vibrum tech tree.  This is how they'll know what the requirements are to mine the vibrum.

## New Enemies
