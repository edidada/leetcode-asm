; LeetCode 1249. Minimum Remove to Make Valid Parentheses
; char* minRemoveToMakeValid(char* s)
;
; 栈记录未匹配的 '(' 位置；遇到 ')' 且栈空则该 ')' 标记删除。
; 最后栈里剩下的 '(' 全部标记删除，再把保留字符压实到原缓冲区。

section .bss
align 8
mr_stack: resd 100005
mr_del:   resb 100005

section .text
global minRemoveToMakeValid
minRemoveToMakeValid:
    push    rbx
    push    r12
    push    r13

    mov     rbx, rdi
    xor     r12d, r12d                ; 长度
.l1:
    movzx   eax, byte [rbx + r12]
    test    al, al
    je      .l1d
    inc     r12d
    jmp     .l1
.l1d:
    lea     rdi, [rel mr_del]
    mov     ecx, r12d
    xor     eax, eax
    rep stosb

    lea     r13, [rel mr_stack]
    xor     r8d, r8d                  ; 栈深
    xor     ecx, ecx
.l2:
    cmp     ecx, r12d
    jge     .l2d
    movzx   eax, byte [rbx + rcx]
    cmp     al, 40
    jne     .r
    movsxd  rdx, r8d
    mov     [r13 + rdx*4], ecx
    inc     r8d
    jmp     .n
.r:
    cmp     al, 41
    jne     .n
    test    r8d, r8d
    jz      .markdel
    dec     r8d
    jmp     .n
.markdel:
    lea     rdi, [rel mr_del]
    movsxd  rdx, ecx
    mov     byte [rdi + rdx], 1
.n:
    inc     ecx
    jmp     .l2
.l2d:
    xor     ecx, ecx
.l3:
    cmp     ecx, r8d
    jge     .l3d
    movsxd  rdx, ecx
    mov     eax, [r13 + rdx*4]
    lea     rdi, [rel mr_del]
    cdqe
    mov     byte [rdi + rax], 1
    inc     ecx
    jmp     .l3
.l3d:
    xor     r9d, r9d
    xor     ecx, ecx
.l4:
    cmp     ecx, r12d
    jge     .l4d
    lea     rdi, [rel mr_del]
    movsxd  rdx, ecx
    cmp     byte [rdi + rdx], 0
    jne     .l4n
    movzx   eax, byte [rbx + rdx]
    movsxd  r10, r9d
    mov     [rbx + r10], al
    inc     r9d
.l4n:
    inc     ecx
    jmp     .l4
.l4d:
    movsxd  r10, r9d
    mov     byte [rbx + r10], 0
    mov     rax, rbx
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits