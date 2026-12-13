; LeetCode 388. Longest Absolute File Path
; int lengthLongestPath(char *input)
; 按行扫描：用制表符个数表示深度，len[d] 记录该深度前缀长度（含斜杠）。
;
; System V AMD64 ABI: rdi = input, 返回值 eax

default rel

section .text
global lengthLongestPath
lengthLongestPath:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    lea     r13, [rel len388]
    xor     r14d, r14d
    xor     ebx, ebx
.line:
    cmp     byte [r12 + rbx], 0
    je      .done
    xor     ecx, ecx
.tabs:
    cmp     byte [r12 + rbx], 9
    jne     .name
    inc     ebx
    inc     ecx
    jmp     .tabs
.name:
    mov     r15d, ebx
.scan:
    movzx   eax, byte [r12 + rbx]
    test    al, al
    jz      .endname
    cmp     al, 10
    je      .endname
    inc     ebx
    jmp     .scan
.endname:
    mov     eax, ebx
    sub     eax, r15d            ; 名字长度
    xor     edx, edx
    test    ecx, ecx
    jz      .noprefix
    mov     edx, [r13 + rcx*4 - 4]
    inc     edx
.noprefix:
    mov     [r13 + rcx*4], edx
    mov     esi, r15d
.checkdot:
    cmp     esi, ebx
    jge     .nodot
    cmp     byte [r12 + rsi], 46
    je      .isdot
    inc     esi
    jmp     .checkdot
.isdot:
    mov     edx, [r13 + rcx*4]
    add     edx, eax
    cmp     edx, r14d
    jle     .nodot
    mov     r14d, edx
.nodot:
    mov     edx, [r13 + rcx*4]
    add     edx, eax
    inc     edx
    mov     [r13 + rcx*4], edx
    cmp     byte [r12 + rbx], 10
    jne     .done
    inc     ebx
    jmp     .line
.done:
    mov     eax, r14d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .bss
len388: resd 128

section .note.GNU-stack noalloc noexec nowrite progbits