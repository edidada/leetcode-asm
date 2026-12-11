; LeetCode 2151. Maximum Good People Based on Statements
; int maximumGood(int** statements, int statementsSize, int* statementsColSize)
;
; n <= 15，枚举「好人集合」掩码，校验所有好人的每句话是否与假设一致。

section .text
global maximumGood
maximumGood:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    push    rbp
    mov     rbx, rdi
    mov     r12d, esi                ; n
    mov     ecx, r12d
    mov     r13d, 1
    shl     r13d, cl                 ; 1<<n
    xor     r14d, r14d               ; best
    xor     ebp, ebp                 ; mask
.mask:
    cmp     ebp, r13d
    jge     .done
    xor     r15d, r15d               ; i
.ci:
    cmp     r15d, r12d
    jge     .okmask
    mov     eax, ebp
    mov     ecx, r15d
    shr     eax, cl
    test    eax, 1
    jz      .nexti
    movsxd  rax, r15d
    mov     r8, [rbx + rax*8]        ; 第 i 行
    xor     r9d, r9d                 ; j
.cj:
    cmp     r9d, r12d
    jge     .nexti
    movsxd  rax, r9d
    mov     r10d, [r8 + rax*4]       ; 声明
    cmp     r10d, 2
    je      .nextj
    mov     eax, ebp
    mov     ecx, r9d
    shr     eax, cl
    and     eax, 1                   ; j 是否好人
    cmp     r10d, 1
    jne     .saybad
    test    eax, eax
    jz      .badmask
    jmp     .nextj
.saybad:
    test    eax, eax
    jnz     .badmask
.nextj:
    inc     r9d
    jmp     .cj
.nexti:
    inc     r15d
    jmp     .ci
.badmask:
    inc     ebp
    jmp     .mask
.okmask:
    ; 统计位数
    mov     eax, ebp
    xor     ecx, ecx
.pc:
    test    eax, eax
    jz      .pcd
    mov     edx, eax
    and     edx, 1
    add     ecx, edx
    shr     eax, 1
    jmp     .pc
.pcd:
    cmp     ecx, r14d
    jle     .nxm
    mov     r14d, ecx
.nxm:
    inc     ebp
    jmp     .mask
.done:
    mov     eax, r14d
    pop     rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
