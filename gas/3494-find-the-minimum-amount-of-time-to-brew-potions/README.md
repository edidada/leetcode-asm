# 3494. Find the Minimum Amount of Time to Brew Potions（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-minimum-amount-of-time-to-brew-potions/)

## 思路

每个药水必须连续经过所有巫师，当前巫师完成后立即交给下一个巫师，不能在中途等待。因此第 `j` 个药水的开始时间 `S_j` 必须同时满足所有巫师的空闲约束：

```
S_j = max_i ( S_{j-1} + prefix[i+1] * mana[j-1] - prefix[i] * mana[j] )
```

其中 `prefix` 是 `skill` 的前缀和。最终完成时间为 `S_{m-1} + prefix[n] * mana[m-1]`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * m)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
