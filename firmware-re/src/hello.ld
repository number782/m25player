/* Fixed runtime layout matching the yqhx header of every AP in this firmware. */
ENTRY(entry)
SECTIONS
{
  .text 0x110000 : { *(.text*) }
  .data 0x200000 : { *(.data*) }
}
