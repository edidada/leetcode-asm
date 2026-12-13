; 866. Prime Palindrome
; int primePalindrome(int n)
; 从 n 起逐个枚举：先判回文（便宜），再试除判素数。n <= 1e8 时枚举量可接受。
default rel
section .text
global primePalindrome
primePalindrome:
    push    rbx
    push    r12
    push    r13
    mov     r12d, edi
    cmp     r12d, 2
    jge     .next
    mov     r12d, 2
.next:
    mov     eax, r12d
    xor     r13d, r13d
.rev:
    test    eax, eax
    jz      .revd
    mov     ecx, 10
    xor     edx, edx
    div     ecx
    imul    r13d, r13d, 10
    add     r13d, edx
    jmp     .rev
.revd:
    cmp     r13d, r12d
    jne     .inc
    mov     r8d, 2
.pt:
    mov     eax, r8d
    imul    eax, r8d
    cmp     eax, r12d
    jg      .hit
    mov     eax, r12d
    xor     edx, edx
    div     r8d
    test    edx, edx
    jz      .inc
    inc     r8d
    jmp     .pt
.hit:
    mov     eax, r12d
    pop     r13
    pop     r12
    pop     rbx
    ret
.inc:
    inc     r12d
    jmp     .next
section .note.GNU-stack noalloc noexec nowrite progbits