
; LeetCode 107. Binary Tree Level Order Traversal II
; int **levelOrderBottom(struct TreeNode *root, int *returnSize, int **returnColumnSizes)

default rel

extern malloc

%define MAXQ 8192
%define MAXROW 4096

section .bss
align 8
bfs_q1:   resq MAXQ
bfs_q2:   resq MAXQ
bfs_cur:  resq 1
bfs_nxt:  resq 1
bfs_nc:   resd 1
bfs_row:  resq 1
bfs_rc:   resd 1

section .text

global levelOrderBottom
levelOrderBottom:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r14, rdi                 ; root
    mov     r12, rsi                 ; returnSize
    mov     r13, rdx                 ; returnColumnSizes

    mov     edi, MAXROW * 8
    call    malloc wrt ..plt
    mov     rbx, rax
    mov     edi, MAXROW * 4
    call    malloc wrt ..plt
    mov     rbp, rax
    mov     dword [rel bfs_rc], 0

    test    r14, r14
    jz      .done

    lea     rax, [rel bfs_q1]
    mov     [rel bfs_cur], rax
    lea     rax, [rel bfs_q2]
    mov     [rel bfs_nxt], rax
    mov     rax, [rel bfs_cur]
    mov     [rax], r14
    mov     dword [rel bfs_nc], 1

.level:
    mov     ecx, [rel bfs_nc]
    test    ecx, ecx
    jz      .done
    mov     edi, ecx
    shl     edi, 2
    call    malloc wrt ..plt
    mov     [rel bfs_row], rax
    mov     edx, [rel bfs_rc]
    movsxd  rdx, edx
    mov     [rbx + rdx*8], rax
    mov     eax, [rel bfs_nc]
    mov     [rbp + rdx*4], eax

    mov     r15, [rel bfs_row]
    mov     r10, [rel bfs_cur]
    mov     r11, [rel bfs_nxt]
    xor     r8d, r8d
    xor     r9d, r9d
.child:
    cmp     r8d, [rel bfs_nc]
    jge     .child_done
    movsxd  rcx, r8d
    mov     rax, [r10 + rcx*8]
    mov     edx, [rax]
    mov     [r15 + rcx*4], edx
    mov     rdx, [rax + 8]
    test    rdx, rdx
    jz      .noright
    movsxd  rcx, r9d
    mov     [r11 + rcx*8], rdx
    inc     r9d
.noright:
    mov     rdx, [rax + 16]
    test    rdx, rdx
    jz      .nextn
    movsxd  rcx, r9d
    mov     [r11 + rcx*8], rdx
    inc     r9d
.nextn:
    inc     r8d
    jmp     .child
.child_done:
    mov     rax, [rel bfs_cur]
    mov     rdx, [rel bfs_nxt]
    mov     [rel bfs_cur], rdx
    mov     [rel bfs_nxt], rax
    mov     [rel bfs_nc], r9d
    inc     dword [rel bfs_rc]
    jmp     .level

.done:    ; 整体行序反转
    xor     r8d, r8d
    mov     r9d, [rel bfs_rc]
    dec     r9d
    mov     r10d, [rel bfs_rc]
.bot:
    cmp     r8d, r9d
    jge     .botd
    movsxd  rcx, r8d
    movsxd  rdx, r9d
    mov     rax, [rbx + rcx*8]
    mov     rdi, [rbx + rdx*8]
    mov     [rbx + rcx*8], rdi
    mov     [rbx + rdx*8], rax
    mov     eax, [rbp + rcx*4]
    mov     edi, [rbp + rdx*4]
    mov     [rbp + rcx*4], edi
    mov     [rbp + rdx*4], eax
    inc     r8d
    dec     r9d
    jmp     .bot
.botd:
    mov     eax, [rel bfs_rc]
    mov     [r12], eax
    mov     [r13], rbp
    mov     rax, rbx

    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
