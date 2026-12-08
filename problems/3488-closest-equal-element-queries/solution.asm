; LeetCode 3488. Closest Equal Element Queries
; int *solveQueries(int *nums, int numsSize, int *queries,
;                   int queriesSize, int *returnSize)
; 把下标按 (值, 下标) 排序，相同值的下标在排序数组中连续且递增。
; 对每个查询在所属值块内二分定位，比较环形相邻的两个同值下标。
;
; System V AMD64 ABI:
;   rdi = nums, esi = numsSize, rdx = queries, ecx = queriesSize, r8 = returnSize

default rel

section .bss
align 4
ce_idx:
    resd 100005
ce_tmp:
    resd 100005
ce_out:
    resd 100005

section .text
global solveQueries
solveQueries:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 48

    mov     [rsp], r8               ; returnSize 指针
    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     r14, rdx                ; queries
    mov     r15d, ecx               ; queriesSize
    lea     rbx, [rel ce_idx]
    lea     rbp, [rel ce_tmp]

    ; idx[i] = i
    xor     ecx, ecx
.init:
    cmp     ecx, r13d
    jge     .init_done
    mov     dword [rbx + rcx*4], ecx
    inc     ecx
    jmp     .init

.init_done:
    mov     dword [rsp + 32], 1     ; width = 1

.outer:
    mov     r9d, [rsp + 32]         ; width
    cmp     r9d, r13d
    jge     .sorted
    xor     r10d, r10d              ; left = 0

.seg:
    mov     r9d, [rsp + 32]         ; width
    cmp     r10d, r13d
    jge     .pass_done

    lea     r11d, [r10d + r9d]      ; mid
    cmp     r11d, r13d
    jle     .mid_ok
    mov     r11d, r13d
.mid_ok:
    lea     edx, [r11d + r9d]       ; right
    cmp     edx, r13d
    jle     .right_ok
    mov     edx, r13d
.right_ok:
    mov     esi, r10d               ; i = left
    mov     edi, r11d               ; j = mid
    mov     r8d, r10d               ; k = left

.merge_loop:
    cmp     esi, r11d
    jge     .copy_j
    cmp     edi, edx
    jge     .copy_i

    mov     eax, [rbx + rsi*4]      ; a = idx[i]
    mov     ecx, [rbx + rdi*4]      ; b = idx[j]
    mov     r9d, [r12 + rax*4]      ; nums[a]
    mov     r10d, [r12 + rcx*4]     ; nums[b]
    cmp     r9d, r10d
    jl      .take_i
    jg      .take_j
    cmp     eax, ecx
    jl      .take_i

.take_j:
    mov     [rbp + r8*4], ecx
    inc     edi
    jmp     .merge_next
.take_i:
    mov     [rbp + r8*4], eax
    inc     esi
.merge_next:
    inc     r8d
    jmp     .merge_loop

.copy_i:
    cmp     esi, r11d
    jge     .seg_done
    mov     eax, [rbx + rsi*4]
    mov     [rbp + r8*4], eax
    inc     esi
    inc     r8d
    jmp     .copy_i

.copy_j:
    cmp     edi, edx
    jge     .seg_done
    mov     eax, [rbx + rdi*4]
    mov     [rbp + r8*4], eax
    inc     edi
    inc     r8d
    jmp     .copy_j

.seg_done:
    mov     r10d, edx               ; left = right
    jmp     .seg

.pass_done:
    xor     ecx, ecx
.copy_pass:
    cmp     ecx, r13d
    jge     .copied
    mov     eax, [rbp + rcx*4]
    mov     [rbx + rcx*4], eax
    inc     ecx
    jmp     .copy_pass
.copied:
    mov     eax, [rsp + 32]
    shl     eax, 1
    mov     [rsp + 32], eax
    jmp     .outer

.sorted:
    lea     r11, [rel ce_out]
    xor     ecx, ecx
.clear_out:
    cmp     ecx, r15d
    jge     .query_setup
    mov     dword [r11 + rcx*4], 0
    inc     ecx
    jmp     .clear_out

.query_setup:
    xor     ebp, ebp                ; 查询下标
.query_loop:
    cmp     ebp, r15d
    jge     .finish

    mov     eax, [r14 + rbp*4]      ; q
    movsxd  rax, eax
    mov     r10d, [r12 + rax*4]     ; v = nums[q]

    ; lo = lower_bound(value >= v)
    xor     esi, esi
    mov     edi, r13d
.lo_loop:
    cmp     esi, edi
    jge     .lo_done
    lea     ecx, [rsi + rdi]
    sar     ecx, 1
    movsxd  rcx, ecx
    mov     edx, [rbx + rcx*4]
    movsxd  rdx, edx
    mov     r9d, [r12 + rdx*4]
    cmp     r9d, r10d
    jl      .lo_right
    mov     edi, ecx
    jmp     .lo_loop
.lo_right:
    lea     esi, [rcx + 1]
    jmp     .lo_loop
.lo_done:
    mov     [rsp + 40], esi         ; lo

    ; hi = upper_bound(value > v)
    mov     edi, r13d
.hi_loop:
    cmp     esi, edi
    jge     .hi_done
    lea     ecx, [rsi + rdi]
    sar     ecx, 1
    movsxd  rcx, ecx
    mov     edx, [rbx + rcx*4]
    movsxd  rdx, edx
    mov     r9d, [r12 + rdx*4]
    cmp     r9d, r10d
    jle     .hi_right
    mov     edi, ecx
    jmp     .hi_loop
.hi_right:
    lea     esi, [rcx + 1]
    jmp     .hi_loop
.hi_done:
    mov     r8d, edi                ; hi

    ; 在 [lo, hi) 内二分查找 q
    mov     esi, [rsp + 40]
    mov     edi, r8d
.pos_loop:
    cmp     esi, edi
    jge     .pos_done
    lea     ecx, [rsi + rdi]
    sar     ecx, 1
    movsxd  rcx, ecx
    mov     edx, [rbx + rcx*4]
    cmp     edx, eax
    jl      .pos_right
    mov     edi, ecx
    jmp     .pos_loop
.pos_right:
    lea     esi, [rcx + 1]
    jmp     .pos_loop
.pos_done:
    ; esi = 块内位置
    mov     ecx, r8d
    sub     ecx, [rsp + 40]         ; 块大小
    cmp     ecx, 1
    jle     .no_other

    ; prev
    mov     edi, [rsp + 40]         ; lo
    cmp     esi, edi
    jle     .prev_wrap
    lea     ecx, [rsi - 1]
    movsxd  rcx, ecx
    mov     edx, [rbx + rcx*4]
    jmp     .prev_done
.prev_wrap:
    lea     ecx, [r8d - 1]
    movsxd  rcx, ecx
    mov     edx, [rbx + rcx*4]
.prev_done:
    ; next
    lea     ecx, [rsi + 1]
    cmp     ecx, r8d
    jge     .next_wrap
    movsxd  rcx, ecx
    mov     ecx, [rbx + rcx*4]
    jmp     .next_done
.next_wrap:
    mov     ecx, [rsp + 40]
    movsxd  rcx, ecx
    mov     ecx, [rbx + rcx*4]
.next_done:
    ; d1 = (q - prev + n) % n
    mov     r9d, eax
    sub     r9d, edx
    jge     .d1_ok
    add     r9d, r13d
.d1_ok:
    ; d2 = (next - q + n) % n
    mov     edx, ecx
    sub     edx, eax
    jge     .d2_ok
    add     edx, r13d
.d2_ok:
    cmp     r9d, edx
    jle     .store
    mov     r9d, edx
.store:
    mov     [r11 + rbp*4], r9d
    jmp     .next_query

.no_other:
    mov     dword [r11 + rbp*4], -1

.next_query:
    inc     ebp
    jmp     .query_loop

.finish:
    mov     r8, [rsp]
    mov     [r8], r15d
    mov     rax, r11
    add     rsp, 48
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
