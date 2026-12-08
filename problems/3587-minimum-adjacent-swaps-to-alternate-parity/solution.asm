; LeetCode 3587. Minimum Adjacent Swaps to Alternate Parity
; int minSwaps(int *nums, int numsSize)
; 相邻交换的最小次数等于把目标奇偶序列与当前序列对齐后各元素位移之和。
; 记录偶数和奇数出现的下标。若两类数量差超过 1 则无解；否则尝试让偶数
; 放在偶数位或奇数位（数量相等时两种都试），取较小值。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

%define SW_MAX 100005

section .bss
align 4
sw_even:
    resd SW_MAX
sw_odd:
    resd SW_MAX

section .text

; long long sw_calc(int *pos, int len)
; 把 pos 中第 i 个元素移到下标 2i 的位移总和。
sw_calc:
    xor     eax, eax
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .done
    mov     edx, dword [rdi + rcx*4]
    mov     r8d, ecx
    add     r8d, r8d
    sub     edx, r8d
    mov     r9d, edx
    sar     r9d, 31
    xor     edx, r9d
    sub     edx, r9d
    movsxd  rdx, edx
    add     rax, rdx
    inc     ecx
    jmp     .loop
.done:
    ret

global minSwaps
minSwaps:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    mov     r13d, esi
    lea     r14, [rel sw_even]
    lea     r15, [rel sw_odd]

    xor     r8d, r8d                 ; 偶数个数
    xor     r9d, r9d                 ; 奇数个数
    xor     ecx, ecx
.scan:
    cmp     ecx, r13d
    jge     .scan_done
    mov     eax, dword [r12 + rcx*4]
    test    al, 1
    jnz     .odd
    mov     dword [r14 + r8*4], ecx
    inc     r8d
    jmp     .next
.odd:
    mov     dword [r15 + r9*4], ecx
    inc     r9d
.next:
    inc     ecx
    jmp     .scan
.scan_done:

    mov     eax, r8d
    sub     eax, r9d
    mov     edx, eax
    sar     edx, 31
    xor     eax, edx
    sub     eax, edx                 ; |偶数个数 - 奇数个数|
    cmp     eax, 1
    jg      .impossible

    mov     ebx, r8d                 ; 偶数个数
    mov     r12d, r9d                ; 奇数个数

    cmp     ebx, r12d
    jg      .evens_more
    jl      .odds_more

    mov     rdi, r14
    mov     esi, ebx
    call    sw_calc
    mov     r13, rax
    mov     rdi, r15
    mov     esi, r12d
    call    sw_calc
    cmp     rax, r13
    jle     .ret
    mov     rax, r13
    jmp     .ret

.evens_more:
    mov     rdi, r14
    mov     esi, ebx
    call    sw_calc
    jmp     .ret

.odds_more:
    mov     rdi, r15
    mov     esi, r12d
    call    sw_calc
    jmp     .ret

.impossible:
    mov     eax, -1
    jmp     .ret2

.ret:
    ; rax 已经是答案
.ret2:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
