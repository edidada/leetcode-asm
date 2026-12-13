; LeetCode 220. Contains Duplicate III
; bool containsNearbyAlmostDuplicate(int *nums, int numsSize, int indexDiff, int valueDiff)
;
; 暴力滑窗：对每个 i 只与 i+1..i+indexDiff 比较，差值用 64 位计算绝对值。

default rel

section .text

global containsNearbyAlmostDuplicate
containsNearbyAlmostDuplicate:
    movsxd  r11, ecx
    xor     r8d, r8d
.oi:
    cmp     r8d, esi
    jge     .no
    mov     r10d, r8d
    add     r10d, edx
    cmp     r10d, esi
    jl      .lmt
    lea     r10d, [rsi - 1]
.lmt:
    lea     r9d, [r8 + 1]
.oj:
    cmp     r9d, r10d
    jg      .oin
    movsxd  rax, dword [rdi + r8*4]
    movsxd  rcx, dword [rdi + r9*4]
    sub     rax, rcx
    jns     .ab
    neg     rax
.ab:
    cmp     rax, r11
    jle     .yes
    inc     r9d
    jmp     .oj
.oin:
    inc     r8d
    jmp     .oi
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits