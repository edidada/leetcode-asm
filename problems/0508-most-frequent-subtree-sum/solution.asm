; LeetCode 508. Most Frequent Subtree Sum
; int *findFrequentTreeSum(struct TreeNode *root, int *returnSize)
; 后序递归求所有子树和，再统计出现次数最多的和。
;
; System V AMD64 ABI: rdi = root, rsi = returnSize, 返回值 rax

default rel

section .text
global findFrequentTreeSum
findFrequentTreeSum:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24
    mov     [rsp + 8], rsi
    mov     dword [rel cnt508], 0
    call    sum508
    mov     ebp, [rel cnt508]
    mov     [rsp + 16], ebp
    lea     r14, [rel arr508]
    xor     r15d, r15d
    xor     ebx, ebx
.f1:
    cmp     ebx, ebp
    jge     .f1d
    movsxd  rax, ebx
    mov     r8d, [r14 + rax*4]
    xor     ecx, ecx
    xor     edx, edx
.c1:
    cmp     edx, ebp
    jge     .c1d
    movsxd  r9, edx
    cmp     [r14 + r9*4], r8d
    jne     .c1n
    inc     ecx
.c1n:
    inc     edx
    jmp     .c1
.c1d:
    cmp     ecx, r15d
    jle     .f1n
    mov     r15d, ecx
.f1n:
    inc     ebx
    jmp     .f1
.f1d:
    lea     r12, [rel res508]
    xor     ebx, ebx
    xor     r13d, r13d
.f2:
    cmp     ebx, ebp
    jge     .f2d
    movsxd  rax, ebx
    mov     r8d, [r14 + rax*4]
    xor     edx, edx
.dup:
    cmp     edx, ebx
    jge     .dupd
    movsxd  r9, edx
    cmp     [r14 + r9*4], r8d
    je      .f2n
    inc     edx
    jmp     .dup
.dupd:
    xor     ecx, ecx
    xor     edx, edx
.c2:
    cmp     edx, ebp
    jge     .c2d
    movsxd  r9, edx
    cmp     [r14 + r9*4], r8d
    jne     .c2n
    inc     ecx
.c2n:
    inc     edx
    jmp     .c2
.c2d:
    cmp     ecx, r15d
    jne     .f2n
    movsxd  rax, r13d
    mov     [r12 + rax*4], r8d
    inc     r13d
.f2n:
    inc     ebx
    jmp     .f2
.f2d:
    mov     rdx, [rsp + 8]
    mov     [rdx], r13d
    mov     rax, r12
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

sum508:
    test    rdi, rdi
    jz      .zero
    push    rbx
    push    rbp
    mov     rbx, rdi
    mov     rdi, [rbx + 8]
    call    sum508
    mov     ebp, eax
    mov     rdi, [rbx + 16]
    call    sum508
    add     ebp, eax
    add     ebp, [rbx]
    mov     ecx, [rel cnt508]
    lea     rdx, [rel arr508]
    movsxd  rcx, ecx
    mov     [rdx + rcx*4], ebp
    inc     dword [rel cnt508]
    mov     eax, ebp
    pop     rbp
    pop     rbx
    ret
.zero:
    xor     eax, eax
    ret

section .bss
cnt508: resd 1
arr508: resd 10005
res508: resd 10005

section .note.GNU-stack noalloc noexec nowrite progbits
