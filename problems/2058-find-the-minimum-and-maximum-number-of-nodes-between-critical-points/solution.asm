; LeetCode 2058. Find the Minimum and Maximum Number of Nodes Between
;             Critical Points
; int *nodesBetweenCriticalPoints(struct ListNode *head, int *returnSize)
; 遍历链表，记录所有局部极值点的下标，相邻极值点距离的最小值即为答案的
; 最小值，首尾极值点距离为最大值。
;
; System V AMD64 ABI: rdi = head, rsi = returnSize

default rel

section .bss
align 4
critical_result:
    resd 2

section .text
global nodesBetweenCriticalPoints
nodesBetweenCriticalPoints:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rsi                ; returnSize
    mov     r13d, 1                 ; node index
    mov     r14d, -1                ; first critical index
    mov     r15d, -1                ; last critical index
    mov     r8d, 0x7fffffff         ; min distance
    xor     r9d, r9d                ; critical count
    mov     rbx, rdi                ; current node
    test    rbx, rbx
    jz      .finish
    mov     r10d, dword [rbx]       ; previous value
    mov     rbx, qword [rbx + 8]    ; next node

.loop:
    test    rbx, rbx
    jz      .finish
    mov     rax, qword [rbx + 8]
    test    rax, rax
    jz      .finish
    mov     ecx, dword [rbx]        ; current value

    cmp     r10d, ecx
    je      .advance
    jl      .test_max

    ; previous > current：局部极小需要 current < next
    cmp     ecx, dword [rax]
    jge     .advance
    jmp     .critical

.test_max:
    ; previous < current：局部极大需要 current > next
    cmp     ecx, dword [rax]
    jle     .advance

.critical:
    cmp     r14d, -1
    jne     .have_first
    mov     r14d, r13d
    jmp     .set_last
.have_first:
    mov     eax, r13d
    sub     eax, r15d
    cmp     eax, r8d
    jge     .set_last
    mov     r8d, eax
.set_last:
    mov     r15d, r13d
    inc     r9d

.advance:
    mov     r10d, ecx
    mov     rbx, qword [rbx + 8]
    inc     r13d
    jmp     .loop

.finish:
    lea     rax, [rel critical_result]
    cmp     r9d, 2
    jl      .none
    mov     dword [rax], r8d
    mov     ecx, r15d
    sub     ecx, r14d
    mov     dword [rax + 4], ecx
    jmp     .return
.none:
    mov     dword [rax], -1
    mov     dword [rax + 4], -1
.return:
    mov     dword [r12], 2
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
