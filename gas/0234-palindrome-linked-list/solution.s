# LeetCode 234. Palindrome Linked List
# bool isPalindromeList(struct ListNode *head)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = head, 返回值 al
# 把结点值复制到静态数组后双指针判断回文

    .text
    .globl  isPalindromeList
    .type   isPalindromeList, @function
isPalindromeList:
    leaq    palindrome_list_values(%rip), %r8
    xorl    %ecx, %ecx
.Lpl_copy:
    testq   %rdi, %rdi
    jz      .Lpl_check
    movl    (%rdi), %eax
    movl    %eax, (%r8,%rcx,4)
    incl    %ecx
    movq    8(%rdi), %rdi
    jmp     .Lpl_copy
.Lpl_check:
    xorl    %edx, %edx
    leal    -1(%rcx), %r9d          # 末尾下标
.Lpl_compare:
    cmpl    %r9d, %edx
    jge     .Lpl_true
    movl    (%r8,%rdx,4), %eax
    cmpl    (%r8,%r9,4), %eax
    jne     .Lpl_false
    incl    %edx
    decl    %r9d
    jmp     .Lpl_compare
.Lpl_true:
    movl    $1, %eax
    ret
.Lpl_false:
    xorl    %eax, %eax
    ret
    .size   isPalindromeList, .-isPalindromeList

    .bss
    .align  4
palindrome_list_values:
    .zero   400000

    .section .note.GNU-stack,"",@progbits