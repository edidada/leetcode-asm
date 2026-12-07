; LeetCode 2297. Jump Game VIII
; long long minCost(int *nums, int numsSize, int *costs, int costsSize)
; dp[i] 表示到达 i 的最小花费。用两个单调栈维护所有可能跳到 i 的位置：
;   - maxStack 在 nums[i] >= 栈顶时弹出
;   - minStack 在 nums[i] < 栈顶时弹出
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = costs, ecx = costsSize

default rel

section .bss
align 8
jg_dp: resq 100005
align 4
jg_max: resd 100005
jg_min: resd 100005

section .text
global minCost
minCost:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14, rdx
    lea     r11, [rel jg_dp]
    lea     rbx, [rel jg_max]
    lea     rbp, [rel jg_min]

    mov     qword [r11], 0
    mov     rax, 0x3f3f3f3f3f3f3f3f
    mov     rcx, 1
.init:
    cmp     rcx, r13
    jge     .init_done
    mov     qword [r11 + rcx*8], rax
    inc     rcx
    jmp     .init
.init_done:
    xor     r15d, r15d              ; maxStack top
    xor     r10d, r10d              ; minStack top
    xor     r8d, r8d                ; i

.loop:
    cmp     r8d, r13d
    jge     .done
    mov     rdx, qword [r11 + r8*8] ; dp[i]
    movsxd  rdi, dword [r14 + r8*4] ; costs[i]

    ; maxStack: 弹出 nums[top] <= nums[i]
.max_loop:
    test    r15d, r15d
    jz      .max_done
    mov     ecx, r15d
    dec     ecx
    mov     r9d, dword [rbx + rcx*4]
    mov     eax, dword [r12 + r9*4]
    cmp     eax, dword [r12 + r8*4]
    jg      .max_done
    dec     r15d
    mov     rsi, qword [r11 + r9*8]
    add     rsi, rdi
    cmp     rsi, rdx
    jge     .max_loop
    mov     rdx, rsi
    jmp     .max_loop
.max_done:
    mov     dword [rbx + r15*4], r8d
    inc     r15d

    ; minStack: 弹出 nums[top] > nums[i]
.min_loop:
    test    r10d, r10d
    jz      .min_done
    mov     ecx, r10d
    dec     ecx
    mov     r9d, dword [rbp + rcx*4]
    mov     eax, dword [r12 + r9*4]
    cmp     eax, dword [r12 + r8*4]
    jle     .min_done
    dec     r10d
    mov     rsi, qword [r11 + r9*8]
    add     rsi, rdi
    cmp     rsi, rdx
    jge     .min_loop
    mov     rdx, rsi
    jmp     .min_loop
.min_done:
    mov     dword [rbp + r10*4], r8d
    inc     r10d

    mov     qword [r11 + r8*8], rdx
    inc     r8d
    jmp     .loop

.done:
    mov     rcx, r13
    dec     rcx
    mov     rax, qword [r11 + rcx*8]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
