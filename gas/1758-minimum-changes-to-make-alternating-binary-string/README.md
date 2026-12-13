# 1758. Minimum Changes To Make Alternating Binary String

交替串只有两种形态：以 `0` 开头或以 `1` 开头，两者不符位置数之和等于串长，故只统计一种再取 `min(cnt, n-cnt)`。

- 静态区：无。
- 关键实现：`esi = (i & 1) + '0'` 生成期望字符；循环结束后 `n - cnt` 即另一种模式的开销。
- 边界：空串返回 0；单字符无需修改。
- 复杂度：时间 `O(n)`，空间 `O(1)`。