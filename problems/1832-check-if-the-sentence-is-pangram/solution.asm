; LeetCode 1832. Check if the Sentence Is Pangram
; bool checkIfPangram(char *sentence)
; 统计 26 个字母是否都出现过。
;
; System V AMD64 ABI: rdi = sentence, 返回值 al

default rel

section .bss
align 4
pangram_table:
    resd 26

section .text
global checkIfPangram
checkIfPangram:
    lea     r8, [rel pangram_table]
    xor     ecx, ecx
.zero:
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    cmp     ecx, 26
    jl      .zero

.scan:
    movzx   eax, byte [rdi]
    test    al, al
    jz      .verify
    sub     eax, 'a'
    mov     dword [r8 + rax*4], 1
    inc     rdi
    jmp     .scan

.verify:
    xor     ecx, ecx
.check:
    cmp     dword [r8 + rcx*4], 0
    je      .false
    inc     ecx
    cmp     ecx, 26
    jl      .check

    mov     eax, 1
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
