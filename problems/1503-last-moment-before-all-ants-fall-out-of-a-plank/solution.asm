; LeetCode 1503. Last Moment Before All Ants Fall Out of a Plank
; int getLastMoment(int n, int *left, int leftSize, int *right, int rightSize)
; 相撞的蚂蚁等价于互相穿过，因此答案就是 max(向左蚂蚁的位置, n - 向右蚂蚁的位置)。
;
; System V AMD64 ABI: edi = n, rsi = left, edx = leftSize,
;                     rcx = right, r8d = rightSize

default rel

section .text
global getLastMoment
getLastMoment:
    xor     eax, eax                ; 结果
    xor     r9d, r9d                ; 下标
.left_loop:
    cmp     r9d, edx
    jge     .right_init
    mov     r10d, dword [rsi + r9*4]
    cmp     r10d, eax
    jle     .left_next
    mov     eax, r10d
.left_next:
    inc     r9d
    jmp     .left_loop

.right_init:
    xor     r9d, r9d
.right_loop:
    cmp     r9d, r8d
    jge     .done
    mov     r10d, edi
    sub     r10d, dword [rcx + r9*4]
    cmp     r10d, eax
    jle     .right_next
    mov     eax, r10d
.right_next:
    inc     r9d
    jmp     .right_loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
