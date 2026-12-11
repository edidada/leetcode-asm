# LeetCode 2605. Form Smallest Number From Two Digit Arrays
# int minNumber(int *nums1, int nums1Size, int *nums2, int *nums2Size)
# 若两数组有公共数字，取最小的公共数字；
# 否则分别取各自最小值，用较小者作十位、较大者作个位。
#
# System V AMD64 ABI: rdi = nums1, esi = nums1Size, rdx = nums2, ecx = nums2Size

    .text
    .globl  minNumber
    .type   minNumber, @function
minNumber:
    # 找最小公共数字
    movl    $100, %r8d              # best common（100 表示不存在）
    xorl    %r9d, %r9d              # i
.Lmn_outer:
    cmpl    %esi, %r9d
    jge     .Lmn_outer_done
    movl    (%rdi,%r9,4), %r10d
    xorl    %r11d, %r11d            # j
.Lmn_inner:
    cmpl    %ecx, %r11d
    jge     .Lmn_outer_next
    cmpl    (%rdx,%r11,4), %r10d
    jne     .Lmn_inner_next
    cmpl    %r8d, %r10d
    jge     .Lmn_inner_next
    movl    %r10d, %r8d
.Lmn_inner_next:
    incl    %r11d
    jmp     .Lmn_inner
.Lmn_outer_next:
    incl    %r9d
    jmp     .Lmn_outer

.Lmn_outer_done:
    cmpl    $100, %r8d
    jge     .Lmn_no_common
    movl    %r8d, %eax
    ret

.Lmn_no_common:
    # nums1 的最小值
    movl    $100, %r8d
    xorl    %r9d, %r9d
.Lmn_min1_loop:
    cmpl    %esi, %r9d
    jge     .Lmn_min1_done
    movl    (%rdi,%r9,4), %r10d
    cmpl    %r8d, %r10d
    jge     .Lmn_min1_next
    movl    %r10d, %r8d
.Lmn_min1_next:
    incl    %r9d
    jmp     .Lmn_min1_loop

.Lmn_min1_done:
    # nums2 的最小值
    movl    $100, %r9d
    xorl    %r10d, %r10d
.Lmn_min2_loop:
    cmpl    %ecx, %r10d
    jge     .Lmn_min2_done
    movl    (%rdx,%r10,4), %r11d
    cmpl    %r9d, %r11d
    jge     .Lmn_min2_next
    movl    %r11d, %r9d
.Lmn_min2_next:
    incl    %r10d
    jmp     .Lmn_min2_loop

.Lmn_min2_done:
    movl    %r8d, %eax
    cmpl    %r9d, %r8d
    jle     .Lmn_first_smaller
    imull   $10, %r9d, %eax         # nums2 的最小值作十位
    addl    %r8d, %eax
    ret
.Lmn_first_smaller:
    imull   $10, %r8d, %eax         # nums1 的最小值作十位
    addl    %r9d, %eax
    ret
    .size   minNumber, .-minNumber

    .section .note.GNU-stack,"",@progbits