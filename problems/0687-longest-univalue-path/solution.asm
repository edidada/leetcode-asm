; LeetCode 687. Longest Univalue Path
; int longestUnivaluePath(struct TreeNode *root)
; 后序遍历：dfs 返回「以该节点为起点向下延伸的同值路径长度」，
; 顶点处的候选答案为左右两条向下路径之和，用全局变量记录最大值。
;
; TreeNode: val@0, left@8, right@16
; System V AMD64 ABI: rdi = root, 返回值 eax

default rel

section .text
global longestUnivaluePath
longestUnivaluePath:
    mov     dword [rel g687], 0
    test    rdi, rdi
    jz      .zero
    call    dfs687
    mov     eax, [rel g687]
    ret
.zero:
    xor     eax, eax
    ret

dfs687:
    test    rdi, rdi
    jz      .r0
    push    rbx
    push    r12
    push    r13
    push    r14
    sub     rsp, 8
    mov     rbx, rdi
    xor     r12d, r12d
    xor     r13d, r13d
    mov     r14, [rbx + 8]
    test    r14, r14
    jz      .l0
    mov     rdi, r14
    call    dfs687
    mov     r12d, eax
    mov     ecx, [rbx]
    cmp     ecx, [r14]
    je      .l1
.l0:
    xor     r12d, r12d
.l1:
    mov     r14, [rbx + 16]
    test    r14, r14
    jz      .r0b
    mov     rdi, r14
    call    dfs687
    mov     r13d, eax
    mov     ecx, [rbx]
    cmp     ecx, [r14]
    je      .r1
.r0b:
    xor     r13d, r13d
.r1:
    mov     eax, r12d
    add     eax, r13d
    mov     ecx, [rel g687]
    cmp     eax, ecx
    jle     .nb
    mov     [rel g687], eax
.nb:
    mov     eax, r12d
    cmp     eax, r13d
    jge     .mx
    mov     eax, r13d
.mx:
    inc     eax
    add     rsp, 8
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret
.r0:
    xor     eax, eax
    ret

section .bss
g687: resd 1

section .note.GNU-stack noalloc noexec nowrite progbits
