; LeetCode 2448. Minimum Cost to Make Array Equal
; long long minCost(int *nums, int numsSize, int *cost, int costSize)
; 目标值取加权中位数；代价函数是凸函数，用二分查找确定中位数后计算总代价。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = cost,
;                    ecx = costSize, 返回值 rax

default rel

section .text
; rdi = nums, esi = n, rdx = cost, ecx = x -> rax = 总代价
mc_cost:
    xor     r8, r8                  ; 总代价（64 位）
    xor     r9d, r9d
.loop:
    cmp     r9d, esi
    jge     .ret
    mov     eax, dword [rdi + r9 * 4]
    sub     eax, ecx
    mov     r10d, eax
    sar     r10d, 31
    xor     eax, r10d
    sub     eax, r10d               ; eax = |nums[i] - x|
    mov     r11d, dword [rdx + r9 * 4]
    imul    rax, r11
    add     r8, rax
    inc     r9d
    jmp     .loop
.ret:
    mov     rax, r8
    ret

global minCost
minCost:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8
    mov     rbx, rdi                ; nums
    mov     ebp, esi                ; numsSize
    mov     r12, rdx                ; cost

    ; high = max(nums)
    mov     r14d, dword [rbx]
    mov     ecx, 1
.max_loop:
    cmp     ecx, ebp
    jge     .bs_setup
    mov     eax, dword [rbx + rcx * 4]
    cmp     eax, r14d
    jle     .max_next
    mov     r14d, eax
.max_next:
    inc     ecx
    jmp     .max_loop

.bs_setup:
    xor     r13d, r13d              ; low = 0
.bs:
    cmp     r13d, r14d
    jge     .answer
    mov     r15d, r13d
    add     r15d, r14d
    sar     r15d, 1                 ; mid

    mov     rdi, rbx
    mov     esi, ebp
    mov     rdx, r12
    mov     ecx, r15d
    call    mc_cost
    mov     qword [rsp], rax        ; f(mid)

    mov     rdi, rbx
    mov     esi, ebp
    mov     rdx, r12
    lea     ecx, [r15 + 1]
    call    mc_cost                 ; f(mid+1)

    cmp     qword [rsp], rax
    jle     .go_left                ; f(mid) <= f(mid+1)，向左收缩
    lea     r13d, [r15 + 1]
    jmp     .bs
.go_left:
    mov     r14d, r15d
    jmp     .bs

.answer:
    mov     rdi, rbx
    mov     esi, ebp
    mov     rdx, r12
    mov     ecx, r13d
    call    mc_cost
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
