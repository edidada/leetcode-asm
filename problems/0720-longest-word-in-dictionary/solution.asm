; 720. Longest Word in Dictionary
; char *longestWord(char **words, int wordsSize)
; 逐词检查每个前缀是否也在表中；取最长且字典序最小者。
default rel
section .rodata
empty720: db 0
section .text
global longestWord
longestWord:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    lea     r14, [rel empty720]
    xor     r15d, r15d
    xor     r8d, r8d
.wl:
    cmp     r8d, r13d
    jge     .wld
    movsxd  rax, r8d
    mov     r10, [r12 + rax*8]
    xor     r11d, r11d
.ll:
    cmp     byte [r10 + r11], 0
    je      .lld
    inc     r11d
    jmp     .ll
.lld:
    cmp     r11d, r15d
    jl      .next
    jne     .chk
    test    r14, r14
    jz      .chk
    xor     ecx, ecx
.cmpl:
    cmp     ecx, r11d
    jge     .next
    movsxd  rax, ecx
    mov     bl, [r10 + rax]
    mov     dl, [r14 + rax]
    cmp     bl, dl
    jb      .chk
    ja      .next
    inc     ecx
    jmp     .cmpl
.chk:
    mov     r9d, 1
.pl:
    cmp     r9d, r11d
    jge     .ok
    xor     ebp, ebp
.jl:
    cmp     ebp, r13d
    jge     .next
    movsxd  rax, ebp
    mov     rdx, [r12 + rax*8]
    xor     ecx, ecx
.jll:
    cmp     byte [rdx + rcx], 0
    je      .jlld
    inc     ecx
    jmp     .jll
.jlld:
    cmp     ecx, r9d
    jne     .jn
    xor     ecx, ecx
.cmp:
    cmp     ecx, r9d
    jge     .jmatch
    movsxd  rax, ecx
    mov     bl, [r10 + rax]
    cmp     bl, [rdx + rax]
    jne     .jn
    inc     ecx
    jmp     .cmp
.jmatch:
    inc     r9d
    jmp     .pl
.jn:
    inc     ebp
    jmp     .jl
.ok:
    mov     r14, r10
    mov     r15d, r11d
.next:
    inc     r8d
    jmp     .wl
.wld:
    mov     rax, r14
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
section .note.GNU-stack noalloc noexec nowrite progbits