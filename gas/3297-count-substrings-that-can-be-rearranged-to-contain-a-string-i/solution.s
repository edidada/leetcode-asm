# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3297. Count Substrings That Can Be Rearranged to Contain a String I
    # long long validSubstringCount(char *word1, char *word2)
    # 滑动窗口：窗口内的字母计数能覆盖 word2 的计数时，所有以当前 left 开头、
    # 右端点 >= right 的子串都合法，累加 n - right 后收缩左端。
    #
    # System V AMD64 ABI: rdi = word1, rsi = word2, 返回值 rax
    .text
    .globl validSubstringCount
validSubstringCount:
    pushq %rbx
    movq %rdi, %r8  # word1
    movq %rsi, %r9  # word2
    subq $224, %rsp  # req[26] @rsp, cnt[26] @rsp+104
    xorl %eax, %eax
    movl $52, %ecx
.LvalidSubstringCountz:
    movl %eax, -4(%rsp,%rcx,4)
    decl %ecx
    jnz .LvalidSubstringCountz
    # 统计 word2 需求
    xorl %ecx, %ecx
    xorl %r10d, %r10d  # 还缺的字母总数
.LvalidSubstringCountfill2:
    movzbl (%r9,%rcx,1), %eax
    testb %al, %al
    jz .LvalidSubstringCountfill_done
    subl $97, %eax
    incl (%rsp,%rax,4)
    incl %r10d
    incl %ecx
    jmp .LvalidSubstringCountfill2
.LvalidSubstringCountfill_done:
    xorl %esi, %esi
.LvalidSubstringCountlen1:
    cmpb $0, (%r8,%rsi,1)
    je .LvalidSubstringCountlen_done
    incl %esi
    jmp .LvalidSubstringCountlen1
.LvalidSubstringCountlen_done:
    xorl %ebx, %ebx  # 答案
    xorl %r11d, %r11d  # left
    xorl %edx, %edx  # right
.LvalidSubstringCountright:
    cmpl %esi, %edx
    jge .LvalidSubstringCountdone
    movzbl (%r8,%rdx,1), %eax
    subl $97, %eax
    movl 104(%rsp,%rax,4), %ecx
    incl %ecx
    movl %ecx, 104(%rsp,%rax,4)
    cmpl (%rsp,%rax,4), %ecx
    jg .LvalidSubstringCountno_dec
    decl %r10d
.LvalidSubstringCountno_dec:
    testl %r10d, %r10d
    jnz .LvalidSubstringCountadvance
.LvalidSubstringCountshift:
    movl %esi, %eax
    subl %edx, %eax
    movslq %eax, %rax
    addq %rax, %rbx
    movzbl (%r8,%r11,1), %eax
    subl $97, %eax
    movl 104(%rsp,%rax,4), %ecx
    decl %ecx
    movl %ecx, 104(%rsp,%rax,4)
    cmpl (%rsp,%rax,4), %ecx
    jge .LvalidSubstringCountno_inc
    incl %r10d
.LvalidSubstringCountno_inc:
    incl %r11d
    testl %r10d, %r10d
    jz .LvalidSubstringCountshift
.LvalidSubstringCountadvance:
    incl %edx
    jmp .LvalidSubstringCountright
.LvalidSubstringCountdone:
    movq %rbx, %rax
    addq $224, %rsp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

