; LeetCode 932. Beautiful Array
; int* beautifulArray(int n, int* returnSize)
;
; 递归结构：beautiful(n) = 2*beautiful(ceil(n/2))-1 拼接 2*beautiful(floor(n/2))。
; 这里改为对每个位置反推它在各层走的是奇数支还是偶数支，再从内向外套变换。

%define MAXN 1000

section .bss
align 4
arr:  resd MAXN
brs:  resd 64

section .text
global beautifulArray
beautifulArray:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12d, edi          ; n
    mov     r13, rsi           ; returnSize
    lea     r14, [rel arr]
    xor     ebp, ebp           ; 位置 i
.outer:
    cmp     ebp, r12d
    jge     .done
    ; 记录每层走的支路：0=奇数支，1=偶数支
    mov     eax, ebp           ; 当前层内位置
    mov     ecx, r12d          ; 当前层规模
    xor     r15d, r15d         ; 层数
.split:
    cmp     ecx, 1
    jle     .apply
    mov     edx, ecx
    inc     edx
    shr     edx, 1             ; h = ceil(n/2)
    cmp     eax, edx
    jge     .even
    lea     r8, [rel brs]
    movsxd  r9, r15d
    mov     dword [r8 + r9*4], 0
    mov     ecx, edx
    jmp     .sdone
.even:
    lea     r8, [rel brs]
    movsxd  r9, r15d
    mov     dword [r8 + r9*4], 1
    sub     eax, edx
    mov     ecx, ecx
    sub     ecx, edx
.sdone:
    inc     r15d
    jmp     .split
.apply:
    mov     eax, 1             ; 值
    mov     ecx, r15d
    dec     ecx                ; 从最内层开始
.ap:
    test    ecx, ecx
    js      .apd
    lea     r8, [rel brs]
    movsxd  r9, ecx
    mov     edx, [r8 + r9*4]
    add     eax, eax
    test    edx, edx
    jnz     .apn
    dec     eax
.apn:
    dec     ecx
    jmp     .ap
.apd:
    movsxd  rcx, ebp
    mov     [r14 + rcx*4], eax
    inc     ebp
    jmp     .outer
.done:
    mov     [r13], r12d
    mov     rax, r14
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits