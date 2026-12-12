# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3692. Majority Frequency Characters
    # char *majorityFrequencyGroup(char *s)
    # 统计每个字母的频率后按频率分组，取“字母个数最多”的频率组；数量并列时取频率更大的一组。
    #
    # System V AMD64 ABI
    .bss
    .balign 8
mf_cnt:
    .zero 26 * 4
mf_grp:
    .zero 110 * 4
mf_out:
    .zero 32 * 1
    .text
    .globl majorityFrequencyGroup
majorityFrequencyGroup:
    leaq mf_cnt(%rip), %r8
    leaq mf_grp(%rip), %r11
    xorl %ecx, %ecx
.LmajorityFrequencyGroupzero:
    cmpl $26, %ecx
    jge .LmajorityFrequencyGroupzero_grp
    movl $0, (%r8,%rcx,4)
    incl %ecx
    jmp .LmajorityFrequencyGroupzero
.LmajorityFrequencyGroupzero_grp:
    xorl %ecx, %ecx
.LmajorityFrequencyGroupzg:
    cmpl $110, %ecx
    jge .LmajorityFrequencyGroupcount
    movl $0, (%r11,%rcx,4)
    incl %ecx
    jmp .LmajorityFrequencyGroupzg
.LmajorityFrequencyGroupcount:
    xorl %ecx, %ecx
.LmajorityFrequencyGroupcnt:
    movzbl (%rdi,%rcx,1), %eax
    testb %al, %al
    jz .LmajorityFrequencyGroupgroup
    subl $97, %eax
    incl (%r8,%rax,4)
    incl %ecx
    jmp .LmajorityFrequencyGroupcnt
.LmajorityFrequencyGroupgroup:
    xorl %ecx, %ecx
.LmajorityFrequencyGroupgrp:
    cmpl $26, %ecx
    jge .LmajorityFrequencyGrouppick
    movl (%r8,%rcx,4), %eax
    testl %eax, %eax
    jz .LmajorityFrequencyGroupgrp_next
    incl (%r11,%rax,4)
.LmajorityFrequencyGroupgrp_next:
    incl %ecx
    jmp .LmajorityFrequencyGroupgrp
.LmajorityFrequencyGrouppick:
    movl $1, %r9d
    xorl %r10d, %r10d
    movl $1, %ecx
.LmajorityFrequencyGrouppk:
    cmpl $110, %ecx
    jge .LmajorityFrequencyGroupemit_setup
    movl (%r11,%rcx,4), %eax
    cmpl %r10d, %eax
    jl .LmajorityFrequencyGrouppk_next
    jg .LmajorityFrequencyGrouppk_new
    movl %ecx, %r9d
    jmp .LmajorityFrequencyGrouppk_next
.LmajorityFrequencyGrouppk_new:
    movl %ecx, %r9d
    movl %eax, %r10d
.LmajorityFrequencyGrouppk_next:
    incl %ecx
    jmp .LmajorityFrequencyGrouppk
.LmajorityFrequencyGroupemit_setup:
    leaq mf_out(%rip), %r11
    xorl %ecx, %ecx
    xorl %edx, %edx
.LmajorityFrequencyGroupemit:
    cmpl $26, %ecx
    jge .LmajorityFrequencyGroupdone
    movl (%r8,%rcx,4), %eax
    cmpl %r9d, %eax
    jne .LmajorityFrequencyGroupemit_next
    movl %ecx, %eax
    addl $97, %eax
    movb %al, (%r11,%rdx,1)
    incl %edx
.LmajorityFrequencyGroupemit_next:
    incl %ecx
    jmp .LmajorityFrequencyGroupemit
.LmajorityFrequencyGroupdone:
    movb $0, (%r11,%rdx,1)
    movq %r11, %rax
    ret
    .section .note.GNU-stack,"",@progbits

