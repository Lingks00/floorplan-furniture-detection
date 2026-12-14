<div align="center">

# AI Floor-Plan Furniture Detection

**Towards automatic furniture layouts: detecting furniture, fixtures and walls in floor-plan images with YOLO and Faster R-CNN, plus a benchmark of AI interior-design tools.**

<img src="https://img.shields.io/badge/Computer_Vision-7C3AED?style=flat" /> <img src="https://img.shields.io/badge/YOLO_v2%20%7C%20v3%20%7C%20v5-0EA5E9?style=flat" /> <img src="https://img.shields.io/badge/Faster_R--CNN-2563EB?style=flat" /> <img src="https://img.shields.io/badge/MATLAB-0076A8?style=flat" /> <img src="https://img.shields.io/badge/Python-3776AB?style=flat&logo=python&logoColor=white" />

*HKU MSc Innovative Design & Technology capstone (2022–23) · industry partner **Homie Living** · group project of five · repository by **Lau Ling Kei***

<img src="figures/detection/yolo_floorplan_detections.png" alt="YOLO detecting furniture in a floor plan" width="620" />
<br/><sub>YOLO detecting sofas, tables, beds, sinks and baths in a floor plan</sub>

</div>

---

## The brief

**Homie Living** is a Hong Kong interior-inspiration and furniture e-commerce platform with thousands of designer cases and products. It wanted an AI that could learn how designers furnish real homes and then **automatically propose a furniture layout and style mix for a customer's own floor plan**, without staff doing the early design work.

This capstone tackled the first two steps:
1. What's already on the market? (benchmarking)
2. Can a model reliably **find what's in a floor plan** (furniture, fixtures, walls)? (object detection)

Detection is the foundation that layout generation builds on.

## My contribution

In a team of five, I was responsible for:
- the **product benchmarking report**;
- the **feasibility study and implementation of the AI models**: the MATLAB YOLO pipeline, manual labelling, and the YOLO and Faster R-CNN experiments;
- writing the reports and presentations.

## 1. Benchmarking AI interior-design tools

I tested four AI-enabled competitors hands-on: **Planner 5D, Live Home 3D, Interior AI and Homestyler**. I compared them on market, audience, pricing, usability and AI features, then scored each one out of 100.

<table>
<tr>
<td width="55%"><img src="figures/benchmarking/market_analysis_table.png" /><br/><sub>Market analysis: size, audience, revenue model, usability, platforms</sub></td>
<td width="45%"><img src="figures/benchmarking/competitor_ratings.png" /><br/><sub>Scores: Homestyler 79, Live Home 3D 66, Planner 5D 64, Interior AI 50</sub></td>
</tr>
</table>

<img src="figures/benchmarking/ai_room_renders.jpg" alt="AI renders of my own room" width="620" />
<br/><sub>Testing an AI tool on a photo of my own room: style renders, but no real measurements or editable layout</sub>

**Finding:** no product on the market generated a **furniture layout for a specific floor plan**. The AI tools produce mood images, and the CAD-style planners need manual work. That gap justified the detection-first approach.

## 2. Floor-plan object detection

<img src="figures/experimental_procedure.png" alt="Experimental procedure" width="240" align="right" />

**Process:** data collection → preprocessing → choose a deep-learning approach → design the network → train → evaluate → iterate → deploy.

**Datasets** (public): [ROBIN](https://github.com/gesstalt/ROBIN) and SESYD architectural floor plans, plus a Roboflow floor-plan dataset.

**Models explored**
- **MATLAB YOLO v2 and v3** pipelines (`matlab/`) using the Computer Vision and Deep Learning Toolboxes, with **manually labelled** ROBIN images in MATLAB's Image Labeler (`data/`).
- **YOLO vs Faster R-CNN** on floor plans: I reproduced dwnsingh's open-source [Object-Detection-in-Floor-Plan-Images](https://github.com/dwnsingh/Object-Detection-in-Floor-Plan-Images) as a **baseline** (using its weights).
- **YOLOv5**: a custom wall-detection training run (100 epochs, batch 16) on a Roboflow dataset, using Ultralytics' YOLOv5 Colab workflow.

### Results: YOLO vs Faster R-CNN (baseline reproduction)

<table>
<tr>
<td width="50%"><img src="figures/detection/yolo_average_precision.png" /><br/><sub><b>YOLO: 85.7 % mAP</b>. The lowest class is the large sink (0.80)</sub></td>
<td width="50%"><img src="figures/detection/faster_rcnn_average_precision.png" /><br/><sub><b>Faster R-CNN: 75.7 % mAP</b>. Large sinks drop to 0.37</sub></td>
</tr>
<tr>
<td width="50%"><img src="figures/detection/yolo_floorplan_detections.png" /><br/><sub>YOLO detections</sub></td>
<td width="50%"><img src="figures/detection/faster_rcnn_floorplan_detections.png" /><br/><sub>Faster R-CNN detections on a full apartment plan</sub></td>
</tr>
</table>

**YOLO was both more accurate and faster**, so I recommended it as the basis for the layout generator.

### What didn't work, and why: YOLOv5 wall detection

<table>
<tr>
<td width="40%"><img src="figures/detection/yolov5_wall_detections.png" /><br/><sub>Wall detections</sub></td>
<td width="30%"><img src="figures/detection/yolov5_wall_pr_curve.png" /><br/><sub>PR curve: mAP@0.5 = 0.54</sub></td>
<td width="30%"><img src="figures/detection/yolov5_wall_confusion_matrix.png" /><br/><sub>Confusion matrix</sub></td>
</tr>
</table>

The model confused walls and background: it labelled walls well but also called much of the background "wall", so it barely separated the two classes. My diagnosis was **inconsistent dataset labels and default hyperparameters**. Better-labelled data, tuned epochs, anchors and weights, and comparing YOLO versions were the planned next steps.

## Repository

```
matlab/Floor_Plan_Object_Detection_YOLO.m       YOLO v2 pipeline: datastore, anchor boxes, training, evaluation
matlab/YOLO_V3_Floor_Plan_Object_Detection.m    YOLO v3 pipeline: ground-truth table, 60/40 split, training
data/                                           my labelled ground truth (MATLAB Image Labeler sessions)
figures/                                        benchmarking tables and detection results
```

**Running it:** MATLAB with the Computer Vision, Deep Learning, Image Processing and Parallel Computing Toolboxes, plus the YOLO v3 support package. Download ROBIN into `matlab/ROBIN/`. The label files store my original local paths, so re-point them with `changeFilePaths` on the ground-truth object.

**Not included:** the public datasets (ROBIN, SESYD, floorplans16, Roboflow), third-party code (dwnsingh, darkflow, YOLOv2-TensorFlow, Ultralytics YOLOv5) and the full reports. They're linked or credited above.

## Acknowledgements

Supervised by Prof. C. K. Chan (HKU). Thanks to Homie Living for the project brief, and to my teammates.

## License

© 2023 Lau Ling Kei. All rights reserved. Shared for portfolio viewing only; see [LICENSE](LICENSE).
