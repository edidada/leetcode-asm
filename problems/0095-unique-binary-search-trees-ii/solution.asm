; LeetCode 95. Unique Binary Search Trees II
; struct TreeNode **generateTrees(int n, int *returnSize)
;
; b95(lo, hi, &cnt) 返回该区间所有 BST 根节点指针的数组（malloc）。
; lo > hi 时返回长度为 1、内容为 NULL 的数组，这样父层可以统一处理空子树。
; 结果条数 = Catalan(len)，由 c95（带记忆化表）算出。

default rel

extern malloc
extern free

section .bss
align 8
c95_tab: resq 16

section .text

; c95(n) -> rax = Catalan(n)
c95:
    push    rbx
    sub     rsp, 32
    mov     ebx, edi
    lea     rcx, [c95_tab]
    mov     rax, [rcx + rbx*8]
    test    rax, rax
    jnz     .ret
    test    ebx, ebx
    jnz     .rec
    mov     rax, 1
    lea     rcx, [c95_tab]
    mov     [rcx], rax
    jmp     .ret
.rec:
    mov     qword [rsp], 0
    mov     dword [rsp + 8], 0
.loop:
    mov     eax, [rsp + 8]
    cmp     eax, ebx
    jge     .stored
    mov     edi, eax
    call    c95
    mov     [rsp + 16], rax
    mov     edi, ebx
    sub     edi, [rsp + 8]
    dec     edi
    call    c95
    imul    rax, [rsp + 16]
    add     [rsp], rax
    inc     dword [rsp + 8]
    jmp     .loop
.stored:
    mov     rax, [rsp]
    lea     rcx, [c95_tab]
    mov     [rcx + rbx*8], rax
.ret:
    add     rsp, 32
    pop     rbx
    ret

; b95(lo, hi, cnt_out) -> rax = struct TreeNode **
b95:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 56

    mov     r12d, edi                ; lo
    mov     r13d, esi                ; hi
    mov     [rsp + 32], rdx          ; cnt_out

    cmp     r12d, r13d
    jle     .nonempty
    mov     edi, 8
    call    malloc wrt ..plt
    mov     qword [rax], 0
    mov     rcx, [rsp + 32]
    mov     dword [rcx], 1
    jmp     .done

.nonempty:
    xor     r14, r14                 ; total
    mov     dword [rsp + 16], 0      ; t
.tl:
    mov     eax, [rsp + 16]
    mov     ecx, r13d
    sub     ecx, r12d
    cmp     eax, ecx
    jg      .tdone
    mov     edi, eax
    call    c95
    mov     [rsp], rax
    mov     edi, r13d
    sub     edi, r12d
    sub     edi, [rsp + 16]
    call    c95
    imul    rax, [rsp]
    add     r14, rax
    inc     dword [rsp + 16]
    jmp     .tl
.tdone:
    mov     rdi, r14
    shl     rdi, 3
    call    malloc wrt ..plt
    mov     [rsp], rax               ; res
    mov     dword [rsp + 8], 0       ; cnt
    mov     dword [rsp + 16], 0      ; t
.kl:
    mov     eax, [rsp + 16]
    mov     ecx, r13d
    sub     ecx, r12d
    cmp     eax, ecx
    jg      .kdone
    mov     edx, r12d
    add     edx, eax
    mov     [rsp + 20], edx          ; k

    mov     edi, r12d
    mov     esi, edx
    dec     esi
    lea     rdx, [rsp + 24]
    call    b95
    mov     r14, rax                 ; left
    mov     r15d, [rsp + 24]         ; lc

    mov     edi, [rsp + 20]
    inc     edi
    mov     esi, r13d
    lea     rdx, [rsp + 28]
    call    b95
    mov     rbx, rax                 ; right
    mov     ebp, [rsp + 28]          ; rc

    mov     dword [rsp + 36], 0
.il:
    mov     eax, [rsp + 36]
    cmp     eax, r15d
    jge     .inext
    mov     dword [rsp + 40], 0
.jl:
    mov     eax, [rsp + 40]
    cmp     eax, ebp
    jge     .jnext
    mov     edi, 24
    call    malloc wrt ..plt
    mov     edx, [rsp + 20]
    mov     [rax], edx               ; val = k
    mov     ecx, [rsp + 36]
    movsxd  rcx, ecx
    mov     rdx, [r14 + rcx*8]
    mov     [rax + 8], rdx           ; left
    mov     ecx, [rsp + 40]
    movsxd  rcx, ecx
    mov     rdx, [rbx + rcx*8]
    mov     [rax + 16], rdx          ; right
    mov     ecx, [rsp + 8]
    mov     rdx, [rsp]
    movsxd  rcx, ecx
    mov     [rdx + rcx*8], rax
    inc     dword [rsp + 8]
    inc     dword [rsp + 40]
    jmp     .jl
.jnext:
    inc     dword [rsp + 36]
    jmp     .il
.inext:
    mov     rdi, r14
    call    free wrt ..plt
    mov     rdi, rbx
    call    free wrt ..plt
    inc     dword [rsp + 16]
    jmp     .kl
.kdone:
    mov     rax, [rsp]
    mov     ecx, [rsp + 8]
    mov     rdx, [rsp + 32]
    mov     [rdx], ecx
.done:
    add     rsp, 56
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

global generateTrees
generateTrees:
    push    rbx
    sub     rsp, 16
    mov     rbx, rsi
    test    edi, edi
    jle     .zero
    mov     esi, edi
    dec     esi
    mov     edi, 1
    lea     rdx, [rsp + 8]
    call    b95
    mov     ecx, [rsp + 8]
    mov     [rbx], ecx
    jmp     .ret
.zero:
    mov     dword [rbx], 0
    mov     edi, 8
    call    malloc wrt ..plt
    mov     qword [rax], 0
.ret:
    add     rsp, 16
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
