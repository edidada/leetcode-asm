# LeetCode 2399. Check Distances Between Same Letters
# bool checkDistances(char *s, int *distance, int distanceSize)
# 记录每个字母第一次出现的下标；第二次出现时检查间隔是否等于 distance。
# 间隔 = 第二次下标 - 第一次下标 - 1。
#
# System V AMD64 ABI: rdi = s, rsi = distance, edx = distanceSize, 返回值 eax

    .text
    .globl  checkDistances
    .type   checkDistances, @function
checkDistances:
    leaq    checkdist_first(%rip), %r8
    xorl    %ecx, %ecx
.Lcd_zero:
    cmpl    $26, %ecx
    jge     .Lcd_scan
    movl    $-1, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lcd_zero

.Lcd_scan:
    xorl    %ecx, %ecx              # string index
.Lcd_scan_loop:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Lcd_true
    subl    $97, %eax               # 'a'
    cmpl    $-1, (%r8,%rax,4)
    jne     .Lcd_second

    movl    %ecx, (%r8,%rax,4)
    incl    %ecx
    jmp     .Lcd_scan_loop

.Lcd_second:
    movl    (%r8,%rax,4), %r9d
    movl    %ecx, %r10d
    subl    %r9d, %r10d
    decl    %r10d                   # gap
    cmpl    %r10d, (%rsi,%rax,4)
    jne     .Lcd_false
    incl    %ecx
    jmp     .Lcd_scan_loop

.Lcd_true:
    movl    $1, %eax
    ret

.Lcd_false:
    xorl    %eax, %eax
    ret
    .size   checkDistances, .-checkDistances

    .bss
    .align  4
checkdist_first:
    .zero   104

    .section .note.GNU-stack,"",@progbits