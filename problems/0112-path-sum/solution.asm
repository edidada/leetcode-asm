; LeetCode 112. Path Sum
; bool hasPathSum(struct TreeNode *root, int targetSum)
; 递归时把 targetSum 减去当前结点值，叶子处判断剩余值是否等于结点值。
;
; System V AMD64 ABI

default rel

section .text
global hasPathSum
hasPathSum:
    test    rdi, rdi
    jz      .no
    mov     rax, qword [rdi + 8]
    mov     rcx, qword [rdi + 16]
    test    rax, rax
    jnz     .recurse
    test    rcx, rcx
    jnz     .recurse
    mov     eax, dword [rdi]
    cmp     eax, esi
    sete    al
    movzx   eax, al
    ret
.recurse:
    push    rbx
    push    r12
    sub     rsp, 8
    mov     rbx, rdi
    mov     r12d, esi
    mov     eax, dword [rbx]
    sub     r12d, eax
    mov     rdi, qword [rbx + 8]
    test    rdi, rdi
    jz      .right
    mov     esi, r12d
    call    hasPathSum
    test    eax, eax
    jnz     .yes
.right:
    mov     rdi, qword [rbx + 16]
    test    rdi, rdi
    jz      .no2
    mov     esi, r12d
    call    hasPathSum
    test    eax, eax
    jnz     .yes
.no2:
    xor     eax, eax
    jmp     .out
.yes:
    mov     eax, 1
.out:
    add     rsp, 8
    pop     r12
    pop     rbx
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
