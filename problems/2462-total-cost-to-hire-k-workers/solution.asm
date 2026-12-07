; LeetCode 2462. Total Cost to Hire K Workers
; long long totalCost(int *costs, int costsSize, int k, int candidates)
; 左右各维护一个小根堆。每轮从两个堆顶中取较小者，若相同取左侧；
; 取出后从同侧未分配区间补充下一个候选。使用数组实现二叉堆。
;
; System V AMD64 ABI:
;   rdi = costs, esi = costsSize, edx = k, ecx = candidates

default rel

section .bss
align 4
tc_left:
    resd 100005
tc_right:
    resd 100005

section .text
global totalCost
totalCost:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8
    mov     dword [rsp], esi        ; n

    mov     r10, rdi                ; costs
    mov     ebp, edx                ; k
    mov     r12d, ecx               ; candidates
    xor     ebx, ebx                ; total cost
    lea     rsi, [rel tc_left]
    lea     rdi, [rel tc_right]
    xor     r15d, r15d              ; left heap size
    xor     r8d, r8d                ; right heap size

    mov     r13d, r12d
    cmp     r13d, dword [rsp]
    jle     .l_ok
    mov     r13d, dword [rsp]
.l_ok:
    mov     r14d, dword [rsp]
    dec     r14d                    ; r = n - 1

    ; 左堆初始为 costs[0 .. l-1]
    xor     eax, eax
.init_left:
    cmp     eax, r13d
    jge     .init_right
    mov     edx, dword [r10 + rax*4]
    mov     ecx, r15d
.pu_l:
    test    ecx, ecx
    jz      .pu_l_put
    lea     r11d, [rcx - 1]
    sar     r11d, 1
    mov     r9d, dword [rsi + r11*4]
    cmp     r9d, edx
    jle     .pu_l_put
    mov     dword [rsi + rcx*4], r9d
    mov     ecx, r11d
    jmp     .pu_l
.pu_l_put:
    mov     dword [rsi + rcx*4], edx
    inc     r15d
    inc     eax
    jmp     .init_left

    ; 右堆从末尾向前最多 candidates 个
.init_right:
    cmp     r14d, r13d
    jl      .main
    cmp     r8d, r12d
    jge     .main
    mov     edx, dword [r10 + r14*4]
    mov     ecx, r8d
.pu_r:
    test    ecx, ecx
    jz      .pu_r_put
    lea     r11d, [rcx - 1]
    sar     r11d, 1
    mov     r9d, dword [rdi + r11*4]
    cmp     r9d, edx
    jle     .pu_r_put
    mov     dword [rdi + rcx*4], r9d
    mov     ecx, r11d
    jmp     .pu_r
.pu_r_put:
    mov     dword [rdi + rcx*4], edx
    inc     r8d
    dec     r14d
    jmp     .init_right

.main:
    test    ebp, ebp
    jle     .done
    test    r15d, r15d
    jz      .pick_right
    test    r8d, r8d
    jz      .pick_left
    mov     eax, dword [rsi]
    cmp     eax, dword [rdi]
    jle     .pick_left
    jmp     .pick_right

.pick_left:
    movsxd  rax, dword [rsi]
    add     rbx, rax
    dec     r15d
    jz      .refill_left
    mov     edx, dword [rsi + r15*4]
    xor     ecx, ecx
.sift_l:
    lea     r9d, [rcx*2 + 1]
    cmp     r9d, r15d
    jge     .sift_l_end
    lea     r11d, [r9 + 1]
    cmp     r11d, r15d
    jge     .sift_l_child
    mov     eax, dword [rsi + r11*4]
    cmp     eax, dword [rsi + r9*4]
    jge     .sift_l_child
    mov     r9d, r11d
.sift_l_child:
    mov     eax, dword [rsi + r9*4]
    cmp     eax, edx
    jge     .sift_l_end
    mov     dword [rsi + rcx*4], eax
    mov     ecx, r9d
    jmp     .sift_l
.sift_l_end:
    mov     dword [rsi + rcx*4], edx
.refill_left:
    cmp     r13d, r14d
    jg      .consume
    mov     edx, dword [r10 + r13*4]
    mov     ecx, r15d
.pu_l2:
    test    ecx, ecx
    jz      .pu_l2_put
    lea     r11d, [rcx - 1]
    sar     r11d, 1
    mov     r9d, dword [rsi + r11*4]
    cmp     r9d, edx
    jle     .pu_l2_put
    mov     dword [rsi + rcx*4], r9d
    mov     ecx, r11d
    jmp     .pu_l2
.pu_l2_put:
    mov     dword [rsi + rcx*4], edx
    inc     r15d
    inc     r13d
    jmp     .consume

.pick_right:
    movsxd  rax, dword [rdi]
    add     rbx, rax
    dec     r8d
    jz      .refill_right
    mov     edx, dword [rdi + r8*4]
    xor     ecx, ecx
.sift_r:
    lea     r9d, [rcx*2 + 1]
    cmp     r9d, r8d
    jge     .sift_r_end
    lea     r11d, [r9 + 1]
    cmp     r11d, r8d
    jge     .sift_r_child
    mov     eax, dword [rdi + r11*4]
    cmp     eax, dword [rdi + r9*4]
    jge     .sift_r_child
    mov     r9d, r11d
.sift_r_child:
    mov     eax, dword [rdi + r9*4]
    cmp     eax, edx
    jge     .sift_r_end
    mov     dword [rdi + rcx*4], eax
    mov     ecx, r9d
    jmp     .sift_r
.sift_r_end:
    mov     dword [rdi + rcx*4], edx
.refill_right:
    cmp     r14d, r13d
    jl      .consume
    mov     edx, dword [r10 + r14*4]
    mov     ecx, r8d
.pu_r2:
    test    ecx, ecx
    jz      .pu_r2_put
    lea     r11d, [rcx - 1]
    sar     r11d, 1
    mov     r9d, dword [rdi + r11*4]
    cmp     r9d, edx
    jle     .pu_r2_put
    mov     dword [rdi + rcx*4], r9d
    mov     ecx, r11d
    jmp     .pu_r2
.pu_r2_put:
    mov     dword [rdi + rcx*4], edx
    inc     r8d
    dec     r14d

.consume:
    dec     ebp
    jmp     .main

.done:
    mov     rax, rbx
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
