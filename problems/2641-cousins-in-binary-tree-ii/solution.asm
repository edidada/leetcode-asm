; LeetCode 2641. Cousins in Binary Tree II
; struct TreeNode *replaceValueInTree(struct TreeNode *root)
; 按层 BFS。同一层中，只有兄弟结点不能算作堂兄弟，
; 因此孩子的新值 = 下一层总和 - 该结点两个孩子的和。
;
; TreeNode: val 在偏移 0，left 在偏移 8，right 在偏移 16
;
; System V AMD64 ABI: rdi = root，返回值 rax

default rel

section .bss
align 8
ct_queue: resq 100005

section .text
global replaceValueInTree
replaceValueInTree:
    test    rdi, rdi
    jz      .null

    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; root
    mov     dword [r12], 0          ; 根结点没有堂兄弟
    lea     rbx, [rel ct_queue]
    mov     qword [rbx], r12
    xor     r13d, r13d              ; head
    mov     r14d, 1                 ; tail

.level:
    cmp     r13d, r14d
    jge     .done
    mov     r15d, r13d              ; level_start
    mov     ebp, r14d               ; level_end

    ; 先求下一层总和
    xor     r8, r8
    mov     r9d, r15d
.sum_next:
    cmp     r9d, ebp
    jge     .assign_setup
    mov     r10, qword [rbx + r9*8]
    mov     rax, qword [r10 + 8]
    test    rax, rax
    jz      .sum_right
    movsxd  rdx, dword [rax]
    add     r8, rdx
.sum_right:
    mov     rax, qword [r10 + 16]
    test    rax, rax
    jz      .sum_next_node
    movsxd  rdx, dword [rax]
    add     r8, rdx
.sum_next_node:
    inc     r9d
    jmp     .sum_next

.assign_setup:
    mov     r9d, r15d
.assign:
    cmp     r9d, ebp
    jge     .level_done
    mov     r10, qword [rbx + r9*8]

    ; 兄弟和（包含自己）
    xor     r11, r11
    mov     rax, qword [r10 + 8]
    test    rax, rax
    jz      .sib_right
    movsxd  rdx, dword [rax]
    add     r11, rdx
.sib_right:
    mov     rax, qword [r10 + 16]
    test    rax, rax
    jz      .set_children
    movsxd  rdx, dword [rax]
    add     r11, rdx

.set_children:
    mov     rax, qword [r10 + 8]
    test    rax, rax
    jz      .no_left
    mov     rdx, r8
    sub     rdx, r11
    mov     dword [rax], edx
    mov     qword [rbx + r14*8], rax
    inc     r14d
.no_left:
    mov     rax, qword [r10 + 16]
    test    rax, rax
    jz      .next_node
    mov     rdx, r8
    sub     rdx, r11
    mov     dword [rax], edx
    mov     qword [rbx + r14*8], rax
    inc     r14d
.next_node:
    inc     r9d
    jmp     .assign

.level_done:
    mov     r13d, ebp
    jmp     .level

.done:
    mov     rax, r12
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

.null:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
