; LeetCode 3719. Longest Balanced Subarray I
; int longestBalanced(int* nums, int numsSize)
;
default rel

section .bss
align 4
ls9:    resd 100005

section .text
global longestBalanced
longestBalanced:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12d, esi
    mov     r13, rdi
    lea     rdi, [rel ls9]
    mov     ecx, 100005
    xor     eax, eax
    rep stosd
    xor     r8d, r8d
    xor     r9d, r9d
.ol:
    cmp     r8d, r12d
    jge     .od
    mov     r11d, r8d
    inc     r11d
    mov     ebx, r8d
    xor     r10d, r10d
    xor     ebp, ebp
.ir:
    cmp     ebx, r12d
    jge     .nol
    movsxd  rax, ebx
    mov     eax, [r13 + rax*4]
    lea     rsi, [rel ls9]
    movsxd  rdx, eax
    cmp     [rsi + rdx*4], r11d
    je      .seen
    mov     [rsi + rdx*4], r11d
    test    eax, 1
    jnz     .odd
    inc     r10d
    jmp     .seen
.odd:
    inc     ebp
.seen:
    cmp     r10d, ebp
    jne     .nxt
    mov     eax, ebx
    sub     eax, r8d
    inc     eax
    cmp     eax, r9d
    jle     .nxt
    mov     r9d, eax
.nxt:
    inc     ebx
    jmp     .ir
.nol:
    inc     r8d
    jmp     .ol
.od:
    mov     eax, r9d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
