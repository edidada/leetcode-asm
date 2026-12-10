# LeetCode 1653. Minimum Deletions to Make String Balanced
# int minimumDeletions(char *s)
# 从左到右扫描，维护左侧 b 的数量与右侧剩余 a 的数量。
# 对每个 a，删除它或删除它左边的所有 b，取较小代价。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  minimumDeletions
    .type   minimumDeletions, @function
minimumDeletions:
    xorl    %r8d, %r8d              # 总 a 数量
    xorl    %ecx, %ecx
.Lmd_count:
    movzbl  (%rdi,%rcx), %eax
    testl   %eax, %eax
    je      .Lmd_count_done
    cmpl    $97, %eax               # 'a'
    jne     .Lmd_count_next
    incl    %r8d
.Lmd_count_next:
    incl    %ecx
    jmp     .Lmd_count

.Lmd_count_done:
    movl    %r8d, %eax              # best = 删除所有 a
    xorl    %edx, %edx              # 已扫描到的 b 数量
    xorl    %ecx, %ecx

.Lmd_scan:
    movzbl  (%rdi,%rcx), %esi
    testl   %esi, %esi
    je      .Lmd_done
    cmpl    $98, %esi               # 'b'
    je      .Lmd_is_b

    # 当前是 a：删除它，右侧剩余 a 的数量减一
    decl    %r8d
    movl    %edx, %esi
    addl    %r8d, %esi              # b_before + a_after
    cmpl    %eax, %esi
    jge     .Lmd_scan_next
    movl    %esi, %eax
    jmp     .Lmd_scan_next

.Lmd_is_b:
    incl    %edx

.Lmd_scan_next:
    incl    %ecx
    jmp     .Lmd_scan

.Lmd_done:
    ret
    .size   minimumDeletions, .-minimumDeletions

    .section .note.GNU-stack,"",@progbits