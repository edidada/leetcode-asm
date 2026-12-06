; LeetCode 1689. Partitioning Into Minimum Number Of Deci-Binary Numbers
; int minPartitions(char *n)
; deci-binary 是每位为 0 或 1 的十进制数，答案就是字符串中最大的数字。
;
; System V AMD64 ABI: rdi = n, 返回值 eax

default rel

section .text
global minPartitions
minPartitions:
    xor     eax, eax                ; 最大数字
    xor     ecx, ecx

.loop:
    movzx   edx, byte [rdi + rcx]
    test    edx, edx
    je      .done
    sub     edx, '0'
    cmp     edx, eax
    jle     .next
    mov     eax, edx
.next:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
