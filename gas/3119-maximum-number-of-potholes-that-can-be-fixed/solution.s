# LeetCode 3119. Maximum Number of Potholes That Can Be Fixed
# int maxPotholes(char *road, int k)
# 统计每个长度的连续坑洞段数量，从最长的段开始贪心修复：
# 一次修复 t 个连续坑洞花费 t+1。预算不足整段时，把剩余的段
# 降级为长度 len-1 的段继续处理。
#
# System V AMD64 ABI: rdi = road, esi = k, 返回值 eax

    .text
    .globl  maxPotholes
    .type   maxPotholes, @function
maxPotholes:
    leaq    pothole_cnt(%rip), %r8
    xorl    %eax, %eax
.Lmp_clear:
    cmpl    $100002, %eax
    jge     .Lmp_clear_done
    movl    $0, (%r8,%rax,4)
    incl    %eax
    jmp     .Lmp_clear
.Lmp_clear_done:
    xorl    %ecx, %ecx              # 当前连续 'x' 的长度
    xorl    %edx, %edx              # 下标
    xorl    %r10d, %r10d            # 最大段长
.Lmp_scan:
    movzbl  (%rdi,%rdx), %eax
    testl   %eax, %eax
    je      .Lmp_end_scan
    cmpb    $120, %al               # 'x'
    jne     .Lmp_dot
    incl    %ecx
    cmpl    %r10d, %ecx
    jle     .Lmp_scan_next
    movl    %ecx, %r10d
.Lmp_scan_next:
    incl    %edx
    jmp     .Lmp_scan
.Lmp_dot:
    testl   %ecx, %ecx
    jz      .Lmp_dot_next
    incl    (%r8,%rcx,4)
    xorl    %ecx, %ecx
.Lmp_dot_next:
    incl    %edx
    jmp     .Lmp_scan
.Lmp_end_scan:
    testl   %ecx, %ecx
    jz      .Lmp_greedy_init
    incl    (%r8,%rcx,4)
.Lmp_greedy_init:
    movl    %r10d, %r11d            # len = 最大段长
    xorl    %r10d, %r10d            # ans = 0
.Lmp_len_loop:
    cmpl    $1, %r11d
    jl      .Lmp_done
    movl    (%r8,%r11,4), %r9d      # 该长度的段数
    testl   %r9d, %r9d
    jz      .Lmp_next_len
    # t = min(budget / (len+1), cnt[len])
    leal    1(%r11), %ecx
    movl    %esi, %eax
    xorl    %edx, %edx
    divl    %ecx
    cmpl    %r9d, %eax
    jle     .Lmp_have_t
    movl    %r9d, %eax
.Lmp_have_t:
    movl    %eax, %ecx
    imull   %r11d, %ecx
    addl    %ecx, %r10d             # ans += t * len
    leal    1(%r11), %ecx
    imull   %eax, %ecx
    subl    %ecx, %esi              # budget -= t * (len+1)
    subl    %eax, %r9d              # 剩余未修复的段
    testl   %esi, %esi
    jz      .Lmp_done
    addl    %r9d, -4(%r8,%r11,4)
.Lmp_next_len:
    decl    %r11d
    jmp     .Lmp_len_loop
.Lmp_done:
    movl    %r10d, %eax
    ret
    .size   maxPotholes, .-maxPotholes

    .bss
    .align  4
pothole_cnt:
    .zero   400008

    .section .note.GNU-stack,"",@progbits