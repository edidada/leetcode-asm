; LeetCode 2289. Steps to Make Array Non-decreasing
; int totalSteps(int *nums, int numsSize)
; 单调栈 + DP。从左到右扫描，栈中保留尚未被删除的下标且对应值严格递减。
; 当前元素会“吸收”所有不大于它的栈顶元素。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .bss
align 4
ts_stack: resd 100005
ts_dp: resd 100005

section .text
global totalSteps
totalSteps:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    lea     r14, [rel ts_stack]
    lea     r11, [rel ts_dp]
    xor     ebp, ebp                ; stack top
    xor     r15d, r15d              ; answer
    xor     ebx, ebx                ; i

.loop:
    cmp     ebx, r13d
    jge     .done
    xor     r8d, r8d                ; cur = 0

.while:
    test    ebp, ebp
    jz      .stack_empty
    mov     ecx, ebp
    dec     ecx
    mov     edx, dword [r14 + rcx*4] ; j = stack top
    mov     eax, dword [r12 + rdx*4]
    cmp     eax, dword [r12 + rbx*4]
    jg      .stack_nonempty         ; 栈顶更大，停止弹出

    dec     ebp
    mov     eax, dword [r11 + rdx*4]
    cmp     eax, r8d
    jle     .while
    mov     r8d, eax
    jmp     .while

.stack_empty:
    mov     dword [r11 + rbx*4], 0
    jmp     .track
.stack_nonempty:
    lea     eax, [r8 + 1]
    mov     dword [r11 + rbx*4], eax

.track:
    mov     eax, dword [r11 + rbx*4]
    cmp     eax, r15d
    jle     .push
    mov     r15d, eax
.push:
    mov     dword [r14 + rbp*4], ebx
    inc     ebp
    inc     ebx
    jmp     .loop

.done:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
