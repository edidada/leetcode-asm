; LeetCode 1354. Construct Target Array With Multiple Sums
; bool isPossible(int* target, int targetSize)
;
; 反向模拟：每次把当前最大值还原成 max - (sum - max)，
; 用除法一次跳过多轮，避免超时。

section .bss
align 16
hp54: resq 100002

section .text
global isPossible
isPossible:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     rbx, rdi
    mov     r12d, esi
    cmp     r12d, 1
    jne     .multi
    xor     eax, eax
    cmp     dword [rbx], 1
    sete    al
    jmp     .ret

.multi:
    lea     r8, [rel hp54]
    xor     r13, r13                  ; sum
    xor     ecx, ecx
.ld:
    cmp     ecx, r12d
    jge     .ldd
    movsxd  rax, dword [rbx + rcx*4]
    mov     [r8 + rcx*8], rax
    add     r13, rax
    inc     ecx
    jmp     .ld
.ldd:
    ; 建大顶堆
    mov     r14d, r12d
    shr     r14d, 1
.bh:
    test    r14d, r14d
    jz      .bhd
    dec     r14d
    mov     r15, [r8 + r14*8]
    mov     edx, r14d
.su:
    lea     esi, [rdx + rdx]
    inc     esi
    cmp     esi, r12d
    jge     .sud
    mov     edi, esi
    inc     edi
    cmp     edi, r12d
    jge     .suc
    mov     rax, [r8 + rdi*8]
    cmp     rax, [r8 + rsi*8]
    jle     .suc
    mov     esi, edi
.suc:
    cmp     [r8 + rsi*8], r15
    jle     .sud
    mov     rax, [r8 + rsi*8]
    mov     [r8 + rdx*8], rax
    mov     edx, esi
    jmp     .su
.sud:
    mov     [r8 + rdx*8], r15
    jmp     .bh
.bhd:
.loop:
    mov     r15, [r8]                 ; max
    cmp     r15, 1
    jle     .yes
    mov     r9, r13
    sub     r9, r15                   ; rest
    test    r9, r9
    jle     .no
    cmp     r15, r9
    jle     .no
    ; k = (max-1)/rest
    mov     rax, r15
    dec     rax
    xor     edx, edx
    div     r9
    imul    rax, r9
    sub     r13, rax
    sub     r15, rax                  ; 新的 max
    ; 替换堆顶并下沉
    mov     [r8], r15
    xor     edx, edx
.sd:
    lea     esi, [rdx + rdx]
    inc     esi
    cmp     esi, r12d
    jge     .sdd
    mov     edi, esi
    inc     edi
    cmp     edi, r12d
    jge     .sdc
    mov     rax, [r8 + rdi*8]
    cmp     rax, [r8 + rsi*8]
    jle     .sdc
    mov     esi, edi
.sdc:
    cmp     [r8 + rsi*8], r15
    jle     .sdd
    mov     rax, [r8 + rsi*8]
    mov     [r8 + rdx*8], rax
    mov     edx, esi
    jmp     .sd
.sdd:
    mov     [r8 + rdx*8], r15
    jmp     .loop
.yes:
    mov     eax, 1
    jmp     .ret
.no:
    xor     eax, eax
.ret:
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits