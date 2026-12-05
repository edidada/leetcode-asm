; LeetCode 3120. Count the Number of Special Characters I
; int numberOfSpecialChars(char *word)
; 用两个 26 字节集合分别记录出现的小写、大写字母，
; 最后统计同时以小写和大写形式出现的字母个数。
;
; System V AMD64 ABI: rdi = word, 返回值 eax

default rel

section .bss
special_lower:
    resb 26
special_upper:
    resb 26

section .text
global numberOfSpecialChars
numberOfSpecialChars:
    lea     r8, [rel special_lower]
    lea     r9, [rel special_upper]

    xor     ecx, ecx
.clear:
    cmp     ecx, 26
    jge     .scan_init
    mov     byte [r8 + rcx], 0
    mov     byte [r9 + rcx], 0
    inc     ecx
    jmp     .clear

.scan_init:
    xor     ecx, ecx
.scan:
    movzx   edx, byte [rdi + rcx]
    test    edx, edx
    je      .count_init
    cmp     edx, 'a'
    jb      .check_upper
    cmp     edx, 'z'
    ja      .check_upper
    sub     edx, 'a'
    mov     byte [r8 + rdx], 1
    jmp     .next

.check_upper:
    cmp     edx, 'A'
    jb      .next
    cmp     edx, 'Z'
    ja      .next
    sub     edx, 'A'
    mov     byte [r9 + rdx], 1

.next:
    inc     ecx
    jmp     .scan

.count_init:
    xor     eax, eax                    ; count = 0
    xor     ecx, ecx
.count:
    cmp     ecx, 26
    jge     .done
    cmp     byte [r8 + rcx], 0
    je      .count_next
    cmp     byte [r9 + rcx], 0
    je      .count_next
    inc     eax
.count_next:
    inc     ecx
    jmp     .count

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
