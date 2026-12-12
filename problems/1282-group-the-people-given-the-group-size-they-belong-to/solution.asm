; LeetCode 1282. Group the People Given the Group Size They Belong To
; int **groupThePeople(int *groupSizes, int groupSizesSize, int *returnSize)
; 按组大小 s 从 1 到 n 枚举，把大小为 s 的人按顺序每 s 个切分成一组。
;
; System V AMD64 ABI: rdi = groupSizes, esi = n, rdx = returnSize

default rel

section .bss
align 8
gp_data:    resd 5000
gp_cols:    resd 1000
gp_ptrs:    resq 1000

section .text
global groupThePeople
groupThePeople:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; groupSizes
    mov     r13d, esi               ; n
    mov     r14, rdx                ; returnSize
    lea     rbp, [rel gp_data]
    lea     rbx, [rel gp_cols]
    lea     r15, [rel gp_ptrs]

    xor     r8d, r8d                ; 组数
    xor     r9d, r9d                ; 数据写入位置
    xor     r10d, r10d              ; 当前组的已填个数
    mov     ecx, 1                  ; 组大小 s

.sizeloop:
    cmp     ecx, r13d
    jg      .done
    xor     edx, edx                ; 人的下标
.scan:
    cmp     edx, r13d
    jge     .nextsize
    movsxd  rax, edx
    cmp     [r12 + rax*4], ecx
    jne     .scannext
    ; 追加到当前组
    movsxd  rax, r9d
    mov     [rbp + rax*4], edx
    inc     r9d
    inc     r10d
    cmp     r10d, ecx
    jne     .scannext
    ; 当前组已满
    movsxd  rax, r8d
    mov     esi, r9d
    sub     esi, ecx
    movsxd  rsi, esi
    lea     r11, [rbp + rsi*4]
    mov     [r15 + rax*8], r11
    mov     [rbx + rax*4], ecx
    inc     r8d
    xor     r10d, r10d
.scannext:
    inc     edx
    jmp     .scan
.nextsize:
    inc     ecx
    jmp     .sizeloop

.done:
    mov     [r14], r8d
    mov     rax, r15
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits