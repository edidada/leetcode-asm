# LeetCode 1640. Check Array Formation Through Concatenation
# bool canFormArray(int *arr, int arrSize, int **pieces, int piecesSize,
#                   int *piecesColSize)
# 依次处理 arr：找到首元素等于 arr[i] 的 piece，验证后续元素连续匹配后跳过整段。
#
# System V AMD64 ABI: rdi = arr, esi = arrSize, rdx = pieces,
#                     ecx = piecesSize, r8 = piecesColSize

    .text
    .globl  canFormArray
    .type   canFormArray, @function
canFormArray:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    xorl    %r9d, %r9d              # i
.Lcf_outer:
    cmpl    %esi, %r9d
    jge     .Lcf_true
    movl    (%rdi,%r9,4), %r12d
    xorl    %r10d, %r10d            # piece 下标
.Lcf_search:
    cmpl    %ecx, %r10d
    jge     .Lcf_false
    movq    (%rdx,%r10,8), %rax
    cmpl    %r12d, (%rax)
    je      .Lcf_found_piece
    incl    %r10d
    jmp     .Lcf_search

.Lcf_found_piece:
    movq    %rax, %r11
    movl    (%r8,%r10,4), %eax      # piece 长度
    xorl    %ebx, %ebx              # k
.Lcf_verify:
    cmpl    %eax, %ebx
    jge     .Lcf_advance
    movl    %r9d, %r13d
    addl    %ebx, %r13d
    cmpl    %esi, %r13d
    jge     .Lcf_false
    movl    (%rdi,%r13,4), %r13d
    cmpl    (%r11,%rbx,4), %r13d
    jne     .Lcf_false
    incl    %ebx
    jmp     .Lcf_verify
.Lcf_advance:
    addl    %eax, %r9d
    jmp     .Lcf_outer

.Lcf_true:
    movl    $1, %eax
    jmp     .Lcf_ret
.Lcf_false:
    xorl    %eax, %eax
.Lcf_ret:
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   canFormArray, .-canFormArray

    .section .note.GNU-stack,"",@progbits