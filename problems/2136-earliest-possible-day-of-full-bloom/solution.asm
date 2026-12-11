; LeetCode 2136. Earliest Possible Day of Full Bloom
; int earliestFullBloom(int* plantTime, int plantTimeSize, int* growTime, int growTimeSize)
;
; 生长时间长的先种。growTime 取值范围小，用计数桶按 growTime 分组累加 plantTime，
; 从大到小遍历桶：acc += 该组种植总时长，答案取 max(acc + growTime)。

section .bss
bsum36: resq 100005

section .text
global earliestFullBloom
earliestFullBloom:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    push    rbp
    mov     rbx, rdi                 ; plantTime
    mov     r12, rdx                 ; growTime
    mov     r13d, esi                ; n
    lea     rdi, [rel bsum36]
    xor     ecx, ecx
.zb:
    cmp     ecx, 100005
    jge     .zbd
    movsxd  rax, ecx
    mov     qword [rdi + rax*8], 0
    inc     ecx
    jmp     .zb
.zbd:
    xor     ecx, ecx
.acc:
    cmp     ecx, r13d
    jge     .accd
    movsxd  rax, ecx
    movsxd  rdx, dword [r12 + rax*4]     ; growTime[i]
    movsxd  r9, dword [rbx + rax*4]      ; plantTime[i]
    lea     rdi, [rel bsum36]
    add     [rdi + rdx*8], r9
    inc     ecx
    jmp     .acc
.accd:
    xor     r14, r14                 ; acc
    xor     r15, r15                 ; ans
    mov     ebp, 100004
.scan:
    cmp     ebp, 0
    jl      .done
    lea     rdi, [rel bsum36]
    movsxd  rax, ebp
    mov     r8, [rdi + rax*8]
    test    r8, r8
    jz      .nx
    add     r14, r8
    mov     r10, r14
    movsxd  r11, ebp
    add     r10, r11
    cmp     r10, r15
    jle     .nx
    mov     r15, r10
.nx:
    dec     ebp
    jmp     .scan
.done:
    mov     rax, r15
    pop     rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
