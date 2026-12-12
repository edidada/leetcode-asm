# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3478. Choose K Elements With Maximum Sum
    # long long *findMaxSum(int *nums1, int nums1Size, int *nums2,
    #                       int nums2Size, int k, int *returnSize)
    # Sort indices by nums1.  While sweeping groups of equal nums1, keep the
    # k largest nums2 values of all strictly smaller indices in a min-heap.
    #
    # System V AMD64 ABI: rdi = nums1, esi = n, rdx = nums2, ecx = n2,
    #                      r8d = k, r9 = returnSize
    .bss
    .balign 8
kf_idx:
    .zero 100005 * 8
kf_ans:
    .zero 100005 * 8
kf_heap:
    .zero 100005 * 4
kf_size:
    .zero 1 * 4
kf_ret:
    .zero 1 * 8
    .text
    .globl findMaxSum
findMaxSum:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums1
    movq %rdx, %r13  # nums2
    movl %esi, %r14d  # n
    movl %r8d, %r15d  # k
    movq %r9, kf_ret(%rip)
    movl $0, kf_size(%rip)
    leaq kf_idx(%rip), %rdi
    xorl %ecx, %ecx
.LfindMaxSumfill_idx:
    cmpl %r14d, %ecx
    jge .LfindMaxSumidx_done
    movq %rcx, (%rdi,%rcx,8)
    incl %ecx
    jmp .LfindMaxSumfill_idx
.LfindMaxSumidx_done:
    movq %r12, %rdi
    leaq kf_idx(%rip), %rsi
    movl %r14d, %edx
    call sort_by_nums1
    xorl %ebx, %ebx  # group start
    xorl %ebp, %ebp  # sum of top k
.LfindMaxSumgroup_loop:
    cmpl %r14d, %ebx
    jge .LfindMaxSumgroups_done
    leaq kf_idx(%rip), %r10
    movq (%r10,%rbx,8), %rax
    movl (%r12,%rax,4), %edx  # current nums1 value
    movl %ebx, %r9d  # group end
.LfindMaxSumfind_end:
    cmpl %r14d, %r9d
    jge .LfindMaxSumend_found
    movq (%r10,%r9,8), %rax
    cmpl %edx, (%r12,%rax,4)
    jne .LfindMaxSumend_found
    incl %r9d
    jmp .LfindMaxSumfind_end
.LfindMaxSumend_found:
    # answer for this group is the sum from strictly smaller values
    leaq kf_ans(%rip), %r11
    movl %ebx, %r8d
.LfindMaxSumans_loop:
    cmpl %r9d, %r8d
    jge .LfindMaxSumans_done
    movq (%r10,%r8,8), %rax
    movq %rbp, (%r11,%rax,8)
    incl %r8d
    jmp .LfindMaxSumans_loop
.LfindMaxSumans_done:
    # insert this group's nums2 values
    movl %ebx, %r8d
.LfindMaxSuminsert_loop:
    cmpl %r9d, %r8d
    jge .LfindMaxSuminsert_done
    movq (%r10,%r8,8), %rax
    movl (%r13,%rax,4), %edi
    movslq %edi, %rax
    addq %rax, %rbp
    call heap_push
    movl kf_size(%rip), %eax
    cmpl %r15d, %eax
    jle .LfindMaxSumno_pop
    leaq kf_heap(%rip), %rax
    movl (%rax), %r11d  # 被移除的最小值
    call heap_pop_min
    movslq %r11d, %rdx
    subq %rdx, %rbp
.LfindMaxSumno_pop:
    incl %r8d
    jmp .LfindMaxSuminsert_loop
.LfindMaxSuminsert_done:
    movl %r9d, %ebx
    jmp .LfindMaxSumgroup_loop
.LfindMaxSumgroups_done:
    movq kf_ret(%rip), %rcx
    movl %r14d, (%rcx)
    leaq kf_ans(%rip), %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # ascending sort of indices by nums1
    # rdi = nums1, rsi = index array, edx = n
sort_by_nums1:
    pushq %rbx
    movl %edx, %ebx
    cmpl $2, %ebx
    jl .Lsort_by_nums1sort_done
    movl %ebx, %r8d
    shrl $1, %r8d
    decl %r8d
.Lsort_by_nums1build:
    cmpl $0, %r8d
    jl .Lsort_by_nums1extract_init
    movl %r8d, %edx
    leal -1(%rbx), %ecx
    call sift_idx
    decl %r8d
    jmp .Lsort_by_nums1build
.Lsort_by_nums1extract_init:
    decl %ebx
.Lsort_by_nums1extract:
    cmpl $0, %ebx
    jle .Lsort_by_nums1sort_done
    movq (%rsi), %rax
    movq (%rsi,%rbx,8), %rcx
    movq %rcx, (%rsi)
    movq %rax, (%rsi,%rbx,8)
    xorl %edx, %edx
    movl %ebx, %ecx
    decl %ecx
    call sift_idx
    decl %ebx
    jmp .Lsort_by_nums1extract
.Lsort_by_nums1sort_done:
    popq %rbx
    ret
    # rdi = nums1, rsi = index array, edx = root, ecx = end (inclusive)
sift_idx:
    pushq %r8
    pushq %r9
    pushq %r10
    pushq %r11
    movq %rdx, %r8
.Lsift_idxsift_loop:
    leaq 1(,%r8,2), %r9
    cmpq %rcx, %r9
    jg .Lsift_idxsift_done
    movq %r9, %r10
    leaq 1(%r9), %r11
    cmpq %rcx, %r11
    jg .Lsift_idxchild_chosen
    movq (%rsi,%r9,8), %rax
    movl (%rdi,%rax,4), %eax
    movq (%rsi,%r11,8), %rdx
    movl (%rdi,%rdx,4), %edx
    cmpl %eax, %edx
    jle .Lsift_idxchild_chosen
    movq %r11, %r10
.Lsift_idxchild_chosen:
    movq (%rsi,%r8,8), %rax
    movl (%rdi,%rax,4), %eax
    movq (%rsi,%r10,8), %rdx
    movl (%rdi,%rdx,4), %edx
    cmpl %edx, %eax
    jge .Lsift_idxsift_done
    movq (%rsi,%r8,8), %rax
    movq (%rsi,%r10,8), %rdx
    movq %rdx, (%rsi,%r8,8)
    movq %rax, (%rsi,%r10,8)
    movq %r10, %r8
    jmp .Lsift_idxsift_loop
.Lsift_idxsift_done:
    popq %r11
    popq %r10
    popq %r9
    popq %r8
    ret
    # min-heap push, value in edi
heap_push:
    pushq %r8
    pushq %r9
    pushq %r10
    pushq %r11
    movl kf_size(%rip), %eax
    leaq kf_heap(%rip), %r9
    movl %edi, (%r9,%rax,4)
    incl %eax
    movl %eax, kf_size(%rip)
    decl %eax
.Lheap_pushloop:
    testl %eax, %eax
    jz .Lheap_pushdone
    movl %eax, %ecx
    decl %ecx
    shrl $1, %ecx
    movl (%r9,%rcx,4), %edx
    cmpl (%r9,%rax,4), %edx
    jle .Lheap_pushdone
    movl (%r9,%rax,4), %r8d
    movl %edx, (%r9,%rax,4)
    movl %r8d, (%r9,%rcx,4)
    movl %ecx, %eax
    jmp .Lheap_pushloop
.Lheap_pushdone:
    popq %r11
    popq %r10
    popq %r9
    popq %r8
    ret
    # remove the minimum from the min-heap
heap_pop_min:
    pushq %r8
    pushq %r9
    pushq %r10
    pushq %r11
    movl kf_size(%rip), %eax
    decl %eax
    movl %eax, kf_size(%rip)
    leaq kf_heap(%rip), %r9
    testl %eax, %eax
    jz .Lheap_pop_mindone
    movl (%r9,%rax,4), %edx
    movl %edx, (%r9)
    xorl %eax, %eax
.Lheap_pop_minloop:
    leal 1(,%rax,2), %ecx
    cmpl kf_size(%rip), %ecx
    jge .Lheap_pop_mindone
    leal 1(%ecx), %r8d
    cmpl kf_size(%rip), %r8d
    jge .Lheap_pop_minchild
    movl (%r9,%rcx,4), %edx
    cmpl %edx, (%r9,%r8,4)
    jge .Lheap_pop_minchild
    movl %r8d, %ecx
.Lheap_pop_minchild:
    movl (%r9,%rax,4), %edx
    movl (%r9,%rcx,4), %r8d
    cmpl %r8d, %edx
    jle .Lheap_pop_mindone
    movl %r8d, (%r9,%rax,4)
    movl %edx, (%r9,%rcx,4)
    movl %ecx, %eax
    jmp .Lheap_pop_minloop
.Lheap_pop_mindone:
    popq %r11
    popq %r10
    popq %r9
    popq %r8
    ret
    .section .note.GNU-stack,"",@progbits

