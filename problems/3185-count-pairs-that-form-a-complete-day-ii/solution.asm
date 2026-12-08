; LeetCode 3185. Count Pairs That Form a Complete Day II
; long long countPairs(int *hours, int hoursSize)
; 统计每个小时数对 24 的余数，再按互补余数组合计数。
; (a+b) % 24 == 0 的配对：余数 0 与 0、12 与 12、以及 r 与 24-r（1 <= r <= 11）。

default rel

section .bss
align 8
cp_cnt:
    resd 24

section .text
global countPairs
countPairs:
    lea     r8, [rel cp_cnt]
    xor     ecx, ecx
.zero:
    cmp     ecx, 24
    jge     .count_init
    mov     dword [r8 + rcx * 4], 0
    inc     ecx
    jmp     .zero
.count_init:
    xor     ecx, ecx
.count:
    cmp     ecx, esi
    jge     .sum_init
    mov     eax, dword [rdi + rcx * 4]
    xor     edx, edx
    mov     r9d, 24
    div     r9d
    inc     dword [r8 + rdx * 4]
    inc     ecx
    jmp     .count
.sum_init:
    xor     eax, eax
    movsxd  rcx, dword [r8]
    lea     rdx, [rcx - 1]
    imul    rcx, rdx
    shr     rcx, 1
    add     rax, rcx
    movsxd  rcx, dword [r8 + 48]
    lea     rdx, [rcx - 1]
    imul    rcx, rdx
    shr     rcx, 1
    add     rax, rcx
    mov     ecx, 1
.pair:
    cmp     ecx, 12
    jge     .done
    movsxd  rdx, dword [r8 + rcx * 4]
    mov     r9d, 24
    sub     r9d, ecx
    movsxd  r9, dword [r8 + r9 * 4]
    imul    rdx, r9
    add     rax, rdx
    inc     ecx
    jmp     .pair
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
