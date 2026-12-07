; LeetCode 2471. Minimum Number of Operations to Sort a Binary Tree by Level
; int minimumOperations(struct TreeNode *root)
; 逐层 BFS，收集每层节点值。对每层求“排序所需最少交换次数”：
; 交换次数 = 层大小 - 置换环个数。置换由当前位置映射到有序位置得到。
; 层内排序使用自底向上归并排序。
;
; TreeNode：val 在偏移 0，left 在偏移 8，right 在偏移 16
; System V AMD64 ABI: rdi = root, 返回值 eax

default rel

section .bss
align 8
mot_queue:
    resq 100005
align 4
mot_lvl:
    resd 100005
mot_tmp:
    resd 100005
mot_rank:
    resd 100005
mot_vis:
    resb 100005

section .text
global minimumOperations
minimumOperations:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    test    rdi, rdi
    jz      .zero

    lea     r15, [rel mot_queue]
    mov     qword [r15], rdi
    xor     r12d, r12d              ; head
    mov     r13d, 1                 ; tail
    xor     ebx, ebx                ; total operations

.level:
    cmp     r12d, r13d
    jge     .done
    mov     ebp, r13d               ; 本层结束位置
    xor     r14d, r14d              ; 本层元素个数

.collect:
    cmp     r12d, ebp
    jge     .collected
    mov     rax, qword [r15 + r12*8]
    inc     r12d
    mov     edx, dword [rax]
    lea     rcx, [rel mot_lvl]
    mov     dword [rcx + r14*4], edx
    inc     r14d

    mov     rdx, qword [rax + 8]
    test    rdx, rdx
    jz      .no_left
    mov     qword [r15 + r13*8], rdx
    inc     r13d
.no_left:
    mov     rdx, qword [rax + 16]
    test    rdx, rdx
    jz      .collect
    mov     qword [r15 + r13*8], rdx
    inc     r13d
    jmp     .collect

.collected:
    cmp     r14d, 1
    jle     .level

    ; 计算每个位置的稳定排名（O(m^2)）
    lea     rsi, [rel mot_lvl]
    lea     rcx, [rel mot_rank]
    xor     edx, edx
.rank_i:
    cmp     edx, r14d
    jge     .rank_done
    xor     r8d, r8d
    xor     r9d, r9d
.rank_j:
    cmp     r9d, r14d
    jge     .rank_store
    mov     eax, dword [rsi + r9*4]
    mov     r10d, dword [rsi + rdx*4]
    cmp     eax, r10d
    jl      .rank_less
    jg      .rank_next
    cmp     r9d, edx
    jge     .rank_next
.rank_less:
    inc     r8d
.rank_next:
    inc     r9d
    jmp     .rank_j
.rank_store:
    mov     dword [rcx + rdx*4], r8d
    inc     edx
    jmp     .rank_i
.rank_done:
    lea     rdi, [rel mot_vis]
    mov     ecx, r14d
    xor     eax, eax
    rep     stosb

    lea     rdi, [rel mot_vis]
    lea     rcx, [rel mot_rank]
    xor     edx, edx                ; i
    xor     r8d, r8d                ; cycles
.cyc_outer:
    cmp     edx, r14d
    jge     .cyc_done
    cmp     byte [rdi + rdx], 0
    jne     .cyc_next
    inc     r8d
    mov     r9d, edx
.cyc_walk:
    cmp     byte [rdi + r9], 0
    jne     .cyc_next
    mov     byte [rdi + r9], 1
    mov     r9d, dword [rcx + r9*4]
    jmp     .cyc_walk
.cyc_next:
    inc     edx
    jmp     .cyc_outer
.cyc_done:
    mov     eax, r14d
    sub     eax, r8d
    add     ebx, eax
    jmp     .level

.done:
    mov     eax, ebx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

.zero:
    xor     eax, eax
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; 自底向上归并排序
; 输入：rdi = 数组, rsi = 临时数组, edx = 长度
; 输出：rax = 指向有序数组（原数组或临时数组）
.merge_sort:
    push    rbx
    push    rbp
    mov     r8, rdi
    mov     r9, rsi
    mov     r10d, edx
    mov     r11d, 1
.ms_outer:
    cmp     r11d, r10d
    jge     .ms_finish
    xor     edx, edx
.ms_run:
    cmp     edx, r10d
    jge     .ms_pass
    lea     ebx, [rdx + r11]
    cmp     ebx, r10d
    jle     .ms_mid
    mov     ebx, r10d
.ms_mid:
    lea     ebp, [rdx + r11*2]
    cmp     ebp, r10d
    jle     .ms_end
    mov     ebp, r10d
.ms_end:
    mov     esi, edx
    mov     edi, ebx
.ms_merge:
    cmp     esi, ebx
    jge     .ms_right
    cmp     edi, ebp
    jge     .ms_left
    mov     eax, dword [r8 + rsi*4]
    mov     ecx, dword [r8 + rdi*4]
    cmp     eax, ecx
    jg      .ms_take_r
    mov     dword [r9 + rdx*4], eax
    inc     esi
    inc     edx
    jmp     .ms_merge
.ms_take_r:
    mov     dword [r9 + rdx*4], ecx
    inc     edi
    inc     edx
    jmp     .ms_merge
.ms_left:
    cmp     esi, ebx
    jge     .ms_run_end
    mov     eax, dword [r8 + rsi*4]
    mov     dword [r9 + rdx*4], eax
    inc     esi
    inc     edx
    jmp     .ms_left
.ms_right:
    cmp     edi, ebp
    jge     .ms_run_end
    mov     eax, dword [r8 + rdi*4]
    mov     dword [r9 + rdx*4], eax
    inc     edi
    inc     edx
    jmp     .ms_right
.ms_run_end:
    mov     edx, ebp
    jmp     .ms_run
.ms_pass:
    mov     rax, r8
    mov     r8, r9
    mov     r9, rax
    add     r11d, r11d
    jmp     .ms_outer
.ms_finish:
    mov     rax, r8
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
