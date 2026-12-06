; LeetCode 1739. Building Boxes
; int minimumBoxes(int n)
; 贪心按完整三角层放置：
;   第 i 个完整层需要 i*(i+1)/2 个盒子，同时使接触地面的盒子增加 i 个；
; 剩余盒子在下一层按 1, 2, 3... 个一组补齐，每组使地面接触数加 1。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .text
global minimumBoxes
minimumBoxes:
    mov     edi, edi                ; 零扩展 n
    xor     r8d, r8d                ; 地面接触数
    xor     r9d, r9d                ; 已使用的盒子数
    mov     r10d, 1                 ; 层号 i
.layer:
    lea     rax, [r10 + 1]
    imul    rax, r10
    shr     rax, 1                  ; i*(i+1)/2
    lea     rdx, [r9 + rax]
    cmp     rdx, rdi
    jg      .partial
    mov     r9, rdx
    add     r8, r10
    inc     r10d
    jmp     .layer

.partial:
    sub     rdi, r9                 ; 剩余盒子数
    mov     r10d, 1                 ; 每组大小 j
.partial_loop:
    test    rdi, rdi
    jle     .done
    sub     rdi, r10
    inc     r8d
    inc     r10d
    jmp     .partial_loop

.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
