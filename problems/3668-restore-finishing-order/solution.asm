; LeetCode 3668. Restore Finishing Order
; int *recoverOrder(int *order, int orderSize, int *friends, int friendsSize, int *returnSize)
; 按完赛顺序遍历 order，凡是出现在 friends 里的 ID 依次收集。
;
; System V AMD64 ABI: rdi = order, esi = orderSize, rdx = friends, ecx = friendsSize, r8 = returnSize

default rel

section .bss
align 4
order_buf:  resd 102

section .text
global recoverOrder
recoverOrder:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; order
    mov     r13d, esi               ; orderSize
    mov     r14, rdx                ; friends
    mov     r15d, ecx               ; friendsSize
    mov     rbx, r8                 ; returnSize
    lea     r11, [rel order_buf]

    xor     ecx, ecx                ; i
    xor     r10d, r10d              ; 结果个数
.outer:
    cmp     ecx, r13d
    jge     .done
    mov     eax, dword [r12 + rcx*4]
    xor     edx, edx
.inner:
    cmp     edx, r15d
    jge     .next
    cmp     eax, dword [r14 + rdx*4]
    je      .take
    inc     edx
    jmp     .inner
.take:
    mov     dword [r11 + r10*4], eax
    inc     r10d
.next:
    inc     ecx
    jmp     .outer

.done:
    mov     dword [rbx], r10d
    mov     rax, r11
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
