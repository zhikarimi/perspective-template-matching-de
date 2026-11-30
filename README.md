# Perspective Template Matching by Differential Evolution

A MATLAB implementation and course report/presentation exploring Differential Evolution (DE) for template matching, inspired by **"Perspective Template Matching by Differential Evolution Introducing the Group Remaking"** (Sato et al., 2020)[cite: 1, 11, 14].

## Project Overview

Developed for the **Evolutionary Computing** course under the supervision of **Dr. Samaneh Yazdani**, in collaboration with **Rasoul Ghashghaei**, **Mohammad Takaloo**, and **Zhiwar Karimi**[cite: 14]. The repository combines modularized MATLAB functions for evolutionary template matching with the team's report, slide deck, and study notes on the reference paper[cite: 11, 12, 13, 14].

## Reference Paper & Core Concepts

- **Reference:** Junya Sato, Takayoshi Yamada, Kazuaki Ito, and Takuya Akashi, *"Perspective Template Matching by Differential Evolution Introducing the Group Remaking,"* *IEEJ Transactions on Electrical and Electronic Engineering*, Vol. 15, No. 6, pp. 918–927, 2020[cite: 1].
- **Key Challenges in Perspective Template Matching:** High degrees of freedom (up to 8 DoF for full perspective projection), non-separable parameters, differing parameter scales, and local optima in low-texture or repetitive regions[cite: 1, 2, 5, 8].
- **Group Remaking DE Concepts:** Divides the population into exploitation (local search) and exploration (global search) groups, adapts group sizes, remakes/migrates exploitation individuals when the best solution updates, and re-initializes `F` and `CR` when trial vector generation fails to improve fitness[cite: 1, 4, 5, 6].

## Codebase (`src/`)

- `src/main_template_matching.m`: Entry script that loads `source.jpg` and `template.jpg`, converts them to grayscale, sets DE hyperparameters (`numIterations`, `populationSize`, `mutationFactor`, `crossoverProbability`, `searchBounds`), runs optimization, and visualizes the transformed template alongside the source image[cite: 11].
- `src/differential_evolution_match.m`: Implements DE optimization with boundary clamping, `rand/1` mutation, binomial crossover, and elitist replacement[cite: 4, 11].
- `src/perspective_cost.m`: Computes the squared pixel-difference cost between the transformed template and grayscale source image[cite: 11].
- `src/apply_perspective_transform.m`: Builds the transformation matrix (`tx`, `ty`, `theta`) and warps the template onto the target image reference frame[cite: 11].

## Project Structure

```text
.
├── .gitignore
├── README.md
├── src/
│   ├── main_template_matching.m
│   ├── differential_evolution_match.m
│   ├── perspective_cost.m
│   └── apply_perspective_transform.m
├── assets/
│   └── Rayanesh_Presentation.pptx
└── docs/
    ├── Rayanesh_Report.pdf
    ├── Perspective_Template_Matching_DE.pdf
    ├── گزارش رایانش-1.docx
    ├── توضیحات_اصلی.docx
    ├── توضیحات_فارسی.docx
    ├── کد_1.docx
    └── کد_2.docx
```

## Usage (MATLAB)

1. Place `source.jpg` and `template.jpg` in your working directory (or update `sourcePath` and `templatePath` in `src/main_template_matching.m`)[cite: 11].
2. Run `src/main_template_matching.m` in MATLAB.