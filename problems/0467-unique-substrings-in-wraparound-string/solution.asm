; LeetCode 467. Unique Substrings in Wraparound String
; int findSubstringInWraproundString(char *p)
;
; 以每个字符结尾的最长环绕串长度记入 dp[26]，答案即 dp 之和。

default rel

section .bss
align 4
dp467: resd 26

section .text

global findSubstringInWraproundString
findSubstringInWraproundString:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    lea     r13, [rel dp467]
    xor     ecx, ecx
.z:
    cmp     ecx, 26
    jge     .zd
    mov     dword [r13 + rcx*4], 0
    inc     ecx
    jmp     .z
.zd:
    xor     r14d, r14d        ; len
    mov     r15d, -1          ; prev char
    xor     ebx, ebx          ; i
.loop:
    movsx   eax, byte [r12 + rbx]
    test    eax, eax
    jz      .done
    sub     eax, 'a'
    mov     ebp, eax          ; cur
    cmp     r15d, 0
    jl      .fresh
    mov     edx, ebp
    sub     edx, r15d
    test    edx, edx
    jns     .chk
    add     edx, 26
.chk:
    cmp     edx, 1
    jne     .fresh
    inc     r14d
    jmp     .upd
.fresh:
    mov     r14d, 1
.upd:
    movsxd  rax, ebp
    cmp     r14d, [r13 + rax*4]
    jle     .nx
    mov     [r13 + rax*4], r14d
.nx:
    mov     r15d, ebp
    inc     ebx
    jmp     .loop
.done:
    xor     eax, eax
    xor     ecx, ecx
.sum:
    cmp     ecx, 26
    jge     .ret
    add     eax, [r13 + rcx*4]
    inc     ecx
    jmp     .sum
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret