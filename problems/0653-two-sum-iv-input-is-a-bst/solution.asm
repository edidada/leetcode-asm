; LeetCode 653. Two Sum IV - Input is a BST
; bool findTarget(struct TreeNode *root, int k)
; 中序遍历把 BST 展平成升序数组，再用双指针找两数之和。
;
; TreeNode: val 0, left 8, right 16

default rel

section .text
global findTarget
findTarget:
    push    rbx
    push    rbp
    push    r12
    mov     r12d, esi               ; k
    mov     dword [rel n653], 0
    call    ino653
    xor     eax, eax                ; i
    mov     ecx, [rel n653]
    dec     ecx                     ; j
    lea     rdx, [rel buf653]
.loop:
    cmp     eax, ecx
    jge     .no
    mov     esi, [rdx+rax*4]
    add     esi, [rdx+rcx*4]
    cmp     esi, r12d
    je      .yes
    jl      .inc_i
    dec     ecx
    jmp     .loop
.inc_i:
    inc     eax
    jmp     .loop
.yes:
    mov     eax, 1
    jmp     .out
.no:
    xor     eax, eax
.out:
    pop     r12
    pop     rbp
    pop     rbx
    ret

ino653:
    test    rdi, rdi
    jz      .ret
    push    rbx
    push    rbp
    push    r12
    mov     rbx, rdi
    mov     rdi, [rbx+8]
    call    ino653
    mov     ecx, [rel n653]
    mov     eax, [rbx]
    lea     rdx, [rel buf653]
    mov     [rdx+rcx*4], eax
    inc     ecx
    mov     [rel n653], ecx
    mov     rdi, [rbx+16]
    call    ino653
    pop     r12
    pop     rbp
    pop     rbx
.ret:
    ret

section .bss
align 8
buf653: resd 10000
n653:   resd 1

section .note.GNU-stack noalloc noexec nowrite progbits