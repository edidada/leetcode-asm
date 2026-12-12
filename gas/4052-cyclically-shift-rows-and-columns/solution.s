# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 4052. Cyclically Shift Rows and Columns
    # int **cyclicShift(int n, int **grid, int gridSize, int *gridColSize, int *rowShift, int rowShiftSize,
    #                   int *colShift, int colShiftSize, int *returnSize, int **returnColumnSizes)
    # 第一步按 rowShift 把第 i 行整体左移，第二步按 colShift 把第 j 列整体上移。
    #
    # System V AMD64 ABI: edi = n, rsi = grid, edx = gridSize, rcx = gridColSize,
    #                     r8 = rowShift, r9d = rowShiftSize, [rsp+8] = colShift,
    #                     [rsp+16] = colShiftSize, [rsp+24] = returnSize, [rsp+32] = returnColumnSizes
    .equ NMAX, 200
    .bss
    .balign 16
cs_tmp:
    .zero NMAX*NMAX * 4
cs_out:
    .zero NMAX*NMAX * 4
cs_rows:
    .zero 200 * 8
cs_cols:
    .zero 200 * 4
    .text
    .globl cyclicShift
cyclicShift:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %edi, %r12d  # n
    movq %rsi, %r13  # grid
    movq %r8, %r14  # rowShift
    movq 56(%rsp), %r15  # colShift（6 次 push 后偏移 48 + 8）
    movq 72(%rsp), %rbx  # returnSize
    movq 80(%rsp), %rbp  # returnColumnSizes
    # ---- 第一步：行左移 ----
    xorl %ecx, %ecx  # i
.LcyclicShiftrowloop:
    cmpl %r12d, %ecx
    jge .LcyclicShiftcolloopinit
    movslq %ecx, %rax
    movq (%r13,%rax,8), %rsi  # grid[i]
    movl (%r14,%rax,4), %r9d  # rowShift[i]
    # k = rowShift[i] % n
    movl %r9d, %eax
    xorl %edx, %edx
    divl %r12d
    movl %edx, %r9d  # k
    movslq %ecx, %rax
    imulq $200, %rax, %rax
    leaq cs_tmp(%rip), %r8
    leaq (%r8,%rax,4), %r8  # tmp[i]
    xorl %edx, %edx  # j
.LcyclicShiftrowcol:
    cmpl %r12d, %edx
    jge .LcyclicShiftnextrow
    movl %edx, %eax
    subl %r9d, %eax
    jge .LcyclicShiftnonneg
    addl %r12d, %eax
.LcyclicShiftnonneg:
    movslq %eax, %rax
    movslq %edx, %r10
    movl (%rsi,%r10,4), %r11d
    movl %r11d, (%r8,%rax,4)
    incl %edx
    jmp .LcyclicShiftrowcol
.LcyclicShiftnextrow:
    incl %ecx
    jmp .LcyclicShiftrowloop
    # ---- 第二步：列上移 ----
.LcyclicShiftcolloopinit:
    xorl %ecx, %ecx  # j
.LcyclicShiftcolloop:
    cmpl %r12d, %ecx
    jge .LcyclicShiftfill
    movslq %ecx, %rax
    movl (%r15,%rax,4), %r9d  # colShift[j]（== [rsp+56]）
    movl %r9d, %eax
    xorl %edx, %edx
    divl %r12d
    movl %edx, %r9d  # k
    xorl %edx, %edx  # i
.LcyclicShiftcolrow:
    cmpl %r12d, %edx
    jge .LcyclicShiftnextcol
    # out[(i - k + n) % n][j] = tmp[i][j]
    movl %edx, %eax
    subl %r9d, %eax
    jge .LcyclicShiftrnonneg
    addl %r12d, %eax
.LcyclicShiftrnonneg:
    movslq %eax, %rax  # 目标行
    imulq $200, %rax, %rax
    movslq %edx, %r10
    imulq $200, %r10, %r10
    addq %rcx, %r10
    leaq cs_tmp(%rip), %r8
    movl (%r8,%r10,4), %r11d
    movslq %ecx, %r10
    addq %rax, %r10
    leaq cs_out(%rip), %r8
    movl %r11d, (%r8,%r10,4)
    incl %edx
    jmp .LcyclicShiftcolrow
.LcyclicShiftnextcol:
    incl %ecx
    jmp .LcyclicShiftcolloop
.LcyclicShiftfill:
    movl %r12d, (%rbx)
    leaq cs_rows(%rip), %r8
    leaq cs_cols(%rip), %r9
    leaq cs_out(%rip), %r10
    xorl %ecx, %ecx
.LcyclicShiftfillloop:
    cmpl %r12d, %ecx
    jge .LcyclicShiftret
    movslq %ecx, %rax
    imulq $200, %rax, %rax
    shlq $2, %rax
    leaq (%r10,%rax,1), %rdx
    movq %rdx, (%r8,%rcx,8)
    movl %r12d, (%r9,%rcx,4)
    incl %ecx
    jmp .LcyclicShiftfillloop
.LcyclicShiftret:
    movq %r9, (%rbp)
    movq %r8, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

