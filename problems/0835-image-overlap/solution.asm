; 835. Image Overlap
; int largestOverlap(int **a, int n, int *ca, int **b, int n2, int *cb)
; 收集两图的 1 坐标，枚举全部平移向量统计最大重合数。
default rel
section .bss
align 32
ones835: resd 16384
section .text
global largestOverlap
largestOverlap:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14, rcx
    lea     r11, [rel ones835]
    xor     r8d, r8d
    xor     ecx, ecx
.ra:
    cmp     ecx, r13d
    jge     .rab
    movsxd  rax, ecx
    mov     rdx, [r12 + rax*8]
    xor     r9d, r9d
.raj:
    cmp     r9d, r13d
    jge     .ran
    movsxd  rax, r9d
    cmp     dword [rdx + rax*4], 0
    je      .ranx
    mov     [r11 + r8*4], ecx
    mov     [r11 + r8*4 + 16384], r9d
    inc     r8
.ranx:
    inc     r9d
    jmp     .raj
.ran:
    inc     ecx
    jmp     .ra
.rab:
    mov     r15d, r8d
    xor     r10d, r10d
    xor     ecx, ecx
.rb:
    cmp     ecx, r13d
    jge     .rbb
    movsxd  rax, ecx
    mov     rdx, [r14 + rax*8]
    xor     r9d, r9d
.rbj:
    cmp     r9d, r13d
    jge     .rbn
    movsxd  rax, r9d
    cmp     dword [rdx + rax*4], 0
    je      .rbnx
    mov     [r11 + r10*4 + 32768], ecx
    mov     [r11 + r10*4 + 49152], r9d
    inc     r10
.rbnx:
    inc     r9d
    jmp     .rbj
.rbn:
    inc     ecx
    jmp     .rb
.rbb:
    mov     ebp, r10d
    xor     ebx, ebx
    mov     esi, r13d
    dec     esi
    neg     esi
.dx:
    cmp     esi, r13d
    jge     .dxd
    mov     edx, r13d
    dec     edx
    neg     edx
.dy:
    cmp     edx, r13d
    jge     .dyd
    xor     r9d, r9d
    xor     ecx, ecx
.pi:
    cmp     ecx, r15d
    jge     .pid
    movsxd  rax, ecx
    mov     r8d, [r11 + rax*4]
    add     r8d, esi
    mov     edi, [r11 + rax*4 + 16384]
    add     edi, edx
    xor     r10d, r10d
.pj:
    cmp     r10d, ebp
    jge     .pin
    movsxd  rax, r10d
    cmp     r8d, [r11 + rax*4 + 32768]
    jne     .pjn
    cmp     edi, [r11 + rax*4 + 49152]
    jne     .pjn
    inc     r9d
.pjn:
    inc     r10d
    jmp     .pj
.pin:
    inc     ecx
    jmp     .pi
.pid:
    cmp     r9d, ebx
    jle     .dyn
    mov     ebx, r9d
.dyn:
    inc     edx
    jmp     .dy
.dyd:
    inc     esi
    jmp     .dx
.dxd:
    mov     eax, ebx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
section .note.GNU-stack noalloc noexec nowrite progbits