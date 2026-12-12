# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3614. Process String with Special Operations II
    # char processStr(char *s, long long k)
    # 操作规则：
    #   小写字母：追加到结果末尾
    #   '#'：把当前结果复制一份接到末尾（长度翻倍）
    #   '*'：删除末尾字符
    #   '%'：反转当前结果
    #
    # 先正序只维护结果长度（长度不超过 1e15，用 64 位），
    # 再从后往前逆向定位第 k 个字符来自哪里。
    #
    # System V AMD64 ABI: rdi = s, rsi = k，返回值 al
    .text
    .globl processStr
processStr:
    # 求字符串长度
    xorl %ecx, %ecx
.LprocessStrlen_loop:
    cmpb $0, (%rdi,%rcx,1)
    je .LprocessStrlen_done
    incl %ecx
    jmp .LprocessStrlen_loop
.LprocessStrlen_done:
    movl %ecx, %r9d  # n
    xorq %r8, %r8  # 结果长度
    xorl %ecx, %ecx
.LprocessStrforward:
    cmpl %r9d, %ecx
    jge .LprocessStrforward_done
    movb (%rdi,%rcx,1), %al
    cmpb $35, %al  # '#'
    je .LprocessStrf_dup
    cmpb $42, %al  # '*'
    je .LprocessStrf_del
    cmpb $37, %al  # '%'
    je .LprocessStrf_next
    incq %r8
    jmp .LprocessStrf_next
.LprocessStrf_dup:
    addq %r8, %r8
    jmp .LprocessStrf_next
.LprocessStrf_del:
    testq %r8, %r8
    jz .LprocessStrf_next
    decq %r8
.LprocessStrf_next:
    incl %ecx
    jmp .LprocessStrforward
.LprocessStrforward_done:
    cmpq %r8, %rsi
    jl .LprocessStrreverse
    movb $46, %al
    ret
.LprocessStrreverse:
    movl %r9d, %ecx
    decl %ecx
.LprocessStrrev_loop:
    testl %ecx, %ecx
    js .LprocessStrout
    movb (%rdi,%rcx,1), %al
    cmpb $35, %al
    je .LprocessStrr_dup
    cmpb $42, %al
    je .LprocessStrr_del
    cmpb $37, %al
    je .LprocessStrr_rev
    # 普通字母：删除末尾一个字符后判断 k 是否就是它
    decq %r8
    cmpq %r8, %rsi
    jne .LprocessStrr_next
    ret
.LprocessStrr_dup:
    # 长度减半；若 k 落在后半段则映射到前半段
    movq %r8, %rax
    shrq $1, %rax
    cmpq %rax, %rsi
    jl .LprocessStrr_dup_set
    subq %rax, %rsi
.LprocessStrr_dup_set:
    movq %rax, %r8
    jmp .LprocessStrr_next
.LprocessStrr_del:
    # 逆操作：长度加一
    incq %r8
    jmp .LprocessStrr_next
.LprocessStrr_rev:
    # 反转：k -> len - 1 - k
    movq %r8, %rax
    decq %rax
    subq %rsi, %rax
    movq %rax, %rsi
.LprocessStrr_next:
    decl %ecx
    jmp .LprocessStrrev_loop
.LprocessStrout:
    movb $46, %al
    ret
    .section .note.GNU-stack,"",@progbits

