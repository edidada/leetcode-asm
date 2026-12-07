; LeetCode 2571. Minimum Operations to Reduce an Integer to 0
; int minOperations(int n)
; 从低位处理二进制位：遇到 1 时答案加一；若下一位也是 1，则先 +1 产生进位
; （把连续的 1 合并成一次减法），再右移一位继续。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .text
global minOperations
minOperations:
    xor     ecx, ecx                ; 操作次数
.loop:
    test    edi, edi
    jz      .done
    test    edi, 1
    jz      .shift
    inc     ecx
    test    edi, 2
    jz      .shift
    inc     edi                     ; 连续 1：+1 进位
.shift:
    shr     edi, 1
    jmp     .loop
.done:
    mov     eax, ecx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
