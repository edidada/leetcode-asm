; LeetCode 1836. Remove Duplicates From an Unsorted Linked List
; struct ListNode *deleteDuplicatesUnsorted(struct ListNode *head)
; 先统计每个值出现次数，再保留出现次数为 1 的节点，删掉其余节点。
;
; ListNode: val 在偏移 0，next 在偏移 8

default rel

section .bss
align 4
dup_count:
    resd 100002

section .text
global deleteDuplicatesUnsorted
deleteDuplicatesUnsorted:
    push    rbx
    push    r12
    push    r13
    mov     r12, rdi                ; head
    lea     r13, [rel dup_count]

    xor     ecx, ecx
.zero:
    mov     dword [r13 + rcx*4], 0
    inc     ecx
    cmp     ecx, 100002
    jl      .zero

    mov     rax, r12
.count:
    test    rax, rax
    jz      .filter
    mov     ecx, [rax]
    inc     dword [r13 + rcx*4]
    mov     rax, [rax + 8]
    jmp     .count

.filter:
    ; 跳过开头需要删除的节点
    mov     rax, r12
.head_loop:
    test    rax, rax
    jz      .null
    mov     ecx, [rax]
    cmp     dword [r13 + rcx*4], 1
    je      .head_ok
    mov     rax, [rax + 8]
    jmp     .head_loop

.head_ok:
    mov     r12, rax                ; 新头
    mov     rbx, rax                ; prev
    mov     rax, [rax + 8]          ; cur
.loop:
    test    rax, rax
    jz      .done
    mov     ecx, [rax]
    cmp     dword [r13 + rcx*4], 1
    jne     .drop
    mov     rbx, rax
    mov     rax, [rax + 8]
    jmp     .loop

.drop:
    mov     rdx, [rax + 8]
    mov     [rbx + 8], rdx
    mov     rax, rdx
    jmp     .loop

.done:
    mov     rax, r12
    jmp     .ret
.null:
    xor     eax, eax
.ret:
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
