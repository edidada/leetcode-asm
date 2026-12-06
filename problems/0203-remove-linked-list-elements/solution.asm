; LeetCode 203. Remove Linked List Elements
; struct ListNode *removeElements(struct ListNode *head, int val)
; 先跳过头部所有目标值，再用前驱指针就地摘除中间结点。
;
; System V AMD64 ABI

default rel

section .text
global removeElements
removeElements:
.skip:
    test    rdi, rdi
    jz      .ret
    mov     eax, dword [rdi]
    cmp     eax, esi
    jne     .body
    mov     rdi, qword [rdi + 8]
    jmp     .skip
.body:
    mov     rax, rdi
.loop:
    mov     rcx, qword [rax + 8]
    test    rcx, rcx
    jz      .ret
    mov     edx, dword [rcx]
    cmp     edx, esi
    jne     .cont
    mov     rdx, qword [rcx + 8]
    mov     qword [rax + 8], rdx
    jmp     .loop
.cont:
    mov     rax, rcx
    jmp     .loop
.ret:
    mov     rax, rdi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
