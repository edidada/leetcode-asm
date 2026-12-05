; LeetCode 2544. Alternating Digit Sum
; int alternateDigitSum(int n)
; 从最高位开始按 + - + - 交替求和。
; 先求位数确定最低位的符号，再从低位向高位处理并翻转符号。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .text
global alternateDigitSum
alternateDigitSum:
    ; 统计位数
    mov     eax, edi
    xor     ecx, ecx
    mov     r8d, 10
.count:
    test    eax, eax
    jz      .count_done
    xor     edx, edx
    div     r8d
    inc     ecx
    jmp     .count

.count_done:
    ; 位数为奇数时最低位取正号，否则取负号
    mov     r9d, 1
    test    ecx, 1
    jnz     .sign_ready
    mov     r9d, -1
.sign_ready:
    mov     eax, edi
    xor     r10d, r10d              ; sum = 0
.digit_loop:
    test    eax, eax
    jz      .done
    xor     edx, edx
    div     r8d
    imul    edx, r9d
    add     r10d, edx
    neg     r9d
    jmp     .digit_loop

.done:
    mov     eax, r10d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
