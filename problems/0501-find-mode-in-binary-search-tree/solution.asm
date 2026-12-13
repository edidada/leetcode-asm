; LeetCode 501. Find Mode in Binary Search Tree
; int *findMode(struct TreeNode *root, int *returnSize)
;
; 中序收集有序序列，再统计最长连续段（众数可能多个）。

default rel

extern malloc

section .bss
align 4
v501: resd 10005
n501: resd 1

section .text

in501:
    test    rdi, rdi
    jz      .ret
    push    rbx
    mov     rbx, rdi
    mov     rdi, [rbx + 8]
    call    in501
    mov     eax, [rel n501]
    mov     edx, [rbx]
    lea     rcx, [rel v501]
    mov     [rcx + rax*4], edx
    inc     dword [rel n501]
    mov     rdi, [rbx + 16]
    call    in501
    pop     rbx
.ret:
    ret

global findMode
findMode:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     [rsp], rsi
    mov     dword [rel n501], 0
    call    in501

    lea     r12, [rel v501]
    mov     r13d, [rel n501]
    xor     r14d, r14d               ; 最大频次
    xor     ebx, ebx
.pass1:
    cmp     ebx, r13d
    jge     .pass1d
    mov     ecx, ebx
    mov     r8d, 1
.run1:
    lea     edx, [rcx + 1]
    cmp     edx, r13d
    jge     .run1d
    movsxd  rax, ecx
    movsxd  rdx, edx
    mov     esi, [r12 + rax*4]
    cmp     esi, [r12 + rdx*4]
    jne     .run1d
    inc     r8d
    inc     ecx
    jmp     .run1
.run1d:
    cmp     r8d, r14d
    jle     .n1
    mov     r14d, r8d
.n1:
    inc     ecx
    mov     ebx, ecx
    jmp     .pass1
.pass1d:
    xor     ebp, ebp                 ; 众数个数
    xor     ebx, ebx
.pass2:
    cmp     ebx, r13d
    jge     .pass2d
    mov     ecx, ebx
    mov     r8d, 1
.run2:
    lea     edx, [rcx + 1]
    cmp     edx, r13d
    jge     .run2d
    movsxd  rax, ecx
    movsxd  rdx, edx
    mov     esi, [r12 + rax*4]
    cmp     esi, [r12 + rdx*4]
    jne     .run2d
    inc     r8d
    inc     ecx
    jmp     .run2
.run2d:
    cmp     r8d, r14d
    jne     .n2
    inc     ebp
.n2:
    inc     ecx
    mov     ebx, ecx
    jmp     .pass2
.pass2d:
    movsxd  rdi, ebp
    shl     rdi, 2
    call    malloc wrt ..plt
    mov     r15, rax
    mov     rax, [rsp]
    mov     [rax], ebp

    xor     r9d, r9d
    xor     ebx, ebx
.pass3:
    cmp     ebx, r13d
    jge     .done
    mov     ecx, ebx
    mov     r8d, 1
.run3:
    lea     edx, [rcx + 1]
    cmp     edx, r13d
    jge     .run3d
    movsxd  rax, ecx
    movsxd  rdx, edx
    mov     esi, [r12 + rax*4]
    cmp     esi, [r12 + rdx*4]
    jne     .run3d
    inc     r8d
    inc     ecx
    jmp     .run3
.run3d:
    cmp     r8d, r14d
    jne     .n3
    movsxd  rax, ebx
    mov     esi, [r12 + rax*4]
    movsxd  rdx, r9d
    mov     [r15 + rdx*4], esi
    inc     r9d
.n3:
    inc     ecx
    mov     ebx, ecx
    jmp     .pass3
.done:
    mov     rax, r15
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret