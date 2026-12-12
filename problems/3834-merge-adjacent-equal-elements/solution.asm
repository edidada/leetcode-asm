; LeetCode 3834. Merge Adjacent Equal Elements
; long long *mergeAdjacent(int *nums, int numsSize, int *returnSize)
; 用栈式合并：每来一个值 x，若栈顶与 x 相等就弹出并把栈顶累加到 x，重复；
; 否则把 x 入栈。合并顺序不影响最终结果。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .bss
align 8
ma_stack:   resq 100005

section .text
global mergeAdjacent
mergeAdjacent:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     r15, rdx                ; returnSize
    lea     r14, [rel ma_stack]
    xor     ebx, ebx                ; 栈内元素个数
    xor     ecx, ecx
.loop:
    cmp     ecx, r13d
    jge     .fin
    movsxd  r8, dword [r12 + rcx*4] ; 当前值
.merge:
    test    ebx, ebx
    jz      .push
    movsxd  rax, ebx
    mov     r9, [r14 + rax*8 - 8]
    cmp     r9, r8
    jne     .push
    add     r8, r9
    dec     ebx
    jmp     .merge
.push:
    movsxd  rax, ebx
    mov     [r14 + rax*8], r8
    inc     ebx
    inc     ecx
    jmp     .loop
.fin:
    mov     dword [r15], ebx
    mov     rax, r14
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits