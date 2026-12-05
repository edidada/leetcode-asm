; LeetCode 2595. Number of Even and Odd Bits
; int *evenOddBit(int n, int *returnSize)
; 统计二进制中下标为偶数和奇数的置位个数，返回静态数组 [even, odd]。
;
; System V AMD64 ABI: edi = n, rsi = returnSize, 返回值 rax

default rel

section .bss
align 4
eob_result:
    resd 2

section .text
global evenOddBit
evenOddBit:
    lea     r8, [rel eob_result]
    mov     dword [r8], 0
    mov     dword [r8 + 4], 0
    mov     dword [rsi], 2

    mov     eax, edi
    xor     ecx, ecx                ; 位下标
.loop:
    test    eax, eax
    jz      .done
    mov     edx, eax
    and     edx, 1
    jz      .skip
    test    ecx, 1
    jnz     .odd
    inc     dword [r8]
    jmp     .skip
.odd:
    inc     dword [r8 + 4]
.skip:
    shr     eax, 1
    inc     ecx
    jmp     .loop

.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
