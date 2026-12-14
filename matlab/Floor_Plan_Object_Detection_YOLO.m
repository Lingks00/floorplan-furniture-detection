% Floor Plan Object Detection Using YOLO v2 Deep Learning

%{
Code requires Toolbox

1. Computer Vision Toolbox
2. Deep Learning Toolbox
3. Image Processing Toolbox
4. Parallel Computing Toolbox
5.Computer Vision Toolbox Model for YOLO v3 Object Detection
(link:
https://www.mathworks.com/matlabcentral/fileexchange/87959-computer-vision-toolbox-model-for-yolo-v3-object-detection?s_tid=srchtitle)



DataSet By:
https://github.com/gesstalt/ROBIN/blob/master/README.md

%}

clc
clear
%% Label Floor Plan Images Manually For Training 

%imageLabeler %Opens imageLabeler

%% Load Data
%https://www.youtube.com/watch?v=dDuQJrVVJOU

load 'Labeled_data3.mat';
dataset = imageDatastore('ROBIN','IncludeSubfolders',true, 'LabelSource','foldernames') %Acess contents of folder
countdataset= countEachLabel(dataset) %Reads name of each subfolder and counts number of images in it
totaldataset= length(dataset.Files) %Total no. of file images

Alldataset= dataset.Files; %selecting all images 

%% Define Anchor Table

anchorBoxes = { 
    43 59
    18 22
    23 29
    84 109
};

%% Residual Network
%Deep Learning Toolbox Model for ResNet-50 Network (A pretrained NN)

imagesize=[224 224 3]
numClass= 7;
base = resnet50;
inputlayer = base.Layers(1)
middle= base.Layers(2:174)
finallayer=base.Layers(175:end)
baseNetwork=[inputlayer
              middle
                finallayer]

%Feature extractoin layer

featureLayer= 'activavtion_40_relu';

%% YOLO v2 Detection Network

lgraph=yolov3ObjectDetector(imageSize,numClasses,anchorBoxes,featureLayer);

options = trainingOptions("sgdm",...
    'MiniBatchSize',128,...
    'InitialLearnRate',1e-3,...
    'MaxEpochs',1,...
    'CheckpointPath',tempdir,...
    'Shuffle','every-epoch');

[detector,info] = trainYOLOv3ObjectDetector(dataset,lgraph,options);

