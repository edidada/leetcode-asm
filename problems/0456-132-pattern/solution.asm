; LeetCode 456. 132 Pattern
; bool find132pattern(int *nums, int numsSize)
; 从右往左扫描，用单调栈维护候选的 “3”，third 记录已弹出的最大 “2”。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global find132pattern
find132pattern:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    cmp     r13d, 3
    jl      .no
    lea     r14, [rel stk456]
    xor     r15d, r15d              ; 栈内元素个数
    mov     ebp, 0x80000000         ; third
    mov     ebx, r13d
    dec     ebx
.loop:
    test    ebx, ebx
    js      .no
    mov     eax, [r12 + rbx*4]
    cmp     eax, ebp
    jl      .yes
.pop:
    test    r15d, r15d
    jz      .push
    mov     edx, [r14 + r15*4 - 4]
    cmp     eax, edx
    jle     .push
    mov     ebp, edx
    dec     r15d
    jmp     .pop
.push:
    mov     [r14 + r15*4], eax
    inc     r15d
    dec     ebx
    jmp     .loop
.yes:
    mov     eax, 1
    jmp     .ret
.no:
    xor     eax, eax
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .bss
stk456: resd 262144

section .note.GNU-stack noalloc noexec nowrite progbits