function [rho,ps,temp,mach,qbar] = atmos2(h,vt)

    ms2fts = 3.28083989501;             %convert m/s to ft/s
    lbft2Nm = 47.8802588889;            %convert lb/ft^2 to N/m^2
    vt = vt*ms2fts;
    
    rho0 = 2.377e-3;

    tfac =1 - .703e-5*(h);
    temp = 519.0*tfac;
    if (h >= 35000.0)
        temp=390;
    end

    rho=rho0*tfac^4.14;
    mach = (vt)/sqrt(1.4*1716.3*temp);
    qbar1 = .5*rho*((vt)^2)    *.4946
    qbar = qbar1*lbft2Nm;
    ps   = 1715.0*rho*temp  *lbft2Nm;

    if (ps == 0)
        ps = 1715;
    end