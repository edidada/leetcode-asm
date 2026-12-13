; LeetCode 623. Add One Row to Tree
; struct TreeNode *addOneRow(struct TreeNode *root, int val, int depth)
;
; depth==1 时新建根；否则递归到目标层的父结点，插入新的一层。

default rel

section .text
extern malloc

global addOneRow
addOneRow:
    push    rbx
    push    r12
    push    r13
    sub     rsp, 16

    mov     r12, rdi
    mov     r13d, esi
    mov     ebx, edx

    cmp     ebx, 1
    jne     .down
    mov     edi, 24
    call    malloc wrt ..plt
    mov     dword [rax], r13d
    mov     [rax + 8], r12
    mov     qword [rax + 16], 0
    jmp     .out

.down:
    mov     rdi, r12
    mov     esi, r13d
    mov     edx, ebx
    call    p623_rec
    mov     rax, r12
.out:
    add     rsp, 16
    pop     r13
    pop     r12
    pop     rbx
    ret

; rdi=node, esi=val, edx=depth
p623_rec:
    push    rbx
    push    r12
    push    r13
    sub     rsp, 16

    mov     r12, rdi
    mov     r13d, esi
    mov     ebx, edx
    test    r12, r12
    jz      .out

    cmp     ebx, 2
    jne     .deeper
    ; 插入到左右孩子之上
    mov     rdi, [r12 + 8]
    test    rdi, rdi
    jz      .right
    mov     [rsp + 0], rdi
    mov     edi, 24
    call    malloc wrt ..plt
    mov     dword [rax], r13d
    mov     rcx, [rsp + 0]
    mov     [rax + 8], rcx
    mov     qword [rax + 16], 0
    mov     [r12 + 8], rax
.right:
    mov     rdi, [r12 + 16]
    test    rdi, rdi
    jz      .out
    mov     [rsp + 0], rdi
    mov     edi, 24
    call    malloc wrt ..plt
    mov     dword [rax], r13d
    mov     rcx, [rsp + 0]
    mov     [rax + 8], rcx
    mov     qword [rax + 16], 0
    mov     [r12 + 16], rax
    jmp     .out
.deeper:
    mov     rdi, [r12 + 8]
    test    rdi, rdi
    jz      .r2
    mov     esi, r13d
    lea     edx, [rbx - 1]
    call    p623_rec
.r2:
    mov     rdi, [r12 + 16]
    test    rdi, rdi
    jz      .out
    mov     esi, r13d
    lea     edx, [rbx - 1]
    call    p623_rec
.out:
    add     rsp, 16
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits