; 214. Shortest Palindrome
; 从全长向下找最长回文前缀 k，答案 = reverse(s[k..n-1]) + s
default rel
extern malloc
section .text
global shortestPalindrome
shortestPalindrome:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    xor     r13d, r13d
.len:
    cmp     byte [r12 + r13], 0
    je      .lend
    inc     r13d
    jmp     .len
.lend:
    mov     ebx, r13d
.try:
    cmp     ebx, 1
    jle     .found
    xor     ecx, ecx
    mov     edx, ebx
    dec     edx
.chk:
    cmp     ecx, edx
    jge     .found
    movsxd  rax, ecx
    mov     r8b, [r12 + rax]
    movsxd  rax, edx
    cmp     r8b, [r12 + rax]
    jne     .shrink
    inc     ecx
    dec     edx
    jmp     .chk
.shrink:
    dec     ebx
    jmp     .try

.found:
    mov     r15d, r13d
    add     r15d, r13d
    sub     r15d, ebx
    movsxd  rdi, r15d
    inc     rdi
    call    malloc wrt ..plt
    mov     r14, rax

    mov     eax, r13d
    sub     eax, ebx
    xor     ecx, ecx
.pre:
    cmp     ecx, eax
    jge     .pred
    mov     edx, r13d
    dec     edx
    sub     edx, ecx
    movsxd  rdx, edx
    mov     r8b, [r12 + rdx]
    movsxd  r9, ecx
    mov     [r14 + r9], r8b
    inc     ecx
    jmp     .pre
.pred:
    mov     r10d, eax
    mov     ecx, ebx
.suf:
    cmp     ecx, r13d
    jge     .sufd
    mov     edx, ecx
    sub     edx, ebx
    add     edx, r10d
    movsxd  rax, ecx
    mov     r8b, [r12 + rax]
    movsxd  rdx, edx
    mov     [r14 + rdx], r8b
    inc     ecx
    jmp     .suf
.sufd:
    movsxd  rax, r15d
    mov     byte [r14 + rax], 0
    mov     rax, r14
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret