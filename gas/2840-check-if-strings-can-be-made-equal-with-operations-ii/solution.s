# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2840. Check if Strings Can be Made Equal With Operations II
    # bool checkStrings(char* s1, char* s2)
    #
    # 操作只交换同奇偶位置上的字符，所以两串在奇数位、偶数位上的字符多重集必须分别相同。
    .bss
cnt2840:
    .zero 104 * 4
    .text
    .globl checkStrings
checkStrings:
    pushq %rbx
    movq %rsi, %rbx
    leaq cnt2840(%rip), %r8
    xorl %ecx, %ecx
.LcheckStringsz:
    cmpl $104, %ecx
    jge .LcheckStringszd
    movl $0, (%r8,%rcx,4)
    incl %ecx
    jmp .LcheckStringsz
.LcheckStringszd:
    xorl %ecx, %ecx
.LcheckStringss1:
    movzbl (%rdi,%rcx,1), %eax
    testl %eax, %eax
    jz .LcheckStringss1d
    subl $97, %eax  # 0..25
    # 偶数位 +0，奇数位 +26
    testl $1, %ecx
    jz .LcheckStringse1
    addl $26, %eax
.LcheckStringse1:
    movslq %eax, %rax
    incl (%r8,%rax,4)
    incl %ecx
    jmp .LcheckStringss1
.LcheckStringss1d:
    xorl %ecx, %ecx
.LcheckStringss2:
    movzbl (%rbx,%rcx,1), %eax
    testl %eax, %eax
    jz .LcheckStringss2d
    subl $97, %eax
    testl $1, %ecx
    jz .LcheckStringse2
    addl $26, %eax
.LcheckStringse2:
    movslq %eax, %rax
    decl (%r8,%rax,4)
    incl %ecx
    jmp .LcheckStringss2
.LcheckStringss2d:
    xorl %ecx, %ecx
.LcheckStringschk:
    cmpl $104, %ecx
    jge .LcheckStringsyes
    movslq %ecx, %rdx
    cmpl $0, (%r8,%rdx,4)
    jne .LcheckStringsno
    incl %ecx
    jmp .LcheckStringschk
.LcheckStringsyes:
    movl $1, %eax
    popq %rbx
    ret
.LcheckStringsno:
    xorl %eax, %eax
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

