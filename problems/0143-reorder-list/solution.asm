; LeetCode 143. Reorder List
; void reorderList(struct ListNode *head)
;
; 快慢指针找中点 -> 断开并反转后半段 -> 两段交替拼接。

default rel

section .text

global reorderList
reorderList:
    test    rdi, rdi
    jz      .ret
    cmp     qword [rdi + 8], 0
    je      .ret

    mov     r8, rdi
    mov     r9, rdi
.mid:
    mov     rax, [r9 + 8]
    test    rax, rax
    jz      .midd
    mov     rax, [rax + 8]
    test    rax, rax
    jz      .midd
    mov     r8, [r8 + 8]
    mov     r9, rax
    jmp     .mid
.midd:
    mov     r10, [r8 + 8]
    mov     qword [r8 + 8], 0

    xor     r11, r11
.rev:
    test    r10, r10
    jz      .revd
    mov     rax, [r10 + 8]
    mov     [r10 + 8], r11
    mov     r11, r10
    mov     r10, rax
    jmp     .rev
.revd:
    mov     r8, rdi
.mg:
    test    r11, r11
    jz      .ret
    mov     rax, [r8 + 8]
    mov     r10, [r11 + 8]
    mov     [r8 + 8], r11
    mov     [r11 + 8], rax
    mov     r8, rax
    mov     r11, r10
    jmp     .mg
.ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits