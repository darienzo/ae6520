%% Controller for Linear Controlled Model input GUI
function varargout = linaerosim(varargin)
% LINAEROSIM MATLAB code for linaerosim.fig
%      LINAEROSIM, by itself, creates a new LINAEROSIM or raises the existing
%      singleton*.
%
%      H = LINAEROSIM returns the handle to a new LINAEROSIM or the handle to
%      the existing singleton*.
%
%      LINAEROSIM('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in LINAEROSIM.M with the given input arguments.
%
%      LINAEROSIM('Property','Value',...) creates a new LINAEROSIM or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before linaerosim_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to linaerosim_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help linaerosim

% Last Modified by GUIDE v2.5 18-Mar-2014 19:27:12

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @linaerosim_OpeningFcn, ...
                   'gui_OutputFcn',  @linaerosim_OutputFcn, ...
                   'gui_LayoutFcn',  [] , ...
                   'gui_Callback',   []);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end
% End initialization code - DO NOT EDIT


% --- Executes just before linaerosim is made visible.
function linaerosim_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to linaerosim (see VARARGIN)

% Choose default command line output for linaerosim
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes linaerosim wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = linaerosim_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


% --- Executes on selection change in input_type_tag.
function input_type_tag_Callback(hObject, eventdata, handles)
% hObject    handle to input_type_tag (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns input_type_tag contents as cell array
%        contents{get(hObject,'Value')} returns selected item from input_type_tag

if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end

axes1 = findobj('Tag','axes_tag');
    
inp_type = get(hObject,'Value');
if inp_type == 1
    % Set step options to on
    set(findobj('Tag','start_time_tag'),'Enable','on');
    set(findobj('Tag','text2'),'Enable','on');
    set(findobj('Tag','init_val_tag'),'Enable','on');
    set(findobj('Tag','text3'),'Enable','on');
    set(findobj('Tag','fin_val_tag'),'Enable','on');
    set(findobj('Tag','text4'),'Enable','on');
    
    % Print image
    imshow('input_images/step.png','parent',axes1); axis(axes1,'off');
    
    % Set other options to off
    set(findobj('Tag','sw_time_tag'),'Enable','off');
    set(findobj('Tag','text7'),'Enable','off');
    set(findobj('Tag','end_time_tag'),'Enable','off');
    set(findobj('Tag','text6'),'Enable','off');
    set(findobj('Tag','min_val_tag'),'Enable','off');
    set(findobj('Tag','text8'),'Enable','off');
    set(findobj('Tag','freq_tag'),'Enable','off');
    set(findobj('Tag','text9'),'Enable','off');
    set(findobj('Tag','amp_tag'),'Enable','off');
    set(findobj('Tag','text10'),'Enable','off');
    set(findobj('Tag','freq_tag'),'Enable','off');
    set(findobj('Tag','text9'),'Enable','off');
    set(findobj('Tag','amp_tag'),'Enable','off');
    set(findobj('Tag','text10'),'Enable','off');
    
elseif inp_type == 2
    % Set pulse options to on
    set(findobj('Tag','start_time_tag'),'Enable','on');
    set(findobj('Tag','text2'),'Enable','on');
    set(findobj('Tag','end_time_tag'),'Enable','on');
    set(findobj('Tag','text6'),'Enable','on');
    set(findobj('Tag','init_val_tag'),'Enable','on');
    set(findobj('Tag','text3'),'Enable','on');
    set(findobj('Tag','fin_val_tag'),'Enable','on');
    set(findobj('Tag','text4'),'Enable','on');
    
    % Print image
    imshow('input_images/pulse.png','parent',axes1); axis(axes1,'off');
    
    % Set other options to off
    set(findobj('Tag','sw_time_tag'),'Enable','off');
    set(findobj('Tag','text7'),'Enable','off');
    set(findobj('Tag','min_val_tag'),'Enable','off');
    set(findobj('Tag','text8'),'Enable','off');
    set(findobj('Tag','freq_tag'),'Enable','off');
    set(findobj('Tag','text9'),'Enable','off');
    set(findobj('Tag','amp_tag'),'Enable','off');
    set(findobj('Tag','text10'),'Enable','off');
    
elseif inp_type == 3
    % Set doublet options to on
    set(findobj('Tag','start_time_tag'),'Enable','on');
    set(findobj('Tag','text2'),'Enable','on');
    set(findobj('Tag','sw_time_tag'),'Enable','on');
    set(findobj('Tag','text7'),'Enable','on');
    set(findobj('Tag','end_time_tag'),'Enable','on');
    set(findobj('Tag','text6'),'Enable','on');
    set(findobj('Tag','init_val_tag'),'Enable','on');
    set(findobj('Tag','text3'),'Enable','on');
    set(findobj('Tag','fin_val_tag'),'Enable','on');
    set(findobj('Tag','text4'),'Enable','on');
    set(findobj('Tag','min_val_tag'),'Enable','on');
    set(findobj('Tag','text8'),'Enable','on');
    
    % Print image
    imshow('input_images/doublet.png','parent',axes1); axis(axes1,'off');
    
    % Set other options to off
    set(findobj('Tag','freq_tag'),'Enable','off');
    set(findobj('Tag','text9'),'Enable','off');
    set(findobj('Tag','amp_tag'),'Enable','off');
    set(findobj('Tag','text10'),'Enable','off');
    
else
    % Set sine options to of
    set(findobj('Tag','freq_tag'),'Enable','on');
    set(findobj('Tag','text9'),'Enable','on');
    set(findobj('Tag','amp_tag'),'Enable','on');
    set(findobj('Tag','text10'),'Enable','on');
    
    % Print image
    imshow('input_images/sine.png','parent',axes1); axis(axes1,'off');
    
    % Set other options to off
    set(findobj('Tag','start_time_tag'),'Enable','off');
    set(findobj('Tag','text2'),'Enable','off');
    set(findobj('Tag','sw_time_tag'),'Enable','off');
    set(findobj('Tag','text7'),'Enable','off');
    set(findobj('Tag','end_time_tag'),'Enable','off');
    set(findobj('Tag','text6'),'Enable','off');
    set(findobj('Tag','init_val_tag'),'Enable','off');
    set(findobj('Tag','text3'),'Enable','off');
    set(findobj('Tag','fin_val_tag'),'Enable','off');
    set(findobj('Tag','text4'),'Enable','off');
    set(findobj('Tag','min_val_tag'),'Enable','off');
    set(findobj('Tag','text8'),'Enable','off');
    
end


% --- Executes during object creation, after setting all properties.
function input_type_tag_CreateFcn(hObject, eventdata, handles)
% hObject    handle to input_type_tag (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.

% Set step options to on
set(findobj('Tag','start_time_tag'),'Enable','on');
set(findobj('Tag','text2'),'Enable','on');
set(findobj('Tag','init_val_tag'),'Enable','on');
set(findobj('Tag','text3'),'Enable','on');
set(findobj('Tag','fin_val_tag'),'Enable','on');
set(findobj('Tag','text4'),'Enable','on');

% Set other options to off
set(findobj('Tag','sw_time_tag'),'Enable','off');
set(findobj('Tag','text7'),'Enable','off');
set(findobj('Tag','end_time_tag'),'Enable','off');
set(findobj('Tag','text6'),'Enable','off');
set(findobj('Tag','min_val_tag'),'Enable','off');
set(findobj('Tag','text8'),'Enable','off');
set(findobj('Tag','freq_tag'),'Enable','off');
set(findobj('Tag','text9'),'Enable','off');
set(findobj('Tag','amp_tag'),'Enable','off');
set(findobj('Tag','text10'),'Enable','off');
set(findobj('Tag','freq_tag'),'Enable','off');
set(findobj('Tag','text9'),'Enable','off');
set(findobj('Tag','amp_tag'),'Enable','off');
set(findobj('Tag','text10'),'Enable','off');

set(gca,'NextPlot','add');
axes1 = findobj('Tag','axes_tag');
imshow('input_images/step.png','parent',axes1);


% --- Executes on button press in start_sim.
function start_sim_Callback(hObject, eventdata, handles)
% hObject    handle to start_sim (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
tend = str2double(get(findobj('Tag','tend_tag'),'String'));
linmodel = get(findobj('Tag','lin_tag'),'Value');
nonlinmodel = get(findobj('Tag','nonlin_tag'),'Value');
assignin('base','tend',tend);

if linmodel
    [t,x,y] = sim('linear_F16', [0,tend]);
    cntr = timeseries(y(:,19:21)*180/pi,t);
    assignin('base','deflection',cntr);
elseif nonlinmodel
    [t,x,y] = sim('nonlinear_F16', [0,tend]);
else
    warning('Please select a model. Defaulting to linear controlled.');
    [t,x,y] = sim('linear_F16', [0,tend]);
end
is = timeseries(y(:,16:18)*180/pi,t);
st = timeseries(y(:,1:15),t);
assignin('base','input_signal',is);
assignin('base','states',st);
msgbox('Simulation Complete')


function start_time_tag_Callback(hObject, eventdata, handles)
% hObject    handle to start_time_tag (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of start_time_tag as text
%        str2double(get(hObject,'String')) returns contents of start_time_tag as a double


% --- Executes during object creation, after setting all properties.


function start_time_tag_CreateFcn(hObject, eventdata, handles)
% hObject    handle to start_time_tag (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function init_val_tag_Callback(hObject, eventdata, handles)
% hObject    handle to init_val_tag (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of init_val_tag as text
%        str2double(get(hObject,'String')) returns contents of init_val_tag as a double


% --- Executes during object creation, after setting all properties.
function init_val_tag_CreateFcn(hObject, eventdata, handles)
% hObject    handle to init_val_tag (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function fin_val_tag_Callback(hObject, eventdata, handles)
% hObject    handle to fin_val_tag (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of fin_val_tag as text
%        str2double(get(hObject,'String')) returns contents of fin_val_tag as a double


% --- Executes during object creation, after setting all properties.
function fin_val_tag_CreateFcn(hObject, eventdata, handles)
% hObject    handle to fin_val_tag (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in cntr_surf_tag.
function cntr_surf_tag_Callback(hObject, eventdata, handles)
% hObject    handle to cntr_surf_tag (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns cntr_surf_tag contents as cell array
%        contents{get(hObject,'Value')} returns selected item from cntr_surf_tag


% --- Executes during object creation, after setting all properties.
function cntr_surf_tag_CreateFcn(hObject, eventdata, handles)
% hObject    handle to cntr_surf_tag (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function end_time_tag_Callback(hObject, eventdata, handles)
% hObject    handle to end_time_tag (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of end_time_tag as text
%        str2double(get(hObject,'String')) returns contents of end_time_tag as a double


% --- Executes during object creation, after setting all properties.
function end_time_tag_CreateFcn(hObject, eventdata, handles)
% hObject    handle to end_time_tag (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function sw_time_tag_Callback(hObject, eventdata, handles)
% hObject    handle to sw_time_tag (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of sw_time_tag as text
%        str2double(get(hObject,'String')) returns contents of sw_time_tag as a double


% --- Executes during object creation, after setting all properties.
function sw_time_tag_CreateFcn(hObject, eventdata, handles)
% hObject    handle to sw_time_tag (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function min_val_tag_Callback(hObject, eventdata, handles)
% hObject    handle to min_val_tag (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of min_val_tag as text
%        str2double(get(hObject,'String')) returns contents of min_val_tag as a double


% --- Executes during object creation, after setting all properties.
function min_val_tag_CreateFcn(hObject, eventdata, handles)
% hObject    handle to min_val_tag (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function freq_tag_Callback(hObject, eventdata, handles)
% hObject    handle to freq_tag (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of freq_tag as text
%        str2double(get(hObject,'String')) returns contents of freq_tag as a double


% --- Executes during object creation, after setting all properties.
function freq_tag_CreateFcn(hObject, eventdata, handles)
% hObject    handle to freq_tag (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function amp_tag_Callback(hObject, eventdata, handles)
% hObject    handle to amp_tag (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of amp_tag as text
%        str2double(get(hObject,'String')) returns contents of amp_tag as a double


% --- Executes during object creation, after setting all properties.
function amp_tag_CreateFcn(hObject, eventdata, handles)
% hObject    handle to amp_tag (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in set_var_tag.
function set_var_tag_Callback(hObject, eventdata, handles)
% hObject    handle to set_var_tag (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
evalin('base','clear all;  clc')
evalin('base','load(''SSmatrix.mat'')')
st = str2double(get(findobj('Tag','start_time_tag'),'String'));
sw = str2double(get(findobj('Tag','sw_time_tag'),'String'));
ft = str2double(get(findobj('Tag','end_time_tag'),'String'));
iv = str2double(get(findobj('Tag','init_val_tag'),'String'));
fv = str2double(get(findobj('Tag','fin_val_tag'),'String'));
mv = str2double(get(findobj('Tag','min_val_tag'),'String'));
fr = str2double(get(findobj('Tag','freq_tag'),'String'));
am = str2double(get(findobj('Tag','amp_tag'),'String'));

ip = get(findobj('Tag','input_type_tag'),'Value');
cs = get(findobj('Tag','cntr_surf_tag'),'Value');

conv = pi/180;

sg = 0;     pg = 0;     dg = 0;     sig = 0;
if ip == 1
    sg = 1;
elseif ip == 2
    pg = 1;
elseif ip == 3
    dg = 1;
else
    sig = 1;
end

el = 0;     ail = 0;    rud = 0;    thr = 0;
if cs == 1
    el = 1*conv;
elseif cs == 2
    ail = 1*conv;
elseif cs == 3
    rud = 1*conv;
else
    thr = 1;
end

assignin('base','start_time',st);   assignin('base','sw_time',sw);
assignin('base','end_time',ft);     assignin('base','init_val',iv);
assignin('base','fin_val',fv);      assignin('base','min_val',mv);
assignin('base','freq',fr);         assignin('base','amp',am);

assignin('base','step_gain',sg);    assignin('base','pulse_gain',pg);
assignin('base','doub_gain',dg);    assignin('base','sin_gain',sig);
assignin('base','el_gain',el);      assignin('base','ail_gain',ail);
assignin('base','rud_gain',rud);    assignin('base','throt_gain',thr);


% --- Executes on button press in plot_tag.
function plot_tag_Callback(hObject, eventdata, handles)
% hObject    handle to plot_tag (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
e = evalin('base','who');
linmodel = get(findobj('Tag','lin_tag'),'Value');
nonlinmodel = get(findobj('Tag','nonlin_tag'),'Value');

if ~ismember('input_signal',e) || ~ismember('states',e)
    error('Linear data does not exist. Try running the simulation again to acquire data.');
else
    if linmodel
        lin_plot(evalin('base','states'),evalin('base','input_signal'), ...
            evalin('base','deflection'));
    elseif nonlinmodel
        nonlin_plot(evalin('base','states'),evalin('base','input_signal'));
    end
end

function tend_tag_Callback(hObject, eventdata, handles)
% hObject    handle to tend_tag (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of tend_tag as text
%        str2double(get(hObject,'String')) returns contents of tend_tag as a double


% --- Executes during object creation, after setting all properties.
function tend_tag_CreateFcn(hObject, eventdata, handles)
% hObject    handle to tend_tag (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
