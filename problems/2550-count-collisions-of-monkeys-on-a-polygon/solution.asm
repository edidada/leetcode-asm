; LeetCode 2550. Count Collisions of Monkeys on a Polygon
; int monkeyMove(int n)
; 每只猴子有顺时针、逆时针两种走法，共 2^n 种。只有全部同向的 2 种情况
; 不会发生碰撞，所以答案为 2^n - 2 (mod 1e9+7)。用快速幂计算。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .text
global monkeyMove
monkeyMove:
    mov     ecx, edi                ; n
    mov     r11, 1                  ; 结果
    mov     r8d, 2                  ; 底数
    mov     r9d, 1000000007
.loop:
    test    ecx, ecx
    jz      .done
    test    ecx, 1
    jz      .square
    mov     rax, r11
    imul    rax, r8
    xor     edx, edx
    div     r9
    mov     r11, rdx
.square:
    mov     rax, r8
    imul    rax, rax
    xor     edx, edx
    div     r9
    mov     r8, rdx
    shr     ecx, 1
    jmp     .loop
.done:
    mov     rax, r11
    sub     rax, 2
    jns     .ret
    add     rax, 1000000007         ; 处理结果为负的情况
.ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
