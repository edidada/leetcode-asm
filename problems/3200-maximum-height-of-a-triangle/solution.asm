; LeetCode 3200. Maximum Height of a Triangle
; int maxHeightOfTriangle(int red, int blue)
; 分别模拟“第一行用红色”和“第一行用蓝色”两种情况：
; 第 h 行需要 h 个对应颜色的球，颜色逐行交替，取两种方案的最大高度。
;
; System V AMD64 ABI: edi = red, esi = blue, 返回值 eax

default rel

section .text
global maxHeightOfTriangle
maxHeightOfTriangle:
    ; 情况一：第 1 行用红色
    mov     r8d, edi                    ; available red
    mov     r9d, esi                    ; available blue
    call    .sim
    mov     r10d, eax                   ; best = red-first height

    ; 情况二：第 1 行用蓝色
    mov     r8d, esi                    ; available red = blue
    mov     r9d, edi                    ; available blue = red
    call    .sim
    cmp     eax, r10d
    jge     .ret
    mov     eax, r10d

.ret:
    ret

; 输入：r8d = 当前颜色的球数, r9d = 另一颜色的球数
; 输出：eax = 可搭建的最大高度
.sim:
    xor     eax, eax                    ; height = 0
    mov     edx, 1                      ; balls needed for current row
    mov     r11d, 1                     ; 1 = use first color, 0 = second
.sim_loop:
    test    r11d, r11d
    jz      .use_second
    cmp     r8d, edx
    jl      .sim_done
    sub     r8d, edx
    jmp     .row_done
.use_second:
    cmp     r9d, edx
    jl      .sim_done
    sub     r9d, edx
.row_done:
    inc     eax
    inc     edx
    xor     r11d, 1
    jmp     .sim_loop
.sim_done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
