; LeetCode 1296. Divide Array in Sets of K Consecutive Numbers
; bool isPossibleDivide(int* nums, int numsSize, int k)
;
; 基数排序（两趟 16 位）+ 游程（runs）贪心：
; 升序扫描，遇到还有剩余个数的值 v，就必须从这里起 c 组 v..v+k-1。

section .bss
align 16
cnt96:  resd 65536
tmp96:  resd 100000
buf96:  resd 100000
vals96: resd 100000
cnts96: resd 100000

section .text
; rdi = src, rsi = dst, edx = n, ecx = shift
radix16:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi
    mov     r12, rsi
    mov     r13d, edx
    mov     r14d, ecx
    lea     r15, [rel cnt96]
    mov     rdi, r15
    mov     ecx, 65536
    xor     eax, eax
    rep stosd
    xor     esi, esi
.c:
    cmp     esi, r13d
    jge     .p
    mov     eax, [rbx + rsi*4]
    mov     ecx, r14d
    shr     eax, cl
    and     eax, 65535
    inc     dword [r15 + rax*4]
    inc     esi
    jmp     .c
.p:
    xor     esi, esi
    xor     edx, edx
.pp:
    cmp     esi, 65536
    jge     .d
    mov     eax, [r15 + rsi*4]
    mov     [r15 + rsi*4], edx
    add     edx, eax
    inc     esi
    jmp     .pp
.d:
    xor     esi, esi
.dd:
    cmp     esi, r13d
    jge     .r
    mov     edx, [rbx + rsi*4]
    mov     eax, edx
    mov     ecx, r14d
    shr     eax, cl
    and     eax, 65535
    mov     r8d, [r15 + rax*4]
    mov     [r12 + r8*4], edx
    inc     dword [r15 + rax*4]
    inc     esi
    jmp     .dd
.r:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

global isPossibleDivide
isPossibleDivide:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     rbx, rdi
    mov     r12d, esi                 ; n
    mov     r13d, edx                 ; k

    ; n % k != 0 => 不可能
    mov     eax, r12d
    xor     edx, edx
    div     r13d
    test    edx, edx
    jnz     .false_ret

    cmp     r13d, 1
    jne     .sort
    mov     eax, 1
    jmp     .ret

.sort:
    mov     rdi, rbx
    lea     rsi, [rel tmp96]
    mov     edx, r12d
    xor     ecx, ecx
    call    radix16
    lea     rdi, [rel tmp96]
    lea     rsi, [rel buf96]
    mov     edx, r12d
    mov     ecx, 16
    call    radix16

    ; ---- 构建 runs ----
    lea     r14, [rel vals96]
    lea     r15, [rel cnts96]
    xor     r8d, r8d                  ; 组数
    xor     esi, esi                  ; i
    lea     rbx, [rel buf96]
.run:
    cmp     esi, r12d
    jge     .gr
    mov     eax, [rbx + rsi*4]
    mov     [r14 + r8*4], eax
    xor     edx, edx
.rn:
    cmp     esi, r12d
    jge     .re
    cmp     [rbx + rsi*4], eax
    jne     .re
    inc     edx
    inc     esi
    jmp     .rn
.re:
    mov     [r15 + r8*4], edx
    inc     r8d
    jmp     .run

.gr:
    ; ---- 贪心消耗 ----
    xor     ecx, ecx                  ; i
.gl:
    cmp     ecx, r8d
    jge     .true_ret
    mov     r9d, [r15 + rcx*4]        ; c
    test    r9d, r9d
    jz      .gln
    mov     r10d, [r14 + rcx*4]       ; v
    mov     edx, 1
.gt:
    cmp     edx, r13d
    jge     .gn
    mov     esi, ecx
    add     esi, edx
    cmp     esi, r8d
    jge     .false_ret
    mov     eax, [r14 + rsi*4]
    mov     edi, r10d
    add     edi, edx
    cmp     eax, edi
    jne     .false_ret
    mov     eax, [r15 + rsi*4]
    cmp     eax, r9d
    jl      .false_ret
    sub     eax, r9d
    mov     [r15 + rsi*4], eax
    inc     edx
    jmp     .gt
.gn:
.gln:
    inc     ecx
    jmp     .gl

.true_ret:
    mov     eax, 1
    jmp     .ret
.false_ret:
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