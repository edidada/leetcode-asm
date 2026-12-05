; LeetCode 434. Number of Segments in a String
; int countSegments(char *s)
; 统计从空格进入非空格区域的次数。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .text
global countSegments
countSegments:
    xor     eax, eax
    xor     ecx, ecx

.loop:
    mov     r8b, byte [rdi + rcx]
    test    r8b, r8b
    jz      .done
    cmp     r8b, ' '
    je      .next
    test    ecx, ecx
    jz      .count
    cmp     byte [rdi + rcx - 1], ' '
    jne     .next
.count:
    inc     eax
.next:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
