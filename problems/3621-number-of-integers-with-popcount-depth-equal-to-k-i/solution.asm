; LeetCode 3621. Number of Integers With Popcount-Depth Equal to K I
; long long popcountDepth(long long n, int k)
; 定义 depth(1)=0，depth(x)=1+depth(popcount(x)) (x>1)。
; 对 x>1，depth 只取决于 popcount(x)，而 popcount(x) <= 63。
; 因此枚举 c = 1..63，若 1+depth(c)==k，就把 [1,n] 中 popcount 恰好为 c
; 的整数个数累加。个数用组合数 C[bit][need] 按二进制位统计。
;
; System V AMD64 ABI: rdi = n, esi = k

default rel

section .bss
align 8
binom:  resq 4096

section .text
; edi = c，返回 eax = depth(c)
depth_of:
    mov     eax, edi
    xor     edx, edx
    cmp     eax, 1
    jle     .done
.loop:
    xor     ecx, ecx
    mov     esi, eax
.pc:
    test    esi, esi
    jz      .pc_done
    mov     r8d, esi
    and     r8d, 1
    add     ecx, r8d
    shr     esi, 1
    jmp     .pc
.pc_done:
    mov     eax, ecx
    inc     edx
    cmp     eax, 1
    jg      .loop
.done:
    mov     eax, edx
    ret

; rdi = n，esi = c，返回 rax = [1,n] 中 popcount 恰为 c 的个数
count_le:
    mov     r9, rdi
    mov     r10d, esi
    xor     r11, r11                ; 计数
    xor     r8d, r8d                ; 已用 1 的个数
    mov     ecx, 62
.bit:
    test    ecx, ecx
    js      .finish
    bt      r9, rcx
    jnc     .next_bit
    mov     edx, r10d
    sub     edx, r8d
    js      .finish
    cmp     edx, ecx
    jg      .no_contrib
    mov     eax, ecx
    imul    eax, 64
    add     eax, edx
    movsxd  rax, eax
    add     r11, [r14 + rax*8]
.no_contrib:
    inc     r8d
    cmp     r8d, r10d
    jg      .finish
.next_bit:
    dec     ecx
    jmp     .bit
.finish:
    cmp     r8d, r10d
    jne     .ret
    inc     r11
.ret:
    mov     rax, r11
    ret

global popcountDepth
popcountDepth:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; n
    mov     r13d, esi               ; k
    lea     r14, [rel binom]

    ; 组合数表
    xor     ecx, ecx
.fill_i:
    cmp     ecx, 64
    jge     .filled
    mov     eax, ecx
    imul    eax, 64
    movsxd  r8, eax
    mov     qword [r14 + r8*8], 1   ; C[i][0] = 1

    mov     eax, ecx
    imul    eax, 64
    add     eax, ecx
    movsxd  r9, eax
    mov     qword [r14 + r9*8], 1   ; C[i][i] = 1

    mov     edx, 1
.inner:
    cmp     edx, ecx
    jge     .next_i
    mov     eax, ecx
    dec     eax
    imul    eax, 64
    movsxd  r8, eax
    lea     r10, [r14 + r8*8]
    mov     eax, edx
    dec     eax
    movsxd  rax, eax
    mov     r11, [r10 + rax*8]      ; C[i-1][j-1]
    mov     rax, [r10 + rdx*8]      ; C[i-1][j]
    add     r11, rax

    mov     eax, ecx
    imul    eax, 64
    movsxd  r9, eax
    lea     r10, [r14 + r9*8]
    mov     [r10 + rdx*8], r11
    inc     edx
    jmp     .inner
.next_i:
    inc     ecx
    jmp     .fill_i
.filled:

    test    r13d, r13d
    jnz     .nonzero
    ; k == 0：只有 x = 1
    mov     eax, 1
    cmp     r12, 1
    jge     .ret
    xor     eax, eax
    jmp     .ret

.nonzero:
    xor     r15, r15                ; 答案
    mov     ebp, 1                  ; c
.c_loop:
    cmp     ebp, 63
    jg      .c_done
    mov     edi, ebp
    call    depth_of
    mov     edx, r13d
    dec     edx
    cmp     eax, edx
    jne     .c_next

    mov     rdi, r12
    mov     esi, ebp
    call    count_le
    add     r15, rax
.c_next:
    inc     ebp
    jmp     .c_loop
.c_done:
    ; x = 1 在 c = 1 中被统计，但它的 depth 为 0
    cmp     r13d, 1
    jne     .fin
    cmp     r12, 1
    jl      .fin
    dec     r15
.fin:
    mov     rax, r15

.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
