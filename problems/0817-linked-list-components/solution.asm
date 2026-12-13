; LeetCode 817. Linked List Components
; int numComponents(struct ListNode *head, int *nums, int numsSize)
;
; 用值域标记表记录 nums 中的值，顺序扫链表：
; 每当「当前节点在集合中、前一个节点不在集合中」时组件数加一。

default rel

section .bss
mark817: resb 10008

section .text

global numComponents
numComponents:
    push    rbx
    push    r12
    push    r13
    push    r14
    mov     r12, rdi
    mov     r13, rsi
    mov     r14d, edx
    lea     rbx, [mark817]
    mov     rdi, rbx
    mov     ecx, 10008
    xor     eax, eax
    rep     stosb
    xor     ecx, ecx
.m:
    cmp     ecx, r14d
    jge     .md
    mov     eax, [r13 + rcx*4]
    mov     byte [rbx + rax], 1
    inc     ecx
    jmp     .m
.md:
    xor     r8d, r8d
    xor     r9d, r9d
.loop:
    test    r12, r12
    jz      .done
    mov     eax, [r12]
    cmp     byte [rbx + rax], 0
    je      .out
    test    r9d, r9d
    jnz     .keep
    inc     r8d
.keep:
    mov     r9d, 1
    jmp     .next
.out:
    xor     r9d, r9d
.next:
    mov     r12, [r12 + 8]
    jmp     .loop
.done:
    mov     eax, r8d
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret
