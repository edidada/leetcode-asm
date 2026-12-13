; LeetCode 599. Minimum Index Sum of Two Lists
; int *findRestaurant(char **list1, int n1, char **list2, int n2, int *returnSize)
; 先枚举所有同名项求最小下标和，再收集所有达到该和的下标。
;
; System V AMD64 ABI: rdi = list1, esi = n1, rdx = list2, ecx = n2, r8 = returnSize

default rel

section .text
extern strcmp
global findRestaurant
findRestaurant:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 56
    mov     r12, rdi
    mov     r13d, esi
    mov     r14, rdx
    mov     r15d, ecx
    mov     [rsp + 16], r8
    mov     dword [rsp + 8], 0x7fffffff
    mov     dword [rsp], 0
.p1:
    mov     eax, [rsp]
    cmp     eax, r13d
    jge     .p1d
    mov     dword [rsp + 4], 0
.p1i:
    mov     ecx, [rsp + 4]
    cmp     ecx, r15d
    jge     .p1id
    movsxd  rax, dword [rsp]
    mov     rdi, [r12 + rax*8]
    movsxd  rcx, dword [rsp + 4]
    mov     rsi, [r14 + rcx*8]
    call    strcmp wrt ..plt
    test    eax, eax
    jne     .p1n
    mov     eax, [rsp]
    add     eax, [rsp + 4]
    cmp     eax, [rsp + 8]
    jge     .p1n
    mov     [rsp + 8], eax
.p1n:
    inc     dword [rsp + 4]
    jmp     .p1i
.p1id:
    inc     dword [rsp]
    jmp     .p1
.p1d:
    mov     dword [rsp + 12], 0
    mov     dword [rsp], 0
.p2:
    mov     eax, [rsp]
    cmp     eax, r13d
    jge     .p2d
    mov     dword [rsp + 4], 0
.p2i:
    mov     ecx, [rsp + 4]
    cmp     ecx, r15d
    jge     .p2id
    movsxd  rax, dword [rsp]
    mov     rdi, [r12 + rax*8]
    movsxd  rcx, dword [rsp + 4]
    mov     rsi, [r14 + rcx*8]
    call    strcmp wrt ..plt
    test    eax, eax
    jne     .p2n
    mov     eax, [rsp]
    add     eax, [rsp + 4]
    cmp     eax, [rsp + 8]
    jne     .p2n
    mov     ecx, [rsp + 12]
    lea     rdx, [rel res599]
    movsxd  rax, dword [rsp]
    mov     [rdx + rcx*4], eax
    inc     ecx
    mov     [rsp + 12], ecx
.p2n:
    inc     dword [rsp + 4]
    jmp     .p2i
.p2id:
    inc     dword [rsp]
    jmp     .p2
.p2d:
    mov     rdx, [rsp + 16]
    mov     eax, [rsp + 12]
    mov     [rdx], eax
    lea     rax, [rel res599]
    add     rsp, 56
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .bss
res599: resd 1005

section .note.GNU-stack noalloc noexec nowrite progbits
