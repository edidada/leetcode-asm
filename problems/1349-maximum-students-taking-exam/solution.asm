; LeetCode 1349. Maximum Students Taking Exam
; int maxStudents(char** seats, int seatsSize, int* seatsColSize)
;
; 按行做状压 DP：每行选一个「没有左右相邻」的座位集合，
; 且与上一行不能有左上/右上对角相邻。

section .bss
align 16
dp49:  resd 256
nd49:  resd 256
vl49:  resd 256

section .text
global maxStudents
maxStudents:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     rbx, rdi                  ; seats
    mov     r12d, esi                 ; rows
    mov     r13d, [rdx]               ; cols
    mov     eax, 1
    mov     ecx, r13d
    shl     eax, cl
    mov     [rsp], eax                ; 状态总数

    ; 合法单行集合（无相邻 1）
    lea     r14, [rel vl49]
    xor     r8d, r8d                  ; 计数
    xor     ecx, ecx
.v:
    cmp     ecx, [rsp]
    jge     .vd
    mov     eax, ecx
    mov     edx, eax
    shr     edx, 1
    test    eax, edx
    jnz     .vn
    mov     [r14 + r8*4], eax
    inc     r8d
.vn:
    inc     ecx
    jmp     .v
.vd:
    mov     [rsp+8], r8d              ; 合法集合个数

    lea     rdi, [rel dp49]
    mov     ecx, 256
    mov     eax, -1
    rep stosd
    mov     dword [rel dp49], 0       ; 第 0 行之前：上一行为空

    xor     r15d, r15d                ; 行号
.rl:
    cmp     r15d, r12d
    jge     .fin
    ; 本行可用位
    xor     r9d, r9d                  ; avail
    mov     rax, [rbx + r15*8]
    xor     ecx, ecx
.av:
    cmp     ecx, r13d
    jge     .avd
    cmp     byte [rax + rcx], '.'
    jne     .avn
    bts     r9d, ecx
.avn:
    inc     ecx
    jmp     .av
.avd:
    mov     [rsp+16], r9d
    lea     rdi, [rel nd49]
    mov     ecx, 256
    mov     eax, -1
    rep stosd

    xor     r8d, r8d                  ; 合法集合下标
.cl:
    cmp     r8d, [rsp+8]
    jge     .cld
    lea     r14, [rel vl49]
    mov     r10d, [r14 + r8*4]        ; cur
    mov     eax, [rsp+16]
    not     eax
    and     eax, r10d
    test    eax, eax
    jnz     .cln                      ; 有坐到坏椅子
    mov     r11d, -1                  ; best
    xor     ecx, ecx
.pl:
    cmp     ecx, [rsp+8]
    jge     .pld
    lea     r14, [rel vl49]
    mov     edx, [r14 + rcx*4]        ; prev
    lea     r14, [rel dp49]
    mov     eax, [r14 + rdx*4]
    cmp     eax, 0
    jl      .pln
    ; prev<<1 & cur
    mov     edi, edx
    shl     edi, 1
    test    edi, r10d
    jnz     .pln
    mov     edi, edx
    shr     edi, 1
    test    edi, r10d
    jnz     .pln
    cmp     eax, r11d
    jle     .pln
    mov     r11d, eax
.pln:
    inc     ecx
    jmp     .pl
.pld:
    test    r11d, r11d
    js      .cln
    ; 加上 cur 的 1 的个数
    mov     edx, r10d
    xor     esi, esi
.pc:
    test    edx, edx
    jz      .pcd
    mov     eax, edx
    and     eax, 1
    add     esi, eax
    shr     edx, 1
    jmp     .pc
.pcd:
    add     r11d, esi
    lea     r14, [rel nd49]
    movsxd  rax, r10d
    mov     [r14 + rax*4], r11d
.cln:
    inc     r8d
    jmp     .cl
.cld:
    lea     rsi, [rel nd49]
    lea     rdi, [rel dp49]
    mov     ecx, 256
    rep movsd
    inc     r15d
    jmp     .rl

.fin:
    lea     r14, [rel dp49]
    xor     eax, eax
    xor     ecx, ecx
.mx:
    cmp     ecx, 256
    jge     .ret
    mov     edx, [r14 + rcx*4]
    cmp     edx, eax
    jle     .mxn
    mov     eax, edx
.mxn:
    inc     ecx
    jmp     .mx
.ret:
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits