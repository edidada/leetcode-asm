; LeetCode 3936. Minimum Swaps to Move Zeros to End
; int minimumSwaps(int *nums, int numsSize)
; 统计 0 的个数 z，数组末尾 z 个位置里每个非 0 都需要一次交换，次数即为答案。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global minimumSwaps
minimumSwaps:
    xor     r8d, r8d                ; 0 的个数
    xor     ecx, ecx
.count:
    cmp     ecx, esi
    jge     .tail
    mov     eax, [rdi + rcx*4]
    test    eax, eax
    jnz     .skip
    inc     r8d
.skip:
    inc     ecx
    jmp     .count
.tail:
    test    r8d, r8d
    jz      .zero
    mov     eax, esi
    sub     eax, r8d                ; 尾部起点
    xor     r9d, r9d                ; 交换次数
    mov     ecx, eax
.scan:
    cmp     ecx, esi
    jge     .done
    mov     edx, [rdi + rcx*4]
    test    edx, edx
    jz      .next
    inc     r9d
.next:
    inc     ecx
    jmp     .scan
.done:
    mov     eax, r9d
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits