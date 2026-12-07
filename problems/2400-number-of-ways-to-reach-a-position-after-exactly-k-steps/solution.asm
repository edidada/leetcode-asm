; LeetCode 2400. Number of Ways to Reach a Position After Exactly k Steps
; int numberOfWays(int startPos, int endPos, int k)
; 在 [startPos-k, startPos+k] 上做滚动 DP，每步由左右相邻位置转移而来，结果取模 1e9+7。
;
; System V AMD64 ABI: edi = startPos, esi = endPos, edx = k, 返回值 eax

default rel

%define MOD 1000000007

section .bss
align 8
nw_cur:
    resd 2003
nw_next:
    resd 2003

section .text
global numberOfWays
numberOfWays:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edx               ; k
    mov     r13d, edi               ; startPos
    mov     r14d, esi               ; endPos

    ; 数组长度 2k+1，下标 i 表示位置 startPos-k+i
    lea     r15d, [r12 + r12]
    inc     r15d

    lea     rbx, [rel nw_cur]
    lea     rbp, [rel nw_next]

    ; 清零当前层
    xor     ecx, ecx
.zero:
    cmp     ecx, r15d
    jge     .set_start
    mov     dword [rbx + rcx * 4], 0
    inc     ecx
    jmp     .zero

.set_start:
    mov     dword [rbx + r12 * 4], 1 ; 起点

    mov     r9d, 1                   ; 当前步数
.step_loop:
    cmp     r9d, r12d
    jg      .finish

    ; 清零下一层
    xor     ecx, ecx
.clear_next:
    cmp     ecx, r15d
    jge     .spread
    mov     dword [rbp + rcx * 4], 0
    inc     ecx
    jmp     .clear_next

.spread:
    xor     ecx, ecx
.spread_loop:
    cmp     ecx, r15d
    jge     .next_step
    mov     eax, dword [rbx + rcx * 4]
    test    eax, eax
    jz      .spread_next

    ; 向左一步
    test    ecx, ecx
    jz      .no_left
    mov     edx, dword [rbp + rcx * 4 - 4]
    add     edx, eax
    cmp     edx, MOD
    jb      .left_ok
    sub     edx, MOD
.left_ok:
    mov     dword [rbp + rcx * 4 - 4], edx
.no_left:
    ; 向右一步
    lea     edx, [rcx + 1]
    cmp     edx, r15d
    jge     .spread_next
    mov     edi, dword [rbp + rcx * 4 + 4]
    add     edi, eax
    cmp     edi, MOD
    jb      .right_ok
    sub     edi, MOD
.right_ok:
    mov     dword [rbp + rcx * 4 + 4], edi

.spread_next:
    inc     ecx
    jmp     .spread_loop

.next_step:
    ; 交换当前层与下一层
    mov     rax, rbx
    mov     rbx, rbp
    mov     rbp, rax
    inc     r9d
    jmp     .step_loop

.finish:
    ; 目标下标 = k + endPos - startPos
    mov     eax, r14d
    sub     eax, r13d
    add     eax, r12d
    js      .out_of_range
    mov     ecx, r12d
    add     ecx, ecx
    cmp     eax, ecx
    jg      .out_of_range
    mov     eax, dword [rbx + rax * 4]
    jmp     .ret
.out_of_range:
    xor     eax, eax

.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
