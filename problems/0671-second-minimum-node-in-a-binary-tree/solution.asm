; LeetCode 671. Second Minimum Node In a Binary Tree
; int findSecondMinimumValue(struct TreeNode *root)
; 根是最小值；遍历所有结点，找严格大于根值的最小值。
;
; TreeNode: val 在偏移 0，left 在偏移 8，right 在偏移 16

default rel

section .bss
second_min_stack:
    resq 10000

section .text
global findSecondMinimumValue
findSecondMinimumValue:
    test    rdi, rdi
    jz      .none

    lea     r8, [rel second_min_stack]
    mov     qword [r8], rdi
    mov     ecx, 1                  ; stack top
    mov     r9d, dword [rdi]        ; minimum value
    mov     r12, 0x7FFFFFFFFFFFFFFF ; sentinel
    mov     r11, r12                ; best second minimum

.loop:
    test    ecx, ecx
    jz      .check
    dec     ecx
    mov     rdi, qword [r8 + rcx*8]

    mov     eax, dword [rdi]
    cmp     eax, r9d
    jle     .push_children
    cmp     rax, r11
    jge     .push_children
    mov     r11, rax

.push_children:
    mov     rdx, qword [rdi + 8]
    test    rdx, rdx
    jz      .right
    mov     qword [r8 + rcx*8], rdx
    inc     ecx

.right:
    mov     rdx, qword [rdi + 16]
    test    rdx, rdx
    jz      .loop
    mov     qword [r8 + rcx*8], rdx
    inc     ecx
    jmp     .loop

.check:
    cmp     r11, r12
    je      .none
    mov     eax, r11d
    ret

.none:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
