; LeetCode 1052. Grumpy Bookstore Owner
; int maxSatisfied(int* customers, int customersSize, int* grumpy, int grumpySize, int minutes)
;
; 本来就满意的客人直接累加；再用定长窗口找「生效 minutes 分钟」能多挽救多少人。

section .text
global maxSatisfied
maxSatisfied:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    mov     rbp, rdx
    mov     r13d, r8d
    xor     r14d, r14d
    xor     ecx, ecx
.b:
    cmp     ecx, r12d
    jge     .bd
    movsxd  rax, ecx
    cmp     dword [rbp + rax*4], 0
    jne     .bn
    add     r14d, [rbx + rax*4]
.bn:
    inc     ecx
    jmp     .b
.bd:
    xor     r15d, r15d
    xor     ecx, ecx
.w:
    cmp     ecx, r13d
    jge     .wd
    cmp     ecx, r12d
    jge     .wd
    movsxd  rax, ecx
    cmp     dword [rbp + rax*4], 0
    je      .wn
    add     r15d, [rbx + rax*4]
.wn:
    inc     ecx
    jmp     .w
.wd:
    mov     r8d, r15d
    mov     ecx, r13d
.s:
    cmp     ecx, r12d
    jge     .sd
    movsxd  rax, ecx
    cmp     dword [rbp + rax*4], 0
    je      .s1
    add     r15d, [rbx + rax*4]
.s1:
    mov     eax, ecx
    sub     eax, r13d
    movsxd  rax, eax
    cmp     dword [rbp + rax*4], 0
    je      .s2
    sub     r15d, [rbx + rax*4]
.s2:
    cmp     r15d, r8d
    jle     .s3
    mov     r8d, r15d
.s3:
    inc     ecx
    jmp     .s
.sd:
    mov     eax, r14d
    add     eax, r8d
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits