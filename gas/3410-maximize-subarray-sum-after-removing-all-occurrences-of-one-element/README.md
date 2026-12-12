# 3410. Maximize Subarray Sum After Removing All Occurrences of One Element（GAS 版）

[LeetCode](https://leetcode.com/problems/maximize-subarray-sum-after-removing-all-occurrences-of-one-element/)

## 思路

记前缀和 `P[i]`。删掉值 `v` 后，子数组 `(j, i]` 的和为

```
(P[i] - v * cnt_v(i)) - (P[j] - v * cnt_v(j))
```

其中 `cnt_v(x)` 是前 `x` 个元素里 `v` 的出现次数。令
`Q_v(x) = P[x] - v * cnt_v(x)`，问题变成对每个 `v` 求 `Q_v` 的最大差分。

扫描时维护：

```
low2v[v] = min(low2v[v], low) + v
low2     = min(low2, low2v[v])
low      = min(low, P[i])
```

答案即 `P[i] - min(low, low2)`。以 `v` 为下标的状态通过“排序去重 + 二分定位”
放在数组里，避免哈希表。全程使用 64 位整数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
