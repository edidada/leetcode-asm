; LeetCode 1022. Sum of Root To Leaf Binary Numbers
; int sumRootToLeaf(struct TreeNode *root)
; 前序递归把路径值左移一位再加上当前位，叶子处返回该值。
;
; System V AMD64 ABI

default rel

section .text
global sumRootToLeaf
sumRootToLeaf:
    xor     esi, esi
    jmp     leaf_sum

leaf_sum:
    test    rdi, rdi
    jz      .zero
    add     esi, esi
    mov     eax, dword [rdi]
    add     esi, eax
    mov     rax, qword [rdi + 8]
    mov     rcx, qword [rdi + 16]
    test    rax, rax
    jnz     .has_child
    test    rcx, rcx
    jnz     .has_child
    mov     eax, esi
    ret
.has_child:
    push    rbx
    push    r12
    sub     rsp, 8
    mov     rbx, rdi
    mov     r12d, esi
    mov     dword [rsp], 0
    mov     rdi, qword [rbx + 8]
    test    rdi, rdi
    jz      .right
    mov     esi, r12d
    call    leaf_sum
    mov     dword [rsp], eax
.right:
    mov     rdi, qword [rbx + 16]
    test    rdi, rdi
    jz      .sum_done
    mov     esi, r12d
    call    leaf_sum
    add     eax, dword [rsp]
    jmp     .out
.sum_done:
    mov     eax, dword [rsp]
.out:
    add     rsp, 8
    pop     r12
    pop     rbx
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
