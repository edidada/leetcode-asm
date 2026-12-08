; LeetCode 3589. Count Prime-Gap Balanced Subarrays
; int primeSubarray(int *nums, int numsSize, int k)
; 滑动窗口 + 两个单调队列维护窗口中质数的最大值和最小值。
; 当最大值 - 最小值 > k 时右移左边界。对每个右端点 r，记最近两个质数
; 下标为 prev1（最近）和 prev2（次近）；所有起点 s ∈ [L, prev2] 都能
; 保证窗口内至少有两个质数，故贡献 prev2 - L + 1。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

default rel

%define PGS_MAX 50005

section .bss
align 4
pq_sieve:
    resb PGS_MAX

section .text

global primeSubarray
primeSubarray:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     r12, rdi                 ; nums
    mov     r13d, esi                ; n
    mov     r14d, edx                ; k

    lea     r11, [rel pq_sieve]
    xor     ecx, ecx
.set_one:
    mov     byte [r11 + rcx], 1
    inc     ecx
    cmp     ecx, PGS_MAX
    jl      .set_one
    mov     byte [r11], 0
    mov     byte [r11 + 1], 0

    mov     ecx, 2
.sieve_outer:
    cmp     ecx, 224
    jge     .sieve_done
    cmp     byte [r11 + rcx], 0
    je      .sieve_next
    mov     eax, ecx
    imul    eax, ecx
.mark:
    cmp     eax, 50000
    jg      .sieve_next
    mov     byte [r11 + rax], 0
    add     eax, ecx
    jmp     .mark
.sieve_next:
    inc     ecx
    jmp     .sieve_outer
.sieve_done:

    lea     r9, [rel pgs_maxq]
    lea     r10, [rel pgs_minq]

    xor     ebx, ebx                 ; 左边界 L
    xor     ebp, ebp                 ; 最大队列头
    mov     dword [rsp + 0], 0       ; 最大队列尾
    mov     dword [rsp + 4], 0       ; 最小队列头
    mov     dword [rsp + 8], 0       ; 最小队列尾
    mov     dword [rsp + 12], -1     ; prev1
    mov     dword [rsp + 16], -1     ; prev2
    mov     dword [rsp + 20], 0      ; 答案

    xor     r15d, r15d               ; r
.loop:
    cmp     r15d, r13d
    jge     .done

    mov     eax, dword [r12 + r15*4]
    cmp     byte [r11 + rax], 0
    je      .not_prime

    ; 最大单调队列（按质数值递减）
    mov     r8d, dword [rsp + 0]
.max_pop:
    cmp     r8d, ebp
    jle     .max_push
    mov     edx, dword [r9 + r8*4 - 4]
    cmp     dword [r12 + rdx*4], eax
    jg      .max_push
    dec     r8d
    jmp     .max_pop
.max_push:
    mov     dword [r9 + r8*4], r15d
    inc     r8d
    mov     dword [rsp + 0], r8d

    ; 最小单调队列（按质数值递增）
    mov     r8d, dword [rsp + 8]
.min_pop:
    cmp     r8d, dword [rsp + 4]
    jle     .min_push
    mov     edx, dword [r10 + r8*4 - 4]
    cmp     dword [r12 + rdx*4], eax
    jl      .min_push
    dec     r8d
    jmp     .min_pop
.min_push:
    mov     dword [r10 + r8*4], r15d
    inc     r8d
    mov     dword [rsp + 8], r8d

    mov     eax, dword [rsp + 12]
    mov     dword [rsp + 16], eax
    mov     dword [rsp + 12], r15d

.not_prime:
    ; 收缩到窗口中质数极差 <= k
.shrink:
    cmp     ebp, dword [rsp + 0]
    jge     .shrink_done
    mov     eax, dword [rsp + 4]
    cmp     eax, dword [rsp + 8]
    jge     .shrink_done

    mov     eax, dword [r9 + rbp*4]
    mov     ecx, dword [r12 + rax*4]
    mov     eax, dword [rsp + 4]
    mov     edx, dword [r10 + rax*4]
    mov     edx, dword [r12 + rdx*4]
    sub     ecx, edx
    cmp     ecx, r14d
    jle     .shrink_done

    inc     ebx
.pop_max:
    cmp     ebp, dword [rsp + 0]
    jge     .pop_min
    mov     eax, dword [r9 + rbp*4]
    cmp     eax, ebx
    jge     .pop_min
    inc     ebp
    jmp     .pop_max
.pop_min:
    mov     eax, dword [rsp + 4]
    cmp     eax, dword [rsp + 8]
    jge     .shrink
    mov     edx, dword [r10 + rax*4]
    cmp     edx, ebx
    jge     .shrink
    inc     dword [rsp + 4]
    jmp     .pop_min

.shrink_done:
    mov     eax, dword [rsp + 16]    ; prev2
    sub     eax, ebx
    inc     eax
    jle     .no_count
    add     dword [rsp + 20], eax
.no_count:
    inc     r15d
    jmp     .loop

.done:
    mov     eax, dword [rsp + 20]
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .bss
align 4
pgs_maxq:
    resd PGS_MAX
pgs_minq:
    resd PGS_MAX

section .note.GNU-stack noalloc noexec nowrite progbits
