; LeetCode 1794. Count Pairs of Equal Substrings With Minimum Difference
; int countQuadruples(char *firstString, char *secondString)
; 要最小化 j - a，等价子串取长度 1 最优。对每个字符 c：
;   j 取 c 在 firstString 中第一次出现的位置；
;   a 取 c 在 secondString 中最后一次出现的位置。
; 在所有两串都出现的字符中找最小的 j - a，并统计达到该最小值的字符个数。
;
; System V AMD64 ABI: rdi = firstString, rsi = secondString, 返回值 eax

default rel

section .bss
align 4
quad_first:
    resd 26
align 4
quad_last:
    resd 26

section .text
global countQuadruples
countQuadruples:
    lea     r8, [rel quad_first]
    lea     r9, [rel quad_last]
    xor     ecx, ecx
.init:
    cmp     ecx, 26
    jge     .scan1_init
    mov     dword [r8 + rcx*4], 0x7fffffff
    mov     dword [r9 + rcx*4], -1
    inc     ecx
    jmp     .init

.scan1_init:
    xor     ecx, ecx
.scan1:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .scan2_init
    sub     eax, 'a'
    cmp     dword [r8 + rax*4], 0x7fffffff
    jne     .scan1_next
    mov     dword [r8 + rax*4], ecx
.scan1_next:
    inc     ecx
    jmp     .scan1

.scan2_init:
    xor     ecx, ecx
.scan2:
    movzx   eax, byte [rsi + rcx]
    test    al, al
    jz      .count_init
    sub     eax, 'a'
    mov     dword [r9 + rax*4], ecx
    inc     ecx
    jmp     .scan2

.count_init:
    mov     r10d, 0x7fffffff        ; 最小差值
    xor     r11d, r11d              ; 个数
    xor     ecx, ecx
.count:
    cmp     ecx, 26
    jge     .done
    mov     eax, dword [r8 + rcx*4]
    cmp     eax, 0x7fffffff
    je      .count_next
    mov     edx, dword [r9 + rcx*4]
    test    edx, edx
    js      .count_next
    sub     eax, edx
    cmp     eax, r10d
    jg      .count_next
    jl      .new_min
    inc     r11d
    jmp     .count_next
.new_min:
    mov     r10d, eax
    mov     r11d, 1
.count_next:
    inc     ecx
    jmp     .count

.done:
    mov     eax, r11d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
