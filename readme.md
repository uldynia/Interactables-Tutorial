Overview

An interaction system allows players to interact with objects that are near them.

The interaction system can be integrated with other systems, such as a Dialogue system to show text, or an Inventory system to allow players to pick up an item.



When the player walks in the range of an Interactable object, a Interact button is added to the list of objects the player can interact with. When the player walks out of the range, the Interact button is removed.

Players can click the buttons with their mouse or pointer, or scrolling/using arrow keys to perform the Interaction action.



Classes

InteractableManager

A singleton that is responsible for the Interactable system

Creates and removes InteractableButtons when player enters/leaves the range of an interactable object

Has a list of Interactables the player is in range of

\[Optional] Handles navigation in different ways

\- Clicking/tapping buttons directly

\- Selecting buttons with a scroll wheel or arrow keys, pressing a key(F) to confirm



Interactable

A script attached to an object that can be interacted with

Has a name, callback for when the object is interacted with, maybe an icon



InteractableButton

A script attached to a UI button

Created by InteractableManager when the player gets in range of a Interactable

