; 823. Binary Trees With Factors
; int numFactoredBinaryTrees(int *arr, int arrSize)
; 排序后 dp[i] = 1 + sum dp[j]*dp[k]（a[j]*a[k]=a[i]），结果对 1e9+7 取模。
default rel
section .bss
a823:  resd 1100
dp823: resd 1100
section .text
global numFactoredBinaryTrees
numFactoredBinaryTrees:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    lea     r14, [rel a823]
    lea     r15, [rel dp823]
    xor     ecx, ecx
.cp:
    cmp     ecx, r13d
    jge     .i0
    movsxd  rax, ecx
    mov     edx, [r12 + rax*4]
    mov     r10d, ecx
.ci:
    test    r10d, r10d
    jz      .cp2
    movsxd  r11, r10d
    dec     r11
    mov     eax, [r14 + r11*4]
    cmp     eax, edx
    jle     .cp2
    mov     [r14 + r11*4 + 4], eax
    dec     r10d
    jmp     .ci
.cp2:
    movsxd  r11, r10d
    mov     [r14 + r11*4], edx
    inc     ecx
    jmp     .cp
.i0:
    xor     ecx, ecx
    xor     ebp, ebp
.i:
    cmp     ecx, r13d
    jge     .done
    mov     r11d, 1
    xor     r10d, r10d
.j:
    cmp     r10d, ecx
    jge     .idp
    movsxd  rax, r10d
    mov     ebx, [r14 + rax*4]
    movsxd  rax, ecx
    mov     eax, [r14 + rax*4]
    xor     edx, edx
    div     ebx
    test    edx, edx
    jnz     .jn
    mov     r8d, eax
    xor     r9d, r9d
    mov     ebx, ecx
.bs:
    cmp     r9d, ebx
    jg      .jn
    mov     esi, r9d
    add     esi, ebx
    sar     esi, 1
    movsxd  rax, esi
    mov     edi, [r14 + rax*4]
    cmp     edi, r8d
    je      .fd
    jl      .lo
    lea     ebx, [rsi - 1]
    jmp     .bs
.lo:
    lea     r9d, [rsi + 1]
    jmp     .bs
.fd:
    movsxd  rax, r10d
    mov     eax, [r15 + rax*4]
    movsxd  rsi, esi
    mov     edi, [r15 + rsi*4]
    imul    rax, rdi
    mov     rdi, 1000000007
    xor     edx, edx
    div     rdi
    add     r11d, edx
    cmp     r11d, 1000000007
    jl      .jn
    sub     r11d, 1000000007
.jn:
    inc     r10d
    jmp     .j
.idp:
    inc     r11d
    cmp     r11d, 1000000007
    jl      .st
    sub     r11d, 1000000007
.st:
    movsxd  rax, ecx
    mov     [r15 + rax*4], r11d
    mov     eax, r11d
    add     rbp, rax
    mov     rax, rbp
    xor     edx, edx
    mov     rdi, 1000000007
    div     rdi
    mov     rbp, rdx
    inc     ecx
    jmp     .i
.done:
    mov     eax, ebp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
section .note.GNU-stack noalloc noexec nowrite progbits