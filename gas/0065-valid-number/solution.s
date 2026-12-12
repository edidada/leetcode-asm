# LeetCode 65. Valid Number
# bool isNumber(char *s)

    .text
    .globl isNumber
    .type isNumber, @function
isNumber:
    pushq   %rbx
    pushq   %r12
    pushq   %r13

    movq    %rdi, %r12
    xorl    %ecx, %ecx
.Lvn_lead:
    movslq  %ecx, %rax
    cmpb    $32, (%r12,%rax)
    jne     .Lvn_body
    incl    %ecx
    jmp     .Lvn_lead
.Lvn_body:
    movl    %ecx, %r8d
.Lvn_end:
    movslq  %r8d, %rax
    cmpb    $0, (%r12,%rax)
    je      .Lvn_end_done
    incl    %r8d
    jmp     .Lvn_end
.Lvn_end_done:
.Lvn_trim:
    cmpl    %ecx, %r8d
    jle     .Lvn_scan
    movslq  %r8d, %rax
    cmpb    $32, -1(%r12,%rax)
    jne     .Lvn_scan
    decl    %r8d
    jmp     .Lvn_trim

.Lvn_scan:
    cmpl    %ecx, %r8d
    jle     .Lvn_bad
    xorl    %ebx, %ebx
.Lvn_each:
    cmpl    %r8d, %ecx
    jge     .Lvn_accept
    movslq  %ecx, %rax
    movzbl  (%r12,%rax), %edx

    cmpl    $0, %ebx
    je      .Lvn_s0
    cmpl    $1, %ebx
    je      .Lvn_s1
    cmpl    $2, %ebx
    je      .Lvn_s2
    cmpl    $3, %ebx
    je      .Lvn_s3
    cmpl    $4, %ebx
    je      .Lvn_s4
    cmpl    $5, %ebx
    je      .Lvn_s5
    cmpl    $6, %ebx
    je      .Lvn_s6
    cmpl    $7, %ebx
    je      .Lvn_s7
    jmp     .Lvn_s8

.Lvn_s0:
    cmpl    $43, %edx
    je      .Lvn_to1
    cmpl    $45, %edx
    je      .Lvn_to1
    call    .Lvn_isdigit
    jc      .Lvn_to2
    cmpl    $46, %edx
    je      .Lvn_to4
    jmp     .Lvn_bad
.Lvn_s1:
    call    .Lvn_isdigit
    jc      .Lvn_to2
    cmpl    $46, %edx
    je      .Lvn_to4
    jmp     .Lvn_bad
.Lvn_s2:
    call    .Lvn_isdigit
    jc      .Lvn_stay
    cmpl    $46, %edx
    je      .Lvn_to3
    cmpl    $101, %edx
    je      .Lvn_to6
    cmpl    $69, %edx
    je      .Lvn_to6
    jmp     .Lvn_bad
.Lvn_s3:
    call    .Lvn_isdigit
    jc      .Lvn_to5
    cmpl    $101, %edx
    je      .Lvn_to6
    cmpl    $69, %edx
    je      .Lvn_to6
    jmp     .Lvn_bad
.Lvn_s4:
    call    .Lvn_isdigit
    jc      .Lvn_to5
    jmp     .Lvn_bad
.Lvn_s5:
    call    .Lvn_isdigit
    jc      .Lvn_stay
    cmpl    $101, %edx
    je      .Lvn_to6
    cmpl    $69, %edx
    je      .Lvn_to6
    jmp     .Lvn_bad
.Lvn_s6:
    cmpl    $43, %edx
    je      .Lvn_to7
    cmpl    $45, %edx
    je      .Lvn_to7
    call    .Lvn_isdigit
    jc      .Lvn_to8
    jmp     .Lvn_bad
.Lvn_s7:
    call    .Lvn_isdigit
    jc      .Lvn_to8
    jmp     .Lvn_bad
.Lvn_s8:
    call    .Lvn_isdigit
    jc      .Lvn_stay
    jmp     .Lvn_bad

.Lvn_stay:
    incl    %ecx
    jmp     .Lvn_each
.Lvn_to1:
    movl    $1, %ebx
    incl    %ecx
    jmp     .Lvn_each
.Lvn_to2:
    movl    $2, %ebx
    incl    %ecx
    jmp     .Lvn_each
.Lvn_to3:
    movl    $3, %ebx
    incl    %ecx
    jmp     .Lvn_each
.Lvn_to4:
    movl    $4, %ebx
    incl    %ecx
    jmp     .Lvn_each
.Lvn_to5:
    movl    $5, %ebx
    incl    %ecx
    jmp     .Lvn_each
.Lvn_to6:
    movl    $6, %ebx
    incl    %ecx
    jmp     .Lvn_each
.Lvn_to7:
    movl    $7, %ebx
    incl    %ecx
    jmp     .Lvn_each
.Lvn_to8:
    movl    $8, %ebx
    incl    %ecx
    jmp     .Lvn_each

.Lvn_accept:
    cmpl    $2, %ebx
    je      .Lvn_ok
    cmpl    $3, %ebx
    je      .Lvn_ok
    cmpl    $5, %ebx
    je      .Lvn_ok
    cmpl    $8, %ebx
    je      .Lvn_ok
.Lvn_bad:
    xorl    %eax, %eax
    jmp     .Lvn_out
.Lvn_ok:
    movl    $1, %eax
.Lvn_out:
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

# 输入 edx，进位标志 1 表示数字
.Lvn_isdigit:
    movl    %edx, %r9d
    subl    $48, %r9d
    cmpl    $9, %r9d
    jbe     .Lvn_dig_yes
    clc
    ret
.Lvn_dig_yes:
    stc
    ret
    .size isNumber, .-isNumber

    .section .note.GNU-stack,"",@progbits
