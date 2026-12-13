; LeetCode 331. Verify Preorder Serialization of a Binary Tree
; bool isValidSerialization(char *preorder)
;
; 槽位计数：初始 1 个槽。每读一个节点消耗 1 个槽，若是数字再补 2 个槽；槽数出现负数即非法。

default rel

section .text

global isValidSerialization
isValidSerialization:
    push    rbx
    push    r12

    mov     r12, rdi
    mov     ebx, 1
    xor     ecx, ecx
.token:
    mov     al, [r12 + rcx]
    test    al, al
    jz      .end
    dec     ebx
    cmp     ebx, 0
    jl      .no
    cmp     al, '#'
    je      .skip
    add     ebx, 2
.skip:
    mov     al, [r12 + rcx]
    test    al, al
    jz      .end
    cmp     al, ','
    je      .comma
    inc     ecx
    jmp     .skip
.comma:
    inc     ecx
    jmp     .token
.end:
    xor     eax, eax
    test    ebx, ebx
    jnz     .ret
    mov     eax, 1
    jmp     .ret
.no:
    xor     eax, eax
.ret:
    pop     r12
    pop     rbx
    ret