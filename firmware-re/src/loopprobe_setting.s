/*
 * SETTING.AP overwrite test: entry loops forever. If PLAY on Setting freezes
 * the device, our entry runs inside a stock-launched app. Nothing else.
 */
    .syntax unified
    .arch   armv7
    .thumb

    .section .text
    .global entry
    .type   entry, function

entry:
    b       .
