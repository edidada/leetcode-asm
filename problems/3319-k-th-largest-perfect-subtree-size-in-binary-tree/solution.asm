; LeetCode 3319. K-th Largest Perfect Subtree Size in Binary Tree
; int kthLargestPerfectSubtree(struct TreeNode *root, int k)
; 后序遍历：若左右子树都是完美二叉树且大小相等，则当前子树完美。
; 收集所有完美子树大小，降序排序后取第 k 大。
;
; struct TreeNode 布局：val @0, left @8, right @16
;
; System V AMD64 ABI: rdi = root, esi = k

default rel

section .bss
align 4
t3319_sizes:
    resd 2005
t3319_count:
    resd 1

section .text
global kthLargestPerfectSubtree
kthLargestPerfectSubtree:
    push    rbx
    push    r12
    push    r13
    push    r14
    mov     r12, rdi                ; root
    mov     r13d, esi               ; k
    mov     dword [rel t3319_count], 0
    mov     rdi, r12
    call    t3319_dfs               ; 收集完美子树大小
    lea     rdi, [rel t3319_sizes]
    mov     esi, dword [rel t3319_count]
    call    t3319_sort_desc
    mov     eax, -1
    mov     ecx, dword [rel t3319_count]
    cmp     r13d, ecx
    jg      .ret
    lea     r8, [rel t3319_sizes]
    mov     ecx, r13d
    dec     ecx
    mov     eax, dword [r8 + rcx*4]
.ret:
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; ---------------------------------------------------------------
; t3319_dfs: 返回完美子树大小，不完美返回 -1；同时记录到 sizes
;   rdi = 结点
; ---------------------------------------------------------------
t3319_dfs:
    test    rdi, rdi
    jz      .null
    push    rbx
    push    r12
    mov     rbx, rdi
    cmp     qword [rbx + 8], 0
    jne     .rec
    cmp     qword [rbx + 16], 0
    jne     .rec
    mov     eax, 1                  ; 叶子
    jmp     .record
.rec:
    mov     rdi, [rbx + 8]
    call    t3319_dfs
    mov     r12d, eax               ; 左子树大小
    mov     rdi, [rbx + 16]
    call    t3319_dfs
    cmp     r12d, -1
    je      .not
    cmp     eax, -1
    je      .not
    cmp     eax, r12d
    jne     .not
    lea     eax, [r12*2 + 1]
.record:
    mov     ecx, dword [rel t3319_count]
    lea     rdx, [rel t3319_sizes]
    mov     dword [rdx + rcx*4], eax
    inc     ecx
    mov     dword [rel t3319_count], ecx
    jmp     .out
.not:
    mov     eax, -1
.out:
    pop     r12
    pop     rbx
    ret
.null:
    mov     eax, -1
    ret

; ---------------------------------------------------------------
; t3319_sort_desc: 插入排序（降序）
;   rdi = 数组, esi = 长度
; ---------------------------------------------------------------
t3319_sort_desc:
    mov     ecx, 1
.outer:
    cmp     ecx, esi
    jge     .done
    mov     eax, dword [rdi + rcx*4]
    mov     edx, ecx
.inner:
    test    edx, edx
    jz      .place
    mov     r8d, dword [rdi + rdx*4 - 4]
    cmp     r8d, eax
    jge     .place
    mov     dword [rdi + rdx*4], r8d
    dec     edx
    jmp     .inner
.place:
    mov     dword [rdi + rdx*4], eax
    inc     ecx
    jmp     .outer
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
