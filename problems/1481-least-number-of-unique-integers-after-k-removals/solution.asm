; LeetCode 1481. Least Number of Unique Integers after K Removals
; int findLeastNumOfUniqueInts(int *arr, int arrSize, int k)
; 先排序统计每个值的出现次数，再按次数升序"整组删除"，剩下的不同值个数最少。
;
; System V AMD64 ABI: rdi = arr, esi = n, edx = k

default rel

extern qsort

section .bss
align 8
lu_cnt: resd 100005

section .text
global findLeastNumOfUniqueInts
findLeastNumOfUniqueInts:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; arr
    mov     r13d, esi               ; n
    mov     r14d, edx               ; k

    ; 排序
    mov     rdi, r12
    movsxd  rsi, r13d
    mov     edx, 4
    lea     rcx, [rel cmp_int_asc]
    call    qsort wrt ..plt

    ; 统计连续相同值形成频率数组
    lea     r15, [rel lu_cnt]
    xor     ebx, ebx                ; 不同值个数
    xor     ecx, ecx                ; i
.count:
    cmp     ecx, r13d
    jge     .sortuniq
    mov     r8d, [r12 + rcx*4]      ; 当前值
    mov     edx, ecx                ; j
.run:
    cmp     edx, r13d
    jge     .runend
    movsxd  rax, edx
    cmp     [r12 + rax*4], r8d
    jne     .runend
    inc     edx
    jmp     .run
.runend:
    movsxd  rax, ebx
    mov     eax, edx
    sub     eax, ecx
    mov     [r15 + rbx*4], eax
    inc     ebx
    mov     ecx, edx
    jmp     .count

.sortuniq:
    mov     rdi, r15
    movsxd  rsi, ebx
    mov     edx, 4
    lea     rcx, [rel cmp_int_asc]
    call    qsort wrt ..plt

    xor     ecx, ecx
    mov     ebp, ebx                ; 剩余不同值个数
.remove:
    cmp     ecx, ebx
    jge     .done
    movsxd  rax, ecx
    mov     r8d, [r15 + rax*4]      ; 该值的频率
    cmp     r14d, r8d
    jl      .done
    sub     r14d, r8d
    dec     ebp
    inc     ecx
    jmp     .remove
.done:
    mov     eax, ebp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; int cmp_int_asc(const int *a, const int *b)
cmp_int_asc:
    mov     eax, [rdi]
    mov     edx, [rsi]
    cmp     eax, edx
    jl      .less
    jg      .greater
    xor     eax, eax
    ret
.less:
    mov     eax, -1
    ret
.greater:
    mov     eax, 1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits