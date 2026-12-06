; LeetCode 3678. Smallest Absent Positive Greater Than Average
; int smallestAbsentPositiveGreaterThanAverage(int *nums, int numsSize)
; 从小到大枚举正整数，跳过数组中已有的值，用 cand*n > sum 做精确的“大于平均值”判断。
;
; System V AMD64 ABI

default rel

section .text
global smallestAbsentPositiveGreaterThanAverage
smallestAbsentPositiveGreaterThanAverage:
    xor     eax, eax
    xor     ecx, ecx
.sum:
    cmp     ecx, esi
    jge     .scan
    movsxd  rdx, dword [rdi + rcx * 4]
    add     rax, rdx
    inc     ecx
    jmp     .sum
.scan:
    mov     r8, rax
    mov     ecx, 1
.cand:
    xor     edx, edx
.cand_chk:
    cmp     edx, esi
    jge     .cand_free
    cmp     dword [rdi + rdx * 4], ecx
    je      .cand_present
    inc     edx
    jmp     .cand_chk
.cand_present:
    inc     ecx
    jmp     .cand
.cand_free:
    movsxd  rax, ecx
    imul    rax, rsi
    cmp     rax, r8
    jg      .done
    inc     ecx
    jmp     .cand
.done:
    mov     eax, ecx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
