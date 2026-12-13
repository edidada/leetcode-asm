; 820. Short Encoding of Words
; int minimumLengthEncoding(char **words, int wordsSize)
; 预存每词长度；逐词检查是否为某个更长词的真后缀，不是则累加 len+1。
default rel
section .bss
align 32
ln820: resd 2048
section .text
global minimumLengthEncoding
minimumLengthEncoding:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8
    mov     r12, rdi
    mov     r13d, esi
    lea     r14, [rel ln820]
    xor     ecx, ecx
.llc:
    cmp     ecx, r13d
    jge     .llcd
    movsxd  rax, ecx
    mov     rdx, [r12 + rax*8]
    xor     esi, esi
.lls:
    cmp     byte [rdx + rsi], 0
    je      .llsd
    inc     esi
    jmp     .lls
.llsd:
    mov     [r14 + rax*4], esi
    inc     ecx
    jmp     .llc
.llcd:
    xor     r8d, r8d
    xor     ebx, ebx
.wi:
    cmp     ebx, r13d
    jge     .wid
    movsxd  rax, ebx
    mov     r15d, [r14 + rax*4]
    xor     ebp, ebp
.wj:
    cmp     ebp, r13d
    jge     .wjd
    cmp     ebp, ebx
    je      .wjn
    movsxd  rax, ebp
    mov     r9d, [r14 + rax*4]
    cmp     r9d, r15d
    jle     .wjn
    mov     rdx, [r12 + rax*8]
    mov     eax, r9d
    sub     eax, r15d
    cdqe
    add     rdx, rax
    movsxd  rax, ebx
    mov     rsi, [r12 + rax*8]
    xor     ecx, ecx
.cmp:
    cmp     ecx, r15d
    jge     .match
    movsxd  rax, ecx
    movzx   r10d, byte [rdx + rax]
    movzx   eax, byte [rsi + rax]
    cmp     r10d, eax
    jne     .wjn
    inc     ecx
    jmp     .cmp
.match:
    jmp     .widn
.wjn:
    inc     ebp
    jmp     .wj
.wjd:
    mov     eax, r15d
    inc     eax
    add     r8d, eax
.widn:
    inc     ebx
    jmp     .wi
.wid:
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