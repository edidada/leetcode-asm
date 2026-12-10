; LeetCode 859. Buddy Strings
; bool buddyStrings(char* s, char* goal)

section .bss
seen: resb 256

section .text
global buddyStrings
buddyStrings:
    ; 比较长度
    xor     ecx, ecx
.l1:
    movzx   eax, byte [rdi + rcx]
    test    eax, eax
    jz      .d1
    inc     ecx
    jmp     .l1
.d1:
    mov     r8d, ecx
    xor     ecx, ecx
.l2:
    movzx   eax, byte [rsi + rcx]
    test    eax, eax
    jz      .d2
    inc     ecx
    jmp     .l2
.d2:
    cmp     ecx, r8d
    jne     .no

    xor     ecx, ecx
    xor     r8d, r8d           ; 不匹配数
    mov     r9d, -1
    mov     r10d, -1
.scan:
    movzx   eax, byte [rdi + rcx]
    test    eax, eax
    jz      .end
    movzx   edx, byte [rsi + rcx]
    cmp     eax, edx
    je      .nx
    inc     r8d
    cmp     r8d, 1
    jne     .s2
    mov     r9d, ecx
    jmp     .nx
.s2:
    cmp     r8d, 2
    jne     .no
    mov     r10d, ecx
.nx:
    inc     ecx
    jmp     .scan
.end:
    cmp     r8d, 0
    je      .zero
    cmp     r8d, 2
    jne     .no
    movsxd  rax, r9d
    movzx   edx, byte [rdi + rax]   ; s[i]
    movsxd  rax, r10d
    movzx   eax, byte [rsi + rax]   ; goal[j]
    cmp     edx, eax
    jne     .no
    movsxd  rax, r10d
    movzx   edx, byte [rdi + rax]   ; s[j]
    movsxd  rax, r9d
    movzx   eax, byte [rsi + rax]   ; goal[i]
    cmp     edx, eax
    jne     .no
    mov     eax, 1
    ret
.zero:
    ; 是否存在重复字符
    lea     r8, [rel seen]
    xor     r9d, r9d
.zc:
    mov     byte [r8 + r9], 0
    inc     r9d
    cmp     r9d, 256
    jl      .zc
    xor     ecx, ecx
.zs:
    movzx   eax, byte [rdi + rcx]
    test    eax, eax
    jz      .no
    mov     dl, [r8 + rax]
    test    dl, dl
    jnz     .yes
    mov     byte [r8 + rax], 1
    inc     ecx
    jmp     .zs
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits