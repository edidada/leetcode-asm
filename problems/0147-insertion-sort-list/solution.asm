; LeetCode 147. Insertion Sort List
; struct ListNode *insertionSortList(struct ListNode *head)
;
; 哑结点 + 对每个节点在已排序段里线性找插入位置。

default rel

extern malloc

section .text

global insertionSortList
insertionSortList:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r13, rdi
    mov     edi, 16
    call    malloc wrt ..plt
    mov     r12, rax
    mov     qword [r12], 0
    mov     qword [r12 + 8], 0

.loop:
    test    r13, r13
    jz      .done
    mov     r14, [r13 + 8]
    mov     rbx, r12
.find:
    mov     rax, [rbx + 8]
    test    rax, rax
    jz      .ins
    mov     ecx, [rax]
    cmp     ecx, [r13]
    jge     .ins
    mov     rbx, rax
    jmp     .find
.ins:
    mov     rax, [rbx + 8]
    mov     [r13 + 8], rax
    mov     [rbx + 8], r13
    mov     r13, r14
    jmp     .loop
.done:
    mov     rax, [r12 + 8]
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits