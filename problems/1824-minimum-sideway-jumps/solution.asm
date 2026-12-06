; LeetCode 1824. Minimum Sideway Jumps
; int minSideJumps(int *obstacles, int obstaclesSize)
; 三车道 DP。dp[lane] 表示到达当前位置该车道的最少侧跳次数。
; 遇到障碍先把该车道置为 INF，再允许在未阻塞车道上做至多两次侧跳松弛。
;
; System V AMD64 ABI: rdi = obstacles, esi = obstaclesSize

default rel

section .text
global minSideJumps
minSideJumps:
    push    rbx
    sub     rsp, 32
    mov     dword [rsp], 1          ; lane 1 需要一次侧跳
    mov     dword [rsp + 4], 0      ; 起点在 lane 2
    mov     dword [rsp + 8], 1
    mov     r11, rdi                ; obstacles
    mov     ebx, 1                  ; 从位置 1 开始

.loop:
    cmp     ebx, esi
    jge     .done
    mov     eax, [r11 + rbx*4]      ; 障碍所在车道（1..3，0 表示无）
    mov     r8d, -1                 ; 被阻塞车道下标
    test    eax, eax
    jz      .relax_start
    lea     r8d, [rax - 1]
    mov     ecx, 0x3f3f3f3f
    mov     dword [rsp + r8*4], ecx

.relax_start:
    mov     ecx, 2                  ; 两次松弛足以覆盖三条车道
.pass:
    mov     eax, [rsp]
    cmp     eax, [rsp + 4]
    jle     .m1
    mov     eax, [rsp + 4]
.m1:
    cmp     eax, [rsp + 8]
    jle     .m2
    mov     eax, [rsp + 8]
.m2:
    inc     eax                     ; 侧跳一次

    test    r8d, r8d
    jz      .u1
    cmp     eax, [rsp]
    jge     .u1
    mov     [rsp], eax
.u1:
    cmp     r8d, 1
    je      .u2
    cmp     eax, [rsp + 4]
    jge     .u2
    mov     [rsp + 4], eax
.u2:
    cmp     r8d, 2
    je      .u3
    cmp     eax, [rsp + 8]
    jge     .u3
    mov     [rsp + 8], eax
.u3:
    dec     ecx
    jnz     .pass

    inc     ebx
    jmp     .loop

.done:
    mov     eax, [rsp]
    cmp     eax, [rsp + 4]
    jle     .r1
    mov     eax, [rsp + 4]
.r1:
    cmp     eax, [rsp + 8]
    jle     .r2
    mov     eax, [rsp + 8]
.r2:
    add     rsp, 32
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
