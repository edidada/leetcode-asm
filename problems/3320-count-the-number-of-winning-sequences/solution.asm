; LeetCode 3320. Count The Number of Winning Sequences
; int countWinningSequences(char *s)
; 设 gap = Alice 得分 - Bob 得分，Bob 每轮的得分变化由双方出招决定。
; dp[last][gap] 滚动更新，最后统计 gap < 0 的方案数。
;
; 映射：F = 0, W = 1, E = 2（与题意中的 calc 一致）
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .rodata
align 4
; score[alice * 3 + bob] = Alice - Bob 的得分变化
t3320_score:
    dd 0, -1, 1
    dd 1, 0, -1
    dd -1, 1, 0

align 1
t3320_map:
    times 'E' db 0xFF
    db 2                        ; E
    times ('F' - 'E' - 1) db 0xFF
    db 0                        ; F
    times ('W' - 'F' - 1) db 0xFF
    db 1                        ; W
    times (256 - 'W' - 1) db 0xFF

section .bss
align 4
t3320_dp:
    resd 6036
t3320_ndp:
    resd 6036

section .text
global countWinningSequences
countWinningSequences:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    xor     r13d, r13d
.slen:
    cmp     byte [r12 + r13], 0
    je      .slen_done
    inc     r13d
    jmp     .slen
.slen_done:
    test    r13d, r13d
    jz      .zero

    lea     rdi, [rel t3320_dp]
    xor     eax, eax
    mov     ecx, 6036
    rep stosd
    lea     rbp, [rel t3320_dp]
    lea     rbx, [rel t3320_ndp]
    lea     r8, [rel t3320_score]
    lea     r9, [rel t3320_map]

    ; 第 0 轮
    movzx   eax, byte [r12]
    movzx   eax, byte [r9 + rax]    ; alice0
    xor     ecx, ecx                ; bob 的出招
.initloop:
    cmp     ecx, 3
    jge     .rows
    lea     edx, [rcx + rcx*2]
    add     edx, eax
    movsxd  rdx, dword [r8 + rdx*4]
    mov     esi, ecx
    imul    esi, 2011
    add     esi, 1005
    add     esi, edx
    mov     dword [rbp + rsi*4], 1
    inc     ecx
    jmp     .initloop

.rows:
    mov     r14d, 1                 ; i
.rowloop:
    cmp     r14d, r13d
    jge     .answer
    mov     rdi, rbx
    xor     eax, eax
    mov     ecx, 6036
    rep stosd
    movzx   eax, byte [r12 + r14]
    movzx   eax, byte [r9 + rax]
    mov     r15d, eax               ; alice
    xor     edx, edx                ; prev bob
.prev:
    cmp     edx, 3
    jge     .next_row
    mov     ecx, edx
    imul    ecx, 2011
    lea     rcx, [rbp + rcx*4]
    xor     esi, esi                ; gap 下标
.dloop:
    cmp     esi, 2011
    jge     .prev_next
    mov     eax, dword [rcx + rsi*4]
    test    eax, eax
    jz      .dnext
    xor     edi, edi                ; cur bob
.cur:
    cmp     edi, 3
    jge     .dnext
    cmp     edi, edx
    je      .cur_next
    lea     r10d, [rdi + rdi*2]
    add     r10d, r15d
    movsxd  r10, dword [r8 + r10*4] ; 本轮的得分变化
    mov     r11d, edi
    imul    r11d, 2011
    add     r11d, esi
    add     r11, r10                ; 目标下标
    mov     r10d, dword [rbx + r11*4]
    add     r10d, eax
    cmp     r10d, 1000000007
    jl      .nostore
    sub     r10d, 1000000007
.nostore:
    mov     dword [rbx + r11*4], r10d
.cur_next:
    inc     edi
    jmp     .cur
.dnext:
    inc     esi
    jmp     .dloop
.prev_next:
    inc     edx
    jmp     .prev
.next_row:
    xchg    rbp, rbx
    inc     r14d
    jmp     .rowloop

.answer:
    xor     r11d, r11d
    xor     ecx, ecx
.aloop:
    cmp     ecx, 3
    jge     .done
    mov     edx, ecx
    imul    edx, 2011
    lea     rdi, [rbp + rdx*4]
    xor     esi, esi
.asum:
    cmp     esi, 1005
    jge     .anext
    mov     eax, dword [rdi + rsi*4]
    add     r11d, eax
    cmp     r11d, 1000000007
    jl      .asnext
    sub     r11d, 1000000007
.asnext:
    inc     esi
    jmp     .asum
.anext:
    inc     ecx
    jmp     .aloop
.done:
    mov     eax, r11d
    jmp     .ret
.zero:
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
