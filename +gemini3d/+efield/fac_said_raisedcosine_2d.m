function E = fac_said_raisedcosine_2d(E, Nt, gridflag, flagdip)
% Set the top boundary shape (current density) and potential solve type flag
arguments
  E (1,1) struct
  Nt (1,1) {mustBePositive, mustBeInteger}
  gridflag (1,1) {mustBeInteger}
  flagdip (1,1) logical = false %#ok<INUSA>
end

% if E.llon == 1 || E.llat == 1
%   error("Efield:fac_said is for 3D sims only")
% end

%% nonuniform in longitude
% beta=0.15;
% T=1/42;
% f=E.MLON-E.mlonmean;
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

%% nonuniform in latitude
shapelat = exp(-((E.MLAT - E.mlatmean + 1.5 * E.mlatsig).^2) / 2 / E.mlatsig^2) ...
             - exp(-((E.MLAT - E.mlatmean - 1.5 * E.mlatsig).^2) / 2 / E.mlatsig^2);

for i = 3:Nt
    %could have different boundary types for different times if the user wanted...
    E.flagdirich(i)=0;
    
    if gridflag==1
      k = "Vminx1it";
    else
      k = "Vmaxx1it";
    end
    
    E.(k)(:,:,i) = E.Jtarg .* shapelat;

end
