; LeetCode 2750. Ways to Split Array Into Good Subarrays
; int numberOfGoodSubarraySplits(int *nums, int numsSize)
; 每个子数组必须恰好包含一个 1。相邻两个 1 之间若有 z 个 0，
; 则切分位置有 z + 1 种选择，把所有选择数相乘并对 1e9+7 取模。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global numberOfGoodSubarraySplits
numberOfGoodSubarraySplits:
    xor     eax, eax                ; 答案（0 表示还没遇到 1）
    xor     ecx, ecx                ; 下标
    xor     edx, edx                ; 上一个 1 之后的 0 个数

.find_first:
    cmp     ecx, esi
    jge     .done
    cmp     dword [rdi + rcx*4], 0
    jne     .first_one
    inc     ecx
    jmp     .find_first

.first_one:
    mov     eax, 1
    inc     ecx

.loop:
    cmp     ecx, esi
    jge     .done
    cmp     dword [rdi + rcx*4], 0
    je      .zero
    lea     edx, [rdx + 1]          ; 可选切分位置数
    mov     r8, rax
    imul    r8, rdx                 ; ans * (zeros + 1)
    mov     rax, r8
    xor     edx, edx
    mov     r9d, 1000000007
    div     r9
    mov     rax, rdx                ; 取余
    xor     edx, edx
    inc     ecx
    jmp     .loop

.zero:
    inc     edx
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
