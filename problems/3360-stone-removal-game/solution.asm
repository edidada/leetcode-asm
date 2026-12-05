; LeetCode 3360. Stone Removal Game
; bool canAliceWinStones(int n)
; Alice 先移除 10 块，Bob 移除 9 块，之后交替递减；
; 无法完成本轮移除的玩家失败。记录最后完成移除的玩家。
;
; System V AMD64 ABI: edi = n, 返回值 al

default rel

section .text
global canAliceWinStones
canAliceWinStones:
    mov     eax, edi                ; 剩余石头
    mov     ecx, 10                 ; 本轮需要移除的数量
    xor     r8d, r8d                ; 0 = Alice, 1 = Bob
    xor     r9d, r9d                ; 最后一步是否由 Alice 完成

.loop:
    cmp     eax, ecx
    jl      .done                   ; 当前玩家无法移除
    sub     eax, ecx
    xor     r9d, r9d
    test    r8d, r8d
    jnz     .after
    mov     r9d, 1                  ; Alice 完成了这一步
.after:
    xor     r8d, 1                  ; 切换玩家
    dec     ecx
    jmp     .loop

.done:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
