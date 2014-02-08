h = Aero.Animation;
h.FramesPerSecond = 10;
h.TimeScaling = 5;
idx1 = h.createBody('falcon.ac','Ac3d');
% idx2 = h.createBody('falcon.ac','Ac3d');
% load simdata
% load fltdata
% h.Bodies{2}.TimeseriesReadFcn = @CustomReadBodyTSData;
h.Bodies{1}.TimeSeriesSource = simdata;
% h.Bodies{2}.TimeSeriesSource = fltdata;
% h.Bodies{2}.TimeSeriesSourceType = 'Custom';
h.show();
h.Camera.PositionFcn = @staticCameraPosition;
t = 0;
h.updateCamera(t);
desiredFaceTransparency = .3;
desiredEdgeTransparency = 1;
h.play();