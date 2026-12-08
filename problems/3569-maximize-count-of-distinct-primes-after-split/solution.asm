; LeetCode 3569. Maximize Count of Distinct Primes After Split
; int *maximumCount(int *nums, int numsSize, int **queries, int queriesSize,
;                   int *queriesColSize, int *returnSize)
;
; 对每个质数 p，记录它出现的最左位置 first 和最右位置 last。
; 在切分点 k 处，p 对答案的贡献为：
;   1（总在某一侧出现）+ 1（若 first < k <= last，两侧各出现一次）。
; 因此答案 = 当前不同质数个数 + 所有区间 [first+1, last] 在 k 上的最大重叠数。
; 用带懒标记的线段树维护区间加与全局最大值；用分块计数快速找到删除后的
; 新 first / last。查询逐个在线处理，结果写入静态数组。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = queries,
;                     ecx = queriesSize, r8 = queriesColSize, r9 = returnSize

default rel

%define TP_MAXP 9600
%define TP_NB   256

section .bss
align 4
tp_sieve:
    resb 100001
tp_id:
    resd 100001
tp_counts:
    resw TP_MAXP * TP_NB
tp_total:
    resd TP_MAXP
tp_first:
    resd TP_MAXP
tp_last:
    resd TP_MAXP
tp_smax:
    resd 200020
tp_slazy:
    resd 200020
tp_out:
    resd 50005
tp_numsptr:
    resq 1
tp_qptr:
    resq 1
tp_retsize:
    resq 1
tp_n:
    resd 1
tp_nb:
    resd 1
tp_idcount:
    resd 1
tp_distinct:
    resd 1
tp_qsize:
    resd 1

section .text

; 在区间 [ql, qr] 上加 v，线段树维护全局最大值。
; edi = node, esi = nl, edx = nr, ecx = ql, r8d = qr, r9d = v
tp_seg_add:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     ebx, edi
    mov     r12d, esi
    mov     r13d, edx
    mov     r14d, ecx
    mov     r15d, r8d
    mov     ebp, r9d

    cmp     r14d, r12d
    jg      .split
    cmp     r13d, r15d
    jle     .full

.split:
    mov     eax, r12d
    add     eax, r13d
    sar     eax, 1
    mov     dword [rsp], eax

    cmp     r14d, eax
    jg      .no_left
    mov     edi, ebx
    add     edi, edi
    mov     esi, r12d
    mov     edx, dword [rsp]
    mov     ecx, r14d
    mov     r8d, r15d
    mov     r9d, ebp
    call    tp_seg_add

.no_left:
    mov     eax, dword [rsp]
    cmp     r15d, eax
    jle     .no_right
    mov     edi, ebx
    add     edi, edi
    inc     edi
    mov     esi, dword [rsp]
    inc     esi
    mov     edx, r13d
    mov     ecx, r14d
    mov     r8d, r15d
    mov     r9d, ebp
    call    tp_seg_add

.no_right:
    lea     r10, [rel tp_smax]
    lea     r11, [rel tp_slazy]
    mov     ecx, dword [r11 + rbx*4]
    mov     edx, dword [r10 + rbx*8]
    mov     esi, dword [r10 + rbx*8 + 4]
    cmp     edx, esi
    jge     .keep
    mov     edx, esi
.keep:
    add     edx, ecx
    mov     dword [r10 + rbx*4], edx
    jmp     .ret

.full:
    lea     r10, [rel tp_smax]
    lea     r11, [rel tp_slazy]
    add     dword [r10 + rdi*4], r9d
    add     dword [r11 + rdi*4], r9d

.ret:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

; 返回 edi 号质数当前最左出现位置；不存在返回 -1。
tp_find_first:
    mov     r8, qword [rel tp_numsptr]
    mov     r9d, dword [rel tp_n]
    lea     r10, [rel tp_id]
    lea     r11, [rel tp_counts]
    xor     ecx, ecx
.loop_b:
    cmp     ecx, dword [rel tp_nb]
    jge     .none
    mov     eax, edi
    shl     eax, 8
    add     eax, ecx
    movzx   edx, word [r11 + rax*2]
    test    edx, edx
    jz      .next_b
    mov     eax, ecx
    shl     eax, 8
    mov     edx, eax
    add     edx, 256
    cmp     edx, r9d
    jle     .scan
    mov     edx, r9d
.scan:
    cmp     eax, edx
    jge     .next_b
    mov     esi, dword [r8 + rax*4]
    mov     esi, dword [r10 + rsi*4]
    cmp     esi, edi
    je      .found
    inc     eax
    jmp     .scan
.next_b:
    inc     ecx
    jmp     .loop_b
.found:
    ret
.none:
    mov     eax, -1
    ret

; 返回 edi 号质数当前最右出现位置；不存在返回 -1。
tp_find_last:
    mov     r8, qword [rel tp_numsptr]
    mov     r9d, dword [rel tp_n]
    lea     r10, [rel tp_id]
    lea     r11, [rel tp_counts]
    mov     ecx, dword [rel tp_nb]
    dec     ecx
.loop_b:
    test    ecx, ecx
    js      .none
    mov     eax, edi
    shl     eax, 8
    add     eax, ecx
    movzx   edx, word [r11 + rax*2]
    test    edx, edx
    jz      .prev_b
    mov     eax, ecx
    shl     eax, 8
    mov     edx, eax
    add     edx, 256
    cmp     edx, r9d
    jle     .scan
    mov     edx, r9d
.scan:
    dec     edx
    cmp     edx, eax
    jl      .prev_b
    mov     esi, dword [r8 + rdx*4]
    mov     esi, dword [r10 + rsi*4]
    cmp     esi, edi
    je      .found
    jmp     .scan
.prev_b:
    dec     ecx
    jmp     .loop_b
.found:
    mov     eax, edx
    ret
.none:
    mov     eax, -1
    ret

global maximumCount
maximumCount:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16

    mov     r12, rdi                 ; nums
    mov     r13d, esi                ; n
    mov     r14, rdx                 ; queries
    mov     r15d, ecx                ; queriesSize
    mov     qword [rel tp_retsize], r9
    mov     qword [rel tp_numsptr], r12
    mov     dword [rel tp_n], r13d
    mov     qword [rel tp_qptr], r14
    mov     dword [rel tp_qsize], r15d

    ; 筛法求 1e5 以内的质数，并给每个质数一个紧凑编号
    lea     r8, [rel tp_sieve]
    xor     ecx, ecx
.set_one:
    mov     byte [r8 + rcx], 1
    inc     ecx
    cmp     ecx, 100001
    jl      .set_one
    mov     byte [r8], 0
    mov     byte [r8 + 1], 0

    mov     ecx, 2
.sieve_outer:
    cmp     ecx, 317
    jge     .assign
    cmp     byte [r8 + rcx], 0
    je      .sieve_next
    mov     eax, ecx
    imul    eax, ecx
.mark:
    cmp     eax, 100000
    jg      .sieve_next
    mov     byte [r8 + rax], 0
    add     eax, ecx
    jmp     .mark
.sieve_next:
    inc     ecx
    jmp     .sieve_outer

.assign:
    lea     r9, [rel tp_id]
    xor     r10d, r10d
    xor     ecx, ecx
.assign_loop:
    cmp     ecx, 100001
    jge     .assign_done
    cmp     byte [r8 + rcx], 0
    je      .not_prime
    mov     dword [r9 + rcx*4], r10d
    inc     r10d
    jmp     .assign_next
.not_prime:
    mov     dword [r9 + rcx*4], -1
.assign_next:
    inc     ecx
    jmp     .assign_loop
.assign_done:
    mov     dword [rel tp_idcount], r10d

    mov     eax, r13d
    add     eax, 255
    shr     eax, 8
    mov     dword [rel tp_nb], eax

    ; 清空每个质数的统计
    lea     r8, [rel tp_total]
    lea     r9, [rel tp_first]
    lea     r10, [rel tp_last]
    lea     r11, [rel tp_counts]
    xor     ecx, ecx
.clear_pid:
    cmp     ecx, dword [rel tp_idcount]
    jge     .clear_done
    mov     dword [r8 + rcx*4], 0
    mov     eax, dword [rel tp_n]
    mov     dword [r9 + rcx*4], eax
    mov     dword [r10 + rcx*4], -1
    mov     edx, ecx
    shl     edx, 8
    xor     eax, eax
.clear_cnt:
    cmp     eax, dword [rel tp_nb]
    jge     .next_pid
    mov     esi, edx
    add     esi, eax
    mov     word [r11 + rsi*2], 0
    inc     eax
    jmp     .clear_cnt
.next_pid:
    inc     ecx
    jmp     .clear_pid
.clear_done:

    ; 统计初始数组
    lea     rbx, [rel tp_id]
    xor     ecx, ecx
.init_nums:
    cmp     ecx, r13d
    jge     .init_nums_done
    mov     eax, dword [r12 + rcx*4]
    mov     edx, dword [rbx + rax*4]
    test    edx, edx
    js      .init_next
    inc     dword [r8 + rdx*4]
    cmp     ecx, dword [r9 + rdx*4]
    jge     .no_first
    mov     dword [r9 + rdx*4], ecx
.no_first:
    cmp     ecx, dword [r10 + rdx*4]
    jle     .no_last
    mov     dword [r10 + rdx*4], ecx
.no_last:
    mov     eax, ecx
    shr     eax, 8
    mov     esi, edx
    shl     esi, 8
    add     esi, eax
    inc     word [r11 + rsi*2]
.init_next:
    inc     ecx
    jmp     .init_nums
.init_nums_done:

    xor     eax, eax
    xor     ecx, ecx
.count_distinct:
    cmp     ecx, dword [rel tp_idcount]
    jge     .distinct_done
    cmp     dword [r8 + rcx*4], 0
    je      .distinct_next
    inc     eax
.distinct_next:
    inc     ecx
    jmp     .count_distinct
.distinct_done:
    mov     dword [rel tp_distinct], eax

    ; 清空线段树
    lea     r8, [rel tp_smax]
    lea     r9, [rel tp_slazy]
    xor     ecx, ecx
    mov     edx, r13d
    shl     edx, 2
.clear_seg:
    cmp     ecx, edx
    jge     .clear_seg_done
    mov     dword [r8 + rcx*4], 0
    mov     dword [r9 + rcx*4], 0
    inc     ecx
    jmp     .clear_seg
.clear_seg_done:

    ; 初始化所有质数对应的区间
    xor     ebx, ebx
.init_interval:
    cmp     ebx, dword [rel tp_idcount]
    jge     .init_interval_done
    lea     r8, [rel tp_total]
    cmp     dword [r8 + rbx*4], 0
    je      .init_interval_next
    lea     r9, [rel tp_first]
    mov     ecx, dword [r9 + rbx*4]
    lea     r10, [rel tp_last]
    mov     edx, dword [r10 + rbx*4]
    cmp     ecx, edx
    jge     .init_interval_next
    mov     r8d, edx
    inc     ecx
    mov     edi, 1
    mov     esi, 1
    mov     edx, dword [rel tp_n]
    dec     edx
    mov     r9d, 1
    call    tp_seg_add
.init_interval_next:
    inc     ebx
    jmp     .init_interval

.init_interval_done:

    ; 逐个处理查询
    xor     ebx, ebx
.query_loop:
    cmp     ebx, r15d
    jge     .query_done
    mov     rax, qword [r14 + rbx*8]
    mov     ecx, dword [rax]
    mov     edx, dword [rax + 4]
    mov     eax, dword [r12 + rcx*4]
    mov     dword [r12 + rcx*4], edx

    lea     r8, [rel tp_id]
    mov     esi, dword [r8 + rax*4]  ; old id
    mov     edi, dword [r8 + rdx*4]  ; new id
    cmp     esi, edi
    je      .query_store

    mov     dword [rsp], esi
    mov     dword [rsp + 4], edi
    mov     dword [rsp + 8], ecx

    ; 从旧质数中删除 idx
    mov     esi, dword [rsp]
    test    esi, esi
    js      .add_new

    lea     r8, [rel tp_first]
    lea     r9, [rel tp_last]
    mov     eax, dword [r8 + rsi*4]
    mov     edx, dword [r9 + rsi*4]
    cmp     eax, edx
    jge     .rm_no_interval
    mov     ecx, eax
    inc     ecx
    mov     r8d, edx
    mov     edi, 1
    mov     esi, 1
    mov     edx, dword [rel tp_n]
    dec     edx
    mov     r9d, -1
    call    tp_seg_add

.rm_no_interval:
    mov     r11d, dword [rsp]
    mov     eax, dword [rsp + 8]
    mov     edx, eax
    shr     edx, 8
    mov     esi, r11d
    shl     esi, 8
    add     esi, edx
    lea     r10, [rel tp_counts]
    dec     word [r10 + rsi*2]
    lea     r8, [rel tp_total]
    dec     dword [r8 + r11*4]
    cmp     dword [r8 + r11*4], 0
    jne     .rm_still_present

    lea     r9, [rel tp_first]
    mov     eax, dword [rel tp_n]
    mov     dword [r9 + r11*4], eax
    lea     r9, [rel tp_last]
    mov     dword [r9 + r11*4], -1
    dec     dword [rel tp_distinct]
    jmp     .add_new

.rm_still_present:
    lea     r9, [rel tp_first]
    mov     eax, dword [r9 + r11*4]
    cmp     eax, dword [rsp + 8]
    jne     .rm_check_last
    mov     edi, r11d
    call    tp_find_first
    mov     r11d, dword [rsp]
    lea     r9, [rel tp_first]
    mov     dword [r9 + r11*4], eax

.rm_check_last:
    lea     r10, [rel tp_last]
    mov     eax, dword [r10 + r11*4]
    cmp     eax, dword [rsp + 8]
    jne     .rm_readd
    mov     edi, r11d
    call    tp_find_last
    mov     r11d, dword [rsp]
    lea     r10, [rel tp_last]
    mov     dword [r10 + r11*4], eax

.rm_readd:
    lea     r8, [rel tp_first]
    lea     r9, [rel tp_last]
    mov     eax, dword [r8 + r11*4]
    mov     edx, dword [r9 + r11*4]
    cmp     eax, edx
    jge     .add_new
    mov     ecx, eax
    inc     ecx
    mov     r8d, edx
    mov     edi, 1
    mov     esi, 1
    mov     edx, dword [rel tp_n]
    dec     edx
    mov     r9d, 1
    call    tp_seg_add

.add_new:
    mov     r11d, dword [rsp + 4]
    test    r11d, r11d
    js      .query_store

    lea     r8, [rel tp_total]
    cmp     dword [r8 + r11*4], 0
    je      .new_no_old_interval
    lea     r9, [rel tp_first]
    lea     r10, [rel tp_last]
    mov     eax, dword [r9 + r11*4]
    mov     edx, dword [r10 + r11*4]
    cmp     eax, edx
    jge     .new_no_old_interval
    mov     ecx, eax
    inc     ecx
    mov     r8d, edx
    mov     edi, 1
    mov     esi, 1
    mov     edx, dword [rel tp_n]
    dec     edx
    mov     r9d, -1
    call    tp_seg_add

.new_no_old_interval:
    mov     r11d, dword [rsp + 4]
    mov     eax, dword [rsp + 8]
    mov     edx, eax
    shr     edx, 8
    mov     esi, r11d
    shl     esi, 8
    add     esi, edx
    lea     r10, [rel tp_counts]
    inc     word [r10 + rsi*2]
    lea     r8, [rel tp_total]
    inc     dword [r8 + r11*4]
    cmp     dword [r8 + r11*4], 1
    jne     .new_exists

    lea     r9, [rel tp_first]
    mov     dword [r9 + r11*4], eax
    lea     r9, [rel tp_last]
    mov     dword [r9 + r11*4], eax
    inc     dword [rel tp_distinct]
    jmp     .new_add_interval

.new_exists:
    lea     r9, [rel tp_first]
    cmp     eax, dword [r9 + r11*4]
    jge     .new_no_min
    mov     dword [r9 + r11*4], eax
.new_no_min:
    lea     r10, [rel tp_last]
    cmp     eax, dword [r10 + r11*4]
    jle     .new_add_interval
    mov     dword [r10 + r11*4], eax

.new_add_interval:
    lea     r8, [rel tp_first]
    lea     r9, [rel tp_last]
    mov     eax, dword [r8 + r11*4]
    mov     edx, dword [r9 + r11*4]
    cmp     eax, edx
    jge     .query_store
    mov     ecx, eax
    inc     ecx
    mov     r8d, edx
    mov     edi, 1
    mov     esi, 1
    mov     edx, dword [rel tp_n]
    dec     edx
    mov     r9d, 1
    call    tp_seg_add

.query_store:
    mov     eax, dword [rel tp_distinct]
    lea     r8, [rel tp_smax]
    add     eax, dword [r8 + 4]
    lea     r9, [rel tp_out]
    mov     dword [r9 + rbx*4], eax
    inc     ebx
    jmp     .query_loop

.query_done:
    mov     rax, qword [rel tp_retsize]
    mov     dword [rax], r15d
    lea     rax, [rel tp_out]
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
