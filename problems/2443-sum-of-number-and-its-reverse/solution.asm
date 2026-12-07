; LeetCode 2443. Sum of Number and Its Reverse
; bool sumOfNumberAndReverse(int num)
; 枚举 0..num 的每个数，检查它加上自身的十进制反转是否等于 num。
;
; System V AMD64 ABI: edi = num, 返回值 al

default rel

section .text
global sumOfNumberAndReverse
sumOfNumberAndReverse:
    xor     ecx, ecx                ; x
.loop:
    cmp     ecx, edi
    jg      .no

    mov     eax, ecx
    xor     r9d, r9d                ; reverse(x)
.rev:
    test    eax, eax
    jz      .rev_done
    xor     edx, edx
    mov     r10d, 10
    div     r10d                    ; eax = eax / 10, edx = 余数
    imul    r9d, r9d, 10
    add     r9d, edx
    jmp     .rev
.rev_done:
    add     r9d, ecx
    cmp     r9d, edi
    je      .yes
    inc     ecx
    jmp     .loop

.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
