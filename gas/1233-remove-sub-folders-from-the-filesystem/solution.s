# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1233. Remove Sub-Folders from the Filesystem
    # char*** removeSubfolders(char** folder, int folderSize, int* returnSize)
    #
    # 先按字典序排序，再顺序扫描：若当前串以「上一个保留的串 + '/'」开头，则它是子目录。
    .text
    # int str_cmp(const void* a, const void* b) —— 比较 *(char**)a 与 *(char**)b
str_cmp:
    pushq %rbx
    movq (%rdi), %rbx
    movq (%rsi), %rdx
.Lstr_cmpl:
    movzbl (%rbx), %eax
    movzbl (%rdx), %ecx
    cmpl %ecx, %eax
    jne .Lstr_cmpd
    testl %eax, %eax
    jz .Lstr_cmpd
    incq %rbx
    incq %rdx
    jmp .Lstr_cmpl
.Lstr_cmpd:
    subl %ecx, %eax
    popq %rbx
    ret
    # char* str_dup(char* s)
str_dup:
    pushq %rbx
    pushq %r12
    pushq %r13
    movq %rdi, %rbx
    xorl %eax, %eax
.Lstr_duplen:
    cmpb $0, (%rbx,%rax,1)
    je .Lstr_dupgot
    incq %rax
    jmp .Lstr_duplen
.Lstr_dupgot:
    leaq 1(%rax), %r12
    movq %r12, %rdi
    call malloc@PLT
    movq %rax, %r13
    movq %rax, %rdi
    movq %rbx, %rsi
    movq %r12, %rcx
    rep movsb
    movq %r13, %rax
    popq %r13
    popq %r12
    popq %rbx
    ret
    .globl removeSubfolders
removeSubfolders:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx  # folder
    movl %esi, %r12d  # folderSize
    movq %rdx, %r13  # returnSize
    movslq %r12d, %rdi
    shlq $3, %rdi
    call malloc@PLT
    movq %rax, %r14  # 指针数组（排序用）
    xorl %ecx, %ecx
.LremoveSubfolderscp:
    cmpl %r12d, %ecx
    jge .LremoveSubfoldersgo
    movq (%rbx,%rcx,8), %rax
    movq %rax, (%r14,%rcx,8)
    incl %ecx
    jmp .LremoveSubfolderscp
.LremoveSubfoldersgo:
    movq %r14, %rdi
    movslq %r12d, %rsi
    movl $8, %edx
    leaq str_cmp(%rip), %rcx
    call qsort@PLT
    movslq %r12d, %rdi
    shlq $3, %rdi
    call malloc@PLT
    movq %rax, %r15  # 输出数组
    movq (%r14), %rdi
    call str_dup
    movq %rax, (%r15)
    movl $1, %ebp  # 已保留个数
    movq (%r14), %rbx  # prev
.LremoveSubfoldersli:
    cmpl $1, %r12d
    jle .LremoveSubfoldersfini
    addq $8, %r14
    decl %r12d
    movq (%r14), %rdi  # s
    movq %rbx, %rsi  # prev
    xorl %ecx, %ecx
.LremoveSubfolderspc:
    movb (%rsi,%rcx,1), %al
    testb %al, %al
    jz .LremoveSubfolderspfx
    cmpb (%rdi,%rcx,1), %al
    jne .LremoveSubfolderskeep
    incl %ecx
    jmp .LremoveSubfolderspc
.LremoveSubfolderspfx:
    cmpb $47, (%rdi,%rcx,1)
    je .LremoveSubfoldersli  # 是子目录，跳过
.LremoveSubfolderskeep:
    movq (%r14), %rdi
    call str_dup
    movslq %ebp, %rcx
    movq %rax, (%r15,%rcx,8)
    incl %ebp
    movq (%r14), %rbx
    jmp .LremoveSubfoldersli
.LremoveSubfoldersfini:
    movl %ebp, (%r13)
    movl $8, %edi
    call malloc@PLT
    movq %r15, (%rax)
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

