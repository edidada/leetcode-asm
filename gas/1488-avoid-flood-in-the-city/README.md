# 1488. Avoid Flood in The City（GAS 版）

[LeetCode](https://leetcode.com/problems/avoid-flood-in-the-city/)

## 思路

哈希表记录每个湖"上一次下雨的日子"，并查集记录"下一个可用的晴天"。

- 初始化：晴天 `parent[i] = i`，非晴天 `parent[i] = i + 1`（这样 `find` 会自动跳过非晴天）。
- 遇到雨天湖 `x`：若 `x` 之前下过雨，取 `d = find(last[x] + 1)`，它必须是 `d < i` 的晴天，否则必然淹水返回空数组。把这一天抽干（`ans[d] = x`），并 `parent[d] = find(d + 1)`；随后更新 `last[x] = i`。
- 未被使用的晴天最终填任意湖（填 `1`）。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n α(n))
- 空间：O(n)

实现细节：哈希表用开放寻址、乘性哈希；每次调用先清空哈希表，避免多次调用之间串状态。

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
