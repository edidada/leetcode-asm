; LeetCode 1315. Sum of Nodes with Even-Valued Grandparent
; int sumEvenGrandparent(struct TreeNode* root)
;
; 自上而下 DFS，把「父节点是否偶数」「祖父节点是否偶数」作为参数下传。

section .text
global sumEvenGrandparent
sumEvenGrandparent:
    xor     esi, esi                  ; 父节点偶数
    xor     edx, edx                  ; 祖父节点偶数
    jmp     dfs15

; int dfs15(struct TreeNode* node, int parentEven, int grandEven)
dfs15:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi
    test    rbx, rbx
    jz      .zero

    mov     r12d, esi                 ; parentEven
    mov     r13d, edx                 ; grandEven
    xor     r14d, r14d                ; 累加

    test    r13d, r13d
    jz      .skip
    mov     eax, [rbx]
    add     r14d, eax
.skip:
    xor     r15d, r15d
    mov     eax, [rbx]
    test    eax, 1
    jnz     .odd
    mov     r15d, 1                   ; 本节点为偶数
.odd:
    mov     rdi, [rbx+8]
    mov     esi, r15d
    mov     edx, r12d
    call    dfs15
    add     r14d, eax
    mov     rdi, [rbx+16]
    mov     esi, r15d
    mov     edx, r12d
    call    dfs15
    add     r14d, eax

    mov     eax, r14d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret
.zero:
    xor     eax, eax
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits