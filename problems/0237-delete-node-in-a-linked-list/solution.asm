; LeetCode 237. Delete Node in a Linked List
; void deleteNode(struct ListNode *node)
; 把下一个结点的值复制到当前结点，然后跳过下一个结点。
;
; ListNode: val 在偏移 0，next 在偏移 8

default rel

section .text
global deleteNode
deleteNode:
    mov     rax, qword [rdi + 8]    ; next
    mov     edx, dword [rax]
    mov     dword [rdi], edx
    mov     rdx, qword [rax + 8]
    mov     qword [rdi + 8], rdx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
