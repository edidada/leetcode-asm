; LeetCode 2910. Minimum Number of Groups to Create a Valid Assignment
; int minGroupsForValidAssignment(int* balls, int ballsSize)
;
default rel

section .bss
align 4
cop9c:  resd 100005
cnt9d:  resd 100005

section .text
global minGroupsForValidAssignment
minGroupsForValidAssignment:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi
    mov     r12d, esi
    lea     rdi, [rel cop9c]
    xor     ecx, ecx
.cp:
    cmp     ecx, r12d
    jge     .cpd
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    mov     [rdi + rax*4], edx
    inc     ecx
    jmp     .cp
.cpd:
    mov     esi, r12d
    call    sort_i32
    lea     r8, [rel cnt9d]
    xor     ecx, ecx
.z:
    cmp     ecx, r12d
    jg      .zd
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .z
.zd:
    lea     r9, [rel cop9c]
    mov     r13d, 1
    mov     r14d, 0x7fffffff
    mov     ecx, 1
.rl:
    cmp     ecx, r12d
    jge     .rld
    movsxd  rax, ecx
    mov     edx, [r9 + rax*4]
    cmp     edx, [r9 + rax*4 - 4]
    jne     .diff
    inc     r13d
    jmp     .rn
.diff:
    inc     dword [r8 + r13*4]
    cmp     r13d, r14d
    jge     .r1
    mov     r14d, r13d
.r1:
    mov     r13d, 1
.rn:
    inc     ecx
    jmp     .rl
.rld:
    inc     dword [r8 + r13*4]
    cmp     r13d, r14d
    jge     .r2
    mov     r14d, r13d
.r2:
    mov     r15d, r14d
.gl:
    test    r15d, r15d
    jle     .fail
    xor     r11d, r11d
    xor     r10d, r10d
.fl:
    cmp     r10d, r12d
    jg      .fld
    movsxd  rax, r10d
    mov     ebx, [r8 + rax*4]
    test    ebx, ebx
    jz      .fnx
    lea     eax, [r10d + r15d]
    xor     edx, edx
    lea     ecx, [r15d + 1]
    div     ecx
    mov     edx, eax
    imul    edx, r15d
    cmp     edx, r10d
    jg      .next_g
    imul    eax, ebx
    add     r11d, eax
.fnx:
    inc     r10d
    jmp     .fl
.fld:
    mov     eax, r11d
    jmp     .ret
.next_g:
    dec     r15d
    jmp     .gl
.fail:
    xor     eax, eax
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; ---- 内部排序：int32 升序（堆排序），rdi = 数组，esi = 长度 ----
sort_i32:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, r12d
    sar     r13d, 1
.build:
    dec     r13d
    js      .bd
    mov     r14d, r13d
    mov     r15d, r12d
    call    .sift
    jmp     .build
.bd:
    mov     r13d, r12d
    dec     r13d
.sort:
    cmp     r13d, 0
    jle     .done
    movsxd  rax, r13d
    mov     ecx, [rbx]
    mov     edx, [rbx + rax*4]
    mov     [rbx], edx
    mov     [rbx + rax*4], ecx
    mov     r14d, 0
    mov     r15d, r13d
    call    .sift
    dec     r13d
    jmp     .sort
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret
.sift:
    mov     eax, r14d
    add     eax, eax
    inc     eax
    cmp     eax, r15d
    jge     .sret
    mov     r8d, eax
    lea     ecx, [rax + 1]
    cmp     ecx, r15d
    jge     .noc
    movsxd  rdx, eax
    mov     r9d, [rbx + rdx*4]
    movsxd  rdx, ecx
    mov     r10d, [rbx + rdx*4]
    cmp     r10d, r9d
    jle     .noc
    mov     r8d, ecx
.noc:
    movsxd  rdx, r14d
    mov     r9d, [rbx + rdx*4]
    movsxd  rdx, r8d
    mov     r10d, [rbx + rdx*4]
    cmp     r10d, r9d
    jle     .sret
    movsxd  rdx, r14d
    mov     ecx, [rbx + rdx*4]
    mov     [rbx + rdx*4], r10d
    movsxd  rdx, r8d
    mov     [rbx + rdx*4], ecx
    mov     r14d, r8d
    jmp     .sift
.sret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
