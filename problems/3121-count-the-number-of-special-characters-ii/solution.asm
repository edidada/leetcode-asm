; LeetCode 3121. Count the Number of Special Characters II
; int numberOfSpecialChars(char *word)
; 记录每个字母最后一次出现的下标（小写）和第一次出现的下标（大写），
; 若两者都存在且最后一次小写出现在第一次大写之前，则该字母是特殊字母。
;
; System V AMD64 ABI: rdi = word, 返回值 eax

default rel

section .bss
align 4
scii_last_lower:
    resd 26
scii_first_upper:
    resd 26

section .text
global numberOfSpecialChars
numberOfSpecialChars:
    lea     r8, [rel scii_last_lower]
    lea     r9, [rel scii_first_upper]
    xor     ecx, ecx
.init:
    cmp     ecx, 26
    jge     .scan_init
    mov     dword [r8 + rcx*4], -1
    mov     dword [r9 + rcx*4], 0x7fffffff
    inc     ecx
    jmp     .init
.scan_init:
    xor     ecx, ecx                ; i = 0
.scan:
    movzx   eax, byte [rdi + rcx]
    test    eax, eax
    je      .count_init
    cmp     eax, 'a'
    jb      .upper
    cmp     eax, 'z'
    ja      .next
    sub     eax, 'a'
    mov     dword [r8 + rax*4], ecx ; 最后一次小写
    jmp     .next
.upper:
    cmp     eax, 'A'
    jb      .next
    cmp     eax, 'Z'
    ja      .next
    sub     eax, 'A'
    cmp     dword [r9 + rax*4], 0x7fffffff
    jne     .next
    mov     dword [r9 + rax*4], ecx ; 第一次大写
.next:
    inc     ecx
    jmp     .scan
.count_init:
    xor     eax, eax                ; count = 0
    xor     ecx, ecx
.count:
    cmp     ecx, 26
    jge     .done
    mov     edx, dword [r8 + rcx*4]
    test    edx, edx
    js      .count_next
    mov     esi, dword [r9 + rcx*4]
    cmp     esi, 0x7fffffff
    je      .count_next
    cmp     edx, esi
    jge     .count_next
    inc     eax
.count_next:
    inc     ecx
    jmp     .count
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
