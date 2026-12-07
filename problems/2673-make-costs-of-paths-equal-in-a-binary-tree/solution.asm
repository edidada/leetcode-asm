; LeetCode 2673. Make Costs of Paths Equal in a Binary Tree
; int minIncrements(int n, int *cost, int costSize)
; 完全二叉树自底向上：把两个孩子的代价补齐到较大者，
; 差额累加进答案，父结点加上补齐后的较大值。
;
; System V AMD64 ABI: edi = n, rsi = cost, edx = costSize

default rel

section .text
global minIncrements
minIncrements:
    push    rbp
    push    r12
    mov     r12d, edi               ; n（1 基编号）
    xor     ebp, ebp                ; 答案（64 位）

    mov     eax, r12d
    shr     eax, 1                  ; i = n / 2
.loop:
    test    eax, eax
    jz      .done

    mov     ecx, eax
    shl     ecx, 1                  ; 2i
    mov     edx, dword [rsi + rcx*4 - 4] ; 左孩子 cost[2i-1]
    mov     edi, dword [rsi + rcx*4]     ; 右孩子 cost[2i]

    ; ans += |left - right|
    mov     r8d, edx
    sub     r8d, edi
    movsxd  r8, r8d
    test    r8, r8
    jns     .abs_ok
    neg     r8
.abs_ok:
    add     rbp, r8

    ; 父结点 += max(left, right)
    cmp     edx, edi
    jge     .left_max
    mov     edx, edi
.left_max:
    add     dword [rsi + rax*4 - 4], edx

    dec     eax
    jmp     .loop

.done:
    mov     rax, rbp
    pop     r12
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
