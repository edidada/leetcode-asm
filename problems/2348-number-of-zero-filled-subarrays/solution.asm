; LeetCode 2348. Number of Zero-Filled Subarrays
; long long zeroFilledSubarray(int *nums, int numsSize)
; 对每段连续零，长度 L 的段贡献 L * (L + 1) / 2 个子数组。
; 扫描时维护当前零段长度 run，每遇到一个零就把 run 累加到答案
; （等价于 sum(run)）。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 rax

default rel

section .text
global zeroFilledSubarray
zeroFilledSubarray:
    xor     eax, eax                ; total count
    xor     ecx, ecx                ; index
    xor     edx, edx                ; current run of zeros
.loop:
    cmp     ecx, esi
    jge     .done
    cmp     dword [rdi + rcx*4], 0
    jne     .reset
    inc     edx
    add     rax, rdx
    jmp     .next
.reset:
    xor     edx, edx
.next:
    inc     ecx
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
