%% EX 1. 
%-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=

% test the edge detection for 3 artificial images using:
% 1. Sobel operator 
% 2. Lapalacian of Gaussian (select the sigma value e.g. based on 
% the results returned by std (IMAGE(:)) -> approx. 1/100 sigma - 3 sigma

IMAGE = double(imread('ex1/13.png'));

E = edge(IMAGE, 'sobel'); % complete the code!
% ad. 2
s0 = std(IMAGE(:))/100;
sigma = 2*s0;
E = edge(IMAGE, 'log', [], sigma);
% you can use the wljoin function to display the results

imshow(wljoin(IMAGE, E, [1 0 0], 'e'));

I = double(imread('ex1/11.png')); sigma11 = 2*std(I(:))/100
I = double(imread('ex1/12.png')); sigma12 = 2*std(I(:))/100
I = double(imread('ex1/13.png')); sigma13 = 2*std(I(:))/100

% TO REPORT:
%
% 1. Save the values of parameter sigma of Laplacian of Gaussian
% 2. Comment your results. Which method would you use to extract edges from: 
% a. sharp images
% b. blurred images
% c. noisy images? 


%% EX 2
%
% This task is about comparing the SAME method for the same image 
% BEFORE and AFTER scaling !!!
%
%-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
% 1. Detect the edges of two real images using:
%    a. the Sobel (or Prewitt) method, 
%    b. Gaussian Laplasian (select and remember sigma values !!!) 
%    c. the Canny filter. 
% 
% 2. Enlarge the image of the brain 4 times (four times as many rows and
%    columns).
%    Enlarge the image of lungs 2 times (two times as many rows and
%    columns).
% 
% 3. Check if the previous methods with the same settings still allow the 
%    detection of the same edges. IF NO, then correct the settings WHERE
%    POSSIBLE



% TO REPORT:
% 1. write down the method name and parameters FOR THE ORIGINAL PICTURE; 
%    paste the result image of edge detection
% 2. write down the method name and parameters FOR THE ENLARGED PICTURE; 
%    paste the result image of edge detection 
% 3. comment on the changes in the results 

lungsPath = fullfile('ex2', 'IMG00033.dcm');
brainPath = fullfile('ex2', 'IM22.dcm');

LUNGS = double(dicomread(lungsPath));
BRAIN = double(dicomread(brainPath));

LUNGS = LUNGS - min(LUNGS(:));  LUNGS = LUNGS ./ (max(LUNGS(:)) + eps);
BRAIN = BRAIN - min(BRAIN(:));  BRAIN = BRAIN ./ (max(BRAIN(:)) + eps);

scaleL = 2;             
scaleB = 4;  

LUNGS_big = imresize(LUNGS, scaleL, 'nearest');
BRAIN_big = imresize(BRAIN, scaleB, 'nearest');

sigmaL = 2 * (std(LUNGS(:)) / 100);
sigmaB = 2 * (std(BRAIN(:)) / 100);

sigmaCannyL = 1.0;
sigmaCannyB = 1.0;

params_original_lungs = struct('sobel','default', 'log_sigma',sigmaL, 'canny_sigma',sigmaCannyL);
params_original_brain = struct('sobel','default', 'log_sigma',sigmaB, 'canny_sigma',sigmaCannyB);

E_L_sobel = edge(LUNGS, 'sobel');
E_L_log   = edge(LUNGS, 'log', [], sigmaL);
E_L_canny = edge(LUNGS, 'canny', [], sigmaCannyL);

E_B_sobel = edge(BRAIN, 'sobel');
E_B_log   = edge(BRAIN, 'log', [], sigmaB);
E_B_canny = edge(BRAIN, 'canny', [], sigmaCannyB);

E_Lb_sobel = edge(LUNGS_big, 'sobel');
E_Lb_log   = edge(LUNGS_big, 'log', [], sigmaL);
E_Lb_canny = edge(LUNGS_big, 'canny', [], sigmaCannyL);

E_Bb_sobel = edge(BRAIN_big, 'sobel');
E_Bb_log   = edge(BRAIN_big, 'log', [], sigmaB);
E_Bb_canny = edge(BRAIN_big, 'canny', [], sigmaCannyB);

params_enlarged_lungs = params_original_lungs;
params_enlarged_brain = params_original_brain;

figure('Name','EX2 - Lungs (original vs enlarged)');
subplot(2,3,1); imshow(wljoin(LUNGS,     E_L_sobel, [1 0 0], 'e')); title('Lungs ORIGINAL - Sobel');
subplot(2,3,2); imshow(wljoin(LUNGS,     E_L_log,   [1 0 0], 'e')); title(sprintf('Lungs ORIGINAL - LoG (\\sigma=%.4f)', sigmaL));
subplot(2,3,3); imshow(wljoin(LUNGS,     E_L_canny, [1 0 0], 'e')); title(sprintf('Lungs ORIGINAL - Canny (\\sigma=%.2f)', sigmaCannyL));
subplot(2,3,4); imshow(wljoin(LUNGS_big, E_Lb_sobel,[1 0 0], 'e')); title('Lungs ENLARGED - Sobel');
subplot(2,3,5); imshow(wljoin(LUNGS_big, E_Lb_log,  [1 0 0], 'e')); title('Lungs ENLARGED - LoG (same \sigma)');
subplot(2,3,6); imshow(wljoin(LUNGS_big, E_Lb_canny,[1 0 0], 'e')); title('Lungs ENLARGED - Canny (same \sigma)');

figure('Name','EX2 - Brain (original vs enlarged)');
subplot(2,3,1); imshow(wljoin(BRAIN,     E_B_sobel, [1 0 0], 'e')); title('Brain ORIGINAL - Sobel');
subplot(2,3,2); imshow(wljoin(BRAIN,     E_B_log,   [1 0 0], 'e')); title(sprintf('Brain ORIGINAL - LoG (\\sigma=%.4f)', sigmaB));
subplot(2,3,3); imshow(wljoin(BRAIN,     E_B_canny, [1 0 0], 'e')); title(sprintf('Brain ORIGINAL - Canny (\\sigma=%.2f)', sigmaCannyB));
subplot(2,3,4); imshow(wljoin(BRAIN_big, E_Bb_sobel,[1 0 0], 'e')); title('Brain ENLARGED - Sobel');
subplot(2,3,5); imshow(wljoin(BRAIN_big, E_Bb_log,  [1 0 0], 'e')); title('Brain ENLARGED - LoG (same \sigma)');
subplot(2,3,6); imshow(wljoin(BRAIN_big, E_Bb_canny,[1 0 0], 'e')); title('Brain ENLARGED - Canny (same \sigma)');

disp('--- EX2 PARAMETERS (copy to report) ---');
disp('ORIGINAL lungs:'),  disp(params_original_lungs)
disp('ENLARGED lungs:'),  disp(params_enlarged_lungs)
disp('ORIGINAL brain:'),  disp(params_original_brain)
disp('ENLARGED brain:'),  disp(params_enlarged_brain)


%% EX 3
%-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
% 1. Using Sobel's enhanced operator, detect the angle of the edge of the
%    circle shown in the image
% 2. Repeat this for the displaced circle image.
% 
% TIPS: 
% - use the filter2 and atan2 functions (see instruction)
% - for the measurement use the imshow with the value gauge (button with 
% a cross in the toolbar of the image window); when you click on the edge 
% you will get the value in radians or degrees (see next tip)
% - to get the result in degrees, before displaying it, rescale:
%   ANGLE = ANGLE ./ pi * 180;

%IMAGE = double(imread('ex3/circle.png'));
IMAGE = double(imread('ex3/shifted_circle.png'));

% COMPLETE the code here!
IMAGE = double(imread(fullfile('ex3','circle.png')));
%IMAGE = double(imread(fullfile('ex3','shifted_circle.png')));

% Sobel
Sx = [1 0 -1; 2 0 -2; 1 0 -1];
Sy = [1 2  1; 0 0  0; -1 -2 -1];

Gx = filter2(Sx, IMAGE, 'same');
Gy = filter2(Sy, IMAGE, 'same');

% gradient magnitude 
MAG = hypot(Gx, Gy);

% angle of gradient vector (normal to the edge)
ANGLE = atan2(Gy, Gx);          % radians
ANGLE = ANGLE ./ pi * 180;      % degrees

thr = 0.3 * max(MAG(:));        
ANGLE(MAG < thr) = 0;

figure; imshow(ANGLE, []);
title('Edge direction (degrees) from Sobel gradients');
colorbar;

% TO REPORT:
% 
% How should the received value be interpreted? 
% What is the angle? 
% Is it between the X axis and the connecting line to the origin of the 
% coordinate system? Angle of the tangent? Another angle? 

% TIPS: Which derivative is the Sobel method based on? 
% Does the derivative have any relation to the direction?

