; LeetCode 1400. Construct K Palindrome Strings
; bool canConstruct(char *s, int k)
; 长度为 n 的字符串要拆成 k 个回文串，必须满足：
;   1. n >= k；
;   2. 出现奇数次的字符数 <= k，因为每个奇数字符需要占用一个回文串的中心。
;
; System V AMD64 ABI: rdi = s, esi = k, 返回值 eax (bool)

default rel

section .bss
align 4
palindrome_counts:
    resd 26

section .text
global canConstruct
canConstruct:
    lea     r8, [rel palindrome_counts]

    xor     ecx, ecx
    xor     eax, eax
.clear:
    cmp     ecx, 26
    jge     .scan_start
    mov     dword [r8 + rcx*4], eax
    inc     ecx
    jmp     .clear

.scan_start:
    xor     ecx, ecx                ; 同时作为字符串长度
.scan:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .check_len
    sub     eax, 'a'
    inc     dword [r8 + rax*4]
    inc     ecx
    jmp     .scan

.check_len:
    cmp     ecx, esi
    jl      .no

    xor     edx, edx                ; 奇数频次字符数
    xor     eax, eax
.odd:
    cmp     eax, 26
    jge     .check_odd
    mov     r9d, dword [r8 + rax*4]
    test    r9d, 1
    jz      .odd_next
    inc     edx
.odd_next:
    inc     eax
    jmp     .odd

.check_odd:
    cmp     edx, esi
    jg      .no
    mov     eax, 1
    ret

.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
