; LeetCode 2147. Number of Ways to Divide a Long Corridor
; int numberOfWays(char* corridor)
;
; 每个隔间必须恰好两个座位：座位数为 0 或奇数时无解；
; 相邻两对的「第二座」与「第一座」之间每个空隙都能放隔板，方案数连乘。

section .bss
seat47: resd 100005

section .text
global numberOfWays
numberOfWays:
    push    rbx
    push    r12
    push    r13
    xor     r12d, r12d               ; 座位数
    xor     ecx, ecx                 ; 位置
    lea     rbx, [rel seat47]
.scan:
    movzx   eax, byte [rdi + rcx]
    test    eax, eax
    jz      .scand
    cmp     eax, 'S'
    jne     .next
    movsxd  rdx, r12d
    mov     [rbx + rdx*4], ecx
    inc     r12d
.next:
    inc     ecx
    jmp     .scan
.scand:
    test    r12d, r12d
    jz      .zero
    test    r12d, 1
    jnz     .zero
    mov     r13d, r12d
    shr     r13d, 1                  ; 对数
    mov     r8d, 1                   ; ans
    mov     ecx, 1                   ; i
.mul:
    cmp     ecx, r13d
    jge     .mdone
    mov     eax, ecx
    add     eax, eax                 ; 2i
    movsxd  rdx, eax
    mov     r9d, [rbx + rdx*4]       ; seat[2i]
    sub     r9d, [rbx + rdx*4 - 4]   ; seat[2i-1]
    movsxd  r9, r9d
    movsxd  r8, r8d
    imul    r8, r9
    mov     rax, r8
    xor     edx, edx
    mov     r9, 1000000007
    div     r9
    mov     r8d, edx
    inc     ecx
    jmp     .mul
.mdone:
    mov     eax, r8d
    pop     r13
    pop     r12
    pop     rbx
    ret
.zero:
    xor     eax, eax
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
