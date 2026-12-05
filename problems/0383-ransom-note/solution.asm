; LeetCode 383. Ransom Note
; bool canConstruct(char *ransomNote, char *magazine)
; 先统计杂志中每个字母的数量，再逐个消耗。
;
; System V AMD64 ABI: rdi = ransomNote, rsi = magazine, 返回值 al

default rel

section .bss
align 4
magazine_counts:
    resd 26

section .text
global canConstruct
canConstruct:
    lea     r8, [rel magazine_counts]

    xor     ecx, ecx
.zero:
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    cmp     ecx, 26
    jl      .zero

    xor     ecx, ecx
.count:
    movzx   eax, byte [rsi + rcx]
    test    al, al
    jz      .consume_start
    sub     eax, 'a'
    inc     dword [r8 + rax*4]
    inc     ecx
    jmp     .count

.consume_start:
    xor     ecx, ecx
.consume:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .true
    sub     eax, 'a'
    dec     dword [r8 + rax*4]
    js      .false
    inc     ecx
    jmp     .consume

.true:
    mov     eax, 1
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
