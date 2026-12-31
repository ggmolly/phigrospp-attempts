# Attempts

[![License](https://img.shields.io/github/license/ggmolly/phigrospp-attempts)](LICENSE)

A mod for [Phigros++](https://github.com/ggmolly/PhigrosPlusPlus) that counts your attempts at a chart: "Attempt 1" shows under the pause button when you start it, and the number goes up each time you retry, until you go back to the song list.

![Attempt 1, 2, 3 and 4 under the pause button as the song is retried](preview.gif)

## Install

Open the **Mods** tab of the game's settings and pick Attempts in the catalog, or open [this link](phigrospp://install/ggmolly/phigrospp-attempts) on the device.

It needs Phigros++ 1.14.0 or newer.

## How it works

Retrying from the pause menu, holding the pause button and the result screen's Retry all count as a new attempt of the same chart and level. Leaving for the song list starts the count again. The count hides while the game is paused and doesn't show while a replay is watched.

Nothing is saved and nothing in the game changes. It hooks no game method, so it works on iOS without JIT.
