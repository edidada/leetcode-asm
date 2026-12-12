; LeetCode 3217. Delete Nodes From Linked List Present in Array
; struct ListNode* modifiedList(int* nums, int numsSize, struct ListNode* head)
;
default rel

section .bss
mk:     resb 100005

section .text
global modifiedList
modifiedList:
    push    rbx
    push    r12
    push    r13
    mov     r12, rdi
    mov     r13, rdx
    lea     rbx, [rel mk]
    mov     rdi, rbx
    mov     ecx, 100005
    xor     eax, eax
    rep stosb
    xor     ecx, ecx
.mk:
    cmp     ecx, esi
    jge     .mkd
    movsxd  rax, ecx
    mov     edx, [r12 + rax*4]
    movsxd  rdx, edx
    mov     byte [rbx + rdx], 1
    inc     ecx
    jmp     .mk
.mkd:
    sub     rsp, 16
    mov     [rsp + 8], r13
    mov     r12, rsp
    mov     rcx, r13
.lp:
    test    rcx, rcx
    jz      .d
    mov     eax, [rcx]
    cdqe
    cmp     byte [rbx + rax], 0
    je      .keep
    mov     rax, [rcx + 8]
    mov     [r12 + 8], rax
    jmp     .nx
.keep:
    mov     r12, rcx
.nx:
    mov     rcx, [rcx + 8]
    jmp     .lp
.d:
    mov     rax, [rsp + 8]
    add     rsp, 16
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
