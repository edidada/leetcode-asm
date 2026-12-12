# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3823. Reverse Letters Then Special Characters in a String
    # char *reverseByType(char *s)
    # 先在所有字母位置内做一次反转，再在所有特殊字符位置内做一次反转。
    #
    # System V AMD64 ABI: rdi = s
    .text
    .globl reverseByType
reverseByType:
    pushq %rbx
    movq %rdi, %rbx  # 返回原指针
    # 求长度
    xorl %ecx, %ecx
.LreverseByTypelen:
    cmpb $0, (%rdi,%rcx,1)
    je .LreverseByTypelen_done
    incl %ecx
    jmp .LreverseByTypelen
.LreverseByTypelen_done:
    movl %ecx, %r8d  # n
    xorl %r9d, %r9d  # 是否「字母类」
.LreverseByTypephase:
    xorl %ecx, %ecx  # 左
    movl %r8d, %edx
    decl %edx  # 右
.LreverseByTypeouter:
    cmpl %edx, %ecx
    jge .LreverseByTypephase_done
.LreverseByTypeli:
    cmpl %edx, %ecx
    jge .LreverseByTypephase_done
    movzbl (%rdi,%rcx,1), %eax
    movl %eax, %esi
    subl $97, %esi
    cmpl $25, %esi
    setbe %al  # al = 1 表示字母
    movzbl %al, %eax
    cmpl %r9d, %eax
    je .LreverseByTypeli_done
    incl %ecx
    jmp .LreverseByTypeli
.LreverseByTypeli_done:
.LreverseByTyperj:
    cmpl %edx, %ecx
    jge .LreverseByTypephase_done
    movzbl (%rdi,%rdx,1), %eax
    movl %eax, %esi
    subl $97, %esi
    cmpl $25, %esi
    setbe %al
    movzbl %al, %eax
    cmpl %r9d, %eax
    je .LreverseByTyperj_done
    decl %edx
    jmp .LreverseByTyperj
.LreverseByTyperj_done:
    cmpl %edx, %ecx
    jge .LreverseByTypephase_done
    movb (%rdi,%rcx,1), %al
    movb (%rdi,%rdx,1), %ah
    movb %ah, (%rdi,%rcx,1)
    movb %al, (%rdi,%rdx,1)
    incl %ecx
    decl %edx
    jmp .LreverseByTypeouter
.LreverseByTypephase_done:
    incl %r9d  # 第二轮：特殊字符
    cmpl $2, %r9d
    jl .LreverseByTypephase
    movq %rbx, %rax
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

