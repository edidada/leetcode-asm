; LeetCode 3201. Find the Maximum Length of Valid Subsequence I
; int maximumLength(int *nums, int numsSize)
; 相邻元素和的奇偶性必须相同，因此合法子序列的奇偶模式只有 4 种：
; 全偶、全奇、偶奇交替、奇偶交替。分别统计并取最大值。

default rel

section .text
global maximumLength
maximumLength:
    xor     r8d, r8d                ; 偶数个数
    xor     r9d, r9d                ; 奇数个数
    xor     ecx, ecx
.count:
    cmp     ecx, esi
    jge     .alt_init
    mov     eax, dword [rdi + rcx * 4]
    test    eax, 1
    jz      .even
    inc     r9d
    jmp     .next
.even:
    inc     r8d
.next:
    inc     ecx
    jmp     .count
.alt_init:
    mov     r10d, r8d
    cmp     r9d, r10d
    cmovg   r10d, r9d

    ; 从偶开始交替
    xor     r8d, r8d                ; 长度
    xor     r9d, r9d                ; 期望奇偶性
    xor     ecx, ecx
.alt0:
    cmp     ecx, esi
    jge     .alt0_done
    mov     eax, dword [rdi + rcx * 4]
    and     eax, 1
    cmp     eax, r9d
    jne     .alt0_next
    inc     r8d
    xor     r9d, 1
.alt0_next:
    inc     ecx
    jmp     .alt0
.alt0_done:
    cmp     r8d, r10d
    cmovg   r10d, r8d

    ; 从奇开始交替
    xor     r8d, r8d
    mov     r9d, 1
    xor     ecx, ecx
.alt1:
    cmp     ecx, esi
    jge     .alt1_done
    mov     eax, dword [rdi + rcx * 4]
    and     eax, 1
    cmp     eax, r9d
    jne     .alt1_next
    inc     r8d
    xor     r9d, 1
.alt1_next:
    inc     ecx
    jmp     .alt1
.alt1_done:
    cmp     r8d, r10d
    cmovg   r10d, r8d
    mov     eax, r10d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
