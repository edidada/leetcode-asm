; LeetCode 3473. Sum of K Subarrays With Length at Least M
; int maxSum(int *nums, int numsSize, int k, int m)
; dp[j][i] = best sum using j subarrays inside the first i elements.
;   dp[j][i] = max(dp[j][i-1],
;                  max_{t <= i-m} dp[j-1][t] + prefix[i] - prefix[t])
; The inner maximum is maintained while i grows.
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, ecx = m

default rel

%define DK_MAX 2005

section .bss
align 8
dk_prefix:
    resq DK_MAX
dk_prev:
    resq DK_MAX
dk_cur:
    resq DK_MAX

section .text
global maxSum
maxSum:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     r14d, edx               ; k
    mov     r15d, ecx               ; m

    mov     rdi, -4000000000000000000 ; negative infinity
    mov     rsi, -1000000000000000    ; still infeasible below this

    ; k * m must fit in n
    mov     eax, r14d
    imul    eax, r15d
    cmp     eax, r13d
    jg      .zero

    ; prefix sums
    lea     r10, [rel dk_prefix]
    mov     qword [r10], 0
    mov     ecx, 1
.prefix_loop:
    cmp     ecx, r13d
    jg      .prefix_done
    movsxd  rax, dword [r12 + rcx*4 - 4]
    add     rax, qword [r10 + rcx*8 - 8]
    mov     qword [r10 + rcx*8], rax
    inc     ecx
    jmp     .prefix_loop
.prefix_done:

    ; prev[i] = 0 for zero subarrays
    lea     r10, [rel dk_prev]
    lea     r11, [rel dk_cur]
    xor     ecx, ecx
.zero_prev:
    cmp     ecx, r13d
    jg      .prev_done
    mov     qword [r10 + rcx*8], 0
    inc     ecx
    jmp     .zero_prev
.prev_done:

    mov     ebx, 1                  ; j
.subarray_loop:
    cmp     ebx, r14d
    jg      .subarrays_done

    ; cur[0..n] = -INF
    mov     rax, rdi
    xor     ecx, ecx
.init_cur:
    cmp     ecx, r13d
    jg      .init_done
    mov     qword [r11 + rcx*8], rax
    inc     ecx
    jmp     .init_cur
.init_done:

    mov     r8, rax                 ; best = -INF
    mov     ebp, 1                  ; i
.i_loop:
    cmp     ebp, r13d
    jg      .i_done

    ; fold t = i - m into best
    cmp     ebp, r15d
    jl      .skip_fold
    mov     eax, ebp
    sub     eax, r15d
    movsxd  rcx, eax
    mov     r9, qword [r10 + rcx*8]
    lea     rax, [rel dk_prefix]
    sub     r9, qword [rax + rcx*8]
    cmp     r9, r8
    cmovg   r8, r9
.skip_fold:

    ; cur[i] = cur[i-1]
    mov     rax, qword [r11 + rbp*8 - 8]
    movsxd  rcx, ebp
    mov     qword [r11 + rcx*8], rax

    ; cur[i] = max(cur[i], best + prefix[i])
    cmp     r8, rsi
    jl      .skip_take
    mov     r9, r8
    lea     rdx, [rel dk_prefix]
    add     r9, qword [rdx + rcx*8]
    cmp     r9, rax
    jle     .skip_take
    mov     qword [r11 + rcx*8], r9
.skip_take:

    inc     ebp
    jmp     .i_loop
.i_done:

    ; swap prev and cur
    mov     rax, r10
    mov     r10, r11
    mov     r11, rax
    inc     ebx
    jmp     .subarray_loop
.subarrays_done:

    movsxd  rcx, r13d
    mov     rax, qword [r10 + rcx*8]
    cmp     rax, rsi
    jl      .zero
    mov     eax, eax
    jmp     .out

.zero:
    xor     eax, eax
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
