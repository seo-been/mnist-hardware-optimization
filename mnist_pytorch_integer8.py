# -*- coding: utf-8 -*-
"""MNIST_pytorch_integer8 (완성본)

Python_Conv, Python_ReLU, Python_MaxPool 함수 완성됨.
나머지는 TA가 준 코드 그대로 유지.
"""

import torch
import torch.nn as nn
from torchvision import datasets, transforms
import numpy as np
import os
from torchvision.transforms import ToTensor

from google.colab import drive
drive.mount('/content/gdrive')

def load_txt(path):
  with open(path, "r") as file:
    lines = [line.strip() for line in file]
    data_float = [float(line) for line in lines]
    tensor = torch.tensor(data_float)
    return tensor

Weight = {}
Weight['0'] = load_txt("/content/gdrive/MyDrive/int_weight0.txt").reshape(16,1,3,3)
Weight['1'] = load_txt("/content/gdrive/MyDrive/int_weight1.txt").reshape(32,16,3,3)
Weight['2'] = load_txt("/content/gdrive/MyDrive/int_weight2.txt").reshape(10,32*7*7)

# CNN 모델 정의
class CNN(nn.Module):
    def __init__(self):
        super(CNN, self).__init__()
        self.conv1 = nn.Conv2d(1, 16, 3, 1, 1, bias=False)
        self.ReLU = nn.ReLU()
        self.MaxPool = nn.MaxPool2d(2)
        self.conv2 = nn.Conv2d(16, 32, 3, 1, 1, bias=False)
        self.out = nn.Linear(32 * 7 * 7, 10, bias=False)

    def forward(self, x):
        bit = 8
        x_Q = torch.clamp(torch.round(x * 64), -(2**(bit-1)), (2**(bit-1))-1)
        conv1_out = self.conv1(x_Q)
        relu1_out = self.ReLU(conv1_out)
        max1_out = self.MaxPool(relu1_out)

        max1_out_Q = torch.clamp((max1_out // 2**6), -(2**(bit-1)), (2**(bit-1))-1)
        conv2_out = self.conv2(max1_out_Q)
        relu2_out = self.ReLU(conv2_out)
        max2_out = self.MaxPool(relu2_out)

        max2_out_Q = torch.clamp((max2_out // 2**7), -(2**(bit-1)), (2**(bit-1))-1)
        conv2_out_flat = max2_out_Q.view(max2_out_Q.size(0), -1)
        output = self.out(conv2_out_flat)

        output_Q = torch.clamp((output // 2**8), -(2**(bit-1)), (2**(bit-1))-1)

        return output_Q

cnn = CNN()

cnn._modules['conv1'].weight = nn.Parameter(Weight['0'], requires_grad=False)
cnn._modules['conv2'].weight = nn.Parameter(Weight['1'], requires_grad=False)
cnn._modules['out'].weight = nn.Parameter(Weight['2'], requires_grad=False)

from torchvision import datasets
from torchvision.transforms import ToTensor

train_data = datasets.MNIST(
    root = 'data',
    train = True,
    transform = ToTensor(),
    download = True,
)
test_data = datasets.MNIST(
    root = 'data',
    train = False,
    transform = ToTensor()
)

loaders = {
    'test'  : torch.utils.data.DataLoader(test_data,
                                          batch_size=100,
                                          shuffle=False,
                                          num_workers=1),
}

def test():
    # Test the model
    cnn.eval()
    with torch.no_grad():
        correct = 0
        total = 0
        for images, labels in loaders['test']:
            cnn.to('cpu')
            test_output = cnn(images)
            pred_y = torch.max(test_output, 1)[1].data.squeeze()
            correct += (pred_y == labels).sum().item()
            total += float(labels.size(0))
            pass
        accuracy = correct / total
    print('Test Accuracy of the model on the 10000 test images: %.4f' % accuracy)

    pass

test()

# Print 10 predictions from test data
sample = next(iter(loaders['test']))
imgs, lbls = sample
actual_number = lbls[:10].numpy()

output = cnn(imgs[:10])

pred_y = torch.max(output, 1)[1].data.numpy().squeeze()
print(f'Prediction number: {pred_y}')
print(f'Actual number:     {actual_number}')

import numpy as np

# ============================================================
# 여기부터 완성된 부분
# ============================================================

def Python_Conv(x, w, conv_param):
    """
    2D Convolution을 직접 구현.
    회로의 Conv0_Layer / Conv_Layer1 동작을 그대로 흉내냄.
    """
    pad = conv_param['pad']
    stride = conv_param['stride']
    N, C, H, W = x.shape           # 입력: (배치, 입력채널, 높이, 너비)
    F, C, HH, WW = w.shape         # weight: (출력채널, 입력채널, 커널H, 커널W)
    H_out = int(1 + (H + 2 * pad - HH) / stride)
    W_out = int(1 + (W + 2 * pad - WW) / stride)

    # 입력 가장자리에 0으로 padding (zero-padding)
    x = nn.functional.pad(x, (pad, pad, pad, pad))

    # 출력 텐서 초기화
    out = torch.zeros((N, F, H_out, W_out), dtype=x.dtype, device=x.device)

    # 핵심 합성곱 연산:
    #   각 출력 픽셀 (i, j) 마다:
    #     1) 입력에서 그 위치 중심의 HH×WW 패치를 떼옴
    #     2) F개의 필터 각각과 element-wise 곱 -> 모든 채널/커널 위치 합산
    for i in range(H_out):
        for j in range(W_out):
            h_start = i * stride
            w_start = j * stride
            # patch: 입력의 (N, C, HH, WW) 영역
            patch = x[:, :, h_start:h_start+HH, w_start:w_start+WW]
            for f in range(F):
                # patch * w[f]: 각 위치별 곱
                # sum(dim=(1,2,3)): 입력채널/커널H/커널W 방향 모두 합산 -> (N,)
                out[:, f, i, j] = (patch * w[f]).sum(dim=(1, 2, 3))

    return out


def Python_ReLU(x):
    """
    ReLU: 음수 -> 0, 양수 -> 그대로.
    회로의 Activation.v 와 동일.
    """
    # 0보다 작으면 0으로, 아니면 원래 값 유지
    out = torch.clamp(x, min=0)
    return out


def Python_MaxPool(x, pool_param):
    """
    2x2 Max Pooling (stride=2 기준).
    회로의 Pooling.v 와 동일: 각 2x2 영역에서 최댓값 1개 추출.
    """
    stride = pool_param['stride']
    kernel_width = pool_param['kernel_width']
    kernel_height = pool_param['kernel_height']
    N, C, H, W = x.shape
    H_out = int(1 + (H - kernel_height) / stride)
    W_out = int(1 + (W - kernel_width) / stride)

    # 출력 텐서 초기화
    out = torch.zeros((N, C, H_out, W_out), dtype=x.dtype, device=x.device)

    # 각 출력 위치 (i, j) 마다:
    #   해당 영역의 kernel_height x kernel_width 패치에서 최댓값 선택
    for i in range(H_out):
        for j in range(W_out):
            h_start = i * stride
            w_start = j * stride
            # patch: (N, C, kernel_height, kernel_width)
            patch = x[:, :, h_start:h_start+kernel_height,
                            w_start:w_start+kernel_width]
            # amax(dim=(2,3)): 마지막 두 차원(공간 차원)에서 최댓값 -> (N, C)
            out[:, :, i, j] = patch.amax(dim=(2, 3))

    return out


def Python_FullyConected(x, w):
    """
    Fully Connected layer (Linear).
    회로의 FC_Layer.v / FullyConnected.v 와 동일.
    이미 TA가 구현해놓음, 그대로 유지.
    """
    N, C, H, W = x.shape
    F, C= w.shape

    x = x.view(N, -1)
    w = w.view(F, -1)

    out = None
    out = torch.zeros((N, F), dtype=x.dtype, device=x.device)

    for n in range(N):
        for f in range(F):
            out[n, f] = (x[n, :] * w[f, :]).sum()

    return out


class CNN(object):
    @staticmethod
    def forward(x, w):
        kernel_size = 3
        conv_param = {'stride': 1, 'pad': (kernel_size - 1) // 2}
        pool_param = {'kernel_height': 2, 'kernel_width': 2, 'stride': 2}

        bit = 8
        x_Q = np.clip(np.round(x * 64), -(2**(bit-1)), (2**(bit-1))-1)

        conv0_out = Python_Conv(x_Q, w['0'], conv_param)
        relu0_out = Python_ReLU(conv0_out)
        maxpool0_out = Python_MaxPool(relu0_out, pool_param)
        max0_out_Q = np.clip((maxpool0_out // 2**6), -(2**(bit-1)), (2**(bit-1))-1)

        conv1_out = Python_Conv(max0_out_Q, w['1'], conv_param)
        relu1_out = Python_ReLU(conv1_out)
        maxpool1_out = Python_MaxPool(relu1_out, pool_param)
        max2_out_Q = np.clip((maxpool1_out // 2**7), -(2**(bit-1)), (2**(bit-1))-1)

        output = Python_FullyConected(max2_out_Q, w['2'])
        output_Q = np.clip((output // 2**8), -(2**(bit-1)), (2**(bit-1))-1)

        return output_Q

# Print 10 predictions from test data
sample = next(iter(loaders['test']))
imgs, lbls = sample
actual_number = lbls[:10].numpy()

output = CNN.forward(imgs[:10], Weight)

pred_y = torch.max(output, 1)[1].data.numpy().squeeze()
print(f'Prediction number: {pred_y}')
print(f'Actual number:     {actual_number}')