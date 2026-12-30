@ Trampolines to the SaveObject methods replaced by ie4sdsave.cpp. Same principle
@ as in ie4fs_asm.s: run the prologue the hook overwrote, then resume after it.

.text
.align 4

@ Mount, hooked at 0x00478CC4
.global ie4SaveObjectMountOriginal
.type ie4SaveObjectMountOriginal, %function
ie4SaveObjectMountOriginal:
    push    {r4-r7, lr}
    ldr     pc, =0x00478CC8

@ Format, hooked at 0x00478E54
.global ie4SaveObjectFormatOriginal
.type ie4SaveObjectFormatOriginal, %function
ie4SaveObjectFormatOriginal:
    push    {r4, r5, lr}
    ldr     pc, =0x00478E58

@ Write, hooked at 0x0049C194
.global ie4SaveObjectWriteOriginal
.type ie4SaveObjectWriteOriginal, %function
ie4SaveObjectWriteOriginal:
    push    {r4-r9, lr}
    ldr     pc, =0x0049C198
.ltorg
