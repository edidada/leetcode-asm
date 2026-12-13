; LeetCode 828. Count Unique Characters of All Substrings of a Given String
; int uniqueLetterString(char *s)
;
; 反向考虑每个位置 i 的字符对答案的贡献：它作为「该字符唯一出现」的子串个数
; 等于 (i - prev[i]) * (next[i] - i)，其中 prev/next 是左右最近的同字符位置。

default rel

section .bss
pre828: resd 10240
nxt828: resd 32

section .text

global uniqueLetterString
uniqueLetterString:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    lea     r14, [pre828]
    xor     r13d, r13d
.len:
    cmp     byte [r12 + r13], 0
    je      .lend
    inc     r13d
    jmp     .len
.lend:
    lea     r15, [nxt828]
    xor     ecx, ecx
.ini:
    cmp     ecx, 26
    jge     .inid
    mov     dword [r15 + rcx*4], -1
    inc     ecx
    jmp     .ini
.inid:
    xor     ecx, ecx
.lp:
    cmp     ecx, r13d
    jge     .lpd
    movzx   eax, byte [r12 + rcx]
    sub     eax, 'A'
    mov     edx, [r15 + rax*4]
    mov     [r14 + rcx*4], edx
    mov     [r15 + rax*4], ecx
    inc     ecx
    jmp     .lp
.lpd:
    xor     ecx, ecx
.ini2:
    cmp     ecx, 26
    jge     .ini2d
    mov     [r15 + rcx*4], r13d
    inc     ecx
    jmp     .ini2
.ini2d:
    xor     ebp, ebp
    mov     ecx, r13d
    dec     ecx
.rp:
    test    ecx, ecx
    js      .rpd
    movzx   eax, byte [r12 + rcx]
    sub     eax, 'A'
    mov     edx, [r15 + rax*4]
    mov     esi, ecx
    sub     esi, [r14 + rcx*4]
    mov     edi, edx
    sub     edi, ecx
    imul    esi, edi
    add     ebp, esi
    mov     [r15 + rax*4], ecx
    dec     ecx
    jmp     .rp
.rpd:
    mov     eax, ebp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
