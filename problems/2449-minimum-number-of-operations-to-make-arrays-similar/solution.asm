; LeetCode 2449. Minimum Number of Operations to Make Arrays Similar
; long long makeSimilar(int* nums, int numsSize, int* target, int targetSize)
;
; 每次操作是数组内一个元素 +2、另一个 -2，奇偶性不变。
; 因此把两数组分别按奇偶分成两组，各自排序后逐位配对，
; 答案 = 所有正差值之和 / 2。

section .bss
oa: resd 50005
ea: resd 50005
ob: resd 50005
eb: resd 50005

section .text
global makeSimilar
makeSimilar:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi                ; nums
    mov     r12, rdx                ; target
    mov     r13d, esi               ; n
    xor     r14d, r14d              ; odd 数量
    xor     r15d, r15d              ; even 数量
    xor     ecx, ecx
.sp:
    cmp     ecx, r13d
    jge     .spd
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    mov     r8d, [r12 + rax*4]
    test    edx, 1
    jz      .pe
    lea     rdi, [rel oa]
    lea     rsi, [rel ob]
    movsxd  rax, r14d
    mov     [rdi + rax*4], edx
    mov     [rsi + rax*4], r8d
    inc     r14d
    jmp     .nx
.pe:
    lea     rdi, [rel ea]
    lea     rsi, [rel eb]
    movsxd  rax, r15d
    mov     [rdi + rax*4], edx
    mov     [rsi + rax*4], r8d
    inc     r15d
.nx:
    inc     ecx
    jmp     .sp
.spd:
    lea     rdi, [rel oa]
    mov     esi, r14d
    call    sort_i32
    lea     rdi, [rel ob]
    mov     esi, r14d
    call    sort_i32
    lea     rdi, [rel ea]
    mov     esi, r15d
    call    sort_i32
    lea     rdi, [rel eb]
    mov     esi, r15d
    call    sort_i32
    xor     eax, eax                ; ans
    lea     rdi, [rel oa]
    lea     rsi, [rel ob]
    xor     ecx, ecx
.so:
    cmp     ecx, r14d
    jge     .sod
    movsxd  rdx, ecx
    mov     r8d, [rsi + rdx*4]
    sub     r8d, [rdi + rdx*4]
    jle     .so1
    sar     r8d, 1
    movsxd  r8, r8d
    add     rax, r8
.so1:
    inc     ecx
    jmp     .so
.sod:
    lea     rdi, [rel ea]
    lea     rsi, [rel eb]
    xor     ecx, ecx
.se:
    cmp     ecx, r15d
    jge     .sed
    movsxd  rdx, ecx
    mov     r8d, [rsi + rdx*4]
    sub     r8d, [rdi + rdx*4]
    jle     .se1
    sar     r8d, 1
    movsxd  r8, r8d
    add     rax, r8
.se1:
    inc     ecx
    jmp     .se
.sed:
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
