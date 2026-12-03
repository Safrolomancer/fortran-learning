# Parallel programming exercises

## Mask independent iterations

Start with `[-2, 4, 0, 3]` and an all-zero output array. Use the mask in a `do concurrent` header to double positive values only. Expect `Values = 0 8 0 6`. [Worked solution](concurrent_mask.f90)

## Count matching elements

With OpenMP, use an integer reduction to count entries at least 5 in `[2, 8, 1, 4, 9]`. Expect `Matches = 2` with either one or two threads. [Worked solution](optional/openmp/count_matches.f90)

## Read the next image

Store ten times each image's index in its local coarray. Synchronize before image 1 selects the next image, wrapping around if there is only one. Expect `Neighbor tag = 10` in single-image mode and `Neighbor tag = 20` with two images. [Worked solution](optional/coarray/next_image.f90)
