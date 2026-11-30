# Run as a Catalyst carrier who ate tainted food
# shortcut: vanilla can't refuse the bite, so it punishes it instead; strip the consumable component if refusing matters
effect give @s minecraft:nausea 8 0
effect give @s minecraft:hunger 10 2
effect give @s minecraft:weakness 10 0
title @s actionbar {text:"Abstinence: the tainted food turns in your stomach.",color:"#80deea"}
