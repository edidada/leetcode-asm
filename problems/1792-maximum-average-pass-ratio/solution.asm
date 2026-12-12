; LeetCode 1792. Maximum Average Pass Ratio
; double maxAverageRatio(int** classes, int classesSize, int* classesColSize, int extraStudents)
;
; 每次把名额给"增益最大"的班级（双精度比较），O(extra * n)。

section .bss
pas92: resq 100005
tot92: resq 100005

section .text
global maxAverageRatio
maxAverageRatio:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 32

    mov     rbx, rdi                 ; classes
    mov     r12d, esi                ; n
    mov     r13d, ecx                 ; extraStudents
    lea     r14, [rel pas92]
    lea     r15, [rel tot92]
    xor     ecx, ecx
.cp:
    cmp     ecx, r12d
    jge     .cpd
    movsxd  rax, ecx
    mov     rdx, [rbx + rax*8]
    movsxd  r8, dword [rdx]
    movsxd  r9, dword [rdx + 4]
    mov     [r14 + rax*8], r8
    mov     [r15 + rax*8], r9
    inc     ecx
    jmp     .cp
.cpd:
    xor     r8d, r8d                 ; 剩余名额
.loop:
    cmp     r8d, r13d
    jge     .loopd
    ; 找增益最大的班级
    mov     r9d, -1                  ; best index
    xorpd   xmm7, xmm7               ; best gain
    xor     ecx, ecx
.scan:
    cmp     ecx, r12d
    jge     .scand
    movsxd  rax, ecx
    mov     r10, [r14 + rax*8]       ; p
    mov     r11, [r15 + rax*8]       ; t
    ; gain = (p+1)/(t+1) - p/t = (t-p) / (t*(t+1))
    mov     rax, r11
    sub     rax, r10                 ; t-p
    test    rax, rax
    jle     .nextc
    cvtsi2sd xmm0, rax
    mov     rax, r11
    imul    rax, r11
    add     rax, r11                 ; t*(t+1)
    cvtsi2sd xmm1, rax
    divsd   xmm0, xmm1
    comisd  xmm0, xmm7
    jbe     .nextc
    movsd   xmm7, xmm0
    mov     r9d, ecx
.nextc:
    inc     ecx
    jmp     .scan
.scand:
    cmp     r9d, 0
    jl      .loopd
    movsxd  rax, r9d
    inc     qword [r14 + rax*8]
    inc     qword [r15 + rax*8]
    inc     r8d
    jmp     .loop
.loopd:
    ; 求平均
    xorpd   xmm6, xmm6
    xor     ecx, ecx
.avg:
    cmp     ecx, r12d
    jge     .avgd
    movsxd  rax, ecx
    cvtsi2sd xmm0, qword [r14 + rax*8]
    cvtsi2sd xmm1, qword [r15 + rax*8]
    divsd   xmm0, xmm1
    addsd   xmm6, xmm0
    inc     ecx
    jmp     .avg
.avgd:
    cvtsi2sd xmm1, r12d
    divsd   xmm6, xmm1
    movsd   xmm0, xmm6
    add     rsp, 32
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
