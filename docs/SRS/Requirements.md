## **Physical Controls:** {#physical-controls .unnumbered}

[**Functional Requirements:**]{style="color: purple"}

[]{#controller-equivalence label="controller-equivalence"}

The controller button-bindings shall have a keyboard and mouse
equivalent.

**Rationale:** The user must have full access to all functionality of
the game with either a controller or keyboard and mouse. This helps if
the user is not experienced or comfortable with a controller option.

**Fit Criterion:** The directional inputs of the d-pad from the
controller has the same input mappings as the left, right, up, down on
the keyboard. The A, B, X, Y, L and R buttons on XBOX controllers also
have a keyboard equivalent functionality mapped into certain keys.

**Traceability:** Satisfies
[\[controller-constraint\]](#controller-constraint){reference-type="ref"
reference="controller-constraint"}, Refines [UC-001](#UC-001),
[US-001](#US-001), Satisfied by
[\[controller-marking\]](#controller-marking){reference-type="ref"
reference="controller-marking"},
[\[controller-default\]](#controller-default){reference-type="ref"
reference="controller-default"},
[\[controller-switching\]](#controller-switching){reference-type="ref"
reference="controller-switching"},

[]{#controller-marking label="controller-marking"}

The game shall explain what each button on the connected controller can
do for the user. The same goes for the keyboard and mouse (see
[\[controller-equivalence\]](#controller-equivalence){reference-type="ref"
reference="controller-equivalence"}).

**Rationale:** Identifying the actions of what each button will do will
prevent the player from feeling lost or perform an action that was not
intended.

**Fit Criterion:** The game displays a diagram of a controller that
marks all the actions with the correlated button.

**Traceability:** Satisfies
[\[controller-equivalence\]](#controller-equivalence){reference-type="ref"
reference="controller-equivalence"}, Refines [UC-001](#UC-001),
[US-001](#US-001),

[]{#controller-default label="controller-default"}

The game shall default to the keyboard and mouse as the main source of
input handling.

**Rationale:** A keyboard and mouse are more likely to be connected
since the software will be designed to run on a computer.

**Fit Criterion:** During the launch of the software, the software will
accept keyboard key inputs, and the user will have to manually switch to
the controller.

**Traceability:** Satisfies
[\[controller-constraint\]](#controller-constraint){reference-type="ref"
reference="controller-constraint"},
[\[controller-equivalence\]](#controller-equivalence){reference-type="ref"
reference="controller-equivalence"}, Refines [UC-001](#UC-001),
[US-001](#US-001) Satisfied by
[\[controller-onlyone\]](#controller-onlyone){reference-type="ref"
reference="controller-onlyone"},

[]{#controller-switching label="controller-switching"}

The game shall give the option for the user to switch between using a
controller or keyboard and mouse as inputs.

**Rationale:** This gives the player and the game knowledge of how the
inputs are being handled, whether via keys or controller buttons.

**Fit Criterion:** During the start screen, there is an option to change
from the default keyboard, and mouse or connected controller.

**Traceability:** Satisfies
[\[controller-constraint\]](#controller-constraint){reference-type="ref"
reference="controller-constraint"},
[\[controller-equivalence\]](#controller-equivalence){reference-type="ref"
reference="controller-equivalence"},
[\[controller-default\]](#controller-default){reference-type="ref"
reference="controller-default"}, Refines [UC-001](#UC-001),
[US-001](#US-001) Satisfied by
[\[controller-onlyone\]](#controller-onlyone){reference-type="ref"
reference="controller-onlyone"},

[]{#controller-onlyone label="controller-onlyone"}

The game shall handle only either a keyboard and mouse or a controller
inputs at a single instance, not both at the same time.

**Rationale:** If a controller and keyboard are connected, this prevents
the user from accidentally pressing inputs that were not intended.

**Fit Criterion:** During the launch of the software, if a controller is
connected, the game will not accept any action from it unless switched
to.

**Traceability:** Satisfies
[\[controller-default\]](#controller-default){reference-type="ref"
reference="controller-default"},
[\[controller-switching\]](#controller-switching){reference-type="ref"
reference="controller-switching"}, Refines [UC-001](#UC-001),
[US-001](#US-001)

## **Game Settings:** {#game-settings .unnumbered}

[**Functional Requirements:**]{style="color: purple"}

[]{#game-variant-health label="game-variant-health"}

The game shall have a configuration that changes the player's starting
health.

**Rationale:** This is a difficulty setting to test how far a user can
last on average before failing and restarting a run. For example, a user
with minimum gaming experience will typically have a better time with
the game if the user can last a little longer. Dialing the health will
also limit how far a player goes on their initial runs, thus preventing
them from seeing too much of the game early on. This configuration helps
balance the player's overall experience with the pace at which the
game's content is consumed.

**Fit Criterion:** The user can change the starting health from a
minimum of 50 to 150.

**Traceability:** Refines [UC-001](#UC-001), [UC-002](#UC-002),
[UC-003](#UC-003), [US-001](#US-001), [US-002](#US-002),
[US-003](#US-003), Satisfied by
[\[game-variant-lock\]](#game-variant-lock){reference-type="ref"
reference="game-variant-lock"},
[\[game-better-experience\]](#game-better-experience){reference-type="ref"
reference="game-better-experience"},
[\[game-variant-description\]](#game-variant-description){reference-type="ref"
reference="game-variant-description"}

[]{#game-variant-droprate label="game-variant-droprate"}

The game shall have a configuration that changes the average amount of
resources gained after an encounter.

**Rationale:** This is a pacing mechanic for the game. The user should
not be able to purchase all the upgrades from the central hub with only
a short few runs; otherwise, the initial difficulty of the game gets
trivialized by the added upgrades; not by the player's own skill. Having
this configuration will also help distinguish how long the average
player feels about the overall pace of the game; different users have
varying tolerances between the feeling of progression and repetition.

**Fit Criterion:** The user can change the average number of resources
dropped between 10 and 20 for enemy encounters.

**Traceability:** Refines [UC-001](#UC-001), [UC-002](#UC-002),
[UC-003](#UC-003), [US-001](#US-001), [US-002](#US-002),
[US-003](#US-003), Satisfied by
[\[game-variant-cost\]](#game-variant-cost){reference-type="ref"
reference="game-variant-cost"},
[\[game-variant-lock\]](#game-variant-lock){reference-type="ref"
reference="game-variant-lock"},
[\[game-variant-description\]](#game-variant-description){reference-type="ref"
reference="game-variant-description"}

[]{#game-variant-cost label="game-variant-cost"}

The game shall have a configuration that changes the cost of each
purchasable upgrade.

**Rationale:** Changing the purchase cost is slightly different from
[\[game-variant-droprate\]](#game-variant-droprate){reference-type="ref"
reference="game-variant-droprate"}, because it changes how players
perceive the purchase progression. A player will gauge how far they must
go before purchasing the next upgrade. If the cost is too high, then
this discourages the player from buying things. If the cost is too low,
then this runs the risk of completing all purchases too fast; there
needs to be a balance for the cost.

**Fit Criterion:** The user can change the additional cost of each
purchasable upgrade from zero to 50.

**Traceability:** Satisfies
[\[game-variant-droprate\]](#game-variant-droprate){reference-type="ref"
reference="game-variant-droprate"}, Refines [UC-004](#UC-004),
[US-004](#US-004), Satisfied by
[\[game-variant-lock\]](#game-variant-lock){reference-type="ref"
reference="game-variant-lock"},
[\[game-better-experience\]](#game-better-experience){reference-type="ref"
reference="game-better-experience"},
[\[game-variant-description\]](#game-variant-description){reference-type="ref"
reference="game-variant-description"}

[]{#game-variant-lock label="game-variant-lock"}

The game shall prevent the user from changing the game's configurations
until starting a new game.

**Rationale:** Altering the game's parameters while playing trivializes
the idea of game variants entirely. If a user changes a configuration,
then it could be because of inconvenience, and thus ruins the idea of
difficulty. This can lead to an unstable game experience. This also
prevents bugs due to changing variables. For example, changing the
initial starting health while the game states the current health is
zero.

**Fit Criterion:** The game will not include an option to allow the user
to stop the game and immediately change a setting such as initial
starting health.

**Traceability:** Satisfies
[\[game-variant-cost\]](#game-variant-cost){reference-type="ref"
reference="game-variant-cost"},
[\[game-variant-droprate\]](#game-variant-droprate){reference-type="ref"
reference="game-variant-droprate"},
[\[game-variant-health\]](#game-variant-health){reference-type="ref"
reference="game-variant-health"}, Refines [UC-002](#UC-002),
[UC-002](#UC-002), [US-001](#US-001), [US-002](#US-002), Satisfied by
[\[game-variant-confirm\]](#game-variant-confirm){reference-type="ref"
reference="game-variant-confirm"}

[]{#game-variant-confirm label="game-variant-confirm"}

The game shall give a prompt for confirmation once the user has finished
setting up the game's configurations.

**Rationale:** The game's configurations cannot be changed (see
[\[game-variant-lock\]](#game-variant-lock){reference-type="ref"
reference="game-variant-lock"}). This gives the user a contractual
obligation to finish the game whilst under the rules laid out.

**Fit Criterion:** When a user exits from the configuration's menu, the
game will display a prompt showing the question "Is the configuration
complete" followed by yes-or-no text buttons.

**Traceability:** Satisfies
[\[game-variant-lock\]](#game-variant-lock){reference-type="ref"
reference="game-variant-lock"}, Refines [UC-001](#UC-001),
[UC-002](#UC-002), [US-001](#US-001), [US-002](#US-002)

## **Combat System:** {#combat-system .unnumbered}

[**Functional Requirements:**]{style="color: purple"}

[]{#combact-visual label="combact-visual"}

The game shall display a visual for both the player and enemies' combat
representation.

**Rationale:** This is needed to alert the user for when a combat
encounter has occurred and gives a sense of the borders and positioning
during combat.

**Fit Criterion:** The game displays an image for the player's character
on the bottom-left screen and the enemies' images in the top-right
screen.

**Traceability:** Refines [UC-002](#UC-002), [UC-003](#UC-003),
[US-002](#US-002), [US-003](#US-003), Satisfied by
[\[combat-health\]](#combat-health){reference-type="ref"
reference="combat-health"},
[\[combat-attack\]](#combat-attack){reference-type="ref"
reference="combat-attack"},
[\[combat-numbers\]](#combat-numbers){reference-type="ref"
reference="combat-numbers"},
[\[map-overworld\]](#map-overworld){reference-type="ref"
reference="map-overworld"},
[\[map-options\]](#map-options){reference-type="ref"
reference="map-options"}

[]{#combat-health label="combat-health"}

The game shall display the player and the enemies' respective health
points during the combat screen.

**Rationale:** This is needed to indicate the urgency of the situation
during combat; whether the player is losing or winning.

**Fit Criterion:** The game displays health bars under their player and
enemies' images (see
[\[combact-visual\]](#combact-visual){reference-type="ref"
reference="combact-visual"}).

**Traceability:** Satisfies
[\[combact-visual\]](#combact-visual){reference-type="ref"
reference="combact-visual"}, Refines [UC-002](#UC-002),
[UC-003](#UC-003), [US-002](#US-002), [US-003](#US-003), Satisfied by
[\[combat-ends\]](#combat-ends){reference-type="ref"
reference="combat-ends"},
[\[combat-healthchange\]](#combat-healthchange){reference-type="ref"
reference="combat-healthchange"}

[]{#combat-ends label="combat-ends"}

The game shall display an indication of success if the enemy's health
goes to zero or failure if the player's health goes to zero.

**Rationale:** This is needed in order to know when combat has
concluded.

**Fit Criterion:** The game displays a 'player wins' text when the
enemies' health is reduced to zero. The game displays a 'player has
failed' text when the player' health is reduced to zero.

**Traceability:** Satisfies
[\[combat-health\]](#combat-health){reference-type="ref"
reference="combat-health"}, Refines [UC-002](#UC-002),
[UC-003](#UC-003), [US-002](#US-002), [US-003](#US-003), Satisfied by
[\[map-options\]](#map-options){reference-type="ref"
reference="map-options"}, [\[ui-end\]](#ui-end){reference-type="ref"
reference="ui-end"},
[\[map-overworld\]](#map-overworld){reference-type="ref"
reference="map-overworld"}

[]{#combat-attack label="combat-attack"}

The game shall display an attack visual whenever the player presses an
attack option. Similar, the game shall display a visual for the enemy's
opposing attack.

**Rationale:** The combat needs to be telegraphed/presented to the
player in some manner.

**Fit Criterion:** The game displays the in-game characters weapon
swinging to indicate the attack.

**Traceability:** Satisfies
[\[combact-visual\]](#combact-visual){reference-type="ref"
reference="combact-visual"}, Refines [UC-002](#UC-002),
[UC-003](#UC-003), [US-002](#US-002), [US-003](#US-003), Satisfied by
[\[combat-option\]](#combat-option){reference-type="ref"
reference="combat-option"},
[\[combat-variety\]](#combat-variety){reference-type="ref"
reference="combat-variety"},
[\[combact-attack-variety\]](#combact-attack-variety){reference-type="ref"
reference="combact-attack-variety"}

[]{#combat-healthchange label="combat-healthchange"}

The game shall indicate when the player or enemies' health is changed
(decreased or increased).

**Rationale:** The player must know whether an attack done by the player
or enemy was effective or not, otherwise, there is no sense of progress
of combat.

**Fit Criterion:** When the player attacks an enemy, the enemy's health
bar updates accordingly.

**Traceability:** Satisfies
[\[combat-health\]](#combat-health){reference-type="ref"
reference="combat-health"}, Refines [UC-002](#UC-002),
[UC-003](#UC-003), [US-002](#US-002), [US-003](#US-003)

[]{#combat-option label="combat-option"}

The game shall display at one or more combat options for the player.

**Rationale:** This is mandatory for progression during combat.
Otherwise, the player will not be able to do anything.

**Fit Criterion:** The game displays UI elements labeled 'attack' and
'defend' during combat.

**Traceability:** Satisfies
[\[combat-attack\]](#combat-attack){reference-type="ref"
reference="combat-attack"}, Refines [UC-002](#UC-002),
[UC-003](#UC-003), [US-002](#US-002), [US-003](#US-003)

[]{#combat-numbers label="combat-numbers"}

The player shall have the possibility to encounter more than one enemy
at a time.

**Rationale:** This improves combat experience, because the player must
now prioritize and deal with a certain enemy first over the others.

**Fit Criterion:** The game displays two [skeleton](#skeleton) enemies.
Enemy type is an example only.

**Traceability:** Satisfies
[\[combact-visual\]](#combact-visual){reference-type="ref"
reference="combact-visual"}, [UC-002](#UC-002), [UC-003](#UC-003),
[US-002](#US-002), [US-003](#US-003)

## **User Interface System:** {#user-interface-system .unnumbered}

[**Functional Requirements:**]{style="color: purple"}

[]{#ui-start label="ui-start"}

The game shall first launch and display a screen with UI component
options for starting a new game, configurations, and exiting the game.

**Rationale:** This is mandatory because these are the actions the user
faces first before everything else.

**Fit Criterion:** The game displays 3 text-buttons with text saying
'start game, 'settings', and 'exit'.

**Traceability:** Refines [UC-001](#UC-001), [UC-005](#UC-005),
[US-001](#US-001), [US-004](#US-004)

[]{#ui-end label="ui-end"}

The game shall display a screen with options to restart the game or
continue a game session after the player has failed or completed the win
condition of the run.

**Rationale:** This is the end point for the main loop of the game. The
game cannot proceed properly without this key user decision.

**Fit Criterion:** The game displays 2 text-buttons with text saying
'restart game, and 'continue game'.

**Traceability:** Satisfies
[\[combat-ends\]](#combat-ends){reference-type="ref"
reference="combat-ends"}, Refines [UC-001](#UC-001), [UC-005](#UC-005),
[US-001](#US-001), [US-004](#US-004)

## **Map System:** {#map-system .unnumbered}

[**Functional Requirements:**]{style="color: purple"}

[]{#map-overworld label="map-overworld"}

The game shall show when the player is currently in the overworld of the
game.

**Rationale:** The player needs to know which situation or state the
game is in, whether it is combat or exploration.

**Fit Criterion:** The game displays a map screen along with multiple
locations with pathways linking towards each location

**Traceability:** Satisfies
[\[combact-visual\]](#combact-visual){reference-type="ref"
reference="combact-visual"},
[\[combat-ends\]](#combat-ends){reference-type="ref"
reference="combat-ends"}, Refines [UC-002](#UC-002), [US-002](#US-002)

[]{#map-options label="map-options"}

The game shall give at least one or more travel options.

**Rationale:** The player needs to have the freedom to choose where to
go next to give the game variety and not feel like it is on a linear
path.

**Fit Criterion:** The game displays UI elements titled 'Bahamas',
'Volcano', and 'Island' followed by an option to travel. The titles are
examples only.

**Traceability:** Satisfies
[\[combact-visual\]](#combact-visual){reference-type="ref"
reference="combact-visual"}, Refines [UC-002](#UC-002),
[US-002](#US-002), Satisfied by
[\[map-confirm\]](#map-confirm){reference-type="ref"
reference="map-confirm"}

[]{#map-confirm label="map-confirm"}

The game shall show a prompt to the player for confirmation of travel.

**Rationale:** This give the player reaffirmed knowledge and an update
on the travel location.

**Fit Criterion:** The game displays a prompt after the player has
chosen a travel destination. The prompt displays "Are you sure" with
yes-or-no options.

**Traceability:** Satisfies
[\[map-options\]](#map-options){reference-type="ref"
reference="map-options"}, Refines [UC-002](#UC-002), [US-002](#US-002),
Satisfies by [\[map-traveling\]](#map-traveling){reference-type="ref"
reference="map-traveling"}

[]{#map-traveling label="map-traveling"}

The game shall indicate to the player where the player is traveling to.

**Rationale:** This is mandatory so that the player is not confused on
if they travelled, and where they travelled to.

**Fit Criterion:** The game displays an image of the player character
moving towards a travel marker beside the next location.

**Traceability:** Satisfies
[\[map-options\]](#map-options){reference-type="ref"
reference="map-options"},
[\[map-confirm\]](#map-confirm){reference-type="ref"
reference="map-confirm"}, Refines [UC-002](#UC-002), [US-002](#US-002),
Satisfied by [\[map-info\]](#map-info){reference-type="ref"
reference="map-info"}

[]{#map-area-name label="map-area-name"}

The game shall show the name of the area.

**Rationale:** The player should know how far in the game they have
reached toward the end.

**Fit Criterion:** The game shows a label of the area the player
character is currently at the top right of the screen.

**Traceability:** Refines [UC-002](#UC-002), [US-002](#US-002)

## **Central Hub:** {#central-hub .unnumbered}

[**Functional Requirements:**]{style="color: purple"}

[]{#hub-progression label="hub-progression"}

Permanent progression shall be characterized by the player keeping some
progression after they lose; either currency, or materials the player
discovered in each attempt through combat or both.

**Rationale:** The player should feel some sense of improvement or
accomplishment during the gameplay, otherwise they may feel demotivated
and would not feel the need to continue.

**Fit Criterion:** The game keeps track of the [copper](#copper)
collected after the player has failed a run.

**Traceability:** Refines [UC-002](#UC-002), [UC-004](#UC-004),
[US-002](#US-002), [US-004](#US-004)

[]{#hub-upkeep label="hub-upkeep"}

During gameplay, the player shall gain resources sent from the central
hub, changing the gameplay experience for each run. This progression
will not persist after the player loses and starts a new game.

**Rationale:** This is a vital feature the game uses to help improve the
odds of the player going further during a game session.

**Fit Criterion:** The game transfers magic points to the player each
combat instance. This is an example only and more possibilities will be
available.

**Traceability:** Refines [UC-002](#UC-002), [UC-004](#UC-004),
[US-002](#US-002), [US-004](#US-004)

[]{#hub-options label="hub-options"}

The game shall give one or more options for the player to purchase
items.

**Rationale:** The is mandatory since there is otherwise no way for the
player to become stronger or get any help during the game.

**Fit Criterion:** The game displays images of the
items/buildings/weapons purchasable as well as a 'buy' option
underneath.

**Traceability:** Refines [UC-002](#UC-002), [UC-004](#UC-004),
[US-002](#US-002), [US-004](#US-004), Satisfied by
[\[hub-cost\]](#hub-cost){reference-type="ref" reference="hub-cost"},
[\[hub-effect\]](#hub-effect){reference-type="ref"
reference="hub-effect"},
[\[hub-reject\]](#hub-reject){reference-type="ref"
reference="hub-reject"},
[\[hub-variety\]](#hub-variety){reference-type="ref"
reference="hub-variety"}

[]{#hub-cost label="hub-cost"}

The game shall display the resource cost for each item to be purchased.

**Rationale:** This is needed, otherwise the player will not be aware of
how to allocate the resources gathered during each run.

**Fit Criterion:** The central hub shows a value for the in-game
currency needed next to the item's image.

**Traceability:** Satisfies
[\[hub-options\]](#hub-options){reference-type="ref"
reference="hub-options"}, [UC-002](#UC-002), [UC-004](#UC-004),
[US-002](#US-002), [US-004](#US-004), Satisfied by
[\[hub-effect\]](#hub-effect){reference-type="ref"
reference="hub-effect"},
[\[hub-reject\]](#hub-reject){reference-type="ref"
reference="hub-reject"}

[]{#hub-effect label="hub-effect"}

The game shall describe the effect of the item in some way to the
player.

**Rationale:** The player needs to know the effect before purchasing to
make an educated guess on which upgrade/enhancement to prioritize
purchasing.

**Fit Criterion:** The game displays text for a detailed description for
the use case of the purchasable.

**Traceability:** Satisfies
[\[hub-cost\]](#hub-cost){reference-type="ref" reference="hub-cost"},
[\[hub-options\]](#hub-options){reference-type="ref"
reference="hub-options"}, Refines [UC-002](#UC-002), [UC-004](#UC-004),
[US-002](#US-002), [US-004](#US-004)

**Undesired Event Handling:**

[]{#hub-reject label="hub-reject"}

The game shall reject the player in some way from purchasing the item if
the player does not have the needed currency or materials required for
purchased.

**Rationale:** Stops the player from being able to buy equipment without
meeting the value prescribed to the item.

**Fit Criterion:** The game displays a text box saying 'Sorry, not
enough materials' after the player attempts to buy the item.

**Traceability:** Satisfies
[\[hub-cost\]](#hub-cost){reference-type="ref" reference="hub-cost"},
[\[hub-options\]](#hub-options){reference-type="ref"
reference="hub-options"}, Refines [UC-002](#UC-002), [UC-004](#UC-004),
[US-002](#US-002), [US-004](#US-004)

## [Non-Functional Requirements:]{style="color: teal"} {#non-functional-requirements .unnumbered}

**Look and Feel Requirements:**

[]{#hub-variety label="hub-variety"}

The game shall give a variety of purchase options that differ in the
ways to improve the next game session.

**Rationale:** This gives the player the ability to try and test out all
the different purchasable upgrades in the central hub in order to weigh
their worth; it compels the user to experiment.

**Fit Criterion:** The game provides an upgrade to increase the amount
of attacks a player can deal, being able to travel faster, or being able
to collect more resources after combat. These are examples and more
options are possible.

**Traceability:** Satisfies
[\[hub-options\]](#hub-options){reference-type="ref"
reference="hub-options"}

[]{#combat-variety label="combat-variety"}

The player shall encounter different kinds of enemies varying in
different ways such as attack types, health, armor, etc.

**Rationale:** The player doesn't want to feel bored fighting the same
enemy over again. This feels repetitive and discourages the player from
continuing the game.

**Fit Criterion:** The player can encounter an enemy that can attack
physically as well as an enemy that poisons the player (slowly decrease
health over time). The player can encounter an enemy that has increased
armor (damage done to it is less than normal), and an enemy with more
health (health bar is longer). These are examples and more options are
possible.

**Traceability:** Satisfies
[\[combat-attack\]](#combat-attack){reference-type="ref"
reference="combat-attack"}

[]{#game-better-experience label="game-better-experience"}

The game shall have configuration options that alter the experience,
such as difficulty and pace of the game.

**Rationale:** The game shall have adjustable variables that will help
tune the game for testing to better experience overall.

**Fit Criterion:** The game has a configuration option that changes how
fast the combat is between the player and enemy.

**Traceability:** Satisfies
[\[game-variant-health\]](#game-variant-health){reference-type="ref"
reference="game-variant-health"},
[\[game-variant-cost\]](#game-variant-cost){reference-type="ref"
reference="game-variant-cost"}, Refines [UC-001](#UC-001),
[US-001](#US-001)

[]{#map-info label="map-info"}

The game shall showcase a variety of different travel destinations that
are visually different.

**Rationale:** This helps gives the player external knowledge and hints
of the risks the player faces when heading to a certain location.

**Fit Criterion:** The game displays images for locations showing a nice
island, a volcano, a desert and grassy area. These are examples and more
options are possible.

**Traceability:** Satisfies
[\[map-options\]](#map-options){reference-type="ref"
reference="map-options"}, Refines [UC-002](#UC-002), [US-002](#US-002)

[]{#combact-attack-variety label="combact-attack-variety"}

The player shall have offensive and defensive options when facing an
encounter.

**Rationale:** This keeps the player engaged, otherwise, the player is
repeating the same option of attacking with little to no change.

**Fit Criterion:** The game gives the player the options to charge an
attack (double damage next turn attack), attack normally, or defend with
a shield. These are examples and more options are possible.

**Traceability:** Satisfies
[\[combat-attack\]](#combat-attack){reference-type="ref"
reference="combat-attack"}, Satisfied by
[\[combat-telegraph\]](#combat-telegraph){reference-type="ref"
reference="combat-telegraph"}

[]{#combat-telegraph label="combat-telegraph"}

The game shall telegraph the type of enemy encounter to the player.

**Rationale:** The player should know how to handle each type of enemy.

**Fit Criterion:** The game displays an enemy with a sword and another
enemy with a shield; whenever the player attacks the shielded enemy, it
takes less damage than the sword enemy. These are examples and more
options are possible.

**Traceability:** Satisfies
[\[combat-variety\]](#combat-variety){reference-type="ref"
reference="combat-variety"}

**Performance Requirements:**

[]{#controller-nolag label="controller-nolag"}

The inputs for the controller being used shall have immediate feedback
response for the game.

**Rationale:** Any major input delays will make the game feel slow to
respond to any player feedback.

**Fit Criterion:** The game response time in handling the players input
is less than half a second.

**Traceability:** Satisfies [UC-001](#UC-001), [UC-002](#UC-002)

**Normal Operation Requirements:**

[]{#game-variant-description label="game-variant-description"}

The game shall give a description to all the game selection properties.

**Rationale:** This helps the player in deciding which options they want
to tackle.

**Fit Criterion:** The game displays a tool-tip text when the user
selects a configuration for change.

**Traceability:** Satisfies
[\[game-variant-health\]](#game-variant-health){reference-type="ref"
reference="game-variant-health"},
[\[game-variant-droprate\]](#game-variant-droprate){reference-type="ref"
reference="game-variant-droprate"},
[\[game-variant-cost\]](#game-variant-cost){reference-type="ref"
reference="game-variant-cost"}

[]{#game-transition label="game-transition"}

The game shall have valid transitions to indicate the game changing
state

**Rationale:** This prevents the player from being disoriented or
confused whether they are in combat or traveling.

**Fit Criterion:** The game fades in and out (turn complete black and
reappear) whenever the player enters combat.

**Traceability:** Satisfies [UC-002](#UC-002), [US-002](#US-002)

**Safety and Security Requirements**

[]{#savedataprofiles label="savedataprofiles"}

Save data shall be associated with specific game profiles saved on the
device.

**Rationale:** Being able to have multiple game profiles improves
usability of the system

**Fit Criterion:** At least 3 game profiles can be stored on one at
device simultaneously, and saving/loading data to/from one profile never
affects other saved profiles

**Traceability:** Created from Recommended Actions devised in the FMEA
included in the Hazard Analysis document

[]{#playtesterinfo label="playtesterinfo"}

The system shall ensure all play tester information and evaluation
metrics are securely stored and restricted from unauthorized access.

**Rationale:** Play testers should feel comfortable to test the game
without fear of having their information exposed to third parties.

**Fit Criterion:** Tester information never reaches any party outside of
the team and unnecessary information is not collected

**Traceability:** Created from Recommended Actions devised in the FMEA
included in the Hazard Analysis document

[]{#savevalidation label="savevalidation"}

Save files and player data shall be validated upon launch, detecting and
rejecting malformed data.

**Rationale:** Losing data or having files be corrupted during launch
will result in player frustration.

**Fit Criterion:** System detects corrupted data \>99% of the time and
never loads corrupted data when detected

**Traceability:** Created from Recommended Actions devised in the FMEA
included in the Hazard Analysis document

[]{#savedatafailure label="savedatafailure"}

Unsaved progress or session data shall be stored locally on the user's
device if an unexpected exception or failure occurs.

**Rationale:** Losing progress in-game after unexpected exceptions occur
will result in immense frustration in users.

**Fit Criterion:** Unexpected failures never cause the user to lose
progress that will take longer than 5 minutes to recover

**Traceability:** Created from Recommended Actions devised in the FMEA
included in the Hazard Analysis document

[]{#exceptionsdatacorruption label="exceptionsdatacorruption"}

The application shall handle unexpected runtime exceptions gracefully to
prevent permanent data corruption to local save files or destabilization
of the host operating system.

**Rationale:** Failure of the system resulting in destabilization
outside of the game environment is potentially dangerous to host system.

**Fit Criterion:** Unexpected failures of the system never cause damage
or destabilization of the host environment

**Traceability:** Created from Recommended Actions devised in the FMEA
included in the Hazard Analysis document

[]{#flashinglights label="flashinglights"}

The application shall display a warning about flashing lights and not
have excessive flashing lights during gameplay.

**Rationale:** Excessive flashing lights without a warning previously
displayed is dangerous for users with epilepsy.

**Fit Criterion:** Flashing lights warning always displays on start-up

**Traceability:** Created from Recommended Actions devised in the FMEA
included in the Hazard Analysis document

[]{#backupscombatdata label="backupscombatdata"}

The system shall store backups of combat reward data and verify user
receives these rewards.

**Rationale:** Not gaining rewards when the user should will negatively
impact user experience greatly.

**Fit Criterion:** Users always receive combat rewards when they should

**Traceability:** Created from Recommended Actions devised in the FMEA
included in the Hazard Analysis document

[]{#availablemapactions label="availablemapactions"}

The system shall clearly distinguish between actions which are available
and unavailable to the user during map navigation, combat, and central
hub modification.

**Rationale:** Player can become frustrated while trying to make
relevant decisions if their options are not clearly laid out.

**Fit Criterion:** Users are aware of all options available to them in
95% of scenarios

**Traceability:** Created from Recommended Actions devised in the FMEA
included in the Hazard Analysis document

[]{#colourblinddesign label="colourblinddesign"}

The system shall avoid using certain colours to convey important
information.

**Rationale:** The system must be accommodating to users with colour
blindness.

**Fit Criterion:** Colour blind users do not miss out on any information
non-colour blind users can see

**Traceability:** Created from Recommended Actions devised in the FMEA
included in the Hazard Analysis document

[]{#inputdeviceguidance label="inputdeviceguidance"}

The system shall provide guidance how to connect input devices.

**Rationale:** Difficulty in connecting input devices can waste user's
time and frustrate them during the process.

**Fit Criterion:** Connecting a new input device takes \<2 minutes at
least 95% of the time

**Traceability:** Created from Recommended Actions devised in the FMEA
included in the Hazard Analysis document

[]{#inputdevicedetection label="inputdevicedetection"}

The system shall detect when new input devices are connected.

**Rationale:** Makes the process of connecting an input device quick and
simple for the user.

**Fit Criterion:** System always detects when a new input device is
connected and notifies the user

**Traceability:** Created from Recommended Actions devised in the FMEA
included in the Hazard Analysis document

[]{#gamestatetransitions label="gamestatetransitions"}

The system shall reconfirm it is in the proper game state after major
game state transitions occur

**Rationale:** The user getting locked out of progressing through game
states will prevent playing the game

**Fit Criterion:** Users never get stuck in certain game states with no
way of progressing without restarting the system

**Traceability:** Created from Recommended Actions devised in the FMEA
included in the Hazard Analysis document

**Likely to change or Out of current scope Requirements:**

[]{#game-audio label="game-audio"}

The game shall provide audio cues for when the player does an action.

**Rationale:** This helps gives the player feedback response that is not
visual.

**Fit Criterion:** The game creates a sound effect whenever the player
confirms a prompt.

**Traceability:** Satisfies [UC-001](#UC-002), [UC-002](#UC-002),
[US-001](#US-001), [US-002](#US-002)
