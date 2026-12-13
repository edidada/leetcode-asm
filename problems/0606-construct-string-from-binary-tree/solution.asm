; LeetCode 606. Construct String from Binary Tree
; char *tree2str(struct TreeNode *root)
; 前序遍历：值 + (左子树) + (右子树)，左空而右非空时补 "()"。
;
; System V AMD64 ABI: rdi = root, 返回值 rax

default rel

section .text
global tree2str
tree2str:
    push    rbx
    mov     rbx, rdi
    mov     dword [rel olen606], 0
    mov     rdi, rbx
    call    wr606
    mov     eax, [rel olen606]
    lea     rdx, [rel out606]
    mov     byte [rdx + rax], 0
    mov     rax, rdx
    pop     rbx
    ret

wr606:
    push    rbx
    mov     rbx, rdi
    test    rbx, rbx
    jz      .done
    mov     edi, [rbx]
    call    appnum606
    mov     r8, [rbx + 8]
    mov     r9, [rbx + 16]
    test    r8, r8
    jnz     .br
    test    r9, r9
    jz      .done
.br:
    mov     eax, [rel olen606]
    lea     rdi, [rel out606]
    mov     byte [rdi + rax], '('
    inc     eax
    mov     [rel olen606], eax
    mov     rdi, [rbx + 8]
    call    wr606
    mov     eax, [rel olen606]
    lea     rdi, [rel out606]
    mov     byte [rdi + rax], ')'
    inc     eax
    mov     [rel olen606], eax
    mov     r9, [rbx + 16]
    test    r9, r9
    jz      .done
    mov     eax, [rel olen606]
    lea     rdi, [rel out606]
    mov     byte [rdi + rax], '('
    inc     eax
    mov     [rel olen606], eax
    mov     rdi, [rbx + 16]
    call    wr606
    mov     eax, [rel olen606]
    lea     rdi, [rel out606]
    mov     byte [rdi + rax], ')'
    inc     eax
    mov     [rel olen606], eax
.done:
    pop     rbx
    ret

appnum606:
    movsxd  rax, edi
    test    eax, eax
    jns     .pos
    mov     ecx, [rel olen606]
    lea     rdx, [rel out606]
    mov     byte [rdx + rcx], '-'
    inc     ecx
    mov     [rel olen606], ecx
    neg     eax
.pos:
    lea     r9, [rel tmp606]
    xor     ecx, ecx
.dig:
    xor     edx, edx
    mov     r10d, 10
    div     r10d
    add     edx, '0'
    mov     [r9 + rcx], dl
    inc     ecx
    test    eax, eax
    jnz     .dig
    dec     ecx
.app:
    mov     eax, [rel olen606]
    movzx   edx, byte [r9 + rcx]
    lea     rdi, [rel out606]
    mov     [rdi + rax], dl
    inc     eax
    mov     [rel olen606], eax
    dec     ecx
    jns     .app
    ret

section .bss
olen606: resd 1
tmp606:  resb 16
out606:  resb 60002

section .note.GNU-stack noalloc noexec nowrite progbits
