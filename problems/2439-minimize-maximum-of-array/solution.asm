; LeetCode 2439. Minimize Maximum of Array
; int minimizeArrayValue(int *nums, int numsSize)
; 答案为所有前缀平均值的上取整的最大值。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global minimizeArrayValue
minimizeArrayValue:
    xor     r8, r8                  ; 前缀和（64 位）
    xor     ecx, ecx                ; 下标
    xor     r9d, r9d                ; 最优值
.loop:
    cmp     ecx, esi
    jge     .done
    movsxd  rax, dword [rdi + rcx * 4]
    add     r8, rax

    lea     r10, [rcx + 1]          ; 元素个数
    mov     rax, r8
    add     rax, rcx                ; sum + count - 1，实现上取整
    xor     edx, edx
    div     r10
    cmp     eax, r9d
    jle     .next
    mov     r9d, eax
.next:
    inc     ecx
    jmp     .loop

.done:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
