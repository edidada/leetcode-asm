; LeetCode 565. Array Nesting
; int arrayNesting(int *nums, int numsSize)
; 每个下标出发都是一条环，找最长环长度。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global arrayNesting
arrayNesting:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    lea     r14, [rel vis565]
    xor     eax, eax
.z:
    cmp     eax, r13d
    jge     .zd
    mov     byte [r14 + rax], 0
    inc     eax
    jmp     .z
.zd:
    xor     r15d, r15d              ; best
    xor     ebx, ebx                ; i
.outer:
    cmp     ebx, r13d
    jge     .done
    cmp     byte [r14 + rbx], 0
    jne     .nexti
    xor     ebp, ebp                ; 当前环长度
    mov     eax, ebx                ; j
.walk:
    movsxd  rdx, eax
    cmp     byte [r14 + rdx], 0
    jne     .walked
    mov     byte [r14 + rdx], 1
    inc     ebp
    mov     eax, [r12 + rdx*4]
    jmp     .walk
.walked:
    cmp     ebp, r15d
    jle     .nexti
    mov     r15d, ebp
.nexti:
    inc     ebx
    jmp     .outer
.done:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .bss
vis565: resb 100002

section .note.GNU-stack noalloc noexec nowrite progbits