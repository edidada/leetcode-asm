; LeetCode 2563. Count the Number of Fair Pairs
; long long countFairPairs(int *nums, int numsSize, int lower, int upper)
; 先排序（堆排序），再统计和 <= T 的数对个数（双指针），答案为
; count(<= upper) - count(<= lower - 1)。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = lower,
;                      ecx = upper, 返回值 rax

default rel

section .text
global countFairPairs
countFairPairs:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, edx               ; lower
    mov     r15d, ecx               ; upper

    mov     rdi, r12
    mov     esi, r13d
    call    hs32_sort

    mov     rdi, r12
    mov     esi, r13d
    mov     edx, r15d
    call    cp_count_leq
    mov     rbx, rax

    mov     rdi, r12
    mov     esi, r13d
    mov     edx, r14d
    dec     edx
    call    cp_count_leq
    sub     rbx, rax
    mov     rax, rbx

    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; cp_count_leq(int *a, int n, int t) —— 统计 i < j 且 a[i] + a[j] <= t 的数对
cp_count_leq:
    movsxd  rdx, edx
    xor     eax, eax                ; 计数
    xor     ecx, ecx                ; lo
    mov     r8d, esi
    dec     r8d                     ; hi
.loop:
    cmp     ecx, r8d
    jge     .done
    movsxd  r9, dword [rdi + rcx*4]
    movsxd  r10, dword [rdi + r8*4]
    add     r9, r10
    cmp     r9, rdx
    jg      .shrink
    mov     r11d, r8d
    sub     r11d, ecx               ; hi - lo
    add     rax, r11
    inc     ecx
    jmp     .loop
.shrink:
    dec     r8d
    jmp     .loop
.done:
    ret

; hs32_sift(int *a, int n, int i) —— 大顶堆下沉
hs32_sift:
    mov     esi, esi
    mov     edx, edx
.outer:
    mov     eax, edx
    add     eax, eax
    inc     eax
    cmp     eax, esi
    jge     .done
    mov     r8d, eax
    lea     r9d, [rax + 1]
    cmp     r9d, esi
    jge     .cmp
    mov     r10d, dword [rdi + r9*4]
    mov     r11d, dword [rdi + rax*4]
    cmp     r10d, r11d
    jle     .cmp
    mov     r8d, r9d
.cmp:
    mov     r10d, dword [rdi + rdx*4]
    mov     r11d, dword [rdi + r8*4]
    cmp     r11d, r10d
    jle     .done
    mov     dword [rdi + rdx*4], r11d
    mov     dword [rdi + r8*4], r10d
    mov     edx, r8d
    jmp     .outer
.done:
    ret

; hs32_sort(int *a, int n) —— 原地堆排序（升序）
hs32_sort:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    mov     r12, rdi
    mov     r13d, esi
    mov     ebx, r13d
    sar     ebx, 1
    dec     ebx
.build:
    cmp     ebx, 0
    jl      .built
    mov     rdi, r12
    mov     esi, r13d
    mov     edx, ebx
    call    hs32_sift
    dec     ebx
    jmp     .build
.built:
    mov     ebp, r13d
    dec     ebp
.extract:
    cmp     ebp, 0
    jle     .done
    mov     eax, dword [r12]
    mov     ecx, dword [r12 + rbp*4]
    mov     dword [r12], ecx
    mov     dword [r12 + rbp*4], eax
    mov     rdi, r12
    mov     esi, ebp
    xor     edx, edx
    call    hs32_sift
    dec     ebp
    jmp     .extract
.done:
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
