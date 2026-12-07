; LeetCode 2816. Double a Number Represented as a Linked List
; struct ListNode *doubleIt(struct ListNode *head)
; 先反转链表，从低位开始乘 2 并处理进位，再反转回来。
;
; System V AMD64 ABI: rdi = head, 返回值 rax

default rel

section .bss
align 8
double_carry_node:
    resb 16                         ; 最高位进位使用的新节点

section .text
global doubleIt
doubleIt:
    push    rbx
    mov     rbx, rdi

    call    reverse_list
    mov     rbx, rax                ; 反转后的头（最低位）

    xor     ecx, ecx                ; 进位
    mov     r9, rbx                 ; 当前节点
    mov     r10, rbx                ; 前一个节点
.loop:
    test    r9, r9
    jz      .after
    mov     eax, dword [r9]
    add     eax, eax
    add     eax, ecx
    xor     edx, edx
    mov     r11d, 10
    div     r11d                    ; eax = 进位, edx = 当前位
    mov     dword [r9], edx
    mov     ecx, eax
    mov     r10, r9
    mov     r9, qword [r9 + 8]
    jmp     .loop

.after:
    test    ecx, ecx
    jz      .reverse_back
    lea     r8, [rel double_carry_node]
    mov     dword [r8], ecx
    mov     qword [r8 + 8], 0
    mov     qword [r10 + 8], r8

.reverse_back:
    mov     rdi, rbx
    call    reverse_list
    pop     rbx
    ret

; struct ListNode *reverse_list(struct ListNode *head)
reverse_list:
    xor     eax, eax
.loop:
    test    rdi, rdi
    jz      .done
    mov     rdx, qword [rdi + 8]
    mov     qword [rdi + 8], rax
    mov     rax, rdi
    mov     rdi, rdx
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
