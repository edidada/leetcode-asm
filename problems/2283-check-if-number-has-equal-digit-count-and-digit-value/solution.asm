; LeetCode 2283. Check if Number Has Equal Digit Count and Digit Value
; bool digitCount(char *num)
; 先统计每个数字出现的次数，再检查第 i 位是否等于数字 i 的出现次数。
;
; System V AMD64 ABI: rdi = num, 返回值 eax

default rel

section .bss
align 4
digit_counts:
    resd 10

section .text
global digitCount
digitCount:
    lea     r8, [rel digit_counts]
    xor     ecx, ecx

.zero:
    cmp     ecx, 10
    jge     .count_start
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .zero

.count_start:
    xor     ecx, ecx
.count:
    mov     al, byte [rdi + rcx]
    test    al, al
    jz      .verify
    movzx   edx, al
    sub     edx, '0'
    inc     dword [r8 + rdx*4]
    inc     ecx
    jmp     .count

.verify:
    xor     ecx, ecx
.vloop:
    mov     al, byte [rdi + rcx]
    test    al, al
    jz      .true
    movzx   edx, al
    sub     edx, '0'                ; 该位期望的出现次数
    mov     esi, dword [r8 + rcx*4] ; 数字 ecx 的实际出现次数
    cmp     esi, edx
    jne     .false
    inc     ecx
    jmp     .vloop

.true:
    mov     eax, 1
    ret
.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
