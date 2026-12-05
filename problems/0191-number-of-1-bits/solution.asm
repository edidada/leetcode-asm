; LeetCode 191. Number of 1 Bits
; int hammingWeight(uint32_t n)
; n &= n - 1 每执行一次消掉最低位的 1。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .text
global hammingWeight
hammingWeight:
    xor     eax, eax

.loop:
    test    edi, edi
    jz      .done
    lea     edx, [rdi - 1]
    and     edi, edx
    inc     eax
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
