# 2657. Find the Prefix Common Array of Two Arrays

[LeetCode](https://leetcode.com/problems/find-the-prefix-common-array-of-two-arrays/)

## 思路

维护 `A`、`B` 各自的已见标记和公共元素计数 `common`。处理第 `i` 个位置：

- 若 `A[i] == B[i]`，`common` 加一；
- 否则分别检查 `A[i]` 是否已在 `B` 中出现、`B[i]` 是否已在 `A` 中出现，是则加分，然后标记。

`result[i] = common`。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
