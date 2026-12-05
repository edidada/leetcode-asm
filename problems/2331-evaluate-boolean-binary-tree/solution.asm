; LeetCode 2331. Evaluate Boolean Binary Tree
; bool evaluateTree(struct TreeNode *root)
; 叶子节点直接返回其布尔值；非叶子节点值为 2 表示 OR、3 表示 AND。
; 节点布局：int val; padding; struct TreeNode *left; struct TreeNode *right。
;
; System V AMD64 ABI: rdi = root, 返回值 al/eax

default rel

section .text
global evaluateTree
evaluateTree:
    push    rbx
    mov     rbx, rdi
    mov     eax, dword [rbx]
    cmp     eax, 2
    je      .or_node
    cmp     eax, 3
    je      .and_node
    pop     rbx                     ; 叶子：val 为 0 或 1
    ret

.or_node:
    mov     rdi, qword [rbx + 8]
    call    evaluateTree
    test    al, al
    jnz     .true_node
    mov     rdi, qword [rbx + 16]
    call    evaluateTree
    test    al, al
    jnz     .true_node
    xor     eax, eax
    pop     rbx
    ret

.and_node:
    mov     rdi, qword [rbx + 8]
    call    evaluateTree
    test    al, al
    jz      .false_node
    mov     rdi, qword [rbx + 16]
    call    evaluateTree
    test    al, al
    jz      .false_node
.true_node:
    mov     eax, 1
    pop     rbx
    ret

.false_node:
    xor     eax, eax
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
