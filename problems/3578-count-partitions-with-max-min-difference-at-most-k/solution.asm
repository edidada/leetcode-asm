; LeetCode 3578. Count Partitions With Max-Min Difference at Most K
; int countPartitions(int *nums, int numsSize, int k)
; dp[i] 表示前 i 个元素的分区方案数。最后一段的起点 j 必须满足
; nums[j..i-1] 的 max-min <= k。用两个单调队列维护窗口最大值/最小值，
; 滑出左边界 L，则 dp[i] = S[i-1] - S[L-1]（S 为 dp 的前缀和）。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

default rel

%define CP_MOD 1000000007

section .bss
align 4
cp_pref:
    resd 100005
cp_maxq:
    resd 100005
cp_minq:
    resd 100005

section .text
global countPartitions
countPartitions:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     r12, rdi                 ; nums
    mov     r13d, esi                ; n
    mov     r14d, edx                ; k

    lea     r8, [rel cp_pref]
    lea     r9, [rel cp_maxq]
    lea     r10, [rel cp_minq]

    mov     dword [r8], 1            ; S[0] = dp[0] = 1
    xor     ebx, ebx                 ; 窗口左端点 L
    xor     ebp, ebp                 ; 最大队列头
    mov     dword [rsp + 0], 0       ; 最大队列尾
    mov     dword [rsp + 4], 0       ; 最小队列头
    mov     dword [rsp + 8], 0       ; 最小队列尾

    mov     r15d, 1                  ; i
.loop:
    cmp     r15d, r13d
    jg      .done

    mov     esi, r15d
    dec     esi                      ; r = i - 1
    mov     r11d, dword [r12 + rsi*4]

    ; 最大单调队列
    mov     eax, dword [rsp + 0]
.max_pop:
    cmp     eax, ebp
    jle     .max_push
    mov     edx, dword [r9 + rax*4 - 4]
    cmp     dword [r12 + rdx*4], r11d
    jg      .max_push
    dec     eax
    jmp     .max_pop
.max_push:
    mov     dword [r9 + rax*4], esi
    inc     eax
    mov     dword [rsp + 0], eax

    ; 最小单调队列
    mov     eax, dword [rsp + 8]
.min_pop:
    cmp     eax, dword [rsp + 4]
    jle     .min_push
    mov     edx, dword [r10 + rax*4 - 4]
    cmp     dword [r12 + rdx*4], r11d
    jl      .min_push
    dec     eax
    jmp     .min_pop
.min_push:
    mov     dword [r10 + rax*4], esi
    inc     eax
    mov     dword [rsp + 8], eax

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
    mov     eax, dword [r8 + r15*4 - 4]   ; S[i-1]
    test    ebx, ebx
    jz      .no_sub
    mov     edx, dword [r8 + rbx*4 - 4]   ; S[L-1]
    sub     eax, edx
    jns     .no_sub
    add     eax, CP_MOD
    jmp     .no_sub

.no_sub:
    mov     edx, dword [r8 + r15*4 - 4]
    add     edx, eax
    cmp     edx, CP_MOD
    jl      .store_s
    sub     edx, CP_MOD
.store_s:
    mov     dword [r8 + r15*4], edx

    inc     r15d
    jmp     .loop

.done:
    mov     eax, dword [r8 + r13*4]
    mov     edx, dword [r8 + r13*4 - 4]
    sub     eax, edx
    jns     .ret
    add     eax, CP_MOD
.ret:
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
