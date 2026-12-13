; 903. Valid Permutations for DI Sequence
; int numPermsDISequence(char *s)
; 滚动 DP：'I' 时 cur[j]=cur[j-1]+prev[j-1]，'D' 时 cur[j]=cur[j+1]+prev[j]（cur[i]=0），逐行取模。
default rel
section .bss
align 32
pv903: resd 1024
cv903: resd 1024
section .text
global numPermsDISequence
numPermsDISequence:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8
    mov     r12, rdi
    xor     ecx, ecx
.len:
    cmp     byte [r12 + rcx], 0
    je      .lend
    inc     ecx
    jmp     .len
.lend:
    lea     r13d, [rcx + 1]
    lea     r14, [rel pv903]
    lea     r15, [rel cv903]
    mov     dword [r14], 1
    mov     ebx, 1
.row:
    cmp     ebx, r13d
    jge     .rowd
    mov     eax, ebx
    dec     eax
    movsxd  rax, eax
    movzx   eax, byte [r12 + rax]
    cmp     eax, 73
    jne     .dec
    xor     ecx, ecx
    mov     dword [r15], 0
    mov     ecx, 1
.inc:
    cmp     ecx, ebx
    jg      .incd
    movsxd  rax, ecx
    mov     edx, [r15 + rax*4 - 4]
    mov     esi, [r14 + rax*4 - 4]
    add     edx, esi
    cmp     edx, 1000000007
    jl      .incn
    sub     edx, 1000000007
.incn:
    mov     [r15 + rax*4], edx
    inc     ecx
    jmp     .inc
.incd:
    jmp     .swap
.dec:
    movsxd  rax, ebx
    mov     dword [r15 + rax*4], 0
    mov     ecx, ebx
    dec     ecx
.dec2:
    test    ecx, ecx
    js      .swap
    movsxd  rax, ecx
    mov     edx, [r15 + rax*4 + 4]
    mov     esi, [r14 + rax*4]
    add     edx, esi
    cmp     edx, 1000000007
    jl      .decn
    sub     edx, 1000000007
.decn:
    mov     [r15 + rax*4], edx
    dec     ecx
    jmp     .dec2
.swap:
    mov     rax, r14
    mov     r14, r15
    mov     r15, rax
    inc     ebx
    jmp     .row
.rowd:
    xor     r8d, r8d
    xor     ecx, ecx
.sum:
    cmp     ecx, r13d
    jge     .sumd
    movsxd  rax, ecx
    mov     eax, [r14 + rax*4]
    add     r8d, eax
    cmp     r8d, 1000000007
    jl      .sumn
    sub     r8d, 1000000007
.sumn:
    inc     ecx
    jmp     .sum
.sumd:
    mov     eax, r8d
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
section .note.GNU-stack noalloc noexec nowrite progbits