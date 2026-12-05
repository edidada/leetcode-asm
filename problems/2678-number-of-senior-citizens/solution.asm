; LeetCode 2678. Number of Senior Citizens
; int countSeniors(char **details, int detailsSize)
; 每个字符串第 11、12 位（0 起始）是年龄的两位数字，统计年龄 > 60 的人数。
;
; System V AMD64 ABI: rdi = details, esi = detailsSize, 返回值 eax

default rel

section .text
global countSeniors
countSeniors:
    xor     eax, eax                ; count = 0
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .done
    mov     r8, qword [rdi + rcx*8]

    movzx   edx, byte [r8 + 11]
    sub     edx, '0'
    imul    edx, edx, 10
    movzx   r9d, byte [r8 + 12]
    sub     r9d, '0'
    add     edx, r9d

    cmp     edx, 60
    jle     .next
    inc     eax
.next:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
