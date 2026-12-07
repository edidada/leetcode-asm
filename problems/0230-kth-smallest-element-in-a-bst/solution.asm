; LeetCode 230. Kth Smallest Element in a BST
; int kthSmallest(struct TreeNode *root, int k)
; 中序计数遍历。
;
; System V AMD64 ABI: rdi = root, esi = k

default rel

section .bss
align 4
kb_cnt:
    resd 1
kb_val:
    resd 1
kb_k:
    resd 1

section .text
global kthSmallest
kthSmallest:
    push    rbx
    mov     dword [rel kb_cnt], 0
    mov     dword [rel kb_val], 0
    mov     dword [rel kb_k], esi
    call    kb_walk
    mov     eax, dword [rel kb_val]
    pop     rbx
    ret

kb_walk:
    test    rdi, rdi
    jz      .ret
    mov     eax, dword [rel kb_cnt]
    cmp     eax, dword [rel kb_k]
    jge     .ret
    push    rbx
    mov     rbx, rdi
    mov     rdi, qword [rbx + 8]
    call    kb_walk
    mov     eax, dword [rel kb_cnt]
    cmp     eax, dword [rel kb_k]
    jge     .pop
    inc     eax
    mov     dword [rel kb_cnt], eax
    mov     ecx, dword [rbx]
    mov     dword [rel kb_val], ecx
.pop:
    mov     rdi, qword [rbx + 16]
    call    kb_walk
    pop     rbx
.ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
