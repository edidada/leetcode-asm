; LeetCode 841. Keys and Rooms
; bool canVisitAllRooms(int** rooms, int roomsSize, int* roomsColSize)
;
; 从 0 号房间 DFS，用栈模拟，最后看访问数是否等于房间数。

%define MAXN 1000

section .bss
align 4
vis: resb MAXN
stk: resd MAXN

section .text
global canVisitAllRooms
canVisitAllRooms:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13, rdx

    lea     rdi, [rel vis]
    xor     eax, eax
    mov     ecx, MAXN
.clr:
    mov     byte [rdi], 0
    inc     rdi
    dec     ecx
    jnz     .clr

    mov     byte [rel vis], 1
    lea     r14, [rel stk]
    mov     dword [r14], 0
    mov     r15d, 1            ; sp
    mov     ebp, 1             ; 访问数
.pop:
    test    r15d, r15d
    jz      .done
    dec     r15d
    movsxd  rax, r15d
    mov     eax, [r14 + rax*4]
    mov     [rel stk + 0], eax
    movsxd  rdx, eax
    mov     r8d, [r13 + rdx*4]
    mov     rsi, [rbx + rdx*8]
    xor     ecx, ecx
.key:
    cmp     ecx, r8d
    jge     .pop
    movsxd  rax, ecx
    mov     edx, [rsi + rax*4]
    lea     r9, [rel vis]
    movsxd  rdx, edx
    cmp     byte [r9 + rdx], 0
    jne     .kn
    mov     byte [r9 + rdx], 1
    movsxd  rax, r15d
    mov     [r14 + rax*4], edx
    inc     r15d
    inc     ebp
.kn:
    inc     ecx
    jmp     .key
.done:
    xor     eax, eax
    cmp     ebp, r12d
    jne     .out
    mov     eax, 1
.out:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits