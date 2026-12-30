@ System calls and trampolines used by ie4fs.cpp.
@
@ A hook overwrites the first instruction of the function it replaces. Each
@ trampoline below runs that lost instruction, always the original prologue, then
@ resumes the function right after it, which gives the C++ side a way to call the
@ game's own version.

.text
.align 4

.global svcSendSyncRequest
.type svcSendSyncRequest, %function
svcSendSyncRequest:
    svc     0x32
    bx      lr

.global svcCloseHandle
.type svcCloseHandle, %function
svcCloseHandle:
    svc     0x23
    bx      lr

.global svcSleepThread
.type svcSleepThread, %function
svcSleepThread:
    svc     0x0A
    bx      lr

@ nn::fs::MountSaveData, hooked at 0x001D1300
.global ie4MountSaveDataOriginal
.type ie4MountSaveDataOriginal, %function
ie4MountSaveDataOriginal:
    push    {r3-r5, lr}
    ldr     pc, =0x001D1304

@ nn::fs::CommitSaveData, hooked at 0x001D1378
.global ie4CommitSaveDataOriginal
.type ie4CommitSaveDataOriginal, %function
ie4CommitSaveDataOriginal:
    push    {r4-r9, lr}
    ldr     pc, =0x001D137C

@ nn::fs::Unmount, hooked at 0x0050FAA8
.global ie4UnmountArchiveOriginal
.type ie4UnmountArchiveOriginal, %function
ie4UnmountArchiveOriginal:
    push    {r4-r8, lr}
    ldr     pc, =0x0050FAAC
.ltorg
