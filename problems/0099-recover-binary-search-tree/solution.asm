; LeetCode 99. Recover Binary Search Tree
; void recoverTree(struct TreeNode *root)

default rel

section .bss
align 8
sb_nodes: resq 4096
sb_cnt:   resd 1

section .text

; void r9_walk(struct TreeNode *node)
r9_walk:
    test    rdi, rdi
    jz      .out
    push    rbx
    mov     rbx, rdi
    mov     rdi, [rbx + 8]
    call    r9_walk
    mov     eax, [rel sb_cnt]
    lea     rcx, [rel sb_nodes]
    movsxd  rdx, eax
    mov     [rcx + rdx*8], rbx
    inc     eax
    mov     [rel sb_cnt], eax
    mov     rdi, [rbx + 16]
    call    r9_walk
    pop     rbx
.out:
    ret

global recoverTree
recoverTree:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     dword [rel sb_cnt], 0
    call    r9_walk

    mov     r12d, -1                 ; first index
    mov     r13d, -1                 ; second index
    xor     r15d, r15d               ; prev set flag
    mov     r11, 0                   ; prev node
    xor     ebx, ebx
    mov     r10d, [rel sb_cnt]
    lea     r9, [rel sb_nodes]
.scan:
    cmp     ebx, r10d
    jge     .scan_done
    movsxd  rcx, ebx
    mov     rax, [r9 + rcx*8]
    test    r15d, r15d
    jz      .setprev
    mov     edx, [r11]
    cmp     edx, [rax]
    jle     .setprev
    cmp     r12d, -1
    jne     .have_first
    lea     r12d, [ebx - 1]
.have_first:
    mov     r13d, ebx
.setprev:
    mov     r11, rax
    mov     r15d, 1
    inc     ebx
    jmp     .scan
.scan_done:
    cmp     r12d, 0
    jl      .done
    cmp     r13d, 0
    jl      .done
    lea     r9, [rel sb_nodes]
    movsxd  rcx, r12d
    mov     rax, [r9 + rcx*8]
    movsxd  rcx, r13d
    mov     rdx, [r9 + rcx*8]
    mov     ecx, [rax]
    mov     edi, [rdx]
    mov     [rax], edi
    mov     [rdx], ecx
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
