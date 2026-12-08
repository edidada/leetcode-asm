; LeetCode 3584. Maximum Product of First and Last Elements of a Subsequence
; long long maximumProduct(int *nums, int numsSize)
; 任意长度至少为 2 的子序列，其首尾乘积就是两个不同下标 i < j 的
; nums[i] * nums[j]。扫描时维护前缀最小值和最大值，用当前元素分别
; 与它们相乘即可覆盖所有符号情况。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global maximumProduct
maximumProduct:
    cmp     esi, 2
    jl      .zero

    movsxd  rdx, dword [rdi]
    mov     r9, rdx                  ; 前缀最小值
    mov     r10, rdx                 ; 前缀最大值
    mov     r8, 0x8000000000000000   ; 最优乘积

    mov     ecx, 1
.loop:
    cmp     ecx, esi
    jge     .done
    movsxd  rdx, dword [rdi + rcx*4]

    mov     rax, rdx
    imul    rax, r9
    cmp     rax, r8
    jle     .try_max
    mov     r8, rax
.try_max:
    mov     rax, rdx
    imul    rax, r10
    cmp     rax, r8
    jle     .update
    mov     r8, rax

.update:
    cmp     rdx, r9
    jge     .no_min
    mov     r9, rdx
.no_min:
    cmp     rdx, r10
    jle     .next
    mov     r10, rdx
.next:
    inc     ecx
    jmp     .loop

.done:
    mov     rax, r8
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
