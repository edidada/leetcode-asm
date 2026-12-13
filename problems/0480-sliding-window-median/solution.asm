; LeetCode 480. Sliding Window Median
default rel
section .rodata
align 8
two480: dq 0x4000000000000000
section .bss
w480: resd 100005
res480: resq 100005
section .text
global medianSlidingWindow
extern qsort

cmp480:
    mov eax, [rdi]
    mov ecx, [rsi]
    cmp eax, ecx
    jl .lt
    jg .gt
    xor eax, eax
    ret
.lt:
    mov eax, -1
    ret
.gt:
    mov eax, 1
    ret

; double *medianSlidingWindow(int *nums, int numsSize, int k, int *returnSize)
medianSlidingWindow:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov rbx, rdi                 ; nums
    mov r12, rcx                 ; returnSize
    mov ebp, edx                 ; k
    mov r14d, esi
    sub r14d, edx                ; n - k
    xor r13d, r13d               ; 窗口起点
    lea r15, [rel res480]
.outer:
    cmp r13d, r14d
    jg .done
    ; 复制窗口
    lea rdi, [rel w480]
    xor ecx, ecx
.cp:
    cmp ecx, ebp
    jge .cpd
    lea eax, [r13 + rcx]
    movsxd rdx, eax
    mov eax, [rbx + rdx*4]
    mov [rdi + rcx*4], eax
    inc ecx
    jmp .cp
.cpd:
    lea rdi, [rel w480]
    movsxd rsi, ebp
    mov edx, 4
    lea rcx, [rel cmp480]
    call qsort wrt ..plt
    lea rdi, [rel w480]
    mov eax, ebp
    sar eax, 1
    test ebp, 1
    jz .even
    movsxd rax, eax
    mov ecx, [rdi + rax*4]
    cvtsi2sd xmm0, ecx
    jmp .store
.even:
    movsxd rax, eax
    mov ecx, [rdi + rax*4 - 4]
    mov edx, [rdi + rax*4]
    movsxd rcx, ecx
    movsxd rdx, edx
    add rcx, rdx
    cvtsi2sd xmm0, rcx
    divsd xmm0, [rel two480]
.store:
    movsd [r15 + r13*8], xmm0
    inc r13d
    jmp .outer
.done:
    lea eax, [r14 + 1]
    mov [r12], eax
    lea rax, [rel res480]
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits