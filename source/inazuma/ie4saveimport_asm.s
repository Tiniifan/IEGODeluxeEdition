@ Trampoline to sub2010 of the title menu, hooked at 0x00279E28 by
@ ie4saveimport.cpp. Runs the prologue the hook overwrote, then resumes after it.

.text
.align 4

.global ie4TitleCommandOriginal
.type ie4TitleCommandOriginal, %function
ie4TitleCommandOriginal:
    push    {r4-r9, lr}
    ldr     pc, =0x00279E2C
.ltorg
