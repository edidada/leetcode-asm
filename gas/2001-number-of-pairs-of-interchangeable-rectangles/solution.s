# LeetCode 2001. Number of Pairs of Interchangeable Rectangles
# long long interchangeableRectangles(int **rectangles, int rectanglesSize,
#                                    int *rectanglesColSize)
# 用 gcd 把每个矩形约分成最简比例，排序后统计相同比例的组，
# 每组内两两配对，累加 C(k, 2)。
#
# System V AMD64 ABI: rdi = rectangles, esi = rectanglesSize, rdx = rectanglesColSize

    .text
    .globl  interchangeableRectangles
    .type   interchangeableRectangles, @function
interchangeableRectangles:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %rbx              # rectangles
    movl    %esi, %r12d             # n
    leaq    rect_pairs(%rip), %r15
    xorl    %r13d, %r13d

.Lir_reduce:
    cmpl    %r12d, %r13d
    jge     .Lir_sort
    movq    (%rbx,%r13,8), %r14
    movl    (%r14), %edi
    movl    4(%r14), %esi
    call    .Lgcd
    movl    %eax, %ecx              # g
    movl    (%r14), %eax
    xorl    %edx, %edx
    divl    %ecx
    movl    %eax, %r8d              # reduced width
    movl    4(%r14), %eax
    xorl    %edx, %edx
    divl    %ecx
    leal    (%r13,%r13), %edx
    movl    %r8d, (%r15,%rdx,4)
    movl    %eax, 4(%r15,%rdx,4)
    incl    %r13d
    jmp     .Lir_reduce

.Lir_sort:
    leaq    rect_pairs(%rip), %rdi
    movl    %r12d, %esi
    call    .Lpair_sort

    leaq    rect_pairs(%rip), %rbx
    xorl    %r8d, %r8d              # total pairs (64-bit)
    xorl    %ecx, %ecx              # run start
.Lir_count:
    cmpl    %r12d, %ecx
    jge     .Lir_done
    movl    %ecx, %edx
    incl    %edx                    # run end (exclusive)
.Lir_run:
    cmpl    %r12d, %edx
    jge     .Lir_run_done
    movq    (%rbx,%rcx,8), %rax
    cmpq    (%rbx,%rdx,8), %rax
    jne     .Lir_run_done
    incl    %edx
    jmp     .Lir_run
.Lir_run_done:
    movl    %edx, %eax
    subl    %ecx, %eax              # run length
    movslq  %eax, %rax
    movq    %rax, %r9
    decq    %r9
    imulq   %r9, %rax
    shrq    $1, %rax                # C(len, 2)
    addq    %rax, %r8
    movl    %edx, %ecx
    jmp     .Lir_count
.Lir_done:
    movq    %r8, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   interchangeableRectangles, .-interchangeableRectangles

# int gcd(int a, int b)   rdi = a, esi = b，返回 eax
.Lgcd:
    movl    %edi, %eax
    movl    %esi, %ecx
.Lgcd_loop:
    testl   %ecx, %ecx
    jz      .Lgcd_done
    xorl    %edx, %edx
    divl    %ecx
    movl    %ecx, %eax
    movl    %edx, %ecx
    jmp     .Lgcd_loop
.Lgcd_done:
    ret

# void pair_sift(int *a, int start, int end)   每个元素是 (w, h)
.Lpair_sift:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %rbx
    movl    %esi, %r12d
    movl    %edx, %r13d
    movl    (%rbx,%r12,8), %r14d
    movl    4(%rbx,%r12,8), %r15d

.Lps_loop:
    leal    1(%r12,%r12), %eax
    cmpl    %r13d, %eax
    jge     .Lps_place
    movl    %eax, %esi              # best child = left
    leal    1(%rax), %edi
    cmpl    %r13d, %edi
    jge     .Lps_have_child
    movslq  (%rbx,%rdi,8), %r8      # right w
    movslq  4(%rbx,%rdi,8), %r9     # right h
    movslq  (%rbx,%rsi,8), %r10     # left w
    movslq  4(%rbx,%rsi,8), %r11    # left h
    movq    %r8, %rax
    imulq   %r11, %rax              # right w * left h
    movq    %r10, %rdx
    imulq   %r9, %rdx               # left w * right h
    cmpq    %rdx, %rax
    jle     .Lps_have_child
    movl    %edi, %esi
.Lps_have_child:
    movslq  (%rbx,%rsi,8), %r8      # child w
    movslq  4(%rbx,%rsi,8), %r9     # child h
    movq    %r8, %rax
    imulq   %r15, %rax              # child w * root h
    movq    %r14, %rdx
    imulq   %r9, %rdx               # root w * child h
    cmpq    %rdx, %rax
    jle     .Lps_place
    movq    (%rbx,%rsi,8), %rax
    movq    %rax, (%rbx,%r12,8)
    movl    %esi, %r12d
    jmp     .Lps_loop

.Lps_place:
    movl    %r14d, (%rbx,%r12,8)
    movl    %r15d, 4(%rbx,%r12,8)
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

# void pair_sort(int *a, int n)
.Lpair_sort:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %rbx
    movl    %esi, %r12d
    cmpl    $2, %r12d
    jl      .Lps_done
    movl    %r12d, %r13d
    shrl    $1, %r13d
    decl    %r13d
.Lps_build:
    movq    %rbx, %rdi
    movl    %r13d, %esi
    movl    %r12d, %edx
    call    .Lpair_sift
    decl    %r13d
    jns     .Lps_build
    movl    %r12d, %r13d
    decl    %r13d
.Lps_extract:
    movq    (%rbx), %rax
    movq    (%rbx,%r13,8), %rcx
    movq    %rcx, (%rbx)
    movq    %rax, (%rbx,%r13,8)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r13d, %edx
    call    .Lpair_sift
    decl    %r13d
    jnz     .Lps_extract
.Lps_done:
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

    .bss
    .align  4
rect_pairs:
    .zero   800000

    .section .note.GNU-stack,"",@progbits