; LeetCode 2457. Minimum Addition to Make Integer Beautiful
; long long makeIntegerBeautiful(long long n, int target)
; 逐次把 n 向上取整到 10、100、1000……的倍数，检查结果的数位和，
; 找到第一个数位和不超过 target 的候选值，其与 n 的差即为最小增量。
;
; System V AMD64 ABI: rdi = n, esi = target, 返回值 rax

default rel

section .text
; rdi = 非负整数 -> eax = 数位和
mb_digit_sum:
    xor     r8d, r8d
    mov     r9, 10
.loop:
    test    rdi, rdi
    jz      .ret
    mov     rax, rdi
    xor     edx, edx
    div     r9                      ; rax = rdi / 10, rdx = 最后一位
    add     r8d, edx
    mov     rdi, rax
    jmp     .loop
.ret:
    mov     eax, r8d
    ret

global makeIntegerBeautiful
makeIntegerBeautiful:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi                ; 原始 n
    mov     ebp, esi                ; target

    ; n 本身已经美丽则无需增加
    call    mb_digit_sum
    cmp     eax, ebp
    jle     .zero

    mov     r12, 10                 ; 当前 10 的幂
    mov     r13d, 1                 ; 迭代次数上限保护
.loop:
    ; rem = n % power
    mov     rax, rbx
    xor     edx, edx
    div     r12

    ; add = (power - rem) % power，即补齐到 power 的倍数所需增量
    mov     r14, r12
    sub     r14, rdx
    cmp     r14, r12
    jb      .add_ok
    xor     r14d, r14d
.add_ok:
    ; candidate = n + add
    mov     r15, rbx
    add     r15, r14

    mov     rdi, r15
    call    mb_digit_sum
    cmp     eax, ebp
    jle     .found

    imul    r12, r12, 10
    inc     r13d
    cmp     r13d, 19
    jl      .loop

.found:
    mov     rax, r14
    jmp     .ret
.zero:
    xor     eax, eax

.ret:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
