; LeetCode 482. License Key Formatting
; char *licenseKeyFormatting(char *s, int k)
;
; 先数出有效字符数，算出首组长度，再顺序写入大写字母并在组间补 '-'。

default rel

section .bss
buf482: resb 20000

section .text

global licenseKeyFormatting
licenseKeyFormatting:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    xor     ecx, ecx
    xor     r8d, r8d
.cnt:
    movzx   eax, byte [r12 + rcx]
    test    al, al
    jz      .cntd
    cmp     al, 45
    je      .cntn
    inc     r8d
.cntn:
    inc     ecx
    jmp     .cnt
.cntd:
    lea     r14, [buf482]
    test    r8d, r8d
    jz      .empty
    mov     eax, r8d
    xor     edx, edx
    div     r13d
    mov     r15d, edx
    test    r15d, r15d
    jnz     .fl
    mov     r15d, r13d
.fl:
    xor     ecx, ecx
    xor     ebx, ebx
.w:
    cmp     ebx, r8d
    jge     .wd
    movzx   eax, byte [r12 + rcx]
    inc     ecx
    cmp     al, 45
    je      .w
    cmp     al, 97
    jb      .up
    cmp     al, 122
    ja      .up
    sub     al, 32
.up:
    test    r15d, r15d
    jnz     .put
    mov     byte [r14], 45
    inc     r14
    mov     r15d, r13d
.put:
    mov     [r14], al
    inc     r14
    dec     r15d
    inc     ebx
    jmp     .w
.wd:
    mov     byte [r14], 0
    jmp     .ret
.empty:
    mov     byte [r14], 0
.ret:
    lea     rax, [buf482]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
