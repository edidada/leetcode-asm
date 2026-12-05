; LeetCode 476. Number Complement
; int findComplement(int num)
; 构造与 num 位数相同的全 1 掩码，再异或。
;
; System V AMD64 ABI: edi = num, 返回值 eax

default rel

section .text
global findComplement
findComplement:
    mov     eax, edi
    bsr     ecx, eax                ; 最高有效位下标（num >= 1）
    mov     edx, 1
    shl     edx, cl
    add     edx, edx
    dec     edx                     ; mask = 2^(k+1) - 1
    xor     eax, edx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
