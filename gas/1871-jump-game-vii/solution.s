# LeetCode 1871. Jump Game VII
# bool canReach(char *s, int minJump, int maxJump)
# 滑动窗口维护区间 [i - maxJump, i - minJump] 内可达位置的数量。
# 每个位置 i 只有在 s[i] 为 0 且窗口计数大于 0 时可达。
#
# System V AMD64 ABI: rdi = s, esi = minJump, edx = maxJump, 返回值 eax

    .text
    .globl  canReach
    .type   canReach, @function
canReach:
    leaq    jg_reach(%rip), %r11

    xorl    %r8d, %r8d              # 字符串长度
.Ljg_len:
    cmpb    $0, (%rdi,%r8)
    je      .Ljg_have_len
    incl    %r8d
    jmp     .Ljg_len
.Ljg_have_len:
    cmpl    $1, %r8d
    jle     .Ljg_true

    movb    $1, (%r11)              # reach[0] = true
    xorl    %r9d, %r9d              # 窗口内可达位置数
    movl    $1, %r10d               # i

.Ljg_loop:
    cmpl    %r8d, %r10d
    jge     .Ljg_done

    movl    %r10d, %eax
    subl    %esi, %eax              # 加入 i - minJump
    js      .Ljg_no_add
    movzbl  (%r11,%rax), %ecx
    addl    %ecx, %r9d
.Ljg_no_add:
    movl    %r10d, %eax
    subl    %edx, %eax
    decl    %eax                    # 移除 i - maxJump - 1
    js      .Ljg_no_remove
    movzbl  (%r11,%rax), %ecx
    subl    %ecx, %r9d
.Ljg_no_remove:
    cmpb    $48, (%rdi,%r10)        # '0'
    jne     .Ljg_blocked
    testl   %r9d, %r9d
    jle     .Ljg_blocked
    movb    $1, (%r11,%r10)
    jmp     .Ljg_next
.Ljg_blocked:
    movb    $0, (%r11,%r10)
.Ljg_next:
    incl    %r10d
    jmp     .Ljg_loop

.Ljg_done:
    leal    -1(%r8), %eax
    movzbl  (%r11,%rax), %eax
    ret

.Ljg_true:
    movl    $1, %eax
    ret
    .size   canReach, .-canReach

    .bss
jg_reach:
    .zero   100001

    .section .note.GNU-stack,"",@progbits