; LeetCode 3223. Minimum Length of String After Operations
; int minimumLength(char *s)
; 统计每个字符出现次数。对某个字符：
;   出现 0 次贡献 0；出现奇数次最终可减到 1；出现偶数次最终可减到 2。

default rel

section .bss
align 8
ml_cnt:
    resd 26

section .text
global minimumLength
minimumLength:
    lea     r8, [rel ml_cnt]
    xor     ecx, ecx
.zero:
    cmp     ecx, 26
    jge     .count_init
    mov     dword [r8 + rcx * 4], 0
    inc     ecx
    jmp     .zero
.count_init:
    xor     ecx, ecx
.count:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .sum_init
    sub     eax, 'a'
    inc     dword [r8 + rax * 4]
    inc     ecx
    jmp     .count
.sum_init:
    xor     eax, eax
    xor     ecx, ecx
.sum:
    cmp     ecx, 26
    jge     .done
    mov     edx, dword [r8 + rcx * 4]
    test    edx, edx
    jz      .next
    test    edx, 1
    jz      .even
    inc     eax
    jmp     .next
.even:
    add     eax, 2
.next:
    inc     ecx
    jmp     .sum
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
