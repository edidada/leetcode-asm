; LeetCode 3556. Sum of Largest Prime Substrings
; long long sumOfLargestPrimes(char *s)
; s 长度不超过 10。枚举所有子串并转成整数，判断质数，维护最大的 3 个不同质数。
;
; System V AMD64 ABI: rdi = s

default rel

section .text
global sumOfLargestPrimes
sumOfLargestPrimes:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16

    mov     r12, rdi                ; s
    xor     r13d, r13d
.len:
    cmp     byte [r12 + r13], 0
    je      .len_done
    inc     r13d
    jmp     .len
.len_done:

    xor     r14, r14                ; 第一大
    xor     r15, r15                ; 第二大
    xor     rbx, rbx                ; 第三大
    xor     ebp, ebp                ; 起始位置

.start:
    cmp     ebp, r13d
    jge     .done
    xor     eax, eax                ; 当前子串数值
    mov     esi, ebp                ; 结束位置
.inner:
    cmp     esi, r13d
    jge     .next_start
    movsxd  rdx, esi
    movzx   edx, byte [r12 + rdx]
    sub     edx, '0'
    imul    rax, rax, 10
    add     rax, rdx
    mov     [rsp], esi              ; 保存结束位置

    mov     [rsp + 8], rax          ; 保存候选值
    cmp     rax, 2
    jl      .cont
    call    sp_isprime
    test    eax, eax
    jz      .cont
    mov     rax, [rsp + 8]

    ; 去重
    cmp     rax, r14
    je      .cont
    cmp     rax, r15
    je      .cont
    cmp     rax, rbx
    je      .cont

    ; 插入最大的三个
    cmp     rax, r14
    jle     .try_second
    mov     rbx, r15
    mov     r15, r14
    mov     r14, rax
    jmp     .cont
.try_second:
    cmp     rax, r15
    jle     .try_third
    mov     rbx, r15
    mov     r15, rax
    jmp     .cont
.try_third:
    cmp     rax, rbx
    jle     .cont
    mov     rbx, rax
.cont:
    mov     rax, [rsp + 8]          ; 恢复子串数值
    mov     esi, [rsp]
    inc     esi
    jmp     .inner
.next_start:
    inc     ebp
    jmp     .start

.done:
    mov     rax, r14
    add     rax, r15
    add     rax, rbx
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; rax = x，返回 eax = 1 表示质数，0 表示非质数。
; 破坏 rax, rcx, rdx, rsi（调用者已把候选值保存到栈上）。
sp_isprime:
    cmp     rax, 2
    jl      .no
    je      .yes
    test    rax, 1
    jz      .no
    mov     rcx, 3
.loop:
    mov     rdx, rcx
    imul    rdx, rdx
    cmp     rdx, rax
    ja      .yes
    mov     rsi, rax
    xor     edx, edx
    div     rcx
    test    rdx, rdx
    jz      .no
    mov     rax, rsi
    add     rcx, 2
    jmp     .loop
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
