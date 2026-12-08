; LeetCode 3250. Find the Count of Monotonic Pairs I
; int countOfPairs(int *nums, int numsSize)
; 令 a 非降、b 非增且 a[i] + b[i] = nums[i]。
; 由于 b[i] = nums[i] - a[i]，b 非增等价于
;   a[i] - a[i-1] >= nums[i] - nums[i-1]。
; 设 dp[i][v] 表示 a[i] = v 的方案数，转移为
;   dp[i][v] = sum(dp[i-1][u])，u <= min(nums[i-1], v - d)。
; 用前缀和优化到 O(numsSize * max(nums))，结果模 1e9+7。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .bss
align 4
dp_prev:
    resd 1005
dp_cur:
    resd 1005
pref_sum:
    resd 1005

section .text
global countOfPairs
countOfPairs:
    push    r12
    push    r13
    push    r14

    mov     r12, rdi
    mov     r13d, esi
    test    r13d, r13d
    jle     .zero

    ; 清空静态数组
    lea     rdi, [rel dp_prev]
    xor     eax, eax
    mov     ecx, 1005
    rep     stosd
    lea     rdi, [rel dp_cur]
    xor     eax, eax
    mov     ecx, 1005
    rep     stosd
    lea     rdi, [rel pref_sum]
    xor     eax, eax
    mov     ecx, 1005
    rep     stosd

    ; 初始：a[0] = v，v = 0..nums[0]
    mov     r8d, dword [r12]
    lea     rdi, [rel dp_prev]
    xor     ecx, ecx
.base:
    cmp     ecx, r8d
    jg      .base_done
    mov     dword [rdi + rcx*4], 1
    inc     ecx
    jmp     .base
.base_done:
    mov     r14d, 1                 ; i

.loop:
    cmp     r14d, r13d
    jge     .answer
    mov     r8d, dword [r12 + r14*4 - 4]    ; nums[i-1]
    mov     r9d, dword [r12 + r14*4]        ; nums[i]

    ; pref_sum[k+1] = sum(dp_prev[0..k])
    lea     rdi, [rel dp_prev]
    lea     rsi, [rel pref_sum]
    xor     ecx, ecx
    xor     eax, eax
.prefix:
    cmp     ecx, r8d
    jg      .prefix_done
    add     eax, dword [rdi + rcx*4]
    cmp     eax, 1000000007
    jb      .prefix_ok
    sub     eax, 1000000007
.prefix_ok:
    mov     dword [rsi + rcx*4 + 4], eax
    inc     ecx
    jmp     .prefix
.prefix_done:
    mov     dword [rsi], 0

    mov     r10d, r9d
    sub     r10d, r8d               ; d = nums[i] - nums[i-1]
    jns     .d_ok
    xor     r10d, r10d              ; a 非降要求 u <= v，等价于 d >= 0
.d_ok:
    xor     ecx, ecx
    lea     rdi, [rel dp_cur]
.value:
    cmp     ecx, r9d
    jg      .values_done
    mov     eax, ecx
    sub     eax, r10d               ; limit = v - d
    cmp     eax, r8d
    jle     .limit_ok
    mov     eax, r8d
.limit_ok:
    test    eax, eax
    js      .zero_value
    lea     rsi, [rel pref_sum]
    mov     eax, dword [rsi + rax*4 + 4]
    jmp     .store
.zero_value:
    xor     eax, eax
.store:
    mov     dword [rdi + rcx*4], eax
    inc     ecx
    jmp     .value
.values_done:

    ; dp_prev = dp_cur（只需复制 0..nums[i]）
    lea     rsi, [rel dp_cur]
    lea     rdi, [rel dp_prev]
    xor     ecx, ecx
.copy:
    cmp     ecx, r9d
    jg      .copy_done
    mov     eax, dword [rsi + rcx*4]
    mov     dword [rdi + rcx*4], eax
    inc     ecx
    jmp     .copy
.copy_done:
    inc     r14d
    jmp     .loop

.answer:
    mov     r8d, dword [r12 + r13*4 - 4]    ; nums[n-1]
    lea     rdi, [rel dp_prev]
    xor     ecx, ecx
    xor     eax, eax
.sum_loop:
    cmp     ecx, r8d
    jg      .sum_done
    movsxd  rdx, dword [rdi + rcx*4]
    add     rax, rdx
    inc     ecx
    jmp     .sum_loop
.sum_done:
    mov     rcx, 1000000007
    xor     edx, edx
    div     rcx
    mov     eax, edx
    jmp     .ret

.zero:
    xor     eax, eax
.ret:
    pop     r14
    pop     r13
    pop     r12
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
