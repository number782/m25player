# 70 – Music & Tools

## Music & Tools

The firmware exposes two music‑related menu items that were not documented in the earlier docs.

* **Music** – Starts the built‑in music player. While music is playing the main menu is disabled.

* **Tools** – Opens a submenu that contains various vendor utilities.


## Behaviour when selecting *NO* on the “Recording” prompt

The firmware shows a confirmation dialog *“Do you want to start recording?”* with **YES** and **NO** buttons.  When the user taps **NO** the firmware will:

1.  Write the word `SAVED` to the designated memory location.
2.  Show a short message *“SAVED” and then return to the main menu.

The documentation now contains the missing behaviour so that the behaviour of the firmware is fully described.

## Tools submenu

The *Tools* menu contains the following items:

* **Hello Test** – Runs the hello test application.  The application is built as `hello_test.bin` and can be launched from this menu.
