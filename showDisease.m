function showDisease(prediction)

switch double(prediction)
    case 1
        fprintf('\nPotato Early Blight\n');
        fprintf('MALADE - Mildiou precoce / Alternariose\n');

    case 2
        fprintf('\nPotato Late Blight\n');
        fprintf('MALADE - Mildiou tardif\n');

    case 3
        fprintf('\nPotato Healthy\n');
        fprintf('SAINE\n');

    otherwise
        fprintf('Prediction inconnue\n');
end

end