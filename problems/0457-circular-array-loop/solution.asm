; LeetCode 457. Circular Array Loop
; bool circularArrayLoop(int *nums, int numsSize)
; 以每个下标为起点按同号方向行走，回到起点且步数 > 1 即存在环；
; 自环（next == cur）与方向改变都视为失败。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 al

default rel

section .text
global circularArrayLoop
circularArrayLoop:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    xor     r14d, r14d
.outer:
    cmp     r14d, r13d
    jge     .ret0
    mov     ebx, r14d
    xor     ebp, ebp
    movsxd  rcx, r14d
    mov     r15d, [r12 + rcx*4]
    test    r15d, r15d
    jg      .pos
    mov     r15d, -1
    jmp     .go
.pos:
    mov     r15d, 1
.go:
.loop:
    movsxd  rcx, ebx
    mov     eax, [r12 + rcx*4]
    test    eax, eax
    jg      .vpos
    mov     edx, -1
    jmp     .scmp
.vpos:
    mov     edx, 1
.scmp:
    cmp     edx, r15d
    jne     .brk
    mov     edx, ebx
    add     edx, eax
    mov     eax, edx
    cdq
    idiv    r13d
    test    edx, edx
    jge     .nz
    add     edx, r13d
.nz:
    cmp     edx, ebx
    je      .brk
    mov     ebx, edx
    inc     ebp
    cmp     ebx, r14d
    jne     .cont
    cmp     ebp, 1
    jle     .brk
    mov     eax, 1
    jmp     .ret
.cont:
    cmp     ebp, r13d
    jg      .brk
    jmp     .loop
.brk:
    inc     r14d
    jmp     .outer
.ret0:
    xor     eax, eax
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
