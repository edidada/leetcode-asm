; LeetCode 2997. Minimum Number of Operations to Make Array XOR Equal to K
; int minOperationsXor(int *nums, int numsSize, int k)
; 先求所有元素的异或和，答案就是 (xor ^ k) 的二进制中 1 的个数。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 eax

default rel

section .text
global minOperationsXor
minOperationsXor:
    xor     eax, eax                ; xor_sum = 0
    xor     ecx, ecx                ; i = 0

.loop:
    cmp     ecx, esi
    jge     .done
    xor     eax, dword [rdi + rcx*4]
    inc     ecx
    jmp     .loop

.done:
    xor     eax, edx                ; 需要翻转的位
    xor     ecx, ecx                ; popcount
.count:
    test    eax, eax
    jz      .result
    mov     r8d, eax
    dec     r8d
    and     eax, r8d                ; 清除最低位的 1
    inc     ecx
    jmp     .count

.result:
    mov     eax, ecx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
