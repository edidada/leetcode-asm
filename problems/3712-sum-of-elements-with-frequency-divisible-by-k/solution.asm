; LeetCode 3712. Sum of Elements With Frequency Divisible by K
; int sumDivisibleByK(int *nums, int numsSize, int k)
; 用计数数组统计每个值的出现次数，再把满足 count % k == 0 的值乘以次数累加。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 eax

default rel

section .bss
align 4
frequency_divisible_counts:
    resd 101

section .text
global sumDivisibleByK
sumDivisibleByK:
    mov     r10d, edx               ; k
    lea     r8, [rel frequency_divisible_counts]

    xor     ecx, ecx
.zero:
    cmp     ecx, 101
    jge     .count
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .zero

.count:
    xor     ecx, ecx
.count_loop:
    cmp     ecx, esi
    jge     .sum
    mov     eax, dword [rdi + rcx*4]
    inc     dword [r8 + rax*4]
    inc     ecx
    jmp     .count_loop

.sum:
    xor     r9d, r9d                ; answer
    mov     ecx, 1                  ; value = 1..100

.sum_loop:
    cmp     ecx, 101
    jge     .done
    mov     edx, dword [r8 + rcx*4] ; count
    test    edx, edx
    jz      .next
    mov     eax, edx
    xor     edx, edx
    div     r10d                    ; edx = count % k
    test    edx, edx
    jnz     .next
    mov     eax, dword [r8 + rcx*4] ; 恢复 count
    imul    eax, ecx                ; count * value
    add     r9d, eax

.next:
    inc     ecx
    jmp     .sum_loop

.done:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
