; LeetCode 2113. Elements in Array After Removing and Replacing Elements
; int *elementInNums(int *nums, int numsSize, int **queries, int queriesSize,
;                    int *queriesColSize, int *returnSize)
; 整个过程以 2n 为周期。t = time % (2n)：
;   t <= n 为删除阶段，长度 n - t，下标 i 对应 nums[i + t]；
;   t >  n 为恢复阶段，长度 t - n，下标 i 对应 nums[i]。
;
; System V AMD64 ABI:
;   rdi = nums, esi = numsSize, rdx = queries, ecx = queriesSize
;   r8 = queriesColSize, r9 = returnSize

default rel

section .bss
elem_buffer:
    resd 100005

section .text
global elementInNums
elementInNums:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     r14, rdx                ; queries
    mov     r15d, ecx               ; queriesSize
    lea     rbx, [rel elem_buffer]
    mov     dword [r9], r15d        ; *returnSize = queriesSize

    mov     ebp, r13d
    add     ebp, r13d               ; period = 2n
    xor     r8d, r8d                ; query index
.q_loop:
    cmp     r8d, r15d
    jge     .done
    mov     r9, qword [r14 + r8*8]  ; queries[q]
    mov     eax, dword [r9]         ; time
    xor     edx, edx
    div     ebp                     ; edx = time % (2n)
    mov     esi, edx                ; t
    mov     edi, dword [r9 + 4]     ; index
    mov     r10d, -1

    cmp     esi, r13d
    jg      .restore
    ; 删除阶段：len = n - t
    mov     ecx, r13d
    sub     ecx, esi
    cmp     edi, ecx
    jge     .store
    lea     ecx, [rsi + rdi]
    mov     r10d, dword [r12 + rcx*4]
    jmp     .store
.restore:
    ; 恢复阶段：len = t - n
    mov     ecx, esi
    sub     ecx, r13d
    cmp     edi, ecx
    jge     .store
    mov     r10d, dword [r12 + rdi*4]
.store:
    mov     dword [rbx + r8*4], r10d
    inc     r8d
    jmp     .q_loop

.done:
    mov     rax, rbx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
