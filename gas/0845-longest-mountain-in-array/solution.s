# LeetCode 845. Longest Mountain in Array
# int longestMountain(int *arr, int arrSize)
#
# 扫描山脚：找到 arr[i-1] < arr[i] > arr[i+1] 的山顶，左右展开取长度。
#
# System V AMD64 ABI: rdi = arr, esi = arrSize, 返回值 eax

    .text
    .globl  longestMountain
    .type   longestMountain, @function
longestMountain:
    xorl    %r8d, %r8d              # 答案
    movl    $1, %r9d                # i
.Llm_loop:
    leal    -1(%rsi), %eax
    cmpl    %eax, %r9d
    jge     .Llm_done
    movslq  %r9d, %rax
    movl    (%rdi,%rax,4), %r10d        # arr[i]
    movl    -4(%rdi,%rax,4), %r11d      # arr[i-1]
    cmpl    %r10d, %r11d
    jge     .Llm_next
    movl    4(%rdi,%rax,4), %ecx        # arr[i+1]
    cmpl    %ecx, %r10d
    jle     .Llm_next

    # 左端点
    movl    %r9d, %ecx
    decl    %ecx
.Llm_left:
    testl   %ecx, %ecx
    jle     .Llm_ldone
    movslq  %ecx, %rax
    movl    (%rdi,%rax,4), %r11d
    movl    -4(%rdi,%rax,4), %r10d
    cmpl    %r11d, %r10d
    jge     .Llm_ldone
    decl    %ecx
    jmp     .Llm_left
.Llm_ldone:
    # 右端点
    movl    %r9d, %edx
    incl    %edx
.Llm_right:
    leal    -1(%rsi), %eax
    cmpl    %eax, %edx
    jge     .Llm_rdone
    movslq  %edx, %rax
    movl    (%rdi,%rax,4), %r11d
    movl    4(%rdi,%rax,4), %r10d
    cmpl    %r11d, %r10d
    jge     .Llm_rdone
    incl    %edx
    jmp     .Llm_right
.Llm_rdone:
    movl    %edx, %r10d
    subl    %ecx, %r10d
    incl    %r10d
    cmpl    %r8d, %r10d
    jle     .Llm_next2
    movl    %r10d, %r8d
.Llm_next2:
    movl    %edx, %r9d
    jmp     .Llm_loop
.Llm_next:
    incl    %r9d
    jmp     .Llm_loop
.Llm_done:
    movl    %r8d, %eax
    ret
    .size   longestMountain, .-longestMountain

    .section .note.GNU-stack,"",@progbits
