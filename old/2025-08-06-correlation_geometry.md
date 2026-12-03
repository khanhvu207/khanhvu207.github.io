---
layout: posts
title: A geometric interpretation of statistical correlation and financial beta 
usemathjax: true
published: true
---

My mental picture of Pearson correlation is simply a cosine similarity between two vectors.
To see this, recall that the empirical correlation between two zero-mean random variables $\mathbf{X}$ and $\mathbf{Y}$ is computed as

$$
r_{XY} := \text{empCorr}(\mathbf{X}, \mathbf{Y}) = \frac{\sum_{i=1}^n X_i Y_i}{\sqrt{\sum_{i=1}^n X_i^2} \sqrt{\sum_{i=1}^n Y_i^2}},
$$

where $X_1, X_2, \ldots, X_n$ and $Y_1, Y_2, \ldots, Y_n$ are zero-centered realizations of $\mathbf{X}$ and $\mathbf{Y}$ respectively, and $n$ is the number of samples.
If we write this in vector notation, where

$$
\begin{align}
\vec{X} &= \begin{bmatrix} X_1, X_2, \ldots, X_n \end{bmatrix}^\top \in \mathbb{R}^{n}, \\
\vec{Y} &= \begin{bmatrix} Y_1, Y_2, \ldots, Y_n \end{bmatrix}^\top \in \mathbb{R}^{n},
\end{align}
$$

then the empirical correlation is nothing but a cosine similarity between $\vec{X}$ and $\vec{Y}$:

$$
r_{XY} = \frac{\left<\vec{X}, \vec{Y}\right>}{\|\vec{X}\|_2 \|\vec{Y}\|_2} = \cos(\theta),
$$

with $\theta$ being the angle between the two vectors $\vec{X}$ and $\vec{Y}$.
The cosine similarity above indeed respects the fact that $r_{XY} \in [-1, 1]$.
When $\theta = 90^\circ$, we have $r_{XY} = 0$, meaning that the two vectors are orthogonal and there is no correlation.

