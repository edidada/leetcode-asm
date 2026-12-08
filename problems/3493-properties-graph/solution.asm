; LeetCode 3493. Properties Graph
; int numberOfComponents(int **properties, int propertiesSize,
;                        int *propertiesColSize, int k)
; 每行的不同属性排序后做双指针求交集大小，交集 >= k 则并查集合并。
;
; System V AMD64 ABI:
;   rdi = properties, esi = propertiesSize, rdx = propertiesColSize, ecx = k

default rel

section .bss
align 4
pg_sorted:
    resd 10000
pg_parent:
    resd 100
pg_rank:
    resd 100

section .text
global numberOfComponents
numberOfComponents:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12, rdi                ; properties
    mov     r13d, esi               ; n
    mov     r14, rdx                ; colSize
    mov     r15d, ecx               ; k
    lea     rbx, [rel pg_sorted]

    ; 复制并排序每一行
    xor     ebp, ebp
.sort_rows:
    cmp     ebp, r13d
    jge     .rows_done
    mov     rax, [r12 + rbp*8]      ; row 指针
    movsxd  rcx, ebp
    imul    rcx, 100
    lea     r8, [rbx + rcx*4]       ; dest = sorted + i*100
    mov     r9d, [r14 + rbp*4]      ; m

    xor     edx, edx
.copy_row:
    cmp     edx, r9d
    jge     .copy_done
    mov     ecx, [rax + rdx*4]
    mov     [r8 + rdx*4], ecx
    inc     edx
    jmp     .copy_row
.copy_done:
    mov     edx, 1
.ins_outer:
    cmp     edx, r9d
    jge     .row_sorted
    mov     ecx, [r8 + rdx*4]       ; key
    mov     esi, edx
    dec     esi
.ins_inner:
    cmp     esi, 0
    jl      .ins_place
    mov     eax, [r8 + rsi*4]
    cmp     eax, ecx
    jle     .ins_place
    mov     [r8 + rsi*4 + 4], eax
    dec     esi
    jmp     .ins_inner
.ins_place:
    lea     eax, [rsi + 1]
    movsxd  rax, eax
    mov     [r8 + rax*4], ecx
    inc     edx
    jmp     .ins_outer
.row_sorted:
    inc     ebp
    jmp     .sort_rows
.rows_done:

    ; 并查集初始化
    lea     r10, [rel pg_parent]
    lea     r11, [rel pg_rank]
    xor     ecx, ecx
.dsu_init:
    cmp     ecx, r13d
    jge     .pairs
    mov     [r10 + rcx*4], ecx
    mov     dword [r11 + rcx*4], 0
    inc     ecx
    jmp     .dsu_init

.pairs:
    xor     ebp, ebp                ; i
.outer_i:
    cmp     ebp, r13d
    jge     .count
    lea     edi, [rbp + 1]          ; j

.inner_j:
    cmp     edi, r13d
    jge     .next_i
    mov     [rsp], edi              ; 保存 j

    movsxd  rax, ebp
    imul    rax, 100
    lea     r8, [rbx + rax*4]       ; sorted[i]
    movsxd  rcx, edi
    imul    rcx, 100
    lea     r9, [rbx + rcx*4]       ; sorted[j]
    mov     esi, [r14 + rbp*4]      ; lenA
    mov     edx, [r14 + rdi*4]      ; lenB

    xor     eax, eax                ; p
    xor     ecx, ecx                ; q
    xor     edi, edi                ; 交集大小

.intersect:
    cmp     eax, esi
    jge     .inter_done
    cmp     ecx, edx
    jge     .inter_done
    mov     r10d, [r8 + rax*4]
    mov     r11d, [r9 + rcx*4]
    cmp     r10d, r11d
    jl      .adv_p
    jg      .adv_q

    inc     edi                     ; 找到一个公共不同值
    mov     r11d, r10d
.skip_a:
    cmp     eax, esi
    jge     .skip_b
    cmp     dword [r8 + rax*4], r11d
    jne     .skip_b
    inc     eax
    jmp     .skip_a
.skip_b:
    cmp     ecx, edx
    jge     .inter_check
    cmp     dword [r9 + rcx*4], r11d
    jne     .inter_check
    inc     ecx
    jmp     .skip_b
.inter_check:
    cmp     edi, r15d
    jge     .inter_done
    jmp     .intersect

.adv_p:
    inc     eax
    jmp     .intersect
.adv_q:
    inc     ecx
    jmp     .intersect

.inter_done:
    cmp     edi, r15d
    jl      .next_j

    ; union(i, j)
    lea     r10, [rel pg_parent]
    lea     r11, [rel pg_rank]
    mov     eax, ebp
.find_i:
    mov     ecx, [r10 + rax*4]
    cmp     ecx, eax
    je      .find_i_done
    mov     edx, [r10 + rcx*4]
    mov     [r10 + rax*4], edx
    mov     eax, ecx
    jmp     .find_i
.find_i_done:
    mov     esi, eax                ; root i
    mov     eax, [rsp]
.find_j:
    mov     ecx, [r10 + rax*4]
    cmp     ecx, eax
    je      .find_j_done
    mov     edx, [r10 + rcx*4]
    mov     [r10 + rax*4], edx
    mov     eax, ecx
    jmp     .find_j
.find_j_done:
    cmp     esi, eax
    je      .next_j
    mov     ecx, [r11 + rsi*4]
    mov     edx, [r11 + rax*4]
    cmp     ecx, edx
    jl      .attach_i
    mov     [r10 + rax*4], esi
    je      .inc_rank
    jmp     .next_j
.attach_i:
    mov     [r10 + rsi*4], eax
    jmp     .next_j
.inc_rank:
    inc     ecx
    mov     [r11 + rsi*4], ecx

.next_j:
    mov     edi, [rsp]
    inc     edi
    jmp     .inner_j
.next_i:
    inc     ebp
    jmp     .outer_i

.count:
    lea     r10, [rel pg_parent]
    xor     edi, edi
    xor     ebp, ebp
.count_loop:
    cmp     ebp, r13d
    jge     .ret
    cmp     dword [r10 + rbp*4], ebp
    jne     .count_next
    inc     edi
.count_next:
    inc     ebp
    jmp     .count_loop
.ret:
    mov     eax, edi
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
