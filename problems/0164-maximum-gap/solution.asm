; LeetCode 164. Maximum Gap
; int maximumGap(int *nums, int numsSize)
;
; 复制数组后 qsort，再取相邻最大差值。

default rel

section .bss
align 8
buf164: resd 100005

section .text

extern qsort

global maximumGap
maximumGap:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    mov     r12, rdi
    mov     r13d, esi
    cmp     r13d, 2
    jge     .go
    xor     eax, eax
    jmp     .ret
.go:
    lea     r14, [buf164]
    xor     ecx, ecx
.cp:
    cmp     ecx, r13d
    jge     .cpd
    mov     eax, [r12 + rcx*4]
    mov     [r14 + rcx*4], eax
    inc     ecx
    jmp     .cp
.cpd:
    mov     rdi, r14
    mov     rsi, r13
    mov     edx, 4
    lea     rcx, [cmp_gap]
    call    qsort wrt ..plt
    xor     ebx, ebx
    xor     ebp, ebp
.sc:
    lea     eax, [rbx + 1]
    cmp     eax, r13d
    jge     .scd
    mov     ecx, [r14 + rax*4]
    sub     ecx, [r14 + rbx*4]
    cmp     ecx, ebp
    jle     .scn
    mov     ebp, ecx
.scn:
    mov     ebx, eax
    jmp     .sc
.scd:
    mov     eax, ebp
.ret:
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

cmp_gap:
    mov     eax, [rdi]
    cmp     eax, [rsi]
    jl      .lt
    jg      .gt
    xor     eax, eax
    ret
.lt:
    mov     eax, -1
    ret
.gt:
    mov     eax, 1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits