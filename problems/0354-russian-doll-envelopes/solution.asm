; 354. Russian Doll Envelopes -- 宽升序、等宽高降序 + LIS(O(n log n))
default rel
extern qsort
section .text

cmp354:
    mov     rax, [rdi]
    mov     rdx, [rsi]
    mov     ecx, [rax]
    mov     r8d, [rdx]
    cmp     ecx, r8d
    jne     .w
    mov     ecx, [rax + 4]
    mov     r8d, [rdx + 4]
    cmp     ecx, r8d
    jle     .one
    mov     eax, -1
    ret
.one:
    mov     eax, 1
    ret
.w:
    jl      .less
    mov     eax, 1
    ret
.less:
    mov     eax, -1
    ret

global maxEnvelopes
maxEnvelopes:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    movsxd  r13, esi
    test    r13, r13
    jz      .zero

    mov     rdi, r12
    mov     rsi, r13
    mov     edx, 8
    lea     rcx, [rel cmp354]
    call    qsort wrt ..plt

    lea     r14, [rel tails354]
    xor     r15d, r15d
    xor     ebx, ebx
.loop:
    cmp     rbx, r13
    jge     .done
    mov     rax, [r12 + rbx*8]
    mov     r8d, [rax + 4]
    xor     ecx, ecx
    mov     edx, r15d
.bin:
    cmp     ecx, edx
    jge     .found
    lea     eax, [rcx + rdx]
    shr     eax, 1
    movsxd  r9, eax
    cmp     dword [r14 + r9*4], r8d
    jl      .lo
    mov     edx, eax
    jmp     .bin
.lo:
    lea     ecx, [rax + 1]
    jmp     .bin
.found:
    movsxd  r9, ecx
    mov     [r14 + r9*4], r8d
    cmp     ecx, r15d
    jl      .next
    inc     r15d
.next:
    inc     rbx
    jmp     .loop
.done:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret
.zero:
    xor     eax, eax
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .bss
align 4
tails354: resd 100005