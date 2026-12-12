# LeetCode 4132. Valid Prefix Sum Rearrangement
# int *rearrangeArray(int *nums, int numsSize, long long k, int *returnSize)
#
# 思路：排序后只有「第一个 >= k 的前缀」可能出问题。
#   total == k          -> 无解（整串前缀和必为 k）
#   第一个 >= k 的前缀 > k（或不存在） -> 升序即可
#   前缀恰为 k：把该位置之后第一个更大的元素提上来，跨过 k 时严格大于；
#               若后面没有更大的元素（尾部全等于 v），把最小元素移到末尾；
#               若最小元素也等于 v（全数组相同），无解。
#
# System V AMD64 ABI: rdi = nums, esi = n, rdx = k, rcx = returnSize
# GAS (AT&T syntax)

    .text

# int cmp_int(const void *a, const void *b)
.Las_cmp_int:
    movl    (%rdi), %eax
    movl    (%rsi), %ecx
    cmpl    %ecx, %eax
    jl      .Las_cmp_less
    jg      .Las_cmp_greater
    xorl    %eax, %eax
    ret
.Las_cmp_less:
    movl    $-1, %eax
    ret
.Las_cmp_greater:
    movl    $1, %eax
    ret

    .globl  rearrangeArray
    .type   rearrangeArray, @function
rearrangeArray:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %rbx              # nums
    movl    %esi, %r12d             # n
    movq    %rdx, %r13              # k
    movq    %rcx, %r14              # returnSize

    # 拷贝到 buf 后排序，避免修改调用方数组
    leaq    buf(%rip), %rdi
    xorl    %eax, %eax
.Las_copy:
    cmpl    %r12d, %eax
    jge     .Las_copy_done
    movslq  %eax, %rcx
    movl    (%rbx,%rcx,4), %edx
    movl    %edx, (%rdi,%rcx,4)
    incl    %eax
    jmp     .Las_copy
.Las_copy_done:

    leaq    buf(%rip), %rdi
    movl    %r12d, %esi
    movl    $4, %edx
    leaq    .Las_cmp_int(%rip), %rcx
    call    qsort@PLT

    leaq    buf(%rip), %rsi

    # total
    xorl    %eax, %eax
    xorq    %r15, %r15
.Las_sum:
    cmpl    %r12d, %eax
    jge     .Las_sum_done
    movslq  %eax, %rcx
    movslq  (%rsi,%rcx,4), %rdx
    addq    %rdx, %r15
    incl    %eax
    jmp     .Las_sum
.Las_sum_done:
    cmpq    %r13, %r15
    je      .Las_impossible

    # 第一个前缀 >= k
    xorl    %eax, %eax
    xorq    %r8, %r8
    movl    $-1, %r9d
.Las_scan:
    cmpl    %r12d, %eax
    jge     .Las_scan_done
    movslq  %eax, %rcx
    movslq  (%rsi,%rcx,4), %rdx
    addq    %rdx, %r8
    cmpq    %r13, %r8
    jl      .Las_scan_next
    movl    %eax, %r9d
    jmp     .Las_scan_done
.Las_scan_next:
    incl    %eax
    jmp     .Las_scan
.Las_scan_done:
    cmpl    $-1, %r9d
    je      .Las_sorted_ok
    cmpq    %r13, %r8
    jg      .Las_sorted_ok

    # 前缀恰为 k（位置 %r9d）
    movslq  %r9d, %rcx
    movl    (%rsi,%rcx,4), %edx     # v = buf[i]
    movl    %r9d, %eax
    incl    %eax
.Las_find_j:
    cmpl    %r12d, %eax
    jge     .Las_no_greater
    movslq  %eax, %r10
    cmpl    %edx, (%rsi,%r10,4)
    jg      .Las_found_j
    incl    %eax
    jmp     .Las_find_j

.Las_found_j:
    leaq    out(%rip), %rdi
    xorl    %ebp, %ebp              # 输出个数
    xorl    %r10d, %r10d
.Las_pre:
    cmpl    %r9d, %r10d
    jge     .Las_pre_done
    movslq  %r10d, %r11
    movl    (%rsi,%r11,4), %ecx
    movslq  %ebp, %r11
    movl    %ecx, (%rdi,%r11,4)
    incl    %ebp
    incl    %r10d
    jmp     .Las_pre
.Las_pre_done:
    movslq  %eax, %r11
    movl    (%rsi,%r11,4), %ecx
    movslq  %ebp, %r11
    movl    %ecx, (%rdi,%r11,4)
    incl    %ebp
    movl    %r9d, %r10d
.Las_rest:
    cmpl    %r12d, %r10d
    jge     .Las_rest_done
    cmpl    %eax, %r10d
    je      .Las_rest_next
    movslq  %r10d, %r11
    movl    (%rsi,%r11,4), %ecx
    movslq  %ebp, %r11
    movl    %ecx, (%rdi,%r11,4)
    incl    %ebp
.Las_rest_next:
    incl    %r10d
    jmp     .Las_rest
.Las_rest_done:
    jmp     .Las_finish

.Las_no_greater:
    # 尾部全等于 v：最小元素也等于 v 则无解，否则最小元素移到末尾
    movl    (%rsi), %ecx
    cmpl    %edx, %ecx
    je      .Las_impossible
    leaq    out(%rip), %rdi
    xorl    %ebp, %ebp
    movl    $1, %r10d
.Las_shift:
    cmpl    %r12d, %r10d
    jge     .Las_shift_done
    movslq  %r10d, %r11
    movl    (%rsi,%r11,4), %ecx
    movslq  %ebp, %r11
    movl    %ecx, (%rdi,%r11,4)
    incl    %ebp
    incl    %r10d
    jmp     .Las_shift
.Las_shift_done:
    movl    (%rsi), %ecx
    movslq  %ebp, %r11
    movl    %ecx, (%rdi,%r11,4)
    incl    %ebp
    jmp     .Las_finish

.Las_sorted_ok:
    leaq    out(%rip), %rdi
    xorl    %eax, %eax
.Las_copyout:
    cmpl    %r12d, %eax
    jge     .Las_copyout_done
    movslq  %eax, %r11
    movl    (%rsi,%r11,4), %ecx
    movl    %ecx, (%rdi,%r11,4)
    incl    %eax
    jmp     .Las_copyout
.Las_copyout_done:
    movl    %r12d, (%r14)
    leaq    out(%rip), %rax
    jmp     .Las_done

.Las_finish:
    movl    %ebp, (%r14)
    leaq    out(%rip), %rax
    jmp     .Las_done

.Las_impossible:
    movl    $0, (%r14)
    leaq    out(%rip), %rax

.Las_done:
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

    .bss
    .align  8
buf:
    .zero   400000
out:
    .zero   400000

    .section .note.GNU-stack,"",@progbits
