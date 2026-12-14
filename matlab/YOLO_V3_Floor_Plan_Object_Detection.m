% Floor Plan Object Detection Using YOLO v3 Deep Learning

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
%% Download Pretrained Network
%{
doTraining = false;

if ~doTraining
    preTrainedDetector = downloadPretrainedYOLOv3Detector();    
end
%}

%% Load Data

% Load the dataset from Labeled_data3.mat
data = load('Labeled_data3.mat');

% Access the imageDatastore for the floor plan dataset
floorplanDataset = imageDatastore('ROBIN', 'IncludeSubfolders', true, 'LabelSource', 'foldernames');

% Get the total number of images in the dataset
totaldataset = length(floorplanDataset.Files);

% Access the image filenames from the imageDatastore
Alldataset = floorplanDataset.Files;

% Assuming data contains bounding box information for each image (change this according to your data structure)
% data should contain a struct array with fields 'imageFilename' and 'objectBoundingBoxes'.

% Initialize the data structure to store ground truth information for each image
groundTruth = struct('imageFilename', '', 'objectBoundingBoxes', {});

% Loop through each image in the dataset
for i = 1:totaldataset
    % Get the image filename
    imageFilename = Alldataset{i};
    
    % Assuming data is a struct array and contains the bounding boxes for the current image
    % Replace this with your actual code to obtain bounding box information
    % For example, if data is a struct array containing 'imageFilename' and 'objectBoundingBoxes' fields:
    % bboxData = data(i).objectBoundingBoxes;
    % Here, bboxData should be an Nx4 matrix, where N is the number of bounding boxes, and each row represents a bounding box in the format [x, y, width, height].
    bboxData = []; % Replace this with your actual bounding box data
    
    % Add the image information to the groundTruth structure
    groundTruth(i).imageFilename = imageFilename;
    groundTruth(i).objectBoundingBoxes = bboxData;
end

% Save the ground truth information to a MAT-file
save('floorplan_dataset_ground_truth.mat', 'groundTruth');


%% 

rng(0);
shuffledIndices = randperm(height(Alldataset));
idx = floor(0.6 * length(shuffledIndices));
trainingDataTbl = Alldataset(shuffledIndices(1:idx), :);
testDataTbl = Alldataset(shuffledIndices(idx+1:end), :);

imdsTrain = imageDatastore(trainingDataTbl.imageFilename);
imdsTest = imageDatastore(testDataTbl.imageFilename);

bldsTrain = boxLabelDatastore(trainingDataTbl(:, 2:end));
bldsTest = boxLabelDatastore(testDataTbl(:, 2:end));

trainingData = combine(imdsTrain, bldsTrain);
testData = combine(imdsTest, bldsTest);

validateInputData(trainingData);
validateInputData(testData);

%%
