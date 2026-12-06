; LeetCode 1529. Minimum Suffix Flips
; int minFlips(char *target)
; 从左到右扫描，只要目标位与当前实际位不同就翻转一次后缀；统计翻转次数。
;
; System V AMD64 ABI: rdi = target

default rel

section .text
global minFlips
minFlips:
    xor     eax, eax                ; 翻转次数
    xor     ecx, ecx                ; 下标
    mov     dl, '0'                 ; 当前实际位
.loop:
    mov     r8b, byte [rdi + rcx]
    test    r8b, r8b
    jz      .done
    cmp     r8b, dl
    je      .next
    inc     eax
    mov     dl, r8b
.next:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
