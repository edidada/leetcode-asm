; LeetCode 3495. Minimum Operations to Make Array Elements Zero
; long long minOperations(int **queries, int queriesSize, int *queriesColSize)
; 一次操作把两个数变成 floor(x/4)。数 x 需要 ceil(log4(x)) 次单独操作。
; 区间 [l, r] 的总需求为 need(l..r)，每次操作可配对两个需求，答案即 ceil(need/2)。
; 用 4 的幂分段计算前缀需求。
;
; System V AMD64 ABI:
;   rdi = queries, esi = queriesSize, rdx = queriesColSize

default rel

section .text
global minOperations
minOperations:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12, rdi                ; queries
    mov     r13d, esi               ; queriesSize
    xor     ebp, ebp                ; ans
    xor     r15d, r15d              ; 查询下标
.qloop:
    cmp     r15d, r13d
    jge     .done

    movsxd  rcx, r15d
    mov     r8, [r12 + rcx*8]       ; 行指针
    mov     ebx, [r8]               ; l
    mov     r14d, [r8 + 4]          ; r

    mov     edi, r14d
    call    mo_f
    mov     [rsp], rax              ; f(r)

    mov     edi, ebx
    dec     edi
    call    mo_f                    ; f(l-1)

    mov     rcx, [rsp]
    sub     rcx, rax
    add     rcx, 1
    shr     rcx, 1                  ; ceil(total / 2)

    ; mx = need(r)：最小的 p 使 4^p > r
    mov     eax, 1
    xor     edx, edx
.mx_loop:
    cmp     rax, r14
    jg      .mx_done
    inc     edx
    shl     rax, 2
    jmp     .mx_loop
.mx_done:
    cmp     rdx, rcx
    jle     .use_ceil
    mov     rcx, rdx
.use_ceil:
    add     rbp, rcx

    inc     r15d
    jmp     .qloop

.done:
    mov     rax, rbp
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; rax = sum_{x=1..n} ceil(log4(x))，n 在 edi，返回 rax。
; 只破坏 rax, rcx, rdx, rsi, rdi（rdi 只读）。
mo_f:
    xor     eax, eax
    test    edi, edi
    jle     .f_ret
    mov     ecx, 1                  ; base = 4^k
    mov     edx, 1                  ; 该段每个数需要的次数
.f_loop:
    cmp     rcx, rdi
    jg      .f_ret
    mov     rsi, rcx
    shl     rsi, 2
    dec     rsi                     ; base*4 - 1
    cmp     rsi, rdi
    jle     .have_end
    mov     rsi, rdi
.have_end:
    sub     rsi, rcx
    inc     rsi                     ; 段内数量
    imul    rsi, rdx
    add     rax, rsi
    shl     rcx, 2
    inc     edx
    jmp     .f_loop
.f_ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
