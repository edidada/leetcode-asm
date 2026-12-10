# LeetCode 2162. Minimum Cost to Set Cooking Time
# int minCostSetTime(int startAt, int moveCost, int pushCost, int targetSeconds)
# 目标时间只有两种合法表示：m 等于 t/60、s 等于 t%60，以及 m-1、s+60
# （当分钟数大于 0 时）。分别模拟按键代价取较小值。
#
# 数字表示：分钟部分不带前导 0；秒数固定两位；整体再去除前导 0。
#
# System V AMD64 ABI: edi = startAt, esi = moveCost,
#                     edx = pushCost, ecx = targetSeconds

    .text
    .globl  minCostSetTime
    .type   minCostSetTime, @function
minCostSetTime:
    pushq   %rbx
    pushq   %r12
    subq    $8, %rsp

    movl    %edi, %r8d              # startAt
    movl    %esi, %r9d              # moveCost
    movl    %edx, %r10d             # pushCost
    movl    %ecx, %r11d             # targetSeconds
    movl    $0x7fffffff, %ebx       # best

    # 表示一：m = t/60，s = t%60
    movl    %r11d, %eax
    xorl    %edx, %edx
    movl    $60, %ecx
    divl    %ecx
    cmpl    $99, %eax
    ja      .Lmc_cand2
    movl    %edx, %ecx
    call    .Lcost_time
    movl    %eax, %ebx

.Lmc_cand2:
    # 表示二：m = t/60 - 1，s = t%60 + 60
    cmpl    $60, %r11d
    jl      .Lmc_done
    movl    %r11d, %eax
    xorl    %edx, %edx
    movl    $60, %ecx
    divl    %ecx
    decl    %eax
    cmpl    $99, %eax
    ja      .Lmc_done
    movl    %edx, %ecx
    addl    $60, %ecx
    cmpl    $99, %ecx
    ja      .Lmc_done
    call    .Lcost_time
    cmpl    %ebx, %eax
    jae     .Lmc_done
    movl    %eax, %ebx

.Lmc_done:
    movl    %ebx, %eax
    addq    $8, %rsp
    popq    %r12
    popq    %rbx
    ret
    .size   minCostSetTime, .-minCostSetTime

# 计算某个 mm:ss 表示的按键代价
# 输入 eax = 分钟, ecx = 秒, r8d = startAt, r9d = moveCost, r10d = pushCost
# 输出 eax = cost
.Lcost_time:
    subq    $16, %rsp

    # 拆出 4 个数字：mt、mo、st、so
    xorl    %edx, %edx
    movl    $10, %edi
    divl    %edi                    # eax = mt, edx = mo
    movb    %al, (%rsp)
    movb    %dl, 1(%rsp)

    movl    %ecx, %eax
    xorl    %edx, %edx
    divl    %edi                    # eax = st, edx = so
    movb    %al, 2(%rsp)
    movb    %dl, 3(%rsp)

    # 根据前导 0 选择起始数字下标
    cmpb    $0, (%rsp)
    jne     .Lct_idx0
    cmpb    $0, 1(%rsp)
    jne     .Lct_idx1
    cmpb    $0, 2(%rsp)
    jne     .Lct_idx2
    movl    $3, %esi
    jmp     .Lct_scan_init
.Lct_idx0:
    xorl    %esi, %esi
    jmp     .Lct_scan_init
.Lct_idx1:
    movl    $1, %esi
    jmp     .Lct_scan_init
.Lct_idx2:
    movl    $2, %esi

.Lct_scan_init:
    xorl    %eax, %eax              # cost
    movl    %r8d, %edx              # 上一个按下的数字
.Lct_loop:
    cmpl    $4, %esi
    jge     .Lct_done
    movzbl  (%rsp,%rsi), %ecx
    cmpl    %edx, %ecx
    je      .Lct_same
    addl    %r9d, %eax
.Lct_same:
    addl    %r10d, %eax
    movl    %ecx, %edx
    incl    %esi
    jmp     .Lct_loop
.Lct_done:
    addq    $16, %rsp
    ret

    .section .note.GNU-stack,"",@progbits