function E = Esaid2D(pg, Epeak, Ebackground)
    %% makes a 2D Gaussian shape in Latitude, Longitude
    arguments
      pg (1,1) struct
      Epeak (1,1) {mustBeNonnegative,mustBeFinite}
      Ebackground (1,1) {mustBeNonnegative,mustBeFinite}
    end

    %% Shape in longitude is raised cosine

    % beta=0.15;
    % T=1/42;
    % f=pg.MLON-pg.mlon_mean;
    % shapelon=0*f;
    % 
    % for i=1:size(f,1)
    %     if all(abs(f(i))<(1-beta)/(2*T))
    %         shapelon(i,:)=1;
    %     elseif all((1-beta)/(2*T)<abs(f(i))) && all(abs(f(i))<(1+beta)/(2*T))
    %         shapelon(i,:)=0.5*(1+cos( (pi*T/beta)*(abs(f(i))-(1-beta)/(2*T)) ));
    %     else
    %         shapelon(i,:)=0;
    %     end
    % end

    %% Shape in latitude is gausian, coincides with my upward current. 

    if all(isfield(pg, {'mlat_sigma'}))
        shapelat=exp(-((pg.MLAT - pg.mlat_mean - 8.65 * pg.mlat_sigma).^2) / 2 / pg.mlat_sigma^2);
    else
        error('precip_gaussian2d:lookup_error', 'precipation must be defined in latitude')
    end

    E=(Epeak)*shapelat;

    E(E < Ebackground) = Ebackground;
    
    end % function
    