; LeetCode 2170. Minimum Operations to Make the Array Alternating
; int minOperationsAlternating(int *nums, int numsSize)
; 统计偶数下标和奇数下标上每个值的出现次数，各自取出现最多的两个值。
; 若两边的第一名不同，直接保留它们；否则尝试替换其中一边为第二名。

default rel

%define VALUE_LIMIT 100001

section .bss
align 4
even_counts:
    resd VALUE_LIMIT
odd_counts:
    resd VALUE_LIMIT

section .text
global minOperationsAlternating
minOperationsAlternating:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n

    lea     rdi, [rel even_counts]
    xor     eax, eax
    mov     ecx, VALUE_LIMIT
    rep stosd
    lea     rdi, [rel odd_counts]
    mov     ecx, VALUE_LIMIT
    rep stosd

    lea     r8, [rel even_counts]
    lea     r9, [rel odd_counts]
    xor     ecx, ecx
.count:
    cmp     ecx, r13d
    jge     .counts_done
    mov     eax, dword [r12 + rcx*4]
    test    ecx, 1
    jnz     .odd
    inc     dword [r8 + rax*4]
    jmp     .next
.odd:
    inc     dword [r9 + rax*4]
.next:
    inc     ecx
    jmp     .count

.counts_done:
    ; 偶数下标的前两名
    xor     r10d, r10d              ; top1 值
    xor     r11d, r11d              ; top1 次数
    mov     ebx, -1                 ; top2 值
    xor     r14d, r14d              ; top2 次数
    xor     ecx, ecx
.even_scan:
    cmp     ecx, VALUE_LIMIT
    jge     .even_done
    mov     eax, dword [r8 + rcx*4]
    cmp     eax, r11d
    jle     .even_check2
    mov     ebx, r10d
    mov     r14d, r11d
    mov     r10d, ecx
    mov     r11d, eax
    jmp     .even_next
.even_check2:
    cmp     eax, r14d
    jle     .even_next
    mov     ebx, ecx
    mov     r14d, eax
.even_next:
    inc     ecx
    jmp     .even_scan
.even_done:

    ; 奇数下标的前两名
    xor     r15d, r15d              ; top1 值
    xor     edi, edi                ; top1 次数
    mov     esi, -1                 ; top2 值
    xor     edx, edx                ; top2 次数
    xor     ecx, ecx
.odd_scan:
    cmp     ecx, VALUE_LIMIT
    jge     .odd_done
    mov     eax, dword [r9 + rcx*4]
    cmp     eax, edi
    jle     .odd_check2
    mov     esi, r15d
    mov     edx, edi
    mov     r15d, ecx
    mov     edi, eax
    jmp     .odd_next
.odd_check2:
    cmp     eax, edx
    jle     .odd_next
    mov     esi, ecx
    mov     edx, eax
.odd_next:
    inc     ecx
    jmp     .odd_scan
.odd_done:

    ; evenCount = (n + 1) / 2, oddCount = n / 2
    mov     r12d, r13d
    inc     r12d
    shr     r12d, 1
    shr     r13d, 1

    mov     eax, r12d
    sub     eax, r11d               ; 偶数边保留 top1 的代价
    mov     ecx, r13d
    sub     ecx, edi                ; 奇数边保留 top1 的代价

    cmp     r10d, r15d
    je      .same_top
    add     eax, ecx
    jmp     .ret

.same_top:
    ; 方案 A：偶数保留 top1，奇数改用 top2
    mov     ebx, r13d
    sub     ebx, edx
    add     ebx, eax

    ; 方案 B：奇数保留 top1，偶数改用 top2
    mov     edx, r12d
    sub     edx, r14d
    add     edx, ecx

    cmp     ebx, edx
    cmovg   ebx, edx
    mov     eax, ebx

.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
