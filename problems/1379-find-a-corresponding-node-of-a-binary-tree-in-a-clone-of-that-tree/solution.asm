; LeetCode 1379. Find a Corresponding Node of a Binary Tree in a Clone of That Tree
; struct TreeNode *getTargetCopy(struct TreeNode *original,
;                               struct TreeNode *cloned,
;                               struct TreeNode *target)
; 在克隆树中做迭代 DFS，找到与 target 值相同的节点并返回。
;
; TreeNode 布局：val 在偏移 0，left 在偏移 8，right 在偏移 16。
; System V AMD64 ABI: rdi = original, rsi = cloned, rdx = target

default rel

section .bss
align 8
target_stack:
    resq 20000

section .text
global getTargetCopy
getTargetCopy:
    mov     r8d, dword [rdx]        ; target->val
    lea     r9, [rel target_stack]
    xor     r10d, r10d              ; 栈顶

    mov     qword [r9 + r10*8], rsi
    inc     r10d

.loop:
    test    r10d, r10d
    jz      .not_found
    dec     r10d
    mov     rax, qword [r9 + r10*8]
    test    rax, rax
    jz      .loop

    cmp     dword [rax], r8d
    je      .found

    mov     rcx, qword [rax + 8]
    mov     qword [r9 + r10*8], rcx
    inc     r10d
    mov     rcx, qword [rax + 16]
    mov     qword [r9 + r10*8], rcx
    inc     r10d
    jmp     .loop

.found:
    ret

.not_found:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
