; LeetCode 1770. Maximum Score from Performing Multiplication Operations
; int maximumScore(int *nums, int numsSize, int *multipliers, int multipliersSize)
; 区间 DP：执行 i 次操作后，若从左侧取了 j 个数，则从右侧取了 i-j 个数。
; dp[j] 表示该状态的最大得分，按 i 递增、j 递减更新即可使用一维数组。
; 转移：
;   dp[j] = max(dp[j] + m[i-1]*nums[n-1-(i-j)],      // 本次取右端
;               dp[j-1] + m[i-1]*nums[j-1])          // 本次取左端
;
; System V AMD64 ABI: rdi = nums, esi = numsSize,
;                     rdx = multipliers, ecx = multipliersSize

default rel

section .bss
align 8
mul_dp:
    resq 1005

section .text
global maximumScore
maximumScore:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi                ; nums
    mov     r12, rdx                ; multipliers
    mov     r13d, esi               ; n
    mov     r14d, ecx               ; m
    lea     r15, [rel mul_dp]
    mov     qword [r15], 0

    mov     r10d, 1                 ; i = 1..m
.outer:
    cmp     r10d, r14d
    jg      .finish
    mov     eax, r10d
    dec     eax
    movsxd  r11, dword [r12 + rax*4] ; m[i-1]
    mov     r9d, r10d               ; j = i..0

.inner:
    test    r9d, r9d
    jz      .j_zero
    cmp     r9d, r10d
    je      .j_full

    ; 一般情况
    mov     eax, r10d
    sub     eax, r9d
    mov     ecx, r13d
    dec     ecx
    sub     ecx, eax                ; 右端下标
    mov     rax, qword [r15 + r9*8]
    movsxd  rcx, dword [rbx + rcx*4]
    imul    rcx, r11
    add     rax, rcx

    mov     rdx, qword [r15 + r9*8 - 8]
    mov     r8d, r9d
    dec     r8d
    movsxd  rcx, dword [rbx + r8*4]
    imul    rcx, r11
    add     rdx, rcx

    cmp     rax, rdx
    jge     .store
    mov     rax, rdx
.store:
    mov     qword [r15 + r9*8], rax
    jmp     .next_j

.j_zero:
    ; 全部从右侧取
    mov     rax, qword [r15]
    mov     ecx, r13d
    sub     ecx, r10d
    movsxd  rcx, dword [rbx + rcx*4]
    imul    rcx, r11
    add     rax, rcx
    mov     qword [r15], rax
    jmp     .next_j

.j_full:
    ; 全部从左侧取
    mov     rax, qword [r15 + r10*8 - 8]
    mov     ecx, r10d
    dec     ecx
    movsxd  rcx, dword [rbx + rcx*4]
    imul    rcx, r11
    add     rax, rcx
    mov     qword [r15 + r10*8], rax

.next_j:
    dec     r9d
    jns     .inner
    inc     r10d
    jmp     .outer

.finish:
    mov     rax, qword [r15]
    mov     ecx, 1
.max_loop:
    cmp     ecx, r14d
    jg      .ret
    mov     rdx, qword [r15 + rcx*8]
    cmp     rdx, rax
    jle     .max_next
    mov     rax, rdx
.max_next:
    inc     ecx
    jmp     .max_loop

.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
