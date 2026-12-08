; LeetCode 3366. Minimum Array Sum
; int minArraySum(int *nums, int numsSize, int k, int op1, int op2)
; 三维 DP 的滚动版本：dp[j][l] 表示处理到当前元素、已用 j 次操作 1 和
; l 次操作 2 时的最小和。每个元素可选择不用、只用操作 1、只用操作 2、
; 或两种都用（分别尝试两种先后顺序）。
;
; System V AMD64 ABI: rdi = nums, esi = n, edx = k, ecx = op1, r8d = op2

default rel

section .bss
align 4
ms_prev:
    resd 10201
ms_curr:
    resd 10201

section .text
global minArraySum
minArraySum:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 48

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     r14d, edx               ; k
    mov     r15d, ecx               ; op1
    mov     ebx, r8d                ; op2
    lea     ebp, [rbx + 1]          ; stride = op2 + 1

    ; total = (op1 + 1) * stride
    mov     r10d, r15d
    inc     r10d
    imul    r10d, ebp

    lea     rdi, [rel ms_prev]
    mov     eax, 1000000000
    mov     ecx, r10d
    rep stosd

    lea     rdi, [rel ms_curr]
    xor     eax, eax
    mov     ecx, r10d
    rep stosd

    lea     rax, [rel ms_prev]
    mov     dword [rax], 0          ; 一个元素都没处理时和为 0
    mov     qword [rsp], rax        ; prev
    lea     rax, [rel ms_curr]
    mov     qword [rsp + 8], rax    ; curr
    mov     dword [rsp + 24], ebp   ; stride
    mov     dword [rsp + 16], 0     ; i

.item_loop:
    mov     eax, dword [rsp + 16]
    cmp     eax, r13d
    jge     .items_done
    mov     ecx, dword [r12 + rax*4] ; x
    mov     dword [rsp + 20], ecx

    mov     eax, ecx
    inc     eax
    shr     eax, 1
    mov     dword [rsp + 32], eax   ; ceil(x / 2)

    sub     ecx, r14d
    mov     dword [rsp + 36], ecx   ; x - k

    xor     r8d, r8d                ; j
.j_loop:
    cmp     r8d, r15d
    jg      .j_done
    xor     r9d, r9d                ; l
.l_loop:
    cmp     r9d, ebx
    jg      .l_done

    mov     eax, r8d
    imul    eax, ebp
    add     eax, r9d
    mov     edx, eax                ; idx

    mov     rsi, qword [rsp]        ; prev
    mov     r10d, dword [rsi + rdx*4]
    add     r10d, dword [rsp + 20]  ; 不使用操作

    ; 只用操作 1
    test    r8d, r8d
    jz      .no_op1
    mov     eax, r8d
    dec     eax
    imul    eax, ebp
    add     eax, r9d
    mov     r11d, dword [rsi + rax*4]
    add     r11d, dword [rsp + 32]
    cmp     r11d, r10d
    cmovl   r10d, r11d
.no_op1:

    ; 只用操作 2
    test    r9d, r9d
    jz      .no_op2
    mov     eax, dword [rsp + 36]
    test    eax, eax
    js      .no_op2
    mov     eax, r8d
    imul    eax, ebp
    add     eax, r9d
    dec     eax
    mov     r11d, dword [rsi + rax*4]
    add     r11d, dword [rsp + 36]
    cmp     r11d, r10d
    cmovl   r10d, r11d
.no_op2:

    ; 两种操作都用
    test    r8d, r8d
    jz      .no_both
    test    r9d, r9d
    jz      .no_both
    mov     eax, r8d
    dec     eax
    imul    eax, ebp
    add     eax, r9d
    dec     eax                     ; (j-1)*stride + (l-1)

    ; 先操作 1，再操作 2
    mov     r11d, dword [rsp + 32]
    cmp     r11d, r14d
    jl      .both_second
    add     r11d, dword [rsi + rax*4]
    sub     r11d, r14d
    cmp     r11d, r10d
    cmovl   r10d, r11d
.both_second:
    ; 先操作 2，再操作 1
    mov     r11d, dword [rsp + 36]
    test    r11d, r11d
    js      .no_both
    inc     r11d
    shr     r11d, 1                 ; ceil((x-k)/2)
    add     r11d, dword [rsi + rax*4]
    cmp     r11d, r10d
    cmovl   r10d, r11d
.no_both:

    mov     rdi, qword [rsp + 8]    ; curr
    mov     dword [rdi + rdx*4], r10d
    inc     r9d
    jmp     .l_loop
.l_done:
    inc     r8d
    jmp     .j_loop
.j_done:

    ; 交换 prev / curr
    mov     rax, qword [rsp]
    mov     rdx, qword [rsp + 8]
    mov     qword [rsp], rdx
    mov     qword [rsp + 8], rax

    inc     dword [rsp + 16]
    jmp     .item_loop

.items_done:
    mov     eax, r15d
    inc     eax
    imul    eax, ebp
    mov     r9d, eax                ; total

    mov     rsi, qword [rsp]        ; 最终的 prev
    mov     r10d, 1000000000
    xor     ecx, ecx
.min_loop:
    cmp     ecx, r9d
    jge     .min_done
    mov     eax, dword [rsi + rcx*4]
    cmp     eax, r10d
    cmovl   r10d, eax
    inc     ecx
    jmp     .min_loop
.min_done:
    mov     eax, r10d

    add     rsp, 48
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
