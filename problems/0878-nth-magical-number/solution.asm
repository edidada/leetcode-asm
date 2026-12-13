; 878. Nth Magical Number
; int nthMagicalNumber(int n, int a, int b)
; 二分最小的 x 使 count(x)=x/a+x/b-x/lcm >= n，该 x 即第 n 个神奇数字。
default rel
section .text
global nthMagicalNumber
nthMagicalNumber:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12d, edi
    mov     r13d, esi
    mov     r14d, edx
    mov     eax, r13d
    mov     ecx, r14d
.gcd:
    test    ecx, ecx
    jz      .gcdd
    xor     edx, edx
    div     ecx
    mov     eax, ecx
    mov     ecx, edx
    jmp     .gcd
.gcdd:
    mov     ecx, eax
    mov     eax, r13d
    xor     edx, edx
    div     ecx
    imul    eax, r14d
    mov     r15d, eax
    mov     eax, r13d
    cmp     eax, r14d
    jle     .mn
    mov     eax, r14d
.mn:
    mov     ecx, r12d
    imul    rax, rcx
    mov     rbp, rax
    mov     ebx, 1
.loop:
    cmp     rbx, rbp
    jge     .done
    mov     r8, rbx
    add     r8, rbp
    shr     r8, 1
    mov     rax, r8
    xor     edx, edx
    mov     ecx, r13d
    div     rcx
    mov     r9, rax
    mov     rax, r8
    xor     edx, edx
    mov     ecx, r14d
    div     rcx
    add     r9, rax
    mov     rax, r8
    xor     edx, edx
    mov     ecx, r15d
    div     rcx
    sub     r9, rax
    movsxd  rax, r12d
    cmp     r9, rax
    jl      .less
    mov     rbp, r8
    jmp     .loop
.less:
    lea     rbx, [r8 + 1]
    jmp     .loop
.done:
    mov     rax, rbx
    mov     rcx, 1000000007
    xor     edx, edx
    div     rcx
    mov     eax, edx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
section .note.GNU-stack noalloc noexec nowrite progbits