fid = fopen('data.dat','r')
f = fscanf(fid, '%f');

string = {};
first_line = false;
i = 1;
j = 1;
k = 1;

while i<length(f)
    if mod(i-1,380)==0
        first_line = true;
        string{k} = strcat('Cnda20_data(:,:,',int2str(j),') = [',...
            num2str(f(i)),32,num2str(f(i+1)),32,num2str(f(i+2)),32, ...
            num2str(f(i+3)),32,num2str(f(i+4)),32,num2str(f(i+5)),' ...',10);
        j = j+1;
        i = i+6;
        k = k+1;
    elseif mod(i-1,380)==375
        string{k} = strcat(9,9,num2str(f(i)),32,num2str(f(i+1)),32, ...
            num2str(f(i+2)),32,num2str(f(i+3)),32,num2str(f(i+4)),'];',10);
        k = k+1;
        i = i+5;
    else
        if mod(k-1,3)==1
            string{k} = strcat(9,9,num2str(f(i)),32,num2str(f(i+1)),32, ...
                num2str(f(i+2)),32,num2str(f(i+3)),32,num2str(f(i+4)), ...
                32,num2str(f(i+5)),32,num2str(f(i+6)),32,num2str(f(i+7)),' ...',10);
            k = k+1;
            i = i+8;
        elseif mod(k-1,3)==2
            if first_line
                string{k} = strcat(9,9,num2str(f(i)),32,num2str(f(i+1)),32, ...
                    num2str(f(i+2)),32,num2str(f(i+3)),32,num2str(f(i+4)), ...
                    32,num2str(f(i+5)),'; ...',10);
                k = k+1;
                i = i+6;
                first_line = false;
            else
                string{k} = strcat(9,9,num2str(f(i)),32,num2str(f(i+1)),32, ...
                    num2str(f(i+2)),32,num2str(f(i+3)),32,num2str(f(i+4)),'; ...',10);
                k = k+1;
                i = i+5;
            end
        else
            string{k} = strcat(9,9,num2str(f(i)),32,num2str(f(i+1)),32, ...
                num2str(f(i+2)),32,num2str(f(i+3)),32,num2str(f(i+4)), ...
                32,num2str(f(i+5)),32,num2str(f(i+6)),' ...',10);
            k = k+1;
            i = i+7;            
        end
    end
end
fclose(fid);

fid = fopen('output.dat','w')
for x=1:length(string)
    fprintf(fid,string{x});
end
fclose(fid);