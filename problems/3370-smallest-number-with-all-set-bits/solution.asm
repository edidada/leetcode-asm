; LeetCode 3370. Smallest Number With All Set Bits
; int smallestNumberAllSet(int n)
; 统计 n 的二进制位数 bits，答案是 2^bits - 1（低 bits 位全为 1）。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .text
global smallestNumberAllSet
smallestNumberAllSet:
    mov     ecx, edi                ; 逐位扫描
    xor     eax, eax                ; 结果掩码

.fill:
    test    ecx, ecx
    je      .done
    shl     eax, 1
    or      eax, 1
    shr     ecx, 1
    jmp     .fill

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
