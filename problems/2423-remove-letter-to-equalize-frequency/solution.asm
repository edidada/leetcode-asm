; LeetCode 2423. Remove Letter To Equalize Frequency
; bool equalFrequency(char *word)
; 统计每个字母出现次数，然后尝试删除每一个出现过的字母，
; 检查删除后所有非零频次是否完全相等。
;
; System V AMD64 ABI: rdi = word, 返回值 eax

default rel

section .bss
align 4
ef_counts:
    resd 26

section .text
global equalFrequency
equalFrequency:
    lea     r8, [rel ef_counts]
    xor     eax, eax
.zero:
    cmp     eax, 26
    jge     .count
    mov     dword [r8 + rax*4], 0
    inc     eax
    jmp     .zero

.count:
    xor     ecx, ecx
.count_loop:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .try
    sub     eax, 'a'
    inc     dword [r8 + rax*4]
    inc     ecx
    jmp     .count_loop

.try:
    xor     r9d, r9d                ; 待删除的字母下标
.try_loop:
    cmp     r9d, 26
    jge     .false
    cmp     dword [r8 + r9*4], 0
    je      .next_letter
    dec     dword [r8 + r9*4]       ; 尝试删除一个该字母

    mov     r10d, -1                ; 目标频次
    xor     r11d, r11d
.check:
    cmp     r11d, 26
    jge     .good
    mov     eax, dword [r8 + r11*4]
    test    eax, eax
    jz      .check_next
    cmp     r10d, -1
    jne     .compare
    mov     r10d, eax
    jmp     .check_next
.compare:
    cmp     eax, r10d
    jne     .bad
.check_next:
    inc     r11d
    jmp     .check

.bad:
    inc     dword [r8 + r9*4]       ; 恢复
    jmp     .next_letter
.good:
    inc     dword [r8 + r9*4]       ; 恢复
    mov     eax, 1
    ret
.next_letter:
    inc     r9d
    jmp     .try_loop

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
