; LeetCode 1558. Minimum Numbers of Function Calls to Make Target Array
; int minOperationsArray(int *nums, int numsSize)
; 从 0 构造 target：每个二进制 1 需要一次 +1，最高位的位数减一对应全局翻倍次数。
; 因此答案 = 所有元素 popcount 之和 + (最大二进制位数 - 1)。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global minOperationsArray
minOperationsArray:
    xor     eax, eax                ; 答案
    xor     r8d, r8d                ; 最大二进制位数
    xor     ecx, ecx                ; 下标
.loop:
    cmp     ecx, esi
    jge     .finish
    mov     edx, dword [rdi + rcx*4]
    xor     r9d, r9d                ; 当前元素的位数
.bit:
    test    edx, edx
    jz      .bits_done
    mov     r10d, edx
    and     r10d, 1
    add     eax, r10d               ; 统计 1 的个数
    inc     r9d
    shr     edx, 1
    jmp     .bit
.bits_done:
    cmp     r9d, r8d
    jle     .next
    mov     r8d, r9d
.next:
    inc     ecx
    jmp     .loop

.finish:
    test    r8d, r8d
    jz      .ret
    dec     r8d
    add     eax, r8d                ; 加上全局翻倍次数
.ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
