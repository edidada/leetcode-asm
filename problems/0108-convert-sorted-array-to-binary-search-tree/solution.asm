; LeetCode 108. Convert Sorted Array to Binary Search Tree
; struct TreeNode *sortedArrayToBST(int *nums, int numsSize)
; 取中点作为根，递归构造左右子树，天然保证高度平衡；结点来自静态对象池。
;
; System V AMD64 ABI

default rel

section .bss
align 8
bst_next:
    resq 1
bst_pool:
    resb 24 * 10001

section .text
global sortedArrayToBST
sortedArrayToBST:
    mov     qword [rel bst_next], 0
    mov     edx, esi
    dec     edx
    xor     esi, esi
    jmp     bst_build

bst_build:
    cmp     esi, edx
    jg      .none
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, edx
    mov     r14d, r12d
    add     r14d, r13d
    sar     r14d, 1
    mov     rax, qword [rel bst_next]
    inc     qword [rel bst_next]
    imul    rax, rax, 24
    lea     r15, [rel bst_pool]
    add     r15, rax
    movsxd  rcx, r14d
    mov     edx, dword [rbx + rcx * 4]
    mov     dword [r15], edx
    mov     qword [r15 + 8], 0
    mov     qword [r15 + 16], 0
    mov     rdi, rbx
    mov     esi, r12d
    mov     edx, r14d
    dec     edx
    call    bst_build
    mov     qword [r15 + 8], rax
    mov     rdi, rbx
    mov     esi, r14d
    inc     esi
    mov     edx, r13d
    call    bst_build
    mov     qword [r15 + 16], rax
    mov     rax, r15
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret
.none:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
