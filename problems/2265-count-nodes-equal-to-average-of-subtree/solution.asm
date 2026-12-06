; LeetCode 2265. Count Nodes Equal to Average of Subtree
; int averageOfSubtree(struct TreeNode *root)
; 后序遍历：每个子树返回 (节点值之和, 节点个数)。
; 若 floor(sum / count) == 当前节点值，则计数加一。
; 用乘法判断，避免除法：val * count <= sum < (val + 1) * count。
;
; struct TreeNode 布局: val 在 0, left 在 8, right 在 16。
; System V AMD64 ABI: rdi = root, 返回值 eax

default rel

section .bss
align 4
avg_count:
    resd 1

section .text
global averageOfSubtree
averageOfSubtree:
    mov     dword [rel avg_count], 0
    sub     rsp, 8
    call    avg_walk
    add     rsp, 8
    mov     eax, dword [rel avg_count]
    ret

; avg_walk(struct TreeNode *node)
; 返回 rax = 子树和, rdx = 子树节点数
avg_walk:
    push    rbp
    mov     rbp, rsp
    sub     rsp, 32
    mov     qword [rbp - 8], rdi
    test    rdi, rdi
    jz      .null

    mov     eax, dword [rdi]
    mov     dword [rbp - 16], eax       ; 当前节点值

    mov     rdi, qword [rdi + 8]
    call    avg_walk
    mov     qword [rbp - 24], rax       ; 左子树和
    mov     dword [rbp - 28], edx       ; 左子树节点数

    mov     rdi, qword [rbp - 8]
    mov     rdi, qword [rdi + 16]
    call    avg_walk

    add     rax, qword [rbp - 24]       ; sum = val + left + right
    movsxd  rcx, dword [rbp - 16]
    add     rax, rcx

    movsxd  rdx, edx                    ; 右子树节点数
    movsxd  rcx, dword [rbp - 28]
    add     rdx, rcx
    inc     rdx                         ; count

    movsxd  rcx, dword [rbp - 16]
    imul    rcx, rdx                    ; val * count
    cmp     rcx, rax
    jg      .skip
    mov     r8, rax
    sub     r8, rcx                     ; sum - val * count
    cmp     r8, rdx
    jae     .skip
    inc     dword [rel avg_count]

.skip:
    leave
    ret

.null:
    xor     eax, eax
    xor     edx, edx
    leave
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
