; LeetCode 1309. Decrypt String from Alphabet to Integer Mapping
; char *freqAlphabets(char *s)
; 若 s[i+1] 存在且 s[i+2] == '#'，则取两位数字，否则取一位数字；
; 数字 1..26 映射到 'a'..'z'。
;
; System V AMD64 ABI: rdi = s, 返回值 rax

default rel

section .bss
freq_alphabet_buffer:
    resb 4096

section .text
global freqAlphabets
freqAlphabets:
    lea     r8, [rel freq_alphabet_buffer]
    xor     ecx, ecx                ; 输入下标
    xor     edx, edx                ; 输出下标

.loop:
    movzx   eax, byte [rdi + rcx]
    test    eax, eax
    jz      .done

    movzx   r9d, byte [rdi + rcx + 1]
    test    r9d, r9d
    jz      .single
    movzx   r10d, byte [rdi + rcx + 2]
    cmp     r10d, '#'
    jne     .single

    ; 两位数字
    sub     eax, '0'
    imul    eax, eax, 10
    sub     r9d, '0'
    add     eax, r9d
    add     eax, 'a' - 1
    mov     byte [r8 + rdx], al
    add     ecx, 3
    inc     edx
    jmp     .loop

.single:
    sub     eax, '0'
    add     eax, 'a' - 1
    mov     byte [r8 + rdx], al
    inc     ecx
    inc     edx
    jmp     .loop

.done:
    mov     byte [r8 + rdx], 0
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
