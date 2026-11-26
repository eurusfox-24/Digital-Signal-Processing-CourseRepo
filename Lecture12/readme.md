# Lecture 12 - Lab 10: Low-Light Image Enhancement

## Overview

This project uses a pretrained deep learning network in MATLAB to enhance a low-light image without additional model training.

## Modifications

The following changes were made to the original MATLAB script:

- Changed `darkFactor` from 0.03 to 1.0 because the original image was already dark.
- Reduced Gaussian noise variance from 0.002 to 0.00001 to preserve image details.
- Used RGB-based four-channel input instead of grayscale channel duplication.
- Applied gamma correction using `imadjust()` to further improve image brightness.

## Results

### Original Image

![Original Image](my_image.png)

### Low-Light Input

![Low-Light Input](dark_noisy.png)

### Neural Network Output

![AI Enhanced](network_output.png)

### Final Enhanced Image

![Final Enhanced Image](enhanced_result.png)

### Comparison

![Comparison](comparison.png)

## Discussion

The pretrained neural network improved the brightness and visibility of the original image. Gamma correction further improved the visibility of darker areas.

However, some blurring and color distortion remained because the pretrained network expects RAW camera sensor data rather than standard RGB images.

## Project Files

| File | Description |
|---|---|
| `low_light_enhancement.m` | MATLAB source code |
| `my_image.png` | Original input image |
| `dark_noisy.png` | Low-light input with noise |
| `network_output.png` | Neural network output |
| `enhanced_result.png` | Final gamma-corrected image |
| `comparison.png` | Comparison of all processing stages |
| `README.md` | Project documentation |

## Requirements

- MATLAB
- Image Processing Toolbox
- Deep Learning Toolbox

## How to Run

Open the project folder in MATLAB and run `low_light_enhancement.m`. The pretrained model will be downloaded automatically if it is not already available.

## Conclusion

The experiment successfully demonstrated low-light image enhancement using a pretrained neural network combined with traditional image processing through gamma correction.
