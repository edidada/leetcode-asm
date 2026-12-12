# 3547. Maximum Sum of Edge Values in a Graph（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-sum-of-edge-values-in-a-graph/)

## 思路

图连通且每个节点度数至多 2，因此整体只能是一条链或一个环。为了让边值之和最大，大的数应尽量相邻。

沿链/环把数值按“大、次大、大、次大”的锯齿顺序排列最优，可以用一个双端窗口计算：

```
a = b = n
for v = n-1 .. 1:
    score += a * v
    a = b
    b = v
若是环: score += a * b
```

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + edgesSize)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
