; LeetCode 495. Teemo Attacking
; int findPoisonedDuration(int *timeSeries, int timeSeriesSize, int duration)
; 相邻两次攻击的覆盖区间取 min(duration, 间隔)，末尾再补一个完整 duration。
;
; System V AMD64 ABI

default rel

section .text
global findPoisonedDuration
findPoisonedDuration:
    test    esi, esi
    jz      .zero
    xor     r8d, r8d
    xor     ecx, ecx
.loop:
    mov     r9d, ecx
    inc     r9d
    cmp     r9d, esi
    jge     .tail
    mov     r10d, dword [rdi + r9 * 4]
    sub     r10d, dword [rdi + rcx * 4]
    cmp     r10d, edx
    jle     .add
    mov     r10d, edx
.add:
    add     r8d, r10d
    inc     ecx
    jmp     .loop
.tail:
    add     r8d, edx
    mov     eax, r8d
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
