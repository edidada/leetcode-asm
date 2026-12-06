; LeetCode 1954. Minimum Garden Perimeter to Collect Enough Apples
; long long minimumPerimeter(long long neededApples)
; 边长为 n 的正方形内苹果总数为 2*n*(n+1)*(2n+1)。该值随 n 单调递增，
; 二分最小的 n，答案即周长 8*n。
;
; System V AMD64 ABI: rdi = neededApples, 返回值 rax

default rel

section .text
global minimumPerimeter
minimumPerimeter:
    mov     r8, 1                   ; lo
    mov     r9, 1000000             ; hi
.loop:
    cmp     r8, r9
    jge     .done
    mov     rax, r8
    add     rax, r9
    shr     rax, 1                  ; mid

    lea     rcx, [rax + 1]
    mov     rdx, rax
    imul    rdx, rcx                ; mid*(mid+1)
    shl     rdx, 1                  ; 2*mid*(mid+1)
    lea     rcx, [rax*2 + 1]        ; 2*mid+1
    imul    rdx, rcx                ; apples

    cmp     rdx, rdi
    jge     .shrink
    lea     r8, [rax + 1]
    jmp     .loop
.shrink:
    mov     r9, rax
    jmp     .loop

.done:
    lea     rax, [r8*8]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
