# LeetCode 3147. Taking Maximum Energy From the Mystic Dungeon
# int maximumEnergy(int *energy, int energySize, int k)
# 从后往前把相隔 k 的能量累加：energy[i] += energy[i+k]。
# 累加后每个位置就是从该位置出发能获得的总能量，取最大值。
#
# System V AMD64 ABI: rdi = energy, esi = energySize, edx = k

    .text
    .globl  maximumEnergy
    .type   maximumEnergy, @function
maximumEnergy:
    movl    %edx, %r8d              # k
    movl    $0x80000000, %eax       # best = INT_MIN
    movl    %esi, %ecx
    decl    %ecx                    # i = n - 1
.Lme_loop:
    cmpl    $0, %ecx
    jl      .Lme_done
    leal    (%rcx,%r8), %edx        # i + k
    cmpl    %esi, %edx
    jge     .Lme_no_add
    movl    (%rdi,%rdx,4), %r9d
    addl    %r9d, (%rdi,%rcx,4)
.Lme_no_add:
    movl    (%rdi,%rcx,4), %r9d
    cmpl    %eax, %r9d
    jle     .Lme_next
    movl    %r9d, %eax
.Lme_next:
    decl    %ecx
    jmp     .Lme_loop
.Lme_done:
    ret
    .size   maximumEnergy, .-maximumEnergy

    .section .note.GNU-stack,"",@progbits