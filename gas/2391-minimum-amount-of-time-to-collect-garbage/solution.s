# LeetCode 2391. Minimum Amount of Time to Collect Garbage
# int garbageCollection(char **garbage, int garbageSize, int *travel, int travelSize)
# 总时间 = 所有垃圾的收集时间（每个字符 1 分钟）
#        + 每种垃圾各自到达它最后出现位置的行驶时间。
# 一次扫描记录三种垃圾最后出现房屋之前的累计行驶时间，最后相加。
#
# System V AMD64 ABI: rdi = garbage, esi = garbageSize, rdx = travel,
#                     ecx = travelSize, 返回值 eax

    .text
    .globl  garbageCollection
    .type   garbageCollection, @function
garbageCollection:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdx, %r14              # travel
    movl    %ecx, %r15d             # travelSize
    xorl    %eax, %eax              # total garbage chars
    xorl    %r8d, %r8d              # travel time before current house
    xorl    %r9d, %r9d              # travel for last 'M'
    xorl    %r10d, %r10d            # travel for last 'P'
    xorl    %r11d, %r11d            # travel for last 'G'
    xorl    %r12d, %r12d            # house index
.Lgc_house:
    cmpl    %esi, %r12d
    jge     .Lgc_done
    movq    (%rdi,%r12,8), %r13     # garbage[i]
    xorl    %ecx, %ecx
.Lgc_chars:
    movzbl  (%r13,%rcx), %ebx
    testb   %bl, %bl
    jz      .Lgc_chars_done
    incl    %eax
    cmpb    $77, %bl                # 'M'
    jne     .Lgc_not_m
    movl    %r8d, %r9d
.Lgc_not_m:
    cmpb    $80, %bl                # 'P'
    jne     .Lgc_not_p
    movl    %r8d, %r10d
.Lgc_not_p:
    cmpb    $71, %bl                # 'G'
    jne     .Lgc_next_char
    movl    %r8d, %r11d
.Lgc_next_char:
    incl    %ecx
    jmp     .Lgc_chars
.Lgc_chars_done:
    cmpl    %r15d, %r12d
    jge     .Lgc_no_travel
    movl    (%r14,%r12,4), %ecx
    addl    %ecx, %r8d
.Lgc_no_travel:
    incl    %r12d
    jmp     .Lgc_house
.Lgc_done:
    addl    %r9d, %eax
    addl    %r10d, %eax
    addl    %r11d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   garbageCollection, .-garbageCollection

    .section .note.GNU-stack,"",@progbits