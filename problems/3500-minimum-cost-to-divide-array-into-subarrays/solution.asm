; LeetCode 3500. Minimum Cost to Divide Array Into Subarrays
; long long minimumCost(int *nums, int numsSize, int *cost, int costSize, int k)
; 前缀和 + 区间 DP：
;   dp[i] = min_j ( prefixNums[j+1]*(prefixCost[j+1]-prefixCost[i])
;                   + k*(prefixCost[n]-prefixCost[i]) + dp[j+1] )
;
; System V AMD64 ABI:
;   rdi = nums, esi = numsSize, rdx = cost, ecx = costSize, r8d = k

default rel

section .bss
align 8
mc_pn:
    resq 1005
mc_pc:
    resq 1005
mc_dp:
    resq 1005

section .text
global minimumCost
minimumCost:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     r14, rdx                ; cost
    mov     r15d, r8d               ; k
    lea     rbx, [rel mc_pn]
    lea     rbp, [rel mc_pc]

    mov     qword [rbx], 0
    mov     qword [rbp], 0
    xor     ecx, ecx
.prefix:
    cmp     ecx, r13d
    jge     .p_done
    movsxd  rax, ecx

    mov     edx, [r12 + rax*4]
    movsxd  rdx, edx
    add     rdx, [rbx + rax*8]
    mov     [rbx + rax*8 + 8], rdx

    mov     edx, [r14 + rax*4]
    movsxd  rdx, edx
    add     rdx, [rbp + rax*8]
    mov     [rbp + rax*8 + 8], rdx

    inc     ecx
    jmp     .prefix
.p_done:

    lea     r8, [rel mc_dp]
    movsxd  rax, r13d
    mov     qword [r8 + rax*8], 0   ; dp[n] = 0
    mov     ecx, r13d
    dec     ecx                     ; i = n-1
.i_loop:
    cmp     ecx, 0
    jl      .done
    mov     r9, 0x7fffffffffffffff  ; best = INT64_MAX
    mov     edx, ecx                ; j = i
.j_loop:
    cmp     edx, r13d
    jge     .j_done
    movsxd  rax, edx
    mov     r10, [rbx + rax*8 + 8]  ; prefixNums[j+1]
    movsxd  rsi, ecx
    mov     r11, [rbp + rax*8 + 8]  ; prefixCost[j+1]
    sub     r11, [rbp + rsi*8]      ; - prefixCost[i]
    imul    r10, r11

    mov     r11, [rbp + r13*8]      ; prefixCost[n]
    sub     r11, [rbp + rsi*8]
    imul    r11, r15                ; k * (...)
    add     r10, r11
    add     r10, [r8 + rax*8 + 8]   ; + dp[j+1]

    cmp     r10, r9
    jge     .j_next
    mov     r9, r10
.j_next:
    inc     edx
    jmp     .j_loop
.j_done:
    movsxd  rax, ecx
    mov     [r8 + rax*8], r9
    dec     ecx
    jmp     .i_loop

.done:
    mov     rax, [r8]               ; dp[0]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
