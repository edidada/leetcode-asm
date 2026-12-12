; LeetCode 61. Rotate List
; struct ListNode *rotateRight(struct ListNode *head, int k)

default rel

section .text

global rotateRight
rotateRight:
    push    rbx
    push    r12
    push    r13
    push    r14
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    test    rbx, rbx
    jz      .ret_head
    mov     rax, [rbx + 8]
    test    rax, rax
    jz      .ret_head

    mov     ecx, 1
    mov     rdx, rbx
.len:
    mov     rdx, [rdx + 8]
    test    rdx, rdx
    jz      .len_done
    inc     ecx
    jmp     .len
.len_done:
    mov     r13d, ecx
    mov     eax, r12d
    xor     edx, edx
    div     r13d
    mov     r12d, edx
    test    r12d, r12d
    jz      .ret_head

    mov     rdx, rbx
.tail:
    mov     rax, [rdx + 8]
    test    rax, rax
    jz      .tail_done
    mov     rdx, rax
    jmp     .tail
.tail_done:
    mov     [rdx + 8], rbx

    mov     ecx, r13d
    sub     ecx, r12d
    dec     ecx
    mov     rax, rbx
.step:
    test    ecx, ecx
    jz      .step_done
    mov     rax, [rax + 8]
    dec     ecx
    jmp     .step
.step_done:
    mov     r14, [rax + 8]
    mov     qword [rax + 8], 0
    mov     rax, r14
    jmp     .done

.ret_head:
    mov     rax, rbx
.done:
    add     rsp, 8
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
