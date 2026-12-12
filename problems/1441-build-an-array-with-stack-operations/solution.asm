; LeetCode 1441. Build an Array With Stack Operations
; char **buildArray(int *target, int targetSize, int n, int *returnSize)
; 从 1 扫到 target 末尾：命中目标就 Push，否则 Push 再 Pop。
;
; System V AMD64 ABI: rdi = target, esi = targetSize, edx = n, rcx = returnSize

default rel

section .rodata
op_push: db "Push", 0
op_pop:  db "Pop", 0

section .bss
align 8
ba_out:  resq 2005

section .text
global buildArray
buildArray:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; target
    mov     r13d, esi               ; targetSize
    mov     r14, rcx                ; returnSize
    lea     rbx, [rel ba_out]
    mov     ebp, 1                  ; 流中的下一个数
    xor     r15d, r15d              ; 目标下标
    xor     r8d, r8d                ; 操作个数
.loop:
    cmp     r15d, r13d
    jge     .done
    movsxd  rax, r15d
    mov     r9d, [r12 + rax*4]      ; 期望值
    lea     r11, [rel op_push]
    movsxd  rax, r8d
    mov     [rbx + rax*8], r11
    inc     r8d
    cmp     ebp, r9d
    jle     .check
    jmp     .next
.check:
    cmp     ebp, r9d
    jne     .pop
    inc     r15d
    jmp     .next
.pop:
    lea     r11, [rel op_pop]
    movsxd  rax, r8d
    mov     [rbx + rax*8], r11
    inc     r8d
.next:
    inc     ebp
    jmp     .loop
.done:
    mov     [r14], r8d
    mov     rax, rbx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits