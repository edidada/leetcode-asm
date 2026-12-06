; LeetCode 2270. Number of Ways to Split Array
; int waysToSplitArray(int *nums, int numsSize)
; 先求整个数组的和；再从左到右累加前缀和，
; 对每个 i < numsSize - 1，若 prefix >= suffix 则方案数加一。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global waysToSplitArray
waysToSplitArray:
    xor     r8, r8                      ; total = 0
    xor     ecx, ecx
.sum_loop:
    cmp     ecx, esi
    jge     .sum_done
    movsxd  rax, dword [rdi + rcx*4]
    add     r8, rax
    inc     ecx
    jmp     .sum_loop

.sum_done:
    xor     eax, eax                    ; answer
    xor     ecx, ecx                    ; i
    xor     r9, r9                      ; prefix
    lea     edx, [rsi - 1]              ; 只允许切到 n-1 之前

.split_loop:
    cmp     ecx, edx
    jge     .done
    movsxd  r10, dword [rdi + rcx*4]
    add     r9, r10
    mov     r11, r8
    sub     r11, r9                     ; suffix = total - prefix
    cmp     r9, r11
    jl      .next
    inc     eax
.next:
    inc     ecx
    jmp     .split_loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
